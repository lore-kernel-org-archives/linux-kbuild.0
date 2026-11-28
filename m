Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900781;
	b=gH7Uaxhe5Zl03POqFiF3zLjFc1/IOZKzhpBqc6hs/AWWuInhwrhnWNnmYAY0J57Bq/e4
	 F5/aCbPyBidjLKeoPIuKE73QOQdk+bX5PF4kezZ7ZlJ56QXNtP6yJZly/c0aQAhzyURMT
	 +zbHiRiQlbqTXESLGejuj5/lBW0EvpmKb3cIc4NhUEMJpmsPpEyVSJxrv0S4OrqY9/RHi
	 6zVACtpoLr94nnu9fmVcH1hugcDRdgKbCaH42AP6Vkgddg5jhpaUsCkDApQ5ubyFEFtKQ
	 FObrrom0QWp02WtejdUWNYmj1w3muipnX2UiZ7x3IrPxXw/NlclTVfw9FV0ABUIJj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900781;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nSKjoO7UonKaOAxc9spsXFTk47Ale6HkZ4SI7er5YGg=;
	b=Taq+By9Gue3cLYyXBF/1jH0fAAiIDBWrhXN5JXBrRw6g6n2c0i5rKh5CvmW0M03t+JuT
	 ail3QAf1CeIWCSqlnDXJ78dPWFFFq3tqxHRH88088jPLqx4dAsxToJG/t8hzxcuti+sWN
	 MoqtumO81spCuDbLU91pmxqFglrQfJcEnXuHa1Em6Hn+oepP3ME07sQxEP0r5rkBmN4+h
	 XKgvEx1z2CE1sloVv0JAQ5KP/L3v5RsUlWNx9byDIHeyhJ2okl4xn+I18YFvy5VUB5u/R
	 FGtmM8JHQkLM7uas5m0/si01t+ta28eGUxwz8zfG9CuX4wt0ZE/5M4Vp6QitaD9+hQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKWKa9G7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B457A606A31C;
	Sat, 28 Nov 2026 21:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKWKa9G7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1051F00893;
	Sat, 28 Nov 2026 21:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795900781;
	bh=nSKjoO7UonKaOAxc9spsXFTk47Ale6HkZ4SI7er5YGg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mKWKa9G7l62Yt37jIXHU7EArP7Sgh34R9C+FqhVWE3gUNBxqpbThk2tqZVLlSLWtN
	 656zsRkIdmggxQsPVEieVC8p1l8NszyIpL1MFVhOlh8fC8fzZyeD9rA2mkOVgGiK7r
	 65pp6NK5fDVa67K9fSTpSr94relh7Wuyo8UEAwnVnYR7LermveAQAkH35h8wgm8U7I
	 5jL3C3IcFg/zmB3/VC+2He2eoYPv/sTxd13De2CdUqrM2Yuq7D3++RtySMX8Zy66t7
	 tIan+mgGxWVsl8mETDeF1AH9IPW76Lt4dVkXsJZ9REuKdkkHXjXAts7eXkVNKrQxgu
	 FpRDL5poKkHrQ==
From: Nathan Chancellor <nathan@kernel.org>
To: llvm@lists.linux.dev, Ard Biesheuvel <ardb+git@google.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 linux-kbuild@vger.kernel.org
In-Reply-To: <20261126165739.2453269-2-ardb+git@google.com>
References: <20261126165739.2453269-2-ardb+git@google.com>
Subject: Re: [PATCH] kallsyms: Omit unnamed local symbols from System.map
 and kallsyms
Message-Id: <179590074307.3574121.9483497482823946271.b4-ty@b4>
Date: Sat, 28 Nov 2026 14:19:03 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=757; i=nathan@kernel.org;
 h=from:subject:message-id; bh=8Ui3wKw7R/FOrU6Xp8Ko+YiSwxi7hSZLqQhHaAJ+7ek=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNncrmleX+WNJp76+ECu6UxC+QNeJ/m7/y4W71/1zekvc
 2PB7zkPOkpZGMS4GGTFFFmqH6seNzScc5bxxqlJMHNYmUCGMHBxCsBELFkYGa5/EvBZqhSw413K
 tDkycnvzQt5mnXkjoMzSa/RU7mJzkzHD/wR1Dct7azdKLZ19Iy12v0MTf5eEaf+XfylHaktqMjb
 NZQMA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On Thu, 26 Nov 2026 17:57:40 +0100, Ard Biesheuvel wrote:
> kallsyms: Omit unnamed local symbols from System.map and kallsyms

Applied to

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git kbuild-fixes-unstable

Thanks!

[1/1] kallsyms: Omit unnamed local symbols from System.map and kallsyms
      https://git.kernel.org/kbuild/c/a9690d17841d

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped or
reverted. Patches applied to an "unstable" branch are accepted pending
wider testing in -next and any post-commit review; they will generally
be moved to the main branch in a week if no issues are found.

Best regards,
-- 
Cheers,
Nathan


