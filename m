Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934442;
	b=5Nw7eAl8OgMsfoeCAu4TrgIzdaqLHev/T1nbOFXABr5cAL5zepBP1/L7qe7XmNtgMCxI
	 pQCZb6hqrevLxDw+CNtmbK/BCXh+EglLObT2PCzmTm+uXaJSonPUyVDqj+YDk/8HjyOET
	 2biakrbmZ1SrJQndyuBzDfmnPNuc9e1GXkiXuTiwF0DbGtcwFVVqHvRsLY6sdAvyjCcMI
	 tEcH0Jv0CjCD1nBHBGqki18uDD44qDviHhwHCOxsMUFaeeKMBIJWy1/h+29zPgBHXFr06
	 0SvJtmJGaeO89+gQX9Nm3y3L1byoiR0ak8TEbS9NkThHDfUKyT2Yg2CwSqgfZFbw74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zqakZeVHMxfYj6/mhD4R/E5WkXSO3U4EPDPjF7GPNmA=;
	b=ukBEpLMeZjYPLQZnTXiyu8397ENcg7QEbr+fJzEsWHY/kStayXL/yMzA9THUtcBhyqKM
	 3r2diC8VymtBht/QdW9b09FDwme5i6dzVy7bVyzswzrJCASM5hF82NJUlvKn1or4OQuKJ
	 WPKuJ6wtkjoRlanqpMeiN0q+7EJznt1JtQNsq22PehJ3yN3QDTB++cDGp562dIMuuDHDU
	 bV2JxSHLMC1q1gSfU4XSjCg1IwzivZVU4+kGxqSplj2P/7ssWF4zjTc1h1XXo1KbOsw2c
	 5mnvE3nw/X+2FT+YkY77FtJi427NwFFlBgBjzZGK9SLyf0e3mDP48SjuEJ1pkehAMww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DLHoASeQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58443606A336
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 10:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58443606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DLHoASeQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5653115e9.0
        for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 02:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797934440; x=1798539240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqakZeVHMxfYj6/mhD4R/E5WkXSO3U4EPDPjF7GPNmA=;
        b=DLHoASeQcTeEa5mjjQrn8sooFvT2QHJyQQDT5r3ro0afLi0cwc1AsMVpxOvjoOYtZA
         L36vOjEiiD7DgOIBTqWfevRovcCmvaU44HTvSKIjPFBygBvUnBASZjfedrCH52wHXh3v
         305ZGt713m1ZxVnhBsOVjTQ9ObIQx3AZT2YdeqZDN4AEG9OFP1mVnYCpe+hJcLz8HlK7
         2VSYG8RXxzoFn21GauqXOX6AOKQ4D+leoI64uggqM/kqpBUN5z/I3o3uFBF3btWKFso/
         QfqLZEyTnkSvYl/EO+QRMF+GZHqB3GyBZNWA1IgZRBr1MO2NPHIy9k6kpgRhVTZfiDno
         Gq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934440; x=1798539240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqakZeVHMxfYj6/mhD4R/E5WkXSO3U4EPDPjF7GPNmA=;
        b=KjToFC2lx7iKIlkp4LwVnAev3DXi2il9DqyYm9Zj4Zu1nsZxN+hFvBMQmfn2pYFJ0r
         g87ko6dVuywDRBJ5DC6HZ3zZRUxZcoFG9F9IAG1rQzcl9sO+5Sqf1fCUXq3oKOAJVLxg
         Y4nR3wR1yA1uUhTbtqaHLwS9n+/yeGgQ1gsqbP+6IL4pSznvbctMmIOQOVD5lxOspgZJ
         3MmIuwk5RK3R2Xi+HlQcDIl9PKOvE0PLcued9fayVhPa6rD11fvZVwEUB+hSkZnxhbdA
         Uubw3X7KXRdd3NbJZlIclDEsgJBDiYuvNf4TWWjUwH7fGoS2363JVkOjrq6eykKmQ1Oa
         ohxg==
X-Forwarded-Encrypted: i=1; AL+hErEHoaX8xnvahrHhmfYUXMTicpbWYtzdnizaVS1a/f6p36c05keDQrJZibJwg5M4I9HY+gj6fH43X981wsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlq38H+FMCO0BObO5P/qZwHctgV/FScwJC+xdmwQ9O5kN2640L
	zG5QT+knBLlZagiqPbGAnry2jTgXfCnQkyIGHHPpBXtNJ6wdK0cuHoyg9UoN/f+dxVI=
X-Gm-Gg: AZFdTZfJQofjqGLdk0ER8Disexcvdx69DykZm0KTlwNvDQMLvfjGxSztePxIzIvlKSH
	8+qg051Z7YxpqvV3zoNrAh+FfvqSdE7+HRwoAwvLQ2yw2tSfTf3o+UrUEOfPPKQ2K3SNuS26y6F
	A9qyqXLBBW58rOYzfVjKToYcMjMeDTrXt3gAqaqPNM3jB97/3oR0NX+XVBu35z0mDHG0e78norK
	2KTIJQmvjaFpSsw7SrjKP8TBDU1iIkk+TtUKXj3B7S+/1lh4JRqxxDRN/yl8anF6vdoaw2nMGLv
	7087gPXzuCspTSIKoSs1QXsVUNQyyV4Nf/iXg5Kz6zseGGadhQ5zUCq55TiiP43TgRRF+AcMOhn
	sjCK8js9rAdESlV8TSmVLgTrabCJoPUrUJawgG1eT1F++ge99zozNtoYGAKZFzTRUGjB2vf0T2n
	Boi9Jep37W4aO2wTXtNB0FQGKTPpTICQq7yktZI+CB8zOD4MYUi93TXtbWCQc1YWndySkiA0wzD
	+p3pQszXz/pyBQREJNzWmimUpBrCjaZ8HlUwLrbXlagcfK6eTaG7FARyewRr3xIZVrrcgEypz3j
	nCz2+YNBKzWGOn4Vd/psrxKnXBGCsYyvazFdQVgHYVUwjj5irldZMUBI6cUurJDihLPgFkyzyVP
	Zh/D4IMeuDxuIc3RFD1Q31G+TFXGiKsO8
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr27820355e9.14.1797934439618;
        Tue, 22 Dec 2026 02:13:59 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm249958205e9.4.2026.12.22.02.13.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:13:59 -0800 (PST)
Message-ID: <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
Date: Tue, 22 Dec 2026 11:13:58 +0100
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
Subject: Re: [PATCH v3] rust: put C helper exports in a dedicated namespace
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 Wedson Almeida Filho <wedsonaf@gmail.com>,
 Giuliano Procida <gprocida@google.com>
References: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/23/26 11:46 AM, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> The rust_helper_ prefix marks these C wrappers as Rust implementation
> details. Export them in RUST_HELPERS so modpost can detect accidental
> dependencies at build time.
> 
> Rust generics and inlining can introduce calls through ordinary Rust
> abstractions. Have Kbuild mark modular Rust objects when the helpers
> are out of line. The marker survives composite module linking and is
> discarded at the final link.
> 
> When an eligible module uses an export from RUST_HELPERS provided by
> vmlinux, have modpost generate the import unless the module already
> declares it. This covers mixed-language modules such as kasan_test,
> whose module metadata comes from C.
> 
> Suggested-by: Wedson Almeida Filho <wedsonaf@gmail.com>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/216
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> This patch applies on top of Giuliano Procida's v5 series converting
> the Rust exports to assembly.
> https://lore.kernel.org/rust-for-linux/20261112121512.1670347-1-gprocida@google.com/
> 
> In a strict x86-64 build with DWARF-based module versioning, I
> verified that modpost generated the import for modular KASAN and the
> Rust samples that reference helpers. I also confirmed that modpost
> rejects an external C-only module that uses a helper without
> importing RUST_HELPERS.
> 
> OpenAI Codex assisted with coding, the commit message and build validation.
> ---
> [...]
> diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
> index 75374c64b8cc7..209a33e9ec8f9 100644
> --- a/scripts/mod/modpost.c
> +++ b/scripts/mod/modpost.c
> @@ -29,6 +29,7 @@
>  #include "../../include/linux/license.h"
>  
>  #define MODULE_NS_PREFIX "module:"
> +#define RUST_HELPERS_NAMESPACE "RUST_HELPERS"
>  
>  static bool module_enabled;
>  /* Are we using CONFIG_MODVERSIONS? */
> @@ -534,6 +535,8 @@ static int parse_elf(struct elf_info *info, const char *filename)
>  		} else if (!strcmp(secname, ".no_trim_symbol")) {
>  			info->no_trim_symbol = (void *)hdr + sechdrs[i].sh_offset;
>  			info->no_trim_symbol_len = sechdrs[i].sh_size;
> +		} else if (!strcmp(secname, ".discard.rust_helpers")) {
> +			info->has_rust_object = true;
>  		}
>  
>  		if (sechdrs[i].sh_type == SHT_SYMTAB) {

Automatically adding an import of RUST_HELPERS seems to go somewhat
against the current model, in which all namespace dependencies must be
recorded explicitly using MODULE_IMPORT_NS() and these declarations can
be updated using `make nsdeps`. The approach implemented in v1 matched
this model better and I'm not sure RUST_HELPERS deserves special
handling.

If having modpost import RUST_HELPERS automatically is still preferred,
I wonder whether adding a .discard.rust_helpers section to all Rust
objects and having the tool detect it is necessary. modpost already sees
the rust_helper_* functions and that they belong to the RUST_HELPERS
namespace. That is enough to automatically add its import.

I realize it is meant to detect if a C object accidentally calls one of
these helpers. Is that of practical concern? If so, should the logic
also somehow distinguish C and Rust objects in mixed-source modules?

-- 
Thanks,
Petr
