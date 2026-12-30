Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.32.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643527;
	b=cDF2G92CItMipFxr4IVki15muUuB/TmzqF8Cg3g3DeUTtDSdSeptbRRxsLTjsIA4nQzM
	 DxtZE6UwoFJzkAPcrD077iCxpEqG/Aedv1XMDynCZsFyr7Lbco0go57bFLswDeaR160Uu
	 +SfwQI/6bGRaUwCWOGt1bt+YbU4/vSL+ez9v9ZFk1Q56UoNKHOstAT/LL0z49b92nOVlV
	 mdv/G2YzoxKoYxOVFBER5KACQ3p/uO4snJw90AT5vVCLzvrOiVF1h7GHilqvdVMJUss3Z
	 s3XqtGKN01eKnal5qtyEl0C78w6iZjhdetH3n/++SjbTLMU7iQa+5owpFnpE9pHR77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643527;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=rsTclLPviVsoC8Fvgrs9+NUU52vRmtNXyDPRY2h43Kc=;
	b=uzAp4ywzfKjohsg7AoYz9LkYW5QU0q7MT2hBu3GGqz8z4U3mYZ3MtwpjyMaKsN7u0aRm
	 MEw138tO5oQAcKaNTZH/N/xF/wewOyxFQoKAYLfh00SKWCcpSqB0luvLtFtAOgvfTydqH
	 LQ0v7gv3L3afrUyfWeFUck6ep0FC+73j6w7ddYBqha/Xns7klFrSqHPEbtnz0SmePnVIw
	 dRfpozcNmqXc95UjHtd4Qv7g0vmjZOlF7Hg/j4TvyoX1b+QNOG6lTAVj7uiBYPdOaIImE
	 VFHWlxJ3TJl0Fu8JaEVgEXeZm7UU0u/Hi1plRSYQpgfUmZRX91Su7bjNH05tLUuAxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lug-owl.de;
	spf=pass smtp.mailfrom=lug-owl.de;
	arc=none smtp.remote-ip=188.68.32.151
Received: from lug-owl.de (lug-owl.de [188.68.32.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B795C606A683
	for <linux-kbuild@vger.kernel.org>; Wed, 30 Dec 2026 15:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B795C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lug-owl.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lug-owl.de
Received: from VPS2264-jenkins-node1 (unknown [IPv6:2a0b:bbc0:3703::4a])
	by lug-owl.de (Postfix) with ESMTPSA id E37E6422DE;
	Wed, 30 Dec 2026 16:11:56 +0100 (CET)
From: Jan-Benedict Glaw <jbglaw@lug-owl.de>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	Jan-Benedict Glaw <jbglaw@lug-owl.de>
Subject: [PATCH] kbuild: Keep GCC from turning sprintf() into __gcc_ltoa()/__gcc_ultoa() calls
Date: Wed, 30 Dec 2026 15:11:18 +0000
Message-ID: <20261230151118.2760551-1-jbglaw@lug-owl.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Recent GCC 17 snapshots fold sprintf() calls with simple format strings into
simpler statements. For %d, %i and %u directives with a value not known at
compile time, this emits calls to __gcc_ltoa() or __gcc_ultoa(). These are =
new
helper functions in libgcc.

Most architectures don't link the kernel against libgcc. Some (eg. parisc) =
do
for vmlinux, but the helpers aren't exported to modules either. So modpost
fails with undefined symbols. Seen (at least) with these two jobs, using
gcc-17-7975-g7fcf0ec62389:

One of the affected files is drivers/usb/gadget/function/f_acm.c, which has
sprintf(page, "%u\n", to_f_serial_opts(item)->port_num). It compiles withou=
t a
diagnostic:

riscv64-unknown-linux-gnu-gcc -Wp,-MMD,drivers/usb/gadget/function/.f_acm.o=
.d -nostdinc -I./arch/riscv/include -I./arch/riscv/include/generated -I./in=
clude -I./include -I./arch/riscv/include/uapi -I./arch/riscv/include/genera=
ted/uapi -I./include/uapi -I./include/generated/uapi -include ./include/lin=
ux/compiler-version.h -include ./include/linux/kconfig.h -include ./include=
/linux/compiler_types.h -D__KERNEL__ -fshort-wchar -funsigned-char -fno-com=
mon -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fms-extensions -mabi=3Dlp64=
 -march=3Drv64imac_zicsr_zifencei -mno-save-restore -mcmodel=3Dmedany -fno-=
asynchronous-unwind-tables -fno-unwind-tables -mno-riscv-attribute -Wa,-mno=
-arch-attr -mstrict-align -fno-delete-null-pointer-checks -O2 -fno-allow-st=
ore-data-races -fstack-protector-strong -fno-omit-frame-pointer -fno-optimi=
ze-sibling-calls -ftrivial-auto-var-init=3Dzero -fzero-init-padding-bits=3D=
all -fno-stack-clash-protection -fdiagnostics-show-context=3D2 -fstrict-fle=
x-arrays=3D3 -fno-strict-overflow -fno-stack-check -fconserve-stack -fno-bu=
iltin-wcslen -Wall -Wextra -Wundef -Werror=3Dimplicit-function-declaration =
-Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -W=
no-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed=
-member -Wmissing-declarations -Wmissing-prototypes -Wframe-larger-than=3D2=
048 -Wno-main -Wno-type-limits -Wno-dangling-pointer -Wvla-larger-than=3D1 =
-Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-initializat=
ion -Wno-array-bounds -Wno-stringop-overflow -Wno-alloc-size-larger-than -W=
implicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompatible-pointer=
-types -Werror=3Ddesignated-init -Wenum-conversion -Wunused -Wno-unused-but=
-set-variable -Wno-unused-const-variable -Wno-packed-not-aligned -Wno-forma=
t-overflow -Wno-format-truncation -Wno-stringop-truncation -Wno-override-in=
it -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-maybe-uni=
nitialized -Wno-constant-logical-operand -Wno-sign-compare -Wno-unused-para=
meter -DGCC_PLUGINS -mstack-protector-guard=3Dtls -mstack-protector-guard-r=
eg=3Dtp -mstack-protector-guard-offset=3D1440 -I./drivers/usb/gadget/ -I./d=
rivers/usb/gadget/udc/  -DMODULE -mno-relax  -DKBUILD_BASENAME=3D'"f_acm"' =
-DKBUILD_MODNAME=3D'"usb_f_acm"' -D__KBUILD_MODNAME=3Dusb_f_acm -c -o drive=
rs/usb/gadget/function/f_acm.o drivers/usb/gadget/function/f_acm.c

The missing symbols are then found by modpost:

./scripts/mod/modpost -M          -o Module.symvers -n -T modules.order vml=
inux.o
ERROR: modpost: drivers/gpu/drm/drm.ko: symbol '__gcc_ltoa' undefined!
ERROR: modpost: drivers/gpu/drm/radeon/radeon.ko: symbol '__gcc_ltoa' undef=
ined!
ERROR: modpost: drivers/nvme/host/nvme-core.ko: symbol '__gcc_ltoa' undefin=
ed!
ERROR: modpost: drivers/usb/gadget/function/usb_f_acm.ko: symbol '__gcc_ult=
oa' undefined!
ERROR: modpost: drivers/usb/gadget/function/usb_f_serial.ko: symbol '__gcc_=
ultoa' undefined!
ERROR: modpost: drivers/usb/gadget/function/usb_f_obex.ko: symbol '__gcc_ul=
toa' undefined!
ERROR: modpost: drivers/usb/gadget/function/usb_f_ncm.ko: symbol '__gcc_lto=
a' undefined!
ERROR: modpost: drivers/usb/gadget/function/usb_f_ecm.ko: symbol '__gcc_lto=
a' undefined!
ERROR: modpost: drivers/usb/gadget/function/usb_f_eem.ko: symbol '__gcc_lto=
a' undefined!
ERROR: modpost: drivers/usb/gadget/function/usb_f_ecm_subset.ko: symbol '__=
gcc_ltoa' undefined!
WARNING: modpost: suppressed 14 unresolved symbol warnings because there we=
re too many)
make[2]: *** [scripts/Makefile.modpost:147: Module.symvers] Error 1
make[1]: *** [/home/jenkins/workspace/linux-riscv-riscv-defconfig/linux/Mak=
efile:2183: modpost] Error 2
make: *** [Makefile:248: __sub-make] Error 2

GCC has a parameter to disable just the libgcc calls, so use that if the
compiler knows about it. Other sprintf() optimizations are kept.

Signed-off-by: Jan-Benedict Glaw <jbglaw@lug-owl.de>
---
 Makefile | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Makefile b/Makefile
index baad182c6ce1..5df861e543ba 100644
--- a/Makefile
+++ b/Makefile
@@ -1182,6 +1182,12 @@ endif
 # Ensure compilers do not transform certain loops into calls to wcslen()
 KBUILD_CFLAGS +=3D -fno-builtin-wcslen
=20
+# Ensure GCC does not transform sprintf() into calls to __gcc_ltoa() and
+# __gcc_ultoa(), which are in libgcc and thus not available to the kernel
+ifdef CONFIG_CC_IS_GCC
+KBUILD_CFLAGS +=3D $(call cc-option,--param=3Dsprintf-fold-ltoa=3D0)
+endif
+
 # change __FILE__ to the relative path to the source directory
 ifdef building_out_of_srctree
 CFLAGS_PREFIX_MAP :=3D -fmacro-prefix-map=3D$(srcroot)/=3D
--=20
2.55.0

