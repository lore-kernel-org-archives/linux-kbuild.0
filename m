Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978572;
	b=h1Ztg9EmSPoBpwUALA/SKMw8Ssi5UiCqTMAr/gZNJpNW865xmQthuNOyc28CjZ9FeYbJ
	 nKk8Acdh5eCX849HuIKUUirxxUc09FI/phpq23xE+koHuErYdORT6FGmdBZFG+HQQgOLs
	 ZN5xLoxuRMMoK1/8F8cqYAI73Mh3FooZmNKXykC0RFwFjzwi5A2UG00mjmfGZZ3iqZ4Uu
	 baWEdCo1DF68Dtxyo9DRpSmS9vDrayL6ZjJ5WNV1wx+X9exKY+iLkodFXAK5Ctxf05ajr
	 q8figAZhpe1hJf0oD5GHa4je3zDFEEFLsdM7MlSq6JvOaIjjqBBP97AvhDLt+Ze+QFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OHdzmgmMu0GCS5xY3p8EYJ1eU8+HtboJVw7bUJlGqZQ=;
	b=Gp+n9+tan4ZaX4XiTWl6pmMOcSBclQRDNBKB22BjKclaj+Xcip0mhMcXL0WWYmnpAEPY
	 ZSfBX/OkLcNDoTwJ923P46OsdV6HtBLzNbdt206WTZjYuRaGxINFaxyg4/ezuo+Ejxopr
	 +yO8L84tscktvy9jCZCCeTv8W3nvdIQvgEQ3GrSQth4y/lcpS0pGdF93YeX8EGsfxaiPO
	 x2R+k/AEUNbpahd383xqef5dzS8Rvujr+vLDf0AZmUcEFmqaV2OQkzuEVZDhxYql139Tr
	 RbMPUX8E986cAS2aoVo4RgloFJ6iQa6HNHUm81PfyR0MB8MU/nfZ7IPaprYKDwVlSzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjhdAvyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E06606A31A
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 22:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjhdAvyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80EB81F000D9;
	Tue, 22 Dec 2026 22:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978571;
	bh=OHdzmgmMu0GCS5xY3p8EYJ1eU8+HtboJVw7bUJlGqZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TjhdAvyRgKjjnVAfy/3c4wZjrlmXM0bA7M5JGu5/G4euIHvrth4vFxmSKL3nJqHxi
	 WuWobUQE15DydWBCbVyzVIQEOyon4H67KemcKRlSD4UzzV9PdJ99Tzwi4rHOLCN4n6
	 tEdS/RJaaNh7h2xETYzibNAiRz1GO05Ma4VNDwrray0OV1WRAAmKki+2yITZE6vJIT
	 2h41cwL0iGbBBCfI1XFJkXAXZShkCto7F81OPFDIPKzLPOlfE91a0P+QPUiMfmp9/2
	 b573XIta3PhldHkPPEzAYYesB94ZMFDqaNcOMpLS4IyDR0SGadAk/AvajAQNFahu2Y
	 zV0cacYQMKmww==
Date: Tue, 22 Dec 2026 15:29:27 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Sam James <sam@gentoo.org>
Cc: Nicolas Schier <nsc@kernel.org>, Jakub Jelinek <jakub@redhat.com>,
	Filip Kastl <fkastl@suse.cz>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: use -fno-builtin-sprintf to avoid libcalls to
 helpers
Message-ID: <20261222222927.GA182344@ax162>
References: <d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org>
 <sashiko-outbox-284159@kernel.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-284159@kernel.org>

On Tue, Dec 22, 2026 at 10:42:15AM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/Makefile b/Makefile
> > index e395e737b0a76..a23530f0e9a7d 100644
> > --- a/Makefile
> > +++ b/Makefile
> > @@ -1179,6 +1179,9 @@ endif
> >  # Ensure compilers do not transform certain loops into calls to wcslen()
> >  KBUILD_CFLAGS += -fno-builtin-wcslen
> >  
> > +# Avoid libcalls to helpers
> > +KBUILD_CFLAGS += -fno-builtin-sprintf
> 
> [Severity: Low]
> Should -fno-builtin-sprintf be gated to GCC 17 and newer?
> 
> Adding it unconditionally disables -Wformat-overflow checking on sprintf()
> calls for GCC < 17 and Clang.  That silently drops sprintf() overflow
> diagnostics in W=1 builds as well as in subsystems such as DRM and CoreSight
> that enable -Wformat-overflow unconditionally.

This appears to be a legitimate concern, as I do see some sprintf()
overflow warnings disappear from W=1 when I apply this change.

> On Clang it also disables sprintf() libcall lowering, undoing the
> optimization that 1e1b6d63d634 ("lib/string.c: implement stpcpy") was added
> to preserve.  Gating the flag with ifeq ($(call gcc-min-version, 170000),y)
> would limit the workaround to GCC 17 and newer.

Yeah, I think it should be wrapped in this version check to limit the
impact of this change. Presumably older GCC releases will be fine
without this but we can always adjust it in the future if needed.

That said, if the GCC folks were amenable to providing a flag to
specifically disable the problematic optimization, that would obviously
be better since we could check for it in scripts/Kconfig.toolchain and
just use it unconditionally whenever it is supported.

-- 
Cheers,
Nathan
