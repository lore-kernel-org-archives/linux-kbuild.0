Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625667;
	b=T2uG+umi7ssXsrW3sJJKo10ErTWH/FpOoKj4ydFY8KiXf4ikS1dzszyAhjRd5+oxAe6M
	 7HHNGLrTUaMA1TxKxOmu7fVHVcCGLYWCK/wN72U2n55Gbm0WIuThoLbiFx0EBTpAJn4EC
	 DS9T9U/OzOWR1DTQOFTL6GvqkKCYBAz0yOfvz+2+zCyBLNSdHUMyY37htvfUnFPLmHdPe
	 5Npf1d975Goa4Ho9ionceM1kEY02bY4+2sxgiC0/UIIsRnfmSMb2dwL9GHEF7hepsW1D4
	 RLq/cgXMOa5xC1vfGy31rLc9UElYP6kpPXFoWS9L2mX3UePlkmNw9/zJKg/l4JSe1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625667;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kt64wcJk3P7TXlMCSkQAyLwOBagHRmCWolpjf7ufhxQ=;
	b=ukBywfId87h68LBizJxoYHFq/7GJ7e9ZXjviueEJ41EFBQaWK33/8dImX0vorNldmgev
	 WByhT/nnNzJNGdNo0dL59dXCc/InA4meRh/Ju+PntnEGvT6F5RDo2oUmNEgfGXUn5BErr
	 itzZxTVMXzqDmCYIx8OPnr6b+icrwvGRWBkmidUaLS65C8V7koT60cmQvv0lyKjTkcnIQ
	 oj9LrhcsQ4kOufA0alKr8ysjRw+eK6545+j7u26kSzUmZzWn3Df/5zxT4iJaboQtVp0gl
	 i9q5kBtNa25S7XE0QxBDNKW4FXGaMwlIv4oUAOCaXfcEytRNNMMUI7WukioSZCWz68g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CX5Sv7UX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D01606A32D;
	Fri, 18 Dec 2026 20:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CX5Sv7UX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE021F000D9;
	Fri, 18 Dec 2026 20:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625667;
	bh=kt64wcJk3P7TXlMCSkQAyLwOBagHRmCWolpjf7ufhxQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CX5Sv7UX0D3RiuXg1QKS5P1lkdHHUDSsycpzKGFcYcPGTIIr+LJutGAoRIGfiHgWQ
	 jH29cLhi8b7TTwDHJIGrPY0ii7HGdiJXeqBYBSU4UJAWAnBcv0Qr6KbIYV9FESIA4x
	 j+2nnrzGZco3MKCl8oRWn/LW8ra5wXWfhIm/OVAHjHTw618yr/234UXG8S+Ai4mukh
	 Ip7Qofac34iuVpgAdc7D4p0ZIDQhh2HfCBeOE5GvQMTskTvQlaavuFRRzdaU4sopRB
	 R03qPpEK/SNPCAUkRJyKfhGIvGSyihlKEOlSahn+SHYl5kfQBzivYdYaaO2kaf8Qtr
	 Dt7oZtVfnixhA==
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
Subject: Re: [PATCH v2] kbuild: modinst: Strip .llvm_bb_addr_map on
 INSTALL_MOD_STRIP=1
From: Nathan Chancellor <nathan@kernel.org>
To: Yabin Cui <yabinc@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Rong Xu <xur@google.com>, Han Shen <shenhan@google.com>, 
 Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261218181038.2014416-1-yabinc@google.com>
References: <20261218181038.2014416-1-yabinc@google.com>
Date: Fri, 18 Dec 2026 13:27:27 -0700
Message-Id: <179762564721.1098332.11013580792314042275.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1071; i=nathan@kernel.org;
 h=from:subject:message-id; bh=2cP88Ir4ppQ+/uRdUCw3Uq+t1dnPOQkDrGdLuNPOMF0=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNmq000sv9ntfnTN9knqHhcL7WTHns/97yc5PFuioR2ck
 FkTN+txRykLgxgXg6yYIkv1Y9XjhoZzzjLeODUJZg4rE8gQBi5OAZiIzQxGhqsJXHeU3s1lmPBh
 4hVblwqBky3iQgdXvP32cdP8qY4zJ0Uy/GZXXcY1d59qn3+nYNu5yPfiZ3muPWLOaGON5hONPcl
 6gxsA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

> A special metadata section, .llvm_bb_addr_map, is emitted by the
> toolchain when building a Propeller instrumented kernel (along with
> corresponding relocation sections and, on arm64, mapping symbols in
> .symtab). This section is needed by offline tools like llvm-propeller
> to generate profiles from unstripped .ko files, but it is unused at
> runtime. On a sample arm64 build across 405 modules, leaving it in
> installed modules costs ~4.2 MB (~5.7%) of uncompressed space.
> 
> Strip .llvm_bb_addr_map unconditionally from modules by default when
> INSTALL_MOD_STRIP=1 to reclaim this space.
> 
> Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yabin Cui <yabinc@google.com>

Thanks, this looks a lot better to me.

Reviewed-by: Nathan Chancellor <nathan@kernel.org>

I plan to send my final 7.4 fixes pull request tomorrow but I don't want
to take this without soaking in -next for at least one cycle, so this
will have to wait until 7.5.

-- 
Cheers,
Nathan

