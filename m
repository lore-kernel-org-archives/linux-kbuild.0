Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275699;
	b=knEnXacnaCI1djhrWof4XWjzvuiO+JiKedtsbh0tc4VfGW6PBRfuDztlAfcjNB1dyXup
	 07a5DExezY9rZFb5xwuBG81CPrWTJ7HUoAhKxBRTTXCGxukQFS6fjP77IWm1fzJvqIbHA
	 Gkd1vZWI+0jikHHIzwusuBe4eg+QzGRAyhE5/tj/xcaXL5f0M/Dz0o8NuHF5/Xf+CB9xK
	 BNsUFbCA24dmjjMOy/HDE64HVIvUcKGj3OvZPyXLayJNSOVE67UCZal3HvO+/C8eazVY0
	 OdPvYcv15xDdczRtaC3G+RCt/5N5f41P5qRvdpAZddpu9O4fedmXuLntNRiPcmj26bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=2QfZZ4SWOG1zfmy/6xD1KtGRSjQuJ6PxDymwT0RotQ8=;
	b=VGyJX1hUoypw5ECpKKww8tVPyRTNRPwvZ/hgYFr96nwNcfGWzTwfywq2qi+lHvEaLOf5
	 pnY/On5piro7FI6ZAEsm9wP7rKAQLEjeZDRSg7ak4r+3N37DDCZBf6P88r42Z1LrWfyX+
	 yfYWIACqmIPLzTl9bPnoQyZuDjNPN34+G+Yr1Eaes2s7z0yDnmXX35blHkjOFEHOPkVBb
	 hKOiRilfkj+cR5NKCzrZadEFAj8fKZXZgvuCCfepy4wABYWU+AnDWbpqe3AiJ4TJB6EO3
	 Wrgx4f68WRo/DGh9IwE65U+ZHUenRb/Dy4ri2Whd5ZmecxJgO1CyHZmEErfZ9skWGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgDyMx1F;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274A6606A327
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgDyMx1F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797275700; x=1828811700;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2QfZZ4SWOG1zfmy/6xD1KtGRSjQuJ6PxDymwT0RotQ8=;
  b=WgDyMx1FP0hIpxTPe7KBBE6yzORG2Iw5UQ/qaPj5r4QO4GrHTUh/GT9q
   HxJFvQgZRraxjUMbr1D+3E74XQHq3qKDJ9j8nDasOBHU2futrJND4dIrZ
   OrG+YvZQTXW7gKc/Q4PhykS4K+PGYP2jeO2bPWPuDKxbxb0AymremmMze
   Qm7Upd6Pm1IndCXSRcqf3x45ytQcsnUdhnw9ixndIASDHjGFQZ7dp/Ejy
   YjdkAI1yN6R81iPazQZhlEcLLRmXWTkbpiUIXzAzpw07ARdUulVErpL1z
   ka3FK/Hia3oxbJL8nH230vRkjjG8ixwp0eo/106TDQYHWuy6NvtT1eV4z
   w==;
X-CSE-ConnectionGUID: Pyu4BF1PTm2CAHBmAiQ5dw==
X-CSE-MsgGUID: Ssgno+IpQRmpszi8nfGUTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6217374"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6217374"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:14:55 -0800
X-CSE-ConnectionGUID: xpuDuWpsSSyUaAbI4ldvJA==
X-CSE-MsgGUID: 9iVlX4PRQj66u4I1Y+/jrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18386970"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:14:53 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: linux-kbuild@vger.kernel.org
Cc: jani.nikula@intel.com,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Subject: [PATCH] kbuild: use -Werror unconditionally in the headercheck static analyzer target
Date: Mon, 14 Dec 2026 21:14:50 +0200
Message-ID: <20261214191450.1456655-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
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

Don't let the dependency tracking hide warnings for repeated runs in the
headercheck target. Use -Werror unconditionally for both the compiler
and kernel-doc to not generate the .header-check file if there are
warnings. Otherwise, you'd have to modify the header or remove the
.header-check file to reproduce the warnings on repeated runs. This is a
static analyzer target, not part of the build.

Fixes: 26d665bef44f ("kbuild: add header check facility as a manually run static analyzer")
Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 scripts/Makefile.build | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/scripts/Makefile.build b/scripts/Makefile.build
index 6127feb970c6..6526b60b8d78 100644
--- a/scripts/Makefile.build
+++ b/scripts/Makefile.build
@@ -314,14 +314,16 @@ $(obj)/%.lst: $(obj)/%.c FORCE
 # This is for 'make HEADER_CHECK=(headers|dirs) headercheck'. Not to be confused
 # with CONFIG_UAPI_HEADER_TEST.
 #
+# Use -Werror unconditionally to keep producing warnings for repeated runs. This
+# is a static analyzer step, not part of the build.
+#
 # Please do *not* plug %.header-check into any configurable targets, unless you
 # also figure out a way to completely hide the %.header-check artefacts.
 
 quiet_cmd_header_check = HDRCHK  $(patsubst %.header-check,%.h,$@)
       cmd_header_check = \
-		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<; \
-		PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(KDOCFLAGS) \
-			$(if $(findstring e, $(KBUILD_EXTRA_WARN))$(CONFIG_WERROR),-Werror) $<; \
+		$(CC) $(c_flags) -Werror -fsyntax-only -x c /dev/null -include $< -include $<; \
+		PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(KDOCFLAGS) -Werror $<; \
 		touch $@
 
 $(obj)/%.header-check: $(obj)/%.h FORCE
-- 
2.47.3

