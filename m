Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302239;
	b=vOfF+cDC7YqF7anNcJWebH4BGMEG/X+t5Bo5UCn0oyrxmbYUUzd+cGCSTjsVucEnUrNH
	 ZwEqMnWgqHkRfNzM+Og6QP0C470oz+4QfVCs4rN2z6kmMo+96SlUwyujyPa9ESsnHsjCi
	 NsKgBcUzU15syLv94Do5S8ecqeMVE+kRrgOhMMNRUbQY4ESExlGxCR1Um1T/haQxMz5uO
	 5AQO17afbHDpj4XlRs+4Y+NNDkz1c+w++hNiRNFx+k8l1uhCJIZ6khIBWnFcLQzp+JgGn
	 11ruiaqFSE5NNtlPZdgZAFsk9ByzLDlL508+jDFMQOiI1rfQJHEyrOJ9I/cAsO6pggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
	b=uMPeYqjATv6AUsy3MEOlQNTAMNYWu4FreET1FYRFZ1Xxd3x8bJ4T4xk73anTWJWjFVmC
	 XJxGMnkN8HfnMlKKbCGlZaupA2TjpiOiE0zkD2rMjhnSZNmt2iHtcKeQXH9Pu6aqIqO8G
	 I+y1A+EB5/nJQY5gt5k9eeEognyue83y8wSaiXsZlnuXSNQIyZfhwaHq1ZvWTHv2FnXPT
	 QgKKfZ+VZ++pEzYFgBr798nAaIX5zLA/mAMZkaQFY0szZZf/Uhkxbsh7VLs1M1VZI5k82
	 qnTKt6R78SI3gaFMUEudgL6jlZQcr768vPJbRBM6aW+VkqF7GPRfUZyq0uO/0kF0cdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L05pnC5J;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B33606A321
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 02:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B33606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L05pnC5J
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so2605815e9.0
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 18:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302238; x=1797907038; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
        b=L05pnC5JJnOz91t6Y5jeBWnwvucNMLJHff7Rc4p+gD9qfHo/30xLwpWIR+DlOVBaQ5
         31CYtddmmsvTNLiXMSji4u2PmPQMefQTqRFLHaq//JAUEvevpc7/XScojmFn19ub2+VD
         0BHnYGd59/uN1dSyiBy2jTUgilGbnHwWTytRI8pLPDMrIZe8IE4tTckp54Wb8/ATvNNb
         IWF7ta/IodgkcgtOC4A6h9ZkZTyFxQUjEVRL0nnx5lnWpiG8lib+p5Fk1irzJHH3Ibtv
         Duvwm7Pt+AtdNAQrYyh26KJ5f6BPPdGpZyjKBosu0LyZcJLO83y4x3c0hEfHdPbu/UQ5
         aTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302238; x=1797907038;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUX2fCsJOl/3EB2399NnsNGaRfOIh3XdCXhBTI1VMCc=;
        b=zefohRdMMKbmB24L2mJ4vhE9a0ddjLRhH0A4SdnCtiFwWYsJ42BthQ12aIkarLZ2T3
         ohtb9fxWGkCt6Dgx22d0fcbZll/4QtD73ge18HjuUHJDpg1wN3ErW+I+ut5jCDEkGYv9
         VtqEo6iRlZlXIGefE9JZUZgEQkxc3Dk5j7iJsxkQp2H1v3ZtUfOp0HtsSSycWLpoxkH6
         eBf0Qd+ee6Sck14bY8YdCLBy/7i+vpqQS1ejN25TKxcG7JKchQqa0mC89iRO7zPHmROJ
         q+cW1PK4OPe+x88ngKvPY//lnvOgwDup6ha9zaBafWr29a03pcmdP20qNn4WFd6VE8sb
         Ru/A==
X-Forwarded-Encrypted: i=1; AL+hErHew13lRuI0Hal6UyM3+8y5qWGKRgqXVMSEvH5l0Ha1+0DML4h8po0aJQF4l7jIU8VmPeFjjXkQgcvO/uc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5vIbq9+FpiOio4QGYu4/wIWXqjgbMaGkdkgcdsKRO5claOFPX
	39Mi5Y01Ta8DeLmOCJTfJbwkazprkGBO1ltvrEBrSDAnRjwigDN2yxz+
X-Gm-Gg: AZFdTZeqEQQA0nXVtIXrSe6kzlWN2s2SLghaTo2XjNxp4TEg4fL2sr466uKCqe0MXlS
	nKPVNvigZEjA8HAS2+Vzqi2LKWeGq+j3uTJnrTINPpu8Jix7uwJ9lP7Hvze6+h88Et2HrFHdULa
	H74OXPyurPnWVzYcZL60zhblwXQw1bQv3zw758ndyadiBi5oFf9ix/6os5qAYG0VTd+7Sk/C5X0
	+SCLEPyTRL96DQiiP8CLIcESaflqqmjO8/bOy4uND1hZcT6tluuFNIr+O7ApZQoOV7Dt6U5/msH
	FwZ3p1FtiH8LkjoF1ZPh+V56UxAF9lrGLaMlyCheq9NKWgxhRwWItPETgLnVKBXHNLUdA9W7rRc
	izJv7BGyL2d/Aevyn75sO1oKJq509tYKSYWug595uS4mRqLGViQJhACO+zlEHOFb6s2eF6cd+eY
	d5ahZHxEvL9EBkMx+r5DAJ0FGLqs3JTS0Fvn/6DnNjcQGoubuH9BZIMwp/J3QUZ8Q8ZGdWF4PIx
	Y7kuw5EZXRjiTXfm+6I6XJddojqWZ9EImY3I7zL5+9mhlaujv3qM11Cir90sjLn2HIo36iGi7bP
	vmy0C8z9oWZWOOLKxYaEyLVV3Bezh0GZoiYb2jwmsHM51j8mPRPYm/WrMd+wq7ruTnAsZSgRiAr
	6CP2+rL18vmHSLjYy
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr145856885e9.35.1797302237514;
        Mon, 14 Dec 2026 18:37:17 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:17 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2 0/3] kconfig: fix slow 'make oldconfig' by reverting
 host header simplifications
Date: Tue, 15 Dec 2026 02:37:11 +0000
Message-Id: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2MQQ7CIBBFr9LM2kkKoQa9inExA6NgDDZATZOmd
 xfU5Xv5/21QJEcpcB42yPKOJb5SA30YwAVKd8HoG4Me9VFpNSEbDFRCJX4K3uKKI5+stTQZMR7
 abc7S9Dd5uf64LPwQV3unL5iKIGdKLnSVZK347yucqbogHvb9A6aW1SScAAAA
X-Change-ID: 20261215-b4-hashtable-fix-0b9888a54e4d
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3154; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=gS6ukpb3NoZ7n2puP/nS67Sx7CreJA4CdMAGoRVB4zo=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/4ef8J9N2k8iF3Ujrbg9ArP9Zn/ueKvVfpNX2Dk
 e8n0WcZHaUsDGJcDLJiiiy/Vlmm/n7tIS5Y4+sMM4eVCWQIAxenAExkSw0jw2OfDzu+lMrxuH0/
 cf+QU07i7VuB/St4Wk73fOSTPbXgfg8jw6kL/q6maw8eMjThPv/tV9Yr/pS2tn3LpF7tm1S3dfr
 8pawA
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue [1],
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also improperly simplified these headers.

By passing '(key) % HASH_SIZE(table)' to hash_head(), this caused a poor
hash table distribution due to using the clear lower bits with power-2
hash table size, leading to a slowdown in Kconfig's expr_lookup() which
makes heavy use of this.

To speed up the host hash table implementation, use the high hash bits to
select the hash table bucket, and replace kconfig's usage of XOR (where
operands may be equal) with addition. While at it, revert the
simplification of HASHTABLE_DECLARE() and HASHTABLE_DEFINE() to take
"sizes" instead of the number of bits.

As for hash table distribution, this series results in the longest bucket
chain shortening from an average of 631 entries to 24, and the number of
occupied buckets increasing from an average of 6,316 to 16,382 out of
16,384. Benchmarks used across 100 runs of 'make oldconfig' on x86-64.

Patch 1 is a refactor, and patches 2-3 address the performance issue
directly:

Patch 1/3 reverts the removal of the bit count parameter from
HASHTABLE_DECLARE() and HASHTABLE_DEFINE() in scripts/include/hashtable.h.

Patch 2/3 makes the primary improvement, adjusting hash_head() to use the
high bits for bucket selection as it does in the kernel proper.

Patch 3/3 provides a marginal improvement, replacing XOR with addition in
expr_lookup() and reducing collisions when the expression operands are
equivalent.

Link: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/ [1]
---
Changes since v1:
- remove unnecessary hash table simplifications like hash_32 taking bits
- add hash table distribution numbers
- rebase on next-20261211, resolve conflict with Sasha's lineinfo series
- add Linus' acked-by
- Link to v1: https://lore.kernel.org/all/20261127000015.3662267-1-julianbraha@gmail.com/

---
Julian Braha (3):
      scripts: add bit count parameter back to the host hash table functions
      scripts: use the high hash bits to select host hash table buckets
      kconfig: replace XOR with addition for expr_lookup() key generation

 scripts/gen_lineinfo.c                |  2 +-
 scripts/gendwarfksyms/die.c           |  2 +-
 scripts/gendwarfksyms/gendwarfksyms.h |  2 +-
 scripts/gendwarfksyms/kabi.c          |  2 +-
 scripts/gendwarfksyms/symbols.c       |  4 ++--
 scripts/gendwarfksyms/types.c         |  2 +-
 scripts/genksyms/genksyms.c           |  2 +-
 scripts/include/hashtable.h           | 29 +++++++++++++++++------------
 scripts/kconfig/expr.c                |  4 ++--
 scripts/kconfig/internal.h            |  8 ++++----
 scripts/kconfig/symbol.c              |  2 +-
 scripts/kconfig/util.c                |  2 +-
 scripts/mod/modpost.c                 |  2 +-
 13 files changed, 34 insertions(+), 29 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261215-b4-hashtable-fix-0b9888a54e4d

Best regards,
--  
Julian Braha

