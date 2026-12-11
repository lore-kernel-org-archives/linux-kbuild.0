Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012310;
	b=cO3Xk/O5+klTL2mBl12ryc+4GhN9BIoCJBHvyf2lg3q44ihSVAVABs1tYjDeKrhI0vZI
	 ZNtFFzv5Vt/3sXjiXWbB6zT396fOGC2udunsW150qCGY8QCK3Oo+81O852jPRo3Ly9Nhe
	 1a5blys7NvQiK4/LcT+n61I/wLCXCCcZutHSo2WHhAJnDgVOyVhzM9WYsFnBX1M9xPfnK
	 R2IAjdgEGc/sPvqN9PP2I634U8pfTKxyPyz5bVC3CI3WpWcHT1yohn5KieHrk76hfKEzu
	 gO+d3whXW9Q21G8ChxzgBQA3XedUr4woug57cmpguxg0Z2y33LaMDKBvAHzBaVa36Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=Chv5JSGNwFfgyFohrvee4NdFYQXCHpnLzvb5gd3LjeI=;
	b=Q3gfQaE5wSuyfd2EV4smG52OBGStCrihJYqfasGi/+YcP3NzpITFLkc2/FXLu+RHdxu4
	 5dPJNP/xObhLUhbrmxTXrQFpc7owSC+QUhONv0q/cj8+tBSAF97xKITI1GiSRuCqYiH0+
	 xWXL37dXlzVowkqvgraBA4YHEfM1zL25rW3MvdZftQVikCs0ZmVBAuLrbLSokBAZN7S0A
	 Ty716CRDe8kYrwwAwPoPFSkDlhhrDWvTzjf4CrxKwWhTllZA45uOmrUA/g0uAYmbcg3G4
	 niWj0OFWw5YUfM5HZ8lHRzTjnCA/BypXGXcgcLHgw6laXiRvHhdkiKgOj4nkNAUGiMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA4+zAcZ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB55606A31A
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 18:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA4+zAcZ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so7374645e9.3
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 10:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012309; x=1797617109; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Chv5JSGNwFfgyFohrvee4NdFYQXCHpnLzvb5gd3LjeI=;
        b=iA4+zAcZdyM8WLlXip0GnGRb1MfVSKU0uX2eQ7ZS1obFzXIkcX9FvgSYECmREqcthz
         YPbs5iGfXzRrNK0IvhKM2EcfQES8SfhIUdFeANbqsmfaDcM8wEMkfeU1BzdQN+GSTZvQ
         /2HEkubDQwRM8bXTmPe3JurwWyQ1kh49svfcBQuKk/7amleGJHtarvnZUc9R4W5aaHFu
         HprHlEaCWzKZvJKuMn2s8APuC2NJOwnVwA7LbJ9WNzIpUn/vsvxgwM41roqYNzoTKJVy
         G2HFnIFJW872bLsrL75/933EMTlCqK4Qdyyl8F1kU/aRoODeoxZJet94nyDUnTaanhVC
         /Htg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012309; x=1797617109;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Chv5JSGNwFfgyFohrvee4NdFYQXCHpnLzvb5gd3LjeI=;
        b=xTpeIZPipiu/8j4L7URl6sNM0oyKJ3Uce9ykA9QVS1fzZRHHaXz80w16pDiiJq6ysD
         dXRR/CgtcwTcRm4CeB7E+wOt0WgpRlnxygOOafCkL9crhYGo1lTaZv+IouvGrR2nZHUP
         KspV0xfKHhSlyx1MckpmRGBLiqts8qryepGkh2lgu/1eA4c2L1L5bo9tsfi1xJ4bbvTV
         7kbNNPSVRPsgVq+K5YpHqeV3dR5ht78vqK7PoA3LAfCY3q92AVuXzgcw5mZnyPEVWdXt
         W7ZzJ6gdRDmcxS9rqRM3hFXUJltiQ6WitiYSBcuVYUGme34Lw3Weh9JhL2WiN0Sgc8mE
         4K7A==
X-Forwarded-Encrypted: i=1; AL+hErHqcPvZImCsml03JglTaL6phwFXDbGEsxh5EO6zdpSJOgHpbWQIju5wRQK1Wb744neJ5Iyc8e4tn4QHrSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7/0zxv3aoq3rN5G9KZzW/9iOCVYEz6cEU00GtKcKSekNpzt+l
	imZ2C7JQ7ZGZGOMjL5Jv6lR7Gse/naBen5hH6eYBosgPrDtpk1MFs34M+qH/foI7
X-Gm-Gg: AZFdTZf7RhA+Q1+ie6n8OAfErMl8tmx3C320RkW+r32BaGxjilnTc7+B+06vfmDl2ka
	XP20WBAB6A2wNZMGZW/H/dQ4J4MJFXeMLKQCE+R5zRsH7htq/K8rnBw59vfNqIL4vvpVW942u/4
	wAQFDfxUc0VCYLmKQQ7fNM7TU910RQxM/qIrjOok1XZw1F5Wm+8Desfcl0i34rMIaMNLnXXyX2W
	6D7YvlcqYtxywFQEm3yM2kxiNSsbcysU0pmdmAV8AcOwv9yOqrrCNG2N6YErR6SURWrSrb7a024
	MiYOymrkpaP5k94jIojcrPOZl1ny2FpQJqPctZaxwxFkUGnV0g+RBW5tqQF0FoIK1LemWOcMSjE
	ILjWFC4GQy9kWBWPBrVWB8biY39Hiq8lZha3DcbIo654qUvi9AHuIjAuiUjrRSzNysM232BRGJL
	pX7S0JoyqYJvPya+p9Vo+FAs3hth7+Q7NFogSdEH58Y5k4eu1ucGFybG29HZk7wTeu5m6x4JHT9
	0XfhbufR+xEIUicTBzufhY+fwoHuKs64DSl1sK/PB+azXXKxH650s4Yyz4NdA05F2tIc8hFNvK2
	bN/V248Y5Qz+00P+hllHjpC8zdDjYHEOGWnsaX5hDdWROY6jHkfTAUYysFGDhxRPjQKpoEpvXXy
	2/9RkRxcfHBsueiawUwEdUg==
X-Received: by 2002:a05:600c:4ed0:b0:4bc:1ec2:10b3 with SMTP id 5b1f17b1804b1-4bc27baaeebmr70359825e9.22.1797012308558;
        Fri, 11 Dec 2026 10:05:08 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm72276235e9.9.2026.12.11.10.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:05:06 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <b15381fe-3bdb-4ae1-8231-58b35a0e7bce@gmail.com>
Date: Fri, 11 Dec 2026 18:05:05 +0000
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
Subject: Re: [PATCH v3 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
 <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3NxZFx2iOT48BlrvcDShwVfV"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3NxZFx2iOT48BlrvcDShwVfV
Content-Type: multipart/mixed; boundary="------------nlXz831LKgl5X7uDXj6hi0nd";
 protected-headers="v1"; hp="clear"
Message-ID: <b15381fe-3bdb-4ae1-8231-58b35a0e7bce@gmail.com>
Date: Fri, 11 Dec 2026 18:05:05 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
 <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261209072251.349171-3-singhpriyanshu9838@gmail.com>

--------------nlXz831LKgl5X7uDXj6hi0nd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/9/26 07:22, Priyanshu Singh wrote:
> set_randconfig_seed() uses strtoull() without validating where parsing
> stops or checking errno, so non-canonical or invalid inputs such as
> trailing whitespace or garbage strings silently fall back to a
> time-based seed with exit status 0, bypassing KCONFIG_WERROR, while
> leading whitespace, signs, and > UINT_MAX values pass silently.
>=20
> Emit "warning: KCONFIG_SEED has malformed format" when KCONFIG_SEED
> deviates from a canonical unsigned 32-bit integer:
> - leading or trailing whitespace
> - negative values or an explicit '+' sign
> - values exceeding UINT_MAX or overflowing unsigned long long (ERANGE)
> - unparseable input or trailing non-whitespace characters
>=20
> erange captures errno =3D=3D ERANGE right after strtoull() because
> fprintf(stderr, ...) in the warning branch can overwrite errno (for
> example with EBADF when stderr is closed) before the second if checks
> errno !=3D ERANGE.

Thank you for adding the explanation of why you changed this, but I was
actually hoping that you could revert this change from v2.

See below for a suggestion

>=20
> When KCONFIG_WERROR is set, exit with status 1 before writing .config.
> When KCONFIG_WERROR is unset, consume trailing whitespace and preserve
> modulo 2^32 conversion for non-negative parseable 64-bit integers
> (including leading/trailing whitespace, explicit '+', and values
> exceeding UINT_MAX), while falling back to gettimeofday() on negative
> values, unparseable input, or ERANGE overflow.
>=20
> Add regression tests under scripts/kconfig/tests/randconfig_seed/.
>=20
> Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
> ---
>  scripts/kconfig/conf.c                        | 33 ++++++-
>  scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
>  .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++=

>  3 files changed, 172 insertions(+), 3 deletions(-)
>  create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
>  create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py
>=20
> diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
> index 11cf158c8b4e..d80a24e76f67 100644
> --- a/scripts/kconfig/conf.c
> +++ b/scripts/kconfig/conf.c
> @@ -92,11 +92,38 @@ static void set_randconfig_seed(void)
> =20
>  	env =3D getenv("KCONFIG_SEED");
>  	if (env && *env) {
> +		const char *p =3D env;
>  		char *endp;
> +		unsigned long long val;
> +		bool erange;
> +		bool warned =3D false;
> +
> +		while (isspace((unsigned char)*p))
> +			p++;
> +
> +		errno =3D 0;
> +		val =3D strtoull(p, &endp, 0);
> +		erange =3D errno =3D=3D ERANGE;


If you just replace this 'erange =3D errno =3D=3D ERANGE' with:

    if (errno =3D=3D ERANGE)
        endp =3D p;

then we can skip checking the trailing whitespace because we already
encountered the overflow, and your later check:

    *endp =3D=3D '\0'

will catch this too.

Also, you'll need to remove the 'const' from the declaration of 'p'
since 'endp' isn't.

> +
> +		if (p !=3D env || !isdigit((unsigned char)*p) || *endp !=3D '\0' ||
> +		    erange || val > UINT_MAX) {

then you can remove this 'erange' check

> +			fprintf(stderr,
> +				"warning: KCONFIG_SEED has malformed format\n");
> +			warned =3D true;
> +		}
> =20
> -		seed =3D strtoull(env, &endp, 0);
> -		if (*endp =3D=3D '\0')
> -			seed_set =3D true;
> +		if (*p !=3D '-' && endp !=3D p && !erange) {

and the 'erange' check here becomes unnecessary too, so you can remove
the 'erange' variable entirely

> +			while (isspace((unsigned char)*endp))
> +				endp++;
> +
> +			if (*endp =3D=3D '\0') {
> +				seed =3D val;
> +				seed_set =3D true;
> +			}
> +		}
> +
> +		if (warned && getenv("KCONFIG_WERROR"))
> +			exit(1);
>  	}
- Julian Braha

--------------nlXz831LKgl5X7uDXj6hi0nd--

--------------3NxZFx2iOT48BlrvcDShwVfV
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxw7UQUDAAAAAAAKCRDElYPCBXNxIFI6
APsG0TIjXUADko5lYAyfNPtaEt+yLmbLjhJzHBLotSfZtgEAjpbg5YFa8MVNL8tDUqKMHR10m9kt
ln2b9V4/zIi6cQg=
=TDnR
-----END PGP SIGNATURE-----

--------------3NxZFx2iOT48BlrvcDShwVfV--
