Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548055;
	b=L3O+ssJjwd0kvYnriYpal5z/OnF/nOjWT6/wFAriOBc+/qS0UO1K3ZsXsl7Z2tnhXkrb
	 8PXaPBoWtcFvsOv3g/vcYowGPNdbyGaraBeNMWk1BpZjKYN3Shg6QQBqLbnifNQ2uQgU9
	 7072AfaJk1ESWcmooLpuTOV2bFvlNen4BcTl1dMnsQklWdsIMI62hn3aibWdXgEUb4igm
	 3C1ibQWck1RgwfJCKu+Li1Au353M2QLmc1VFC+4C3Ty/1qbEE9z4WUQ5W+SJuUGCEHvHI
	 MtJxknjl02H1pa+06V51UE9nm9ieJJSmV7Y72em1Jseu91+OTNxu2QJwaPummoPk43g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
	b=K7N39FHsO4Ns1fvKRB0+GJBLe+dRSYFzdJngonyFYnXYEBJM/dywbSFFgS0iARfRyC8b
	 BUYAOjkVjpnXlp79RPNxULsWnvY+PP/ARG38qvj19I4hNbMD261VmQcnihbh4KuQG4cdH
	 TQbLJZ0/Bq0iggHhUZcvgul1cxiIvZOJUiFDFfiU/0GHlUvzxGM4Ow9K2y2TJs1CKhVXX
	 A6c9BVoYEdtHB+ght6+gyzAIWuCBwSht62hmgsRtRHIKgMfm3DgT4qjDEXImiftKTTjDJ
	 HHlQogZi2Kyy/owIUlZNCXfPlkk0XCLuIjT+X5lJ1xuzYt1/eou++KDoV09ex+QYEpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBA4606A32C
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FBA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1879375a12.0
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=p4syYTj758x+PhEVqH5VnCMGevAHuSgiSHmH1fmlKCyzBc0GgxKwp31bIIOwHlMfcA
         QAo82NJIxvnvUsTQfaOlfl3PGG+RKa0QtEGkm2KVpOtiqw4XedVA+TgpK//zp5gffIG+
         3MSFmGBYP6OsAqTuDfOwnowiTBnKXcQ3oFj9yFjkD5K1CwrCuBea9NeupUpdhvsoH/cH
         iuoXlBX8YZB804kVfvhDytVtjEJSGQXBOUfzAUyxckdNjAypwJFfG37vt3JzjSstquv/
         3h2DXobXPW2QSdcJPb2mEUW0Y0oZAHYM2Waq7JVE56t3uHkppQ46obPXD+FphSsO5hFX
         Zaww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=ODLNTt/MoZUTMfGRKprhLuc1dmNNXX0cIZ6TRdq1zdI=;
        b=Aex3K7k6MzIXZQrBaZna9aiU6VGB0f4wg+QMuGkwszb8DEb3Sndxm93lDeWpqlPrBm
         L5fyzR+2EGNRC9dKWDbEGQxAaNCR4b27lIqdoLFtu915YWyIhzEnthcCCcYXdc9Thrk5
         ZqEZiV+W8kmNikgxmK4WOLkHlV9dO/Utudruy4m/bh0sxAOJMqnhXIIxvPceOTW2VPFW
         qV3AlC3zfCaBACMC0lLj+GjU8nxqby/0kJXnw9cJGWSufq66Azb8p552faKlvFJmGtHN
         lgJUxIqekZW2gMJ3YD3ijAHXEV71VZE168UT/EO476/BCfaQ6CNmOxGJvG+AbdyRQuPt
         2b9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=kzALZpwwX2igAdhmegk95uU/kbEZK4jB+c+aHgu6eBW/EgD5CHFZ82oZQK1yEeSiBw
         /k+WLySBsVXw+EUCWzm1wUWMqehXlGEQKL2OwbgzkQf5UF65EKldg561mWi41ozitFJj
         WW76zoAbUjR44NECFYB03nK2y96bwsn/L/nQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=uHBC9LI0DZEVMFe8oGckyySeCc+I2IvOEnmZ3gb+kVHl9hVKcxfKXxcMnn9gzC/dr/
         Q7taAJC8oI0TxjbOjd+3QDXPIdwUFnkE4j//SJm43cGvqJvb6+gvROKavkEuJ9VTdH7l
         lD/auU2gm9CR5V7/uSaOH09LT8dYx4OHPUB0RwtwuvPtjEUCArab8j21hnJms0OjAeFt
         9t+XpVq9VbvwwkdLjoi+PjQzVJQSh7m9UVXxLiI3ftOEQyUuge4lnh9dHgpFWzYudlCv
         6XQm1YjlDnXMv6wJiWpDcxt49n1dFgYZArIr2FJ5LCNAzCY+C3SHWsO+aVSRtKSbUJHN
         g6rQ==
X-Forwarded-Encrypted: i=1; AL+hErECrzWEot62QOuzA05XehZw89Jm2FgaJGCQC7a5bACBVAaSD8BIVLdixRed7qgUv7J0jfps/ar41M09Y0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/AactjvqGTQPrQCpoDL8hYnX2G24l9GemMMsYlmtrMNDqDZ6f
	M6AaZryjqX38W6nZX7hFjYUfoXH80pkVW1yghGCJKoV4dIODTxnv4zXX4Mt/HEVcnJCh72PIiac
	7Pe8bB4tc4MlrXZhtutsg1vEKNB34PzPA7/mCojmq
X-Gm-Gg: AZFdTZcP3/FLpAEeQ4HKR2pesHD8D83JIgbFvppepy1XtgDKn6Nmys74wBlVDKA+tdq
	NMZ2Z0TXoSyIahCyWSn2le9Fkx7EMvDP8JPfb7JToz/riYwcVLEqHlHdhwaYil3FNECpeROSyH1
	yx5YJPqk3xvDP2d7JPY3c9KmUqyFTO6rR8DC3ZLSJt1xzK+Y1e1SYc1RXggh01S/8KBco6An6ol
	aWh3zEolY/0N8o9khTw4/9Ofr+m/QR0gCf7Qo0+gkAm3omnMVBtPiNKWC6ixRo5naU6TytM+O2U
	S+ku4FTL92uNhR32NNPqZnn7RakdogwBDwm+oSAFQQKdK0kYuKr8+CX7v6n73juU44YSvnPjkEQ
	Jkyp0pXSUkrc471p7I5Zlh4487b9uw/JSAF7mI9nYLXjFmbuW4at0Iwvdm4HxhEMMBNmyV/4i7T
	DCQx3uymtWIpM27CRTtg==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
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
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
