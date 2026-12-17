Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548050;
	b=RNtawd9v/ljTsTf4R81DqzoIlNtnaXvzHxn1EQTpBm++AoIDAi9+StvJUz3+liUKirrY
	 qHNu4WtrwIbrReUFXYzlUzsYfPK7Vte1HUOVLLQmDmRtrXihTK2/8cIRtlbIxmHSw+5pg
	 n6xkfAiIVfIW+N9Sy64+P1OyxikM0BH+PoJ6KAQlSYbE+A3gT4+2yyoEuD+GDMvfIHANe
	 T+8G97taMxEQzz3Z5R2P5nE/5GG1QhIj0I1vY5H7tuE960ES73lb2Qzp3+DKGeGvd6eK5
	 cze8KO7RIKJpeSN6JpTrSCn4Mvk8rv+YmFQXEN0Glnt6sK9eJkW9RApsJ7Nlxn0dkGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
	b=wl7IFWgKSy8LJWW0yEl6CG8LtzkBKmupVORG8i1nn3CvFG5e+aZr5rh4PdZsjB81jNng
	 wjQJZfLvvPEYLMzChy6bPyNasUbhe8kvOd0T5NF4g/MyMk9/DpHF+56i1kbkkUy8kdAnw
	 lM2Mk/MTp+g/nftmW26qvORffRpTLS4fb+aaBDVKjHV+RkqfImelu2HqEYZJLzd03bCeL
	 A/1cS4bOjeZNUIfUngUK+G7UJnRrA7XaVTwPF+bfk61UMMa+bv/1SN2SStJMyOXRtI64P
	 8UAKwdcZcLeZubHEkhCsHVNqpzSLbiSp62A8yJENH7X27DUby89pqVaBDo4wxLYYr1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F02606A32C
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 22:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F02606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1667046a12.2
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 14:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548049; cv=none;
        d=google.com; s=arc-20260327;
        b=K8u7fL1oHlIPfya0XjftXkLCQoCExfRkbhV4sB3r9LvzwWH4fWBEmExrjYgb93RBby
         3qe7VABiaciN/maFVTejzhpePIvPZLb177Q5HGRBcOHwVmIqom+R0yCc0CBFCBR7uxdm
         sMVcbDq94LAB5/0xYH2kh0WmkC6j7rIC+YVGa6Hc22+7dlyjw94x84ExUp3a9eWGcPFI
         GpXhVqjyd7Lts5qib7G1SiUzWGvt8k94OsgjYdRAAMNWHbZazHyPbtUJUT7LDql/XBKl
         zqVFcfXfEyGTQF0GD7ReEXs9LsyDPL6sgU2CTDx1bWRqXTss1mobrr1fTu6eZPbUUkYv
         FaIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        fh=aTtyHbaePTpsEGqIvFPtDAu6TSIC9DfI/IaNvxejQvA=;
        b=l5K9bSEBqSjFxrSZVcXgnqvKSFuzMxilGEcic4GRHz3G55AZclMIrEWyrBMPzXdjRI
         5J3q7F/5S1OvTx63vlBpV4Ed2PEB3K3n7JdgjaAkyq2sNFvftggqnVV+sG/MzZMUS9JB
         sbgeuKBYCwCK/qHf5iBqum2ie+HqRcfTzf3LT2S9FLBghYRIM4mgwAhB5mmdGeRTvPMG
         UIvswUFE5EYc9xkd0cbJCRpfgHhT2yQP6/rV7ArsbsMwoACvmajqcIy0McsPKl3Woo7V
         TFzJ2hI+jSLoAglWwJykx7dIretVRk4h9nAR98vzmTaDGxYkrKAsl0kqjV6GQbo+o95c
         mHoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548049; x=1798152849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=i1SLX2IjoBecLAlVnbbodwFD/kaMdM899jXEDEuS9SVrT5as5SWo1MM4NUdVxpU6h+
         YLHvOKWx3b+ybDav7RNXS1TtGkSvuXcn29Jq5Own86srluiSeAUkc0dBhl6KBQtgqwE0
         iHUPEcPGsAxZtvtD5p8mcWcRZnHnTWz+pu6zY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548049; x=1798152849;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=Cc2kCe8Mefy5YZ3O7rNwyg5HKJUrSbmPCPvg8LN8LCio37wAM1NwA1DluFmbs64iPJ
         AC2ZKWZL6f+dAtZAaqTc/XiGXb3lTOU3FUq5MWUOhzXZN9gFq20X1VxOzvYcTJ/ygjfJ
         ZXc7JllhsKv38kgL1QdTmfF9GhL2CKp6gUzDzAuTys6NL9yIazY3LVT24YjDwF/Siks6
         yAiy52sDKp02NnCq0GVHtM2QY+bdUpelEH9gbFVRbn+mxKaNNyBfL5EKtAJGBVnQ0dpP
         gf2xZyzvQtfGlgvabkYb3jWhiun3MSh2+5t36Lb/rU+2AJLyxGF9T5DxFTyaNax0Lsfz
         jSOQ==
X-Forwarded-Encrypted: i=1; AL+hErFzniXFPuXGaOhR9hxEuv4MyOUrsCyZiNFif3OrmPMZk2kvRBpf+e2G6z9AxJeFFAQCw3GXxZ51i2Y8DLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfSPARrPKliwHkUMIKdNnKlwrvwzz1zaxRM6wZ07jJxNlubWEP
	xPLt0d/qF3c1PxEmM6FlRElIyUkV7HQ6oRzI/sHzkG1gWd0qYDxOY6GHkro2r0zpf0olojV+pux
	JJkF03pjiWjy/kKg29epi43s7SbUdrCp49mH7cTGD
X-Gm-Gg: AZFdTZe8b0xRCxmOOUXuHJjX4y+Eq/k3ZzXUB64qvUcFtcVBybpC8+OxmC3uSpoWtjY
	gPn+261nRtRnSpYw2DslW9wSUuYllhnp4TNvoNsdmM2Jjo3eOg7NW2Nrzfx80jXyOZdgYpxGVHk
	h0mBPK/H5QHyodXr9oQFexSgkAkWYDeDgLUfDSm90IJ3yvN/aMHvACHjQY4p87vd1q6FMoW08Jk
	LmD+XABYup/aut1bHFylphpSYP28iSBSZGjMfls+GP7YRZl0L4cvhFWtfP2VHh8tBUppknU6DUw
	670h+E2G8mMQszztVvLA6ErGq+nEEicnIiD7xTX6RJhZjh6gAI7tV1F0GW5WZTKjsAX0RpWGNzw
	KPiJWEnGhmys83X43iZ+qyJC8PdRjG7Kru0WLxt7gXhSeuKczrJyNdb9A3TTyxed/8Bnajg8AIT
	XpyvYXgACHpfYbChpF
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6cb340f682amr2141604a12.8.1797548048956; Thu, 17 Dec 2026
 14:54:08 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:07 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:27 -0600
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:07 -0500
X-Gm-Features: Aa3M54q4cYjPw8DIFRpDr4BrbB1-B4YIGRkMjWiN3CoEy_7cHDZQj_oNwlWqN1I
Message-ID: <CAFLszTgjKC1ef3Qbg5FRLgWHn78xe7+-7qg+boSgFo3_beoTZQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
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
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: qcom: sc7180: Add sc7180-trogdor.fitconfig FIT config file
>
> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> FIT image to be built with:
>
>   make \
>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>     FIT_COMPRESSION=lz4 \
>     FIT_FACTOR_DTBS=1 \
>     image.fit
>
> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
> FIT image matching what downstream ChromeOS build scripts
> programmatically generate, makes it easy to use `fdtfactor` on the
> Trogdor kernel image, serves as a template for future Chromebooks (which
> could encode board/SKU matching metadata in configuration match subnodes
> rather than combinatorial `compatible` strings), and helps community
> users building upstream kernels for `sc7180-trogdor` devices.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  arch/arm64/boot/dts/qcom/sc7180-trogdor.fitconfig | 49 +++++++++++++++++++++++
>  1 file changed, 49 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
