Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454919;
	b=Rv37c48zf4tCw48KIJIZYX319wZpa3FAzWeQCx1k/G2lpNXsJK7THVUM+6I80b1HmDdL
	 glfNT5cBlowocCDxyqjRqX4KzAVSHsStmaDkpdndjCLIlduJ61Z9uUZCyvHUpXehYscWU
	 lOoN1EH1tmiOF6d+wiNNKPpb0RQfi1V/SnMXPJ3wQZg66ONaAuufV/tREl4PaUzpsj7h6
	 b/LnuYfHSzY2lo6EAwyh+Ww14gMbDS8jF36NeR/25hnXJNNUrqWGFVJEACHh6ofV1f+7K
	 3+0gBH7SeNo/3fQo0XALVQBBgJz0DoiNytYdUbvXqjNpYA6lg9luIpkwaLOBpaquMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
	b=JMzQPsjayctHeciI3O35ZC8oBuBFzGs7RkmuG53NiCSXjb2gXpalXzvlL83fa2EeVh/H
	 sBwDSftkYHPTVPLxlanuvEXLXELVjTPZl90orR/RNL8rhbhs2KqBfp7H4BA6zTv8szPLE
	 6BRmCPPhJTjojdKX9N94nMY2vghQak+sxpsG1EScD7UFqrljyJXdcUiDF4Jwm5kcsqRmP
	 aUeUiC6/8PtCeA9fOkI2t4f826DiAiioVbTMEROzRkUR9sIOANOZyTnpKziZ5dK7TCwgx
	 UWRA3XWKUNbamJeppI3YBylh0mSoKkL2whlvxBPs0l361JqAI+ReyoymxuR6L/0F/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aascWQUP;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B9B606A334
	for <linux-kbuild@vger.kernel.org>; Sat,  5 Dec 2026 07:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B9B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aascWQUP
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1576687a91.0
        for <linux-kbuild@vger.kernel.org>; Fri, 04 Dec 2026 23:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454918; x=1797059718; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=aascWQUPdfzoue//DKwrI3qBVXh6CUBWzSHaF1VrwpAmwc4f99cSPCqa0yj52H0jhO
         rhBn1GVsBEdDaVH/oRvFTwI+i2lqHwBBYqJk8yWDZSbEFzt2AmQpHAALLjgq/8b5/rbQ
         NUcIPmjBwUzaZYGEpzbYNDBq1cbDZ4wEO9fWNEKA7fOsMzHk3xpEGi6T9QecIC/dk2/p
         Aju/BuIk23j8lF/6RTebN6BfvvCIcRcbgFUFjhfXSDpSR6gzjlJ/qIUEBqZvjVw+eBmU
         s+4AvxRh61spGdusD09EIIz6nffN8UDiyqea/KEabXNQdmI2ovLCFndOZ0aJ72DeumNv
         RvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454918; x=1797059718;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=ujeXdPYG/hQwu0dDlGcVWMe1T2ITnG9VNVEIHJwOqsDTgIhPRJNZUoehDr6RqW2VIT
         qvvut3oKkGZl1Vfkzs59ag+z4R13MNkQy7v3+5RIjHYllReUdCCt9RX+uYToadiDIGmb
         qZRyf6c93vTpqZeDcgc1Eay+5gW2OMXc6rq7I7SbZCdoEheY84kuouqml8jQAON4f247
         RN3X2XX0jk8smaWSWg8JZgR0LgyVTCnELwDBmnuFg0Qh2dbKyBIayErpZAxKufqE/3Je
         7BKwMEMN2cCH7dxUJR97bFdWzoDoLHYV5q58lTOl3UaPMlXGVkepby2LdRZMBkNjknKr
         fnbA==
X-Forwarded-Encrypted: i=1; AL+hErFYB/B3hXJj6gUiNIeSXgdjHoHdHezHIEVRgCaj1WxtI89ry4Azf2pqPT5wqwY61KLbq3BEt4QiAgZjWEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2s4SEPx+noLWvVEaHHrECE29XeA5tUrdEuvDH6cn3IaM9mU9c
	u3volafY4HzBIyL9/A1ECAJiOW31XsO00sfKXY4FEnbuyXzqQs6TBI2f
X-Gm-Gg: AZFdTZcjgnst/rDx5DmfUV43zbpyhh9KQHOnxYJKCd3vi/Cd6k6DzLOTlZIQysyEGoP
	GsHlFN16VNZewnbiHJUr14upfYl7+wL8hj0v3FEBsv6uuUO6Qi5o7xoNFoz8GE4zGi6kGRu6G4b
	Nh7jYVEGN2faKKu/61w2q3GkAAMy5fqErUJraJId7iOdIFC5w9CMg2/E8BFxJFZuxrDOxlpZvv/
	PzuUX3UckZp/YrimG2vuW3Sfi5bn2uBqW7eIsJE9lpSgdmBucIiQjyyKt8Apvfk2q22qL/YMufj
	1i6nzU+MzWMwtdTefdvqRhewWSiX7u2R+ou4V+d02HiprrEz2KIMq3/rMk8aupjivfspyUwa6A2
	yk1lXI1keuduATHGY1TKm3/r+ySAcojFh6lQoReE50BJtiJAx59hKKUrVekmXuDoH05dpDTy61u
	S3ikO+h6Jzy7k1rr1V4ycok0LtrJGj2hX/Mx9w7evClXSScPh0wb6RUK66QsFoffacfz2pNwaQd
	K4inXO5wA4d2qelrhEJy7ynwX5tod5lqS5SOWExghNIsOy1+tYURhl5Oppp1H/d24y/IoR6Wu7B
	C29o+/LoszEXuTeMhxgrIbZpw+TyuZk0FNq9ebRF8R1fuIMBxJy0A64stYVQ36dWDxC4ggLzPkv
	YoIjRZ1Xhclx++p4ISyoDsm8iHHfJO4n/Zw==
X-Received: by 2002:a17:90a:e707:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b5e05490e2mr2441580a91.5.1796454918224;
        Fri, 04 Dec 2026 23:15:18 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm7548114a91.1.2026.12.04.23.15.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:15:17 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:15:17 +0000
Message-Id: <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
Cc: "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
 <daniel@iogearbox.net>, "andrii@kernel.org" <andrii@kernel.org>,
 "eddyz87@gmail.com" <eddyz87@gmail.com>, "memxor@gmail.com"
 <memxor@gmail.com>, "martin.lau@linux.dev" <martin.lau@linux.dev>,
 "song@kernel.org" <song@kernel.org>, "yonghong.song@linux.dev"
 <yonghong.song@linux.dev>, "jolsa@kernel.org" <jolsa@kernel.org>,
 "emil@etsalapatis.com" <emil@etsalapatis.com>, "ihor.solodrai@linux.dev"
 <ihor.solodrai@linux.dev>, "alan.maguire@oracle.com"
 <alan.maguire@oracle.com>, "acme@kernel.org" <acme@kernel.org>,
 "jose.marchesi@oracle.com" <jose.marchesi@oracle.com>,
 "david.faust@oracle.com" <david.faust@oracle.com>, "nick.alcock@oracle.com"
 <nick.alcock@oracle.com>, "bruce.mcculloch@oracle.com"
 <bruce.mcculloch@oracle.com>, "nathan@kernel.org" <nathan@kernel.org>,
 "nsc@kernel.org" <nsc@kernel.org>, "linux-kbuild@vger.kernel.org"
 <linux-kbuild@vger.kernel.org>, "dwarves@vger.kernel.org"
 <dwarves@vger.kernel.org>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Can H. Tartanoglu" <canhtart@protonmail.com>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>
In-Reply-To: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Can H. Tartanoglu wrote:
> Hi,
>
> Alexei asked in llvm/llvm-project#183915 [1][2] for native-vs-pahole

you got feedback before. ignored it and just resent the same wall of text..=
.
what do you expect?
