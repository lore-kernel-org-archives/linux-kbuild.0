Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169471;
	b=vKiZWUSduIB1FRyJvxcnulGSiIHi8CSI9DtNdHYN1K4PSBzUVrrF0is+7B8BS0VWTsXi
	 lAIEk3hWO8i1xmOY/yhZCa4v2Mn2qeO1HHuxRXXorWQVjU6wsZ9MrFHnYg1gpkQumDC+7
	 8nnaCL78/BdEnAsvCirj+8AhYVDMvOhV/gDg6JqqLvyCaHfGdlkP5ELLAkc+/vjsm/oG6
	 f24gXIsf0WdlXkX4wlw6/7JAUTsMQns4BK6JSj+iSrdF/QwfcBmvDr+3mbpdwxHrxxpu9
	 phw43BTrt47p5ojEHdY8MP+8HDnqBmvW0e8AMVBpgRcReFQdKHsU1JEfG/Cu9k51vBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=EY1ynwsusX7kFvoBGPcVHkL3iAyVOYyQmz5us3xoJNo=;
	b=44D475hvHI9Dg2V25occJNQSl5MMd/xGN5whI/8U6n4cd9weJXekViYRSSVd0q62EhfH
	 SBtGb7rBBx+gb7bih9+ttjABDABNAGKvyxBeK7/F7pNShTr/l6DUK6zEAzoIi6hhZSHta
	 GS1/GveNhmia+KPaNsyI+1UQnfYoIjyisKbb6Gkcj3dkNc9nuW9zZ5cGoPxFzHJataCmO
	 v6wvjZPdABvuQXkS5V94G8Z9CsD8WbzH7ih1tOvWp0IFbMKyJfVOloV6ZaaxWm/cOKjZC
	 BltLSiZ2AQtaRXJ+PV56C+cZr58fwcUbYj1mgnVUSdXDo+zxB/zBxiE1YPix+FauJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqVQdXR3;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131C1606A320
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 23:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqVQdXR3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7017542f8f.3
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 15:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796169469; x=1796774269; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EY1ynwsusX7kFvoBGPcVHkL3iAyVOYyQmz5us3xoJNo=;
        b=lqVQdXR3CIaYit1/cP/fH5yke1kyACrjhFlV57T4cH/1/gY46QLCyo338BvehshiqY
         DNCMONfVCzME9CrGVNI60Fymtb+NX68gxVkC+OT94GnjxB/2DjqhjoXhL1GHgs9EBAjR
         VAxCLt7HxTdKWk5jg+Azmqdx+XQnKbKAl4XrUjS7mM+lo8+bU/NzcyZLCYXWzoJNYO5r
         FWmlVOH4ZKs/eQ1FxHkxR7EYhQd36eKqqHdkpP64mtEc4fergT4jZyU7zi5w9K3ne3/z
         gp0vYB4YS/5n5YP6qYBOTvruRwlz/aZwfQKcqHDqrFAwfjWExKmDGVZ2SrsnxIbZLhYX
         WLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169469; x=1796774269;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EY1ynwsusX7kFvoBGPcVHkL3iAyVOYyQmz5us3xoJNo=;
        b=MG8ZOMBXat4jiXg15ih2MSBcy6lnjFaHXYSW/QFJUo17T6KjQToJXv8wJH6hMxf45t
         2SQtDzCwDUqk+LE+NvE6yL8GggaR91KDI2K6m/4/sWkJ6PQLs0fy/l3A6X8y9lmVwGC/
         7oixiovdkrf/We2ekUPe/Tf5cTnBKBj57UtdJVQETQGr0Sqauu0b8MNZp8ec3k8dEJ7Z
         xtp2XObJ9DwM77t/IhcXxjfGIosXim9zAdQWVzbORSjhaAVEBDnF1Vek9x3MEV0vyEJt
         HbX+Z2dSZmmdb/+CR/awMbLyTr8Wd/rEDtCA9Uy1sBG+9BzV0gnxnvJ87KjNj2RxeeSs
         S0OA==
X-Gm-Message-State: APuU4Z9C9dO62XDuQ1rB1vR23eZ259jb6P1zHnM0jOZs/meYcUTpJJkp
	HC1PAL/sjX7GWSolE+v9BPaeQ2u6CyLX3eVfiQg2Ob/0fxCXydejyJOX
X-Gm-Gg: AZFdTZfjV7pGd2tN8VEzl5Bk6kbuD1dOCfTeOMhaRaYPPtdRKi69sq//CAhP1CvmkSE
	C127yetPApVT3zV74rGYWb4s9oo55gvVOxAVwnupAerP/jhumpZdpxKCzA/knZM6t8WEEQq2y2E
	kysZjHaQX+yzsf45B6rotddOeptIvO7fhTknnj8jxN63e1MfmBPA/qs5uHJ3z/n1BSeLpolugwA
	N6OyX4OKH4doidrmu898XVqZ6FsJ7x0nmXNsQV90OkxG1m5wgGiL2fAyzA8JHujNVIxBK9dxs4M
	zrbt+2h12sI46ZatvnkXV14tsix26Rbxe1NEafa5LYN0bkcyN4ieT45LIZQI3FbA6QDEDt4/pe7
	iWsaL+++oqzcgRWmGZVPWOFdLA5QZuUv105WLGqfEiTCPHCK0AzgHuo3rjeoM9MQOfvDlVzKZIh
	diqcsB4v9xlnmRGazXKmbn5PnN8yf75+gId7+cceQkfnmupCD0Vh/ypY9fxKG7SS39N4ssvXNFZ
	8Z1JA5LNb3tJQchmYi9W+vQyJOJUnoiuoDi22D0f1gIbmPkQ96NLMIq6bLmva04eb+rTP8LQZdB
	EtG8uwLXsv/d0J0M4HLpyvDD8z8wZYAMW4z/e4DtIQO1CclN4Eo6Lr82S94V6IXKIDTH1pxZ484
	Gq1dayp/NfqgBh9ank6n8
X-Received: by 2002:a05:6000:299c:10b0:4ab:7c3:105 with SMTP id ffacd0b85a97d-4abb00d6ed6mr53145016f8f.22.1796169469347;
        Tue, 01 Dec 2026 15:57:49 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm70001528f8f.26.2026.12.01.15.57.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:57:48 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <f2e430c4-ecf9-4c84-91e3-a98f48598c1d@gmail.com>
Date: Tue, 1 Dec 2026 23:57:47 +0000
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
Subject: Re: [PATCH] kconfig: diffconfig: preserve a final line without a
 newline
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 sam@ravnborg.org, tim.bird@am.sony.com
References: <20261201220103.12350-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201220103.12350-1-info@daylightlinux.ch>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------cc0j0KRDf6COwsqpOWypp1V6"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------cc0j0KRDf6COwsqpOWypp1V6
Content-Type: multipart/mixed; boundary="------------0a4H4O30bBl6ftPrGnyydt4X";
 protected-headers="v1"; hp="clear"
Message-ID: <f2e430c4-ecf9-4c84-91e3-a98f48598c1d@gmail.com>
Date: Tue, 1 Dec 2026 23:57:47 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] kconfig: diffconfig: preserve a final line without a
 newline
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 sam@ravnborg.org, tim.bird@am.sony.com
References: <20261201220103.12350-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201220103.12350-1-info@daylightlinux.ch>

--------------0a4H4O30bBl6ftPrGnyydt4X
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 22:01, Hamdy Abou El Anein wrote:
> readconfig() unconditionally removes the last character of each line.
> If a configuration fragment has no terminating newline, diffconfig
> truncates its last value or fails to recognize an unset option.
>=20
> For example, comparing CONFIG_FOO=3Dy followed by a newline with the
> same line without a newline reports a change from y to an empty value.
>=20
> Strip only the newline instead of removing the final character.
>=20
> Tested with identical and changed values, unset options without a final=

> newline, and regular newline-terminated files.
>=20
> AI assistance: ChatGPT identified the bug by inspecting the script and
> prepared the fix, commit message and local regression tests.
>=20
> Fixes: a717417e7f96 ("kconfig: add diffconfig utility")
> Signed-off-by: Hamdy Abou El Anein <info@daylightlinux.ch>
> ---
>  scripts/diffconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/scripts/diffconfig b/scripts/diffconfig
> index 43f0f3d273ae..9e84288e0d1f 100755
> --- a/scripts/diffconfig
> +++ b/scripts/diffconfig
> @@ -40,7 +40,7 @@ Example usage:
>  def readconfig(config_file):
>      d =3D {}
>      for line in config_file:
> -        line =3D line[:-1]
> +        line =3D line.rstrip("\n")

It would have been better to just do:
    line =3D line.rstrip()

to catch any trailing whitespace too, not only newline characters.

>          if line[:7] =3D=3D "CONFIG_":
>              name, val =3D line[7:].split("=3D", 1)
>              d[name] =3D val
> -- 2.56.1
>=20

But, this is an improvement over what we have, so:

Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>

--------------0a4H4O30bBl6ftPrGnyydt4X--

--------------cc0j0KRDf6COwsqpOWypp1V6
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw9e+wUDAAAAAAAKCRDElYPCBXNxIGAc
APsHqsh2EciGOlpH0rhgeGDP8Tx3WbzgmB8+anywAkXxEQEA+VYaO0aH1Lm/NwukYWbAOYfMfy45
AEB6gFxub1HABAE=
=IS/b
-----END PGP SIGNATURE-----

--------------cc0j0KRDf6COwsqpOWypp1V6--
