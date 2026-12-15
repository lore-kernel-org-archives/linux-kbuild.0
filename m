Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376589;
	b=BcJCRCNXMXzsJKLBDFPER5NfwnFnZjiStSdVN996rpoW+rfYqRzAUQcHvnbHhpccUQGh
	 asyY8X+/utHKmhOCALIISVVO1Pci7VKFWRT2IaaqXcgUC9PUrrZQlijkIiGOY0VCzh2YV
	 Fed0LVdBC0Efm/t9bOay++F/g9JOfQi+LrdTZ4YKXnXcif0QNjVMuNswy2wTZRK4JY52Y
	 JutiJkxLUSotNwydg8IzK6gSd5yM1TPbgl0/aCHlJGD1/MTEb0mQ+6TStCLZmPCjHhpwU
	 Dohw2m70m7PrCPkLXKlRRX1u7mM6FBFstBfhNdVEP1J1Tp+tFVwgOA54YrJfDE7eZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gil5viSK00wODZfo3FlkiCscegXziUBzAEK9vKN5CY0=;
	b=DDemRNhnEayJ9dGEuOkSaco8/pDgMtx3uiWB5MJp8IIYZ7Uh2vjyHXvxuBhhfAJz1mzO
	 wvqj3CTGz9IAqus2e/p1UU19EL6Fcks8g4UeFVXIidosyQbkap7AlekSuY5E32Tjq77OV
	 LTcYBAgNnqLhLCctQH7ZiB3/zOqCR2HFdQv8pkgL+ZqbuY9zbcyLOh7DkXhEeb0om+Cb3
	 lQyH/74JHMc28fIJYRrArOs90PxB6pyLY2ore7JNdqoZhTWxtG6/KbffLVoQXhtPWXDDE
	 +GLSIbUMmhx21DHLdsWsie/FJnVVsr/c8sos+RqpYpoMVLL5L4BU0ylcDd1E17gWdRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFQCqMdp;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05A9606A329
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 23:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFQCqMdp
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so867757a91.0
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 15:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376588; x=1797981388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gil5viSK00wODZfo3FlkiCscegXziUBzAEK9vKN5CY0=;
        b=hFQCqMdp3Frg63biDRrjnGG34o7g3bhW2VswU14dHzYlZo5sR7MMINHDqnPO+xoaMv
         BT2F01RNtfIdRvMyQtqWPp4oSC4XnW2KxJXqqXxKtwCikcL/oIdeQGcKoruT/LuqbMSB
         5r9AqY5fI6w7ju7YibPqZQNkZ7wTWYXoF8f+tA908dHsukEURBKa5Xy/qr53bkVyg9Ic
         vMMnHt61rwAXZuxwHwXlcWnH5DFTdl4/we2uCSTOuimh+cUEdMqgFneoaqsMRS8VTcGI
         rdABlG1rGg6IV7+oJMSjmzKCc2GqKg2Xd1hkt+TSGohLVtf6En8fynk5krBOrEhs9OgT
         m4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376588; x=1797981388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gil5viSK00wODZfo3FlkiCscegXziUBzAEK9vKN5CY0=;
        b=KEcySXQgPsLOJOLWywS/w4q3JxQnjc/YeXJsALD2vyo54PmHyMbsOqXgNUqabA0GF8
         SNXH4RTiymHuc9+ZzQ48gQ018vISnkwWHlKejU8Vic/BCnXeXKPNIR44Jn3dwHsi7Aye
         6CcON6CU5tnoytO382ubvrgEao8uqjXYJphyyUIqd27ErvadhNYfh7aeEE2j4U8PaO0/
         gQfOLIXPN/5m0wfBM/Uu7hLrUZ+AqCCT0z/O27iwES6DxGth21jsnUTE20EJtXaVbKjY
         CXU5GhfNIu0syYAE0uwyn3r/tpRQT66pKNCC9fKOzP89xxXwTBqF8crKF/tL/Ut49BGP
         Yrfg==
X-Forwarded-Encrypted: i=1; AL+hErFChmARggg0Tb9c9nCdvRfwz7kQdpmkFXlqBeONvbdpmEGM4NU1GV/yy2T6ZGYTkwFM/FXhd0GfNq558Yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAowSAh/SS+wzGqdU+TWkwzCCJh9RQkaS6CXRqdllJzw94l+Ew
	80CQi6oW92og/agPY3kjNhdI/R+jR8r9aXQZVqeZPVhIhGEvzh3xlqaz
X-Gm-Gg: AZFdTZeSNidvwbD6qNP4u2iy+/eHxdzHZACsmkhFxIFXSk11HBN1UsYA1hYjf1yP8LN
	nFvKzg4v5Lvb5rD3/+/6kE1x5HCEiSkjmKCFyruj1zBdRSUOIdKch/TaA3w9bzkhW89tJ3Tzy50
	lNGsAoNwkdxv2po9XvgmhFm8iv9Grrip9+6itukbIbXDXorCogo7pAV2b0T1hKgN97IVI4c7hHt
	wBQiDPtaUNFSZAfzPTKg1FQbBAfFOHoqoPlFYk9YQvuFjgEJPmuRi82EANHXRLI0Vh8bwmzpdhh
	GkuN6PcfaqG+VwC397CJCMpGS3xtLmDxdqrOx5s8C8lI6zjSKJJGXvU9pJTc3gSGuweTD+EqfSl
	uLJtNiiKRVutA0rRaxefKaGCS5rjVEYXsgc9GIbdqv4bjtOyhQvDZhqut8Gj9oRXkoECL3Ap4sa
	x21N2z8h5tjWimSl1YIbC+8FxWXAzXiKrauhMeU0Ze+izytdN907TgOlp9eNGij104AuS+DIskj
	mzCYvt7QXsj60wyTWfLD96mo5FlIiVQ//0bDau+zVRcPNUs67WSeh7hDEcgYsfX/udcroTLcDOu
	lZGpUqO071GpmFf9n8YBvzoa93W+2UzUZGqg07Jts+qRc6f1kk1IZlxiBfm7NDHaw1d0sjVhz7P
	VD2q5jFKuiiHLss6NPsoXmOwPe02G2LPTeSffBEPeDUJM7HaC6eKhEZM=
X-Received: by 2002:a17:90b:2e46:b0:3b4:a90:7f3a with SMTP id 98e67ed59e1d1-3b94619dff5mr835953a91.55.1797376587750;
        Tue, 15 Dec 2026 15:16:27 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm28889065ad.16.2026.12.15.15.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:27 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v4 0/2] kconfig: randconfig: fix 32-bit KCONFIG_SEED replay and add validation
Date: Tue, 15 Dec 2026 23:16:13 +0000
Message-ID: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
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

This v4 series addresses review feedback from Julian Braha on v3:

1. Patch 1/2 is a minimal bugfix switching strtol() to strtoull() so
   32-bit hosts stop clamping seeds >= 0x80000000 to LONG_MAX
   (0x7FFFFFFF).
2. Patch 2/2 adds malformed-format warnings, KCONFIG_WERROR enforcement,
   clock-seed fallback for negative, unparseable, and ERANGE inputs,
   backward-compatible trailing whitespace and non-negative modulo 2^32
   preservation when KCONFIG_WERROR is unset, and regression tests under
   scripts/kconfig/tests/randconfig_seed/.

Changes in v4:
- Patch 1/2 is unchanged from v3.
- Replaced `bool erange;` in patch 2/2 with `if (errno == ERANGE)
  endp = p;` and dropped `const` from `p`, as suggested by Julian Braha,
  and removed the corresponding `erange` paragraph from patch 2/2's
  commit message.

Changes in v3:
- Patch 1/2 was unchanged from v2 (added Julian's Tested-by and
  Reviewed-by tags).
- Documented why `erange` was cached in patch 2/2 (replaced in v4).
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

