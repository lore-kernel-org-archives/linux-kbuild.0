Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279140;
	b=hHahvfInTeDt4dSpEv1dUMerfxN/PL1IWTe+V0A5x17UuvrOwfqUXIhyp6OMyM+wEOI/
	 rM0aJ7cK8bH0rGHbYUj38mf1toH6IxXdzlQG9aojpoPA0s+gYCgtQlkrJWihUBLRp7kGW
	 rkLDldWC/hC95yZ8LSNchcXJRx59OqUctqJroo5La/gmlqFhb9TGcdr+CHMNuqc8ntAwT
	 GEL/Vlh8rihf6L4z01M3bSCu68hngi+9g5fmZZq2dR90U3xuJVmZo+6KgCw+vUJ799g1N
	 xbcAxRpwndtDzEtPZI48iOq6VQLmgL0x9Nyao0HzAoZ6xWhLINkxGE7fzCTu9zP32MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279140;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QBoPASSRrS0MTxrh9aH3t5jqJ2iVaS8tuMOQZ7b7oE8=;
	b=hmqUfmWto3EaP00RCIt63ZrgQgrA/PldhaG3Ni9q5gq76gzR985AU8yt3aONd/XJ3v7T
	 VJvQ9pXQj5H/ddgHjKCENJk2DIEkj03DCfTYXNutOvoRPqx/NdgEMkmSIkfUXwmEvzSoX
	 n/MxokXs9+NBSjtRHILaVIE/NxhrQQAfriErZn9mksFRV5WoQVnUVwgPgXhpDVylRKKa1
	 /YAeyBVoFmJ00A4Udg/bkz0Rm1xQLIbEQvqzoLzAyfON96VBmhAqh+WOqJbuQxcrSTBuW
	 umfVoNxRlh2sHDv4UOPp+t1t9rjP7U+TziOxKOo2ZZ/U0rRpzbwYZEFO+iq9MdSc3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuNMEngk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D8154606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 20:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuNMEngk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 01AF41F00936;
	Mon, 14 Dec 2026 20:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279140;
	bh=QBoPASSRrS0MTxrh9aH3t5jqJ2iVaS8tuMOQZ7b7oE8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VuNMEngkvPUPrZrS7t3SvnFlXLtZvBl3geIo4Qx35YqrjhkqKPe3raeIbLHky/l3I
	 HW51HdB572b1gmR/ICTx1MhwJUe6cJIZbBzvfeN1XbBZUrRhnGTcTPJfCXQtlytVfx
	 qQQH4ycbn26PV/PnjShF65vLacGyLqSjmXHwf6tT0Lu4C1C2W2elo2FW9X1Qdhc9j1
	 mKPoNfNyWeOLOu6iTcOexPbces9G1aKnd86UKuh+atGjUgQWBp0eAUFf2Q5+LadaJR
	 5ZaPtNHJnBKX1iTpNlHLnLTKTNGbrizfoifnRgy008zf7V9XMKQrawMfQr/rqK2MCu
	 hdksqkshuoAIw==
Date: Mon, 14 Dec 2026 21:01:57 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Jani Nikula <jani.nikula@intel.com>
Cc: linux-kbuild@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH] kbuild: use -Werror unconditionally in the headercheck
 static analyzer target
Message-ID: <ayBLNbx_B-5F9dpA@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Jani Nikula <jani.nikula@intel.com>, linux-kbuild@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>
References: <20261214191450.1456655-1-jani.nikula@intel.com>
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
	protocol="application/pgp-signature"; boundary="DAQzods1VFJ2y/Ov"
Content-Disposition: inline
In-Reply-To: <20261214191450.1456655-1-jani.nikula@intel.com>


--DAQzods1VFJ2y/Ov
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 09:14:50PM +0200, Jani Nikula wrote:
> Don't let the dependency tracking hide warnings for repeated runs in the
> headercheck target. Use -Werror unconditionally for both the compiler
> and kernel-doc to not generate the .header-check file if there are
> warnings. Otherwise, you'd have to modify the header or remove the
> .header-check file to reproduce the warnings on repeated runs. This is a
> static analyzer target, not part of the build.
>=20
> Fixes: 26d665bef44f ("kbuild: add header check facility as a manually run=
 static analyzer")
> Cc: Nathan Chancellor <nathan@kernel.org>
> Cc: Nicolas Schier <nsc@kernel.org>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  scripts/Makefile.build | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>=20

Thanks!

Reviewed-by: Nicolas Schier <nsc@kernel.org>
--=20
Nicolas

--DAQzods1VFJ2y/Ov
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsgSzUACgkQB1IKcBYm
Emn67BAA70r8S+loEZ4Dngws+jtGjZLnvAWH7o3aQ1am26n71dAHcKuBz+7d3akJ
qixgfHE4hcnJe2JWfrKQPTPax3aiCICdT/Wpe3V3rWIFMPNqJc1rdHxlnLYGRlwd
/4r6MMvX++yP2F4oxNqgLH518lIrJyLuNW5sd25VEDXc5gZ6QT627lo1Ftn6CE30
OttF49NOcanuAjvDGFiMSSzuuMbirf4NNq5Qh6piSwVTxQwzdiKjlGdS3H3nW1js
n7rCvO4NVpGZxPICrs1Xi8JoD3XX6GjdCpC19umoYvscvy+nwSYpocfFtFTPWHdC
HPWV1AJGdIajUtuPv1wWH2NoCdlcT9sAsmjveiMbUNrM4JVivAYtaQ5eDziPIfuc
BkxQ2IXNnmmOiV9+AVquypU9D5vqTfcMwIw4TAz79EhMo+t1qpq8edgnJcDTIxA7
41gFwZPybwyRjbWl8xTI83U3ANxclymhuFzU7wj9VGF3fYttIN3RT6LMtykV+AWL
V02BrUqDyHagiB28q1ijX0j2gJPeFqoK9+jPjEoj3Kq7Zt9QnyQZUrOo7ewJXhdu
Pv6XQaXltRHpUzXLToazlQ4EvCDB9cTkk0SIa39ESpKzhnrXKDP76EaVS/YGM2Yu
i1J2pXjuYM3vdtg503YzgBHK7nC9ekxaX3NsbG+JfojXbIZlODY=
=IuOk
-----END PGP SIGNATURE-----

--DAQzods1VFJ2y/Ov--
