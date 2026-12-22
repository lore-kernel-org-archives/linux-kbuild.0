Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936136;
	b=m1oK0bQmqTxM6eH16FrEsTHH1fl80y2tfxOlxRq8J9wNKnKMdNaDMb90NR1szhecIm1q
	 jeP5XeIK6xZGcOcsREsxCE5NM/FpliBff5JWQk+eATR7UWx+YsPGvmzi28ii2HgmARyTF
	 EHUtg8WG57Kw+9MKQDdsPdRBb8n3c15g4Qqklnw0tY8EYvI2qGbVwaTr2rUecAqMl08Xu
	 OrLCbEbDvI0YEMuUrw3jsQ66ZaNi0T7jTg9KXZ3Lp7qDHmzYB95Gezi43dAk2U3ubGob9
	 YCcKJRQmLPJoNtgjl8Wtp09iTmpj2ZAArBRHTW9sDZOL38kOFKHIRs8qzRnIOXxk8lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Eo6dJTazx1lpsSxcuU74WxBIuNeAXSy/TkySYqGnb1Y=;
	b=LPfd8pgkkArtgMTbUSvc6oIgPu9yJ2s7q+usobceJvLKtv4SKwPYGM2BM2CVBNoePDuw
	 UoN1ZfJIe7JgGWPQcpIlC9HOs5iCC8kin7cW6dXYYA1M4IgExtQd67EQHFr+LCiHoJT++
	 ZKWiyMnZQ9wiE7e5szGBgAvrG7t0BaTvBqH5vzia/nFVMXj2Q6umzp739yBve5Sz3HKVj
	 YpiDsGK729Ue2MJH4R+Gk2BwvVWmqj3wU7hDQbVPgYC7KZYpsu/+FNApM+200JOKb28pL
	 GtUpfguaKst5W4i15kfmBS5WzptAHko7C6mLhLYvv+0pbFofQPppZ4bcFWoQCanqEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg2D+5L2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D030A606A681
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 10:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg2D+5L2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 152C61F008B4;
	Tue, 22 Dec 2026 10:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936136;
	bh=Eo6dJTazx1lpsSxcuU74WxBIuNeAXSy/TkySYqGnb1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gg2D+5L2fNgjs6isIESH6LwVIut4nuEHFEnygeGR814TVFb2tqzywFcg40BKazabC
	 jHut6pirfA+No4ThSVNDHoDDu3TZawXxin5BjYuI7tjkG1fNVZXFZVWzsV9LZPsfrg
	 vRdx8f0cHkN65MgpZjiF+QC2aSaKMoQD7LFOjd25vGorx9vIzKDX4J+JzU/m9cke6G
	 qAGvlCvN2GrEtjcOG6TEJ7vMYj0EykoknUDnP0UvvxHG2X1mP8mE+lsz3shjSqn/7A
	 Bi7BbY0MCT7QG5q/sps6m2lC6ZC+1Nklt6aPGeMM0S76ba1LUw/23x/a5Qbq4pqW14
	 Cqq9PDp8oQQ9w==
Message-ID: <sashiko-outbox-284159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: use -fno-builtin-sprintf to avoid libcalls to
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sam James" <sam@gentoo.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Jakub Jelinek" <jakub@redhat.com>, "Filip Kastl" <fkastl@suse.cz>, linux-kbuild@vger.kernel.org
In-Reply-To: <d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org>
References: <d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:42:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: -fno-builtin-sprintf not gated to GCC >=3D 17
--

commit 0f7def922b543a1783c470ccfff02d515578dfb0
Author: Sam James <sam@gentoo.org>

kbuild: use -fno-builtin-sprintf to avoid libcalls to helpers

This commit adds -fno-builtin-sprintf to KBUILD_CFLAGS to stop GCC 17 from
lowering sprintf() calls into libgcc helpers (__gcc_ltoa, __gcc_ultoa) that
the kernel does not provide.

Link: https://gcc.gnu.org/PR129703

> diff --git a/Makefile b/Makefile
> index e395e737b0a76..a23530f0e9a7d 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1179,6 +1179,9 @@ endif
>  # Ensure compilers do not transform certain loops into calls to wcslen()
>  KBUILD_CFLAGS +=3D -fno-builtin-wcslen
> =20
> +# Avoid libcalls to helpers
> +KBUILD_CFLAGS +=3D -fno-builtin-sprintf

[Severity: Low]
Should -fno-builtin-sprintf be gated to GCC 17 and newer?

Adding it unconditionally disables -Wformat-overflow checking on sprintf()
calls for GCC < 17 and Clang.  That silently drops sprintf() overflow
diagnostics in W=3D1 builds as well as in subsystems such as DRM and CoreSi=
ght
that enable -Wformat-overflow unconditionally.

On Clang it also disables sprintf() libcall lowering, undoing the
optimization that 1e1b6d63d634 ("lib/string.c: implement stpcpy") was added
to preserve.  Gating the flag with ifeq ($(call gcc-min-version, 170000),y)
would limit the workaround to GCC 17 and newer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/d2d84c32a4897b4ac67=
3a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org?part=3D1
