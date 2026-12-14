Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276171;
	b=YuyxcxBklIyYnJgDFIERI70jfN7Bx/aXhf7U326rOIHeF6HczkOyZRCiOHpoyIu8fPbw
	 fjcYAtBGK3yp390oPU3vxAT6XuKTdFNgd7ZGjCTxbYh0vP8LYh1llNbEPqaVEXPvjVl1+
	 dC9aAeZDltCY4c1uemPDU/K/+rw9UoCLAs7u6inJ6CYMqHpPG+sPY9yxOF8JLiR4BiQHP
	 yqkTqgKQWQREMY22L6OC4gwDBgnfS4GGi5ncaXz+Bx0p9gpfy8L8H2/RmiuyQIEqIjjDl
	 AKdrtZ3LaaIQb4dfrnYCh+P4aszDWO88HYH0MyftXP2kf4ZLMp/NyrB0MkkoaHD/gWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=DR+hM0WBxe2MKjMs3lVKzhUFVV+W4+tPYj2tZAT5Oug=;
	b=huTk11e6Ihkz9ytbrAbBqrBnEqn7Pf3TFP7a32DJHKsOWJ80XRqUepcqKfWrfop8jdxb
	 vZo3q13VPsg5NINGyRPpcSusRRjcRF1ZElVvPzezw5NP+WUnNzcbKELGC8/SE75QSm/aS
	 k4YIn4DiRYYnaw3W0RKEoXJLOjFhpoToI0PlR3vwT99+CQhwKjgRoHK0O7o4rHfx7t6vq
	 yuuAMiJf8qCal7gpSeEA46eQvstn7QrdKKWNr7OEHaDtI7KD0dnLJYF4OZsRZxrOXUPHY
	 U/oUjTJkcUNjAQaZ41hTZgZZoFH83PhdKYLyeLyTmTbwGt8EJoDNXEBDiFs6DmVABpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k4VZHoLO;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56A4606A32D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k4VZHoLO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276171; x=1828812171;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DR+hM0WBxe2MKjMs3lVKzhUFVV+W4+tPYj2tZAT5Oug=;
  b=k4VZHoLO/E0kt4hl0EwXlw1znIHK1YlIFG0ykb04Vp3GyvwqQ86v6iRj
   fyF2Ggppu1qPiBRZlY2f2VLcOsYx+us6pHdTx5RkwRkj07mc5M+Uqv5pG
   AFwPm5zqsvLrndZ9CcTFonvJd6t2zPIQlewXwYod2h334mPGKDXMlN8g4
   cmV0aY+Jefl0Gi3NMrZ4azNu8SFv3u6n4obIORZXhg9Esq8mbp4JIAa+9
   sXHMd5apfYeum589Vnpvt41qv9pTc4Br58wLEb0Ap+kNk8ACg1z3slim2
   EuWizLyX2sb4dmxkXhIJu/bMQ1DSCOqqnrdD1E0dNNxTsYOcFGhSnEWfN
   Q==;
X-CSE-ConnectionGUID: QI0xn9+zRXavShEQL1+86Q==
X-CSE-MsgGUID: NnzR4SyMRWWh1QskH5kHIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6168529"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6168529"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:22:50 -0800
X-CSE-ConnectionGUID: 1J3QVj9bQ6mwVVllvESRhQ==
X-CSE-MsgGUID: ufmJWQ4gTFGBx5qmMq16Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16541477"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:22:47 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com,
	ryszard.knop@intel.com,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Subject: [PATCH 3/3] drm: remove local Makefile header test and Kconfig
Date: Mon, 14 Dec 2026 21:22:25 +0200
Message-ID: <1de626470f10fe7744321ec0c9b1a7ba3fa1665a.1797275828.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797275828.git.jani.nikula@intel.com>
References: <cover.1797275828.git.jani.nikula@intel.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit

Since commit 26d665bef44f ("kbuild: add header check facility as a
manually run static analyzer"), there's no need to carry local Makefile
hacks to run header checks. Remove them, along with the DRM_HEADER_TEST
kconfig option, and the recursion into include/drm/Makefile. Linus added
the depends on BROKEN to the DRM_HEADER_TEST due to the generated
dependency tracking files.

For the same effect, run:

$ make HEADER_CHECK="$(find drivers/gpu/drm -maxdepth 1 -type f -name '*.h') drivers/gpu/drm/display include/drm" headercheck

The upside is that the above is generic and part of the kbuild
Makefiles. The downside is that you have to run it separately, as it's
not part of the regular build.

Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 Kbuild                        |  1 -
 drivers/gpu/drm/Kconfig.debug | 11 -----------
 drivers/gpu/drm/Makefile      | 18 ------------------
 include/Kbuild                |  1 -
 include/drm/Makefile          | 18 ------------------
 5 files changed, 49 deletions(-)
 delete mode 100644 include/Kbuild
 delete mode 100644 include/drm/Makefile

diff --git a/Kbuild b/Kbuild
index a6a0192dea08..1f68c6571c9a 100644
--- a/Kbuild
+++ b/Kbuild
@@ -114,4 +114,3 @@ obj-$(CONFIG_SAMPLES)	+= samples/
 obj-$(CONFIG_NET)	+= net/
 obj-y			+= virt/
 obj-y			+= $(ARCH_DRIVERS)
-obj-$(CONFIG_DRM_HEADER_TEST)	+= include/
diff --git a/drivers/gpu/drm/Kconfig.debug b/drivers/gpu/drm/Kconfig.debug
index b909cd0a619f..591104f0af6a 100644
--- a/drivers/gpu/drm/Kconfig.debug
+++ b/drivers/gpu/drm/Kconfig.debug
@@ -25,17 +25,6 @@ config DRM_WERROR
 
 	  If in doubt, say N.
 
-config DRM_HEADER_TEST
-	bool "Ensure DRM headers are self-contained and pass kernel-doc"
-	depends on DRM && EXPERT && BROKEN
-	default n
-	help
-	  Ensure the DRM subsystem headers both under drivers/gpu/drm and
-	  include/drm compile, are self-contained, have header guards, and have
-	  no kernel-doc warnings.
-
-	  If in doubt, say N.
-
 config DRM_DEBUG_MM
 	bool "Insert extra checks and debug info into the DRM range managers"
 	default n
diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
index 2c6bc093a923..4a9b8ecb97ef 100644
--- a/drivers/gpu/drm/Makefile
+++ b/drivers/gpu/drm/Makefile
@@ -238,21 +238,3 @@ obj-$(CONFIG_DRM_SPRD) += sprd/
 obj-$(CONFIG_DRM_LOONGSON) += loongson/
 obj-$(CONFIG_DRM_POWERVR) += imagination/
 obj-$(CONFIG_DRM_VERISILICON_DC) += verisilicon/
-
-# Ensure drm headers are self-contained and pass kernel-doc
-hdrtest-files := \
-	$(shell cd $(src) && find . -maxdepth 1 -name 'drm_*.h') \
-	$(shell cd $(src) && find display -name '*.h')
-
-always-$(CONFIG_DRM_HEADER_TEST) += \
-	$(patsubst %.h,%.hdrtest, $(hdrtest-files))
-
-# Include the header twice to detect missing include guard.
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = \
-		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<; \
-		 PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(if $(CONFIG_WERROR)$(CONFIG_DRM_WERROR),-Werror) $<; \
-		touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
diff --git a/include/Kbuild b/include/Kbuild
deleted file mode 100644
index 5e76a599e2dd..000000000000
--- a/include/Kbuild
+++ /dev/null
@@ -1 +0,0 @@
-obj-$(CONFIG_DRM_HEADER_TEST)	+= drm/
diff --git a/include/drm/Makefile b/include/drm/Makefile
deleted file mode 100644
index 48fae3f167c7..000000000000
--- a/include/drm/Makefile
+++ /dev/null
@@ -1,18 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-
-# Ensure drm headers are self-contained and pass kernel-doc
-hdrtest-files := \
-	$(shell cd $(src) && find * -name '*.h' 2>/dev/null)
-
-always-$(CONFIG_DRM_HEADER_TEST) += \
-	$(patsubst %.h,%.hdrtest, $(hdrtest-files))
-
-# Include the header twice to detect missing include guard.
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = \
-		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<; \
-		PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(if $(CONFIG_WERROR)$(CONFIG_DRM_WERROR),-Werror) $<; \
-		touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
-- 
2.47.3

