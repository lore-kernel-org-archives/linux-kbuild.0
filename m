Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798839026;
	b=lb/DE2i8SJla+2ZUEJj7bBiYDSDTttuA2GsiecDiuaZVqiqWAeZTz49Eq048UNiM86jo
	 Feb82lYo607JALWYX57SU6PPODmHDoZrCC9PK2i5KmU3nutdV5/TH9qDv2K3xlQd5g38z
	 2TyDfoln1MiTaoFe095naTC8MZnOvJU40fPgepdSKgXn1xbxmCLPopvLWg6em66TyoR48
	 hjX10lXZKV54rxbGE5i7kL/+x9V8Nmh3xyYuakLY6w0bvCYdqcg2bcXT1vr1doQYUI792
	 wQ5VsOu7tCIY97RAhOfJ/1nDYbobH5sODfM9RZa62PwER7qeyW2FbHqxYDFmEQFfIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798839026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4A+PRFXsr6mRJTe+VWRvi7sPkJtG4tagmbcd5iQL4VI=;
	b=xXDT56RmH1vmcArECNg/EJNG5kAjuJ6amglBzdRXGpbadDKkH5hsStbwhcOstzkDQlUY
	 7iDwWzPuGsc7//0JQf+GDpx/6so5ws05r0LmtHiRrJtSELbiWkg0R/MWIXrIA6b9X2kH/
	 NRuMzml1J/sFKXjJXtN4I9wOPoUF+jFJP3mYiZ5YYZSANeNvTEfymfp4Uzl51JPN/hGbP
	 BQxNOI6JliPOmJzZ4ovFG+VWlBHaDDdLSVGoQGzGCOMjAnASZEOO17Z9On3+cw/FxjdQV
	 1GAzXOeTrQP0IzkPLTthK/2qqhghJno0NAiott/hBOtLI4I7L82Fxft1jK1gnojAT7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSXUs2Jh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9390E606A31F;
	Fri,  1 Jan 2027 21:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSXUs2Jh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A43DF1F000CA;
	Fri,  1 Jan 2027 21:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798839026;
	bh=4A+PRFXsr6mRJTe+VWRvi7sPkJtG4tagmbcd5iQL4VI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZSXUs2JhQoxzB0A/lWEEh1OzrsrXPRJbpUdRjZiB0hXV9vI8Na1e6ze+6Ab62EqzP
	 OJMRSuG/uoUzKJHgxbz2IxobiYu60Q5wrRPZr1hu+IuTRWrDGpoVlmjHM5p2wg+xHz
	 4utGX+5v2kCQbsbrSHe7UN+osoG9tMwtiR2y3PV6kzFnAuZ8rk781NEMUrRPbTFk1Z
	 RKLaVOaCIPrkUerHSktrJwAATE/m7DBZNUhdohA/VZ6A/KEFx4b+8PeYgIlYawbDEz
	 9uxSfydtgEwXWnHerzNOkQFxoL6WXba+bmTgNkNidtGx96zqzPdQ8zuAh61O4Oz5D8
	 YLOPM6l44Y8OQ==
Date: Fri, 1 Jan 2027 22:29:54 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Koenraad Koster <luciferalinux@gmail.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] kbuild: deb-pkg: metadata overrides and usrmerge
 modules layout
Message-ID: <azga0g15mUkNVwbu@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Koenraad Koster <luciferalinux@gmail.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
References: <20270101194429.798828-1-luciferalinux@gmail.com>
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
	protocol="application/pgp-signature"; boundary="sTHsP7lNU/WqkYG9"
Content-Disposition: inline
In-Reply-To: <20270101194429.798828-1-luciferalinux@gmail.com>


--sTHsP7lNU/WqkYG9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 01, 2027 at 08:44:27PM +0100, Koenraad Koster wrote:
> This small 2-patch series improves Debian kernel packaging in kbuild
> (scripts/package/mkdebian and scripts/package/builddeb) for modern
> Debian 13 (Trixie) and derivative distributions:
>=20
>   1. Allow overriding the generated debian/control Homepage field and
>      initial debian/changelog entry via KDEB_HOMEPAGE and
>      KDEB_CHANGELOG_MSG, falling back to the existing defaults when
>      unset.

The Debian packaging here is not meant to be state-of-the-art with
regards to Debian packaging, but targets on usability for individual
testers.  I strongly recommend to do downstream packaging downstream.
Thus, I think patch 1 takes a wrong direction.

>   2. Install non-UML kernel modules and the linux-headers build symlink
>      under /usr/lib/modules/${KERNELRELEASE}/ to align with Debian 13+
>      usrmerge (DEP17) packaging layout.

Thanks!  It's really time to integrate usrmerge.  I'll try to review
within the next week(s).

--=20
Nicolas

--sTHsP7lNU/WqkYG9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAms4GsQACgkQB1IKcBYm
EmlxJRAAnvp/+q95tW2cIaRT7Q27iEdLCYIimhGSD8+lGfemgVZlKOqkJO2BG4GL
aOZ/DWO2M9Otv+mDai8P3AWDhY9w0+H8zWrYYmr+yMyxTOqt4Y64F7MfcwEgYfbR
8iq901HpVXWJwwIxyYytXpJ12jwaagG+Pehe6Zj+K7SJBMzc3JrzZDXoZkWHAiPX
5XAsqCDEJWFD7ThUDG8A+HiHHJI4ZuQ1gcKZf8WdTAMHNbU6ObzH2MZSm8/bWSQZ
pII0I/rIXuCU9BbPLYXgHI1Ff65Vg0PKoo/Hxys+UbhqrF++r7cfsWroyU8oFEAr
ybJQc3StGCM754AcNhdybZnALcIKaOV4OLfMvLs99tRLsLEHL41lHh6mAtdjNk45
fxY2Fu+wKKpepqsuK2/MfuSpisT4OC9/baOhMdZclVPHCDA3FrQBZIqmt6dR0Utp
Rq1m/VNDNNuSoGS6DP4jWF7fDeLYPzdBSniZ7BY+hnc1+aL/yrzvvKWqHLUc7lXi
Kqj5sU/6Fl1XkuO6NCLVKrOHB+mo8ci+vxGE72JyZ9dCabbDavNwP+Vk8kJCuwM8
oLQMzGKHWhdejUyJRQ/auRGG2+vb1sJxm6BqwAWADI76goqADA75JjzLH3OFCAYC
XVUrdbWGDbD0CV2sk31yfu3nYHL5sdfCtOsvbPS4NcC72EdNJuI=
=PTEw
-----END PGP SIGNATURE-----

--sTHsP7lNU/WqkYG9--
