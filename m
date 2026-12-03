Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296542;
	b=cbgEndXeufgipyvTylG4XqYUmArdzlSGNfUVH//Lsp5J5EuIomBxHUV7uNDmTbaqReHn
	 cb21SGOM4eefv9lLQ6QL+a7gVgsJRtIKerX7lEiq6uMSLDp25HphZNuSe8kMdmF+GdZ/K
	 3NMJBuflhWMSv/4lP/sPMgWGenxW1DQNTvrZDv6a6B0bNt2i/LzysenX1NdshY0l/eM4B
	 PdXwxV7wXzLR2e5HQHf6a/SlAVDcdNbrQOeak5hU55R3Cb0Tb7oQM6Wj0JnTXO4wLcFat
	 jI9osnDHAJQg8QybrCHEhXmJA/vFTpthD893pJHO0FrRJ//svpvG0kz8uyRfGYTBdAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
	b=dj7qxOCnJOjR4Y1MpuC7+JYl0JUEvnAkBCAicx7nWcuQJ5wqR1iq5Ycg9+ZzW13YfEoS
	 3IMe2EjnemelpQqv8oxFK+Lcp52KGfaPYQga1jJt2D/BcMozgiRl68dYAGE+TssF4j68V
	 a8TMncxHx3TVcOuYs2aJMMgHxUt6Xd2EKMVKCjakTOK+MCW8nZypCgEDml1c6IQdRRm+C
	 clPg4jXfxR7zNGslw2RxFX+yfwyaHhSXxd8xR+1QzKqa5HVNRd89LjewKIWMpxH2B2YZ/
	 kpxQkYLBk31AKrLzEnkP8PFcpiM03UziWg9XSJrgNSrlihYBsaKYV51G0tB/iaA92kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A21D606A689
	for <linux-kbuild@vger.kernel.org>; Thu,  3 Dec 2026 11:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A21D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ad3ef75223so10516231fa.1
        for <linux-kbuild@vger.kernel.org>; Thu, 03 Dec 2026 03:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296540; cv=none;
        d=google.com; s=arc-20260327;
        b=PUMwKW63S72YAZDzfNNqu1Oo4PAkf/PWV0rBVKENW3gDglHpOAJCabKkAyOI9I9Bfw
         nj7Q8x86CKQgSWb/s/2qPwOPTLeWUeIVIqQDrH4Ff6TdbSzToGj/KBn7JqtxYxGoOGcD
         kM6xWvJ34mu62cEnLGzjIa51XsTXFlQtxMrPCc6B7k144lJ9GZzNfYQwx5b0IN+xe4AY
         9GnDRJl+Fp5hmy/qARhOUquauuSFoLzs0+aWCzeyfmvhpK35XkcpYKcpid/r4bwJvpbw
         80jNqNxBsO0efuLqdn6QXbTUGYip82diydATfwWUo/HazI9nrnhoxpgMYrGwQNN5Qr7K
         4kzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        fh=3paTWndNj0QZHjq9SUQ1E7RLcr/XQFtek2rLURBXQ24=;
        b=JLnPka9HfvSPZAtmY8mLO+cTcbNeW9MNc7gSXw4dx2kNCH+vClC8rDTHkIAnlltIGf
         l7YvKqYSqcYjQtpJCFlVVxyHKNeLqeTazyWyXDapFUSZnl6k20EtVE0nsbzScC9W5xtn
         xKuJC1aZygwbd0afBUvZpVpn3aVXlLuEk6k+tZShgvh3n65akYM3YJb5lJI6KWh5go+/
         L2JGXp1/9fEtQ6B/AtPo8bH7UKxUglQoyMTZF57ExLw8cbw71hhwd4YOBgZgtPSZ0R9T
         GvoqhUvUP3HDQcOay30QmY6xgRO3TQt5z5NoPVNGdgiTHXbjZp7OoFfpbwuo5ZR5haeE
         cLGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296540; x=1796901340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=pELKH6ZsRLMaihk+znibkNsdCNC0umGqMYtLP7rDvsH3W//zGEtmxR6Z1k337MZ3iw
         9XcpNpuGoXlIql+K6p0RwqS4rmIIPis2UEX3pzAF7qYPKqk1e7Tq968d9e9PC37y9Hz7
         5dlmdxbb0TylbVHjljCp9DPb9uQrzfPiMzCwZndWhtGL9hYwYEc2MaGhTpRBQc0jzZB5
         xK56GTFf7VjEWfAkE0AhH1XS3Ha31PE9/t5PgSnYuuVy5cf8bn9qx1ZfJLcrK16mfFyb
         iNcwX19/feVX6tehR2Nqu3zpuitw3SSllQ31K5DCKX9aRE1V80VJC3cdN42a8uiQSALo
         Cfzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296540; x=1796901340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=CHa/vHaPeQj+SEQpl3K0VhN1pGCrwViD9zYtn2BgKIofOsmndrYDDFpgISiRjuCLCL
         u3HrdKeMukEi71EHsapHn5dbptEHwg//SX0ZwDrKaupPw+YrtEKGbYwKyr+Q2Fyq8CgF
         8nrQWwyTz2/GBzVF9DbIRcRAtcbd1SdUryOc0UDoAeXG8IF6wISd4MVSQliJXqKdlTXx
         EbuURRkID9WWM5kvNNZ3G2qm21Jah4L2kza+tQP/geJvdb9//FhwpyGaMCpG/XvKM6RN
         znMuHLuJ6dSrXSn2Oarpq+3yL/ZwWgzV5+kxflrIjmLMdTmxqFwv16zRqUR2d40CyJ35
         doQw==
X-Forwarded-Encrypted: i=1; AL+hErFBPlUvAbFaUDVSLev2//UW/7NNfrce+vjCwVxRQ61t53wAea+m9ghKeg1DxlydTYp/menSH8SXe/2CsjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PsHQnkMpq0f7b6p6yLgaoFSFUzbUOe+MqNkfYBvt8snaAO8eu
	X9ibYn5RUInuVHQesZPaH63h8JXB+RXVLoAO8NzeSDg3RWtcFgue/EX69D0n4g2IY9o5dAYY96u
	SaMNc2XhJdH/KqP/kO/t92T96/1ug9rs=
X-Gm-Gg: AZFdTZdjuutmTONhJm6hWTvUlKUWv/aXrVlfV8CDyrE3isiFxizJgOIHkko0UaDXRwC
	rx+Y2jHV/QrvjtgabM5ABYxP+cJxYNWWMaKBKc4bROoUm4OfQqqYgZpEEGOI5Ji7CoA50b7+eUr
	L8k1LuuM0VWF+Hs6R+Q617X3bZ1zoUb12ubawbTKXtED81RkWrxaF15xxUJS9PWPeNA9I4d4dsR
	fCMRTlAYC8y/XW5Ydok3/9fVmKX9eMUcnW3XLWcg2QFKhS64DlQYZAjm7JimWSnsM+PyBmi2Agh
	tA67gdNV9arycY2ch/fTwvy9Sh9CE7RZDdz7Wqi1szwH5qhMit/DsMzLfbBrwKJYYWMqt+n1zdO
	aFjfKU1kKvqBCVLT8TFXhFfrpGhAHo0r/e5jYe4GVcHFQHg+wdf68vuhlB5Bc3U2Kqx4Sz8mzLw
	Rni71tqd7TwYQyoR1lvksJqyEcI+NC5UMOH6Bz6iypX8bXQyEdaeX66KxQlp3WhkIiZmeZcSCi+
	mLBZAmQkMe2xm1qgcD7mMFi+NeyM1Vat0MsYpZb6LJv7Q2yqNhSz23w0Q1NpvWBD2Ywk2Ca
X-Received: by 2002:a05:6512:3d1e:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c37b103562mr593420e87.1.1796296540287; Thu, 03 Dec 2026
 03:15:40 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260518130157.362555-1-stijn@linux-ipv6.be>
In-Reply-To: <20260518130157.362555-1-stijn@linux-ipv6.be>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:15:28 +0100
X-Gm-Features: Aa3M54o1BgW3b_SWqSKyFJUpP03mJhKGNsgUtnKcUFd0dpDwhy-HrkIq_CQMpT4
Message-ID: <CANiq72m8318m+hfAQYby-SpWRHfCK=Es-Mu=_n3PrvR-jTJ3bg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bindgen: disable GCC latent entropy plugin
To: stijn@linux-ipv6.be, Kees Cook <kees@kernel.org>, Emese Revfy <re.emese@gmail.com>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, "Theodore Ts'o" <tytso@mit.edu>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, May 18, 2026 at 3:02=E2=80=AFPM <stijn@linux-ipv6.be> wrote:
>
> When CONFIG_GCC_PLUGIN_LATENT_ENTROPY and CONFIG_RUST are enabled, rust
> bindgen fails due to latent_entropy being undeclared:
>
>   BINDGEN rust/bindings/bindings_generated.rs
> ./include/linux/random.h:24:39: error: use of undeclared identifier 'late=
nt_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
> Unable to generate bindings: clang diagnosed error: ./include/linux/rando=
m.h:24:39: error: use of undeclared identifier 'latent_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
>
> Fix this by adding DISABLE_LATENT_ENTROPY_PLUGIN to
> bindgen_extra_c_flags.
>
> Fixes: f1385dc670fe ("init/Kconfig: Only block on RANDSTRUCT for RUST")
> Signed-off-by: Stijn Tintel <stijn@linux-ipv6.be>

Applied to `rust-next` -- thanks!

    [ Made author match the Signed-off-by one. - Miguel ]

Some months have passed, and I didn't hear complaints (or anything,
really) about this one from the Cc's I did in v1. Taking a look again,
it seems like we can't really break something else with this, but I am
Cc'ing again here a few more folks just in case they don't want this.

Please shout if needed.

Cheers,
Miguel
