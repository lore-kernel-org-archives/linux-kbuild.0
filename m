Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674578;
	b=XBBG1sueQ8OWnaoMKR2G799nUtqbXDSmfuQxc6LBHOMo0QhEXl5WdnTRAnXmXizoxmS9
	 XGp9V/ZM9hLYOWPtZKeSKx+khngF7kgwhEFzYX5WtXVZM04l5bPS3/iRaKNHEKsGUamVP
	 FA+8DzSgYC64UIoa9aiPYzWbTv1or7xn/izxjbDPRzhhzP4ZkTSA0lG3v5BTN1NcFlhxo
	 jgZOU11N13JnQqXVBrOJ9FLgZXVJbTRZ8dsMT5AVSgHZJAdWOyFEHliQUo5PSeF/Du+uT
	 4RCZERUjtcUNpKeqPRmIMU2PL9oOZAcHmSKVKOtP1KNJl21Ku4Fm4TkrS/CSP85vVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674578;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q1ZN/wN59Fz2LSb2IUCstv2o5Am+jRcddY9TIsge858=;
	b=sh6JerJq3Yj6foHKwNesS5kyFmaWv3AfgUxrJT+MDG4hXcuiOU/7JN7XGcLtsDFlwucH
	 g1xvupaIQRjWP4R+nZz9g8Jr4PMrvQ2u+HJRc0jYVsaC9y3nyyGjCyjs3IdVVSe1TYNJI
	 vWMy1DxW02UJfZdzMlcRrjT+il48YTm5HzQ2cUozasWVjLHQdiNH7PLS9+ftb2TMhM/fJ
	 /a82/7KM8j0j4BFIQ1Y9LeLjldfS/Y3UP/8AjKldosF7V05DY8+6/n/5bq4MSlTpA6rbQ
	 KS6BdWcCDJTk1QKamRBDFu9qzyDEbOReWB6eOeJrtQDIV3viGTh+90rW+MjiGEOWaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwOIZSEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D24606A31F
	for <linux-kbuild@vger.kernel.org>; Wed, 30 Dec 2026 23:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwOIZSEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD07C1F000DA;
	Wed, 30 Dec 2026 23:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798674578;
	bh=Q1ZN/wN59Fz2LSb2IUCstv2o5Am+jRcddY9TIsge858=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RwOIZSEt6MX9widlAp10fmbfQsaw3fe/rhq1PuVoTZ/V5QMKhonhi1N6Kfp9dtJk4
	 9JcvZb58S25tQ5o+jUBxJh0JQPfIUfM0HKmgM6SPbUUO+x9Mqlkcrn0tAVjbFZ+V24
	 0V6ZbaS5C9wNo1AYcf7eqDz9KNlXw4WY8N6jdfdYBsDacAnksev0+ztJfUCpfWhvAa
	 8l+4fvbLropVVe8RJ7Um9ntqfpLV5ICJNVmG0pfWRJLtVVSHR5MhMH1JfQ5cQIkACy
	 tsp6AbdUSKmGhiJWQ36qNxGrIxRvAvLrIcxffwmRCJIfjtIf1oN6YcvHODrENG7lbf
	 C5JRSvXX8Yt6g==
Date: Wed, 30 Dec 2026 16:49:33 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Sam James <sam@gentoo.org>
Cc: Nicolas Schier <nsc@kernel.org>, Jakub Jelinek <jakub@redhat.com>,
	Filip Kastl <fkastl@suse.cz>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: use -fno-builtin-sprintf to avoid libcalls to
 helpers
Message-ID: <20261230234933.GA869727@ax162>
References: <d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org>
 <sashiko-outbox-284159@kernel.org>
 <20261222222927.GA182344@ax162>
 <8733resg71.fsf@gentoo.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8733resg71.fsf@gentoo.org>

On Wed, Dec 30, 2026 at 07:48:18PM +0000, Sam James wrote:
> My inclination is to wait until we get a proper option for this on the
> GCC side, which is already being discussed [0]. I can send a patch for a

I agree, especially since it seems like there is a clear-ish path
forward on the GCC side based on that thread.

> workaround in the meantime but I don't see much point in that by the
> time it lands in a release, tbh.
> 
> [0] https://inbox.sourceware.org/gcc-patches/ay1EXRkB79851sdq@localhost.localdomain/

That said, I am willing to consider a temporary workaround if the fix
stalls on the GCC side since others appear to be noticing this:

https://lore.kernel.org/20261230151118.2760551-1-jbglaw@lug-owl.de/

Let's see how things go after the holiday thaw subsides.

-- 
Cheers,
Nathan
