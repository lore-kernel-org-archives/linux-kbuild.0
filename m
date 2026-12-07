Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662024;
	b=M7pf4JnuRTMIeW6sbBebInBj6I1JE3oAwu2lYUsAZQpxnNN+LKCnsvLJbe17uOH5fo3t
	 aMYbc0R7gEgW+6iuLZ7FHh1yZKH8CZcLMafUzXiBb3ndt7OX13ZknIq8KZYcCTyljjF6s
	 tTAfnbTMmNBkf+E4E3lV4R9DZSBfJWvHIYk5eqVadQLVObvuULYdu7PTOqJ9yALRmScFu
	 SvmfpdSPCiJKYy5q0A5cOWXQxJxgcIP1EyrAyYs8INuoECOSrg+gz4+DVi5NtKuufkZal
	 sFXVEiluHUfpCTEQQ73KtcnDGDkVsG6B4l5ex8pk9MsvxgnEI+LS06ki3W5l+71n79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662024;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:Organization:
	 x-ms-reactions:X-purgate-ID:X-purgate-type:X-purgate-size:X-Notice:
	 X-purgate:X-purgate:X-pfmilter;
	bh=HaI2o8BO4gOLzW4jAyeBK7ybxbOz6+P94j/MjfBoaBM=;
	b=5U2iPxta7FrgECMALWYzJmJPUxzsjk9a1bKjyH8Ujt6sCLaxUfvxvVi+Xgllb/pE//1u
	 9rTiHXexHm4F3liLstoOywgYGMoWLG4d7oZfLMJLTFKJ8kwQlCn8psyhPTD2bXP5IIE2I
	 GUDMe7jGn/rLZqWojWdj/iRqNNl49MwYqh2pc5rXyQoIRj9l6NtbDby4+giPiJju0BxMQ
	 mYrZyk54Sykr6Dm5wWguTrAe86bzKY096guXywWI7kLWN7MjEWaobJvl7eL7cOum3IuMN
	 zgVVd9/iMXeAtOYJneXiVjQ7VKhJXjo2iK4FnzJ5jWswg5LsEKa5d2W/AjlNfQkqvUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=bPzABF7s;
	arc=none smtp.remote-ip=212.42.244.119
Received: from mail.avm.de (mail.avm.de [212.42.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E57A606A31D;
	Mon,  7 Dec 2026 16:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E57A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=bPzABF7s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796662019; bh=QT5+cTdtQCw0/ltuRO0kwc9CF0Z/efj8S2OSNqkPliA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bPzABF7swGtxa830o7tiOBw4xoJGXBUUC0q+NdnAjDhdcFCaWZUSoOO7ywMPmIztd
	 eYVtl6cp3Xssit5ohQyUMsJXiYTp3JKaGfZLgNhe06WR01mOsdPnGNKE2J1bF+7MtI
	 vLVpmib+a2P4cGL1tmx/v2Un0ZZwA6+0COyvfssLgyEtSN0mTZhFnzplmVMJSUtyUx
	 JRcRwDHt+A12sYHPb6ZhKbJPN+VirYpZake1Is8JNWrPjrIeJeA3SUXawW/1AnUdGI
	 /O6oO+e1qf85qkkWRRCH4uqZPrzcfaHqACQk6ezkNX73z8Xogf7htFHUc9P1fK79cR
	 TLoYYwTpYkLuw==
Received: from [212.42.244.78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b16e303-9684-7f0000032729-7f0000019978-1
	for <multiple-recipients>; Mon, 07 Dec 2026 17:46:59 +0100
Received: from mail-auth.fritz.com (unknown [212.42.244.78])
	by mail.avm.de (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 17:46:59 +0100 (CET)
Date: Mon, 7 Dec 2026 17:46:58 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: "Ahmed S. Darwish" <darwi@linutronix.de>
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
	linux-kbuild@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 10/11] kconfig: Introduce auditconfig target
Message-ID: <20261207-glaring-apricot-spider-d2bbc5@l-nschier-aarch64>
Mail-Followup-To: "Ahmed S. Darwish" <darwi@linutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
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
	linux-kbuild@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-11-darwi@linutronix.de>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203224916.118064-11-darwi@linutronix.de>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796662019-D15A1B72-9555B079/0/0
X-purgate-type: clean
X-purgate-size: 2002
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-02  mail-id: 8F988A0122  external: no

On Thu, Dec 03, 2026 at 11:49:11PM +0100, Ahmed S. Darwish wrote:
> Add an auditconfig target to check the current .config against a selected
> kconfig-audit policy.  Accept an optional overlay through OVERLAY=.
> 
> Use kconfig-audit to perform all sanity checks.
> 
> List the target and its usage in make help.
> 
> Example usage:
> 
>    make POLICY=preempt_rt auditconfig
> 
> Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
> ---
>  scripts/kconfig/Makefile | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/scripts/kconfig/Makefile b/scripts/kconfig/Makefile
> index 5baf1c44ffa2..b216761c534f 100644
> --- a/scripts/kconfig/Makefile
> +++ b/scripts/kconfig/Makefile
> @@ -125,6 +125,28 @@ testconfig: $(obj)/conf
>  	$(if $(findstring 1,$(KBUILD_VERBOSE)),--capture=no)
>  clean-files += tests/.cache
>  
> +auditconfig := $(PYTHON3) -B $(srctree)/tools/kconfig-audit/audit.py
> +auditconfig_overlay = $(if $(OVERLAY),-o "$(OVERLAY)")

Do we really have to support spaces in OVERLAY names?  If not, a simple

auditconfig_overlay = $(addprefix -o ,$(OVERLAY))

could be enough.

> +
> +list_auditconfig_rules =						\
> +	echo -n >&2 "Available POLICY: ";				\
> +	$(auditconfig) list-policies >&2;				\
> +	echo >&2
> +
> +PHONY += auditconfig
> +auditconfig:

> +	$(Q)if [ -z "$(POLICY)" ]; then					\
> +		echo >&2 "Usage: make POLICY=<profile> [OVERLAY=<overlay>] auditconfig"; \
> +		$(list_auditconfig_rules);				\
> +		exit 2;							\
> +	fi
> +	$(Q)if ! $(auditconfig) list-policies | grep -qw "$(POLICY)"; then	\
> +		echo >&2 "Unknown POLICY profile = $(POLICY)";		\
> +		$(list_auditconfig_rules);				\
> +		exit 2;							\
> +	fi

Personally, I still don't like turning kconfig-audit into a make target.

But if it shall come: Wouldn't it be possible to have a seperate 
make-entry into kconfig-audit, that handles these cases from the python 
code itself?

Kind regards,
Nicolas
