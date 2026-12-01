Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168492;
	b=N3iaUL/tqKsWQMyWz5wzCdMpTTT/qUDkCl4cfzzYtbjb24C7BCVmU+UxEXw51/nPRzVA
	 Ns4zTEoyRZulxrnntONLK/W1mYxzVE95OE2FzkZlGJBfWRk/jMH1xyShMr8xVsz96+xWi
	 0tSDAMcTFAgImcZ22sfTqJ/JRQzkf0gx8DcGLdNn0LxsGLxm5hjY7NgrlDHsIUgDe4DXX
	 RcrHWOjs3WMwLJ2ORolKCSKpUNSHq8WhSBa4XwM9ZR/31/kJwg1Vwpnl5oGCLMiuxHUxx
	 pvIrzuqM9sSViSTaG64IBL2j1hKCCjQu5Xp8jhTOJkRsRgPpNIsEpJADeGyWuA4HkRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type;
	bh=yWB7eqqub4vINb+MEK1sRbkgb9sPJpWpHfxvonOquaY=;
	b=BLk7XnkOS3L0zgTBButK2bx3gQp6awkzB635TfMpxt7hW/xZSZtsw0FhFtPUqDMS4t3j
	 a5MiHbNC1PxeylbPhh+vU2xdGBXLVV/2ogUyURnwZ0B6ZoJd3qJFRHBJYlE5s+YPaWF3/
	 EX2JeBDCcm7KmezG2JqRaDHgoHynwMNhopEru5oMpJlHfjk+i4XO1L3Znw+6duCh91XN7
	 s00trvs2Mip4YnXNb0othrptirzUUetzCZe6pV0LhMftVQWZJC28/WGUeezyH1qkLpuFq
	 UmehkQNGpWUQRToWU+KFXzJp+9FhtHlt32ZtnAXDkoiwgsFWrtiZMRrxXCHx9mAuZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pam3ljpK;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D675B606A327
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 23:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D675B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pam3ljpK
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so111338805e9.2
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 15:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796168490; x=1796773290; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yWB7eqqub4vINb+MEK1sRbkgb9sPJpWpHfxvonOquaY=;
        b=Pam3ljpKT1kKR4PlFtnfv9UeDtOCkQ9wNkE0MkN15B30cS8MaeXlbDWURXdbF8/w8t
         zJo9OrbGfCR0RTb4+ZdwN1PI07GUBs3a0W3717q1tb3GKeQUIIXSJcDOivNMEnh9oLhF
         HVhg7ThrqtoTqAptGoBa2hdizZYONxIpXDEmF+A29sY8+RheTf5xUj4f3KKt/aRnU4jj
         ZYDP6VragxRPlhQSZNAhCG+DcoYC5Pz5RQ03eVnE0T18vwOPF2d8kTfmMXFHCSP2OllG
         JsUbslyLodL0fqWiWSXEGBi647Lpd0leb7QVH0icrhryOWz32tb7poWY7y07GHfN0R+K
         bCKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168490; x=1796773290;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWB7eqqub4vINb+MEK1sRbkgb9sPJpWpHfxvonOquaY=;
        b=ITa0YjMPi7SEhi50ImKtZ/A1cpm+Wm33yHI4qtR5TDCNPKOtrfwM6GFgjqEwcHETzE
         9TTtUZR0W9EBCN5DFLMdfTGuBPTO+EOiOsXZ+nyEs5HJCV7Mtsa0n2y6Gp+APNQjxIvR
         bqxzHBPv/4XnO6nmC8JfYd93nwMBKK8P+vgFYmzUONY78Dka+Cy5zT7/0RADBzLMgYdq
         nO0oguRtXuT9dWpSsfUjC6uLpYTwnEGa2T9gakSYZR6h/JzEiNVUN/ujX1RUB7xyEfo4
         BacrIkrHvOORdoAO3gKlIwqfyV/HdN+U/3gtvGKGJ2W/v7CDh3pVhm1TsXMLW8hf4KpU
         22gQ==
X-Gm-Message-State: APuU4Z8L9DEQAhNL+3vMHlr3SQ9xzg0YHvlnpe6XY9tJ2x6C0XyC6p97
	swp4gNkx39yPBhA5X6G5rqyboWKjTRkD0jHPcVB+C4BZ7qGwvyPcklXo
X-Gm-Gg: AZFdTZeTJo08R3Bb24QxVGFUeElTDreIpdQRKxNPUTipnyZ4Wq2mREHi1ArNBqS8YL7
	U9jXpSqtZxHKp/8uG3xTllffQ/eJxWuOlpl1sENSsdbUjLYDHgItaq27iKYpL9YgDZqIUM9FTOM
	UkVtn272QsdHWrYbq9ZIWPWRyC0YQ9TSse5H6p3XzxhbJQQmtjm0fa8PluVYWy8HIfXOtZql7C4
	U4v5xutWn/ivZ3+CWv4F6AoUONWpVTtk3gysvCcjtfbwyejp1EOYMFPXhEuGYG04Yr7OBMoOPrF
	/oD8MUNH7z99iFJeZXTjBAXRJr4Y5wJyRXlqVAT3pwONCBXeyyDTROPLYULEZLHBOGZObj0hHS5
	6sBhhpnopwGji2C2YyN9abuVTFVNZ1rk0Qq0+vovjaWvun/CGTejJBMUGgLcYJYVRpYMeWDFc/j
	iTleDRYPuk1mlXOYmrShR/K4Tw/W3qQ6Q8Gh6+QEPxsYyWqkpcjUYIPKT7D6s7rc8FC0MZRfK6G
	9J8YhrmQv34Y/jPXuwzodqWW32lFT1gGFmG4/mINqlAE3EX9ReTDM33SCyyl8l4tn9+HafmB1OU
	LkpS2/eeCIYU8W2VCoCh+rSurauqtefBMIoQfbloQA/aoGc+MgUNPi+DaAPi3tjCWftLBn0ABnL
	1SLxf5sETriVdQIT/8g5C
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr833083475e9.30.1796168490168;
        Tue, 01 Dec 2026 15:41:30 -0800 (PST)
Received: from [10.128.10.232] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1407772055e9.13.2026.12.01.15.41.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:41:29 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <8cd28cd5-3bce-4cfe-9c04-026a4ad1810f@gmail.com>
Date: Tue, 1 Dec 2026 23:41:28 +0000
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
Subject: Re: [PATCH] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261201220106.12362-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201220106.12362-1-info@daylightlinux.ch>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------u00PdTH40kNNLOj7STA0O6SH"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------u00PdTH40kNNLOj7STA0O6SH
Content-Type: multipart/mixed; boundary="------------E0w8gAGOIz0rib4EwHmB265m";
 protected-headers="v1"; hp="clear"
Message-ID: <8cd28cd5-3bce-4cfe-9c04-026a4ad1810f@gmail.com>
Date: Tue, 1 Dec 2026 23:41:28 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scripts: checkkconfigsymbols: detect references in
 visible if statements
To: Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
 nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 ue081723@gmail.com, valentinrothberg@gmail.com, stefan.hengelein@fau.de
References: <20261201220106.12362-1-info@daylightlinux.ch>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201220106.12362-1-info@daylightlinux.ch>

--------------E0w8gAGOIz0rib4EwHmB265m
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Hamdy,

Thanks for this, adding support in this script for 'visible if' is an
improvement.

On 12/1/26 22:01, Hamdy Abou El Anein wrote:
> checkkconfigsymbols.py does not recognize menu visibility conditions,
> so undefined Kconfig symbols referenced only in a "visible if"
> statement are silently missed.
>=20
> The syntax is documented in the Kconfig language reference and used
> in the i915, I2C and media Kconfig files, among others.
>=20
> Include visible if in the statement matcher so its condition is
> processed by the existing symbol extraction code.
>=20
> Tested with single and compound conditions, whitespace variations,
> ordinary depends on and select statements, and comments. Running the
> script on a temporary Git repository also confirmed that an undefined
> visibility symbol is reported while a defined symbol is not. Checked
> actual visibility expressions from i915, I2C and media Kconfig files.
>=20
> AI assistance: ChatGPT identified the issue, prepared the fix and
> commit message, and ran local regression tests.
>=20
> Fixes: 24fe1f03e4ef ("checkkconfigsymbols.sh: reimplementation in pytho=
n")

There are two problems with this Fixes tag:
1. support for 'visible if' was missing even before this commit,
2. adding support for 'visible if' is not fixing a bug.

please remove it in a v2.

> Signed-off-by: Hamdy Abou El Anein <info@daylightlinux.ch>
> ---
>  scripts/checkkconfigsymbols.py | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/scripts/checkkconfigsymbols.py b/scripts/checkkconfigsymbo=
ls.py
> index 9f7aed98d91c..183c4f835bd9 100755
> --- a/scripts/checkkconfigsymbols.py
> +++ b/scripts/checkkconfigsymbols.py
> @@ -24,7 +24,8 @@ SYMBOL =3D r"(?:\w*[A-Z0-9]\w*){2,}"
>  DEF =3D r"^\s*(?:menu){,1}config\s+(" + SYMBOL + r")\s*"
>  EXPR =3D r"(?:" + OPERATORS + r"|\s|" + SYMBOL + r")+"
>  DEFAULT =3D r"default\s+.*?(?:if\s.+){,1}"
> -STMT =3D r"^\s*(?:if|select|imply|depends\s+on|(?:" + DEFAULT + r"))\s=
+" + EXPR
> +STMT =3D (r"^\s*(?:if|select|imply|depends\s+on|visible\s+if|(?:"
> +        + DEFAULT + r"))\s+" + EXPR)
>  SOURCE_SYMBOL =3D r"(?:\W|\b)+[D]{,1}CONFIG_(" + SYMBOL + r")"
> =20
>  # regex objects
> -- 2.56.1
>=20

Just a note: there are actually several other parts of the Kconfig
language unsupported by these regular expressions (but this patch / a
revision certainly does not need to add all of them.)

- Julian Braha

--------------E0w8gAGOIz0rib4EwHmB265m--

--------------u00PdTH40kNNLOj7STA0O6SH
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw9bKAUDAAAAAAAKCRDElYPCBXNxILv/
APoD0In9Vs33MF2TR4nOrythRdm9MnrHYWhRwb6Kb9lwOAEA0d6kbuw2SKJZrg4fukDyhNqrBIW7
U8odvbQJyQpoKAY=
=wY2t
-----END PGP SIGNATURE-----

--------------u00PdTH40kNNLOj7STA0O6SH--
