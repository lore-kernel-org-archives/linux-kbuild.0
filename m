Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630663;
	b=KLvd+vsj+XgmjH4D4RU0ea8a2x5J+6moMUTmq6DqzWoeRygKW4ACxDJiCpQ/A5DrrLx2
	 IpReYlW/UHY09dxS+2XSZAlpmk2yqlbINs1Oox4OyVctOkQlkFe/P2wLMC0IhDm23QwUd
	 qY8A5t1Rygr+8EYAM3ZCxVxmKuB4vOXZlmr/tkgz1uhHyYy5cP7C4Jdy6eq833/EJft6L
	 b/qBIF9Qm+ee9ylqViTjeE7+ivQ2zeGL5+XLMR95fLIJbUovXWNU0uwDJ891R8+N6YywP
	 bi8u2mOFEPKHDWHV/4iKFBq1ZWTqrgfPx9izqxTJQyql56wBGHzVNMWuIQdL6XTeLMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
	b=jXiNanxROu5iQbyODz81C8yihEX9RVA65vnLpVbX140L+FaJGbia2+GtOoFb+XIVu2L/
	 jb6vxw+lXNxMn1OuS5qeQHd4A2MHYDFGO2anWp6DFmOAl8pmCP++dJidDtbKohV0crH0Y
	 cdk2tmV1uJOE5qztlJO+p4/xnRfKXkoeLWN3CyBuqDYAsY9ITnTeSFXq2HuYvlCXQ3oX1
	 ZCm0ebzOv9hTIs/wKt/H4wceQ0NYuavkiQzJmXvWBnyCckbFfVqtO+6XG9crEoz9soWk/
	 BYzYvny1NLbX9xzCxic34Qq6vVIPzp5ps6S0tLq01IQJAau7YLnG467m3Qkq70KwecQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M1PDaLPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.75
Received: from mail-ed2-f11.google.com (mail-ed2-f11.google.com [74.125.228.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F359606A332
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 21:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F359606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M1PDaLPw
Received: by mail-ed2-f11.google.com with SMTP id 4fb4d7f45d1cf-6b8dc672b7aso773605a12.0
        for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 13:51:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630661; cv=none;
        d=google.com; s=arc-20260327;
        b=pxZIqWs0WUYS1bm32Ceo3uld17WllJysH63+o1ywbt7KrFUWAJzBlz3fisUBtPN/ca
         ZziBiQHr/XoQmPxZGispu4jzkBwOX95xKUs1wZ/VwBe80qsN7rn5XUlNgU3u/tWF5SIz
         ag89oyujE1orKl+RSuPhSDvXmG+DDVjd7AUflzxZgAr3V2gdiYQASDuyJbB7bKLgGhJY
         rSdoFHJjODVuuXiyqcL0h2pv2Fqn8h66tjgpTRhjpCAJ7hcfO8A73u4NWkrBr0xRsIC4
         tIwNtOxx1vbrIUfnQnWH7wJI0HaSDC8iNjuv3YmMTK2bszAqrGX6HaUmA4l7A8e8vmfv
         TBeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        fh=DFAHf/p2buzrLL44O4Qt+u7YXa+rTdaacPAGvtbHWlA=;
        b=HY3/wJ6VKLpCnQW3FshFs8k0o6k3upaxf6ELTAQ35126kmQgyTfmxaXTASsLb1yyDn
         i31JH4ARQ47i2CB6LqJC+wO4n9sueNsp/q18u0bc8T28kFcKzFmIr1gn+1d0FWiDDQvO
         IP5zesn2qCCrvdDSm/bisZL9C1pZWIOC9ZyDiE+QVO4S5ur0od040MSB1LOt3VTeELNp
         ZXqvmEkjNnekSd3KgC4zLl5hkf9wyJrLzLid8MIaq9G8XxIXle90C9Bnzh+R06LElC6W
         GRU6dHuoWD7Kawup7qEguxveWgWOTMD321QVsQ4O+wyhWZjyKMxuESZh08kgt6yGkT9O
         JfPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630661; x=1798235461; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=M1PDaLPwYf5ZG/Xv5gWbqHCeV49ryucVYVSHy3i5m8qNj3etJxj0YOEvazVEqNXP49
         e+8Vpkc2eOY9cibwdQh8Cz4Y0YSxK6g2+yd+Ev4qt8wNQP274EkFE60elEegxBjB9OYy
         213F35xpjBBr7nqUMIElcKJ0VHEh54N325inE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630661; x=1798235461;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=ziTQ7mDaTK35HRleNcpDUXZiCv9BVNTY27W8z4jIbJI43bAaizzmpT8yjNyE0c1ND7
         Il9s2/AHz/dUzIJp0x10vWZlUEfAOCLJ248W2C2KH+kdcldpPZr11SWf9UpX5IXOn6ic
         aPXgv1L1OAiGTJo1CEvz+EohLsaZooepS//fINJSBoHOD/VUA/gILUxWFknqji8JWSCz
         c1krfhwtA1LpMq1CgS15v4gDNpXq48rqIo5M+nhuJVn+s4AOrrkdIEP4aRzEh2tzYktD
         8lomykjA2efrEnUfmtJ++d22CCdDI6ike+TwjPLeSF5lBy/y8N2rEJcaEQw58m+T964y
         y/rg==
X-Forwarded-Encrypted: i=1; AL+hErGf8jfPUvUGZa8AH7g+gK9Q503A/aZLBqkkZOu/JGiCWXXiIlELUaTWeRPaWrWnIgzxnEB8k5PdzjTx4Gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNsu4jkuEEh+prb6N8oQi4wgAB48S6LTH9LQYpsVZGUwrj/TFZ
	Br5o+3Sm2r8z0CzAtBL+U6jkZOiwtgKB0d7ySu8b3cyDJO9UJoX0wmeCki+mL0/DVtxNsXipavz
	p8qoZaAyoo0dqdAi2+wXl4fGU2NUHxp5Zb+AZDHDl
X-Gm-Gg: AZFdTZc20tHQwv0CvFhGWsxRdraTPvktOG/TAXRWFq3KnWwmKCBX1eTe/UPwZ6n/qNL
	/fPHBzxjH/hCxcYWQJ7h/FHZiSJpwGIr9zbZQVr70y3JiP1cyGxjIHWjJ68YKZ1uWt+wLVBj42A
	fERVhxcFK8qsuBpoYr35FEttJGRPAVRaym1YLXIRGRgxuZKtiICYozuGpCrnXbopaEro3UwAcjm
	LXFJ7KcS1mSkewsjby71aoJ31cLpxW6OKk64Vak6ER+ZN3aPg/tUuf0xDVUR6HbQ/2ObIub3ahe
	JzOa9rlsd4nhgTa4mhiTeCUdUzvDIkqQSqmYBV7QR8+oKbAyKrDvK1XT2NwR4w1T5nyYB80dIm2
	2sXBFLFxPbsDcBlKjeNWkDZA1wYddBNZY4+eJI/dhG1GqbTFYhJeQzd7BFN9jEoOmT1JhxO4lEZ
	gToJKzVuRXjEI6mb4bfz1bSuGlkbxOQd4zQ+Mbkg==
X-Received: by 2002:a17:907:519f:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c56a374d79amr481636766b.42.1797630660932; Fri, 18 Dec 2026
 13:51:00 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 15:50:58 -0600
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:22 -0600
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 15:50:58 -0600
X-Gm-Features: Aa3M54q3DV_jKi5-CgcnWQULi7ZUOnorToDPh007IHvPH032sxAVjHAE3IyfswI
Message-ID: <CAFLszTh4v9zSwuLivm+QKWADWH5YhUxpLZoZSOSknWpAimbYXw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 2/5] kbuild: fit: Support selecting DTBs and config
 properties from a file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Support selecting DTBs and config properties from a file
>
> Allow passing `FIT_CONFIG=<path>` on the make command line (relative to
> either `$(srctree)` or `arch/$(SRCARCH)/boot/dts/`) when building
> `image.fit` to select which DTBs are built and included in the FIT image
> and to optionally set properties or subnodes on each
> `/configurations/conf-N` node.
>
> The `.fitconfig` file uses standard INI syntax parsed by Python's
> `configparser` module:
> - `#` starts a comment.
> - Each `[<dtb-name>.dtb]` section header specifies a `.dtb` filename
>   (relative to the directory containing the `.fitconfig` file), starting
>   a new FIT configuration entry.
> - Optional `<prop> = <value>` lines inside a section set or override
>   properties on that `/configurations/conf-N` node, or on a child
>   subnode when `<subnode>/<prop> = <value>` is used (for example, adding
>   a `match-1` subnode with board/SoC matching properties per [1]).
>   Unquoted integer literals (such as `0x070406` or `123`) are written as
>   32-bit integer cells; all other values (including values enclosed in
> [...]
>
>  Documentation/kbuild/kbuild.rst |   7 +++
>  arch/arm64/Makefile             |   3 +-
>  scripts/Makefile.dtbs           |   9 ++++
>  scripts/Makefile.lib            |  25 +++++++++
>  scripts/make_fit.py             | 117 +++++++++++++++++++++++++++++++++++-----
>  5 files changed, 146 insertions(+), 15 deletions(-)

> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
> @@ -376,3 +376,10 @@ FIT_DECOMPOSE_DTBS
> +FIT_CONFIG
> +----------
> +Path to a ``.fitconfig`` configuration file (relative to ``$(srctree)`` or
> +``arch/$(SRCARCH)/boot/dts/``) selecting which DTBs to build and include in
> +``image.fit`` and optionally setting properties or subnodes on each
> +``/configurations/conf-N`` node.

This doesn't describe the file format, which is only explained in the
commit message and the parse_config() docstring. People writing a
.fitconfig file will look in Documentation/ for it, so please can you
document the syntax here, or in a separate file referenced from here?
That means the section names, the 'key = value' lines, the
'subnode/prop' form and the integer/string rules.

> diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> @@ -5,6 +5,15 @@ all-dtb := $(dtb-y) $(dtb-)
> +ifdef FIT_CONFIG_FILE
> +ifneq ($(filter arch/$(SRCARCH)/boot/dts%, $(obj)),)
> +dtb-y := $(filter $(all-dtb), \
> +	$(patsubst $(obj)/%, %, $(filter $(obj)/%, $(FIT_CONFIG_DTBS))))
> +endif
> +endif

Since all-dtb includes $(dtb-), this also builds DTBs for platforms
that are disabled in Kconfig. For example,
FIT_CONFIG=qcom/sc7180-trogdor.fitconfig with ARCH_QCOM=n puts the
trogdor DTBs in a FIT with a kernel which cannot boot them. Is that
intended?

Also, this filter silently drops a section name with a typo, so the
first sign of the mistake is a FileNotFoundError traceback from
make_fit.py. It would be worth having make_fit.py check that every DTB
in the config is present, with a clear message if one is missing.

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -160,6 +177,49 @@ def write_ramdisk(fsw, data, args):
> +    if len(val) >= 2 and val.startswith('"') and val.endswith('"'):
> +        fsw.property_string(name, val[1:-1])
> +        return
> +    try:
> +        fsw.property_u32(name, int(val, 0))
> +    except ValueError:
> +        fsw.property_string(name, val)

The typing here is loose, and anything that doesn't match silently
becomes a string. The commit message says 'compatible' can be
overridden, but a stringlist such as this one starts and ends with a
double quote:

    compatible = "x,y", "x,z"

so it is written as the single string 'x,y", "x,z' instead. Also,
configparser does not strip inline comments by default, so
'match-1/board-id = 0x070406 # blazer' silently becomes a string
property rather than a u32. In the other direction, a value over 32
bits or a negative one gets past the ValueError check, and I believe
it then fails with a struct.error traceback.

It would be worth using dts syntax for the values instead, i.e. "a",
"b" for strings and <0x070406> for cells, and rejecting anything else.
That matches what people already write in the .dts files next to the
.fitconfig file, makes the typing explicit and allows multi-cell
values. What do you think?

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -170,20 +230,35 @@ def finish_fit(fsw, entries, has_ramdisk=False):
> +                for pname, pval in props.items():
> +                    if '/' in pname:
> +                        subnode, subprop = pname.split('/', 1)
> +                        subnodes[subnode][subprop] = pval
> +                    else:
> +                        write_prop(fsw, pname, pval)
>                  fsw.property('fdt', bytes(''.join(f'fdt-{x}\x00' for x in files), "ascii"))
>                  fsw.property_string('kernel', 'kernel')

If the .fitconfig file sets 'fdt', 'kernel' or 'ramdisk', the property
is written twice in the same node, which makes the FIT invalid.
Similarly, 'a/b/c = 1' creates a subnode 'a' containing a property
called 'b/c'. Please can you reject these with a clear error?

Regards,
Simon
