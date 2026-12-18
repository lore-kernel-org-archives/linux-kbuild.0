Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552046;
	b=ATlkCsLTbWcYI53VlnFL9Kkukc7nz+hcMukuD14iwpRjCp/v/RdAjQaAnECBFFpGY3xO
	 VnlGAcxMel8RMBnLVyHZpX2VLK6T7jCJiWtCKbl7i7D8sgR5RWCutHvBvRVyza1OUq74W
	 TlR8y46H7PMNB6i9LiTcvY5GwrUklzqVm2D+PiPcLJSxxn64iAYW6LWosU59wLwxMeHB4
	 jxD2nY8tUB34ju9t8H0HWfWx7NYqhuZA10L/ivzkco/8/qITkqTtOvGvpM77yoWowOSdB
	 8j91lWZJ9RzjhwWJVYHp1hP/6viZqR8h43PPCfJRjSPD6p24xAzFLE2vtMxp9ytAjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=i9XcAvueAfnf5IeS1GufGaILnQhs+8gRfrSQB4jDbk0=;
	b=agxwNXmPtqFoHMnhQH2c2f1tzTHTnoOzgYZaTA7EE92DiWdWrZRvuOPtwNiiT9s4eqeZ
	 agLxUwKMkCJ6VsfOnrTWE8yKbBcdeiL9sTYPWVluIFdeGiYQRbr/MdZv7Z97JSDh8nJM/
	 1twjJlZfh3KZsG5J8HqlvO1FHtOYwq3zwlWOt8Mdd3hrAtjK9S+K+p4TV603BRb1cyscT
	 Ji9Day8zM8HYHG3E8SsOzuNNUAYmFP79NziY5wscTMXJgRulo32HXQYKXmG+6wQOQCzzO
	 jmRoUMNXgJEFl6nXqRo4hf76vbuFcWJO/M4sspfTOjjcOeWbe1mrtq34H4+g/U/gXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WwgktOVJ;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C535D606A323
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 00:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C535D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WwgktOVJ
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso1711631eec.0
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 16:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797552045; x=1798156845; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9XcAvueAfnf5IeS1GufGaILnQhs+8gRfrSQB4jDbk0=;
        b=WwgktOVJaaS+UmB3wrcBNyI8sScwbhsz+FTXgpNrDTjNcliP8UppGgcL6F6a1xNwxz
         xW/k/QAjLYG3jHiXmWhZC22zqd/hotfcaImSsvEMzkSsPF3NX+841xSzahbBSs6ZSTSH
         aRCf2tB/I3IvSMFRALIgvQIi/Mm4Jqo+K50uUJ6UHzmAs8a4UqiQiYF05kecpOSko1Pd
         ipDNovwxIv4Q7ZAf/k2kMqlHH/YLvX43aNVvKIotw78SjBJ1SVmiCHluxb4tWMm5REkX
         iMr36yvB9Hcv5b3XDd1WSurWXH8Gyyc3apHCr1W0HhnpogcW15pRN/w6qWB601GDSmwA
         9okw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552045; x=1798156845;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9XcAvueAfnf5IeS1GufGaILnQhs+8gRfrSQB4jDbk0=;
        b=P6gSDkLbqYVzWghlNikqValq1dHiPqmVhjhezNtjDCOBhUrEsmdU+1eisuSy1zwvRr
         Tktx9AJ1TgXfmRcTDfZLbjEqTDdqDEOk9J12KdZmZNbt11xjtoXib1gYUWIacCAWi5Vf
         7rJdbhOUJcL6dbBPV6vxebW2Sti4u6WpDc+lfkLyaODCDb650nNc0pFTOrO1W2q6l6EB
         0GfERoJFlKwiHUNAsTbDoVml9Z69mnNtw33/8QeHJa4+0vVASPBfDYabrO84CwYsQmhJ
         UDx+o71wgOKk+ovSmrCoa12w4NeKbZKb3STAIG3OXpdjo6+16gTaU+ynuOxmwT/hj9Jx
         rkIQ==
X-Forwarded-Encrypted: i=1; AL+hErGRoWJeIK47GC0HSsdYsIAO1ek7/dWa++ATCJRZKzAr3cg8lr3ziTR3SKVvtq9nrnRvxgE2qUoPJE620P8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQoJL99OWLThAoLuqTf01B/3LQe3qBbhPt5x3lVvfIJjXavYhD
	BwK6/MpW2Dd57cxAb1Kfymq/x0/ZvE2/U5T4wCh+R0SGZJMGe4AMHbdB2AF5pGrOv+t3FR2Yex3
	ljFs8
X-Received: from dycnh9.prod.google.com ([2002:a05:7300:ce89:b0:387:484b:dc7d])
 (user=yabinc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:72d0:b0:369:d8e1:7bb6
 with SMTP id 5a478bee46e88-38a84dd0d7amr306990eec.25.1797552044440; Thu, 17
 Dec 2026 16:00:44 -0800 (PST)
Date: Fri, 18 Dec 2026 00:00:43 +0000
In-Reply-To: <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201230228.579036-1-yabinc@google.com> <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218000043.313529-1-yabinc@google.com>
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
From: Yabin Cui <yabinc@google.com>
To: Rong Xu <xur@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 03:08:14PM -0800, Rong Xu wrote:
> On Tue, Dec 1, 2026 at 3:02 PM Yabin Cui <yabinc@google.com> wrote:
> >
> > The patch, documentation updates, changelog, and build/strip
> > verification were prepared with assistance from Gemini based on the
> > problem description and proposed fix.
>
> Do we need an Assisted-by: tag? per
> Documentation/process/coding-assistants.rst.

Thanks for the review!

Commit 1e035297ffda ("docs: remove Assisted-by references") removed the
Assisted-by: section from Documentation/process/coding-assistants.rst
and dropped its handling from checkpatch (leaving prose disclosure per
Documentation/process/generated-content.rst). As a result,
scripts/checkpatch.pl --strict now flags "Assisted-by: Gemini" as:

  WARNING: Non-standard signature: Assisted-by:
  ERROR: Unrecognized email address: 'Gemini'

So I used the prose disclosure in the changelog instead to keep
checkpatch clean.

> > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
>
> Do we need this? This is a size optimization rather a bug fix.

As Nick noted, keeping Fixes: helps stable backport automation pick this
up for older LTS kernels (such as 6.18).

Thanks,
Yabin
