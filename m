Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830183;
	b=iokYiynucybgWXE5QGo3QcsdEAS9Jcv12G/FrdhLam/Zkj8SBomQ2m+6ZOsWKIttI5xD
	 RcE1GSu2Sdd30Hv0zJUZRhXOsDhK6RvSVengew2OqexIQTDsRed0UR2xKG/rG9t6nDgKS
	 NOwE1X0C+4noqoE7hQoirkkxBJHUm+fHQy0yZyEAJoCGgtrg/bHXECJDG2mNHsV1iuKN6
	 cVWH3bFQ8WR1AELXxGgymGQC+UK+a6CfdY2lmeoItJnnyuCrI1x/xQdFnyDfkjVdLiGqM
	 HiTxCFhiC5xaGu0qCOBXpdZJ3cc7G4QQYKaveOdEBk/E4I01C/WKK3j2HW/H8VRI/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830183;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ntyybj1a3zUhLxgtfdYLGH5xOckQnq+OFiPSXKhGKa0=;
	b=pkVtknNeu4kKKtOw5T+tSxuFwAblQFFQZx2gzN00qBIeBzOZW7JxQeuxRZ6FNioRuS4Z
	 0kRx0u6fgPfDoOePjJie1kAcZkXKjH9UqK88Lj43TgfcDIE9D1XDSDQCsk79QGiQs43Ws
	 89KPICZxaJ9WVGeniSPAP7Wo4AICjHdoRzjxbSWYH4RLu4EKoYjEgB4NV7Q5JxvlTN2kB
	 Go9RRGSgXNZCNQRfFd3K4ni+AZCDX1fKmdcltSdh8GGaJ/aHmnCU0G5+nK/77p/5U8PLo
	 KEczhX7gt909Wl5lHDYlERe9kasDl1bwY8w12UA577MgCE9Hz7YKP/gY18PnEWgs94A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEC+cp4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E69AA606A6A8;
	Wed,  9 Dec 2026 15:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEC+cp4z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4368A1F0092B;
	Wed,  9 Dec 2026 15:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830182;
	bh=ntyybj1a3zUhLxgtfdYLGH5xOckQnq+OFiPSXKhGKa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EEC+cp4zi1tBU7nowAFZzXqYuBACqxZxfM0N2e0UjhA4y3SAskCzSfW5812oQFrF3
	 RJyf/qqHPMWmE+DA2FshZxvA4yfHK6op3eyoC9Y0LWgXE5iQIQb6umw+7TjMPZL9d9
	 kjJUMZi/99kx97O0zGnKbIfedzKURA/SQy+BwsyZu21yxZUmBMit9nICLP0LlYxAGy
	 wczx76C5iq2NbOdDJu+xMwYs3dQZGr/DnKLCZUsZRFDFD12Mm7YCw+lH08wERcmnOu
	 YsfZqLtjfFvmK31BTI9N5+ragux17I+5rGO39gZ1CSapGu21lt0LM2wkzkNeOg+es+
	 Oy7GIelxDwePg==
Date: Wed, 9 Dec 2026 16:29:32 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Greg KH <greg@kroah.com>,
	KBuild Mailing List <linux-kbuild@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Subject: Re: linux-next: manual merge of the tty tree with the kbuild tree
Message-ID: <axlz3Ge2bADxir2W@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Mark Brown <broonie@kernel.org>, Greg KH <greg@kroah.com>,
	KBuild Mailing List <linux-kbuild@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
References: <axlxVUDpyCN_Akof@sirena.org.uk>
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
In-Reply-To: <axlxVUDpyCN_Akof@sirena.org.uk>

On Wed, Dec 09, 2026 at 03:18:45PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the tty tree got a conflict in:
> 
>   scripts/mod/file2alias.c
> 
> between commit:
> 
>   1030e26939a1f ("file2alias: Include the needed device-id headers instead of the catch-all")
> 
> from the kbuild tree and commit:
> 
>   89e9e9d94b9d5 ("file2alias: Include the needed device-id headers instead of the catch-all")
> 
> from the tty tree.

same as for https://lore.kernel.org/r/axlwpcOWZ7Hc0CUL@sirena.org.uk :

I'm sorry, that's my fault: I forgot to rebase the kbuild-next-unstable
branch onto the tag I provided for inclusion into the tty tree
yesterday.

Fixed now.

Kind regards,
Nicolas
