Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276164;
	b=kXyMirKM0DkKhm5D8WO5fOiqnmcVnRORVQYQvcUHBMOFPZdZLru8PY80MQqk2tfdFZTF
	 7ZC2LLy7/+rekp2LVLUoS/+a+BqVZHu1d7uECZuyTFnj4tqs7j0uS3Tj2VlTHrxPwOxVy
	 gzvV2WpASA7aDE/tju89ZxCEjJDnOBOz+f69D8mY29JK1hnGoFeVBDgJoiYgLQ8vNtOuc
	 6ks4KO2xfmNEdquAWLf5Ks/mUmduDDQXkWk38OzXizGogEcZL/T7DlmCjyoErb9fK1H1R
	 aPxPpi4Za1uKcQfPCNy21K343r+JpBZL+S8WO/JAnast7MC5Zsw/p4xpElDgjz88scA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276164;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=xW81MOjnhxj5tihTWpq36NK7y7Dq+UJaitau4GFSYYc=;
	b=mJMDW08a12JY/4BcEwyGBHnNxRym3Ecut24nXBI2ZvWmHrjOSwmKTcA+fsnHiBjAYk8h
	 BY7xMR444ZisDzmOyYp+oocGuRaIrzAQthNNTOXTGejDWoa6JJ7ZOuPTZ3rnArhB0dcQt
	 laMH5z40yst2xfgVJdWRQR/YKoobZ+jPX0SUzun4v0e0ei79j/3XJ/zLE9zddpP9pVgCB
	 9MqJpk8b5px3eGlNq4k1ixtvhjVbzO/fiSHEAI+G6GwODZaKDKru5y6YWaaJLtbuQt/wS
	 7bB6FbW2vI0gDlRdOG9JsvhS9JVMLf93JV2QBt4PHT5Dr2yQVHdCoFHVNi7zzVkWBuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gCYL/Tyi";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D2C606A31F
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gCYL/Tyi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276165; x=1828812165;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xW81MOjnhxj5tihTWpq36NK7y7Dq+UJaitau4GFSYYc=;
  b=gCYL/Tyi4H35thHW/3b+BksMnonQHXl/5VdjwUa/3KnnovK9g0/VUjO5
   aVECYF4DmK0Yi1zXqpM1rQZjp90W89ThQ6XKavZwYV6bo5J/oBaFoTqIR
   vjtlvcwUNDQOerX8DG7DXLOXTUAYgV3LVPBmEH55gDuwr5INa/0mhjbEJ
   IFsRCsirhicOUxC9RqD81ipgVqth1UQDySp4foecvdcT678CFpuck8SuA
   BxreotHSFxqUhNmBumymBeZ0N1JfUSbXc+xCYae95a9NtIDtwfdGANkQl
   pt9t4DZco1xxhqnPmpXCPehh4QFEcEHc6OSyvv8zeNknhKqNh+y7CDkdw
   Q==;
X-CSE-ConnectionGUID: +u/moxYmS+eSGMHzidW8Ow==
X-CSE-MsgGUID: FBN/+SKcRYOfa91uvnS/CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6388689"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6388689"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:22:45 -0800
X-CSE-ConnectionGUID: DdB0+upCR7y7Z4kxb1sGwA==
X-CSE-MsgGUID: 1rhafwL8RIe0XDkw3DsllQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17189648"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:22:42 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com,
	ryszard.knop@intel.com,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Subject: [PATCH 2/3] drm/xe: remove local Makefile header test
Date: Mon, 14 Dec 2026 21:22:24 +0200
Message-ID: <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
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
hacks to run header checks. Remove them.

For the same effect, run:

$ make HEADER_CHECK="$(find drivers/gpu/drm/xe/ -type f -name '*.h' -not -name 'xe_rtp_helpers.h')" headercheck

With xe_rtp_helpers.h fixed that could be just:

$ make HEADER_CHECK=drivers/gpu/drm/xe headercheck

The upside is that the above is generic and part of the kbuild
Makefiles. The downside is that you have to run it separately, as it's
not part of the regular build.

Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/xe/.gitignore |  1 -
 drivers/gpu/drm/xe/Makefile   | 19 -------------------
 2 files changed, 20 deletions(-)

diff --git a/drivers/gpu/drm/xe/.gitignore b/drivers/gpu/drm/xe/.gitignore
index 6dad8a5a2135..c9354cf0bf93 100644
--- a/drivers/gpu/drm/xe/.gitignore
+++ b/drivers/gpu/drm/xe/.gitignore
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-*.hdrtest
 /generated
 /xe_gen_wa_oob
 !.kunitconfig-display
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 3bfffdf5cbf6..59612b703e85 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -386,22 +386,3 @@ obj-$(CONFIG_DRM_XE_KUNIT_TEST) += tests/
 ifeq ($(CONFIG_DRM_XE_DISPLAY),y)
 	obj-$(CONFIG_DRM_XE_KUNIT_TEST) += display/tests/
 endif
-
-# header test
-hdrtest_find_args := -not -path xe_rtp_helpers.h
-ifneq ($(CONFIG_DRM_XE_DISPLAY),y)
-	hdrtest_find_args += -not -path display/\* -not -path xe_display.h
-endif
-
-always-$(CONFIG_DRM_XE_WERROR) += \
-	$(patsubst %.h,%.hdrtest, $(shell cd $(src) && find * -name '*.h' $(hdrtest_find_args)))
-
-quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
-      cmd_hdrtest = $(CC) $(filter-out $(CFLAGS_GCOV), $(c_flags)) -S -o /dev/null -x c /dev/null -include $< -include $<; \
-		$(srctree)/scripts/kernel-doc -none -Werror $<; touch $@
-
-$(obj)/%.hdrtest: $(src)/%.h FORCE
-	$(call if_changed_dep,hdrtest)
-
-uses_generated_oob := $(addprefix $(obj)/, $(xe-y))
-$(uses_generated_oob): $(obj)/generated/xe_wa_oob.h $(obj)/generated/xe_device_wa_oob.h
-- 
2.47.3

