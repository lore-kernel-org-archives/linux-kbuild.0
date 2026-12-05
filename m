Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473852;
	b=sO91xhl8xhmZCYim3NR6HVJezO5uSdbKpqZAgbShWZEudAwUOudPZME8nX3AOtLDakd7
	 BFmrhcCACZ3Z10QFwCMho7Vgc26NtL3dYEi04jhdACMADNnmnYabHgdwCxX94nIAfyj+B
	 Wtjax2i9GgKXWzp9ykTSaQKEB4g2OvFQ/8U+KFzMOEyW6b9bExvB8J6MSXOAEAn9ApPM3
	 KwI/37Vkxe/Ey0tJLeNjDhMpxfpdeAmIXjOemTW3nu/cYCdZFMU5knlgrlpS+e39G++p3
	 ijNs5aewZtn2aSFZSX67gCJjfv0CplVvl0qSBMqmQR6lZJXq8cC4B2Is9YUxxX5U0vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473852;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=z1abFEGKZ2YdfS3R2Af+VAvrfFvQFTY2g/nCJfb/1h8=;
	b=X9rzv+snG8937J2bK9c01bqN268Icta9DTurK4o+GJRMzLiQiKk1Q6MYzUBwxYBNhgEp
	 3PD4BuT56fh7tq0XFltvfptsYtzxd8TY9ywLcDkIugnDymIUlX6YvyJ4RYs0CjMguzgPY
	 wZJFe144Qck2SfioLO6Zu0ctt8UyCtoMOkBBILer/nQ6pSUxdEXh4HSUXmsvxSlLQhL4S
	 n+vFataF9Sy80Y/0mguW/v/MYqyUQUlnwDGTH9/d43G6DTaM37cWPLOXT0VINITZPx9ei
	 JVKP4mWQ+c4ZEGxzeIzA3BOucpDKe9rIK6CJEus2heR8Q1CxTRWhSoTBJ/Znist0bIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mVmz8UJR;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522C2606A32F;
	Sat,  5 Dec 2026 12:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mVmz8UJR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796473849;
	bh=piPsVo7NAYdmlalCX3Uk3uEdHEbIu3IBi6/Kl7QRAIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mVmz8UJRLu7bPW9Jg/7Pw+Kq0VxreoPlE8btEJaPZ1K8sQDP96q3jXbpL8peBC3N8
	 Zsr6ZHX+uYq6LEf1rbHszViGjoeoBw5akzSgX1Y8zatdxjegBCDNsk83CcspPhM0Ji
	 x4hwhZ1NXrg4Fth0r+etV/PHRk0Cyw4iI2pYmc00=
Date: Sat, 5 Dec 2026 13:30:49 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Nicolas Schier <n.schier@fritz.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
	Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <61b5f5ed-1b37-49f5-86c6-d6365939459c@message-id.t-8ch.de>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>

On 2026-12-04 16:59:50+0100, Nicolas Schier wrote:
> Use target specific temporary files in possibly concurrently run
> targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> breakage.
> 
> A later beautification may provide a central cmd_strip macro in
> scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> here.
> 
> Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> Reported-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> Signed-off-by: Nicolas Schier <n.schier@fritz.com>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

> ---
>  arch/m68k/Makefile | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)

(...)
