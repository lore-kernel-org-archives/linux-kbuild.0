Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366942;
	b=HJW3gfivta0R0Dil5agpw3675talJ8+tit7tDtJVxjjTohCOjRmvTVUkavRrAWSTuBcl
	 v93eZTgssjpQU0Nhk3BXla5/i8BDHb3T7w1/7tBmky63bQmxSmv1G12jD3JSEC58zMXyk
	 awQ1gY1dho7Fc5NwVEg2Du23dcu2gB5P0dhkSiCm/xrDYcVr8SE/HPsB/W73XLxU/Lv6N
	 A7dExuPvHw1JkRYMBRWMVbrfb/F5RkLT4WGYBwrIDjZkYhv5u/BsnNvNsu74zeVdRP2qK
	 0k4dZOx3MLLMzwi40FsM8cxazAKlB+Hf4abgJ0JZrApAN/HT0uRC5ncuTR/KlWAaPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366942;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mbgQ+jgA3xD4D5cRJ/X4joP1G6KCAVHxt3e3m0TDiwo=;
	b=Gcn+FSPm7TV+1DXWYPv7ktmnrtgv6iEHTspQCUVVeUqTDQh+cFMRouQ5fqjpRz0C/iU2
	 2eE5/Ah7TpotPC6Ofnz/3ADe2+YtWbI5J2n5QmPYbDJ/6hRmhIOOCW0sJjhmGSXiLrDPo
	 WJUX8nrQkaV0xQIB3a68EFH9wFo4NKwPOZ5ZXJLkyVRVppDYT2CTbiy2QCbaqZ8S4xgaM
	 GQpln8hAXjvxqZ7q2H+ruWVKyemY0Nih50FoqOAVQMa+wjGlpOfTWNyP0hRXb5bPr9PRJ
	 7iA82ErdrMYo0ZZvekhKdxPeydZB6bub8wJ7cLMKH88w/pD2wyY9sWLnX7U8zkR6HIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="p53J/16R";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HA9PxGES;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53582606A329;
	Tue, 15 Dec 2026 20:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53582606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=p53J/16R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HA9PxGES
Date: Tue, 15 Dec 2026 21:35:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797366940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mbgQ+jgA3xD4D5cRJ/X4joP1G6KCAVHxt3e3m0TDiwo=;
	b=p53J/16RzQpcT/HGy2UNFWaY7IqUkM1jEeckbTjEM02rzYWm3Rt3lHbuEjp2mBCM/0G18T
	pEuEdD2urdFc1Iunqzds+k9cKmC/Ty0/WSu9IzWmFkmxCDOTGvWGwtT16OGdITFboF6cob
	4fOtoJMMwCMO1RRDEQpou3bO1+LysyliH/hl/3i7bZklvgu2DhyxLO3RbB4VuHQr8lFPxP
	Lw0L1b1Mkepot83fEjQu92kgp8PwDk4plIrGiapFBAel2gMGTpH7yVBCUFn5Kzja4Kh1S3
	E+msj9npGK9S4uQzrB9r17K70vZ0V5+IKRloLtVaaGFmx+cUn3qleNwt71N94g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797366940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mbgQ+jgA3xD4D5cRJ/X4joP1G6KCAVHxt3e3m0TDiwo=;
	b=HA9PxGESvdTjNBTm8lspEkuIJxTDwxO8vb+3qQz5TKsozomN5//Pk6O48MBE583jN46JXT
	/GS8l4mRfkKFBZAQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: "Ahmed S. Darwish" <darwi@linutronix.de>
Cc: sashiko-reviews@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/11] kconfig-audit: Split policy schema for
 component reuse
Message-ID: <20261215203539.QQF9FZYL@linutronix.de>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-6-darwi@linutronix.de>
 <sashiko-outbox-250777@kernel.org>
 <ayGi80k39ghtnqxV@lx-t490>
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
In-Reply-To: <ayGi80k39ghtnqxV@lx-t490>

On 2026-12-15 21:28:35 [+0100], Ahmed S. Darwish wrote:
> > [Severity: Low]
> > Will jsonschema.RefResolver and the resolver= argument emit deprecation
> > warnings on jsonschema >= 4.18.0?
> >
> 
> Duh, jsonschema 3 has different APIs from jsonscheme 4 here :(
> 
> Debian Bullseye and the like ships jsonschema 3, while newer distros ship
> jsonschema 4.  I'm researching a clean solution.

Bullseye is OldOldStable. Unsupported archived release. A clean
solution would be the 4+ API?
	https://www.debian.org/releases/
	https://tracker.debian.org/pkg/python-jsonschema

> Thanks,
> Ahmed

Sebastian
