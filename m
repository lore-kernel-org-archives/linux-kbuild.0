Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396174;
	b=XH/lro+hJYCFC3bHjuSxXcTQU9k0KrrOOKqXhZVX2JstcJL+WcL5YXjO4OHRomTkCBwf
	 YyU/xso/yYNPAvLjWDXhG4XjiYrHRbfl86zj1NnsYniHBULeK4RCI3DC3wrl7E4bFYq0R
	 eoTRx3WmRo9k9Ip59fK3+X4cY/G9y3SHnxXhe7xxqToyNhkJjv6Q5RIYfVU1bhr3rOe3Q
	 K/txS8zXnSd0ViJ9iauc+O8a5pXn7bc1uzcJoPGLX6+Zfha7WG7vyppU7vpalW4JnwZbm
	 SUIBxRjT8iDK0lY5uD0rmeLhdaqicKlnzML/hoEdAdC5lbbfN2hLtD90a3vaV/afH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
	b=3/D/hyEOXaA2oQzAg8AxQsPC4hO5J2YrP+1mWeMWMd50v5dzbPsTnmzSjLOGRCTQO4YQ
	 +Dj56y2bBeiLzMcNAGJOaf2KQmDAClc7BJwFqmfCVBlWQDiFGFxjqaqbJWgHgchH9kv/O
	 GCb1LfObzrKVW47MzHgcuxJSuCb/qel7+b5jTrTnAUydFLyWhk9zYxoSQSzeG3tjHEulj
	 OxzSHm2pe0LaOzTp/d+tAg3R0AhxIQ3PsWvdqy+s9zbHat/1fhlfqgDW0zCBUMwKdCSoT
	 kdK8W02zDnSOMZlT+F+8XtKvSrCCpTd+TXu6kJnHLJSIBoLVLSgo0AvcSdGugJ5vcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="G/BnayBp";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC54606A69C
	for <linux-kbuild@vger.kernel.org>; Fri,  4 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC54606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G/BnayBp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso6018525e9.0
        for <linux-kbuild@vger.kernel.org>; Fri, 04 Dec 2026 06:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796396171; x=1797000971; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=G/BnayBpYKsP7vIFiDwex9lcVP6dt8PEslQn+M0Ii/EnSZ+8gsACVciIv0cLkTTGzn
         5tAtGvUYrGoOKh2sP3XyaGXnwpcNeyERjI3G5el8Oy8KzFtqu6jzOtnEHjqJ/fXvoofk
         Ve+EqL+JLgGUPxQTvtj0/pW7XgHBjvdRV87T9oCjuZ/37Qv5Nd0ousl+LzJ0ixzALfRF
         CXvG6ZUTDvrwQxn8mpqUKS6eD1WF/JCWqFqRsEus1ejcx9KuANxhuGarbWQh6CCfGxy+
         U/K9q/zLpTmQWag6AQKJpdYfRHqNxwFrvqQNQArT7VprXXTGLT1oW7jN80myzVU3bJCM
         Xu7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396171; x=1797000971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=NAE966l9vILydW9kZdeMSd8aD88uBNx1FqugJLehymSE0wkrSQWZ7kS4EaLRwnbdNm
         Np45ib6/Q9G+m12xb6MQnYHXnBoBFj+pFnPrcVYMZjTXWx8USpHV39kWz/Oz2yiVqTC8
         7nrv6b9R4hpImBStBg/nd2W0LR6Cska0nHPoVDUclMcIQiKgv7BN90wPCiC4ECNGrm1a
         rjhypMzb8mdbi7F6gebXKcjCxEKq7fxiPwO2jihx6NEKDnvai0r04CXfdzZwAhpTFzpU
         laS0UyP78TqRfqEjAW9yI2Qmg8N4gIXHwriCR0XRQzGQ7lZcIoY4mHsBIQdl5SkbnC+w
         pOzg==
X-Forwarded-Encrypted: i=1; AL+hErEB+zteBxi5q7mVjJ/u84SGP52X8mDp+J0LV506IHakdlqiT4vUoHnYpZOMf1pIt/mz7KyhN1e6HRemgYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DHA25IJgNDgmEh2VtLtyXVXYy2LjOyF3e+sbBd6rwPdr26BpN
	91+V66Pvjo1z+ftRUUjj2VL6T5Dc+BY000qwlm0gqiLQUWzLF286rtTTxngRjpO8M7s=
X-Gm-Gg: AZFdTZcGVyQ+S79yDuyyCFbMprs48AYUKXI2XbmLU77UDtZA7xFzmjv1gNVOtBsCqJ6
	FpmtytAAjcyyFCLCL6CDUz8IzIZR1rfGuOjm78wfYYF1xaCiAYsW5SMIyCRrP+7pXMvOGvpzLvw
	BKTOVOCh8TyTOdHt059bVWbZC1uk/IfubFuusWJI0lDWDvnyfXU7uShpZm4vTPc7BzzUmUgkHPd
	sgTGUbP6xvE5IxZo38vMB6EZLSJAXkLhw1frdgTs3ZPZLBTWuLzlPQqPcRQOMkEq9aclYqhau8v
	8tbsHmZKktRLE319XujGAhoJnVkP/muPaoF4lTPFiFrh8XOAd4fKO6TtWe4Ejayto2tJm2IDqdq
	J5o78mdiYlwm8KjsKjQpsk6V5c9cd5MoDLquPvSi5DD9cdIEz1lJ8PfdxJAf/qLmTxjVBmjNaIY
	Vv6NKJ6rxKMDZp3M8OhBmUYCbARSrSrtSfKcZ3R0hp5WoIX9xqHzuhQk2SweWe+E+Flhv5qipZ2
	HK6r22cLUqN5tzlQor4KZOB+oTPSfiUMxb3SdEDLym1Vdy0fHn4MiF6emiCiwBHrSp4HyRvy1QO
	fs2h1nrMVmKmYoFiyvu7Mrc6t8UKCYC/tA9JCCQ6g84tNXphYmNYURDrKildPe49d3dxssIaIA/
	BLCZZy2kgfNJcRdBIWsBGIUPU8MhKW/nZ5mqo
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr46150975e9.27.1796396171586;
        Fri, 04 Dec 2026 06:56:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeeef5176sm26952705e9.0.2026.12.04.06.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:10 -0800 (PST)
Date: Fri, 4 Dec 2026 15:56:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axLT1tUkIwtwx4W7@monoceros>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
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
	protocol="application/pgp-signature"; boundary="ix4uzfxd66drmf5n"
Content-Disposition: inline
In-Reply-To: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>


--ix4uzfxd66drmf5n
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
MIME-Version: 1.0

On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>=20
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>=20
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.

On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:

	cp vmlinux vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	gzip -9c vmlinux.tmp >vmlinux.gz
	cp vmlinux vmlinux.tmp
	gzip: vmlinux.tmp: file size changed while zipping
	rm vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Err=
or 1

It built fine on retrying (which I guess isn't a big surprise).

I didn't try to bisect, but it seems to fit the other errors reported
here, so I just throw in my error, too.

Best regards
Uwe

--ix4uzfxd66drmf5n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsS1IQACgkQj4D7WH0S
/k4pVQf9GaknatzHtEUZLl4OcA0dZad5ZhSE0DcQGKQjU1atSYzwbnkhKNNTWYnV
QDDyHPl5FOSQO1BFWWkoscGCVJ87EvIoNisfqOXlXaZpAtl1gVNFIupPnq9NqH+I
WCosWrGBwRvZ6PN2pNppvrC1B94T8IibjcPZ0/bkFJUIybx9C/1/1Q6P16yYjxZp
yUGzTCQjauKkwdxPVfuwj/gRsTPrOF+rDS4PeVgiCDTwEaX/JVH7Zk9zA1NEVunm
DPC+J+kT8nmTSTHuizukjq4sLi+/I6MS7fYTdvJb8rQVGkjw3NZiEg5Yp8RZ1NBK
0Gs+BJa4HyMF4sdfz95cMgv314gLqw==
=BbP1
-----END PGP SIGNATURE-----

--ix4uzfxd66drmf5n--
