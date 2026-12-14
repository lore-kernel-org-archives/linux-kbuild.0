Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277200;
	b=orO0gR0n08qQ2u3E4FF6eCmpUjjnstKeQFHcJKG+qdmPrfmPgeeOFwHf3KsV0HhHqYkZ
	 NN4KJi4X5iyqw4BX7N+nwU6aPbtRjT03dJkGLpr5e20OPTMXm4QD8euOHtzjATARl+aqN
	 GxqSe6zZywh3lzM4foTbHMf8eqrMa9BTSc5EsDitkcR+CczQdOlMJX1AVMy9UZ8cvPSAS
	 mfVXzJ9lcNgKGe7T/xsbcZFcr/R0HAES5MAsKGvbeZy0RXn25UtmeyxNl/qbYeizfOVxM
	 /Wc1u8r2zwSU4o0Yc0LcGgrlxsoEZmz5ZIXeU0BIlXUg9JNOwgB0eMkDHQnpdxJrPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
	b=1whENdt7VnD8XEIst/P4rOEvCk+kQK7tvjqsSLRf+t1ruTmcxVI5WaSS+SMPuK5aYUi8
	 OPVspiNrnZK3HZpSnG2Lx43oZ5/2Tbw3HENP5tvnvRQexLW/tbQasM2/lzXgUDvnLRrRZ
	 JU75dXfYhgD2yHpA3poTsLK/d0Gbra/P8CJEtIuZBUegLY808oKUTqeuDk5luRWK9Qr3N
	 vgLXme6sEkpGzxlu7s0c0XWF2LXhP/8q8El4JG2Ny3GoGwfQyW94KaljIDSnUFh8lAo6k
	 pfYh0ZEofrGX0HuvFSp9ng+y82rmYOaojNMhOfkpl47JqNm49AevVp1Bjc27gt4OMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CJUEkjsD;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7659F606A324
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7659F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CJUEkjsD
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso474304466b.2
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 11:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797277198; x=1797881998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=CJUEkjsD7wxREoyWlB3XmdisaziFyfD2Wch1noDR49BucQVbwKMQ6cr2l7WsMyJJbV
         p1pi6DwaqsvWDy/gFSUhm/uH3dfjC590dOH9KvQmszQUDfgTjiWDl3Wir8zbydK7HyZI
         cYuRhQccLcSewW+ckD29Q+G7c1P4YC+2jEKjk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277198; x=1797881998;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=lP9gHjHhvTTdmlW1zy/fQXqJdp5y+VoG6tcNBjT43cnq4n0VTWHWZVVfPrk9zax1Pd
         h5tbtf9u5nKfd/m7I+OWJaJFRzmHtODHybvgKcrsccQ4ZOeAFd230FQJPqRpIfVc+opN
         44TAZzbn4x0eJKDzcwYs8XeUdRDaGo8BWbRfuNZtFMmT9lB3eZlFrNg7PUFihr9zO5In
         eqjrzm67qacfX7EA7ouFR9lEqRq+fOCvAfJVCYvj/q5/6ndFWpjMBHlPiDn4tWBuGf1O
         GlW6s30kS/MZYIN3PjAim1ScAiU2pG11r1d61VUYMf1Im2DoyvADmfYnzt//r68Xx3lr
         k7WA==
X-Forwarded-Encrypted: i=1; AL+hErGTHc/ah1lTrMdfJaxud+CSjAlKef/JpW4r1IXQSim3PqMTEdbqfS1r6BKomoscmno/jp0SL85M0josi8Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z++lUtrca9r+hDCoeiNSQLK/i+NH8Bq4E04ejPpv32IHEEgfv9e
	MbbqJwY9dJDrNMRQcBSbmSDB0RJ4vQNq+Z6rlfFA2x4NqAT4L/wkkrArpwR/FfjtSIM8EKASiGx
	EWT+tBdgY
X-Gm-Gg: AZFdTZf+2Gs2rpbeuVHrX5eZmlWWajeFjpBP+3C2kdzUOOR4Kovw7YUGKXTogZ+1O3d
	AwwDekmd0Hn+GBmndh38aM5feVsR+yyLvCpm6aiOg7eFs9PPGUh3eVWqpiDkYfixL9D+ZB35plj
	Hhwvr5RaGsoG4zCNtuyihWlQ4Ql8M0X3pYNQoNyztXiS2E/D+Kdj94EyrLL33WMrjqertPm9P+Z
	A70Tf/yufRILvckOHEL0/kLtkSLNu9sM9srfPSPEe2dq30YL8LW53GHmyNE513wJPwdZTPPARuO
	E8V5ushgUBd1yfpPcjNKy3QJlwCs1Qh8Q2Zg7YrbFX5SlRiawdj/g/l334Ia0PEVph06PfGZtHK
	01l3xVm+A4tT9LpikqR1poTUqSnat4hOOI7DJRpMXRk42y+CWI4aKqVmGD9kBMK0sWImSOEjAKi
	itqbRgUbt0aMZfAp3QSYlzkSAK4GaMz0tfFluIRn71P+tXYA+4JJhGDdxRvd1OMgkTZMa/kO7FI
	Xv+DUo6MoX5XEoYI3N0tB8fyD7C2s4WhzP+1Aq3kc3j+sjHMYGxTp2RNEBqjnY6OwHgJMavbjPq
	CK+xk5aux19H8Tas5zxeUQNa+G1Mmfoq30L18tPCJI3vuO/NB9KvFAa2/+1utBdsUrwEcbS3ZDw
	zGjK+nkGr22IoZA==
X-Received: by 2002:a17:906:f51b:b0:c49:9383:a28 with SMTP id a640c23a62f3a-c55f39b6fd4mr425354966b.35.1797277197729;
        Mon, 14 Dec 2026 11:39:57 -0800 (PST)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com. [209.85.208.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168142fsm222228266b.1.2026.12.14.11.39.57
        for <linux-kbuild@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:39:57 -0800 (PST)
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso4352446a12.1
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 11:39:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqj7gUKWnHdDXaN4rB87jHik7KjlwIdHdR/ca2DdPXoxL34hn+c3YWgWHy4L4utxv5h0sBCZdVc9ZZJII=@vger.kernel.org
X-Received: by 2002:a05:600c:3555:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bc368d7d8cmr133315315e9.33.1797276855513; Mon, 14 Dec 2026
 11:34:15 -0800 (PST)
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
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com> <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
In-Reply-To: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:34:04 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
X-Gm-Features: Aa3M54qLFlXygDDfycul28r4LuP86Th__IWaoE5lGRQZ9LD0MItJYWt3pne2V-M
Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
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

Hi,

On Mon, Dec 14, 2026 at 3:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:48 PM, Doug Anderson wrote:
> > Konrad,
> >
> > On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> >>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> >>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> >>> FIT image to be built with:
> >>>
> >>>   make \
> >>>     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >>>     FIT_COMPRESSION=3Dlz4 \
> >>>     FIT_FACTOR_DTBS=3D1 \
> >>>     image.fit
> >>>
> >>> Having an in-tree `.fitconfig` configuration file for Trogdor produce=
s a
> >>> FIT image matching what downstream ChromeOS build scripts
> >>> programmatically generate, makes it easy to use `fdtfactor` on the
> >>> Trogdor kernel image, serves as a template for future Chromebooks (wh=
ich
> >>> could encode board/SKU matching metadata in configuration match subno=
des
> >>> rather than combinatorial `compatible` strings), and helps community
> >>> users building upstream kernels for `sc7180-trogdor` devices.
> >>>
> >>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> >>> ---
> >>
> >> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > Thanks for the Ack! One thing I just realized is that I messed up and
> > totally disregarded Michal's feedback from v1 [1], where he said:
> >
> >> I would consider in this case to put it to any folder. There are a lot=
 of
> >> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMH=
O better
> >> structure.
> >
> > I don't have a strong opinion either way. Do you? If I put it in a
> > sub-folder, do you have an opinion of what you'd like it called?
>
> I'm not quite sure what's the subfolder supposed to do here - just
> hold the ITS file?

I think so? Maybe Michal would want to clarify?

-Doug
