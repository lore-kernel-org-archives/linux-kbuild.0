Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554792;
	b=unM31ZsKgD5lRhz+hGr9Rv6qq1CUqCyqasQAtqXDDk83m1t7Wm8fJnyUbvyRcEzrXOZ9
	 UZFXDL6JjnrAl3FhCTe2XDHZZsrUak7MsmkblgSxugU1JT5wT7PoG/LoKv47mmfL7BRRN
	 6AeL5bBopPmXFZ/K/pcnjRHFMUSbuFdh1dCVLveV28sNouAXeyiqo8FbUYNpvNr5CGMLE
	 x0loJbjmLxRHPqdjGyHJznE55dhLaibjSQxHOw+9mC3fQAb6fGQH3bMBFrBo+sAM2lr8/
	 ayXZzV04Onh1q5lR9eIOy24eOZTxarkHn1ELyYuDRu0j/VxNNOQgVzfiAp2aE/OVCrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=j4O+od4rjWUp+udi0hQ6gKr3d6zohy2QCKnSPRBpDL4=;
	b=oTDXgGjqn/W2UEQQn8mkj3aoL+TcJ/23bIqIvXtxhqrLD/AnEzjiQAo60ZoluP7N3fJO
	 86skg9r0Jb7XBBTcqD1mXuMTsj/DZqb1e2ClShjoOQijPTs5kNuT1vJcxm3X5dVyTS9ND
	 hVh2lca0mlAmVcd7q5mBNfkYGUwT0SjcIpJdXl8PWJWp6QifL7H50DmGiby3NkvBfzttr
	 9kvGdg/IIE+v2nHXf6UBo9SdSmelaM8r53UpsQM8gkEIhgc94dDY41HnO4a9tcZG0sPTE
	 W96MIFbKKuKoXXd6vpn3Zqc9/fCfrFol1ynnXK9ihZHS0inoEDw3pIGb0IXUCu5FSSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqtt82ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290CD606A31D;
	Fri, 18 Dec 2026 00:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqtt82ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420761F000DA;
	Fri, 18 Dec 2026 00:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797554791;
	bh=j4O+od4rjWUp+udi0hQ6gKr3d6zohy2QCKnSPRBpDL4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mqtt82agJTg/XHLZgIDh5zjJq3nS42/ucwphUH6jCith/PFSgGs6PBMF8BVyFdlZp
	 bpHSszVLVvD76p3rVwqFLLv6bVnHXGecQMdXSNeA+FwizU5fWRjWpiXOP46SOaRPMC
	 PvE3XTN0R7xnfdVpikd4crhD0bJIzNqhl58l4n5USxiN+S94DR42WA49fY7Mbxi3IJ
	 CTD0GLyoN0tBqD/8Yx72OQTDOG7pMGQexQW4TuQb/Qp4H/MChoe922gthLp5hsLQUR
	 oB9L5JJfQPPaDoZDCfap7jFHj3gYCLH+Qhh1ShLAF2ejJH9nQwNYzv118Aw5HXu7Z+
	 JRD707fF7HlIQ==
Date: Thu, 17 Dec 2026 17:46:27 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Rong Xu <xur@google.com>, Yabin Cui <yabinc@google.com>,
	Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on
 INSTALL_MOD_STRIP=1
Message-ID: <20261218004627.GA1719998@ax162>
References: <20261201230228.579036-1-yabinc@google.com>
 <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
 <CAKwvOdncdyVCtObxgSLr9wgr4pec6Zv1TskTmC5ecUicc_QvpA@mail.gmail.com>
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
In-Reply-To: <CAKwvOdncdyVCtObxgSLr9wgr4pec6Zv1TskTmC5ecUicc_QvpA@mail.gmail.com>

On Thu, Dec 17, 2026 at 03:24:37PM -0800, Nick Desaulniers wrote:
> On Thu, Dec 17, 2026 at 3:08 PM Rong Xu <xur@google.com> wrote:
> >
> > On Tue, Dec 1, 2026 at 3:02 PM Yabin Cui <yabinc@google.com> wrote:
> > >
> > >
> > > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
> >
> > Do we need this? This is a size optimization rather a bug fix.
> 
> If you want it picked up by the stable maintainers (we do) via their
> automation, then this is the correct way to do it. It's nothing
> personal, and not a critique or issue in the cited commit.

Please note that "Fixes" alone does not guarantee stable backporting. It
happens to work most of the time but if you want or expect it to go
back, please use the proper 'Cc: stable@vger.kernel.org' tag per
Documentation/process/stable-kernel-rules.rst.

-- 
Cheers,
Nathan
