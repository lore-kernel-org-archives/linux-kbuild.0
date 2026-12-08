Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748701;
	b=yz/H00MhUIuOF4LXskHOnfJV/QfivqODmKeAnIEHB61SweskEDsSfdXEC+SQGa5ssZYz
	 PJfMzvFXa0ZDVz2791IwxcNXDFGP1nzZTmX6VJx6bUu860y1pcaeLzpswaoqlWYSDZZsd
	 TgmLrX6iL1eQNKWCRinK4UyB9zk8qkJZuSkizY84ZqHE6Nq3ACZRH/GMdIz82elBV/p3I
	 xTbnHiWGAW7nPvBACp8Q16TMWE0/+GftNBQ74SJe1eZRC7GSrNYjiJ5EqG339yGkrCW8d
	 vA3PrdgWq9PqEx0FPiR25Nee1eO3dlVp8tuNdDcf6tG6V0jesBvDiWNTGi899bcrtlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
	b=P/419G8CM3wJqmPpWIWu9gj6YzUTItlWUZLKKYKCyLjVHemAGVg2iDwRVUDBSxoLxG+A
	 /qOq4XoNeRKKcQr+kfzTGRLkc5wIrbMnvA7CTDAr/8et2vrWWIX8MwCp5VqDW/mGoW77z
	 T/psPINVpelodDOhFnUa0nBlE4KaQF1MrQ7SDjkwgNru6ER7kBTrVDr1aG5xmtzTR6dsF
	 QGo6gPwhd548UBYrSl+7zPfHD2Krp9jJDCsy613b7yx/AIUlfgHGPPB964S+x7PSIHCmx
	 uJytG8alykGZdk7ldiBa973FWvFeIqlOLlycygzv8faVfoiDZvo1pNx9oK5WalfObrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QghOHIuZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAAF606A32F
	for <linux-kbuild@vger.kernel.org>; Tue,  8 Dec 2026 16:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QghOHIuZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so33274185e9.2
        for <linux-kbuild@vger.kernel.org>; Tue, 08 Dec 2026 08:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796748698; x=1797353498; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
        b=QghOHIuZl9oiehLMtppJTlU8IHgOagILAsx8tycJl00dnkX+Z4NpKaYzlpiHqkFqC5
         Pfdjc9RB2dYk8BcBzj/uiHTmTVs0wT8y8tDyYqHPY9jsh1Kfxd65tHhNwCxzxtCs1GbH
         /15qPrSFAyNzdxjG1GVoCoYkBYKYirg6ze2fOJfT0rvXXzOFKMyvvQDLXrTNPoBhdsOO
         Cqut8fj5rSwDoGHQIqfRW1+rKyN7kDqqNRhCKL5iJRSR52xUh0fdeuKXjyUkP8nF8xLB
         D3I3lr9wuWTGPnaNOIYKUXBwNp7FdO/Qk9NzknH2ZhEMB1vQhGhCSiwv17ZlEChN+E3q
         LTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748699; x=1797353499;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
        b=PgJK1IlTppHiOf7CbVEuGHNM3vMWPKdS5wjV9dEshjIunZlId4DyZfv9uNx0pk6IwI
         qdhHrskI0Ifv3B7oZNl02DL3dt3RVhNxx5kMtgDl69TmZxz+F92dFZveBfdBsjWd85MW
         bS16QR32j2T9b8PXXvUYc4s37u8nN5M9IYThA1O2Gfn9EYbGx2eM5Ws4lAAHrg/zldyI
         yEo6IxnMZ849sWS7nImPc3lXMFnhKm5jJ5bIOr46SrBObI93FKD2rENG0wFAg6d4OKPD
         Uo9GoadbPbM5W2vjXV8TPZ7J7k+H13QdGVNaZs2K95UTYoLD7Jx0XuCWPT533eSORLDq
         hS9A==
X-Forwarded-Encrypted: i=1; AL+hErFOesW5fNq9jcWVyH/NX+KO97MQyfIyQ7GmAWwdU03Lk85hQ+a0JcninAWdbN/hyqe/ReKj/WHGb+0MIrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oI7OmA2y/bIl2f01zgY7uk2oVfbPv9K7Agp77DZjOIcynRTqE
	W2cqzkKjC0q+/bu1rAXRfBqv1pLIH4ZDfeXx9ByOup6g4aii72+03RFuE1rJg+i9W4OxLYIVNgo
	fD9d/5lE=
X-Gm-Gg: AZFdTZc+tTq8txu+fr5dYI4F7v1KqdrVhOU/zvJangA1kiwusRYK5SIqh93mHhrVNYx
	3UJHrHLYBInNQj4LVDUY7RJ13VIVK38E2qSSfafLZfWYTCPSfRrrTPu3RkIbFnpIz5FU1gMd9Nb
	RLOkd8KvbMUvlRbzsy0fbHGcw1VKtQXYVUrWON4LcLsGGojnp+BMF3JmGWC9XPr2Xj7qwRPTrat
	887fW3X5MplcgdgrnkN3SoCdymVtkMQpYcUN0NUktBYoF0vS150FzuDlEvFdrVHFiG5nQTBaEOD
	ryW+TpBowCRxqfhDiUqks/XwSh9y/fQ5Y4LgDoO2cIzaxXbWOji7kTG3sGDQa1dpxrbTrhUgkCL
	qxXRbSyKSzmx36pk8JpFXY7zOf3TWs4MoVAU8BX8tF6DTg3jDNuGCqZabAQVctB6mG9l9CxHANG
	og8ArUWtfsyt6L0o0vms+7T69ETHfqyDx0+RCMlA+adN5FbxrQUDxIBqCCppf841hIqHs060A2n
	B2jpQ0yjL+IwD5xkkE7kJGPQe4sXSauzXvAAP+tgQi3aGieaIwB4Voe8Lgl+6wNkbFGYVJBqeR1
	z65mbFuUY1qOO2SASi2YLUtPy1HvMQR4cY9XkJP57TmutEloUZ4j4abSdIJy+nZMul4N7NK96bO
	FfupEDDdLc9SAVh+OpXXrRlH9JtyHMbsZIw6k
X-Received: by 2002:a05:600c:81ca:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bbeb8e0e4bmr276702865e9.27.1796748698651;
        Tue, 08 Dec 2026 08:51:38 -0800 (PST)
Received: from localhost (p200300f65f125a0882cc3d67937a2e2d.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:82cc:3d67:937a:2e2d])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc07c03ab9sm106549585e9.2.2026.12.08.08.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:51:37 -0800 (PST)
Date: Tue, 8 Dec 2026 17:51:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Greg KH <greg@kroah.com>, Mark Brown <broonie@kernel.org>, 
	ChunAn Wu <an.wu@canonical.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axg1EsXcg5uv1Cud@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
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
	protocol="application/pgp-signature"; boundary="v6sx7keswoztbuib"
Content-Disposition: inline
In-Reply-To: <20261208144949.2562130-1-sashal@kernel.org>


--v6sx7keswoztbuib
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > thanks!
>=20
> Sorry, I should have said: it won't apply to tty, Uwe is right. The
> list of device-id includes in scripts/mod only exists in the kbuild
> tree. tty still has the mod_devicetable.h catch-all there and builds
> fine by itself.
>=20
> It's only needed once the two trees meet, so it has to be a fixup in
> Mark's merge, and a note to Linus in whichever of the two pull requests
> goes in second.

Alternatively if one of the two commits is considered stable (or can be
made stable) that one can be merged into the other tree to reduce the
burden on Linus and the one creating the PR description because then git
gets it right by its usual magic.

Best regards
Uwe

--v6sx7keswoztbuib
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYNZUACgkQj4D7WH0S
/k4d1gf8DrdGqJHfgFwSbg0CRPpbBNspGcPrJjFTf1hxwTBVobNXOo2bpWLe/1b+
caL3TNmtp0KOpa/ucfvM0laXD5W+Idm0q/ft48rrvwuijLgbIcMjI2vCN97WhWR6
Ke2UOLc92HmIViTgYVUXlbv7FgLLzuKifJaKoOlpox3zcxHQHBBts7LLLRfd+vJT
i545ClT1vSFGVZmr+VRV3M5Mfmo/ekCw0yeeZLWjfHe7KZfJ1RXYKAJrn2KRuUXR
A8vARXgjBaFFkAKp+zjBkiiVYNByXLlHDJnMxdnYNud6d87CCqYMuTJEvyHLyEaU
vq+3yxYgOJmvrbvE1RFcMsSyDxFqTA==
=qVqg
-----END PGP SIGNATURE-----

--v6sx7keswoztbuib--
