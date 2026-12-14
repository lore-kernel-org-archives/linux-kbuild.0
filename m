Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255980;
	b=j576bGNEMCNGRh+vUMgqhrjMzhrvEasF2CAemqd011/kRPQzf7dbjWajdyAAm0+J0b4u
	 ANi/X7dlC4iq0fps56dE0Aalk9YolhAhy7Owb+IqRg7Bz5V/OxWYRFTR3P0RpjJ+LdtYG
	 nzYL5HEseqdtd2M3cIUgpGK5lrCgS7z52m6Bg61RmvP/7sfsRZ4mESkjnB5GElM/067+V
	 xuXeZmkh9ulTx7Avjp9kQ5ZMgd0ZNStzpBtSXaBLADp9sceWFoeCn6DLK58qkaKEuqIZD
	 gpeS4EFNrSA29JlCQVMs03tQGXIHjBhTrHFk0Nyi3pQMr7DP4z14NVLOgMwD+htzVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255980;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=;
	b=4WHopWxh7Q0pBs1rBqhPwYn7FTtNQanC3bN/otfB6bcdpRUs0ZbqZT5ieOWveRYh57Jg
	 vKnZ5L1BIBY0BG2dDWjZCNXoI6VUDlS2GTAVtWFb99lD2hu9kOSA+uwop+e54mCIFvYrX
	 Qm9NHqbgpwMr6oycNer8Qagx9LKH6MnF9lezME3x9+i3PZAbDU+s41HxcOjOSFrvZgkIQ
	 KWSJlddgQHjZUtbfw9JaS/diG5ehDm9ESta09CiSr6R7XHlwUWH78a/fOMmQm4yeI/RvL
	 irfyan8ZHV3uuU162Eg7ydZ/2P3xvWcL2hl6tAIe/iza9fC7AO48mvGhkf1TR7GL4Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=hx9tu293;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pUWZ1+lE;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F72606A327
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 13:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=hx9tu293;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pUWZ1+lE
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 86E32EC02FD
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 08:46:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 08:46:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797255977;
	 x=1797342377; bh=YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=; b=
	hx9tu2935t1rE7jKtwwwOD8HkzymmXgdJtCocnk2Ncix+HDE1QGAP6M0ajF0p/os
	v4+tBIOns3MoTXVoL+jZEpMJVa+ZJtPOEmMEIB/64gFcEql86dwVhsOoiATSVjNJ
	T6grWvHCcTeZuz6ZMEtqo0yWz1w00MM9bDqaswf11+u2tKqUlJQw5fk5WZmjyH8w
	xuX4rZKtOckm1iBR8+geIDHOo/yqic1u5Efqnujm+Sdw+94YQbpnoiJmUh003zEx
	aHCp8dOIISzmqPmVDuGJ/hkV1CGlhkbExUoCkJXOAlkqdYL1FOIsO9RRwAJ2ZV1l
	EK2u+J0P5gg6oEoQhZ6HmQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797255977; x=
	1797342377; bh=YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=; b=p
	UWZ1+lEB7vUwcI6KOnXyNWssrz3A2jHhm7+M2Ox2/cl4f3K5pAyLQABPzGdeaZhy
	wogn1mCJa7Wi+ehR5RoeJsc2TMlyJLMy130t95SpphmXC4O2lTtmiSxcypCDI5dc
	pWKq2lBSj2Qd8G+QIGTlI/gzDHStXh/TRLz55ng899FeXkJOHF8bKug0WqadizCu
	bwEE+IJAMGND/rhNqw8aIkaMHCR3ZtVQlUN7JJFXt9txpbyQIYCa9Y7gf8YzJZL5
	My+Pr/Jo6CoRnasSMtPs/F7YMqbf0xhK1dZFj/TQS5/Z6Ue7+4xklWGA2dJVD/WS
	OG4XC8z5B/XN5lU8Agnqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797255977; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtidWlsZEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eNdEM+GUnGcG7rQ8ILM3KjBP3WrI0BL8FZpJ2nWfzEY5DHi
	U7fRSZqc8tMwQVbbJZRIbO74n5F+22I9NXuwl6RJe3YtlO5RHckrm21bhwv7dima
	KlRTt+g/8yIZmUkJJ0xfzuMO/IAdeu4rWfHJ4v9/mX4QdfVrylQuiokxi2SEtvKU
	Falajnm/P+XDGKSPVxVNC9gFTmbIxJtZU7+NBQhyunTbbmN/+CSAi/DysNGv0Gs0
	UNpbDuzWRRc808uPNNqVx7+p6Q+oCCGNId9UaW/81am9IMEQNRrcCnZ5I3hExZ1L
	iWp+ZVGkliHtcbVSkowJBnt5JAmfxIIrP4hbsgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dXNuZq3WecfiH/2e9iHp7SbLWWLAC0eQQYW3vBs9sCg=:YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=;
X-ME-Sender: <xms:KfMfa4tRzbW-oK5B7Dm8RcSygziD71NeyifMuECzoPXylie-cLMsDA>
    <xme:KfMfa90yFwCPP7IeN9yGI9pzpQID6KvoXT0GMFgtjoePIJOano4WhOpsS-v6JuvL5
    bvA3X4y5GuAscODXX1d1GPYtuwYspGP_fyN3UaeAWwNtLHuOeTRkone>
X-ME-Received: <xmr:KfMfa1-OE5ZCpNCFwVtddQwPxFtFo9UwICxBA5CErVsOlU66r-2lOd1cE4-WgVlVtMOUuVgv8z7uJ78tTle4a1q1>
X-ME-Proxy-Cause: dmFkZTFFJNa6XfRRwTs9cNOb1MFQ9RcvC+Wz1C9Eo6crSC56fPpSLpXiuyjCddWcNfI56N
    gYDC8kqfyuU2PaKzD+bzCSTgDI8fBq0xdfxVczTo8oKk39qIFYba/0JeigjdjzrTCQqKfU
    BzHBTPsa8XRHJ4kQKt7eaMBVpxJ8tF3RNc24OkvkuY32wl0ofN4kqyoqqSorhTD+KHITyY
    GAFgCGq7AJTJgWIDxNhiAOgWS/ehzx9Y3L1Jw4cesqFvXJdkRTSch1NnkpAbhU+9d1/LMU
    b2/t0k9NkdCaLv6FBriC+JNZHSI59k8H1HWdrBsBSrZbwUuNpV8fNF4dsDcallNTVu6DZa
    BFLebdGshIXIzuhbuqWloA7H98zV3IrasovqDtINGYiSa1h/tApprwScoZ+u22dzUIVzK0
    9XbH29LLv2v291ORvBz2QpdjP823Ul13vdWFithbXc/A5AwTjNkKKXyDFalaB0jF1K94LC
    MGj1VbUB3GwGbyKb/OGhyjLrm1id6tnz7XJYgO757xbzUlA2zU8mSU4FNdZDrShdO7UjX7
    vi7iI91vQDVh2AMBeHhjxesE1j0QgFitZKs+H73CBVoWgiX1r+rn5g4V8ZAmiIF9nna7SU
    4bGoUKn0p+wEzyaLAz01WtqanjRDefP5hkULGgE3CGHjWmIu7EDiAUt14j3g
X-ME-Proxy: <xmx:KfMfazAqLwvXPssaweYtWVUKJr70KrW2ecsZ8YOLIJk7GFstWgSxzA>
    <xmx:KfMfa7B_DfFP64Zmxp7oQGbD-4HFUOeAWiHbLIT-1CfF9nKP7eISUQ>
    <xmx:KfMfazLdxl3kY-Ix5E5eV1CU4YbzLuG1dWVPbYd2HLB8OUgHIVUbPA>
    <xmx:KfMfa1TEcILufc0wB8WioHqTJDY34BcRlJ08mmTCDMYOCH-a2s8Vhg>
    <xmx:KfMfa7ui_IpXV5PBaGfFgpPJSsxulInYNzdOtBMmbAp62HudkH5M53Ew>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 08:46:11 -0500 (EST)
Date: Mon, 14 Dec 2026 22:46:08 +0900 (JST)
Message-Id: <20261214.224608.1872085532016545707.tomo@flapping.org>
To: miguel.ojeda.sandonis@gmail.com
Cc: tomo@flapping.org, linux@armlinux.org.uk, ardb@kernel.org,
 chrisi.schrefl@gmail.com, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, arnd@arndb.de,
 bjorn3_gh@protonmail.com, boqun@kernel.org, dakr@kernel.org,
 daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com,
 julianbraha@gmail.com, lossin@kernel.org, nathan@kernel.org,
 nsc@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev,
 linux-kbuild@vger.kernel.org, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
References: <20261214021223.716905-1-tomo@flapping.org>
	<CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 14:23:41 +0100
Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:

> By the way, with recent Rust versions (e.g. 1.100.1),
> `test_u64_formatting` passes even with the old panicking way. `{:.3e}`
> seems to work.

Right. With recent Rust versions, core does not call
__aeabi_uldivmod() to print an integer with `{}`. If you want a test
with `{:.3e}`, I can send a patch.
