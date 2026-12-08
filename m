Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730215;
	b=tyVcgncJkNeZVZcaUdOhD0b73dg1bnzFh2SfHWliKN8MQNCk79o3MKthqTUzoNc3Fl6U
	 5TVJssltTilMCHgrGmkGmMsiMNheTuylJNYhGBlf6CJf8S5ClHEZ0COVjzEZ6mMNjBohM
	 rTLW7du0G2V+xHTuy1NVJQeLvDkwpashs04bPkeU7Wm7RvLqjNMx0JikOK/uSYDa/QHld
	 T5ydjLqhfic8DR4y+Qo1tLEgRgvJ7+RlcElrUiIYx2/pJNoUV5wNwbxLPSd4w2X2zTOkr
	 7sZjqQhzWIXWSa/FKgRv9G4KjcezhQB9IyHMQYV3oSXgAjmB9JAyaujRHFunFb9Lbcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
	b=3I/JrbwE86GiZzNxQzdhcbR34GbkQ4QlEmrYe2kyVAk5Xynyrri0vZ3vUvKbdRvVYmmP
	 sMSBZJ6ZGBxewRdlWft+kmScqGqQFW8NdysLtd3iA/OhCtPAd6BxU6SxGe36MDXjV5ctt
	 0HM9Kpy7bMIEUP2onlMST1LXOV5c49f3HQfg+7qhYFosgGKjSVpICnfTlYjhNK9rqmype
	 Dxt6KggIHyZr8Yc1+d+Ss5NM+0CHfGejslBDtokRqQbHhtwxLH7+623LfmZRSgT9f+HRf
	 XhoFPzD3xI8j1Hl9PZQ7+JIQ08cMOJ6RsX4fM1TIA0NDcSqR++kBJZGyUL1qaXbXJRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nvP5oEYH;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64A7606A31D
	for <linux-kbuild@vger.kernel.org>; Tue,  8 Dec 2026 11:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nvP5oEYH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2951611f8f.3
        for <linux-kbuild@vger.kernel.org>; Tue, 08 Dec 2026 03:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796730213; x=1797335013; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
        b=nvP5oEYHgS8e8Q7JgytqrxmW2YtsFVnxOgCYOK5qxUcHbaluxaddR3JjtNOVTvtf2B
         r6Uu2H2ygYN2rFRrXLMrPBvYHbhVOvw9W2LYqVvXuqLhbY1Bc+hhmEtNBFH0A6htwQZ+
         06Z7b/M04m52wSr4hSqUUup3YVkQpMR97sB/cl7gv5AOef8ty2/x9Wv/84UAC3vLaHXZ
         nEdmhUaDW3Q34wLmccv0pHOdufAgrzp5ZgQBHsgwNrbRdyrU8f3eZEIVGKG/k6EEchGQ
         4L59fgxQzWYaE/uyxJTGCuxCQ1nUK6+haXWyBD9eeyDNeDAvFhSiHrAgx1m0V1VMXrhN
         hDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730213; x=1797335013;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LD3qyceoq/gLdOc4tYXJmnmlcA6AW3PLK5H3ioxEmqo=;
        b=vyJveE4VOR1BQk3KFLgspraKqi6DQMcac8Z0SrUuOwlwTnAQ4B6oNsAibnAmNIrtKq
         +ewgm2qXNHga1pNWGFvv7iLEw9Kw3D2TSBiOYSb1mYEDXh6s9cKh2ZiS2Tbe/h+PAshj
         2BfQ0aVD3aSwRpCLUySbkyjlsHibyNOuHxc8IAIvQ8tLLqlqiMWTIJkt0Fthfgz622C8
         O57a5x34g5JQaQUNbRBaDc9jwg11dVeXf9xdtGgrlodtFJgAfP3YHrQDlnT5BvmoAXqA
         NodQ+nsOHydbmGnCQNja1FOKbpLUHObZrlXseUBEe/meuOOvGgpQ641EvPpuVOjcuwnr
         gAGw==
X-Forwarded-Encrypted: i=1; AL+hErECwIf07+1km/5L9eF2cmc4Gaj7k3LSqqwJkiwogdeWTZIYYv9gFKfqYTykkpw13xHYv4ruGnGe8mEgRFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAAyX4E17z/PMDEYcwFO7bRL9UfAnimFZYEjkyeIpOWcQM/7Dv
	qvaBGVx/pzl39pHtDN3T2G0cU7cBMJmYUi97//hwyZUC5xdUsLNCCw7VH/OwBY2Y6PI=
X-Gm-Gg: AZFdTZe8kw41rtdO9qiFoJGK9HslcDLwXtW3KkiqLfH3Gg5z+QvKybp8dNidJw8mJDI
	vCS0Bln5Iu9EFrIlHbJsd/scI4K7Jzzv74AU4uGMUo99YiHnWoYDlSGSX4+n/lmhCj1P6IJ3hzX
	kFmLn5bdbKOdGdq9tDa+HXX/hOF7WTGMRfQFk7wmdt3ko4fEFMi97Fr7JvbNyvXqAO7KeS0vcC6
	epPoYmF4Dh9xQW3QoJlr0xCd+MsGSTad/kIx73YNfN8mn0l62henNwiY/il//x7Jx9FJhpw7ik5
	AgXIWMGSZNyv8M6CO6DckU/Z4mrTH7MIyP4dTsepFYEi2JxMRWrSEqblBh0zon8X2N8UIa5LUUH
	KeSMqGKSYGz4Is1Pzeh/i0RxwVIXdOmctT/2cqjupJTF0/yd/lQaf57e68gezcnfkahTlPVgwzP
	+EaioV4dk+ualxVUmEI+XgCz10BCBFP7YE1pEj2a8ZQbbsQiOfYxvcH3VNVnPIhvbburra0ClbS
	05g3ham0a+6eOEaCt8rg1Ad9ETxmrKYeLFg2YCnfJ6PO/kHUj5wQes2f+/1zsFzFBRS7r1lAGlq
	UJ5XPWkgcgPKkrFTG7KBJyTevC9+eNJV9uyyhc0ip2W7MVYMFhOQdtWKhpsvVUPguXwIBTeevGv
	mAttpdGjftXpM36Q9F7Q=
X-Received: by 2002:a05:6000:2909:b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4d413456125mr22158938f8f.2.1796730212998;
        Tue, 08 Dec 2026 03:43:32 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17302b07dsm30137913f8f.30.2026.12.08.03.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:43:32 -0800 (PST)
Date: Tue, 8 Dec 2026 12:43:30 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg KH <greg@kroah.com>
Cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>, 
	ChunAn Wu <an.wu@canonical.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axfs90RheYB8YSlU@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pzlgzt3yvgabqgb6"
Content-Disposition: inline
In-Reply-To: <2026120839-debunk-ducktail-ce82@gregkh>


--pzlgzt3yvgabqgb6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

Hello Greg,

On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> On Mon, Dec 07, 2026 at 03:59:46PM -0500, Sasha Levin wrote:
> > On Mon, Dec 07, 2026 at 05:07:05PM +0000, Mark Brown wrote:
> > > Caused by commit
> > >
> > >    d3b245616fff4 (serdev: handle devices without an ACPI or device tr=
ee node)
> > >
> > > I have used the tree from next-20261204 instead.
> >=20
> > This is a semantic conflict with the kbuild tree. Since 3727d0f61858
> > ("devicetable-offsets: Include the needed device-id headers instead of
> > the catch-all") and the matching file2alias change, scripts/mod lists
> > the device-id headers one by one, and the new serdev.h isn't on the
> > list.
> >=20
> > Adding it in the merge fixes arm64 allnoconfig here:
> >=20
> > Signed-off-by: Sasha Levin <sashal@kernel.org>
> >=20
> > diff --git a/scripts/mod/devicetable-offsets.c b/scripts/mod/devicetabl=
e-offsets.c
> > index 1ff2fdac71eb3..8aa00a2cd32ed 100644
> > --- a/scripts/mod/devicetable-offsets.c
> > +++ b/scripts/mod/devicetable-offsets.c
> > @@ -43,6 +43,7 @@
> >  #include <linux/device-id/scmi.h>
> >  #include <linux/device-id/sdio.h>
> >  #include <linux/device-id/sdw.h>
> > +#include <linux/device-id/serdev.h>
> >  #include <linux/device-id/serio.h>
> >  #include <linux/device-id/slim.h>
> >  #include <linux/device-id/spi.h>
> > diff --git a/scripts/mod/file2alias.c b/scripts/mod/file2alias.c
> > index 0f1c93e8cfe80..fbebd441f275a 100644
> > --- a/scripts/mod/file2alias.c
> > +++ b/scripts/mod/file2alias.c
> > @@ -162,6 +162,7 @@ typedef struct {
> >  #include "../../include/linux/device-id/scmi.h"
> >  #include "../../include/linux/device-id/sdio.h"
> >  #include "../../include/linux/device-id/sdw.h"
> > +#include "../../include/linux/device-id/serdev.h"
> >  #include "../../include/linux/device-id/serio.h"
> >  #include "../../include/linux/device-id/slim.h"
> >  #include "../../include/linux/device-id/spi.h"
>=20
> So I shoudl apply this to the tty tree, right?  Let me go do that,
> thanks!

Well, not if 3727d0f61858 isn't in your tree. I guess you're aware of
your options, if not, feel free to prod me.

Best regards
Uwe

--pzlgzt3yvgabqgb6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsX7WAACgkQj4D7WH0S
/k5a/ggAj4HfkzjIZpEQo+S3oi55keoLGgvYk/mzvr7tfaDlAP/+49gl1M0SzLXl
GpP1RNTkCi2gpSvqQc0a6e2kqAMAAt++c3r4AXvXX6g6VelmmhywH6gGTbnbXxDO
BE8mow+R0J2rqPKPAytPaoEOiy6FFj188Bqpq621FJVQbSkyVTTu6RScF01gGKbM
wPc2Q3TjgpILORr6F18GrWCm6UIzpgY4ITMGL838ZnS0bDdB5mVpzN4j/xELKcsb
wYprwORgwXVdHsz0/AJvjAhEinXy5izDSWNnMt2xDe6CjLm4Tj6tdfLZXEmuj9EL
gXF9B/9WO23Re4MxbjcBLNf2em1EDw==
=d+UI
-----END PGP SIGNATURE-----

--pzlgzt3yvgabqgb6--
