Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422663;
	b=Z/GF7klPPWe/cYjqZmcO7prR9JwXI9hLbZjAJ9Vg/YB6lls5zZZx/+KVM1med1pv3wrk
	 81CQeNeyjwvp6vsuELGHf+OsjOT+63OIHLmWsdyO0gSAfy7BXRIgGzM2s12a2nY9g35No
	 KVS1rg0ASwDLCn2ZvhPXFj1ov5pER4h0jcJ8GbTdU1uRcy38B5wR6aBFT+Xku8momn44Q
	 ANSEdQuFRtqbWPD+AgC1fgk7VKanwOnOCuMXqSw/pAjWfbMm8LZb+XwpfkdymNYMqurjc
	 K3Q2c8/supfnnG0BbiZ0jWDgH6CTQVWdOtmE3JvL/r3vuOil9O4KCDOwXTYhf2xOsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422663;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l0DUcB+KrAkMW79gWodDkoa4CWA9U6OgVxwIFNR+CHM=;
	b=oUEF0kAgNlVvI7rVZ6K9a/8ci7jldb6nAe2xAV0JQXIMB/F0hxuPb75m6RKIvwF+H2qs
	 h6Rc8F3IUZC0D7UENT9pKONjn6juSzdQfJKDBcNqHIVM8x9AREL1V7+z5MVJuoRzXthGX
	 /vBHPY90Se0iKchWCFzYQwyu2Q9O6B0jmhruH3axn3j5ggvOSCuSR0WvidYkzNbiEOiq/
	 SopsFJjdh0EIege21D45JHgOqHDCHCv4lf8HCqrgDNr/TLsz5dngTSVZQNf5AwW9n+D/u
	 CJZsRCBjjjQmK+SR6CT8jz6BTeIpiSaBCaupaTwYxcQYHeAXMZba+4Rc/e+w/kYpQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=IuEyKpXJ;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161B1606A326
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 12:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161B1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=IuEyKpXJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797422659;
	bh=JP+4eADD7xGVdNlEf4iBevuq5OxY1Fv0kt+9wYrIbrI=;
	h=From:Date:Subject:To:Cc:From;
	b=IuEyKpXJkie6QFQSO6DwBSnhCE5tqOBLbYjMilsgy7wgfSAEwLQfAt+KeWEQStCFz
	 Mc9EORM59pVNZ2iUWgHK3Ru83AOoN4Pga7njB9hql4oPMTXxY5igvJM2a7DRUDeQM8
	 fwXCwkAsOyIXvc+D+JOBykOc3FhYNe97f0KyKaio=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 16 Dec 2026 13:04:13 +0100
Subject: [PATCH] kbuild: inhibit all Python bytecode writing
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBG4as0s3YSwIaoVzEuBP7aUQMNUGPT9
 O6iLr/FeysVZEGhU7dSxkuKpNigdx358RpvYAnNZJSx2mjLDzfLM/C01DFFdkuFTwFs/V71vTo
 iHAZq8ZQxyPs3Pl/+LrO7w9fvjbbtAyK2JYV6AAAA
X-Change-ID: 20261216-kbuild-python-bytecode-6c304409ed8f
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Manuel Ebner <manuelebnerli@mailbox.org>, 
 Sami Tolvanen <samitolvanen@google.com>
Cc: linux-kbuild@vger.kernel.org, 
 Aditya Merchant <adityamerchant08@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422659; l=1603;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=JP+4eADD7xGVdNlEf4iBevuq5OxY1Fv0kt+9wYrIbrI=;
 b=XFcqi0cZe9JaFALquHNw+j458SdwjmMF3J2qMd0L/QfG1AVfEl2Fdb67+GJawHOl1iA5V1E4S
 k0QqKLtjNp1Derl7fa2W0k/ZB59/Sn7OnjNcZ+Z1fxZboIZjRtFL5kb
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

By default Python will write bytecode of imported modules next to its
source file. This is undesirable in kbuild in general and specifically
it modifies the source directory in out of tree builds.

Currently the problem is solved on an ad-hoc bases by prefixing a few
commands with PYTHONDONTWRITEBYTECODE=1. This is a lot of work, ugly
to look at and still many places are missed.

Solve the problem by passing '-B' to the Python interpreter centrally.

Use '-B' instead of exporting PYTHONDONTWRITEBYTECODE=1 from Makefile
as it is shorter and also obvious where to place the change in Makefile.

Fixes: 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if available")
Fixes: a8cccdd95473 ("init: lto: ensure initcall ordering")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
I did not yet clean up the existing PYTHONDONTWRITEBYTECODE=1 in the
tree, as I actually have a better solution for KERNELDOC in mind.
Also this patch should go in as a fix.

The Fixes list could probably be extended arbitrarily...
---
 Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Makefile b/Makefile
index f60562fdd64b..d53b2565d46b 100644
--- a/Makefile
+++ b/Makefile
@@ -561,7 +561,7 @@ YACC		= bison
 AWK		= awk
 INSTALLKERNEL  := installkernel
 PERL		= perl
-PYTHON3		= python3
+PYTHON3		= python3 -B
 CHECK		= sparse
 BASH		= bash
 KGZIP		= gzip

---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261216-kbuild-python-bytecode-6c304409ed8f

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

