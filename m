Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078916;
	b=XuSdDfuReZCdk9S900qNHzME4lejIFOoO5M3o+pxZcZtxSQR18IUTIv2cSnk3ow0p/sb
	 KaJYU45XDX59UGKIJveO0mm5KufZGe0xcZDBrj3DIDEC1epIGXK7dHRrv4P6LU1pIvJly
	 V2TWCimJbGrls/un3Tm9kVzd0pScScCBUSBRnrdxDVLV6pQ+t3rJ3bKsWKcFysmTGq96x
	 FMcFKmb25s0evxL632lMgh9lMR2IddejQIjPne2ufIXLzVC/STH2DvVf4EUP/t41wjV4f
	 43ylv+kHHbtro4D7aJZnpnVZoEQ8/VENHp1Dg2/LzMb5pCCMXKEI7izJPiUnwjsKFPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
	b=DpZ3flQGdmtHwae878M2a1eDZ21eKHYCn8ct03WZM+3kQVKtpQnQG6fdY1W34Bww0wzC
	 doQWTYLEPRaqW6g1Z1Z+Iq7YiV/0N5gn77GIHJs9VfDffH2aV+IEZ7lWKWDARvUeJWajJ
	 l8V9bom8fSksqXtE4gmzxPyiqnxkMXBLQBx6/SikO/kdJ8/i6bKzZ5fFaQEzYsS49U2Ln
	 aOjD6992CSluh3vmyrR+eCiIFRQsd9upJzvThK3HClMdhLsc26w8ezfR5X/uEXO8ubdl6
	 oxgtq9Y/ZRR66NMCqiBa0OWMI6tXVltvIRlOfV50c0/AjVWARAvhR1i7NPCFSsLviuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Bb+exWL7;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3526606A31A
	for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 22:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3526606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Bb+exWL7
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2022389666b.1
        for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 14:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796078914; x=1796683714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=Bb+exWL7IIXvsE1VBhOuX3udBRjh3ryxyb+MG4UzwlEfVpk1z6ndiKCYPcvpTR6ukY
         Qsm8lOpnOHZ9xUcyX7LosRTwSobCmOVbSSVengjRUip1nHJMS0L7rV29ok6/RH/Ekerf
         qHpeQh1MpgPIuMui/HthXNZS6qUubsySNjxDA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078914; x=1796683714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=Bf+dCLFplInu/rtsbq1hutgenrtl8qpD56i6TGuL2nH+o4d5mWnKqA0K7DjpmPcm8N
         ZPXFhg98GqeB+yMB6zd7rY0wkhCeGgrNfHLNoWILaXk2yB+M5qXyVQLaW/6HhUAXP0Ds
         YqrIuAX5jtzcFobw2bO/x2Io8VUEjrq7cTcFiW+zyOPE9PaLINPiIq+1N19dErI0zIEs
         IptNDq51DuBO8/21v/yyFBpOUcGxNrmVzm6bCzkebJylcIPbv6Zj6GnNQZoJRAq6ND1T
         h7te6GciK2VEBdcpPaHOQcfGdw/NorgK+mvbdDzcKJQ/DW7RpY8RqJ4kiRfigVYgLAG9
         KLiQ==
X-Forwarded-Encrypted: i=1; AL+hErHjJajszc+9NLSF6SzDuG+sbP6s+arw5Qo2DRTj+GxaK84Fz7+UrPvK7/01aXlvSyTUEIyI/7wE+j5PXk0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+urKYyeli42qN9b3RAt2wfQfBhLlP4qaQk67i2xxvK+uOvYlhM
	Em1J+sowdJ0MmrC0+OXfZz3GcYf9c3bWJ4j4HPA87wB/iy1Hj7DjMvoHmBNub9NW2iG+k51vEcI
	OhYyD12Pz
X-Gm-Gg: AZFdTZf0boOz5PPBfFs1ZfZTQXZF2ZNNbize3aMeg581/YGcjtrQIDdJp8dv0vLyfli
	taIWAQqdEXSniH43ZXBzvQ7YaZHEBzW7L5OiuG52w/MMBqire4HmYMFkoR562mvqeCEh4Xk5R7i
	XU0hExT/ThdsWt1TTbUk3pWWIsrbdX/qrVCuQVG58AF25LPPuCXWVZaK8jcO5m9DS82cWCpYTDP
	OoZP14+OIXT+KxlXVcYzot7xNKHf3blczekPKtRPus4iuIjNIIg/5OVU0FcCdydEtzFtpw1ajgL
	EA5z5DcG9bjk+d4HZskirvkcOXahlut5G3+ENZu1UFPo8IBihyYao5RXnOov9OwST0XjEjgHNrK
	gox5gz/xPs529d29k0GBAa+W03tmxeFLiZbC76d0FeV9A9AY4El3GgDtW+1mTlX9GZNPMz0rAIR
	DF0kHSfLPD0vd514q9TXsjNx7VgYK4fsNF8KthCUFqZtEwvU5pPJY95Bb78i9I+m9oYN6y8tO1j
	u/4xVjxUY3psyJnXaRjYQ1rr1NkGCA34zQ4hCnYv4S7DFelf+PkW4V1NRouWruNKWsQKrPMmWKJ
	ZLWkhMmwoYPryAKyiab5h1o5F4wuzejnwnmVu1EfHlsJ7ETg4/HmmZOOrZISVIKSYGGA7/U10qa
	yp/8HErpJY074MQ==
X-Received: by 2002:a17:907:9301:b0:c46:78af:6150 with SMTP id a640c23a62f3a-c5131585160mr3104547466b.2.1796078913938;
        Mon, 30 Nov 2026 14:48:33 -0800 (PST)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com. [209.85.221.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022b2bsm1208682566b.83.2026.11.30.14.48.32
        for <linux-kbuild@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:48:32 -0800 (PST)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3edaso7590326f8f.1
        for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 14:48:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3N2O/68vAbIlNpEYOYS6kcxVWHAMIVGenvEuVgq6qXgbze2jl6I0okteXsT3peS0S/NeFDKMXb7DADEg=@vger.kernel.org
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr87878471f8f.27.1796078911753; Mon, 30 Nov 2026
 14:48:31 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid> <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
In-Reply-To: <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:48:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
X-Gm-Features: Aa3M54oVtwFpV1BjmhnosWdZKgkOLNAKOr7D5qThX-H3WY7nrZl05pl_ud2TjQU
Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Konrad,

On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> > Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> > SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> > FIT image to be built with:
> >
> >   make \
> >     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >     FIT_COMPRESSION=3Dlz4 \
> >     FIT_FACTOR_DTBS=3D1 \
> >     image.fit
> >
> > Having an in-tree `.fitconfig` configuration file for Trogdor produces =
a
> > FIT image matching what downstream ChromeOS build scripts
> > programmatically generate, makes it easy to use `fdtfactor` on the
> > Trogdor kernel image, serves as a template for future Chromebooks (whic=
h
> > could encode board/SKU matching metadata in configuration match subnode=
s
> > rather than combinatorial `compatible` strings), and helps community
> > users building upstream kernels for `sc7180-trogdor` devices.
> >
> > Signed-off-by: Douglas Anderson <dianders@chromium.org>
> > ---
>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for the Ack! One thing I just realized is that I messed up and
totally disregarded Michal's feedback from v1 [1], where he said:

> I would consider in this case to put it to any folder. There are a lot of
> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO b=
etter
> structure.

I don't have a strong opinion either way. Do you? If I put it in a
sub-folder, do you have an opinion of what you'd like it called?

Thanks!


[1] https://lore.kernel.org/r/fed9a5f3-8da5-4755-b75f-5f9ef22b4388@amd.com/
