Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832710;
	b=Bu37lGIfo1hioAYD0Jv7DVjatwlpnUN+BdRBUZEWFniRSEZWetqM2/rnupordAuU8TJm
	 oS0uXqfXrehuvQJAKXBph0XrmtAIlliy0FfCpcC1n5e/iycLzq9QO3cvBrda3fiFc8YDn
	 O0Bd8qThCODlQnL5NxSJLhWAg6Fgq/r7PbCIIRzl6hHB/yLJW/fXEs1KtqtQSaGNAYqcb
	 MVanpoHQjb6ooMKpwRzXr2tAwi24Ot+7yGzDK7ix7ucrn4QDnhbusSxGEZwoeujCtbk5y
	 NXNR2kk3RbDTGcJBiaQzSsL+IzoSQ/Bomm/RDMDMKvJgUZJiAGn7d6FTKVI+JcB8XlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
	b=zsFdkJBUAokcVbXrlVhlt9gpjWrlFPzXgOwGyNFnSyqwuQ62syGvXohCYV7BQKSBEfcY
	 E25fr5ewT51J37Us0n3WZBFIqW/k8YGtyrqTxKcCXtjTizSyYu2vJVfLMqyXOQmbzVobK
	 cUy/Zxnt42fQ+EcCtVHPsRNSrpBq6h+OvQuBu/7m1ebW2nHMhT8Wz1XbctLg1WMlOXvD2
	 CrZDU3+K+mIYrJJift+IDVzky4rb/WFXaN+Sj9Qe1zyO54FLGea2eSgUyhdEwhbGXSPZ+
	 I5P+f6iQ4EEEgcgaeEqmcgjHYzPwKH8DDH7CCv4KyvamqubDwPD7BwbbO2BLGQclOKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAJ6Bkxo;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25295606A31F
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25295606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAJ6Bkxo
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so11931891a12.3
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 11:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832708; x=1799437508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=bAJ6BkxoRYNYYzNhiXsDTetGILE0lWEvaiub9Tz+FLH5/kcWPY20JUfFM4UR36PmtG
         xzBN4ha2RmlKuUPmQzOV8DW7EcJD0j0Jj05lW6+v/mQol++AYRXi1WbemGkcu9O/f14E
         cMdjiOJwq3tCF5NP+ivfLgGKNpv3Zl6QjFw3McRIs7q5RN6jHTxRXA1A1utYcPo/TeI7
         IA2afqz1OeijycGz2PPJw/VyjWmzyipG8ninG+B4usCznfGQhsjLapRGzKR6/K+kkppf
         YgxvLzQlkwimNts84PGo3r8kuPRbt03Ly3+KHz0gXaMMw7w/xXT57axvXfsjcR889bKu
         AEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832708; x=1799437508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=2WBHdtOZylIPXps6DFMYMIwB3+qqezTEYMJ6dx8ycURP5ioquXPxbrf3yUxwJD/u23
         4vFTdyj37zTRPHDJJzV+2TbWEU+U6/ygTArGEidBVtNLTTYsgZxImePgnWBmU5DPAMoc
         YgVcrYvKFuzzjS4522GH5by7S3MB5s6TmWViXPFhd6VQxrlbctxZ+6pABPEMjk9l4o3l
         FEzKIEoR9b1ZEkODNNxEQ2AVzkV9Qzu7/Mc5BE2LNG8FJjlMReTRF3Jy9M7lMex5r7uO
         QoKMzuaWJ+lOPwsnerBwIlhbJbJ/W+scbooc3biQwsWurJnCexjTn/Q2ZUb5HegCEvX/
         k4GA==
X-Gm-Message-State: AB4q+uGN/Fd8e+YEFRKVOBim0vYmn37kiRh/Gc9lnv7y8By/Xmp4ibxB
	kqwhorPPgLS50E825IkmGDBCZyIYGk77wMZjLzSYRqOhffQU7jMdA/Ih
X-Gm-Gg: AZFdTZeGuzQ3zkl/Qm/CXIfrrdOky3CGEtrRBfTEdrVQ0gk1OjHN0rKHPyovQJNcPL0
	q0wPaUXiDm4GLUALNNPqYVJee/YfopWuezAXU8etKKKKI+dLDFu4XwGTI7/ayHHdoLB/0SpOElT
	qZpMfHxpLIvKT/a23K9cLXW0c9cipsBS2IUXWY+0SWkqlGY0M6GXrEnl44QJpIeNMGUhKglDess
	DWyy97OXff6l0EDBF+zHF6Eh68/Dbn6SvFaj21WlXW1qecbCuPkhFefCd9sRuY+gJXa/b1DPPZ+
	kmJZewJEexVXUWsQHO2Z+TYXRlGjD32YIJv1mLerl57b2miT/TtXfgLBOV0TuqsHiOkYibjJZKx
	QoBHmpLp/4dsRz9rVBeVildhO08t0dnTC+sDVmye0xMH+OqN7NGczk97OVwhlq4nRj245J/AVim
	pyQeuJezaTaA5khdrW9HyTZFq3KP5L7Y86TCEQ51dece76L3Uit0Yn9xuLIu0xV11WI3Vg+s4L0
	0WG896+LKxkx0uHn89VOleDNo0+Pyvv5extKfgT5l1sA/tC34im0Ezcd1OMEsok9Vsxx7rt2rzC
	u2li3z7uiVRs63QWatE27VQmwHXjC9+mjabsHZM79z+leTuOdrCDhSaE4sFnZk3l9jQrNd5XIUr
	ZpP4MVHiQAYOsmL2i7QUZD+H3PA4=
X-Received: by 2002:a05:6402:c50d:20b0:6d6:bc7:179d with SMTP id 4fb4d7f45d1cf-6d60bc7197bmr7862665a12.34.1798832708247;
        Fri, 01 Jan 2027 11:45:08 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm9883885a12.12.2027.01.01.11.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:45:07 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 2/2] kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge
Date: Fri,  1 Jan 2027 20:44:29 +0100
Message-ID: <20270101194429.798828-3-luciferalinux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101194429.798828-1-luciferalinux@gmail.com>
References: <20270101194429.798828-1-luciferalinux@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Modern Debian releases (Debian 13 Trixie and later, DEP17) enforce a
usrmerged filesystem layout where official linux-image and linux-headers
packages install kernel modules and build symlinks under /usr/lib/modules/
rather than the aliased /lib/modules/ path.

Update scripts/package/builddeb to install non-UML kernel modules and the
headers build symlink under /usr/lib/modules/${KERNELRELEASE}/.

Signed-off-by: Koenraad Koster <luciferalinux@gmail.com>
---
diff --git a/scripts/package/builddeb b/scripts/package/builddeb
index 5fdc9ea0d..b407da2f3 100755
--- a/scripts/package/builddeb
+++ b/scripts/package/builddeb
@@ -35,11 +35,10 @@ install_linux_image () {
 		${MAKE} -f ${srctree}/Makefile INSTALL_DTBS_PATH="${pdir}/usr/lib/linux-image-${KERNELRELEASE}" dtbs_install
 	fi
 
-	${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}" INSTALL_MOD_STRIP=1 modules_install
-	rm -f "${pdir}/lib/modules/${KERNELRELEASE}/build"
-
-	# Install the kernel
+	# Install the kernel and modules (Debian 13 / Lucifera usrmerge /usr/lib/modules layout)
 	if [ "${ARCH}" = um ] ; then
+		${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}" INSTALL_MOD_STRIP=1 modules_install
+		rm -f "${pdir}/lib/modules/${KERNELRELEASE}/build"
 		mkdir -p "${pdir}/usr/lib/uml/modules"
 		mv "${pdir}/lib/modules/${KERNELRELEASE}" "${pdir}/usr/lib/uml/modules/${KERNELRELEASE}"
 		mkdir -p "${pdir}/usr/bin" "${pdir}/usr/share/doc/${pname}"
@@ -47,6 +46,8 @@ install_linux_image () {
 		cp ${KCONFIG_CONFIG} "${pdir}/usr/share/doc/${pname}/config"
 		gzip "${pdir}/usr/share/doc/${pname}/config"
 	else
+		${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}/usr" INSTALL_MOD_STRIP=1 modules_install
+		rm -f "${pdir}/usr/lib/modules/${KERNELRELEASE}/build"
 		mkdir -p "${pdir}/boot"
 		cp System.map "${pdir}/boot/System.map-${KERNELRELEASE}"
 		cp ${KCONFIG_CONFIG} "${pdir}/boot/config-${KERNELRELEASE}"
@@ -147,8 +148,8 @@ install_kernel_headers () {
 		"${srctree}/scripts/package/install-extmod-build" "${pdir}/usr/src/linux-headers-${version}"
 	fi
 
-	mkdir -p $pdir/lib/modules/${KERNELRELEASE}/
-	ln -s /usr/src/linux-headers-$version $pdir/lib/modules/${KERNELRELEASE}/build
+	mkdir -p $pdir/usr/lib/modules/${KERNELRELEASE}/
+	ln -s /usr/src/linux-headers-$version $pdir/usr/lib/modules/${KERNELRELEASE}/build
 }
 
 install_libc_headers () {
