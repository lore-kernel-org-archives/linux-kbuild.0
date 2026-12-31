Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729931;
	b=JO88Z1UvMASlIIsXbI6xYS8xWAqe3jFBInqTPH9plybYT33UkI/620WWjxEaJ0JZ2M9Y
	 a9cvjoX3LjSyw+XEAvArNZ7Z1I9Vz+s9HDnKL9G/f/tPlJECoGCdH6em2EUtlYWHIcXJj
	 mqdYZB/Un7jbUEu4BcPq0pd5RzcrAzQjG8e9cA6V4px0fBzO3iYZw2y4uwatNzdd9XWer
	 WDp7+Mxgi0dv1TaKgHbFJChtwEC5ttE96828oMcFv3gLlFIYonnUqRqqlf0QTVG3pjx2u
	 9lfG4yo2SZfecvcaSh+5YpbeRr8k2NXA8P6mtTLPDKo8RaE6Hicd0spOTm8JgNtBEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yOirSmEvKJ4HAf8PL0SZOS8NpfqnQFGfYiX42EqVdi0=;
	b=fIAWu6mlVd82VK708f9MRg+fYbahJpadEVWhXd9v+qnvAbxasQTqzrtIu9cQY9Ce3Ktv
	 33OsxtWtXXdw/MZdTMn6iFVNQ2P7oib+fNuPLYKKArqycI0cqEIJo+EIni/Na8yvwkbXb
	 fXhNaXw2S35WdB5egXSFyi8Zlr81n/qXa7xfCbRqBN5G92ONnfJcMmlwXegE0PKIIsdjn
	 cV8Kzq1+noKb5YS1b1vXZ33QhIZDha7mDnHZ0iB3Qx4qM2rkl8eViUWy5MIQhpLWLys00
	 PcYcVKr6UCjsbrNxqIx0mKbaqUL2eYvn24PebFkGw+bn3XGC2daebv8EpMnVyfDceuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHJUPHBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F7C606A31F
	for <linux-kbuild@vger.kernel.org>; Thu, 31 Dec 2026 15:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHJUPHBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E57E1F000C4;
	Thu, 31 Dec 2026 15:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729930;
	bh=yOirSmEvKJ4HAf8PL0SZOS8NpfqnQFGfYiX42EqVdi0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AHJUPHBA5AQZnpWWdQopthEGCA691YqfvR4u8f4zCI+f35gbqoYmIY0bj/xNwuzrP
	 cvJzLrRpD4e3x3bvGaMibYcTHD+2/3faU2kYI62pBSFUaEo2/P1huEyjO4oVOjgG2h
	 9h3gRW0BVGLpUtIsOJBAYsg1OmuI2R7//qFtpsR3EUR/NpJCOmDTy0E1Qyn3fq1rQ4
	 p62QGlLBTOy9chHnC+JfC0JRTgKxQKysyjxt8EvbR3PpUp3xIghzxCniDBoYwFYuc5
	 6l4E9xs1xNLBWerkRLVDlZl80zQx8NroXtI+cr4CfzKsvKVfIKdNMdlJujwaiCvsiI
	 kEAKf/9mWf63w==
Message-ID: <sashiko-outbox-294050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: Keep GCC from turning sprintf() into
 __gcc_ltoa()/__gcc_ultoa() calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan-Benedict Glaw" <jbglaw@lug-owl.de>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org
In-Reply-To: <20261230151118.2760551-1-jbglaw@lug-owl.de>
References: <20261230151118.2760551-1-jbglaw@lug-owl.de>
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
Date: Thu, 31 Dec 2026 15:12:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: probe --param=3Dsprintf-fold-ltoa=3D0 in Kconfig.toolchain,
  not Makefile
--

commit fdabef4bd62bfc3932a35b43df9acc8a87a76ff7
Author: Jan-Benedict Glaw <jbglaw@lug-owl.de>

kbuild: Keep GCC from turning sprintf() into __gcc_ltoa()/__gcc_ultoa() cal=
ls

This commit passes --param=3Dsprintf-fold-ltoa=3D0 to GCC via KBUILD_CFLAGS
when supported, preventing GCC 17 from folding sprintf() calls into
libgcc __gcc_ltoa() and __gcc_ultoa() calls that are unavailable to the
kernel.

> diff --git a/Makefile b/Makefile
> index baad182c6ce1a..5df861e543ba9 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1182,6 +1182,12 @@ endif
>  # Ensure compilers do not transform certain loops into calls to wcslen()
>  KBUILD_CFLAGS +=3D -fno-builtin-wcslen
> =20
> +# Ensure GCC does not transform sprintf() into calls to __gcc_ltoa() and
> +# __gcc_ultoa(), which are in libgcc and thus not available to the kernel
> +ifdef CONFIG_CC_IS_GCC
> +KBUILD_CFLAGS +=3D $(call cc-option,--param=3Dsprintf-fold-ltoa=3D0)
> +endif

[Severity: Low]
Should --param=3Dsprintf-fold-ltoa=3D0 be probed in scripts/Kconfig.toolcha=
in
instead of the top-level Makefile?

Because KBUILD_CFLAGS is simply expanded, $(call cc-option,...) runs a
shell and invokes $(CC) on every GCC make invocation, including no-op
builds.  Commit 454e00cf8ee5 ("kbuild: avoid re-running compiler and
linker probes") moved target-independent probes to Kconfig.toolchain.

Defining a CC_OPT_* symbol with cc-option-str in scripts/Kconfig.toolchain
and appending it to KBUILD_CFLAGS avoids the per-build probe.

Keeping the probe in scripts/Kconfig.toolchain also lets it carry a
minimum-version comment, per commit c285fe817a92
("scripts/Kconfig.toolchain: Document minimum supported versions for
dynamic checks").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230151118.2760=
551-1-jbglaw@lug-owl.de?part=3D1
