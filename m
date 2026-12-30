Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655925;
	b=vEcPpSg/+aDSvuNsoBXaFJps9Su6Rs3VvdaiN7zDZ1dJEO98LuAckFhW1g4ViUnYjint
	 dOLwU0AzXpPVFHviYgCDuCKG9JW7WBtHQA1N4Kr60nO2oqTnEEBygDbtZ+wzZdyj4s1QK
	 d9Boq15ADq5gC9qynEeU800NTst5RjZcQBMihyfLNU++2NfplUw9LL8qLJAciQRMC4IXj
	 /EIe0QMdqFoC06dI8otlwKzMB3B5rY7cRYJ1Nsvg0gDfalHMHXio/Y2cvVQLr45Bkey7Y
	 VJgcn+ha/zpSiULE6jk2UsoalLsS0RquvM8gg9HmCwuz3Wb2jFpyiBnnqQrma3ei5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655925;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D46P6mIg0l6PV2pfX8t3mT92M0L2nuoA7x0zjtRZM1k=;
	b=N4zmgu3C7PfaOVYY+frTCK2MsPq57y+dxwULsDuoiWKL+PGeYYcmOGrURd73o4KUCuVn
	 whVZfF6UEAwd8yOo3GveSM6VLnHIiOAauEDV7vrBm8OgYP16ilC9OedwPXm8m1Hk7LRc/
	 Ea0BYkWPj/NqIYzKygGYsusWWV2AoIP38geSwcgIRqLMQl2XUSFebhLIh1pXeoEGD9teQ
	 2kUb1yieaeJg/Nx6/O5Kz+N74th1u0xtdutlJt3ZqMAS3gUyJ361hxGagbspBujCiMI77
	 DdmffOHEkXb2vCa91MfOwGXh2C3p82KE0PlmrAdqnSeijbVlN9ZmFRlB05VRQQFfyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNpMMvU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD0A606A31F
	for <linux-kbuild@vger.kernel.org>; Wed, 30 Dec 2026 18:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNpMMvU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A8C1F000C2;
	Wed, 30 Dec 2026 18:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655925;
	bh=D46P6mIg0l6PV2pfX8t3mT92M0L2nuoA7x0zjtRZM1k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YNpMMvU+uFCd2GDO0nEcDfj2UIvsyxLDyeOlBoIttJgJaZd0vD0KTHmEW3qgE/7w9
	 X5F83h65ruA5p7GjpGEsnkUAxFExYnNP/c6n8bwzvvQ9V+VNxBvJ+ZGVwWnYLIOOmr
	 +wFTJLeE2wF6rwLvzr8SC/oIXm9tcAqAlQ6pOCXAc19stZZxeSE8dquPfohwR/pM5R
	 gOrelNh6AGEdCx8CLmUWnZQV2KZeQxCBzlRqJNrzSZ0KTBWlYf0iMkAetq16JpklfD
	 e1gGntoL5xhP/uMcIcl3uruo1hpd7Wa370U5XzlEfGrNPk7JxePyz3U252VYlEi0P6
	 XdfqJd1BV6b7g==
Date: Wed, 30 Dec 2026 11:38:42 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Jan-Benedict Glaw <jbglaw@lug-owl.de>
Cc: Nicolas Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: Keep GCC from turning sprintf() into
 __gcc_ltoa()/__gcc_ultoa() calls
Message-ID: <20261230183842.GA478759@ax162>
References: <20261230151118.2760551-1-jbglaw@lug-owl.de>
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
In-Reply-To: <20261230151118.2760551-1-jbglaw@lug-owl.de>

Hi Jan-Benedict,

On Wed, Dec 30, 2026 at 03:11:18PM +0000, Jan-Benedict Glaw wrote:
> Recent GCC 17 snapshots fold sprintf() calls with simple format strings into
> simpler statements. For %d, %i and %u directives with a value not known at
> compile time, this emits calls to __gcc_ltoa() or __gcc_ultoa(). These are new
> helper functions in libgcc.
...
> GCC has a parameter to disable just the libgcc calls, so use that if the
> compiler knows about it. Other sprintf() optimizations are kept.
> 
> Signed-off-by: Jan-Benedict Glaw <jbglaw@lug-owl.de>
> ---
>  Makefile | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Makefile b/Makefile
> index baad182c6ce1..5df861e543ba 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1182,6 +1182,12 @@ endif
>  # Ensure compilers do not transform certain loops into calls to wcslen()
>  KBUILD_CFLAGS += -fno-builtin-wcslen
>  
> +# Ensure GCC does not transform sprintf() into calls to __gcc_ltoa() and
> +# __gcc_ultoa(), which are in libgcc and thus not available to the kernel
> +ifdef CONFIG_CC_IS_GCC
> +KBUILD_CFLAGS += $(call cc-option,--param=sprintf-fold-ltoa=0)
> +endif

This is an internal GCC option, which we should not rely on. This is
currently being discussed on the GCC side:

https://gcc.gnu.org/PR129703
https://inbox.sourceware.org/gcc-patches/ay1EXRkB79851sdq@localhost.localdomain/
https://lore.kernel.org/d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org/

-- 
Cheers,
Nathan
