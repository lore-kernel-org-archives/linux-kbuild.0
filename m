Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820317;
	b=Ka/3VhAbezWFkxfCYc32VO4GDJVwBVE52Ox3izLfYf8wCADcHP8/XS8lJkTewqoWBpdg
	 aDqJXBUpgTEJe6lJoZycOJWwksLc6L66LXok+Q5jOdlYP7J3Y2XWFnpsNHcBfopEluOme
	 13Zq8p/gPzIaPEi5ZRuwigNHmOCTttth6Ry/5PRSZPiBPjcgtQtplNyKYwCsnmVkfqFsm
	 U9CX179GxmKifW5xQTmSjk4rR9ckqyKRaAPbQCaokPx5KpBu21an4cktvpPKGPKzNZHEI
	 R+ygtyVfUGbiTfdDGxI9Ei95gl9ESWTuXYb3rvZ+Du2ASO1cdF5F5xkJHY7udc+sI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type;
	bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
	b=gpRTOH8c8UyayxGL7KW35eeGyz+L6tvm6e60CmZm90nvU5hr2pmc3yRdDVDDlL/lZSWX
	 WqiU7zIDuURSBbZNmj4BC46pyYBG558o75tQxr8D8fZcL16AB0k7UmlnspjaHYWap5jZW
	 +GNUGwcT+t05XKGyKIL6oQ7cj1X99KchPYK8xTFvCLN0cBbbtgstvUcGvwEUpawpC1QkJ
	 ov9PgHwAH9LbCUEpPDdTwaQWn5h3hv3hpw5qQwlXhXNMARH8WrhrSjIxRH5g0Px4u8Udm
	 MmhW25/RfgZ1J7NqCwn+H3rJrCHORMyU4DOQpQBFBZeMNv+xs1BvclrHU0/XDQ+W7nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiyMWqQl;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BAF606A338
	for <linux-kbuild@vger.kernel.org>; Wed,  9 Dec 2026 12:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BAF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiyMWqQl
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so850290f8f.2
        for <linux-kbuild@vger.kernel.org>; Wed, 09 Dec 2026 04:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820315; x=1797425115; darn=vger.kernel.org;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
        b=xiyMWqQlBFjlwH713g5sZk7WfyqlsOJwr1Ol+rzS2MGquF20nptTfYmWyKy5+SuZW2
         CZCd2KKubeLYn6P74MFNFt5sFy5i3i4xAyEm62jJhDu5pPSjhHE7zl3azxuvG2K0Ao/c
         jsAYgqKdn+i9UQ9mYkPEsO7UUzutz1r4L+6w0EYTWGgZd3ZtQEBteuypni6ai8eMWYcv
         28IsFB5v/bQRtT2mbA9frBMsM2TvXqg9TUsFaiYraJHxSCKzWmvCmCYU7EUMclSA7bn6
         UozMEq3Di9xPyV04reUheke3OvWcFrho0IoVhHRHDwyFXopw2Hnd7nUYQiuqTnBAtz6T
         2sfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820315; x=1797425115;
        h=content-type:in-reply-to:content-language:references:cc:to:subject
         :from:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go90XyMqfB5pWbzbOJWEP0yqkU3uPBvP1XY0HaIB+ts=;
        b=cspFlky5JJvKEd+TBuJ9IaQtR8nMVWX7PX8WbhKgzndNXJll1bgEekkRG+tsAyCJHk
         vNdZ3Tue7SjKt2fvHjmyoFigwsk0EDjcB6gDBzaHGlEl/TIg8ofS76ZoGOy+p6IEhALN
         vVpX893jjlb9tCjHckYeojfTKoV0y82HgTLk6qamY1SztulcUJuBlxhHnVMQQJlpk8bB
         SdlzSyS11ZSbVzoX5ZYiet/iG7iNZqf4JMtWokLgx+D/jpKixSq6CMigq0cvoLikXxnF
         m5rNNOGwKpY5VtTnw4FqPjI7Nfu9teMBWvbe1gHVnEr2gtiO7bxRQ16+1A0TTwGxKkcP
         MfyQ==
X-Forwarded-Encrypted: i=1; AL+hErE0RDN4vyS3XhY2NH8hGa35QBz/yyaKzpcjTC7sKrypX03YlnO0Li9n6LbraJi1vXdN9qA/sUCoFx7cggU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwazeZTXPxWsH8JOSMCc3+zWbtM1yZWP+k7wPpmyM3cjXD936m
	zdX0uyCn5/daa0hnW93ZWGNymdaIjWiJH7a3XLJWZpJhNyPRBwVKQT7A
X-Gm-Gg: AZFdTZfITihNyTMXcYfS9Tf6cKAwbZg5WcK4rWwwBE7C1o9yP536GZ7jHhq4528RP+5
	UXPflI1EBhfCYqA7wHwfHYYQ0uxtXZ6GEpVgboglNPXUWp4ydt6rF71yk2aBa/ecy4j69HGu0Kn
	2RWW1Gn8roNcx7UJm/8oz4HFNZeOhz+WG66kMmtDRgieWDfxqiqO6l0Sp1zhUkchRpDdrFVhMYD
	sWn3SKC+SJ8a5EP+6d5pzRkx0vbNDJ96Q/CEoY0UGowOeUnHHnNt1ZTe9/Em8oy4cOxph8qGtkZ
	pIYNsj9Rq/X2YFXAjkfFqMMVxuqBLIRpOMBA8mBXCO0gzhw1VKZ25BNc1jHU+3+y4Tp0KSHMIeG
	tZ0JCv5klDHJXd0gFgR0rvkF7nys4e9b1zS87kpwgPqc+/7DQMZW14CqJFVjjXPIHiMDVY+DGHJ
	ZRcmV0ISnyIOLmpFxK3HIKoKUBU2XJxgL67WKBhqaJwjbuDlHLhRN+baw8PFgxIGpmP1pvBP44/
	w237sfVDQsJYusj1rPSNR4+6LxYlD2Z7QGCezR5BYfT3U8uAK/5Qknux2bDYiFzF0tlWADfVoAa
	mq6nlCgxW+5NYvY3slhNFylBF1nqc5eLtVivBKE1MPdXwvKOYRlpLPMsT6Sgfi9f9BC+75Vx9d0
	vW1d9EdsxfjAV2LzZ
X-Received: by 2002:a05:6000:1aca:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4e03cb9e859mr5469333f8f.0.1796820315267;
        Wed, 09 Dec 2026 04:45:15 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm6688709f8f.6.2026.12.09.04.45.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:45:14 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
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
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------VzdfgdyrvrcVoJm0wARDB4fc"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: multipart/mixed; boundary="------------pktOFxhE50Udl4fV048yBPZ0";
 protected-headers="v1"; hp="clear"
Message-ID: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 9 Dec 2026 12:45:12 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
To: Nathan Chancellor <nathan@kernel.org>, Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
Content-Language: en-US
In-Reply-To: <20261208215920.GA858219@ax162>

--------------pktOFxhE50Udl4fV048yBPZ0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/8/26 21:59, Nathan Chancellor wrote:
> Hi Jani,
>=20
> + Julian, in case he has some thoughts

Thanks for the CC -- I have many thoughts, as usual:

>=20
> On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
>> I'm trying to use the "transitional" kconfig symbols, seems like a
>> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfi=
g
>> and drivers/gpu/drm/xe/Kconfig.
>>
>> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
>> block, and that is in turn included from drivers/video/Kconfig inside =
an
>> "if HAS_IOMEM" block.
>>
>> It took me a while to realize those if clauses were the cause for the
>> "error: transitional symbols can only have help sections"
>> messages. Apparently they effectively turn into dependencies for the
>> transitional symbols which you can't have. The error messages weren't
>> really helpful at all, but I figured it out.
> Thanks for trying to use this and reporting the poor experience. It
> definitely seems like we should do better here. I am not sure how
> quickly I will be able to look into this though.

I've got this one, will send something soon

>=20
>> The bigger problem is that I'd have to move the relevant kconfig symbo=
ls
>> somewhere pretty detached from the driver Kconfig files to not have th=
e
>> dependency. It's ugly, and I fear they'll also be forgotten there.

Yeah... it doesn't make sense that 'transitional' simply can't be used
in drm

>>
>> Is there a way to ignore the dependencies for transitional symbols tha=
t
>> are not immediately in the kconfig description itself? I think we'd wa=
nt

Kconfig is already full of hidden complications so I'd be afraid to add
a caveat to 'if..endif' being syntactic sugar for repeated 'depends on'.

But, I think we could effectively reach the same UX result by making
'transitional' simply *ignore dependencies*.

And then add a (more helpful) warning message if the user adds an
explicit 'depends on' to a 'transitional' option.

>> to use the feature all over the place in the drm subsystem, but as it
>> is, this requires a separate "Kconfig.transitional" dumping ground
>> Kconfig files included somewhere high up or similar.
> It is possible that we may want a Kconfig.transitional file anyways if
> we want to clean these symbols up periodically. We had briefly talked
> about  letting them proliferate to a certain number of LTS releases so
> that configs could get updated then removing them at some point upstrea=
m
> but it has not been long enough to actually consider doing that yet.

Another workaround: the drm subsystem currently has 100+ duplicate
dependencies on DRM. I sent a cleanup patch earlier this year, but the
maintainer would prefer to get rid of the 'if..endif' rather than the
explicit 'depends on' lines. [1]

The maintainer's approach would also resolve Jani's issue.

[1]
https://lore.kernel.org/all/9937cd6d-7724-47bf-8bf6-a5d0580bdd60@suse.de/=


- Julian Braha




--------------pktOFxhE50Udl4fV048yBPZ0--

--------------VzdfgdyrvrcVoJm0wARDB4fc
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxlNWAUDAAAAAAAKCRDElYPCBXNxIDdw
AP4+pL6CqgJEwaHiauSKUC5leEnnEq/BcqZl/VydwwqdTQD+NmMUMXY7HTio3W4K3Xka8GY0taAT
nM9HwsPTPf3cEwA=
=Qswa
-----END PGP SIGNATURE-----

--------------VzdfgdyrvrcVoJm0wARDB4fc--
