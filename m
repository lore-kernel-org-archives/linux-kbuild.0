Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481398;
	b=vO6Cp2AXvhcyAsedvMz/spdABDNghd5Niy/KdrGxaRJOTANsqEn/Y4DZlnMukdOC7MlT
	 zRxPOFNSvqdqpan16c51hMgBsPpXZzM4B8cbMlIEuaqtTuapEbfUJfqAjHl9FMMIRww2D
	 66qZwS3uH87uEnuM2MgHfbK3fGAsXf1RWwXBvzglcvAh+ZFmuL+OYiEKrFlYiUyE6DUSQ
	 1Pqdqw3jqqMD8qm8YxPYBJ5FFCGq2QoEDwBGjaB2GbpafBPf4xu+m3GAdBAR1t+T1ON4F
	 PIwIviUdXt+hqmsqj/prE7IJWEl40Xm6JyJ54pEAykyjqc2Pka8WgstpfA8aXc1G1Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
	b=Zzw2+i68DfUa6/KHwQH6S4CgT9W0NVdZxFziPMQ+T5Lys328egTQ0VYwInsEauHEikC9
	 1/1YsCbO/dwnsiSV2goE0M/oN+rqZXAOKlCRyhkHeztS96Hhry5YInr/lEjuP8bpp+FV+
	 jAz6Pv469mbQwnqaGBIXL1JYwyt5ENounR4+FF3Zvvi3ifUbL3a4Iql1h1+dO9FZBFIDE
	 S9+MipIlA4Y1OWe679HKqFJwYTFLMMhVsxsB86xaO8u28EEusWN5ZoL4zSc/pJ5NM9o5i
	 msPe6oPGHoCHwFEGgCoJ9Uj/E7H1EcTvSyoN7CC7+x408TIASHUsRIvRt10eysJm77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LmhsYef3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83812606A32F
	for <linux-kbuild@vger.kernel.org>; Sat,  5 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83812606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LmhsYef3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso1395662f8f.1
        for <linux-kbuild@vger.kernel.org>; Sat, 05 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796481396; x=1797086196; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
        b=LmhsYef3fXmGQpYjvnt3T3e3REiWcfsZR1gmLCfCmC2jPLHOHA5n0pgVc+Ub7k1IaP
         K8Ka8K7KSz+9mreYRh9HNjdLMUvRxbh1/LNrB5nYRj1IuktTZkN2zgwpIMpFXlY3qrcP
         PpnDX4ZqS+FJfEY8r177hvD6daOqqfv2uNPWKjQd1rjkS0bnF9VI4219Nv2Xx3/KDxNK
         o8T5iyCrBanvkdwcamDJUFzLNo5maKYKJRtU+FMUSJFvuDVtFteJpsbY02zrDxthX0ie
         WT2L7+rAYgUTvcb8KQQynkwlq6zwnj8Mc3QyLaMvjCw60bMf9Ijk1W9Fv3nYRQyuu56y
         91KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481396; x=1797086196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
        b=2ukyZxiyNMv02zKB3ddDSfRW87YhHtwcag5JtkcPPnsPdm74QTh0MBmEKP25v+OPUJ
         JRkxk5RJ52NkDbJJdT7R6gdc0JebDAxuDJXDit3itl4whkFrJUal7Cw0Gjj80FFbMlmW
         HLC9UBmEd4kD6KULTeq+WDxDrCAWA4XYfg1/aFrWudcDf+ojNnOvPF1lnLdZYTK0SNdQ
         dF0fiamaH30iFw0CVD2W407B9xD/0o84WkibtotBInz/CBiwH1P/5TBRAR0ti65eZeTK
         mJbV7wf/YDpXhgZsFpOCtiYwWJoqtw5cf8EyDxKDC2QutCDNf67uEc2J/pLd/6Kl+mr2
         Gqng==
X-Forwarded-Encrypted: i=1; AL+hErG7yEwXepyiDzCB2Wo44aLeaW3zb4mqahNzDHpc+SGwAVWcTxT65NjjYK/l0ip1mJZB0d4YAcgKUl1tjMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuARGzC/r0CN/w4RMd/mIUNln5Ul1guTKcCWPFAxnw3PB0Ysrx
	ZrbYhQmnjIR5AzgRzPKxRwjjBmGjL/ImdvHTwyaZMgT0WRIsh35NqvUkdl05lU53QCY=
X-Gm-Gg: AZFdTZcZthKCtSTsvHboGGGR7REx15MLjbjMfw+pTT1anR7NTrALWn9AmTsTbK8a+jw
	PBf9l7y+ApOAyEHkGtbuhYCOr5CgVI/zl012YWgm/AUT732VkbWzu2uKTV9p0gZR28SqxeYekO5
	fzq/zjKYYc2trZWQMkStnai3prLTjanE44jJrXv1umPX0hEIe0+Y+7KScAhvf1Rfni15QJ7uTtF
	tn90sxypVdpCY2UNGVuB5Yu0ufGcj2hrrhDfIuqNCtl1hMChGsnE5TFJ/+j5DlUxTpQQrab+guc
	IZmEe++kvhv3u/4WXeAgeDiKoN9uQYhrEcNU0wwEElXmwbPTlt2598hivl7itnHvEfgbIsr8y/x
	fnf1Iiuf5B+jNKFMpzcooAt413MAG5I6GYgQhLyT605eQwCC8mj+Oke19gkjreZ6DCjd8bqthpk
	RthaYaKdsQA+e1SPXqK2gAXQuBmazEWkZHgx4aQ9Aj+7rEFKlDVWJ5P6t1PJFmWDPaiBycqhdmh
	7SjJQLmGgZQQZGMBFJs6FBVXB8haPZso01TQFFuxlaBf133trEvplHm/MPSgkex9TtvkhZrugUl
	F/cSosc44HJwKBw3CWOJHRgn/F4heTD9WkpY4GjWphT+009+1SIZvgTf
X-Received: by 2002:adf:e001:0:20b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4d1e291e15emr7444778f8f.4.1796481395864;
        Sat, 05 Dec 2026 06:36:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17426821asm11167191f8f.45.2026.12.05.06.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:36:35 -0800 (PST)
Date: Sat, 5 Dec 2026 15:36:31 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Nicolas Schier <n.schier@fritz.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
	Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axQhC5QzPXYJPSnf@monoceros>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2vxsqkjdkndiazja"
Content-Disposition: inline
In-Reply-To: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>


--2vxsqkjdkndiazja
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
MIME-Version: 1.0

Hello Nicolas,

On Fri, Dec 04, 2026 at 04:59:50PM +0100, Nicolas Schier wrote:
> Use target specific temporary files in possibly concurrently run
> targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> breakage.
>=20
> A later beautification may provide a central cmd_strip macro in
> scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> here.
>=20
> Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> Reported-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> Signed-off-by: Nicolas Schier <n.schier@fritz.com>

Yes, that looks very likely to be the fix for the issue I saw. Thanks
for acting on it!

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--2vxsqkjdkndiazja
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsUIW0ACgkQj4D7WH0S
/k57tQgAhNBhx6cbU2UHNR2NnUsiQBFWdjlzfhJK6ssMyg02M/L26qOehWhOsTxB
QDHtAH1u5KBT+gziNyCTOaOlkw7OPVVGjkk0MjIVKYYXpGGPcz8HeWCBAAM1F30m
oDmeLcs41GhZWVQrw5XVZpUc486dh09I8yCCad++1rPr2a0fUgRKCPzL3Dmx+19j
H1MKPFXPoN3Iv4YjNslk6Y0glALJs+Q7XJEowrtDw3qXAI13cY5RPRW0O3/GTJig
4yR0TFACliQGDEnZ4iD/sYdlTsusANWciWTyTWtIdvRAnNRCXx/xwLWoSZoYECTd
2BC4NIr+QbzZmuHJ976ZUx5AQ52ULw==
=SsPp
-----END PGP SIGNATURE-----

--2vxsqkjdkndiazja--
