Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531295;
	b=R2N9V+x3rdqfE1oo4KlTe8ZY0i5/CD5QGveYHTUmD9+GhutKRXQvkGGQt6zrwXqzK3Q0
	 8XXo4O3rYpFai0RMCK+KfzVVm4oCSll3XejdrYtP3vz8GUIUQfgNfP3UjJI0gIgrl8VfG
	 haDQPqzLk1jFXiZVqt6eE0Gshe7hKMaPfjcEzXs8P16DDxzS3DGkM0AlWRJ3ipdZofL7y
	 tk9E/ud/v5K9bkfUmRdXqdmJnFY5Mtkkcsu7JOw/DBGzuAuU6aeX19qEIE4TFIMHCfzi9
	 vkfjnZHaVwHAyQglwPF0pGimbO8HrruBHlfOx9i5Hq9UtpRyNio1XsYwMRvHwh6WWWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
	b=FI7Trgo6HrOyJbQkjb2xbH6/d9mWiKL0FAwHsFPtFRiHJTOVoVRLZ2c7/QLlIJaL+v5j
	 X0SmNjCGfe733Z5nZ4F2sRXJPSlOZC/I/GAG5LmgceZNgp6THXZLfB3eSeS+lbki1qQYl
	 J1ta7U14qr9/qgsZ8Iztp5a8nIvtTNtM8rafKcY59Eo/FxrMbOFb54IMuFYbroTyIQ28r
	 1QqcslCDDccCcmnUSZw+ADL4nCazxZY3yhmOIWibrtKII+3md7iiV98DkWKrL9NX2Go4N
	 WlFEM0/MereeLe5e4bKkoJqkvvlTxWWeU/YG7NjIlw7VxC2iFNARCR1c+lJ13RcU6pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pB/kI0R3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5760F606A682
	for <linux-kbuild@vger.kernel.org>; Tue, 29 Dec 2026 08:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5760F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pB/kI0R3
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a36929ff2fso1346705241.1
        for <linux-kbuild@vger.kernel.org>; Tue, 29 Dec 2026 00:01:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798531294; cv=none;
        d=google.com; s=arc-20260327;
        b=CvP85W/tTvRWEvhnXpG13OHBsN7lGOhFHeHPk8YfsoYoqb/mWv6loRLxGDgydUuw5R
         xw+fcuYP1uqhtZKW4WECPLpVySGdxPxGd2AIKdihakXNkJlQXn5zajUIrzOCdcN6YUe9
         509Zn6rQERQLHI8egpUKUXaC6ECBZPtjAALDX9TMFF4CriPx1IcNfY1GrduP/bYebIfl
         ngZGqJcx5AFbuVjERjYppVsgNK1TMaNLYnovNQr1tmalFu4354z52fY3KJOPbaPkZV2O
         CJ2bRXqERTihiq3huPtrDgQY4qViQBlFNlUw3ilel4i3pEMbE5kA6FOErYMKz1A+sUt9
         Gu9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        fh=rHAQZkg8MBTEq0Dc5DHZ6XbOeazIrvOjVwzUq7Sgvrw=;
        b=OIw2ihzhUYrTPbnC4Pr6KDBUjQ5E2YWsUiV84roxhZ4DH+xA1v8pWGEgj1Y5r4NiGt
         tM0nOlNYysIoA7LyzRTxbEYlDODlg2oebS+KDU1SFz9O7DzzHpbcbUlB77QX5SVXvYVM
         tCamibHYtSni6+B26/xGnnh+1H1YETVCipVQgMlWhs+OZbN/U0Gifkc8atYcBr5pm2eH
         0a6kxd9LwT6lKbI/njomJg6qinjCwbEfVoLS0ttjLa+74/Eb0A9eAFEpuKfUZvz0A25Z
         5dl7pKddRIGAYiAiI6JHcXx8n10oGdpWV3jQZcbOQUOsuSMPPdmSgHr+iV78IQ1OGP0L
         Uisg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531294; x=1799136094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=pB/kI0R3ks7KupS8xDbn04moV7OeVNrheSuY0XmCZ22plLxkpRhTJHVXEiLi3yVyxP
         sdmmDHgoLQlcduYkxIXX4H/2qHyfuzhtlYaSzUx7D8PqkdPFZxu+4bw3DhLxfFrj/F5O
         X+7ft+QaFVJMsh0vF6M1CpNOjNQMU5mYSJNwTcqDFLJK3x4AgsRjToo9a0x1hLpfYpAz
         5/8DC//SeEKuMQwJ7i9BP2OeJ/P7TJzxdfjKOLYWcO3mJt2mD+5IOycoGfRk/V8H/bbX
         7S+4yBrRvTHsqvvKIDUFCSYvTbKrxV2AXatjGxUCqUiWcF1caj2sk1gmE11mDgZTknty
         K11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531294; x=1799136094;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dc6Pz8GAYEUIp61BBTEjdwHqTFgFirVNXaWZjJ4ka54=;
        b=BOZj2uLDQoDXWcLpWeGdP1hY1yaRTk5eXC4g44g2LzQ8Avogfbgx3NUW5rJtVlkbbo
         pJLC65zFkyFFWUt733nh/Yotd14/TF1+I1Rr7eMet90bvv2etmSTYtT0kjwRvf3dUtCI
         u5Mtfsg7Ipqei2bY8gF7Z7EuGb8knJUpD5tf7cvylhpkEOqCL7EHwziRBKX+bnm9lX9D
         mvo/Wdxx4Kao1EWXNh4s8vHWVnYfN5QcBsDqGCdHtAqm/gqJgtjk87z3cdGm564sXgfH
         afSwZJE/MdFbZ/k0wrYPL7CZEyHLUdX3y9vmm3E5z7ffmppZkTwvghMnpJFhwXyCgPcW
         DkqA==
X-Forwarded-Encrypted: i=1; AL+hErFfTcnop+CX+mpBF/p5o6Yc71teCYBbL5ORuf+932bRqby1y0/q9TOb3nm9E4kfODGw+KUvIflriHd3CRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvCsHfy6F+41fHy0UXYQzyA2rqEYg/NUH8rg6Vj8NOjN+eCmHY
	ujgheEe+3HwzPDwDL0auJMwBoYmctjErc482sF30osiIYKBjyu4nV2qtPDjZKdY4hWu3ZNUE8jn
	HBFbc3DLgERz2MddtdjPe1e1FejZVIOc=
X-Gm-Gg: AZFdTZcAZ0pNLwUGPuw2KSG84K139+BykLKYVbJ0rozak4kXANEvWJbp9MuWgl7v9Tf
	2pUuIVXJngXt9Dy2LN3IhBQHcHG9zzboHEEYt37w/qah7cD2+FjhXoDdA2tfhwTbkPr1y1I6chn
	FQWPys7U8v//6iYkztzu4IOKr9nZ3g21LHPrm+WFVpqbkpozu31/r3ffmpbLBYvvYw87qVRtmq4
	Vp7YMAhn2VQt8T4zToHYGnlDfuFym1FXqfICnnZPCYCo26FExl8LvsUJBdRCh7LzMuXE0WNmffP
	J9lkLD/lRYKLTsT5UU8nHz9Ri0dnR22y5IC5H3PUrw0H1i++ogIy/o8zDe1dwMDdc6yKp0v3DRS
	eX0lwtllaxBxgxqoPMylDLEJa8D5Hji3xDzlih6SrenY1ZURxoN9HGErz0pS0dJh51wPyHWQzdZ
	DyHMfx86RCCWojKT9oqGWXRXDN2lxbmNqm+WhMlQcdZX67qMev54SFelJLf8L7AovsQb06AKn09
	hCJDyYfjXfxUnECOh0N45VvrA==
X-Received: by 2002:a05:6102:5112:b0:7be:37d8:1567 with SMTP id
 ada2fe7eead31-7ddbffe557bmr5624591137.10.1798531294144; Tue, 29 Dec 2026
 00:01:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:01:32 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:01:30 +0000
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:01:14 -0800
In-Reply-To: <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
References: <20261123-rust-helper-namespace-v3-1-b83e2923324b@gmail.com> <f87d7267-8bcd-409f-aba2-53ecbb8355df@suse.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 00:01:32 -0800
X-Gm-Features: Aa3M54rZj2w7EjiViWnWnUYrTbrgPzzbcIPwe2doaSOuyObPzQJ7qyPcvQFHTtY
Message-ID: <CAKHwh-HAbyM9TFbYS+nVp-Hj_8DrvTu1eac2S8h0WmMKjLhmbw@mail.gmail.com>
Subject: Re: [PATCH v3] rust: put C helper exports in a dedicated namespace
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Wedson Almeida Filho <wedsonaf@gmail.com>, Giuliano Procida <gprocida@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Petr,

On Tue, Dec 22, 2026 at 11:13:58AM +0100, Petr Pavlu wrote:
> Is that of practical concern? If so, should the logic also somehow
> distinguish C and Rust objects in mixed-source modules?

I couldn't find any in-tree C modules calling these helpers. In my
v3 test, modpost rejected a C-only module for missing the RUST_HELPERS
import. Linking in two Rust functions that just returned zero was
enough to get the automatic import. Both helper calls still came from C.

I don't think it's worth tracking individual callers. Matching on the
namespace alone would also lose the diagnostic for C-only modules.

For v4 I'd drop the marker and the modpost changes, and use v2's
imports on top of Giuliano's assembly conversion. With out-of-line
helpers, module! would supply the import for loadable Rust modules.
The only manual import I needed was in kasan_test, where the C file
provides the module metadata.

Miguel, Petr, would that work for you?

Thanks,
Peder
