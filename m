Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149622;
	b=5IGt1daGjGRiyDTB0qqYNuitQXPlfhd+XiU/HDiIAWaCx81+7L8S6jF/ILNTBcWwZbKb
	 WtUY4Jzel7P1CcPCzKWkbLbPgSSJDfJyAvtnKY3nkIdugOHFqlSjBmxhFBSpFclCwKDQ3
	 I8iLjO5hInT8q0pz60ZdygnQqeLQx8PEDqG0Uaipeu8v+TXwm+sZz01mBRlWuxBDbvsIY
	 u5EgBLswzsbv0aUDvAwwknHyMWCMLZAhK5Nu+OjEoqJBpLFshWjoenXDwYMYfrl4EDyBs
	 5jpY5juq7ro9+TSyiOUPjoO5e18jNuExLaW3TIK/zJlEpHsusIpgzg62lCbwvz0ipPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=oRy9dSbY2HGSr76E9+6tE7tlOFmEKKMwe1yX15KraXY=;
	b=Z9HERH4foljSnA7nOsUA0Tn2UAI1fneuD4jCTMZdk4J1S4/Hck+TTAZf+JZ99fKj+nkh
	 D1nG2YXkz7CUdEM3N7dcOHJzt3fShNs3ZAVducXM7OG0DGbwHa1DUT55qy31+RXHUUHib
	 sxTJe9I9FHhiNGogxyfulHQVBUIo3URdzCFvit44t/B+gIvwbZLWk+UatCTZOoeHQldBm
	 56Oi1gS1OKGauQenjsKXVjjm2gIwLWk3A8DNcmiz+u9ol2KM8pArS4znafIW22ufD87Md
	 i+LmafV1MBJFD7kTc0Zs+z9rQI6EvhBTNt1dok7FC0F6CFoFD3qVy2pJIv7NfryAjEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxLzPJBB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF236606A31A
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 18:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF236606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxLzPJBB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so13704335e9.1
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 10:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149620; x=1796754420; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oRy9dSbY2HGSr76E9+6tE7tlOFmEKKMwe1yX15KraXY=;
        b=nxLzPJBBzwFIlI7g9joFPJw5p0lVSJ+yvWOpn7jGE5lTiRGVunTbslkUXqjgzzOMvN
         bH5fFThMiLU00kR0+xoutJl2y7/FjqiFpEHWBmcGWaB3Whfp2XnNscaewvR9pL2q6oPV
         sx4z5RvUvJPyN30Xjh0tqgDwQISc9q+/Z1XqCjev8/Aq37qI5+vsnFdirXZKfgzeWBHT
         TxtkGDpuNX6fYo9k50VKt6olCHIo/FheJxRUa+RP27SLK98aDqnSTWqfwBKW/UGrpwL1
         Nv+IIj+dqlWrqm9tzjRfZWw5hvjGFamZvpMfKa7H5s5VcyCTFP3BfZZOzDEbAfKD8lMX
         lI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149620; x=1796754420;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRy9dSbY2HGSr76E9+6tE7tlOFmEKKMwe1yX15KraXY=;
        b=x7/aGOMOtgH9dCYYESjP28af/oczo6BxBzvLQUP1YA595v6hXHYnnVS8wEERoX4JxF
         zcwFiiY8nuLT0DYMXzOiWmPHWt0qCiOMM1Hbr2EbIob82jXDIzIYNxNQ54wivMUyXxNN
         HWhHviBEDHIdqSzWq72JS30rPtYIiCmKSN4p1WB2OsAixIG/FUuboLCJkRRTAnj4BkUd
         5+bKYBluc2C0IdJxURDOmezrwRpIsaYZcGM7WJSiREFU76M6CAkxh3JKbx5BJlDhp8qI
         vAUR4P3rskWWtqxcFpKgR84SQOk/umfRah7Z5mO5jbrY7OB5nFkSQuNJf5o2T0PLkGpR
         EIpA==
X-Gm-Message-State: APuU4Z/UE5E5gGS7laOIAy9/dnq0tfPj3Q3/ooWUfW61/JPVKDYvfSd5
	dWD2wXZiglFTbOWHD00hwJQVRl0h/FErtNBl2ociaKXxDuGAc3YaOR6g
X-Gm-Gg: AZFdTZcu+nyVERPlfCX72IAzFutNrIHqXG3Kr3hJfmvww+W5UMEnc1FBKdgc6sp1cKD
	zsTo+exp4IfjswV0YT5OfKCJEWBs3MYhpspWPby78VjrYTvKLPSsnzucL0+lCbyjjgSFtCrqoY8
	i84m8mo9yHx3AkqBD7V+ZPaxAYQI7jZoqpZaUnRR7xP7iCYEcWSdIOcQ1j80OprqWx59bw68ZAy
	Ca07wVd0YYHkTNcc8ake+imHZ4QFxAsSUqT+0rvf87zua5T0eilnoo8rGtUrGJzFnMuGtRj3qKn
	ZRFRgp7RRDfbUXWl2KGMeXgDRFPOsHSmwkDQGWYKwBRo0zRhkGPLm0dUMFoJkE5WITkfljeTqUT
	/1Ni+kcxgTsUTboTVNNDGXV/hcOJy5lfduxxX/9+au07O6Ru6VO4oUKpqJb31lpDFHfQ5VGnP5n
	EZsr5ZlYqLcbznTruoUxPs/xB2lqfUlnZGWuWHNAkVasPfieTLUh9GBapOk2u5zPv4BRA9vZggV
	md07xBtOjOwp8p1gQbbCLxK5Iw88WCEyQnB0+F56rauQc0ZgGpYPuE0KdvuFxDZJtoh41YB1ef4
	Nepf07p3yon/RPAWB+PRBMJ1kL63Dx1iw5CUlTdA6eKIcVW0tmeXc9rLh1YJ/NGI
X-Received: by 2002:a05:600c:1d09:b0:4bb:66fd:ad68 with SMTP id 5b1f17b1804b1-4bb888160cdmr813271375e9.14.1796149620066;
        Tue, 01 Dec 2026 10:27:00 -0800 (PST)
Received: from [172.15.174.73] ([62.28.7.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1154671365e9.10.2026.12.01.10.26.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:26:59 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <fcc0c45a-ce07-4732-9b72-a3f23ca0a874@gmail.com>
Date: Tue, 1 Dec 2026 18:26:57 +0000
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
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Randy Dunlap <rdunlap@infradead.org>, Daniel Syauqi
 <syauqicode@gmail.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
 <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
 <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------avs5DMU6fl0McXxUKEIxlTlO"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------avs5DMU6fl0McXxUKEIxlTlO
Content-Type: multipart/mixed; boundary="------------Z02niWmtKj8mErCgErKdpJKU";
 protected-headers="v1"; hp="clear"
Message-ID: <fcc0c45a-ce07-4732-9b72-a3f23ca0a874@gmail.com>
Date: Tue, 1 Dec 2026 18:26:57 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] scripts/config: print string values literally with
 --state
To: Randy Dunlap <rdunlap@infradead.org>, Daniel Syauqi
 <syauqicode@gmail.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796024119.git.syauqicode@gmail.com>
 <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
 <204d6653-fdbe-448b-8c47-747cc82a52a5@gmail.com>
 <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <56ae8fbd-b233-4ce4-a5b5-3fa553f8a8bd@infradead.org>

--------------Z02niWmtKj8mErCgErKdpJKU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 18:12, Randy Dunlap wrote:
>=20
> On 12/1/26 10:06 AM, Julian Braha wrote:
>> On 11/30/26 07:52, Daniel Syauqi wrote:
>>> With CONFIG_LOCALVERSION=3D"-n", querying --state LOCALVERSION exits
>> Again, this example is quite contrived.
> Only because "-n" is short. :)
> More realistic would be:
>   -next-20261201
No your example wouldn't work here ;)

echo won't process any of "-next" as flags, because it contains non-flag
character 'x' after the 'n' and 'e' (those two could be flags).

- Julian Braha

--------------Z02niWmtKj8mErCgErKdpJKU--

--------------avs5DMU6fl0McXxUKEIxlTlO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw8RcQUDAAAAAAAKCRDElYPCBXNxII0H
AQCERPpB7QHFjOpH3rLFwNeuxJDNAbBnfkilUrs0KeRfsgD6Alp/zlJZvBk3fvJFlaqG2IiRNgf7
nGi/w0Pwu9D84A4=
=QSl1
-----END PGP SIGNATURE-----

--------------avs5DMU6fl0McXxUKEIxlTlO--
