Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259563;
	b=j0KAWzVeP4u5aER1h1snt1Mx5+W7TIbPEfYIPycIOhpAJwp7A1NSBa9G9pbtpmFn04of
	 KBMBfm2Qw9IsRvvBBWmlc3fMT3t+ilxK42W3EgT/9iGPEhD+/ClvbDirpu3zcc4w0eL+l
	 kvV61QwzLxpY+mAMN3sHHy9Pmy6Dtsq3At5hxOCxm01x2vs2U+CL26Q+Rr35w9toCl62g
	 ji6UKlhtxkErbdMPstzdHY807QkbNb8sQ2sJC5MYLAq2/vXJiqHyRUm2r4dbyl+NJ7tYB
	 9lA5J4iUYXHi55j1+dHENhICPgZaBazWlJaXJnrPeSh9QDprU4enYv2QS2MpLMTCjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vm+qwR+EhxRGh6dcfVqcsVEwA2tDPHnVjHAHnC4DUJw=;
	b=YxuSp5329ugI2LOkJWLWyO1HoOuK7WKZrJU1NtG2aH7z0w/D+ds3Fx6mtgcl+WXyVhzY
	 63SLdGnhVH2aoaU2s4wJE+9qcvLLvNgb6oqF2BBfASnoDd2XtpfqirzJAHC44LEPg4zVc
	 8EEaUIEQjEV8Vp+XViNchun+ZlQubBU8QH5aTjwzC/O8Kzu/xWgczY3uqMSpbyiDGn/aK
	 oHJoz7Z5CrBqfnvLfBUYleBt+QlRXidvwUKWi3fCNFYNSNculheKQyjeopaAEHqzJ5Jub
	 gX6BlD0Y6QWgnI1Mjweo7u36O7CjgBz2xg8Et/Graw8k6TFZn04tYFXtei3OdqgTFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQpF2qTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1CE07606ADB2;
	Mon, 14 Dec 2026 14:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQpF2qTu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7843E1F00936;
	Mon, 14 Dec 2026 14:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259563;
	bh=vm+qwR+EhxRGh6dcfVqcsVEwA2tDPHnVjHAHnC4DUJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQpF2qTuB3n2L9ugwBz1vGtFMZHLEX4dFW2h9BPLgNFp5zrqP8kUuyXi3boW7MmuM
	 79m/ugIeB3cNXu2331a1/x8GkQlgo+J1FDVe61T0nrSDXZ9liyYD9Lc43qccbGfTNS
	 vXdEWRJ/QlTLKVCTtuZUu3mJa0GY9cWcKlGNJQB21E/8VgKKyRQo27S5v3iJMbOhjn
	 Q1ZqQiQeOJLrwv78GKbn1e/OU6QFNSwDKFf3T+pIL8bozdNMhAC+UlcJRXxJ51pm2h
	 q3mWgTC3ibSYsyYw33L8/QEpew1udoQn6yDDnBAFib58QRkwOHJuX8djusI6oldcjY
	 T57kVvK1HoRSg==
Date: Mon, 14 Dec 2026 15:41:55 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Hamdy Abou El Anein <info@daylightlinux.ch>
Cc: nathan@kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org, rdunlap@infradead.org,
	breno3011alves@gmail.com
Subject: Re: [PATCH] scripts: checkversion: match complete version macro names
Message-ID: <ayAAM2Do-9riQwYG@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Hamdy Abou El Anein <info@daylightlinux.ch>, nathan@kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	rdunlap@infradead.org, breno3011alves@gmail.com
References: <20261201221029.16263-1-info@daylightlinux.ch>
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
	protocol="application/pgp-signature"; boundary="yYLtWAOZl3fqnlYU"
Content-Disposition: inline
In-Reply-To: <20261201221029.16263-1-info@daylightlinux.ch>


--yYLtWAOZl3fqnlYU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 11:10:29PM +0100, Hamdy Abou El Anein wrote:
> The version macro checks match substrings of unrelated identifiers.
> For example, MY_LINUX_VERSION_CODE and KERNEL_VERSION_EXTRA are
> mistaken for macros from linux/version.h. Also, the non-word
> character required before KERNEL_VERSION prevents detection at the
> start of a line.
>=20
> Use word boundaries around the complete set of version macro names
> to avoid these false positives and detect uses at the start of a line.
>=20
> Tested with all five version macros, longer unrelated identifiers,
> a macro at the start of a line, unused and needed includes, and
> existing comment and string handling.
>=20
> AI assistance: ChatGPT identified the issue, prepared the fix and
> commit message, and ran local regression tests.

Is this a real issue right now?  Do we have 'MY_LINUX_VERSION_CODE' or
'KERNEL_VERSION_EXTRA' in any Linux C or rust file?

Please, do not run AI to find new issues that might hypothetically
appear as this kills time for fixing known real issues.  Iff you touch
checkversion.pl for some other reason, such fixes are very welcome as
part of a small patch series.

>=20
> Signed-off-by: Hamdy Abou El Anein <info@daylightlinux.ch>
> ---
>  scripts/checkversion.pl | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>=20
> diff --git a/scripts/checkversion.pl b/scripts/checkversion.pl
> index 94cd49eff605..3685f080f69e 100755
> --- a/scripts/checkversion.pl
> +++ b/scripts/checkversion.pl
> @@ -44,9 +44,7 @@ foreach my $file (@ARGV) {
> =20
>  	# Look for uses: LINUX_VERSION_CODE, KERNEL_VERSION,
>  	# LINUX_VERSION_MAJOR, LINUX_VERSION_PATCHLEVEL, LINUX_VERSION_SUBLEVEL
> -	if (($_ =3D~ /LINUX_VERSION_CODE/) || ($_ =3D~ /\WKERNEL_VERSION/) ||
> -	    ($_ =3D~ /LINUX_VERSION_MAJOR/) || ($_ =3D~ /LINUX_VERSION_PATCHLEV=
EL/) ||
> -	    ($_ =3D~ /LINUX_VERSION_SUBLEVEL/)) {
> +	if (m/\b(?:KERNEL_VERSION|LINUX_VERSION_(?:CODE|MAJOR|PATCHLEVEL|SUBLEV=
EL))\b/) {

Reviewed-by: Nicolas Schier <nsc@kernel.org>

--=20
Nicolas

--yYLtWAOZl3fqnlYU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsgADMACgkQB1IKcBYm
Eml3eg/7BJXX5RqAEjkNk3Kbc4xXSvf3FLBbjGg/5OSf5KSGhzx44Vf4jdy2EIih
o9e4/LVFxMGs/ciCb2Oru3+JtUYGlZwbmFYEOrsZ3uGzxp+LSG/u09AWHVr45/A1
cIL8+0hoyJ1D+yFN04SLlXtOkrWGQURtaNVCsDtd2Zh2wz9zvz614K7IneQb0qEC
U4NMaPK1TJzg+dwGZMtbnCAYGii5BDR6Bj1Hb1zExKEEKSTUDfKoGVfXsL1iJSA6
3GqgFCT7r+hQQDCW17tmHH6qKSQI1nBZ11dsagCWOAT99XUGQnJzju8SpkOB+sYn
hMeTl9RhwJL6ArKgzlJuP/Z6r6GIn4clOSaXcsbALc2SHpOHL+PDt1FFz6777gfH
v4cbwTSjZZbYqwAWaP0rZP0+k6zjO+MpR2R05vAtuHW811XALqbE+uZFwuWVnUyy
9NJbMMzhiqPrzNTpZak4p4JGwXy9XubdQP8cqdHUWFOGPAi8SPtxTgIFscl9FV/a
C+fvsuUqoZcEJGc+rj6oScKYVrBJBJgSySX9lh75YjyTfMc9mxCpyqK3cght7VW5
pdk2a6FCo1i9oPIcAL9XrwDt8WLAIPi2jEkBsGq8LvTZB774T6CxT6kCtEbFBAvG
CGMeEZi7focjzmil5z6NiAE+1Wmp7gw/9ziHLxFXS4nP909GUSI=
=ar4Y
-----END PGP SIGNATURE-----

--yYLtWAOZl3fqnlYU--
