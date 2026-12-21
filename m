Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797881107;
	b=IosN5E2PWv+M7AS9VkBGDLudM0rlgns30usJoS0occ+7Fqx0TUYqvQH2pEt+bZ1mDFjd
	 hJ1mervhj/Wz8vxJPKHAaMGDnKtxAq+YUVhTeDCwxaLz9Z9iyBKzyb3ECKlCEvSkk7N2z
	 dhO9RASM5SZYnufsi6HNP0HNYNp587eDC3UbFHQ2yMfK4X5Vzk2EbfLBqexQQGwY2YoSx
	 sNy/Ake2e05C/0v5c1Xhlknts3edal9QrMrtj2D1CkS6Av5EjSZpJd+hboZj0Rv345pb2
	 P3LCbNrj/a9qfi24wGZze9PWU5IYj9ogv+1htZsfCF8n24Zt67206aUuO0+vCGGA5cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
	b=K0rygRfz7S9v+4wj0RA7TH7yh/G2zM1aXd1vzPS32vkPcWIyKecsOSly0kJv7JHmVSW1
	 YP/7Tb7NI/vGq6baxS6I6n3ubGOwHMfxR3xkbOR0e91oYJcHpR5MzG9JUQpWz7xILAHmk
	 scfry0x2SB0oNFlH2aS1lL3qpd8KCR55An2+Yau87rWh2g/7Bjw2Cic6xitF7+rHMMme7
	 vx+f5wsLx54mWSyvlRwHYn+mLG834z4iWRUbvKfy/2rENysltlQ3tK0LFJLTr0s38SUjQ
	 kdu0XMb4kAUDpMNyW2J8VJzvCi54F8q7gx9uLPTs5Nj/A0TpfMBkOHzvGacF10bGCzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9SZ0m5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A5E606A31A
	for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 19:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9SZ0m5F
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c59b602888cso17002666b.2
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 11:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797881106; cv=none;
        d=google.com; s=arc-20260327;
        b=N9KFKi2LWnZvvF05yYBPL56FTaxKA4oS5tzAV1yXEmPQOA/F3bSrC11/0Mpmq2zvUs
         Kw817k0szm2rKmJh76IDmrhnESU/uRXKbSOaMAjbFYLLwLvvUuiis0nRVOkacJVZAA9Q
         AWo72kY5eoXsCT273SEO/ElQAg9FCNNZ6GtR4D41Ovj22vvS7Ab8NjCYqmnfIUJgI5Ll
         //Yc96xUkQs3gEKUw4zU3JmrBPvgWpu7YHzlKafLsvHOgjjh/V2rPewydokRxVfNTuZg
         bHwb9NXSbxPh1Nzs8p/GjS9UfvFD2EHKx0dfCBWAEfHhnX1GXUs4ctmutYrjmzMfr7BH
         wEoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
        fh=AZzufOV1V2vvupiMVvH9iqvmJV93QKizb7V82VAI5bc=;
        b=TBltYtf3jvgsuRde35hPOCfH39J/sh0QW14wDzelBRov39YihcYHtWE6+k43vv0y33
         nmmR4agQLZ7cuLIc8PV2ckroDtqX4Yn/smufjWOvzvE/+9zcl6vNsIHvMfta08oy3Ysm
         tcwPmrc6runz4eR4U19GmBz36y4e1eMiwQ4d7y9mVzAVOQm2hbfl3XTFJhC9d1vfTNaQ
         TPdwL8noCNNmEXGpia+I+u82hQ+0roqb9witVa0nW7Yy43n68fiRLUwkT2qXZLiPJf1p
         LH36s8bMea/Z43n6d5CSHCOFYplxnGvetmB1cKKIUU42DVDb2Lgm3JApeMXJQ91Mk35V
         7z0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881106; x=1798485906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
        b=W9SZ0m5F4fcym5dQZgpeHdbKcCR4NJXMaUKelIw4UxlmhJ3r5FsrI629wB7MY9svDj
         kY6FwDqpqIjdS4YUu7kDDm4lz+kLpVHJIY2sSse2vXllVgnn+yqviB8yy642Dm+LFb22
         on0L1KdJ86YzPdmiPt3hfWEwQzbcEkPUbJyimgPVBJ5xQ32Fgaa29tAcD01vlYbbhU7K
         1CldI62cjvYmZChM8i514FXTGRy8fSmrmtn5zJWXK+bRVoJlHMT0spQt1f8BclZbxjq4
         +gm8tr1qDxNmJ7yFna4aWfYeUFmG4GQ5RpOyFOb1gf3lXREhuyFqBDZD6tON58XvFMTQ
         2npg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881106; x=1798485906;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POB64bn1ardzdOY2Isne96lvLwANJfRPTaaAJRuR3M8=;
        b=cFIpUp13VQsHZD9XWkYDv4yGkdfeFUA0sdtnBE8pd0qYS9gEC6ruS/q+XrQoLRnyNG
         QHIuee+Xpe4kN4r1mqgy5jDF8P3Qs6RlAVuabpgHsH0aGGWKoIZ5krD/vayZjQ6bXtP/
         Mu/Wx+Nt9VJ2CduFzuzxvx2vZT8Ej4wlpIYB0NtwHMzozJpPu8MK37Fu47AecklNO1qa
         DiV7TOaMDM8BG2u+Rv+W8e/qBQUr4pG1UftBqRd7EVzlXOaM6EUQxfrKItDJBb6nXj3T
         e2zDjwKmz4YOlj8JOpBq0b96TilQqSw4ecmX6Aga81wwWLynKy4R3gMDovumHqMogLrU
         ZXSw==
X-Forwarded-Encrypted: i=1; AL+hErFYMn6EzXoL7bLEAkjOpFBUUJByw4jykdFTOvtexBN7S7TjlkVMZMlhlezmWokChn6VyShjRP6ZaGzKVfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMGynKQv0MwO+yGPI8NoBDojpkfawPjzTikkh+1y2nd9mjTRLv
	XrNL1EI0pLLAeIQKg+GvMo6mtZFhBmmHGztIk5Ho3tWBpakrzvuYtzT0gM8R9UNfT+RHEMy64/L
	EYeiLUqSKMjRwPGMG6ShjtVNgTNWBNWc=
X-Gm-Gg: AZFdTZc5Owp6kTh/XPGtPGgyazhzlWu97UH6TwVe4J0iWQjsi+ar7zfaliwOJJ0LFsa
	f0wHJmawb677Gwjj2CFd7aiObqlAKVsTfNvTMcxPDUcniM/UgJ9M0TdP3B1MBu/Mi0pHx/DUgEB
	F40B5EL+lOK6UYQ7GnYtje6uGsmO783CLbSJ+oJbgmeNu5ePO7l1HVqVrOAUPKtlMUo0+jVQg2h
	p8u9vYLiauEp3bdgrQrRThViJT0fk5bBLKc3vkTcIv9yQgOZryLPT3g229EYGCLk8Fe5YCR5Sr+
	L5ZKBB8gbDlGzjSxDcKBEzu/QS68EwHk/yr1EnWVqTnKU/IuKVez7KWzQs4eyOFth4abeHWCFeU
	U7HGHZQM43nxnlnih5QlfLHQzaznZMiKkmtySIvuCHPZtrF3UubyXZDxDJQ==
X-Received: by 2002:a17:906:478e:b0:c55:930d:ff34 with SMTP id
 a640c23a62f3a-c599c7749a8mr480593866b.44.1797881105527; Mon, 21 Dec 2026
 11:25:05 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217121527.17096-1-talelzigni24@gmail.com> <sashiko-outbox-277570@kernel.org>
In-Reply-To: <sashiko-outbox-277570@kernel.org>
From: Talel Zigni <talelzigni24@gmail.com>
Date: Mon, 21 Dec 2026 20:24:54 +0100
X-Gm-Features: Aa3M54qZEpt9I5KC0HsQL6lOqpQ2HNNmN8cNRlX6VyXuF-FwssOI3pSPt96km3c
Message-ID: <CA+J4bNNrrygx4Z_fpyXguyowOy0VBAkcZt-rBnWVxHLcuFHPJQ@mail.gmail.com>
Subject: Re: [PATCH v2] kconfig: menuconfig: add search history
To: sashiko-reviews@lists.linux.dev
Cc: nathan@kernel.org, nsc@kernel.org, julianbraha@gmail.com, 
	linux-kbuild@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ok . I will update the code and I will move existing entries to the
end of the list
Thanks


On Fri, 18 Dec 2026 at 13:16, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kconfig: search_history_add() allows non-consecutive duplicate
>   entries
> --
>
> commit e3f756f4c9499f1ff49d9bb2d7add5836982acd1
> Author: Talel Zighni <talelzigni24@gmail.com>
>
> kconfig: menuconfig: add search history
>
> This commit adds a 32-entry search history to menuconfig so users can
> cycle through previous search queries with the Up and Down arrow keys.
>
> > diff --git a/scripts/kconfig/mconf.c b/scripts/kconfig/mconf.c
> > index ebfc5bd09c1c2..a33d30d95bc93 100644
> > --- a/scripts/kconfig/mconf.c
> > +++ b/scripts/kconfig/mconf.c
>
> [ ... ]
>
> > @@ -381,6 +382,23 @@ static void show_help(struct menu *menu)
> >       str_free(&help);
> >  }
> >
> > +static void search_history_add(struct input_history *h, const char *st=
r)
> > +{
> > +     if (!str || !*str)
> > +             return;
> > +     if (h->len > 0 && strcmp(str, h->entries[(h->len)-1]) =3D=3D 0)
> > +             return;
>
> [Severity: Low]
> Should search_history_add() also check earlier entries in h->entries[]
> for duplicates, or should the commit message state that only consecutive
> duplicates are skipped?
>
> The commit message says "Empty and duplicate searched are not added",
> but this check only compares str against the most recent entry.
> Searching for foo, then bar, then foo again still appends a second copy
> of foo to the 32-entry history buffer.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217121527.17=
096-1-talelzigni24@gmail.com?part=3D1
