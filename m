Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166151;
	b=VKvxHAPIAWNQ8XsFnKPZhxlEMGhHf4Y1AbJcbJmde9s7EvkAsQNgmo1H/ufigrNGkPT4
	 5Bf8q94VuEvovGjormEf27mMJY1fuyMZfZN2P2HDQY2eR4CcXe1TnNMhiWbeNv8OlDB/1
	 pK6hHs3HXy79nhxkP0+O8YyH9MkVXI68wT3SYRS0pSUDVdHAoMsZK14YgBAtmbEBLj3+I
	 92OivxgJ4dCSuZsG3LkTuotGtrTWLcIUpXUSiJgpWiVcLKdXbr6pIGH8a6bjQJRLSONtS
	 c+Nq8iZbWyxJED+caoQGqFza816Wd+yTYqm2VVGacsUmwM8ddFK0CIw5MxhHj8VaaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Dp0ptmMH9AiAjl0PEJod+jV7CN0+3XiY2yqBiZ8AFM4=;
	b=dCYksHnHy8TJC9GDc3BZO2+E04sSxkZiU3giLu2SHypXoICI0+1o8q9TtMj4KGWCYfsH
	 FDS01rO0HQolHkiUC8xtbOIo00iYba3PCh9NkTS62yO0157elEVwp4iSV5HL+cuKbGq+w
	 iyllsu2VSlUL8SJTxPrbjoY8fdk3SCgNys9aVHJyK43mnaRLn40STVhNTxtM1vydVYNqH
	 k1SlSs/P01X35Mer0J28S0wvTVmExlsAiOV2V1qrR/I9ge77LtIDTCoyPWqkbBNsNsIAC
	 B/oQzEcmrfbWQUCLtXVtuuuVMECaUs3J/PB4kBt9aBIYaCqR7/e9UKfBIRK0gZpDCsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CsEXZupg;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF039606A322
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 23:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF039606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CsEXZupg
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386df943355so4114218eec.1
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 15:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796166150; x=1796770950; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dp0ptmMH9AiAjl0PEJod+jV7CN0+3XiY2yqBiZ8AFM4=;
        b=CsEXZupghMPgK/D9rxq7HPsGRdM0KeFA+GCZ7Sq0B/uoSq6PohDNPwKcy5eee0XHcp
         DvuCswkHIehztzhsVGWWIduy/ZI5ulYH7uTO20E9NkUwFqXZGINDowaEViPxBzxQ9lcI
         YjJz5HCdVWkweRqne/crWzO/Z77sYAhC1eEjuyRWZkQsg2Gi+R8XVLQ5jylBCYAGO5u4
         aHkGcbgO3RV0g5mb7KRqvlNZ523wDbSYvCsJxE7zwgDxy+g3ADeVGyMwQj4zUHjcUnr7
         W3VnZy1fkNMbRRdQPEKYY0gyAbZSZUsDG4zYgxaSn1jm54f23e5N2CBSxhUpSwVUGnOq
         t6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166150; x=1796770950;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dp0ptmMH9AiAjl0PEJod+jV7CN0+3XiY2yqBiZ8AFM4=;
        b=fEiI/GjFwxeyfQZ7UC8ARnNvchuU7whz7rgv2C/R3wLjLEbvcWzOfW6WtgLOaKN9w+
         iqnRA+cqUBRjtMfyGm8iQoYxLWOBp2pv4PIeHbdocC7Xi47DM9niUbFhi3e3//6b7Dxq
         PHpisMnsnFb/IpXjj+Y5KF9BhI+wdi3qzUrCMaguRp1WxXzxrAR80HrM4QJ5dpJvP+c+
         v8377Z6JHIahXZD4ynD712SJSvBgmgldtPfMYtksVsMO19i4NIiq2w6Ee18JR9O1gCuI
         3dAMh5JbOhl9AOxrm/CNW+GM1H2M8hONXrStLSk13hpSJOYBtZ/Hr8nlu5CcJDXij5kj
         zADg==
X-Forwarded-Encrypted: i=1; AL+hErESTW7DDFluJj91VUU0vXp2ohGfZ6GEO3GGNC9sW3yo78fbxaMv60sby9e5DbMIbXb0BdF5vJAx12GjkUA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UAYFmsDmcouXLNCi03eyd/h6fwXiYQl1aLcpXlgMEckWtZoq9
	QO1dyTHYjJMXn7EYoTwXHr3gRnKHayP42Nme3I+hxP1SvY4vYgts49Gy51ZGfczAEDAiEI57vc3
	m96/D
X-Received: from dyco9.prod.google.com ([2002:a05:7300:51c9:b0:386:c6ca:4211])
 (user=yabinc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:d18b:b0:386:b4f1:dab0
 with SMTP id 5a478bee46e88-386b4f1e04fmr29595198eec.1.1796166149336; Tue, 01
 Dec 2026 15:02:29 -0800 (PST)
Date: Tue,  1 Dec 2026 23:02:28 +0000
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201230228.579036-1-yabinc@google.com>
Subject: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
From: Yabin Cui <yabinc@google.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Rong Xu <xur@google.com>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yabin Cui <yabinc@google.com>
Content-Type: text/plain; charset="UTF-8"

When CONFIG_PROPELLER_CLANG is enabled without
CLANG_PROPELLER_PROFILE_PREFIX, Clang and LLD emit non-SHF_ALLOC
.llvm_bb_addr_map metadata sections (along with .rela.llvm_bb_addr_map
relocation sections and, on arm64, associated $d mapping symbols in
.symtab) into loadable .ko modules.

These sections must remain in the unstripped build-tree .ko files so
offline tools such as llvm-propeller can generate profiles from them,
but they are unused at runtime and inflate installed modules when
INSTALL_MOD_STRIP=1 is passed to modules_install because --strip-debug
only removes standard debug sections. For example, across 405 stripped
arm64 modules in a 6.18 kernel build, leaving .llvm_bb_addr_map, its
relocations, and associated $d mapping symbols behind adds ~4.2 MB
(~5.7%) uncompressed.

Append --remove-section=.llvm_bb_addr_map to the default strip options
in scripts/Makefile.modinst when INSTALL_MOD_STRIP=1 and
CONFIG_PROPELLER_CLANG is enabled. Stripping inside cmd_strip runs
before cmd_sign and module compression, preserving appended module
signatures and compressed outputs while leaving custom
INSTALL_MOD_STRIP values unchanged.

Both llvm-strip and GNU strip support --remove-section=<name>, remove
all .llvm_bb_addr_map sections along with their .rela.llvm_bb_addr_map
relocations and associated symbol table entries, and exit cleanly
without warnings when .llvm_bb_addr_map is absent (for example, when
building with CLANG_PROPELLER_PROFILE_PREFIX).

Update the INSTALL_MOD_STRIP descriptions in scripts/Makefile.modinst,
Documentation/kbuild/kbuild.rst, and Documentation/kbuild/makefiles.rst
accordingly.

Verified with out-of-tree LLVM=1 builds and modules_install on x86_64
(both llvm-strip and GNU strip 2.47) and arm64 (non-LTO and ThinLTO)
with CONFIG_DEBUG_INFO=y and CONFIG_MODULE_SIG_ALL=y:
- Unstripped build-tree .ko files retain .debug_*, .llvm_bb_addr_map,
  and .rela.llvm_bb_addr_map.
- Installed .ko files with INSTALL_MOD_STRIP=1 and
  CONFIG_PROPELLER_CLANG=y strip all of those sections (and associated
  arm64 $d symbols) while keeping valid PKCS#7 appended signatures
  (unsigned prime_numbers.ko shrinks from 8384 to 7608 bytes on x86_64
  and from 9168 to 8376 bytes on arm64, matching CONFIG_PROPELLER_CLANG=n
  installed sizes).
- CONFIG_PROPELLER_CLANG=n passes only --strip-debug, and custom
  INSTALL_MOD_STRIP=--strip-unneeded overrides the defaults.

The patch, documentation updates, changelog, and build/strip
verification were prepared with assistance from Gemini based on the
problem description and proposed fix.

Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
Signed-off-by: Yabin Cui <yabinc@google.com>
---
 Documentation/kbuild/kbuild.rst    | 6 ++++--
 Documentation/kbuild/makefiles.rst | 7 ++++---
 scripts/Makefile.modinst           | 8 ++++++--
 3 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
index e71a692a559a..6fd22b0af069 100644
--- a/Documentation/kbuild/kbuild.rst
+++ b/Documentation/kbuild/kbuild.rst
@@ -270,8 +270,10 @@ INSTALL_MOD_STRIP
 -----------------
 INSTALL_MOD_STRIP, if defined, will cause modules to be
 stripped after they are installed.  If INSTALL_MOD_STRIP is '1', then
-the default option --strip-debug will be used.  Otherwise,
-INSTALL_MOD_STRIP value will be used as the options to the strip command.
+the default option --strip-debug will be used (along with
+--remove-section=.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
+enabled).  Otherwise, INSTALL_MOD_STRIP value will be used as the
+options to the strip command.
 
 INSTALL_HDR_PATH
 ----------------
diff --git a/Documentation/kbuild/makefiles.rst b/Documentation/kbuild/makefiles.rst
index 535d30eef59a..69c8a8da6544 100644
--- a/Documentation/kbuild/makefiles.rst
+++ b/Documentation/kbuild/makefiles.rst
@@ -1686,9 +1686,10 @@ INSTALL_MOD_PATH, MODLIB
 INSTALL_MOD_STRIP
   If this variable is specified, it will cause modules to be stripped
   after they are installed.  If INSTALL_MOD_STRIP is "1", then the
-  default option --strip-debug will be used.  Otherwise, the
-  INSTALL_MOD_STRIP value will be used as the option(s) to the strip
-  command.
+  default option --strip-debug will be used (along with
+  --remove-section=.llvm_bb_addr_map when CONFIG_PROPELLER_CLANG is
+  enabled).  Otherwise, the INSTALL_MOD_STRIP value will be used as
+  the option(s) to the strip command.
 
 INSTALL_DTBS_PATH
   This variable specifies a prefix for relocations required by build
diff --git a/scripts/Makefile.modinst b/scripts/Makefile.modinst
index 9ba45e5b32b1..1cef4b4485cd 100644
--- a/scripts/Makefile.modinst
+++ b/scripts/Makefile.modinst
@@ -75,12 +75,16 @@ quiet_cmd_install = INSTALL $@
 #
 # INSTALL_MOD_STRIP, if defined, will cause modules to be stripped after they
 # are installed. If INSTALL_MOD_STRIP is '1', then the default option
-# --strip-debug will be used. Otherwise, INSTALL_MOD_STRIP value will be used
-# as the options to the strip command.
+# --strip-debug will be used (along with --remove-section=.llvm_bb_addr_map
+# when CONFIG_PROPELLER_CLANG is enabled). Otherwise, INSTALL_MOD_STRIP value
+# will be used as the options to the strip command.
 ifdef INSTALL_MOD_STRIP
 
 ifeq ($(INSTALL_MOD_STRIP),1)
 strip-option := --strip-debug
+ifdef CONFIG_PROPELLER_CLANG
+strip-option += --remove-section=.llvm_bb_addr_map
+endif
 else
 strip-option := $(INSTALL_MOD_STRIP)
 endif

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog

