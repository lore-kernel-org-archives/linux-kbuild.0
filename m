Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277497;
	b=E5U7ahW6G0L5hp37BqtcO4b8MCS8mEmQlTKPBHkXvFkCqCk5IEsISPLwPvu6Jm2rXvAX
	 mJjbab3JpsCJBK+ApNK3+ewpKpmCw0IwDBYMY67eD8HYO89YqSZbYGStDejP2NNaoMmWI
	 xC9YCGg8nNE1X16QaviMzYAlqssr1dcI54ML28/Z177e+831/cTipbfHtoYZFU1aiK9EG
	 gu5rwOabBtuL/1ECOyGtbEJvvMMyVntmDnj10DEU7jDxwIb1CpkEoEqWRdanVQS+7nMHG
	 8uxN51V6fH3I8gBAHWISduRrzvckzuOs1i+G2MVbN6jTupLvUT9TD+HnO6rfudJ7Thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277497;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oHTSeZT99yeYI5vOXJp4KtVgcX81hy7rtit0TEfaPvs=;
	b=q4xCYTCd7lDvrgJfWEA4TeaMMxcVPA0Z2HPIhcxSHpeLt+YQ/vrrl7Zgq/gbtGljtXSS
	 KY5sl1jWioM1UZMuZZM17qi0ST6WxHnjviF/rV4djtx3X1aBFhHT2LmOKRqyo2+oymhra
	 KTIZhEs0pbeEDSd2ZS13W6wdsw5eA+SoS21Edy0o6ZiW89N8xP+ZhCwjlB/vdPTX84goU
	 s70fjak0WHhRzkxL2zcqP4dEZgQ3k6b52BEOEED8pAc59zvOSMeRtVdVVB0i0kx8f5XMZ
	 Ytb/fX4ZeNkGE97oAKZOBJsCzzvOJ+ht/z1TLGiNEzGtPmqFCMfbKr8S0JZ+yDCGKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbHjBfmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4588E606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbHjBfmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795B61F00936;
	Mon, 14 Dec 2026 19:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277496;
	bh=oHTSeZT99yeYI5vOXJp4KtVgcX81hy7rtit0TEfaPvs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EbHjBfmP0UtCAS8miyASyf/n9UkCSA09wf5MeJiumiBMVuQSlOTxPxt/MDVZpYIxV
	 kT45ol4JRyLXBvzIHwU2yMV83uaQRkXYAuREAFNQ2xWRatp2BKZkwa70beEiCxivwO
	 9pUto2slF8/3h9wIeK58HqrH/J7+i9qNkGKsp4Q0rCRu4qPJTu/lncKzbt/FbjAaZW
	 zak/yRU18lz7xFpI5Z4F/7go2LZnzbxkgcdVnKIH9Mtwziyhgy9Uu+lmkOzBaPqohC
	 0JbzEGK52Wc/AHz0uLRJfJHbxfvzWL0wm7cyeqBG8mf/2r/QRg5yOIlwf8xwRXgS6Y
	 f8HUYyrCjJewA==
Date: Mon, 14 Dec 2026 12:44:53 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-kbuild@vger.kernel.org, Vincent Mailhol <mailhol@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Subject: Re: [PATCH] kbuild: build scripts/mod from prepare again
Message-ID: <20261214194453.GB3736858@ax162>
References: <20261214144455.4035934-1-alexander.sverdlin@siemens.com>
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
In-Reply-To: <20261214144455.4035934-1-alexander.sverdlin@siemens.com>

Hi Alexander,

On Mon, Dec 14, 2026 at 03:44:52PM +0100, A. Sverdlin wrote:
> Commit 1b9279a567d0 ("kbuild: move scripts/mod target out of single-build")
> moved the build of scripts/mod from prepare0 into the new modpost_prepare
> target, which only modules_prepare and modpost depend on. Since then,
> "make prepare scripts" no longer produces scripts/mod/modpost.
> 
> Build systems that prepare a separate kernel output directory for external
> modules this way, such as the make-mod-scripts recipe of OpenEmbedded, are
> left without modpost, and every external module build against that
> directory fails with:
> 
>   No rule to make target '.../scripts/mod/modpost',
>   needed by 'Module.symvers'.  Stop.

Hmmm, isn't the bug here that this build recipe is not using the
documented modules_prepare target to prepare a separate kernel output
directory for external modules? If it were, this issue could not have
been hit.

> Let prepare depend on modpost_prepare again, except for single target
> builds, so that the optimization of the above commit is kept. Make
> modpost_prepare depend on prepare0, which is what scripts/mod was built
> after before, to avoid a circular dependency, and let modules_prepare
> depend on prepare explicitly.
> 
> Fixes: 1b9279a567d0 ("kbuild: move scripts/mod target out of single-build")
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> ---
>  Makefile | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/Makefile b/Makefile
> index 0f7431afd6f72..357b0e2c57dd6 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1410,11 +1410,11 @@ archprepare: outputmakefile archheaders archscripts scripts include/config/kerne
>  prepare0: archprepare
>  	$(Q)$(MAKE) $(build)=. prepare $(if $(single-build),,prepare_checks)
>  
> -modpost_prepare: prepare
> +modpost_prepare: prepare0

This ordering was done deliberately to address the following Sashiko
report, which we had kind of agreed was a low priority issue.

  https://lore.kernel.org/sashiko-outbox-211218@kernel.org/

But I am not sure this patch should be taken given it works around
improper use of Kbuild targets to generate an external module build
directory.

>  	$(Q)$(MAKE) $(build)=scripts/mod
>  
>  # All the preparing..
> -prepare: prepare0
> +prepare: prepare0 $(if $(single-build),,modpost_prepare)
>  ifdef CONFIG_RUST
>  	+$(Q)$(CONFIG_SHELL) $(srctree)/scripts/rust_is_available.sh
>  	$(Q)$(MAKE) $(build)=rust
> @@ -1750,7 +1750,7 @@ endif
>  modules: modules_prepare
>  
>  # Target to prepare building external modules
> -modules_prepare: modpost_prepare
> +modules_prepare: prepare modpost_prepare
>  	$(Q)$(MAKE) $(build)=scripts scripts/module.lds
>  
>  endif # CONFIG_MODULES
> -- 
> 2.56.1
> 

-- 
Cheers,
Nathan
