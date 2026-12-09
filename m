Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830180;
	b=zIVRs5e+SNYK2l3Enbfvqyat74JG175DR2pyCrLa6CPbcCUak/Z7C11F84Ouuzn9wJgN
	 Cgft1SAsBdvyvMP08XebelmrgZB2No95sn+IDQ11LCudn4S/6hN+b01y27VD1C9INe2bd
	 VMaPZuc800jb0vJK698cK0XoVFyp/FJq57id3OPe0kcorYsjL4ufaxOyUpmS3OouOA+YS
	 NacZFYPTRP4JcFHUQCef/7Ap2KlA5QbvFPUTU8Y2jz23ZuEIRJMtsQoGQbefyZGrG2DlU
	 8UUCZ71SbxaC3a3LxIe6PHWh9czT6e0MsiNyYy9KFQWJQleogzYPGVdKGkgXWE4m0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fS7VceNYPyhHrO3BHXzwyh1Z5HDgle0R5UwXe7k30Q8=;
	b=H+HJa4Qxh/DyTFsJpy9qE/Y5ixIcYtAc4Ab0L6QdXQ5Ou+FMxFiNa4ufo7rJczG2z7LY
	 BGNlNgCGLdarDoFGnYjlnPPB1ZVLrAAySPWeDVWCQ1oMyxzEpzkVsn1OL15UAfDlLAOyW
	 EmW5MrS1Qnu+QHDJ4kl8RHZtIiekVCy8q/2GsN+HzrunW14wTQ4dvk4O9yH1ow+m9tUuw
	 wc2vPeRiuRCBaRGA39AyaxXEBxiTuNXN9rXimJozhdfc9dnW6mbwIooMx1MDaC6nhmryM
	 Rl0Ksx33FRRWuhFctqWpRd4dlmJ3/nbJgvotSGtwZAcneoz+tPoU6NwLi4FbDHee2uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHezUPCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B9208606A695;
	Wed,  9 Dec 2026 15:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHezUPCQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E92991F0092B;
	Wed,  9 Dec 2026 15:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830180;
	bh=fS7VceNYPyhHrO3BHXzwyh1Z5HDgle0R5UwXe7k30Q8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aHezUPCQDqMblvAQ7mQmfLcjYzHkbSrqGRQsDNjJdeV+fwkO+5QtedlWzwwndMPJq
	 HZPrtUp5WXHCEZBplUoX7NLCU+pb+rpNouFQjK1tfmsy5caD1fZ8f27IV5za0b/IUK
	 Kwio95H8l992FW5ubh/nsRCMHhIEBvti6uzahd/s4SsHf1Ziz56JZE9XloQw34ZF/k
	 kagaYKWjOi3z5UiHPNtj0f2V4JYsK0zlUSRzY5PhUGchK4pieVBfgNxfRIFYtp+/9v
	 YzbrsSqj/O0dx2xAuHgWEoSbWgDInAH/3kc5GLM2+fZAFvxkOqwWj8kcg6xUs4q0np
	 G7DATIHRdNnjQ==
Date: Wed, 9 Dec 2026 16:28:57 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Greg KH <greg@kroah.com>,
	KBuild Mailing List <linux-kbuild@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Subject: Re: linux-next: manual merge of the tty tree with the kbuild tree
Message-ID: <axlzuedvauGugYsh@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Mark Brown <broonie@kernel.org>, Greg KH <greg@kroah.com>,
	KBuild Mailing List <linux-kbuild@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
References: <axlwpcOWZ7Hc0CUL@sirena.org.uk>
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
In-Reply-To: <axlwpcOWZ7Hc0CUL@sirena.org.uk>

On Wed, Dec 09, 2026 at 03:15:49PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the tty tree got a conflict in:
> 
>   scripts/mod/devicetable-offsets.c
> 
> between commit:
> 
>   3727d0f61858b ("devicetable-offsets: Include the needed device-id headers instead of the catch-all")
> 
> from the kbuild tree and commit:
> 
>   011c25a116568 ("devicetable-offsets: Include the needed device-id headers instead of the catch-all")
> 
> from the tty tree.

I'm sorry, that's my fault: I forgot to rebase the kbuild-next-unstable
branch onto the tag I provided for inclusion into the tty tree
yesterday.

Fixed now.

Kind regards,
Nicolas
