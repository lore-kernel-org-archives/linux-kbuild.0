Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797549892;
	b=OrzbJiKgw6XBIAeTFgBqe16uwIVA1LiWDN9wMq0t17TXJvvunfMrVZtAKbL0V2NbgD9p
	 seK91tDAmRMvMVi1EY020Gdr3n3uORZSzrhgstygZn8QG9EpvcPnrg/CB/u/pCpL5crel
	 3aOl0bx1fqk1Z4o1DEx1S2K4euKXUvn3Mt7PjMRtscP5F2Si1NmrPPauY8HevsmEEC2nz
	 cbWQJgcG97bd4QgYHUBAfbZJNrPevB51rMgp1guphDgO/erZXGyAMbXLMCah2SUDX5i2r
	 rk310r335xc0OXMcL3f68RDWs6WZeQyX7pZ+LjqQb1xInsap2G3+o2sR2bh/L3VdYPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
	b=Ukxiuve64QQFBF+jZYXdaKwW5bDdK1eQgFipW6L43/FEVpImPFsKmxnNC5YzFyB9GeDq
	 QANe9q+QKTVqdxUEtqDImy48QDBoqcRVfAF6p/mw2oSJ6tqQCFwYPADsYiRuq2utIljmY
	 c+v5cDD1I5QRhMAcsPfxOGmRDan+hZizcMi8gNHxvhcLDJ+D+p+GSN7rRJlmt+69MdLMd
	 YLCWbpTNPMSQeBaigDfw/axGggv0jWYoR/9qpsw70uVcNXnq1rmqhksmB5b8JkXGg/y4E
	 RKhr71aT7HsbNQfr+72Cum/BVTKR9uNSeOp7zj4twVG3qIyQuVNKL0uDs0+qBXu8CDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gto4tkPk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9AA606A31D
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 23:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gto4tkPk
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so38936f8f.0
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 15:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797549890; cv=none;
        d=google.com; s=arc-20260327;
        b=Rmcdjb+i2KBjHysCs0YjgSmPVzlspnrbT78IJuRiLrFgefq9VYOS3XMwnme5JtRT/0
         Eqe4SYdg6nNPgWTh1yR8s7q6lxT+KeYuLubLEXn0ttXVIv6rqg2co65lhM9iDE616NQY
         mTwzbsErd8dtYMmc43ZPSjmqdASSVx0dolT0zjVoa5BhKfo/tFBlT01OLI7EyMeTr61p
         GXou6VyuwlhuC9d6Z+9KWeTCQLF+2KO+RZFRyG/Q+XpnFZ3pZ9QYgl8Ohnlcw16GtvG5
         38cbSBaOjitEj5jAl8Kk3kj5dzTzCLvjzmNOxtFIxArYTkZbDo2kXabtyCsfV8tV+bmD
         QGxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
        fh=hOEWgZ7A1d6fVeN92JxaHS5I3YV4LNtmh59o/b8+rAI=;
        b=oiQ7Zx9r7OIs0Q1BFIY7Q85p6rX3XxkGaTYavsBShbPbuUj7dGkZNWUvqbw9PuBbMR
         q+7A0pD8K07VAsZ1I58rgqfa+wpF6CNRfAXQ5ngdhx4R/QC/G8+aBsmkM8vKZwz0QUpD
         RKMnyWevKUWdZljpPnoebdVKC9Rg/LGos5c4NxBmsYIrWPW3/2KQ+T60l7xh6rpJB/TH
         XTNcSpDGnIk7ANmmDdQjm4JO/+lDEG48hd8QxpVA2QeNyiO04/Or+TTNVIjav2vd4V79
         gixs+YrrsmV5fUHX+cep3n5/Yp3dAR1wrazmV9FGTpCH63XhmKWjRr1WGJ1nFXyZzowi
         V4Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797549890; x=1798154690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
        b=Gto4tkPkN9OU9HycZns0FAXMs0cuV9kV0BmMNmPTPaKWcju1ZnpNBnam0x+wPjXI+7
         18g0Abvsg5uhTmJBduL7Z0V3P7FsndNG7fVdTzhQFllWATi5IvQDBfZ70HmrWkT8FIMn
         z0TOtWw6jKdjf/AIXvYHEC+Dr6uXphzmVkxEUuJCBP7C7IukGd0AGaG34DpGBjHggfVw
         /t2ZpcwMsyWQ5fQ3lvohU6aMFTTRhF86x0CVaIUjS+7fzMiMHXYwA5xJ9ULnSoQ/ihDN
         PQ1e6CUHQdBqLAmnwKpH6xQV5Cgd0Jv6uhej7MM2Meh+gzxzkyK9sYb73uqDlm/EkmlV
         MfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549890; x=1798154690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5AWd83NXl1YKzf3e3RaoXdOdVHuFRrBN9M8oA+TDTyo=;
        b=pB1fQQLfbYaF4VavbM1Z9V03Mbcx3g9roaNoGRWD+n1M3aYJLh3cl/lrQxtHsQnP2l
         5e53M5lc63aOo1Hw7WTCejOIEeATL93wU7Qle6jTU/TldIbkLW++MgbU7+izAS5GDq4O
         w4EvAiO/MtMcW1r8cxUQnHZodBdcKDwNlg/OFaK4c2AOxUukGS6jdy/AnrAtOwsh6jdb
         scov3o6awMv56J3iUzlpR5XW7pofbAPULXguL2hv9GWxOwgWzR92hmyP+/U4jRiy8jgX
         4GbRF/ONmdmNaptOLalFgE6YV6DWrBmxq9owhXiWbFNhh5pQoWKqdfsqnuKsGpqVHFXE
         /BnQ==
X-Forwarded-Encrypted: i=1; AL+hErFWbHo72bpA2CU5rxOfsZCDNSWk4x6GYreS9dJICk8KAfVH8t54V4y+eHHwVGC+L+fthRurwpE6r55lQgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEApfI2GTru7gcxdB1wmLicg94ZMKoDi8WPjmL63GqTgZGXvloS
	QC28zf+dcHmeGV2jNqedEwGbLK4hWvjCWTwM/0cily+tPips3b+iyrk9Ocw+i8bs7M6timlwidM
	rSwAB8lfnt1lfIYqWB4zKjsluBkJR4+52HsZxEGvS
X-Gm-Gg: AZFdTZcTvorqH9ePeobb/h3xLszHmzkT/ufUBdWJ3ZVS8sEkJs9T8PIPzSZ3RHkjynL
	hWE7i1c0EAGqfqLqXT5DsQZrl0X7YQrsUvmn021ITNMCGqGiUVLEYNJ262ZqCJIRQpeA7WmsBCN
	r0lQjKg/bLKLWeaEAHGusNBuyODWpqmTQ2nxJy/fmwFsEMEWsiXJLC9hDf4aQGaxYbVdRY82z8D
	f2A8jut54D1qCbnmiGhJXfeTiO3OXxr0/FVf4jPvrBwwJG6o2NziCP8SFsM31BKN6+yMNMm4dzf
	FZ3HzIO+AiY4EL3duzQpLmi0cdmdC/P//5q2x/ia5mf9FS6cw7JCBJCLbelgUdyr+KL4vy+bQaY
	9kmU6U1qXIoEsPFQsmx43jwJ1aTxUYRkSrzEYDlXYFir6ya2qTWC29+DVMdNRS3GBIobctwdLf8
	YYrcYy/VEWD9m2w43IjofVqpLaE/pyO+n8MGybMvrBEP41Sl4N9AZA8Y2HTQevdY2syy8csngt6
	EWTVqAd5Io/gny4db1sOeNFHEjglDol7ymkTMIDKH8WWtDiDrt9hPwMFpc=
X-Received: by 2002:adf:ef8f:0:b0:4e1:419c:c1c0 with SMTP id
 ffacd0b85a97d-4ec1e2380fcmr4872899f8f.22.1797549889530; Thu, 17 Dec 2026
 15:24:49 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230228.579036-1-yabinc@google.com> <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
In-Reply-To: <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 17 Dec 2026 15:24:37 -0800
X-Gm-Features: Aa3M54oLMbiVxW0kuqx9FOXQylGczUeXLdHK30ElWB_7M_Ilv1rUoR61PHdg4Kg
Message-ID: <CAKwvOdncdyVCtObxgSLr9wgr4pec6Zv1TskTmC5ecUicc_QvpA@mail.gmail.com>
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
To: Rong Xu <xur@google.com>
Cc: Yabin Cui <yabinc@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:08=E2=80=AFPM Rong Xu <xur@google.com> wrote:
>
> On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Yabin Cui <yabinc@google.com> wrot=
e:
> >
> >
> > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel bu=
ild")
>
> Do we need this? This is a size optimization rather a bug fix.

If you want it picked up by the stable maintainers (we do) via their
automation, then this is the correct way to do it. It's nothing
personal, and not a critique or issue in the cited commit.

--=20
Thanks,
~Nick Desaulniers
