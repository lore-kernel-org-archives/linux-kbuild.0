Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256406;
	b=wqx53iY9BXRdM2r7w2jgFo6V5qyvXWzZZ/SD/cMhjfNE2akH64oiSorOmwLYOhnIPuTe
	 ZboiHSbrx7FRrHLqYBicB3pPghkStoknQPENE4+zSlyICpaQ2S6xAkR3QxyvxckZJ+Ssk
	 GOqt57P9J4ir8Z8pemem7ju7dY1Xbf3Rd7d0fmRMMok2y9Z7YRHWZEa2BXmab7yLl9rzD
	 uKrnlkq3K3PNAfaxKf+e3eUMr3owTN4dDWOHaZHxWocWBtSB91HmzLah+1z5UWAcR5RS4
	 Aefu3scAwOza3UakMzXH/uO+3l5fI9xnhwBvDM9VksUOsDHf1ztYJ5BgXYQSRn8b9vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
	b=uyrIFoLyHqa90jWJ7+vu+6jh5C3gTHeqCpmRqyHvMfb3uXW2r3Ckm/yT9WMEaSsh9g0o
	 YAqMQVdmMz2mdibt+SUOUuk2lNLT7OrXvRj4S94l7sQuKueM/zqtIJp0yIXi7t3VQqKS5
	 3TgtAYB/pbUCksQuKi0CRqotivpaxnagA+GwUMGTUjTGGDfiQA/396pTJDEQHfDauKum1
	 IG9RSlvpu2YIyMfcNbJ4/p2NQzrhiGE/f8A+Rxtm8ym9FEXLF1bqXZlsa2Nw2bd/Pbb4A
	 oYc4rDJLCGq3LoSYcdmQyzdu750yrkMXfxIleIlhLjgYc/eIVtaYjVrTj4GgHeqO7/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNG5XAru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96384606A32C
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 13:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96384606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNG5XAru
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00c727a26so194631e87.2
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 05:53:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256404; cv=none;
        d=google.com; s=arc-20260327;
        b=czPW8k2zBAGE3lCGK2BzegVLQpNA+9sfHWAa+hlPCXhXEruGAJp/HGl7GSD5ZF7ovm
         Ll6wyGjJ5JcS3jWVE6mK+KR9uSwozeA78v90GhU9dIU7xJubr+mqy1cyfuohV5qLfW8R
         zrNLMV/J1I+1usGR77t42VVBtAUrpkTVffhfPotsvt3J3kF02vNboKEHbJiGnUhsZGIj
         G9H6Hba4cms4a5ZtgQWPQ5t/kKRxVMYGN5NMW0DPFa3ivkYFTYfDpw/1roOb6L9jYQJe
         nKcFDhZ0wr2OUIRTYSkqJwtwz3cSatH3uwMooBN0XFi+pSrTtCGGt2ifb/ZXl1/l+yG2
         beKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        fh=ICG71hkHdNAD9YV981kvTnElHeUEGXQSMxZ6jZsH7u4=;
        b=qFmuX1Xts2PUUpcKUY0fWgt2S5sIf65EdnWN+/Z6HmBtLoxyxXdS/AhsVCL8xvh9Yd
         cIklj2P1dLlORLCUQLa0i6+9mxjVxAN2BASB5O6xH0zVIa8ZV/ojRJjbYimAV43AXEHO
         qtSR4xmeKTvngYqug2vNA/mg84J1iLH9up4rP70Fggb/ngUY8kFfL9KsuPm36x6+ZbwY
         tzelidmZJnXHWu5NMOx3k5NALADyGWMgTdYbYn0/nruiGxm1kM40fdYkT7xQPb+orhze
         YfDvf2ZTyIr/w35PVbzTA0BADMDJCrSCYQGcUtwffJNOnsPg3MqwXo6EbhOiWRFXE8LC
         nYUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256404; x=1797861204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        b=nNG5XAruJz8tP3nVlZ1iaDIO/u1HD/IGcUtgboXCqtoCJhnxzGErW93UpwuofEDZp8
         WUSMndZMKy+1T1keClbZvPciRn6wdnxBHUqGt85TqqcbVRrHf1XqmPos5Dxx7uSP6fSo
         XNpAACw8rDJ9SrXK4X9oLDIvk72xOY2P5juSMPGKE4LqVsNlpzEIhJLWQg1Z8Rz6v9EM
         q+dr+khp2ZS7vBwtz9B5YErOpXaJr6xaO5gXuVkNjan8wzEpTh2qwQd3vKQlLObd8WVQ
         KYQ5hE3ncdlftCzYfzTqQObyipJlRcUA5w38Ma3br2b5Z8gZ0sqPPEPYA9iGO+QuZSgN
         VUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256404; x=1797861204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        b=HhaWlBCaAFj8rc0fW7x4B8Bs7G89ugCM2tnigAu4Q4R4Rsfk8RfRWHPKbfGjJZ5ZZZ
         BS5H12Fx/1HC/wxYRMI5WRkbDg+YYnmttuM1bLPz7wODpOP3B9WUsu5hE7YwdSZWm6ez
         i3T/N4fq2j3FgjZ0+3V1jsfmBaueGt9aqO7WHC8MYj9XQM6qsze9G0FAYyiGEzSXHv2O
         nCs6/756LajVDYbbvIVfatvnjQLq6syRNz0bVp4Phiv0XEcrWuU4W5kshDX0AcUvmHxj
         xsgIyWcB99nlLjoeZoDF1aSZWpvoLhnN6gBCxTuuvve+9RLmVEhvnNGVpt1VDPKaIgvk
         t33A==
X-Forwarded-Encrypted: i=1; AL+hErGEVZsGH5igLPwS1E5VbNXJ4NGrnLwYF2TeaokRJv3r7MfV8/HwHi+WBYYuUfsYjQopWbvU8LLc5MNV6s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpesYJS+8NMQIOl5naj/W8+baX/5yu34N+sUg2ETOlxTyG7myw
	CJAqtLyTZSJ3H4Mc1gZWe88HGgttPUoMkwUzc1EVWqGrv72iwMag71v7avHZ7TPqlxbMYKhtJsL
	vmdV1JvtizmmFigCC9PJIRa/kL2o6SX0=
X-Gm-Gg: AZFdTZfZtj9reUvDxav/kUsUAXbhQnyMqAbGMaIlXqPsvUaFVMTKMhNs8RINAToN/rk
	JMpkZdTu5/upZWlyfNhCTmsdmAQMKkzLfqJa9X65Fwclu9s5LQsCbVuTN/Jm7G6F541eAmlFM6Z
	RclJhwImm8t0EfdV790KeGzGEDEfFNBxC2tUO80hCCftAaiT7ttSb/DOiSUu7uMsVPBn6cJpOiC
	24AL46OKQtlZMGJpLcWKzC0H3td35KxuGI+C4CPOBtb71ale/19KyUbjreHPC+wba4M6fUmLDSI
	YSZWw9LEABbL5y9tjg7JgasG7ZVky3x0tR/6Itgcex1MMlCDCMvZ/ehjnwL6FgHI4fE4lacwDxw
	GE3yvVBl/KtWBC6Z0IRjRfWQ9KKMyi5SQSiXuEThb9cDFcuOaGSOezuNg5tAHuTGYqMdNcyCrc+
	ALktIJmBSwWFBdADO8Pg4kSKZa9XxbzjNiByCyszi/GXqUeCz9hpcLoTaOrgFwr5mq2x0s62L0w
	8yogqGmCRniOC+rD7eyoSidusXM9ja/Up0Y/Dp0UIV6ZbV5zQi5qP8IOHZeyo7jvDHCOFt2
X-Received: by 2002:a05:6512:61d1:10b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c51bdcec2emr1106648e87.2.1797256403621; Mon, 14 Dec 2026
 05:53:23 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021223.716905-1-tomo@flapping.org> <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
 <20261214.224608.1872085532016545707.tomo@flapping.org>
In-Reply-To: <20261214.224608.1872085532016545707.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:53:12 +0100
X-Gm-Features: Aa3M54qZvNlKwbn0wGFVwtBqCx2g4QAe7MWHV5DBcaP9-2x1vhMLYmm_GWz87C8
Message-ID: <CANiq72n_na7naaKEzyfLc_+hxMebD+oDtLCYneZ2_kyY5nJv6Q@mail.gmail.com>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: linux@armlinux.org.uk, ardb@kernel.org, chrisi.schrefl@gmail.com, 
	ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, guptarud@gmail.com, julianbraha@gmail.com, 
	lossin@kernel.org, nathan@kernel.org, nsc@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, linux-kbuild@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:46=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> Right. With recent Rust versions, core does not call
> __aeabi_uldivmod() to print an integer with `{}`. If you want a test
> with `{:.3e}`, I can send a patch.

No rush, of course, i.e. we get it covered at the moment one way or
another. If it was the other way around (old versions instead of new
ones) we wouldn't care, I guess.

Thanks!

Cheers,
Miguel
