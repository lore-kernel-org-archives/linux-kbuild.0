Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734842;
	b=S77tVMbcbsFLKceNQJM/1x42iEGdZN1PShqj9u//Rin3W4liFs1D68xGOwJIy7waGWUl
	 IfYaPudA0DZ9OB1aNqMHggzq0SSWfFpYRTpz9DdqZg4KVW+IPEG+ZjiCvBUSW1cTnRnyQ
	 uW0uPi9Uqa+uQ3nxGe6dwGuB+UptE0ml7r2k2UT+Cdi2rVJ3KDF4vHqlguE6LqwqdEJha
	 CibjrCSnE7n8zEQXjn4dDddvSWDVfH44hjjjPCL2tLQyKd+aBUOiQjRDMIqcSeTQkWjEx
	 v0xJ5xSdg0YAq6IdQBbI+q1hjaB4BwRTXhkeLEpMVwYBuC0+TaX6vmdiC4kiRCvThrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
	b=SFzI1acAkGI3VBUJUEcpNbvFvvmz8qAQWeWmGqyqCCkqdMD9USet3hehU7iU6zOSpXSk
	 nQsqQDolD4h55Vi6MP7w+ZeaMII9J/S5AlFirMAi+o2eobvRm+V5+tw47vAANo5Ppad0N
	 5My4rxk0sdyvRJtEq2KgMWgF0eigcoetUh2HKKTRgNEi1VzLONAerjnPCjpLdKqY/U2Dk
	 dE+KQ/YkwyWFo1poSlwkp0LjCgrgbXGea4gqddfFI/7rrDjHDW0ohABPyY3REXsGZMhhR
	 bA1RcpBW4leXBDi0hXwCcqIl37dzj8qShxyx7388f2nTsZqf1dhBQQqeyncy/B9TfEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Wc4IO4eu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AD0606A335
	for <linux-kbuild@vger.kernel.org>; Tue,  8 Dec 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AD0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Wc4IO4eu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso39839065e9.3
        for <linux-kbuild@vger.kernel.org>; Tue, 08 Dec 2026 05:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796734841; x=1797339641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=Wc4IO4eux6yNJw5CqQ8DInlZqZaG8+qrQ6ouNsxHJA99xgpVPvztfNcEwd8WqCeKys
         EWI9/uNAO/Yv3SUQp3ia/pxQ7aYFywxRgguSxVf+gj3Jvxu/XzlY/e0GOFJPerL/dTa3
         LtaDpLFjVXCluQuCdCyG/QwvsAvsY5Il6QvinIUUPCCC6CaHGPWmhoBVoLeGzPHCDZUg
         2zXBxeDx3Jsd1L9BxTiJh+jXhvYHahPhtuOL7Z5dbUoijzFyFjmxf6bgO9OBcWVPlQn/
         +ll7z/61TDmktRX/9cFC7hkHPvfq4XKiX6swh/QYkmZn/Gnt64pS1xFio+Lc0MTnehDE
         6YRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734841; x=1797339641;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waUkdiMfqo3APlhDKwgmPZ2NIaKqNdJpr6XbGtIOXDM=;
        b=OAk8Z//x6v/kOyW+cS3AgpJgoNEOnPb1bao9Py37ByOr7Q64SvyiOJPLAgujiUzTYr
         Og1xi00OJHQGY6OFvExqRQ8x3l3oHJgJCZRLv7ipK/GTUlhHOuGJn+vB4rY6pZGbxF72
         kDnq1JmHl67Jlc6ZNTLRu7iUtfBf3Z2MgIDpnA7t088MTqaP9UWC/qDjJ9qmyogcF4JG
         6/1ZinR6x7u5D4addFV9xCoR0C/mF9Y2Ng2ZLZ3oLv2N0lPinvYTFHJZW3Y16ilGpp9G
         e8eNmMJ4laB+7Q7d6DIH5j6eEliy7j7jxMG5iCX9SJ+LFMJG4dSjXdKYwAYSc2UmTODY
         h1wQ==
X-Forwarded-Encrypted: i=1; AL+hErFb5zAjAi7bNXRtvvBUwI3/U0gNzWGs4WJfnU7Hv0XwUnhhAUjAxpMuIMe+Gf1zpG2BPBpCTRfkdVWG4q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rz8FJhuXOo/Z8ozBJVxZyXR4jRcjrM1rCk+3bvUuXcH15ERR/
	zFnJPw3kyVXimWLPuXN/pIZQQI7+Rn6ZDqG+u0Jwd3MZtzoIYzkCGNiqhJKegqYkGp4=
X-Gm-Gg: AZFdTZcKXV9+1aUPrfnSlvkg6+JvD9w7UxFVx3GQWK/g5gci7Fc536PKndM0R+Hog4i
	uPPvwNOcHM8HqPVD/zG3LN+Mbg+F9xgRUfXJq2mCdOqlnHIlHnd4a/FwZYHUayqlyLb0H6GG6iw
	BRmx5b3+l9VtCEJdJmaTtmsIy4TnsPgdJq7bMW4ZRCFxd78X2G5MZtq6CCu+bsyRUt9e3dBYDxq
	mRGq/ANcEpVHnOubM6F9npIa1FDlRftM+9FJ9GJKRN6vCD2iFGN/NHcQpGPFdHPRx5DuCyNMEg4
	Qs68cbnhSBQm+APRzlbaczjLzbzMXy53/1Hq9/NOnQ2Jhr/AEX0eL/TNSMpi7Q/uaDAX/jVRkgV
	2Xodkwx6Z7Z2//m3lG8fae14gzzzYaPGTcWM4vK17TRMVROAxBSP7DhKXl40r2ODnc3z8PK+UT9
	gCzNzcZM4zAw2UPdlxDllgm3zL74kP6GUeHsMF2wE9f3j+UpmRWgVu45gEF2iKbt9RBBIfI/zr/
	b1/iq5lPi/Zs4U+aT8y3epo+FF8qfFYbonLJ/ZSpvOXS5ZkJtzi2agGN1Sv+iWx6kr5VRDook7K
	nHOhDNpw27rBxSVefvaB/4teQA8cKUluEG/REiz81Za1qR97nSjhXYw46LnrfUkdoaOqLTrSJOP
	L8KRoVV8IyQ==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr269314235e9.9.1796734838904;
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71330875e9.13.2026.12.08.05.00.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:00:38 -0800 (PST)
Message-ID: <92159c20-baf7-4a07-9f23-4e7835cc7edb@suse.com>
Date: Tue, 8 Dec 2026 14:00:37 +0100
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/7] modpost: cache section relocation mismatch state
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261204-build-speedup-v7-0-19a89034d8d1@kernel.org>
 <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261204-build-speedup-v7-3-19a89034d8d1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 9:27 PM, Lorenzo Stoakes (ARM) wrote:
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc..b23b2bd727a8 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -886,6 +886,10 @@ static const struct sectioncheck sectioncheck[] = {
>  }
>  };
>  
> +#define NR_SECTION_CHECKS	ARRAY_SIZE(sectioncheck)
> +/* A source section's class is the set of sectioncheck[] entries matching it. */
> +#define SECTION_CHECK_CLASSES	(1U << NR_SECTION_CHECKS)
> +
>  static const struct sectioncheck *section_mismatch(
>  		const char *fromsec, const char *tosec)
>  {
> [...]
> @@ -1155,12 +1159,79 @@ static void check_export_symbol(struct module *mod, struct elf_info *elf,
>  			 name);
>  }
>  
> +/* Which sectioncheck[] entries apply to a source section decides the result. */
> +static unsigned int section_check_mask(const char *fromsec)
> +{
> +	unsigned int mask = 0;
> +	int i;
> +
> +	for (i = 0; i < NR_SECTION_CHECKS; i++) {
> +		if (match(fromsec, sectioncheck[i].fromsec))
> +			mask |= 1U << i;
> +	}
> +
> +	return mask;
> +}
> +
> +static void init_mismatch_caches(struct elf_info *elf)
> +{
> +	elf->mismatch_caches = xcalloc(SECTION_CHECK_CLASSES * elf->num_sections,
> +				       sizeof(*elf->mismatch_caches));

Doesn't mismatch_caches end up rather sparse? The entries in
sectioncheck have disjoint fromsec selectors, so most of the entries in
mismatch_caches never get used.

section_mismatch() currently iterates over all entries in sectioncheck
until it finds the first problem, but it could also be changed to stop
at the first fromsec match.

> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..98c06e78db38 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -160,6 +160,17 @@ struct elf_info {
>  	Elf32_Word   *symtab_shndx_stop;
>  
>  	struct symsearch *symsearch;
> +
> +	/*
> +	 * Section mismatch caches, one per class of source section (the
> +	 * sectioncheck[] entries matching it), indexed by destination section:
> +	 *   0 - uncached.
> +	 *  -1 - no mismatch.
> +	 *  >0 - mismatch index + 1.
> +	 * mismatch_cache is the one for the section being checked.
> +	 */
> +	int *mismatch_caches;
> +	int *mismatch_cache;

mismatch_cache(s) could be declared as 'char *' to reduce their memory
usage. Potentially, this could be reduced to 2 bits per tosec by taking
advantage of the fact that the mismatch index is already encoded in the
row selected from mismatch_caches.

-- 
Thanks,
Petr
