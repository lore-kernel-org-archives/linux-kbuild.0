Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290026;
	b=hgUIUjbtt7Hpy3aKJbAs9ErI4BNJzlWRSuQVN3AWbPogSIPQHPyutIu4ob0haXKfBagG
	 8mwq1fkJ9siZcG+Jk7vOa0Z+Q64vAYTuYmXZU5hx9LHolZ9KTI4FJp3dw1D7fxT0cC7K5
	 MnCoBxLbjWqjhF1E7ME9xZwjF1srMw0qSnuqbu8aW2P5tGl7TrJx2T5Fs+0hNbFTgIFxQ
	 eW3bjZ5Auhkmz6aNJGWwQ/ZC9l7TT6+V/FFFGcwGT+m2VOBqbwhWHI1F8tiF54ruNHlLj
	 dwSubBiCpGWZmVn0Te+B2xUi6XnkiamwgFXs3hU/5BgTXyCxxPlDjMsOPCql8QLI7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=4yFt/Ygd6C7SwUdpIvG2aWQ92CewYbZt93Gg4PKU+aQ=;
	b=mWGfFRQYh32YhWRKgu8A52ItD8YPMWeUghRuUj1qrzQwBqtqPqnhDD+9e08CdeX0skVu
	 klwMAQLrUjX1wurnz+R5EyGNS3SXrNm37uQUv962K1FS7bu2Ltn/tTWwFk5XSHVxa6pdu
	 S+fzpHRV7Ur45nomtxdty3uV9JjGtwDG0i9NRYSlsya0cU+FYm3VpMewjSuY/SzxHe049
	 HrGpWAcdM1SkWziFPUeAOjaoCUws45O6joSN0IO4TpsvYcApZRzgMkaGeDylDX5ARBOLq
	 lckeRfv96wpBGl4SJkWwHhg+zglrwe/DHU1yOmkFucZpaBPwiRJGDcJsTmkYbzqRM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjqSfgaQ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2873F606A32D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 23:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2873F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjqSfgaQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797290024; x=1828826024;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=4yFt/Ygd6C7SwUdpIvG2aWQ92CewYbZt93Gg4PKU+aQ=;
  b=XjqSfgaQGQA2N6SOQfrFYj1ik3Jx8g0b/LRioPOtJs+pPBIwLFg1OrGI
   ImnPmUwdyZZyKVW+fPfAgEDHvz5vvon653FYlaMal5DFuc44ZNTSyB2gX
   TufvZUaj7K0qERzOiX9RoxxwtBRpn/B6Cz/7wklvxUhpDArbaEvI3DXNC
   Q5sapOdsTx4jwIwe5OGJmgcDVncUXrT+6ga8w4Dmv5cZ3n1Ag1xeszCct
   s9RaYqIOg6vOj+EvCaiRkvAy+EQzCMfdIqwfwZz9/BXez1RO9V4x7mHxL
   hzafzTHirj+h5V2yYoVlwdsumx7KWDiiexC2/nUIX1KQoOz3LISHo71NO
   A==;
X-CSE-ConnectionGUID: dxVNzb6lQpW0qMriAogYRA==
X-CSE-MsgGUID: DhiWlSPIRWO1WBkOpE0cow==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6206346"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6206346"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:13:44 -0800
X-CSE-ConnectionGUID: BOMp0WV/Qv+sB7vQjips1w==
X-CSE-MsgGUID: JijAwPoIRsiVBh5UQjN8Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17404448"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:13:42 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: ryszard.knop@intel.com, Nathan Chancellor <nathan@kernel.org>, Nicolas
 Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH 2/3] drm/xe: remove local Makefile header test
In-Reply-To: <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1797275828.git.jani.nikula@intel.com>
 <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
Date: Tue, 15 Dec 2026 01:13:39 +0200
Message-ID: <6ad15ed7ea37bfb7225ddd43dfe41b9b9021e0b5@intel.com>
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

On Mon, 14 Dec 2026, Jani Nikula <jani.nikula@intel.com> wrote:
> -uses_generated_oob := $(addprefix $(obj)/, $(xe-y))
> -$(uses_generated_oob): $(obj)/generated/xe_wa_oob.h $(obj)/generated/xe_device_wa_oob.h

D'oh! This was never supposed to be part of the patch.

-- 
Jani Nikula, Intel
