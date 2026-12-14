Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276156;
	b=O/3/kPU1ck99PrgQKoqY/d/D0Q9roKaxrwHh7Z7OVYd/xh20QUXlkBDr7/NTmDz8qkRh
	 Krupx4viRphNUrNLLjT2CTR8loczV3rmACuEG2pM6Vgpm51gtbGGx3fG5R2TVue2ZXrvb
	 V+tyYYeacf1ZsHSLij5aGKeoaN1h0wLH7ZfPkkDaZ/igcG68qAlwW7/cihr3J3PsYCbMP
	 xMf/xKvHiAweFMbASz+rJY6ODRHuJ1IbX5CHJRGAED1ZgXxnXVYfEOcNkOKMSpxmM6ENh
	 zh5J2NYm5Mpt2zpNYQw27e44BUiyYfbOJ4n9PkUgRWwqNfI40NYSf7AjQaargWy3gvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276156;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=6rhN30HDA6HdkrDixFke6mnkoYhJzRIgzVcUJGC4PzM=;
	b=AZ5MQ3lg/JSageX+x1pwdRO+gQG5zTH+i9gPdiYiCzOjcUj1iN5yf0EcrJLa+7dZ1NMp
	 ZINMYC3gzfJXXIxg+IzKu9R9scSj9JcBNg3MVKg671ipcF4cmrqDXB5j3fJNY+/5x/JDv
	 cNVNrH/kRt1rRlG5nDa0+tlZBdIV5jA5pVeknv1kgIgRO30WfukMbfGlmZsETpRVoEs+7
	 1yKdjFn05MTb7wctfSXRti6JeJRv66+DBjHWrbtLEnCd2lxAZOc40NuORRncs0EqYi+bE
	 VB4hXfuMRSjjDMyKB2tJdAMplmbeYaZibMeVanUtMv9KkXT4gipco2Il7HsTmTYOFdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqFSNuN4;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E19606A324
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E19606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqFSNuN4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276156; x=1828812156;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=6rhN30HDA6HdkrDixFke6mnkoYhJzRIgzVcUJGC4PzM=;
  b=fqFSNuN4+4ENrG2MV+1esxkA/8vRlyVQlI5mcj8Ba+P1YkNLT+JMM7kH
   uxLduQ7ymYvXfNgUIGbKJHt7rHm7Hfe4cHtVq1J2BMHCTmm0Ly4g+3Nha
   oHYJZEilr0RkKuZsQ3+CEqxJFepPFIvdvwmoRvrDBnT+BOmAKnTTnrk7D
   Nnw67JERMo/v34MGDROrb6bnkYo7y5v2F64KRBuSlnKpAOmNha6N/T9Uh
   xP+37S+k1wLY6bwXtma9RlflwaX1n1ePq/fKKaLmnL/IGukkntQM9HnSx
   IRhOiHX08ccGxjQIBOGnoPEDyHfGF2ctTjSM3lol8OeqUppnO2ge6gAA2
   Q==;
X-CSE-ConnectionGUID: rpukOvD6T02OR2y7iIAMpg==
X-CSE-MsgGUID: pRyfd4fJSvuGQYgpLQxLGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6388679"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6388679"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:22:35 -0800
X-CSE-ConnectionGUID: AL8S92MvTaO8UEsse0vp9w==
X-CSE-MsgGUID: dWeEfq4/SS6vHHMm9qL19g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17189630"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:22:32 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com,
	ryszard.knop@intel.com,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Subject: [PATCH 0/3] drm, i915 & xe: remove local Makefile header tests
Date: Mon, 14 Dec 2026 21:22:22 +0200
Message-ID: <cover.1797275828.git.jani.nikula@intel.com>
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

With commit 26d665bef44f ("kbuild: add header check facility as a
manually run static analyzer"), there's no need to carry local Makefile
hacks to run header checks. Remove them. Details in the commit messages.

There are no functional dependencies in the patches; each should be
merged via its own tree.

For patches 1 and 2, we'd probably want to have a CI action in place to
run the equivalent headercheck target before merging this. Cc: Ryszard.

For patch 3, I guess it could be merged immediately since the facility
depends on BROKEN anyway.


BR,
Jani.


Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org

Jani Nikula (3):
  drm/i915: remove local Makefile header test
  drm/xe: remove local Makefile header test
  drm: remove local Makefile header test and Kconfig

 Kbuild                          |  1 -
 drivers/gpu/drm/Kconfig.debug   | 11 -----------
 drivers/gpu/drm/Makefile        | 18 ------------------
 drivers/gpu/drm/i915/.gitignore |  2 --
 drivers/gpu/drm/i915/Makefile   | 17 -----------------
 drivers/gpu/drm/xe/.gitignore   |  1 -
 drivers/gpu/drm/xe/Makefile     | 19 -------------------
 include/Kbuild                  |  1 -
 include/drm/Makefile            | 18 ------------------
 9 files changed, 88 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/.gitignore
 delete mode 100644 include/Kbuild
 delete mode 100644 include/drm/Makefile


base-commit: eefbc0befadd75da090b0768b3ae8c2c9f08fc33
-- 
2.47.3

