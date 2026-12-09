Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800985;
	b=e3iCMSVcAv/lAMTB0kafngaSHsfKD5Qdiz3reHHriISZvQ1+1CAvONXIEbkme51hFcCV
	 MFhoBH6MYbysVv1QiimOcosEpEZB6d1HI5AR8oE4e2/IotZiKV/HXq/WRzRvV70x6lxCH
	 ZNS6w1EkXDPyVvBm2lkyWE/Oka45/YH/2shx3Dn8oITUZYAjJLtb/9KDpWWilpnYGu3Nl
	 tDhM8SnTJWsNBG1TEidjZAUkxrIbAA8DPQEcbg4LJbLnRs1BzSYnDNzCAX56XtN9GvfAd
	 uMmpIyesyOC/X4cUo9McY/sqtA2ZTiAZ4iA+VV5sleqX1fMRZuwidW1RG1YWzOSfiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3TQbNRdaRsizHOPOiZkMIK38mGSsYWIbrjZlkzh8jHM=;
	b=yPHL/SomLmN9Z1iQA1fLwwCPQO9KPWmPJ/siXwiTqrlJA8M0FuIGj5+FPc0h+0WrpeXo
	 XZ5YZexzKkNSMaOy1ouKNx80BYvFT9xJc7uHTVCjAo+mMpsz5doKe/QmSAHfF7mk3zlQq
	 Rt7K653K6xm1n0eXvh03LkeXNWydoRz+cKUYlWD106rm5BErHxPSbhH9Sd4e31HU03NBY
	 gY79kcN+rnvlsUfXK8sOvr478v6LBUAGDjyJrcNYrAZdfbEb4beCxmkpUa9A1bGClYl/4
	 BOvv4Etzg85Fb39ERLhwNQA4NzQJPJZy9BuCb8cyhEJx0MzDjRqwreTybG+RQswLw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8FEocMw;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B302606A338
	for <linux-kbuild@vger.kernel.org>; Wed,  9 Dec 2026 07:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B302606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8FEocMw
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso930845a12.1
        for <linux-kbuild@vger.kernel.org>; Tue, 08 Dec 2026 23:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800985; x=1797405785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TQbNRdaRsizHOPOiZkMIK38mGSsYWIbrjZlkzh8jHM=;
        b=p8FEocMwUy5JeCzY5yKx3MnBBQS1NVq4+RzsYD7GQ8bvpHKmY/aZj+EwmVbFu/eHF2
         EElgMhh+E9t9LAoqB5kAWXtzRCHvpuY8rfwvwkzgbBPnqgailK/fwaNNmzKCbg8LW0Rc
         z9JF13JCvLdiBv/jn9hpA2lUerIiOqs19eBONtFekyFU6jZWSA/EpV3py/wL5wQ0drcm
         QLGURWSIZGCFHmWZt3LtXwVW7TW/9O9x0Amqnd8mi0eW1zufpc9fHsbUTivfx0u8LUug
         jkbYZHCYOl08uHz0ULeLhTbhGYZts8H9eSB1k79nyn1GonH50sGzKHBUR1Mm0B8dtMDV
         8p4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800985; x=1797405785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TQbNRdaRsizHOPOiZkMIK38mGSsYWIbrjZlkzh8jHM=;
        b=OaSq4HhkgpUB2cMLZRDfP7yhbQ8+Os1PTUv8YZt/GYmwsdeLTujvdrDRkl3XLAMgAV
         D6988UBYPY2lXXhGI52iNgjZpnKGStDDd8zTSLSnc8rG7oCtE0/5NX/Kc17APwSCtgy6
         NsMlZKboy4PLCNPe2LJfHHB8avX53jD/uMLOf/jOYHXciVyD8xDPy0Y3D/7+z6c/mPrp
         GSPaquW8mKJwg4WnSIRW6zM5fOLKfOmTLsq5nyxKD4zdW9YR+51FhlRHTIanjbj5HQ+A
         Hgs4u1LAuSBbigHThknbHOUbXo+3TyeDyM0UKDrXoxZ1dVEmyo9Xa/4sDlaoCctHcWqV
         EICA==
X-Forwarded-Encrypted: i=1; AL+hErGRfHr1dmXPasuwsl/BWoQ2BoxuMTJ4Cn07+Rg47IBeFpDI15Fv85BYmxF+Fhnc0hrfuYbYiEvUZK4Omqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hUI8toP977+YdehoirOaU/bCmKF/rCO77BxD4xhOTdh7u9OI+
	UBRGNjAnzBxbvQeQwhVUjYW87InKuQarMpHR2lbaAcDxmW/B3noA3Xcd
X-Gm-Gg: AZFdTZf5sUBLEWyt1r61Obq1vdmhlyYjlQoJI3uQk5jdTC+jzq/mpC8Iejneo4mqSyh
	a6xMQAdrcOGrJVgU/3m5ZyB0JZZo+vVXN1J7Uf/EmjBkTC47jS2jMRGYg7wuD0UPLJBNYR535rq
	Oez0nPFalataNJ3Lfqns/MqoOxhIVih0rupS1pJzpK1+h5SW/xkfp3i0Rs9oAEJR2bmWk8IcJlk
	rINT6g7BG/ZiHgtvdqidooHxH8FaRf29AHm6TWU6l/zre5u9ldYuEnWbuEKVzItFspWKXO/PXeT
	z+Gmyg4Z6MZGDX16Y/OcAh1zfitw2x8xQyVSaRJDNYrT1n1lCp5jJp11MUeUCnowcmgYoGSzAfI
	u3i1fXMROr75l/wY+xsJGLI7KQ138VitxwzI0VmD0DReRHimQpHjA1EfDxiSK1rHLjYUT7h/2WJ
	hwFVUKe0m6IZDqQxQbXlQi0iyjOmAHqNLi6AXiy2uQc0Bwjb4Acz0AyVmPN4b03BRX5iiBHIisb
	2/sZ6FUTbDna9bJtph+A6TRdYa5aI5pyq6lFNL8kP0ky7Z6WoxRNrIayvAJTo0xkMc7uRiXZbyZ
	by/ESItcRs2HIN2BlDzC1uqxcG+0W4myQsFj1xBqTns1v88kqBxNn/RgmKRQF+aZXy1vmGPZ8ZH
	BOC4mW2NSaU8jUoWBVcLGQ0+25R4c3KkFqg==
X-Received: by 2002:a05:6a20:ba84:b0:41c:6206:c84a with SMTP id adf61e73a8af0-41c6206f0c7mr1121768637.21.1796800984750;
        Tue, 08 Dec 2026 23:23:04 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.190])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm877118a12.25.2026.12.08.23.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:23:04 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v3 0/2] kconfig: randconfig: fix 32-bit KCONFIG_SEED replay and add validation
Date: Wed,  9 Dec 2026 07:22:49 +0000
Message-ID: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This v3 series addresses review feedback from Julian Braha on v2:

1. Patch 1/2 is a minimal bugfix switching strtol() to strtoull() so
   32-bit hosts stop clamping seeds >= 0x80000000 to LONG_MAX
   (0x7FFFFFFF).
2. Patch 2/2 adds malformed-format warnings, KCONFIG_WERROR enforcement,
   clock-seed fallback for negative, unparseable, and ERANGE inputs,
   backward-compatible trailing whitespace and non-negative modulo 2^32
   preservation when KCONFIG_WERROR is unset, and regression tests under
   scripts/kconfig/tests/randconfig_seed/.

Changes in v3:
- Patch 1/2 is unchanged from v2 (added Julian's Tested-by and
  Reviewed-by tags).
- Documented why `erange` is cached in patch 2/2: `erange` captures
  `errno == ERANGE` right after `strtoull()` because `fprintf(stderr, ...)`
  in the warning branch can overwrite `errno` (for example with `EBADF`
  when `stderr` is closed) before the second `if` checks `errno != ERANGE`.
- Shortened `scripts/kconfig/tests/randconfig_seed/__init__.py` from 112
  lines down to 98 lines by dropping redundant `conf.config is None` /
  `is not None` assertions, removing the `KCONFIG_WERROR` loop from
  `test_unset_and_empty()` (since `conftest.py` clears `KCONFIG_*`), and
  trimming overlapping test vectors.

Changes in v2:
- Split into a 2-patch series.
- Dropped 0b/0B binary prefix rejection and C23 notes.
- Dropped the (unsigned int) cast in `seed = val;`.
- Listed negative values in the malformed input bullet list in
  patch 2/2's commit message, and fell back to the clock seed for
  negative values when KCONFIG_WERROR is unset.
- Trimmed scripts/kconfig/tests/randconfig_seed/__init__.py from 222
  lines down to 112 lines.

Both patches pass `make testconfig` (34/34 after patch 1/2, 39/39 after
patch 2/2).

Priyanshu Singh (2):
  kconfig: randconfig: parse KCONFIG_SEED with strtoull()
  kconfig: randconfig: validate KCONFIG_SEED and add tests

 scripts/kconfig/conf.c                        | 33 ++++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++
 3 files changed, 172 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

-- 
2.53.0

