Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832706;
	b=AcPAYbEn0GuvUc6E7XYteelZvI5BcMwROyd6JfLVtyvp+AYmGi2tmpJHLolQ29mYEwsT
	 UBE2Trn0nOKuYG+O3YqFPpkYEC1nrKsM+MboNjJr0mmBXvkfc9u1aTNgJu3wUzZbF9iFP
	 y0g9ZgmF91xXe3nSw2UB+YLzA3bGNSVWSIvAdLClV/rcZK2usLHRWnXgTEkJz4rtmpGEl
	 PhaleQq6+nhRgs9aID0tJiDxBYFQt7NQ516zurbxRk4vtDQPpiLJ7K6Ch7WV+jYqqlGo3
	 s30xkzc5GEayziowQY2lAoZRwMHTlCHNhPQgdHkvybtCzKBXA5c1Te6/ne6oap1hJgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
	b=C7Ugj8rr2V+K3rNOfI0ZIfIwG5AzqK9xXx/3/Ins45zqPn0xRQYsosfR+B36HusDrvvh
	 xYy/GClRb0UN8qlBfxhoV0i7fYwbHy0rcAVQ+NUCrG7LvKBKsjdIgRY6/IWjI8iK2cc96
	 8yMD3d6h1t3eNiMDA4jT5E53jesnrLodJlf1uDqH3quae9jyYpCElU3MMaOaAXDZQfkWJ
	 Xq6cLggXxv4WML3TSOnvZbHY9Iz2NFjqVVaAP4WKlIL8Ch6o18YmXxfNjjl0mujECLrwQ
	 6i2sPh740Ec4pQ3EJzL/0AyzU9m0zxC1OJZ3OuthE1NrkCGC2eWgIuNdz3RJGZng6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7RpEF9p;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A54B606A31F
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 19:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A54B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7RpEF9p
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so11931835a12.3
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 11:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832703; x=1799437503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=j7RpEF9pmP19Jtifel0nBscz7i218I6Z+95NAVP4GpkF5JF9ti4fo+3M3fKeSEVUrM
         YIjycgsYd57NANuCewiPQ9ce8Y2YGcuGDoPO4kqJFWSNIEOtA1eq7WH7lvsr1AC/3Bbf
         yx8ynutw6nG8u8EjSCqwutTi/qMCCsZ4CmYYdZD+13BbrTIT/8/9z4YvdcF0RvLnJOY2
         JV2skqdPxPVcTFigdLwfs22t9A1yKTLvYcdG9NLyQTOjoi3TUZ7Y+NAvgo56AABLZ6mS
         1yM1d5Egv+EgeRkrHiu0NXYIJJrVEdlkEn8FHwjCDipirZIUjxQbSHh9Pq8vd4gYAQuA
         CH2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832703; x=1799437503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=jXaZZxjSQqyccbqRH6zx8ywNVfz/34PzPwZ97ALc4cnhIyCOS1TvUNSTXwR26AzuzO
         GsjTqAXzASEmCNHFZrNRaBs5kRWvr9URGNk18RPeFkr72JlR50sy8bOggSTGnG/CVdYT
         Zbi8HeeLVK/sSz+/2DMqis5uit2t7RA8EEkp/40ZWXqJd8P6Jm3Zf2h/hYG5J1+HB/8F
         phndl8H0x2QyqbcAscoEBicBWhyATMLUpBHU9jDl4hM+ipxv0c1afcFWY8wpZV7chCE9
         n0/lIjm+Gu4D8JYqFXOABCqE0mGSjEGPywW4CJn45f5353/WkxAn1Co5yUvxo32DRzar
         gecw==
X-Gm-Message-State: AB4q+uF+CouWOEA0YlJ5Youlxy4J6t5wzxy31znr5nuztNZ6sGgzviSW
	ArtmEsZasyoQ/TIaqmpcu4CvFE/tqNtl4R93wdtzEC4mDsF2O05Y0UTK
X-Gm-Gg: AZFdTZcnhbJQP/qfBk49UufsOjwqvJwqvJFB8fmJGPmVxJ3yQ2ZTfHSDM3k00/bReM0
	gd21Gy2E4D3kwfNqqHGlqlm84zmyIPfrwlUwKOAtTqImtNPCX+ewNj0LVKKESOXpJ/rqBuQjccn
	BSsXQJ6lLy+da7UrdtPnuudmwL30GC/OKqIg1l7J42U2t3gzSl9h6tYBaGtXOBuRk/QqCNhvkKJ
	qj1XUwprGeFQaITgkPKIvDsh88XD4dCUGmF4HNw2ZThWhj0CyfMnZVFNk9QjI1ddDhXO/woSB5N
	3/K4WrZ/fFOCKAJHTfeo35f635Bg53gs0dcXCUNEpu/8isqfgjpG3n0+97uD3XA9FJ+RWnQ8Zbs
	4s38t2BFIRH7kGGf9ewniZZmCJer0WmpvJQrPAqRECYE351Pz4YnCv0LTdZp6HRivZmQ6Z8nXOK
	MOI+jFtpad5+zCYbspASVbKjizx0aVNNiqeqUSlYttFYObUzyv+xROCbnHj5dBeBS8b77RYy21s
	wQLyi3TnZMEYmpJf2pm7m4Fmu1yXxFV9jVMbk0Sm+ogPo+RZb2C7U7EAL2fHxk6Zk6FwI+oNWcQ
	dFetdQTsbhb1Wiag5ogRIw+okLAdvFixUVcWqIs4EfqQYMBLsA1JObvfOBzx9RmslxATT8qy7tN
	pKmVLb/2hygSxZNhJqa/popa32fA=
X-Received: by 2002:a05:6402:2109:b0:6d3:597b:f297 with SMTP id 4fb4d7f45d1cf-6d3597bf8f0mr18067127a12.31.1798832703355;
        Fri, 01 Jan 2027 11:45:03 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm9883885a12.12.2027.01.01.11.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:45:01 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 0/2] kbuild: deb-pkg: metadata overrides and usrmerge modules layout
Date: Fri,  1 Jan 2027 20:44:27 +0100
Message-ID: <20270101194429.798828-1-luciferalinux@gmail.com>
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
Content-Transfer-Encoding: 8bit

This small 2-patch series improves Debian kernel packaging in kbuild
(scripts/package/mkdebian and scripts/package/builddeb) for modern
Debian 13 (Trixie) and derivative distributions:

  1. Allow overriding the generated debian/control Homepage field and
     initial debian/changelog entry via KDEB_HOMEPAGE and
     KDEB_CHANGELOG_MSG, falling back to the existing defaults when
     unset.
  2. Install non-UML kernel modules and the linux-headers build symlink
     under /usr/lib/modules/${KERNELRELEASE}/ to align with Debian 13+
     usrmerge (DEP17) packaging layout.

Testing:
  - Verified with scripts/checkpatch.pl --strict (0 errors, 0 warnings).
  - Full x86_64 kernel build and packaging tested with 'make deb-pkg'
    on Debian 13 (Trixie) / Lucifera Linux 1.0.0 (https://lucifera-linux.nl)
    with GCC 14.2.0 and dpkg 1.22.22.

Changelog (v1):
  - scripts/package/mkdebian: add optional KDEB_HOMEPAGE and
    KDEB_CHANGELOG_MSG environment variable overrides with backwards-
    compatible defaults.
  - scripts/package/builddeb: install non-UML modules and headers build
    symlink under /usr/lib/modules/${KERNELRELEASE}/ for Debian 13+
    usrmerge (DEP17) compatibility.

Koenraad Koster (2):
  kbuild: deb-pkg: allow overriding Homepage and changelog message
  kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge

 scripts/package/builddeb | 13 +++++++------
 scripts/package/mkdebian |  7 +++++--
 2 files changed, 12 insertions(+), 8 deletions(-)
-- 
2.47.3
