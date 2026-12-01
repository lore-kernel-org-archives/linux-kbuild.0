Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106277;
	b=38zhBjVKmkJ6aVfSG61rzSQLT3YAruoWQPtVviAMGSC8jrJjrSzbzvGCWm1RiPy+H1jA
	 1zEalXbgwVqRyKq6YZGSN+IBb44WAgfAYu24NbuYXYQ9s9Q0qBeEfrd+3cSPdCTzA6k6T
	 Rsvb6hgNvT2CbqAyFrHOcQ6nYroDRcZkorvOZSsEO+kXEbBdM5HJWdlL40mS5EmlbLAg9
	 JeJEuCQ8PYU8IO1a7rg9Vp/6meiDoMZEHd/P3v710fW1hW0Yl7eVFqG7nNv36j62het6u
	 Bdrlv53N7VU5MjlnSGTXPmf6+uzH4fclgcGJm3jKLkM/RT6r2XVwZ2/U+jew+DRkPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zUi1eKiEqEifH2awJNjjotwySuGzqb+to6ghR22ctqA=;
	b=3zQXL6/RBxC1ULXJEWkC4aN5ON7nQSll4/5+zJdWbQM0UiKRxTkGfyRaONOqFT5UGnEb
	 r6VIhwlvbeTVTC+UISzZJEXL3u4Afx3cWvN0Md2AYYUo9oxBOWiYL+FDhzwXqrgaVeniV
	 JOIcZho10YtU776MGk4AuOpY8xbsOCSHu5SeihG2MjlihOfH6ORKLAWbVJ+8dLRdekBbD
	 0/pwrt0tPia1Pzc4pE6M8TcWnJb1hKdFIgh0gZ5TAYULREvKoq113PgXQITPrj32Gum1I
	 ozeGGA/RJlBgyPV2OqG/VYG6fSn3juxJvCSzN85tPWMnvqTI79CE0Lax8f5xM4i3nYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4WCleW;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3156D606A320
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 06:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3156D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4WCleW
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5480403b3a.0
        for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 22:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106276; x=1796711076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUi1eKiEqEifH2awJNjjotwySuGzqb+to6ghR22ctqA=;
        b=Hm4WCleWRtDJvDlZAeGb7xI9wCMdEEC96ZdbU20Anylg8m4+DypV5DSchU+K02CNxj
         /iJFXelJd4UZPPWkKsS+YzPKqOMXozjGgpzgTptiaIoA/z6hITs3bs66VCIxDUMzYAL8
         NAuD9UOrybpIp98OQ0qsSXIOBCiYNEYQvNtcJ2TwbeD1ibxtoKOY/YNldusfE/S6nhIW
         Ayee3Qs/fzQXf+rlxdmB80yQnAAjxWWpJeW6GvbP11sPGVNNk4jN1Zu82mEWMTIv65yb
         9lg+UOEd1lWzlN9DwsoWs6LUKuemPek7TasHkALUYdYRdtB7wvsC+akue7imc099d53V
         NTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106276; x=1796711076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUi1eKiEqEifH2awJNjjotwySuGzqb+to6ghR22ctqA=;
        b=jPOP6DEXMK+zOCQlqS2kdkArU9Ad7k6HYC48H38yDPORYAWb0d72soMh2HppaTQQ5M
         nfwKgTlOmgYFyc9yp1EVieXRQcDdAR5mK3uCV4l+iX4sVsJLtwweM/EYq+foioiR/OqM
         RY3zXctzZg78opT9Y7PAt0MsB6bultRCCCIUteG64RTf2GAu1/gyYHkM0oIeNkwrQ+2h
         G32qadnWQyEkuN+t74uSbJoEWJp6h002henHmnWVpIaN0JrMdwmdly+9aUgo+gKECfeM
         +PXDLTLXda1Bd8goEcrAsS//wExzB1nzsRMg0LKpgag4wzzuI+DxsJ/5cv0Vj32ZnWoe
         1raQ==
X-Forwarded-Encrypted: i=1; AL+hErGH0LpSOI+i3qEPCz4sjMrs2iKBm636K2XuEAWGRTB+43kWSYj5d91OStkdiPVlhQQB3NGIK059M5lXtR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IZCUUz/wxIiE7KbDgJ+psE4pdG/nW9ktUr+W3+lVpNLNtl3hQ
	1Fl7lTnlMxKknc5X1k30J0qSwemkXaCgLowBajwiXq1UhVlWmuZt1ntn
X-Gm-Gg: AZFdTZeLKxp0PSO/i2Vj5Zv/0Uz4cpvs/6JMvYW/QqcEJjY3AFZWwWNCkQIzosfqLg7
	lc1x3VuRRzBZWvHWb0glQn/Es/Baxz2sJBvuEj4vxsPlVVzyT1HWtjQELuOvwoJqY/rdamFslvh
	rYXAbUUzvLqjebzvC2SueTzN7AT9ka151Lh44f8QrsjmxeL5Bb7EVaDslbwABd4gyO5whjOKbkR
	OamsIaie8gYjr4Q/MSL6AM3TOnJ1B+bojhfFXrycV9uVbr3Dx6dP0RrocRiVnipDcG1QOfoRBvG
	Xn4KSoQLWQYqRK+tcgQfLmkXEoiZlygUzkNYQoUe1V0jN0ftMJobaQywh85F7wbnPt/1zbfDz27
	fIOIaecNlB7oKNEfhLZl+Rtyj/buXrlpa8PBq0A/yT7+5qqhA/obzA14mJd9ac2Qm94Sgd1+ey/
	xqX4e1xhlX8m3NLFZv5bfZSd+fsBlRBrzu9OkaecLDTyfE4BHce0jvmsQq2INV2Gjw/VZGB040Q
	p34pUKOlfpdMXqPH3pZYbXUyiXpSooEqhWVDVhIQafsdwVt1cgDQbt/1eMINdmXJ0TQt03mSbz+
	qwKrClI7AKwu1EUKzOFMYUaoWEOgbeW3NcANOIrHU62rdY2hU1VnX622LrWdCDeJmoXNB/oEJ7B
	iazKZQbInSyV0YyOJF8+l0c9zWCJd85KhTu8=
X-Received: by 2002:a05:6a00:94f4:b0:89f:c441:580a with SMTP id d2e1a72fcca58-8c87ca522a0mr34083080b3a.36.1796106276427;
        Mon, 30 Nov 2026 22:24:36 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm18719736b3a.54.2026.11.30.22.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:24:36 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v2 0/2] kconfig: randconfig: fix 32-bit KCONFIG_SEED replay and add validation
Date: Tue,  1 Dec 2026 06:22:08 +0000
Message-ID: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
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

This v2 series splits the KCONFIG_SEED fixes and validation into two
patches per review feedback from Julian Braha:

1. Patch 1/2 is a minimal bugfix switching strtol() to strtoull() so
   32-bit hosts stop clamping seeds >= 0x80000000 to LONG_MAX
   (0x7FFFFFFF).
2. Patch 2/2 adds malformed-format warnings, KCONFIG_WERROR enforcement,
   clock-seed fallback for negative, unparseable, and ERANGE inputs,
   backward-compatible trailing whitespace and non-negative modulo 2^32
   preservation when KCONFIG_WERROR is unset, and regression tests under
   scripts/kconfig/tests/randconfig_seed/.

Changes in v2:
- Split into a 2-patch series.
- Dropped 0b/0B binary prefix rejection and C23 notes.
- Dropped the (unsigned int) cast in `seed = val;`.
- Listed negative values in the malformed input bullet list in
  patch 2/2's commit message.
- Trimmed scripts/kconfig/tests/randconfig_seed/__init__.py from 222
  lines down to 112 lines.

Both patches pass `make testconfig` (34/34 after patch 1/2, 39/39 after
patch 2/2).

Priyanshu Singh (2):
  kconfig: randconfig: parse KCONFIG_SEED with strtoull()
  kconfig: randconfig: validate KCONFIG_SEED and add tests

 scripts/kconfig/conf.c                        |  33 +++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig |  44 +++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 112 ++++++++++++++++++
 3 files changed, 186 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

-- 
2.53.0
