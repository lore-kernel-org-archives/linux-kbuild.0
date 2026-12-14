Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290769;
	b=3YW3NFwsXm14dvEaNddrmtc4picoGbIzWTak+k9ZO8sxbDLM1c78roSi/HLNe1aYLzZL
	 XlYVmokJiIVSMvF7nuh/BXvxQQNBrPn7hl88RHn711H7D2Z9U/yvh3MMwUphioYN8fl5q
	 fcvryamR+/0fl9uDlHjuf6xcK5V9AoBAJ4n/v3SpVTkCqoqOVylJP9RXUhB6aj0r7dMkW
	 +ledCBTgXMsiNK7O5m47usaQHmcPuLFYhztIqoZKoor/G4yoHLfXC8TPJ6rzxxtAl/Ct6
	 erG+udsW8ERLd/bOGZnsFs0zz+Fcbr1w0V80ADfnnavRvFbkcpJJCFZlZofZ9MYwTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Organization:Content-Transfer-Encoding;
	bh=+M7M6HxnlK0XgdJ+/GCOynTIW7C/Eab0RERZXryz5ec=;
	b=ASIBNgsnnpCmsN5TuirypGSWYhYOumqLPLHSO7ewLfNn/JbKigyGfAIBko9HvHn1sxMw
	 fE9ilWerg+H4CcShXTx3yJy6b7rik83xo1XRtvyQmJREKE6PPYTOUaGcpEkBwBlUWIhfc
	 T/hyvQ4NITvf2TkpdqJEa0UFHba8i8+84K0ewGzYP6QA61JR0K9zZvOMxCHU/CQHlYs/f
	 jbuNOhX5kn+vRwtYqgQINanTWEU8vOkA6d4Bm8gnTKMyHelS/TUINZbfFxWKVU9PQRgSY
	 n7jdf3MfdtY5bHG/4GgV+kvfZK/1QYVzErsnXToTLOoWRwbfntNO6yIPDU4/xBd0xIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ct5A30zY;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87158606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 23:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ct5A30zY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797290769; x=1828826769;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+M7M6HxnlK0XgdJ+/GCOynTIW7C/Eab0RERZXryz5ec=;
  b=Ct5A30zYKIAGHGTZjg5ESkQyZYUBhPh/04QJMb20a4ur2sei/nC3K58d
   l5hyi0HHDsmddrhCyjpOWBisXxFTyOHSWBx31vlwHisneF13uLh4kOR1A
   p8ENtADEnlEXLZLdV1bLSfbiBWHWDVmVeJra9lGOmsj2qrwjkyvWRAtCR
   WLqsaTco+WqpImnM/fy9Phw6fipX1Gz58mzsD/Eyu/4xo7Jso7KpOvsKk
   zRVsJSPpaXo7R6boVWcv0Tm75fv/mklbz2jsYj42QNbrXAunTrO/aTWfl
   ybZDEEcYy7uanKPYLCluQM81rl+iWvVwFBKmAhQSBEvtyVYHHZUc5rc1U
   g==;
X-CSE-ConnectionGUID: kwUu8QjSQHCRPab77MJbzg==
X-CSE-MsgGUID: Rrnfc+HCSj+tOnK6Mt4f2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6248419"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6248419"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:26:08 -0800
X-CSE-ConnectionGUID: 70yjiwmHTD2sWi60iAcmig==
X-CSE-MsgGUID: qUAklA3GS/i6I9DzTw49ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16714079"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:26:06 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Jani Nikula <jani.nikula@intel.com>,
	linux-kbuild@vger.kernel.org
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH v2] kbuild: use -Werror unconditionally in the headercheck static analyzer target
Date: Tue, 15 Dec 2026 01:26:01 +0200
Message-ID: <20261214232601.1505693-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214191450.1456655-1-jani.nikula@intel.com>
References: <20261214191450.1456655-1-jani.nikula@intel.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit

Don't let the dependency tracking hide warnings for repeated runs in the
headercheck target. Use -Werror unconditionally for both the compiler
and kernel-doc to not generate the .header-check file if there are
warnings. Otherwise, you'd have to modify the header or remove the
.header-check file to reproduce the warnings on repeated runs. This is a
static analyzer target, not part of the build.

The UAPI header tests in usr/include/Makefile also use -Werror
unconditionally.

Fixes: 26d665bef44f ("kbuild: add header check facility as a manually run static analyzer")
Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Reviewed-by: Nicolas Schier <nsc@kernel.org>
Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>

---

v2:
- Drop comment about -Werror (Thomas)
- Amend commit message about UAPI header tests (Thomas)
---
 scripts/Makefile.build | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/scripts/Makefile.build b/scripts/Makefile.build
index 6127feb970c6..33a7cbcbc402 100644
--- a/scripts/Makefile.build
+++ b/scripts/Makefile.build
@@ -319,9 +319,8 @@ $(obj)/%.lst: $(obj)/%.c FORCE
 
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

