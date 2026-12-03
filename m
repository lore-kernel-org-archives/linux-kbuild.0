Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297263;
	b=0MZPAQmPUx6il/QbfEIAa1SyRSel91Vye/TWfvLQcuIGVJNKRatWGQudmEiQhEBWL+gw
	 3HVw2sBtHY1S0LbG7Hik9c88ZdaT4b2ChZBlyYyeJc2c0SdCdH+CRIW0abFznyx02NHZ8
	 EDuuO5zb84jWy7bgvmztpAWOJe0oITuXPGbhrY8ePsz74nsfzwklSs9Yaxx+C6jqIOJbt
	 yDqPathqF8+RnXPcG/KZxyfLZoo19vskxRhOJ3/Q3JUA0bDi4EBozrTFdcoSX3sRvk+Z2
	 uf2uowXKJ1b6xf2p3pFGnwM6JjSYjQUV7qNJFHRAOjaZ+l7ISIFggNbL6TSPzomDRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/s8NCWj6yrGba6EREWd5lqwOQgNI+d6hVUK3vV03LbY=;
	b=tjoXUSTLiz6acMA/JmDxekC37nPaZ2wHMv0lElgtbpUrr7Anjupvde7KqOO9IQfNyrKX
	 TZZElGCL5mKdxKS4dyqlw36KX56vPvLzeNvz/93zfA5TOGmnpn1G87hulwtm/c6YhaWf2
	 +Cm9P9jtU5advSYlThxTNs6ZPtnrGwhrCLJGYZxz7WZiktaMf2D77OWH+10qiqmoZhPBa
	 AulaEktvU5xuoXC6uTLI8YztfCmNYAfHfOH2/b+qiVSpoy2UBx4m12NE9ayKuQQRpuiTF
	 DqwKEs3VGd3yCqCR7oZ2C7NsoJcMo+4yg+WyX3U6h73VBh0dZEH6r57SUQQJarH1+ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwvklr6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8AA5B606A32F;
	Thu,  3 Dec 2026 11:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwvklr6Q
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E9B541F000C1;
	Thu,  3 Dec 2026 11:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297263;
	bh=/s8NCWj6yrGba6EREWd5lqwOQgNI+d6hVUK3vV03LbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fwvklr6QbEk+KwqFQKURI0ktbFdvskefO3NKPQG26JaFZHukYszc590o9xUBMhITs
	 e8e+13Q/NtTbMvK8b7O2OKbkv9o7ugv8kqF52SZZbYYa5NJQtYcn70LKxeJnluBIsO
	 WsQNB7odRmoZblE/vzLyXHaFPQLqoOX91d31Ns7283sc0QsR6TlKL45jjIdeVHC3cj
	 +aDVOJI6I/aLw4eewd8vfnSCXFN5aVLW1H3UT5nJq4Z1OJmTw1wwysVyuN9YLE8rvz
	 8SJ/K4FVIpKu1a/8/4Zm3g0QZV3WbApsLDzvkx7ZAQNku/w/zeXwCqi9wNXn4G9yuA
	 v9vwnUs3YYMxA==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	=?UTF-8?q?Guido=20G=C3=BCnther?= <agx@sigxcpu.org>
Cc: Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] kbuild: deb-pkg: allow to set package name version
Date: Thu,  3 Dec 2026 12:27:01 +0100
Message-ID: <179629721003.516212.6646449481179836981.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261025-deb-pkg-v2-0-8c33a4ac18ad@sigxcpu.org>
References: <20261025-deb-pkg-v2-0-8c33a4ac18ad@sigxcpu.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sun, 25 Oct 2026 17:46:34 +0100, Guido Günther wrote:
> Instead of hardcoding ${KERNELRELEASE} in the package name allow
> the user to override this.
> 
> This can be useful if one doesn't want to accumulate different packages
> for every commit or micro version bump by setting
> KDEB_PKGNAMEVERSION=7.3 or even KDEB_PKGNAMEVERSION=stable.
> 
> [...]

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/2] kbuild: builddeb: Use ${KERNELRELEASE} consistently
      https://git.kernel.org/kbuild/c/cf22725d
[2/2] kbuild: deb-pkg: allow to set package name version
      https://git.kernel.org/kbuild/c/37acb129

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas

