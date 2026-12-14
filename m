Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276806;
	b=KvNQxc96gJCjDmVMrbPl7FxYKmh/g4bC1h8O/uiB5kZ6GrUbyZfy/uXN3JJVT9rmM31z
	 zy/+Ei8NBl3n72oTFKtsnV3iUfiL8zi/kbfQ15gMtsQVo1SK4BLony0l/VgOtlLU320Xs
	 nEF7C/pKFIPj1tua/o1aLGrwNBGvPRc3bjRzsuwlhAHPx7q4YQ9QzOaep/bIsacDfWEpr
	 2lW+pi5sVab+zfFKdFwRvUiCuOd2IexXB21BEut75VSSwRQhz1wdji/6uyH9bwSBu7BQP
	 ZcdZQHpfFEAVMvU1RvSzB2RLUK16+CP9SdiWWlhD2DoKx3NGEYLOgaNIUclMbTt2pQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276806;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=x0e0ismnIYKEkDZz5W5N8yb+vEYwPxdfT1i0/YjaJFw=;
	b=jHLjTD/IfNQTSfzyJ2XJwt3efstLHjMjkInft/izPafZWCrj7IXhW5e1cgxwF0I511xW
	 wuUFt8DADuwk+cHKEyyGc1MRdI9PqvjgpdBleNDVNVKCHuaHnONFHvMHIvdHLARqNaq+6
	 7fHIlIPRfoCh9kWRx/qtaC9SoG9LbWoVQvCSeIPnaM5ko6xOYogFLVo+tqMsZq8cTVG+q
	 QctZ2qvgCQpjMeKz510pn2cB+m1TenLzfFTGF2klNlarX31ra5bU7hBlueEntWHfkOCvB
	 1reYZsDT8gf8phmOOjKfctlpwmnQZJV6IBexJq3UMcEeFMaNluKUvGZ9Gza4GltuKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=fi2FOblf;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77DD606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 19:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=fi2FOblf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797276803;
	bh=/5n64oux5mB7eDtTDPZ9cUdyv6pRF57eWQMmyvqIexQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fi2FOblfrOdLcLou+GXmLvBZojuxoSITNBNuRb4lr3mGmHGvBrusmtMa7HJ6hHYTX
	 xBZAEn9Qg+11rBxF7R/HJld1MUY1fO05LErYgPnKH3mBBK/L7Jsz8by7rj3ILB6DSr
	 8mDvEEm+4dMKjIZwn9N3hFdzWPiOB42jT3YtiQdk=
Date: Mon, 14 Dec 2026 20:33:22 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Jani Nikula <jani.nikula@intel.com>
Cc: linux-kbuild@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Subject: Re: [PATCH] kbuild: use -Werror unconditionally in the headercheck
 static analyzer target
Message-ID: <869cf6ae-83aa-4889-ba9b-4d20b5a345eb@message-id.t-8ch.de>
References: <20261214191450.1456655-1-jani.nikula@intel.com>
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
In-Reply-To: <20261214191450.1456655-1-jani.nikula@intel.com>

On 2026-12-14 21:14:50+0200, Jani Nikula wrote:
> Don't let the dependency tracking hide warnings for repeated runs in the
> headercheck target. Use -Werror unconditionally for both the compiler
> and kernel-doc to not generate the .header-check file if there are
> warnings. Otherwise, you'd have to modify the header or remove the
> .header-check file to reproduce the warnings on repeated runs. This is a
> static analyzer target, not part of the build.

Maybe mention that the kbuild-integrated UAPI header tests also use
-Werror unconditionally.

> Fixes: 26d665bef44f ("kbuild: add header check facility as a manually run static analyzer")
> Cc: Nathan Chancellor <nathan@kernel.org>
> Cc: Nicolas Schier <nsc@kernel.org>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

> ---
>  scripts/Makefile.build | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/scripts/Makefile.build b/scripts/Makefile.build
> index 6127feb970c6..6526b60b8d78 100644
> --- a/scripts/Makefile.build
> +++ b/scripts/Makefile.build
> @@ -314,14 +314,16 @@ $(obj)/%.lst: $(obj)/%.c FORCE
>  # This is for 'make HEADER_CHECK=(headers|dirs) headercheck'. Not to be confused
>  # with CONFIG_UAPI_HEADER_TEST.
>  #
> +# Use -Werror unconditionally to keep producing warnings for repeated runs. This
> +# is a static analyzer step, not part of the build.
> +#

I don't think this comment is necessary.

>  # Please do *not* plug %.header-check into any configurable targets, unless you
>  # also figure out a way to completely hide the %.header-check artefacts.
>  
>  quiet_cmd_header_check = HDRCHK  $(patsubst %.header-check,%.h,$@)
>        cmd_header_check = \
> -		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<; \
> -		PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(KDOCFLAGS) \
> -			$(if $(findstring e, $(KBUILD_EXTRA_WARN))$(CONFIG_WERROR),-Werror) $<; \
> +		$(CC) $(c_flags) -Werror -fsyntax-only -x c /dev/null -include $< -include $<; \
> +		PYTHONDONTWRITEBYTECODE=1 $(PYTHON3) $(KERNELDOC) -none $(KDOCFLAGS) -Werror $<; \

PYTHONDONTWRITEBYTECODE should really be set globally in the toplevel Makefile.

>  		touch $@
>  
>  $(obj)/%.header-check: $(obj)/%.h FORCE
