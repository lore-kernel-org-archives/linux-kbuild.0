Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987956;
	b=FKUgqAijdb5o153J2j0R1koWlmXANG+Gtd4agoMNmwHoeRrCfvYCZamAb5gScUasbjNl
	 6Fdgq0xllndJNQFB3CpPAov1TAnHb7flm+7ValCh/ZQh129l7x/x5Ky3xG3ZWsGQmcdPQ
	 9hMhsJF6ZRg5bqgavN3TnRJ1ls5lNife7qM2FbKZR+gI73LFuUjHTpgwxs/I9GE7Y3+5/
	 BLFWVEhVxfHklk63kX6xweeBKNTDEVPveeQicMvCsH+x3EoChzhk90xm8FuGq6e7j7x8A
	 WPVxdJPdrrY1YqSJsj7P9yzgt9vM6LMKKzM06oNYV2EhDgbBl/NwPmkQCYn6rJY3cRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987956;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yJ22v0eapGNyg0Cp6fw5OzOjrMoj3h+69fCzUub4o1g=;
	b=f/W/vmT6R9puJV6XAMdpd1QnuA2g7XF9wR8xWp9YVCRIMiHKQHK5tAnaQ0OclVrfSfML
	 rGz0QTnHTKleGY5fXWtOBrmw/j2GFGgLxlnVvWhkcNoXvcw0/gh56+Hztn1KtciSroPhk
	 6+cZwbOlzorqwQOitqLVIzqH3AUP6OGI1Pse/wPVyWP3PiS1VDQiQpwu+dH0hssQXA/jj
	 saVtAG/0swYQCGE096XgHSD/J1Kv8941en8s6ajqiezA95dblBn1+x/8ywheIh3D3Iv47
	 uBEM2JKcZWwYPaswMWhc3/YfOT9ckmPiVHJCjVAL2ynIAzl4SUP0kNepGat8NL+ybRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F26606A329;
	Fri, 11 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F26606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id B3C4F100417; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id CB1D6C0F7C; Fri, 11 Dec 2026 12:11:54 +0100 (CET)
Date: Fri, 11 Dec 2026 12:11:54 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Nicolas Schier <n.schier@fritz.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Kees Cook <kees@kernel.org>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] MIPS: vmlinux.lds.S: Keep .sbss in every vmlinux link
Message-ID: <axvaejM7cVegTq0o@alpha.franken.de>
References: <20261130151047.14743-1-kaloz@kernel.org>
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
In-Reply-To: <20261130151047.14743-1-kaloz@kernel.org>

On Mon, Nov 30, 2026 at 04:10:45PM +0100, Imre Kaloz wrote:
> Since commit 8050568e0a46 ("kbuild: only emit vmlinux relocations when
> required"), MIPS CONFIG_RELOCATABLE builds with zero-sized local
> objects, such as a lock_class_key without LOCKDEP, fail with
> "Inconsistent kallsyms data".
> 
> gas puts a local common in .sbss when its size is at most -G, so with
> -G 0 every zero-sized one lands there. ld drops an empty .sbss and its
> symbols, except in the final link that emits relocations.
> 
> Keep .sbss in every link with ". = .", which means open-coding
> BSS_SECTION(). A non-relocatable vmlinux gains an empty .sbss.
> 
> Fixes: 8050568e0a46 ("kbuild: only emit vmlinux relocations when required")
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
> Reproducer: a MIPS build with CONFIG_RELOCATABLE=y and zero-sized
> local objects in .sbss, for example malta_defconfig plus
> CONFIG_RELOCATABLE=y without LOCKDEP, fails at the System.map check
> since v7.4-rc1.
> 
> Build-tested with gcc 13.3.0 and binutils 2.44: relocatable malta, and
> 64r2el with CONFIG_RELOCATION_TABLE_SIZE=0x200000, link again,
> System.map matches the last kallsyms pass, and the final vmlinux link
> output does not change. Non-relocatable malta builds still link.
> 
> Boot-tested on QEMU Malta: 32-bit and 64-bit relocatable kernels with
> and without KASLR, and non-relocatable before and after the change.
> Not tested with ld.lld.
> 
>  arch/mips/kernel/vmlinux.lds.S | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
