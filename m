Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457092;
	b=xUOk7DNcU68EbPbXMnl4DSDhrIUIcyri5qSG1Fh3XjmI0hbY+PGDpJ8TDQ4YjIwIw7xY
	 S79i/7i3sz9lnvcCeZDHHACCefd99OV9c0F9Hu7y+V6lEQ6dJ4qkbB5/HfQRSVhllpQlu
	 kI9zplhWjU2QE6OCcXyF8yK1GMp+/6rWiRsfTeHODYwohfHtQ3yswYFM65mprD9BacthK
	 +yb5fL4srYD0ZCehI9trRaXoenpVrpcA31S1IoXXNHanl1Edv1oC3Wj2U5d5Gjjc8WnVu
	 rZ6i00/f8zlzx3HFpXDyHkNyoUO2A2+52Z4Q4d70x29P69VU5/Of/oWtNpLhWmgoHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457092;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Zioe6UIfQjSWcEdOSsrPQUyRFIz6B8BYDT/jhyv1LLY=;
	b=JnXKWYDungdngeFVvV/sgh2hIUszwEgoqSfKQq8YTuEBid47iWQGMqYpXUCdBq5qHrMO
	 vhhbl1Nv7ntZPrByzJizeF85vf3i3VrhhGzdBcDNS2C9apXxFsdDqvIAbvnpa5IlEYVo4
	 m2InKSekbDqsdXqvcn3YU8Mo9TKzgt/dc6Yep2AxARMG8ehBmYeDGxm8u7HGWIwiKn0fG
	 CiG7OPmhZENN4EiBc7OQF8AHwPfT8eOGU/ILungqqlSnKM/QHfcvPXDD3HZZeQ5AmI2t5
	 /QN0Sab/DiAHdd6In9MLYalPSWSLYaDZdlo9c84AJFkN7fr4rsOtr0PnnhBU+Gt3EPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=et6XFXuG;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4435606A31D
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 21:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4435606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=et6XFXuG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797457089;
	bh=uLsljA/2Qrr4mG82Gwhx2+6yhH6puTtFRQlbFYzG9Yo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=et6XFXuGeUIFVxP1DYYQb6aUKp4pDjWUcsIxdjSrAquEoAZA/kaSO8+Nu5in6WgBP
	 OqY9W8YxsO/QgX/8lWLNI0lY0j7C0FejWEJfbNJVeNVL1uje0KLe6fJQ6Bp6/yG5gH
	 G1hgVQHsBp1Ds9DvBVQm92ypupxem6IZmHetBG68=
Date: Wed, 16 Dec 2026 22:38:08 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Sami Tolvanen <samitolvanen@google.com>, linux-kbuild@vger.kernel.org, 
	Aditya Merchant <adityamerchant08@gmail.com>
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Message-ID: <2d4f1ccc-c018-406f-94e3-5069ddd4704b@message-id.t-8ch.de>
References: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
 <CANiq72k3jce1dim638cJG88AhziLgjtk=Y9x+jfrGaSh-_cb2w@mail.gmail.com>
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
In-Reply-To: <CANiq72k3jce1dim638cJG88AhziLgjtk=Y9x+jfrGaSh-_cb2w@mail.gmail.com>

On 2026-12-16 13:44:45+0100, Miguel Ojeda wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Thomas Weißschuh <linux@weissschuh.net> wrote:
> >
> > Use '-B' instead of exporting PYTHONDONTWRITEBYTECODE=1 from Makefile
> > as it is shorter and also obvious where to place the change in Makefile.
> 
> We have `RUSTC_BOOTSTRAP=1` nearby. There wasn't a flag for that one,
> though. But it could go nearby if the env var were preferred.

That sounds like a good place. I think we will indeed have to stick to
the environment variable. (See the other thread)

> > Also this patch should go in as a fix.
> >
> > The Fixes list could probably be extended arbitrarily...
> 
> Hmm... What do you mean?

That the list is not exhaustive. There are more users of $(PYTHON3)
which do not pass PYTHONDONTWRITEBYTECODE.


Thanks,
Thomas
