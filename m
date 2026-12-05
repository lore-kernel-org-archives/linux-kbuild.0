Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490754;
	b=RBYM1P2QGlf/bl59Z5Wn8sUctiM7gSfODTp79KKIeFDIFIctYIu98kvPTCSmuu4SmQeE
	 MJewERkDJejmvpco4xgXhBgsESreRsgFU1B6HMrbIwSZCwfBqEZz5FVFvnelng8WoryBj
	 GPvI9FCAgU0GMOu1ShdbSTkSiza/3muitpqE/Pd8qRQ4wWS0+KPho/XKpJIj0OYn9SjQh
	 /nBzjdu7yNu/GpSXUdUl25CQcHusvIJKaW0bkLw8CGJ+vzK4C3Prbz/3vKIaD+PM1rCMh
	 rGX3b+7hxUfnm8ziqx4CzN3PhZVTbkvdglikYz7yBh1y56ju7RjJko/Rwjtq74kqd4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type;
	bh=IVKNdyNrIvu38B2S1XnzlF2uqKexQJlASTrnMmS0IJs=;
	b=idKGstpskH1ksYLoa0N4SYuc+1jJn+ei1J57KkMPLEvMpkoe1Gh9ArnUR05cp9h1PdGI
	 mC+sLi20dFWeuthC6vS5rM/6uReO5mEeDd/M7Ct7dWzWjSUddo4xBaMDkNs2MNJEJyhEG
	 g9g08C78+DJrFNJswfmLXb2OH5zvWgJur5cMBMiicI8vDAtSUC8KkJDgdcCrss0vwwGsi
	 cLnwwqpUzbFJvDitzhRsKv4ZCzCzTGHFeXSdUK6Y0t4zGm581NW3WmJO8O1ywoGUwrYQt
	 pO507O+shsQuN1ubdPTA7aOel2EuZumkLAAGh0+CQoqeJcAIuRUD6pxhOdvwjBvCA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Y2ZqJT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240A7606A31F
	for <linux-kbuild@vger.kernel.org>; Sat,  5 Dec 2026 17:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Y2ZqJT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so15538695e9.0
        for <linux-kbuild@vger.kernel.org>; Sat, 05 Dec 2026 09:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490752; x=1797095552; darn=vger.kernel.org;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IVKNdyNrIvu38B2S1XnzlF2uqKexQJlASTrnMmS0IJs=;
        b=S9Y2ZqJTje0h7vC9emULqgxTqPW0H3t5nO9DfFFf7qBcG7H0YVGaHhsoTZpV2P/0Vu
         uXlBxCR6IsiB7Hg0G/u4VQMP1mR/mcPIWsOwLQMRWEdNFUfzlwg7ShEQUPf4WPbM98fc
         zKa5rfLAr5xE4wx5Fmzg6fMitN6xkZ2rUfuS6LWihp1aTOpALIPaarehIq53clYP47v/
         zvu2cn/W/AEnpRFYhaKsE8B2NLNyxXOZj96W9ynBGFdFS0OzpDgLTkFsUUAIZdJSahsK
         El8qpq4/CEQvJEGunn00V71dNXK+iq02mSFKnkVb3TaEZA3JSu765EMOHzSCtOzSP6s0
         Offg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490752; x=1797095552;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVKNdyNrIvu38B2S1XnzlF2uqKexQJlASTrnMmS0IJs=;
        b=SHEqSl10Eywj/0QThVGgIXDVPU8O/M+5HOPA9umndIMUwubwtlz8t+Vkz8tWW1Eyae
         vDpTyOg9zDHshCP/Mua4tWxaEm6HIJ4/uW+6y7gntl9Wc01es6rNqzNBEHRNVLZD446m
         FuAZyDI0bB9Xi9iR8Kxv4awwxQ1RGC5WTQp3aKmJVBQhzHHMBPcJyUn+TceKC4OHMPUl
         se3uJDrS8FzeVsmzg4+2OsaL0njxWAB5GEDmldmxFrLPK/jKBRX2GExnYLhHx57nGM4h
         ftSObAaD5H0wAoB9Q53/2K+BC2KdklUiS0jqUF7pNcYIZMolpTEv/A+dAMoi1r+jpDXk
         6BNw==
X-Forwarded-Encrypted: i=1; AL+hErGQYDXN8plf+dvmWf90mhVHitnwwKW4cEgC4D/a3kmwL40wTTbGbR0ZufO1MZ3mlWkUgg2HLHnyWISp/XI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fP5skt2ClN3tjEI8av6NTehogfqHGrlvl9XbQimTjIOnVsBA9
	GkM6Fu46O1YwTifjbI6hqWzNhH4GWGX3YDp25I0hITua2O9ZqadBveHhTip779ual+k=
X-Gm-Gg: AZFdTZeFyEO3zo3NTATFFmzBVI/aE48/0/hsOZv24+prS3Az5yYYSyjXBDLi0Hmunv4
	igYVZLalQkRmGEkgNIRBSRw0LIBCZBf08bFl4X0IvlvTCmq+P4Z85o41i4g2HTaakmYVGODaPMo
	x/BJ8ovWXNCvaq1qU/ZLELysQnjuPSBxtmGAi4c97tuTTFa9NSrRwLti+cbTMSpk2ds8Sk5vD/G
	1vogfT87xblQPceysLCva4QhoX8FXsXt4yL8kC5XXinHW/VZ1UV9YTa4EEBqsRbShV4FYjuqD/2
	6HKukwkGPekRRPhnfoDUjr9VGFMn1ZCL54G840DiY59ulhloHVp6MLj5JTaf3etJhCmNlamF/t3
	0KhhL7cKG3DWnUL/UttanNcL4xeTxTHYuvV6HfKUuX9AKj+kSy29JHmjoqquu9UrkQoQp0i9SzS
	aSRX7s47lymPojVc2ZN9A0OUswysqliaW4kUASIhr1oSXCvdO9AZXfyFr5wjNQMmoTV5z8MxlOG
	cSBspMeZ1xY+pilML79T3jY9MGI4jfYSJmoHal2eTofbAtYaELeSz+fR+L6ixuyBEbMlLQYB8QH
	7JJc1QrfIHRTkzJvVBcI6eRqtf7ikz/hp9yFNm6v4hEu7xCOxEv6+fgU4hF6Ferya+oO8fT0QcS
	VpbqjXBL6xKgIjMf7sOoU
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr106804665e9.5.1796490752418;
        Sat, 05 Dec 2026 09:12:32 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm269467005e9.1.2026.12.05.09.12.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:12:31 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <129ab38c-294d-4fb1-af23-c66e50774228@gmail.com>
Date: Sat, 5 Dec 2026 17:12:30 +0000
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
Subject: Re: [PATCH v2 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
 <20261201062210.88995-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201062210.88995-3-singhpriyanshu9838@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------QviXNSDnz4xqXNKT33bqGyP1"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------QviXNSDnz4xqXNKT33bqGyP1
Content-Type: multipart/mixed; boundary="------------0U6G0Sw4npEjSH6h9YaMiquz";
 protected-headers="v1"; hp="clear"
Message-ID: <129ab38c-294d-4fb1-af23-c66e50774228@gmail.com>
Date: Sat, 5 Dec 2026 17:12:30 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH v2 2/2] kconfig: randconfig: validate KCONFIG_SEED and add
 tests
To: Priyanshu Singh <singhpriyanshu9838@gmail.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "Yann E . MORIN" <yann.morin.1998@free.fr>, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
 <20261201062210.88995-3-singhpriyanshu9838@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201062210.88995-3-singhpriyanshu9838@gmail.com>

--------------0U6G0Sw4npEjSH6h9YaMiquz
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 06:22, Priyanshu Singh wrote:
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
>  scripts/kconfig/conf.c                        |  33 +++++-
>  scripts/kconfig/tests/randconfig_seed/Kconfig |  44 +++++++
>  .../kconfig/tests/randconfig_seed/__init__.py | 112 ++++++++++++++++++=

>  3 files changed, 186 insertions(+), 3 deletions(-)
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

On v1, I only asked you to remove some changes from this hunk, but now
there are some new mysterious additions (that weren't mentioned in the
cover letter changelog), like the declaration of 'erange' and then this
thing:

    erange =3D errno =3D=3D ERANGE;

In v1, you were just checking for ERANGE directly like this:

    errno !=3D ERANGE

> +
> +		if (p !=3D env || !isdigit((unsigned char)*p) || *endp !=3D '\0' ||
> +		    erange || val > UINT_MAX) {
> +			fprintf(stderr,
> +				"warning: KCONFIG_SEED has malformed format\n");
> +			warned =3D true;
> +		}
> =20
> -		seed =3D strtoull(env, &endp, 0);
> -		if (*endp =3D=3D '\0')
> -			seed_set =3D true;
> +		if (*p !=3D '-' && endp !=3D p && !erange) {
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
> =20
>  	if (!seed_set) {
> diff --git a/scripts/kconfig/tests/randconfig_seed/Kconfig b/scripts/kc=
onfig/tests/randconfig_seed/Kconfig
> new file mode 100644
> index 000000000000..28d5cb225b04
> --- /dev/null
> +++ b/scripts/kconfig/tests/randconfig_seed/Kconfig
> @@ -0,0 +1,44 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config MODULES
> +	bool
> +	default y
> +	modules
> +
> +config BOOL1
> +	bool "Bool 1"
> +
> +config BOOL2
> +	bool "Bool 2"
> +
> +config BOOL3
> +	bool "Bool 3"
> +
> +config BOOL4
> +	bool "Bool 4"
> +
> +config TRI1
> +	tristate "Tristate 1"
> +
> +config TRI2
> +	tristate "Tristate 2"
> +
> +config TRI3
> +	tristate "Tristate 3"
> +
> +config TRI4
> +	tristate "Tristate 4"
> +
> +choice
> +	prompt "Choice"
> +
> +config CHOICE_A
> +	bool "Choice A"
> +
> +config CHOICE_B
> +	bool "Choice B"
> +
> +config CHOICE_C
> +	bool "Choice C"
> +
> +endchoice
> diff --git a/scripts/kconfig/tests/randconfig_seed/__init__.py b/script=
s/kconfig/tests/randconfig_seed/__init__.py
> new file mode 100644
> index 000000000000..0008e4fef7b1
> --- /dev/null
> +++ b/scripts/kconfig/tests/randconfig_seed/__init__.py
> @@ -0,0 +1,112 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""Validate KCONFIG_SEED handling in randconfig."""
> +
> +import time
> +
> +
> +def test_valid(conf):
> +    groups =3D [
> +        ('0x0', ['0', '00', '0x0', '0X0']),
> +        ('0x2A', ['42', '052', '0x2a', '0X2A']),
> +        ('0x80000000', ['2147483648', '020000000000', '0x80000000']),
> +        ('0xFFFFFFFF',
> +         ['4294967295', '037777777777', '0xffffffff', '0XFFFFFFFF']),
> +    ]
> +    for expected_hex, representations in groups:
> +        expected_cfg =3D None
> +        for seed in representations:
> +            ctx =3D 'seed=3D{!r}, expected=3D{!r}'.format(seed, expect=
ed_hex)
> +            env =3D {'KCONFIG_SEED': seed}
> +            assert conf._run_conf('--randconfig', extra_env=3Denv) =3D=
=3D 0, ctx
> +            assert conf.stderr =3D=3D '', ctx
> +            assert 'KCONFIG_SEED=3D{}\n'.format(expected_hex) in conf.=
stdout, ctx
> +            assert conf.config is not None, ctx
> +            if expected_cfg is None:
> +                expected_cfg =3D conf.config
> +            else:
> +                assert conf.config =3D=3D expected_cfg, ctx
> +
> +
> +def test_malformed_preserves_config(conf):
> +    pairs =3D [
> +        (' 42', '42'), ('42 ', '42'), (' \t0x2a ', '0x2a'),
> +        ('+0', '0'), ('+42', '42'), (' +42 ', '42'),
> +        ('4294967296', '0x0'), ('0x10000002a', '0x2a'),
> +        ('18446744073709551615', '0xffffffff'),
> +    ]
> +    for bad, good in pairs:
> +        ctx =3D 'bad=3D{!r}, good=3D{!r}'.format(bad, good)
> +        assert conf._run_conf('--randconfig',
> +                              extra_env=3D{'KCONFIG_SEED': bad}) =3D=3D=
 0, ctx
> +        assert 'warning: KCONFIG_SEED has malformed format' in conf.st=
derr, ctx
> +        assert conf.stderr.count('warning:') =3D=3D 1, ctx
> +        bad_out, bad_cfg =3D conf.stdout, conf.config
> +
> +        assert conf._run_conf('--randconfig',
> +                              extra_env=3D{'KCONFIG_SEED': good}) =3D=3D=
 0, ctx
> +        assert 'warning:' not in conf.stderr, ctx
> +        assert conf.stdout =3D=3D bad_out, ctx
> +        assert conf.config =3D=3D bad_cfg, ctx
> +
> +
> +def test_malformed_falls_back_to_clock(conf):
> +    targets =3D [
> +        ('-0', '0x0'), ('-1', '0xFFFFFFFF'), (' -1 ', '0xFFFFFFFF'),
> +        ('-42', '0xFFFFFFD6'), ('-0x1', '0xFFFFFFFF'),
> +        ('-4294967296', '0x0'), ('-18446744073709551615', '0x1'),
> +        ('invalid', '0x0'), (' ', '0x0'), ('+', '0x0'), ('-', '0x0'),
> +        ('0x', '0x0'), ('08', '0x0'), ('42foo', '0x2A'), ('10 20', '0x=
A'),
> +        ('18446744073709551616', '0xFFFFFFFF'),
> +        ('-18446744073709551616', '0xFFFFFFFF'),
> +    ]
> +    for seed, forbidden in targets:
> +        forbidden_line =3D 'KCONFIG_SEED=3D{}\n'.format(forbidden)
> +        matched =3D True
> +        ctx =3D 'seed=3D{!r}'.format(seed)
> +        for _ in range(3):
> +            env =3D {'KCONFIG_SEED': seed}
> +            assert conf._run_conf('--randconfig', extra_env=3Denv) =3D=
=3D 0, ctx
> +            assert ('warning: KCONFIG_SEED has malformed format' in
> +                    conf.stderr), ctx
> +            assert conf.stderr.count('warning:') =3D=3D 1, ctx
> +            assert 'KCONFIG_SEED=3D0x' in conf.stdout, ctx
> +            assert conf.config is not None, ctx
> +            if forbidden_line not in conf.stdout:
> +                matched =3D False
> +                break
> +            time.sleep(0.002)
> +        assert not matched, 'seed=3D{!r} stuck at {!r}'.format(seed, f=
orbidden)
> +
> +
> +def test_werror(conf):
> +    seeds =3D [
> +        ('42', 0), ('0xffffffff', 0),
> +        ('invalid', 1), ('42 ', 1), ('+42', 1), ('-1', 1),
> +        ('4294967296', 1), ('18446744073709551616', 1),
> +    ]
> +    for seed, status in seeds:
> +        for werror in ['', '0', '1']:
> +            ctx =3D 'seed=3D{!r}, werror=3D{!r}'.format(seed, werror)
> +            env =3D {'KCONFIG_SEED': seed, 'KCONFIG_WERROR': werror}
> +            assert conf._run_conf('--randconfig', extra_env=3Denv) =3D=
=3D status, ctx
> +            if status:
> +                assert ('warning: KCONFIG_SEED has malformed format' i=
n
> +                        conf.stderr), ctx
> +                assert conf.stderr.count('warning:') =3D=3D 1, ctx
> +                assert conf.config is None, ctx
> +            else:
> +                assert 'warning:' not in conf.stderr, ctx
> +                assert conf.config is not None, ctx
> +
> +
> +def test_unset_and_empty(conf):
> +    for base in [{}, {'KCONFIG_SEED': ''}]:
> +        for werror in [None, '', '0', '1']:
> +            env =3D dict(base)
> +            if werror is not None:
> +                env['KCONFIG_WERROR'] =3D werror
> +            ctx =3D 'env=3D{!r}'.format(env)
> +            assert conf._run_conf('--randconfig', extra_env=3Denv) =3D=
=3D 0, ctx
> +            assert 'warning:' not in conf.stderr, ctx
> +            assert 'KCONFIG_SEED=3D0x' in conf.stdout, ctx
> +            assert conf.config is not None, ctx
> -- 2.53.0
>=20

Thanks for shortening these tests, but you can still shorten further,
because the test runner will handle some these things for you. For
example, KCONFIG_WERROR will always be cleared before tests, and
assertions 'conf.config is None' and 'conf.config is not None' are
unnecessary. Use the other, existing Kconfig tests as reference.

- Julian Braha

--------------0U6G0Sw4npEjSH6h9YaMiquz--

--------------QviXNSDnz4xqXNKT33bqGyP1
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxRF/wUDAAAAAAAKCRDElYPCBXNxIBfD
AP9vWGvXw8uaU8VxjO2xnmm5zlnRKeRNLlvM+aqNkQ9IgwD+I8//DCpTt8+bxmJEZvICpWGvWGo1
GSUvggkRYeGU/wo=
=PRZh
-----END PGP SIGNATURE-----

--------------QviXNSDnz4xqXNKT33bqGyP1--
