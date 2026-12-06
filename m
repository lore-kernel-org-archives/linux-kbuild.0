Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546443;
	b=Eo8egRHOeUx7b5zJHaDyqaMe30FU8eMM8WK8IUepJHIr0X7GYyUhFcDmiS9V+/OsMnSS
	 Pz9ewBduj7A4A6gZg0LqbvELCv7zFa7OMzx+T+NVsIaJyH7BvV04dRTg+sYnnI3vp8D/A
	 vjfykJD6QLtImx5z9XlDPdhCaNMbKKqSjV8MdjdFzpTRQtx+EDKWk4VIdNJUf2gAhJF/h
	 L6wJ2NXzu7Vr/6S2voW9QyelTK2tq1ob2q0Pf0jm0sY8Qaa4/nT3GO53mrVF/IdF+cY2G
	 wvAsgjZsjCCAzwtb+QhKRSj6uWGhBfmaH3Bh0Qaw8z7Xvpi2m+ad+iJJh1utyVDOCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
	b=P6BOD7Tj5AOra/Qi1SxJ8KXCNH2g7+7rSLLTHmc3VlgvjGp18PkLOD2X9sufi4CG6kg6
	 k6TJbhnh6GEVOlBx3zt2K+icKWheZ7kv12uv8tgzijjKOFgnqSV4eIY6ma7dOow1BdDkR
	 3dTZiqtF53sPmpkfOUsBDKIu4odJmY6Y4hTOuTS1LvR8LxONMR4XVG2pXuJ7SPApx0nxF
	 mM5HRX4sTNwjT4yqO0ADe9V+hjTx/vb22b3vVD/A6165WcaIq+yTHDPgZDtAY1/C7HBon
	 pyIf+9AyIHbBjioMwRv6YBAO8EPAcH4RwqDDcnvOfPI56c6AXGZlbipbeuR98a9ZbLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TkmaYXHL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AB3606A330
	for <linux-kbuild@vger.kernel.org>; Sun,  6 Dec 2026 08:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AB3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TkmaYXHL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2392994f8f.0
        for <linux-kbuild@vger.kernel.org>; Sun, 06 Dec 2026 00:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796546441; x=1797151241; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
        b=TkmaYXHLbXvQrxU8cwbsP701ZsU/s7AgC7TEnlpB/DT9qWUE/DgC/aY8sYmwGgFcU8
         wqAWN9mZJaMC2eRTt7Vr4HUrbZFQJdYijU5R+ucPr7feyFeWgAyFark649PEP8JAF36I
         57YRVx1euTZxU3SUxiZ8LYKuEluza49VmhBQJ3HJGCGeru0CoQqhWul0Wxp3rSYV32XI
         j+2C9qYCOG7Ul3Ma8871EQJR2RpxXhTg2jtoYhhSRf6GlVltVvblDIPErix9uJjAH1Qm
         98QN4QxIDJVrbqSOLH0hXG9dHeh2Uf2Q2bZ4tFELqk+peD3S73JdwP3dr9OHWJQAlqZJ
         IlmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546441; x=1797151241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TluJSlOhDyCHLq/GncX3Az8fYo77U1kysblXQ9FRlbU=;
        b=PMKsWsCjBkMTlKeeIcjN73cRt5WK26TsZqH5ARw86LAqRArkpw/lsy0Q9Pzae9Rmo9
         2PbqFM7hmpqILOjPzLei/SmcNlAN71/NEsVN10iuDbWC4mKpN/Hxv6CgK9Wk829OnKK5
         GVup8PAs4G+fvj1NvbwLAOFqaRPixT90gt4QyMbvqabGxLsgOg5CK00Q85YrqM3d9Mdy
         orm00v9bh4NeLk/6WRgVD0TqwKA5RH3zhhracjh28RCJcw0WZgS+l/njArtIWRfr4tmX
         677Ndo/3Jy/pcGTjO6+xTVqkKc05NbPa+vEHPuHCN2qsbWqpUoODOc7rHBXIyC52dUaK
         sMsQ==
X-Forwarded-Encrypted: i=1; AL+hErFxFXUTdth9xztOaCxSyUMfnACOQCgCjZQRQhCxN/2xklQryUVt3FfbySwuxXZwRhaoYLFGabcgcjqZBNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l1OWausBwMw6gu0xLNQTGzQprrjXdV1KIACw7YCl32oJ9yfF3
	VnuJKoEXxIGcpDVmiODArB1/bXtIpWMdGFfEm3ftaHbuQi1O2ibpUeCJmrjHRUcAdJc=
X-Gm-Gg: AZFdTZffMu3WT4eSVliS+a0NNScw/Kvo8GMr+b8M10AsceQ9HVhpKI0+AOqM90CZ0Vf
	bG6ZgWNRfcciQqoKWiXDVrnCxOsshBv00QaTb8bpyDRMzbtxVMM8P4X0CmIEriXzHB370DyqNtU
	FZexD7jxP5D+r+XT0f7kFo3u6VUIuBBfKOdNZ9Y7Xx71SFw6jH8QRdTDmofQr/dyfg76LK2nqIO
	i/+ioiR9huzhhDuKHztiqyJKjcYxbV8DmrXZJTz/mQrUh9Wdz3UiMDyNAVtrNJ8jwNbzrUmv/71
	/yUWCwlSF9jdxyE0NWwjViMqeuEDAZdASktKDpyxofAEUEf7XnCcoVC+riHqZEjfhblbPAGlaWA
	v/alxVhRWqs5c7dFVoTIG1k5KG+049VtFG4SQb06vud5nYMjV/g/KsJ+7o1Ge6xaQ1SfGTMWsxb
	EKphsoB6ccG3esX03cJxlZvzMB4WL7DWM5p04yJrYqJR2ojzo2IX50/3Lc8N+6VlF+R45qYwmGG
	bGxWuoVG6FthFhGSZJcTKgtfWmjPzT+H4YcRoLr14wNu3J2VZk+/1Ro7M5fEK716fcaoX479TwP
	sWAvY/IqRUVqRhXO6ZKvUtEO+KZ+ssyp
X-Received: by 2002:a05:600c:1391:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bbeb8b9ce7mr148592185e9.19.1796546441042;
        Sun, 06 Dec 2026 00:40:41 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe06edeb7sm496949875e9.11.2026.12.06.00.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:40:40 -0800 (PST)
Date: Sun, 6 Dec 2026 09:40:38 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Nicolas Schier <n.schier@fritz.com>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	nsc@kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axUdTMwqtxHSXJzn@monoceros>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
 <sashiko-outbox-251721@kernel.org>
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
	protocol="application/pgp-signature"; boundary="vc763435hkjfrqw6"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-251721@kernel.org>


--vc763435hkjfrqw6
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
MIME-Version: 1.0

On Sat, Dec 05, 2026 at 04:00:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kbuild: m68k: Fixes trailer cites merge commit instead of
>   introducing commit
> --
>=20
> commit 758b9e4b902b32f5076a4e81338eb88b1bff6e51
> Author: Nicolas Schier <n.schier@fritz.com>
>=20
> > kbuild: m68k: Use target specific temporary files
> >
> > Use target specific temporary files in possibly concurrently run
> > targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> > breakage.
> >
> > A later beautification may provide a central cmd_strip macro in
> > scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> > here.
> >
> > Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> > Reported-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> > Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> > Signed-off-by: Nicolas Schier <n.schier@fritz.com>
>=20
> [Severity: Low]
> Should the Fixes tag cite 1da177e4c3f41 ("Linux-2.6.12-rc2") instead of
> 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")?
>=20
> Commit 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles") only
> merged arch/m68k/Makefile_mm back into arch/m68k/Makefile after
> 66d857b08b8c ("m68k: merge m68k and m68knommu arch directories").  The
> shared vmlinux.tmp rules were already present in the initial git import.

At first I thought that Sashiko is wrong here as the two different
Makefile snippets merged in 281eff5322fd cannot be active at the same
time, but indeed arch/m68k/Makefile_mm has the two conflicting targets
and in 1da177e4c3f41 the same issue exists (in arch/m68k/Makefile).

Best regards
Uwe

--vc763435hkjfrqw6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsVH4MACgkQj4D7WH0S
/k4iOwf/UwhAtHZVRumFSVsFgjdGkhVk7bK1D//NJpzeBkB+dz/R9xXG0gjlJ3E3
F1Of3bPfgRv5PUxVY4AVGOi0oJNQeFRVX+S+jQs6kaOnuWn9paXNy8+MQgdXJ8Fd
2oAGMsmB9GMK2HOjQot7wiTjQLkr6Le5PoaOMpnF9bnomOv2m0YRnDoWHn68AtyE
IvAX0CJY/jnqn6wm36J+0REpAC6/Qny0ruLnoAlxcg9c37p0OohsVWOT6UcVyl/6
GMZvoOjcPA6M/dBwLwPaSHeeQwQ3CkiNCXLzx8OMsIHv+VBJMEVnUaBvC7oQokKY
9UsBvacl4n3wBzWrPnrT3hDzRMSWTQ==
=wIll
-----END PGP SIGNATURE-----

--vc763435hkjfrqw6--
