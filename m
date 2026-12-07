Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654900;
	b=3T52McORe/ZatVcF9K1Ed5oyIqH+bE5Rro7AnqFMS9h9xU48efWbFepdrteyuW5R77C6
	 SvUy+Orq4BG0YraNHgBnC5M2cO0/VE2HHDhYhGN05ZUr3o+EQ91LiYkyEZjURPFQbUVgu
	 SI5abRFUuz0HtkBckwKrfCb3Qsmx9CAUeSPSY49dwHWmJMnCrXeLB8L0ahjQCCdFdmoPs
	 /AKzdgOAyH0UgtQyC1qSNAOy+m/WhW82+BQjGtt78Ap7D1D739WWKgvuzVq93mPvjpwR3
	 xYB7n5KgKM2T1C9BPARk1nEcWROCL18KIHX3SKdKs28aBTH2in3svkFOAYysjeC8eFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654900;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Organization:Date:Message-ID:MIME-Version:Content-Type;
	bh=r+IZxgMULEPrFO6twEPBPUtZGsV3oesNVSrXYV4ipnM=;
	b=b2sMIk2gXA9KMJdjEzOR5/KOI+bzgVLAETNLUhWhT0M9SZeHYkw3cGzTAFQe2Rw4YFvQ
	 zHpafIL9QR0YeqhOaFSAaxtYaBZTUCJ0WJWTQOrt17xiw/4AblI1SlOsviNGD1t4E6edX
	 f92e8LYlq9pUGBvdzXqWVyFxvooJqYBiR8Sm4k69lMryCEV7fHEhhEh+uvTcJlTdUNMfb
	 D2aJC8YWe8yF56keAlbnyNBNCpm8zNm80NdKe2I1aQoMgJxG+6L/rwrfnDwcR1Fc9EWY7
	 abI4mDphU+DK8UUMpy1l4Y1c5av2CGQiNyuFebuMIuT4EZE++n36uyDo/WpID0cwm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jPofdwx/";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B380C606A688;
	Mon,  7 Dec 2026 14:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B380C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPofdwx/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796654899; x=1828190899;
  h=from:to:cc:subject:date:message-id:mime-version;
  bh=r+IZxgMULEPrFO6twEPBPUtZGsV3oesNVSrXYV4ipnM=;
  b=jPofdwx/CTJ07VGUl4uxfIsuO2GQHp7DqxWUphfBcTZXJVxF8uDY4eMh
   5RPK3Vpqx+ZSRqkThtUz8U+tkRmn/u60IjOYGDxUIVO396Hb3RLQ+3xg4
   NUvH0sYiFYxzE5S/ZgIZ1Fu/Gq4IuJhdW4zNYT/dE4nPnBXhxz10YB8Tz
   B7azMbkIo87KXVMIKr3GhyLRPmdWNiVUGUDudwLXBNCNm4itxwOKUWN7y
   3gSFEUtJ75BfdNCX/X4iaqsBTCplUFFzXE0YFwwVYWw2nvZMkaNAReru8
   CTJ4cyx72d3wyf1ENOD+3PP4vR/FfofxhQzVKrjR6dxWP/Yi4o1JemJbW
   w==;
X-CSE-ConnectionGUID: 0LVVGCQJTiiSGkXQabcbVw==
X-CSE-MsgGUID: AtwjGPPhQ+aHJA63IjqfUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5484818"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5484818"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:48:18 -0800
X-CSE-ConnectionGUID: E7gWYyrqTsWg5RBlvr5msw==
X-CSE-MsgGUID: PpDaVQsdRTq3IuGK3gP/9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14513783"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.40])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:48:15 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 Nathan Chancellor <nathan@kernel.org>, linux-kbuild@vger.kernel.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: kconfig transitional symbol woes
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Date: Mon, 07 Dec 2026 16:48:12 +0200
Message-ID: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


I'm trying to use the "transitional" kconfig symbols, seems like a
useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfig
and drivers/gpu/drm/xe/Kconfig.

Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
block, and that is in turn included from drivers/video/Kconfig inside an
"if HAS_IOMEM" block.

It took me a while to realize those if clauses were the cause for the
"error: transitional symbols can only have help sections"
messages. Apparently they effectively turn into dependencies for the
transitional symbols which you can't have. The error messages weren't
really helpful at all, but I figured it out.

The bigger problem is that I'd have to move the relevant kconfig symbols
somewhere pretty detached from the driver Kconfig files to not have the
dependency. It's ugly, and I fear they'll also be forgotten there.

Is there a way to ignore the dependencies for transitional symbols that
are not immediately in the kconfig description itself? I think we'd want
to use the feature all over the place in the drm subsystem, but as it
is, this requires a separate "Kconfig.transitional" dumping ground
Kconfig files included somewhere high up or similar.

BR,
Jani.

-- 
Jani Nikula, Intel
