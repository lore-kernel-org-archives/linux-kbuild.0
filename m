Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259560;
	b=t83mq7W3SOTsS9Yy+NmCakcOeP72sVeNs5QJ309gDH8qvQwCswjTV07uOtyGSL8AUZTa
	 DUZHg1bcgQteXC2gc1vs7J1YrcVQXGl/xEa0ButhsN85fBjsQysOvamMtIMlixbrZts7P
	 WA6Pyoa/0vZz5Ktp9E3W9E3SWtH9F/lNaPJVZfjX2tCMYOgIVT6GgS7hvQ59RHgN84EmR
	 FZIeyCJ6JuBgKYsxOUWZTPEZnGdcychEiwkl1xrN1U6FOUz8ETQJYNTa6/+UCdxY1a1JH
	 xKJz+n6ogj+SLSun2P6A+BPOCNpVsIu9jfijeLSg5dzR3M9cv77C1rSRGQ1Wc18QpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bDkvxZgdoHajnOOBDwM8W8LyGoC41ugGWZtVrrZfs0M=;
	b=RKjwDWqogvQT3BvMO1Pb/BPkZnIi10fXEPrdqNrnnOE+as9Np/XxkqEKGt3CxV9bKuvZ
	 i55xtsMNOvzv2Lzt40J8tc+sHlMoKzByUK0ljKPSErGLiiy1Q5BVeQ14PealWTmfEBHMf
	 JyKCZK5HlFdP7qjf7QidgDa6dfeD/3FPsx7i5rNNqz69PAECYyibRNSBqs2jj7QwCzzzg
	 gwINk8MQw8TFlJI9yyOGaHBYG2RvVpGMnVGp839UYnxIXGIIeE12Oqm24iXmXJGkCIw0d
	 N/HB81Fneo/y+lL8STyNFBh4yUjQdQ1e38bGKZC1pSY1i+AHV4dz8sN1q8M+mFh/GhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP2+NXN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B8F79606AD96;
	Mon, 14 Dec 2026 14:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP2+NXN8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 20E501F00936;
	Mon, 14 Dec 2026 14:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259560;
	bh=bDkvxZgdoHajnOOBDwM8W8LyGoC41ugGWZtVrrZfs0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QP2+NXN8ihiL7Ws0YKF0l+ORLG/rR3RVNbOEr+3+qttM2YbIluvxd5lzF40fccAek
	 LZ94EI+Kx9tknzGy+4ARnCMxxdT6thgNmm2TfEhPPXrCD29lI6hXfc8qN9rw8s4z5k
	 Vo7QraYhwEUr1GfcCul7eNlTf6Vx2QfXijjx9ZowfYsRalOQCA6bSJ6r/QVuUPh44r
	 NqONLlcSsl1dCoxmcLHxMuqRyS0duDz2gXlBL+IIWVoY0btFcdJmACJfiCyCDbQBrY
	 /WNMq4hbkYAwH759T8zAS018xCNubtUEEfuLxOz+GCiTMpTRnRqpy2/CKjfF9QY1ZL
	 U4o0TpJSL+1aw==
Date: Mon, 14 Dec 2026 15:32:10 +0100
From: Nicolas Schier <nsc@kernel.org>
To: liushuai <770722922@qq.com>
Cc: nathan@kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scripts: diffconfig: return failure on input and
 argument errors
Message-ID: <ax_96rtjnxxuq8Tk@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	liushuai <770722922@qq.com>, nathan@kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
References: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>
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
	protocol="application/pgp-signature"; boundary="JdkCqgNPPXOfEiJX"
Content-Disposition: inline
In-Reply-To: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>


--JdkCqgNPPXOfEiJX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 06:44:18PM +0800, liushuai wrote:
> When diffconfig cannot read a config file, it prints an error and
> calls usage(), which exits with status 0. A caller checking the exit
> status cannot tell whether the comparison ran. Passing the wrong
> number of arguments has the same problem.
>=20
> Report file errors on stderr and exit with status 1. Use status 2 for
> an invalid argument count and send the usage text to stderr in that
> case. Keep explicit help and successful comparisons at status 0.
>=20
> OpenAI Codex identified the issue, drafted the change and commit
> message, and ran the local tests.

Finding issues in non-build relevant kbuild-maintained tooling via AI is
discoured.  Please not that we expect patches for any kbuild maintained
file have be tested in a non-AI context.

> Fixes: 6bf2e84b8ceb ("diffconfig: Gracefully exit if the default config f=
iles are not present")
> Signed-off-by: liushuai <770722922@qq.com>

Please enforce your LLM to read and respect the documentation.
In order to sign the Developer Certificate of Origin [1], you have to
supply a valid human name.  AI agents must not sign any DCO.

If you verify within the next days that liushuai is your real name and
not a nick or an AI agent, I'll try to take the patch.

[1]: Documentation/process/submitting-patches.rst

--=20
Nicolas

--JdkCqgNPPXOfEiJX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsf/ecACgkQB1IKcBYm
Emn2nw//f6bZacmv0Mg1+AYe7iE8d2xGtAYIZ4QNv60CJYSPMVF45nUh2+h3xBqS
pSWqsPOXTRmtF5CmM4071ZFPyhy3o29s6vTbi1KHPTwCEN44XNvUSqkJTqCgL+6g
memQsRw2RWpak3wMNqT11ZMOrGfO8CQYovpMi8Im25kZiOBH0t9QmrpeIVuVRLTs
6gCpHS6MTrmZTDzTE/+M3ebH3s6W1RnsZG/TGEHT+8McyNBSZ0iPoNfZVBuyUk7z
+DwHjQf/CDJ2HK4PAMD/4QcQgysAtt0hQK1wK1m9Dm4KSftpPbtYpAtzSY+FPni5
pVDXoG/VodpWhWF6rJ5Q3rPcwgHPUiHT1k/jMdtqNz3/2bcJpKj5uYqZ9hetCfRo
N/8V/9wuPhlVXgTcTZj6dMCAvvkrCFwCVFttmVkXqACcSTop5ZIaBX7rox8avY/+
k7jPtakRNOGQtmox4dSGEupsZFKcWBZAAUXEspoQD4lz1TeMlPQM0Cz/j1sCkO9z
aqc1lmmLZ9TZWRH9k046QoYbc/hjREXIIzAS6dm9DKXAvfsxl4K0TRZw/EWIZ8tM
m9wFpWrUBWIwu8jgUmkraBterIHR1plfGr6F2Pfx9ANCUe5WqRbwLrZiCRJjPShr
NwIqo7qNuAABlAV68pPZj41ydYrQfP5md6tpBBqHe1mPZcQufKw=
=uU9l
-----END PGP SIGNATURE-----

--JdkCqgNPPXOfEiJX--
