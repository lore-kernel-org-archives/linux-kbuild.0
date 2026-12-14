Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281599;
	b=kokPrakDMwTj/cx8L19rx6wGTee+sBuPTgmApQFivW3qz+OQ4j7xx+rCv+ucqi/CzbIh
	 4m2Ng501eSmIcn99SBWcsaLHa+JuvI3kLX/W9XUdGELZh0JawzRXUmzYGEMQHdqZXpUh0
	 /iNTfODPAB04FGGQ0elMceKFCotQVhTp6LlkADFJnOVnFCytY8umDSnP848kUkOVTLEcs
	 +WpzBUexx09fWB9mUOQHwMPkicZHSKd2zeJuxWi+QE84ZTIBQLUcG96cOLftBToFIUlux
	 8pFA9GWAYXxXt9MO2VYaCAywK+ajxduO2QlYCBGC4C+gjjiQbBGlqB8U1Q6ZGbcoR5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281599;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=D3mmt7mku3ttWvLy6LsQx6sBgVrCrBtnkqhalKqdBK8=;
	b=Q9valuUDenQal+A3ue/3NGVERebts8PswYc+2SXE111DXM9znAUWGPxpE9kKxyRHvMqt
	 SS1FE5yCI/63gS0lZGrL6VPT9BTJbb5vPO/RwGmFEuPoyUoQeEPKoLSwC5xDUbApoOa+8
	 OjJQ8wuejr21uC6REQ7oeyDywGpfnYdyIiS1ykkQ8eV8bBWcUsvcRmRiK+i2mUqiACrTX
	 EP0ei+jkTt51eMqlLdJNvvRxJ0kbtxaPF4GxWFy+zOn1baUiyDpupnA9KaPFyKelnnElN
	 T7B4bAWNyBpgGZliJdnCsi9YXfMMmnkoWHmjQ0JULfWmhvnlJIGXPzmDYxwVauyMeSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=s4VSeAKZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="PnqI/4Vu";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7469C606A68C;
	Mon, 14 Dec 2026 20:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7469C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=s4VSeAKZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PnqI/4Vu
Date: Mon, 14 Dec 2026 21:53:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797281596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D3mmt7mku3ttWvLy6LsQx6sBgVrCrBtnkqhalKqdBK8=;
	b=s4VSeAKZ6affj+dIeCN4dXZ4SDd6/s5T4YuG2JR3B43pcYtIqbxQtCvHtOVb+9qUmmuDPk
	FnOONFPKqCm9DspCTQauIS2eIokOXNE9gGyF+5vnJFXYrCdYEin87AZsL7qV1VhgFzAH6C
	Ovjl4+KNgUzbC3ISNYSqD4bqjN1weMzwTMSpDx4tEMSiXPe3NGnozEt6ijFTox+6vzDDJM
	BDMyoTDBFkaFeP8jZ905E1R1ktlyJJ9Eww4elLgo33DdS2MOg8r/ChvnSPfLew16PCQJym
	V00LMDKTp2YPDE1bo/crrZB4/PcWgZbrHC1WNI4wTQGHL+2qX3I7eEYzSs/a8Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797281596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D3mmt7mku3ttWvLy6LsQx6sBgVrCrBtnkqhalKqdBK8=;
	b=PnqI/4VucRrQX0e4NQ3Fk/0Z0QJmg49FqqSe+yBXMGPvTOpzVd/sqBJvzoSHPASltZ6fUO
	4WCpebnO0MI0koCw==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 10/11] kconfig: Introduce auditconfig target
Message-ID: <ayBXOn3FXUqIkujp@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-11-darwi@linutronix.de>
 <sashiko-outbox-250781@kernel.org>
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
In-Reply-To: <sashiko-outbox-250781@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:

> - [Low] kconfig: auditconfig pipeline masks audit.py startup and
>   dependency failures
> - [Low] kconfig: auditconfig validates POLICY with grep -qw instead of
>   grep -Fxq --
> - [Low] kconfig: relative OVERLAY paths fail under O= builds in
>   auditconfig
> - [Low] kconfig: auditconfig uses echo -n with newline-separated
>   list-policies output

Thanks to Nicolas Schier feedback, the Makefile snippet has been simplified
into:

  auditconfig := $(PYTHON3) -B $(srctree)/tools/kconfig-audit/audit.py
  auditconfig_overlay = $(addprefix -o ,$(OVERLAY))

  PHONY += auditconfig
  auditconfig:
   	$(Q)$(auditconfig) check -c $(KCONFIG_CONFIG) -p $(POLICY) $(auditconfig_overlay)

So the '[Low]' issues above are now moot.

> - [Low] kconfig: unresolved maintainer objection to auditconfig Makefile
>   target

As mentioned in the cover letter, this is pushed to the tail end of the PQ
so that we can discuss it later.

With the much smaller snippet, maybe this patch becomes more palatable.

Thanks!
Ahmed
