Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797696708;
	b=ZLHfp34nQ+5BwvbkEL5kV6ytlsZyipJT8BJJeHzoxP6Eo4zfBJiOJuuhsoe3Zn4a/Fbt
	 9cjfoGU7uKd+k3G/XefZs14hsRDxdCM2KxbKDkMALdvkmlhRTHWPAhW7zsQsuaphBNAd8
	 ZqyewSGvFxzJ9Val9X109a3n56cheuLHzlojbRQFIxCu52v1OswTIkbP7GcFMRJpvJLyN
	 kiE+PKkaWWKNeoxpvpZ9HcvU4RErqxC7HNBt5Ho8SKBeXJW0YU4LlF1II1N1seV6lHW7e
	 Oi5dBiEFo+qGCwP0i376l0AvYIXbLUKsOzuHWe1jbNQ9gASpXblU+RJze2ediK7Hw8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=fxNgXypRW81uzPejZGyESJGLTgMum8zo4NNeE4dlLDE=;
	b=EVUNm4RnwPmLZMa1Q+RdWAUPtsqDsbJusG0vtq5bkAX/HO2fryL3rX0bHjIO1RYTtEmX
	 /oheypiMxbsjF4o02if8HliNXqDjLWo0UvIsYVv5mZx+YESzPjxhFH5YfsLZ0IeM5YNO6
	 TU4e/w8+y0jS8BXU6zJyj6+izIUdqvcZWzJ2FzpePwZVmphnrT8krZ3jFifx8G3q6x12J
	 X+hooffkojaXr2t2rgap4sY1CX0wnCAk53z1bKYaOVsg1MVV0ECUhHOIdfXduTIE/GuWY
	 +6X3opgrbibuUt0nJqCOkY5p4UwMqq6JrDnoWzs/yzA/YvLbgDIkjlZmiblUpC0Fk4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJOVZlOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98871606A69F
	for <linux-kbuild@vger.kernel.org>; Sat, 19 Dec 2026 16:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98871606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJOVZlOS
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dd8fa8e291so173016137.3
        for <linux-kbuild@vger.kernel.org>; Sat, 19 Dec 2026 08:11:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797696706; cv=none;
        d=google.com; s=arc-20260327;
        b=ZlQrR4oWh4eWhOlZZwg9Gvslb2jWVaPmOzr3ELs9Epyc2DUeZVFfr2Gd5E5CUVnTha
         BIW40rKYHvfei1hj38I3kL4ZZMPIoZqj5OD1/Fc2iR3hFuAsBLZAfd6Z1G22WDjErNGC
         /m1DrHzOGX6RIQRlOk1YmwHyo5vLxnb6OrK19lCNuAC3Ju2wx+gjCDHAsOfG6nB15nHM
         U6scoWQnxM8y2pRtOtPp+J9IxqBDSBv69BN7ZpMnGsA49Fh9NOskwT1y338fTvQr2po5
         OsHs06u5BbzO/EeulXCokyA21RSSPHSgrkEpdHWkc+WqXsTRplpmYgGa+Q+u6rA+0NNn
         PsQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fxNgXypRW81uzPejZGyESJGLTgMum8zo4NNeE4dlLDE=;
        fh=Wqb9DFog6Hi9vRU+iCY6xFWFIyruuXGyPsINla25Ry8=;
        b=c+sZlN+qDPiCPI4bXqglLci9SwbddkS8knbKTUhojnos0pVGhU8b6rpHkE1WZiKint
         qDUWhleSjIF1/tiFlLyDHNPgvmMESmNysH/78jZHVslQVkeeZfLWVjTybdL/IE2ljBHR
         RjHamBMZ1wPikknK8QIIE7xe8bMjtnTSYZxassmR+1Yta3lLuIExwYFGVyyqVDNqxWtg
         mFN9CbWgfs5hjyDtCClBS7sBbHCY/sSdZqwPEPzt45fffHCaHQTUwujukTW+OHxK6l5W
         RLXT8BMpqRPZyE1ZLslQy2wsAqciBr5PiLRVUlsJRJGrk0hFXac1Psnjd9hseU6CZrGw
         xs7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696706; x=1798301506; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxNgXypRW81uzPejZGyESJGLTgMum8zo4NNeE4dlLDE=;
        b=hJOVZlOSNhPsM6Djm7HWr2fG6jFMJ55f9yn5DtFD2/SDDJTXWSPZsNk3+ybaj3M8hJ
         04y8JB0lzB6yCSMetgalVtfvj/0Dt2J5s2Xah+xMMkMqGXXkVOVJD+BYzfjQhvrcwyIa
         jhn7DYwzhTWaRr5GifeJaZlioMaEBsQjyK9PQUg+ncqEv86V6ej4CKScTmM2BXBAqXzu
         z6ATY+KChQFt42lsfMgWstiW6E2axBl+lRDaFgoBjl8nKtK9GmN3FMnltaD8FcRPLsAq
         JKR6A3YEDWIc2R8dvSFzMHDoFEnpZNCv5l5h0J7g8ScsXqEdiejn8mGnZFVJprCGx/yf
         7TrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696706; x=1798301506;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fxNgXypRW81uzPejZGyESJGLTgMum8zo4NNeE4dlLDE=;
        b=lbgw1BdmjuqBcXEI/F5aGHiNiEZyOm65qdMJfAMEY0Vz8E6QyY5wILEM2wbqXIrecM
         C1EKLVy4yxLq363JUinZxbCaezwNXukoXoio8Zc9IMfcknuXpVYQeolvi4U8w9LhLYFh
         dV+tq05Bww1YmXKI7kurU4MjGOvuE6d7DoYWpnhKzC0BKYm6fI6MbVDfy4aNmDAFcpz6
         kfCmdbXJezaaReWE6oocqsxtRjj3/5XMsoxPsDLPp7Q2SoaVTWdZUzisqDu+a+qraWxH
         0C4xbOEkrZWnl0YaR0nbFF4Oqx0k+MEKFvnsyuiqMNh0HNfkWbMvl6vwhngauqylFtnN
         waQQ==
X-Gm-Message-State: AB4q+uHwhzQQEoArC9qzjmLF97fVqTK0OJm4FTfK2ifj1ERCDA8ZXrzl
	qw/t78Rg+q1kyAQD90Xdt2B5x4poBYQpqNdDtWRg+a1sdCU1ngBmVeSOn9Uw2K0RDtwZBUwwEvZ
	hnq6oHBP0Rwt13GggBlBMOj3b5JNjH4tE1spO
X-Gm-Gg: AZFdTZcT7sF28WP8Byh4CMAn6f5sCsmDPNEcU+WJm13otfMJtvVDLS0/cbJRQCvFBoS
	DmtfGydP0Clmz8heIw0P+zjJ5J1ZLz/5upzn0gJPmyREcIMcoV4QaXfXpEalOI0Nn27hu1HsPmz
	fFXXzHqRsYJEgwxQCBL6NCntNTeNYoi+rHsz0eYFuRQvWIkQ1PTacwIv0yVeHmVZJkIBd5KrKdp
	hyi6yOMJq8NZRWbesVfxYeeS14Vk1E7vwh4eP2dN9pAWl6pNX/KTn7r0PO1acRvViRsBKlLOZp7
	/eMnQI4WitIaBiGMtft0KymoQSGUTIlWSmf1I3bAY+qkGC8AYj3b8Y837S5WS3yvqgQhyL1D1jb
	LOk2GY74r9Se/kgQUS0CO/YIiQ0uFF81lwa/YxCCFG8cs9xeIq/HhlW9mNrPLhOSD7qzFa+kDrI
	bMpmoIVxwUv3g=
X-Received: by 2002:a05:6102:b10:b0:7db:f18:732f with SMTP id
 ada2fe7eead31-7dd930ce256mr432986137.35.1797696706405; Sat, 19 Dec 2026
 08:11:46 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rostislav Krasny <rostiprodev@gmail.com>
Date: Sat, 19 Dec 2026 18:11:35 +0200
X-Gm-Features: Aa3M54o9xItBkoWi-tbK9B68x7IpU4Jh-0SwZo6uv2nxQUws0RfZfbgiFjkQlcA
Message-ID: <CAKU3Xk64OiQb2bxnqDc5Q5_jv=JWeQAH3G40Rxa8YpirK46zUg@mail.gmail.com>
Subject: kconfig: is conf_read()'s value comparison needed by olddefconfig?
To: linux-kbuild@vger.kernel.org
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm trying to understand whether the value comparison performed by
conf_read() affects the .config written by olddefconfig.

In Linux v7.3.9, olddefconfig calls conf_read(NULL). After calling
conf_read_simple(), conf_read() calculates the symbols' effective
values and checks whether the saved configuration needs updating.
It sets conf_changed if an update is needed or if reading the
configuration produced warnings. This also populates the
calculated-value cache.

When KCONFIG_ALLCONFIG names a seed file, alldefconfig reads it with
conf_read_simple() and calls conf_set_all_new_symbols(def_default).
In this mode, that function does not assign new user values; it clears
the symbol validity cache. Both modes then call conf_write(NULL).
conf_write() also checks conf_changed when deciding whether to clear
that cache before writing the effective configuration.

My use case is to start with x86_64_defconfig, merge a configuration
fragment, and normalize the result. I tested these approaches using
the same kernel tree, architecture, fragment, and relevant
environment, with a separate fresh O= directory for each approach:

A. Merge with merge_config.sh -m, then run olddefconfig:

    make -C "$src" \
      O="$build" \
      ARCH=x86_64 \
      x86_64_defconfig

    "$src/scripts/kconfig/merge_config.sh" \
      -m \
      -O "$build" \
      "$build/.config" \
      "$fragment_path"

    make -C "$src" \
      O="$build" \
      ARCH=x86_64 \
      olddefconfig

B. Perform the same merge, then run alldefconfig with the merged
.config as its seed:

    make -C "$src" \
      O="$build" \
      ARCH=x86_64 \
      x86_64_defconfig

    "$src/scripts/kconfig/merge_config.sh" \
      -m \
      -O "$build" \
      "$build/.config" \
      "$fragment_path"

    make -C "$src" \
      O="$build" \
      ARCH=x86_64 \
      KCONFIG_ALLCONFIG="$build/.config" \
      alldefconfig

C. Run merge_config.sh without -m from the kernel source directory.
It invokes alldefconfig internally using its temporary merged file as
the seed:

    make -C "$src" \
      O="$build" \
      ARCH=x86_64 \
      x86_64_defconfig

    (
      cd "$src" &&
        ARCH=x86_64 scripts/kconfig/merge_config.sh \
          -O "$build" \
          "$build/.config" \
          "$fragment_path"
    )

In my tests, all three approaches produced byte-for-byte identical
.config files. I expect this equivalence to hold for other inputs when
the kernel tree, architecture, merged input, and relevant environment
are the same, but these tests do not prove it for every possible
configuration. Approach C also performs merge_config.sh's
post-configuration check, so its diagnostics may differ; I compared
the resulting .config files.

Does the comparison in conf_read() affect the .config written by
olddefconfig, or only change tracking and cache handling? Could
olddefconfig call conf_read_simple(NULL, S_DEF_USER) directly and let
conf_write() calculate and write the effective configuration? If not,
could you point to an input that produces a different .config?

Thanks
