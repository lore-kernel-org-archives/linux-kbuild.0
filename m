Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490741;
	b=DwOfgnA0AIU1qWYyN6q3r9mfExusV5e1rZL4ueFIasUJVWtvu55fZ8UaTjw4Uwm7NAJ3
	 ZA/bLVmSE9tjoiPz3Z6p0gK5XRJt2CfL52vm0A/KGi0W5wONPuID80KCP7/JDh+eEDAwT
	 IM5voqBbRTdmXLSuEtULRgo6933YLtCDOeo1Gsxp76V4KWYOXrmMSzj9xdLV1pMjqtN+S
	 PIjG/Kr/PBClvwYziEv2BYA55z+YjAPw0mopeaptUtz2b+WuFX3DHAZlHyNQslGcvG1L0
	 KK1s+EsLLMpiYJwg9O/XBrPtekBGdHxMTuIFO/kJG2uNezsR/1/UAUhJeIzMn7i9G0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type;
	bh=3H5zcR/z+InLB+Gcx/CJ+DI3YfB6Z6fwux/Sm79zDAE=;
	b=4G6Cb0Qryo5iU75INXD8AMVlN+FDDEnDlkE6nmDr3ioSs7w3kWH7MfwjMExpbLwPLWtn
	 G/68NTYVlGxfvU9yD4K28giqI/lPliQuX/r88zoImZ6K7N3iTDE76aXtr8prVewH/x32I
	 MBG5S57c+4wxaDJo2oEhzOynpx27Ebzy58w7ATnahCeBdXS61GQRp1k7ghTHT1uR4hn1M
	 vwSNZ4Hw5qkbISTF2OLLcLViTsn0KJpPbJKjqlkIYF0183Dyre5n90h3PdPKDFbVOVPDF
	 +mXSwkuSo65oKKg85pXQTyeoCxaLl7IeShyz94+47LKxEp8PxAA4U82NQKV1+OLDBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqW9lA9b;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF70C606A31F
	for <linux-kbuild@vger.kernel.org>; Sat,  5 Dec 2026 17:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF70C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqW9lA9b
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11546285e9.1
        for <linux-kbuild@vger.kernel.org>; Sat, 05 Dec 2026 09:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490739; x=1797095539; darn=vger.kernel.org;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3H5zcR/z+InLB+Gcx/CJ+DI3YfB6Z6fwux/Sm79zDAE=;
        b=OqW9lA9bgo/mTUM3G2b87l7OSBB5GiFqbcVeSA7D7buyBVE4ug4Ryzkwzln6NUDp4r
         QtoO3CAVUM8GpOw+nzL4ZVI7Wy8JNQO530v5FELgWjG6b8DTYC4cl1ZVM0YwZ3PW++ty
         BK41QYZqcZk37TKK60NSf3gIP9NqzNzOtvkcbXFbDuW33nK2/rKrr9t1TrR87T4AxdK4
         5ogtsSl70hLa6G3xzp40zX1wFIXtPtl+tAd6AdGBRR7HDRZh8q5XXjaQepufM2A5L0Ce
         cf0rgqAdgf6Tr5lOPUxkmnmNgNBWNwAW5g/dd5dwnDgTDc9nlZyRbRfzcCakb6WxdzCY
         bQFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490739; x=1797095539;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3H5zcR/z+InLB+Gcx/CJ+DI3YfB6Z6fwux/Sm79zDAE=;
        b=DW2tbQyLTQ6T4cmoHjgaw0qdA2n6d0Z4Snr68kUsBEm5wo9xwn09UgimQlDPlkT2FF
         H+qb7uumKRouRgW2QlUcobpPU1ZpDiRN9HgFYnZ/AKBH5MNK8gBYBRx842imJ9oqdF9u
         rdZhrdp6YZL0TrQzWq6xWO3Z45dhkPZe/P3/o8liZiT93rj5Rt0z7jp/3Oxgwa0hi62l
         kQJiJ5HDTf8FBfpJkCJ3yWrB9Uw5pXUtWDuppl0IeMvUKE/FqNcmG56aHUMBceE17IDJ
         mJEBAZLFh4r2bXvM8n2k6ghf5hRDZVQ9n+dpLwV5DCWVJaGlEDj3N1IYxMpvvKw3mUYI
         7s5w==
X-Forwarded-Encrypted: i=1; AL+hErFSXWcBi47VcgF5RAv0ysAkGweac/I7zyK2bBxy6Tg0a6TrOvC/ft4lEKp+fcKlBnxro80/GJVeebwV6NM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zBMiFfXJG2sgTPFflWy5v/HJUTuF3g/hIHlPDyhiTyWWjn2vf
	MMMqn5IM8ic7axwGLbHa0h01U9g+jrKDc/lPRj+DqGyNFcYwqbEYArNN
X-Gm-Gg: AZFdTZfxXXpYrSAO8JZu5sJRhucqdlymfP1kpAX77t5p1ucc7SF141XgCntkeP44Mng
	GCixR4EyToyki2B8zbDN2Aw0fGKD7i0OZcLg3AV0PqdU0G0V6xQ1dTeCPWfWV9rmO31an8k3ZeX
	xE7kJ7FwMIorkPoTkgRUO2pOxy6wwHjUtPBH6QmpGzLUmK6C1PNO/73nmMrBKtnJ3kXQ+7cCxrT
	NW10ST8lYUcFzEnWX0Hec0sC39gIWZjYcKlfp5jZQsVfCkuRbv1vFmc9s5poSRarTWomPK1OHGP
	p/bp5NapN0fofqxaAY+VaIvw7Uw8sqfOJ0m0Epcj++L3sVlWrc3ZEudrtx9tA6PDdxeOJLKmVfc
	CbFn5tiOdhW8qzGWSemPemWGQl3wPJc6zFBU1XtB5edkmCF+s+LRZjFxtz4IidyMBThPYDRxdzu
	uD0618ttQQ9WKarFf3NsrS4cVIoF2bQgyWjhs7ja0Zcrj+e5jPztTO+muZiU8VxNAPGp8nIjXPO
	D2dOKRlgeCCsSSYRwEYJN8T+XEUyIj/JlAvdS82fgIDdK+qQX0NvwSWrs0i0i2AVtYhBjIhr7qn
	2EKJYkwbgJkw2DxMXP7odgn5ZUw5UCZN2hMk/fHQQYXkyDNIXHM6z5wvGZmQ33Kmm19xX24BxJN
	p8njG9JBfG29VP2w9V5oA
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr117710345e9.21.1796490738968;
        Sat, 05 Dec 2026 09:12:18 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm13639887f8f.8.2026.12.05.09.12.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:12:17 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <602b6a65-531d-4bc6-a8df-bcf68abbb01a@gmail.com>
Date: Sat, 5 Dec 2026 17:12:16 +0000
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH v2 1/2] kconfig: randconfig: parse KCONFIG_SEED with
 strtoull()
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
 <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------dhbS4LC2d1a3PBI0ZJ0GLgeZ"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------dhbS4LC2d1a3PBI0ZJ0GLgeZ
Content-Type: multipart/mixed; boundary="------------0MhYg2aOZGhRW0v0Ihf6qeIh";
 protected-headers="v1"; hp="clear"
Message-ID: <602b6a65-531d-4bc6-a8df-bcf68abbb01a@gmail.com>
Date: Sat, 5 Dec 2026 17:12:16 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH v2 1/2] kconfig: randconfig: parse KCONFIG_SEED with
 strtoull()
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
 <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201062210.88995-2-singhpriyanshu9838@gmail.com>

--------------0MhYg2aOZGhRW0v0Ihf6qeIh
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 06:22, Priyanshu Singh wrote:
> set_randconfig_seed() parses KCONFIG_SEED with signed strtol(). On 32-b=
it
> hosts where long is 32 bits, valid unsigned 32-bit seeds in
> [0x80000000, 0xFFFFFFFF] exceed LONG_MAX (0x7FFFFFFF), so strtol() clam=
ps
> them to 0x7FFFFFFF. Since randconfig itself prints seeds via
> "KCONFIG_SEED=3D0x%X\n", roughly half of all generated seeds fail to re=
play
> accurately on 32-bit hosts.
>=20
> Switch to strtoull() so the full 32-bit unsigned seed range parses
> identically across 32-bit and 64-bit hosts.
>=20
> Fixes: 0d8024c6ebad ("kconfig: allow specifying the seed for randconfig=
")
> Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>

Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>


--------------0MhYg2aOZGhRW0v0Ihf6qeIh--

--------------dhbS4LC2d1a3PBI0ZJ0GLgeZ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxRF8QUDAAAAAAAKCRDElYPCBXNxIPpC
AQDfsPWgCdvciPumm34THVsU5JHpyY40sb2QV7BgPX4d6wD/Qrs8+vBmFUISzo6hxFlA/NmRtNoW
y9gbLitKywJeYQ4=
=tG4R
-----END PGP SIGNATURE-----

--------------dhbS4LC2d1a3PBI0ZJ0GLgeZ--
