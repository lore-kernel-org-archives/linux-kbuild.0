Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061051;
	b=Rqhd2Qfl/Y8eyaZtbv8Su0ScAnM0xwjTrn3296GV/foIxpwXpgdRj7wsbHJtgjEKKaJC
	 pWE7bKpFcbyLO1+42KktWFP6rBEvqKgflVwSsxJrMr4SXpRYTBcnOl30iocJ+qlz/UvUi
	 pqe0Mu3M4p/zOYejaRCbRFwZVCE0NhnQryBC2OGgRVjvikez4XLcKrpItWgVtgEPU2nm0
	 DnEykrM1GNqBoWDvxJmqc/FCCxQZJ943DtLjTFmw6214oOXVO6A6DtSQYIwet82m6K/Cr
	 HpP873tU8roX+SRL6dgNtmUoUajLV0SJB/Q+UFI27zA+exBHro4d7UBMkWluWbf9Pug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type;
	bh=soFPkiORLCGtApSwCzsjZm1bMkAFDJRR8vxgpryAKSY=;
	b=33GTdU7wLQ9SP/l5eYGg5EfZP5//Ga2RezfqWOx9UFnWx/4vXfxmwmYELo0xuAhgWUkR
	 QZzw0YPDKzKGhS2uV9Aji9TXFSJFLWdoc6lA9mFXD24IU1ALjbU1MxBZJqEpfuAHhMdxp
	 iTXboLPzV2GplcHebFNwv/l3zpJTSpuEWehsg//d9zW2+RBiOjxPHc+i8lYi9+EXeayO7
	 VRVVMFR2oAj3LS6Hd97lQ1Oyd5OCZFtZMupHLCEMtO5Pc69oa46S0mf5F4qfYBi9jXg4Z
	 pHO2brQ/+RN8S2ex4WatFLycOUt4iEllK9m1rZHknlQe/GQNDnMhwYe2NueZpq8+cWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhRCEXw5;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E93D606A31C
	for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 17:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E93D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhRCEXw5
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso133262405e9.1
        for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 09:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061049; x=1796665849; darn=vger.kernel.org;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=soFPkiORLCGtApSwCzsjZm1bMkAFDJRR8vxgpryAKSY=;
        b=HhRCEXw5565vpjaM6kPOzXtB4RkkGUsQLcefogAD1aN7IJJAUdNtsNRcSTiIUJ2zwp
         pdFfatCtan3lW7QlGa5CN9HzlySHA4i/2AuzjVorC/p58gitjkgKXX/czMuf+Mvp3y49
         9w9mewRpXS3iSy3hHq/NgsMr3XxzygHbIbWmTzyi2J9IrI8ulPxxqpqVqp/jUlWUFlld
         akNoiqtT5S9jBL2uE0vNIOV5mJFdDj2ZIe4Nk999OFPaWkd2AIIm5BOCdDK5Bx3mZP2u
         1Q5BlNFVm2wwXC8MH3GfIPmnu4gN24yfBWmJMtpyvPfROBYdyTqFcn5kcgvFIXR8OC8c
         /6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061049; x=1796665849;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soFPkiORLCGtApSwCzsjZm1bMkAFDJRR8vxgpryAKSY=;
        b=R1xnCT5pjCmm3MhMiApHII7eE3WMzQmnwiu5q7dbcSuFvndJq5ABV9yCX6T81TcLCG
         e1L3/n5mKxTlvVREX8Hjj25CGOiFAHVgVuarPxjHqALDwxASogJGN3SQOkGIxyA7vBTn
         DEjvGdPRXnTjYyO3otpXAoUlm4GmtjgUXVNNul2Z6Bek9Boq9D9EtKBTIaB0DwvAQsno
         tu4MVjuZ57yTG4k+kuXGrymdCenqLoQe6TlvKFoBWJaCszCLQPJGJTleqAWnXUzWGnxw
         mS6ECcGx44LXoVcXiRt3AXtGOqALCwR9JWaczHSP6PI7YUpDdU5AMuOPXZsa8aNAbZSV
         +xkw==
X-Gm-Message-State: APuU4Z+uhM6P9W48IHst2MBu8E8WKklNKo2tpa3gNBXGvrXpzOzcF/ZR
	urPQTqS4ulEXBOkXeIaEPpYU4aUEHJCH0WDZilC/k2LPtQaksn0Mc7WK
X-Gm-Gg: AZFdTZfpeRxO35zOkAi5juj/3tnNj3AFUyomXLTCeOiCh1IDCskMKxBRXgwB1YC8SIT
	H1qHjZBaPlyUtq4Ag3lvWGYJS7tRMNZfRwTnEi96sXgBOoa85ZRQQiKr22mapMd4laSDD4yJHUm
	QkATRYc1mlCI2UizIc6+zTFJ390ZNJ6Ku1CkZmpkbycihWd+ABJ7+2enBBA0a5yWdR+HZUIfugn
	AHXs7XixP7TeLP0LM4C1zXDNgY7wSbA1JKalmV5RHGV6aGYsJFxcteUXDpWoN71iO+fU7P/HA6N
	deHxbxN0RgsmYqvXKwumgQl0UdrrgNIev9VlD7RrQW/VA7kuJw/SEYPPlDem59vOFk48xoOIBkl
	hBhMOLwZHSWWdnenBfKZvZTa3cqj15/jeedd1qTZo5hkxLq9F7cH+hFNKFSgJrFbD57lmbb7Fvk
	AOm+hrqIO3EGQZnJhVqfFUzc/oHq/jvwFrLHG19NSmBfUNRSqvAOPt5TV+ybjrCoSkgXbW4+jyk
	2XztAAnDgQYQ9RcGDlf/WQQl551nkcdRRfnq4+8dUwDu4CCrIhYG7OeHSaZxhh/RGuPjLDidcay
	E45qK2B+WoZ2wEy9lzEGQWVk1CE00cx3uDbKBaooxB+I6msOqOC/ibYA1sLUgL8V+GoK+UJGoc5
	V/VW7KurkZ6X9wpSiuzTNXg==
X-Received: by 2002:a05:600c:3484:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bb88812f16mr692544685e9.24.1796061049060;
        Mon, 30 Nov 2026 09:50:49 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55152539f8f.45.2026.11.30.09.50.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:50:47 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <f3cc0ace-fd66-429e-a608-d7b8d4f4068a@gmail.com>
Date: Mon, 30 Nov 2026 17:50:46 +0000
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
Subject: Re: [PATCH] scripts: kconfig: merge_config.sh: treat =n and "is not
 set" as equal
To: Gibson Bell <gibson@gibsonbell.com>, nathan@kernel.org, nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, Mikko Rapeli <mikko.rapeli@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
References: <20261130144507.76327-1-gibson@gibsonbell.com>
Content-Language: en-US
In-Reply-To: <20261130144507.76327-1-gibson@gibsonbell.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------EJEFv63mz0cXxZhix2jWaLwb"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------EJEFv63mz0cXxZhix2jWaLwb
Content-Type: multipart/mixed; boundary="------------vJehjJ0XIB2WqzHZCIGWWWNp";
 protected-headers="v1"; hp="clear"
Message-ID: <f3cc0ace-fd66-429e-a608-d7b8d4f4068a@gmail.com>
Date: Mon, 30 Nov 2026 17:50:46 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH] scripts: kconfig: merge_config.sh: treat =n and "is not
 set" as equal
To: Gibson Bell <gibson@gibsonbell.com>, nathan@kernel.org, nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, Mikko Rapeli <mikko.rapeli@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
References: <20261130144507.76327-1-gibson@gibsonbell.com>
Content-Language: en-US
In-Reply-To: <20261130144507.76327-1-gibson@gibsonbell.com>

--------------vJehjJ0XIB2WqzHZCIGWWWNp
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Gibson,

Thanks for raising this!

On 11/30/26 14:45, Gibson Bell wrote:
> If the base config has CONFIG_FOO=3Dn and a fragment has
> "# CONFIG_FOO is not set", both lines end up in the merged config and
> Kconfig complains about reassigning the symbol, which is fatal with
> KCONFIG_WERROR=3D1. Merging them the other way round trips strict mode
> instead.

'=3Dn' isn't really the canon output for a disabled setting in Kconfig.

While it's accepted as input, Kconfig will always either omit the option
entirely, or write the comment for clarity: '# CONFIG_FOO is not set'.

>=20
> Both forms mean the same thing to Kconfig, so treat them as redundant
> whichever one comes first. Before the switch to awk, strict mode

Rather than using input order, it would be more consistent to prioritize
the '# CONFIG_FOO is not set' format when merging and writing output.

- Julian Braha

--------------vJehjJ0XIB2WqzHZCIGWWWNp--

--------------EJEFv63mz0cXxZhix2jWaLwb
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw23dgUDAAAAAAAKCRDElYPCBXNxIBP7
AQCTTleo5562lmbMEdnGf4Cmzl9V/+ABMJ4OWIxNfoiXJQD/XQkmsBKLJhKdbv2a2WQJ/qp/U4ZC
Yi9/iL6ncycNLwg=
=bauE
-----END PGP SIGNATURE-----

--------------EJEFv63mz0cXxZhix2jWaLwb--
