Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572093;
	b=swueiN0f+m3PVbaGE8XyjNKfk13S0xgGSM2OLy5f2Sbd5Lxd4q2GnBfM4hb7bkpu7znT
	 C26udmEYff99U9szJ5CfQ6t8c59HHFSF+jSyVr7+O9aTWn0Hq9SbByLzLtQT/bRkBLL/g
	 zR/80TqAOTPuIwoMEx6txhcoKoJZVaGWk/VjOEByuv5XgjfXvg/7brGGmEcJj94F9JT5s
	 g7m7e6y0+vyjsMsoWIg/MIKGK/LV6jJhQGRdKOrnUil5dpjBfU7d2Lr0HPP4aoSZoUlz/
	 BwFDb3L/e5O0pobnvXPHnR3Cwtp2wCbNiHkxzOrd4z0nCkEgRvgwWEfO9l8vhyWH8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572093;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iWpH60ojwzOWqb4whQYDCUlVBkApiR839sY43979ahY=;
	b=Jy6XpsuWqwx5zlQurLUhvBE1FXy7dfxaKc7St2AImNS+SYI8dCas1lUI35ym74ifCyCO
	 fmBABwL4T7HZf8ZPYqIhplxPRfBkOCjenmcH6saZTC15Ve9EkmfVoTQfhxpcLAfKnv+xL
	 9gU6AcFokJRwuYHDjzliYmUzQ0Hw9fUYQLNH6SNd5XT+aZoHaA3lVKw/5jDXZihyvsKg+
	 6/eNGfOqJWPxQxBf5vFvOMRFeBXMW9LQsBYLKi4K0TjanZ9yH+yAArS+VRrttLpxy5C2w
	 HHBuONlINxEm1qb+pMaHX/w4K/n4f3Ed2K6PUsOVZ+oWE/eagvioEm2goHBUtRPH3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BM/3N+dI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF80C606A31D
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 05:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM/3N+dI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC96E1F000DA;
	Fri, 18 Dec 2026 05:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572093;
	bh=iWpH60ojwzOWqb4whQYDCUlVBkApiR839sY43979ahY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BM/3N+dIn4r16nuf2ZpihpLoSa3f71LR4XdpFsKjbKA75YJ4oKlMuvU2vVbhHzd6Q
	 55tCbSqks5HgpzEXg76KdH0CbVXGNibhV9O9qLAkv8PBpxGS1NM60NJapTL6w5sbSP
	 tcWjW2U8WgAUuqbmCJHb7vNVCbX0vRMAsrLgeFp6wyxzVuP5c6I/Meo3GYvkaUG909
	 m8BaJIDFT5W77etY5lv59tK4tiA7nLzLHADXy6/N0462fDx/y7vuZBCn+CXOyi4pmO
	 H7vjJEJFh5aDHGohvA4ZBYrQHfxWC1fYz/9cNpV7dS4v/2LZIqwaR87vw/x8rsPrYC
	 sk+gr/MbnU+Vg==
From: Nathan Chancellor <nathan@kernel.org>
To: Nicolas Schier <nsc@kernel.org>, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Manuel Ebner <manuelebnerli@mailbox.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: linux-kbuild@vger.kernel.org, 
 Aditya Merchant <adityamerchant08@gmail.com>, 
 Miguel Ojeda <ojeda@kernel.org>
In-Reply-To: <20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net>
References: <20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net>
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Message-Id: <179757208575.2882854.12395345940609356856.b4-ty@b4>
Date: Thu, 17 Dec 2026 22:34:45 -0700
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=717; i=nathan@kernel.org;
 h=from:subject:message-id; bh=//Cy5AwtOujQuYSxz7Kbm1Q4ZlBofanbLX5SipHdR7g=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkqR38c6/gn5Ja9Tu+DsNhuKwFld4eyfKOalqNfIgw3p
 09bsOVpRykLgxgXg6yYIkv1Y9XjhoZzzjLeODUJZg4rE8gQBi5OAZjIqVkMf8Xc53kK5XsG7vl2
 6tvMO2dlDar2n2tcl9kXEn7OMkd34k5Ght17meN+fX7UucU7Q/u87oRvFslHTdRlp78OeqZv1CV
 SyQAA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On Thu, 17 Dec 2026 11:57:25 +0100, Thomas Weißschuh wrote:
> kbuild: inhibit all Python bytecode writing

Applied to

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git kbuild-fixes-unstable

Thanks!

[1/1] kbuild: inhibit all Python bytecode writing
      https://git.kernel.org/kbuild/c/0af5ee5b900dd

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped or
reverted. Patches applied to an "unstable" branch are accepted pending
wider testing in -next and any post-commit review; they will generally
be moved to the main branch in a week if no issues are found.

Best regards,
-- 
Cheers,
Nathan


