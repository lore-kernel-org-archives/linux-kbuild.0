Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797630677;
	b=4rorNVrc0p/uIcmbPrmJ397sjYMUf1q8P3zIe4WWBxznm+55OEWSoz+0yWbyxiv6EXZi
	 yB0uxhkxMJ07LoJpgZ1VDAWiDlhAW3aEdFJUoix4+terfp8WX1sQTxysrQMyvwh4YKiSr
	 w4z45tn1sIU4ux1joe8YthIOt1S3BfU55rdUoLUCyaoJqdM9Rk1HARdNm/jYZArtIMlUd
	 aXZgTBOpkX61UXXkgQvt4znIYvn5wDqw3RvO4VZWjNThZG2VpJ3/BzlAaKZFDbkq2eXry
	 4IikDjXZsIPLQ3ahgG21m+fe5IbubfWJBCs5fYIzL3Z/qd1UjJbRMTnB2sq5u9f7ung==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
	b=LqeZgUypr04JxV4c6p7oCiRqPpp0zEnUB2n3AgwJO6nlBDbtA3aI18A0WRCpKlGaDvmL
	 j2T+/PPb5BtaXtFhoi2/pYdTVyARi0OXmaSBBJfAzsOwseznm8i8U6pLQ0n/zPU5pa2wm
	 6fzWI2oeqs7/Q9KvMRkxzHArpONZ1isjKjLkNsSnAIR6QjJIXyAf6yfoLPhc+exupz1vc
	 I6TPeMpz9NHQzirOo/bQRUvtKu5oYo32lW9rdnc2u/GP8xUR2jaHvCba8MGt5bipJs49N
	 Fh/9Rn1QdLNoO7L1kvyM5Ct26GjTgbDyG/TNKRk60ICJXYEYi6vFWCskundulVuEZiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n;
	arc=fail smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122E9606A333
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598e3634b5so91462166b.1
        for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=e3VoziQYPKtmrYVzqGC7Ev5/8CrHo9e+ynQP+lEa7GznHSefNz2aHQlJzAgYSygD+D
         KSaxynkWmF/bn/DV2cUlcvMUgdERptD0gq7MJXHKEKBTzKHhk1oS1mQYfWWwiTDdh2fV
         H42LfoFkhVGylRloCLSzHgAUJNBi+htXstjw9xz7S6TvvrbeCtX6f40FtQqko2Nu2lBo
         N4hAhKK5Ir8NErEp+Itmq7n0TEg5JUtEG6/MlBMIxqUvM/NwLh9I0FZd3xW31xELZp7O
         rf5TB22/HQPvWuTVI8ABfVKpdUxP9VbCpHG9e/vdQbalM5iut++6Iy2RNV1VT0QtA1iS
         qcEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=DnjpmdaiZv4pPD9I1z/Vg0+F5cEhHganMyail5ewt98=;
        b=sBM7jwlJzcaN8t5vRFLVbQwm1QtEtr6odu0LPwFpWtgK1kj/QNB35lQuQLQvQ0Xjz+
         zMlcKNuTJcjx7ujKmNLBC/t+Pi7TJLNwZEh5pF+4Y6t5AFopH32sABqlarRDa8ZQgGov
         7g1J1YKJ+6bmOZj1eKYls9y69BrRN717dJn/s7e/DqDiVmKZt1iDu+wwg2fyMvJRoltF
         5NPAaBvfgSWknPiFNbjMAPpxW9ZedUpbyMBN6EpA5qHpTGDO8rHH90pNRHFkKCB0UMM2
         dcoIXA1BlIoJ5KrAeZpDkCnQ2XRN+JMNW5+L2NWjcxEnqILnmzZuS7pN0v2sIJMG4GfZ
         CqMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=nnrHzi4nHXYAAfym903CrtHUQIzofmEJpkMCCIPxGre7kzE5oEXP0c4xKot1ivmci+
         Ogu2rF9SLf8J2tyCU4o2DtKI2cYmeftYMcLdLEt3crlwYFR4lUtHFIXI3XEy+7Fw8S/x
         ON3N/Waa8el8dfl1Y6Nz1BJJdM0z3slmabSk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=zptnfj+7ey14obK3lroRcmCgL2Fvj5/QHVoxvfuEUoaE16ryQzTOHhZGkKIeVnSfxD
         RnKCiN1EfniMHx+GwCZkOE2/zK0UK3h1VxD4mloNzqr1zDhbbcVSEQDh5bCoVl3azDnR
         AijnBgP4TZ8Z3brUSKd+CRSrrioZPNxKnSMDAyPnNsh8FOYC7c7pbanYrz5lvzz86yKP
         oozg6O+KoLOnSym0I4S+HtWpEQeHYQ6JyByrxX44xKPa0Og0DUsX5JhS54Vlun/s/pN+
         fxZ0ikWWdZJEAQ49iwonniUqaQVQmztt+Y+QYfMcuzbEV1eU/BiQKdTDOdhFafJvmQ5s
         rYPw==
X-Forwarded-Encrypted: i=1; AL+hErGu/RyvevmX33Qob6D4ziHEPZkN9a/toGZDGSGgAqJLhcnU3qhGFETWHq+3g3nHvClghw6CsvCyUe/15wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEX465qbdh2Uqu7ky8kSBrb5TR8LwZ/SW13JtwFoaMcPC+zZzJ
	FmTLYRruu/WmYpFDu24x6XOjMDNFAtGj61K02pIv2vywl8JM6NgtY2UpWwo8kWKDfC+ygtfVZ5u
	SHfzPZ7rCvlQsBT7ZZu1s2y/pXWyCzy7M8+xvdg2A
X-Gm-Gg: AZFdTZfTMIf5MHeJCdHpB750hxLXqiq9KmVZ1fZfX4pc1832Aktziux88jCi0R/o+QS
	a7AWvmZHVCT+UNWI0g99H4LB+AQ34XJ31TAeJxNodFlcmYRH2p6m4cmCNF2q4bmx5bFn0fJG/3M
	KGUoCRa0y2H6ccqYgCkUOrDzKrnxPjBk9tIBBpBF7uK/1t+rkYV3GbpTjoxIDXHNeekNZfcvls6
	6Q8HfYPLXPKl7MxGCgKm+nIWRZtCb9IvRoinOWgGCBxpXVszmBv88NSZgPXeD+jQ5i2+lgFeMPQ
	fEqF5OU2vTRUGNolQV+v3KEVqwdsVkvwvegcLoo/zYA6+Jbc0hFFZTr8D+COUBMmHvkspfX2GY6
	0S3CP6/9S6Iaj8d86OFdCeaR25S/CzW9lz0wIJIa+VRH7zpslKFBvWAVL4488EScfcA7sGNVG5T
	e4pjTNPflhYc2av++7d19GRW+1XYlpi+xCVYMBmw==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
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
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon
