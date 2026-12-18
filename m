Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=2euw+dATsQwijs56XTde1rBAijV7nrOk8D56lRxWSV3bJcN1xttwTnZUcUoEn6x+Hfm/
	 Ll8wgiBD85HXYdoIAGiT3zjpOcWAICVr6w8jIrso1E3eePSPAB3wxQ7gojOFCdTNSPxxz
	 P4P5Cemo5SwEzDzmOO51ssH3oYlps7E1p8cby45fBwAEak9APEXqH86bblaJFYB9vN0Dz
	 sfRLPWyDdDQa5qqEl615hO6gcTpWrduqStTBzxFcbQmrwlW4I0bVVPYmncVIJ8abivGzW
	 DVcbIyPFtRJj6/vJ3lVklrBHtqEok3dPkG1+vSmLAtBAZPi0LeFkf6HbBVBQDr8WuwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=oioErr1z9cC+lY8VH90GeyWXlj+52E2ASAWSDs75RqyGUCqiWUCBftLOb0yknFUH7YDJ
	 nNyCqtGB2TNuworuKyoiaQPwnLbNrv2rxSms+Etydh1Cdw3lINNbROzJc5VxTRCkU5wGE
	 /93FgLWrPANT/qcwVMqFNjxl6pbYIB6htytcArRbQQzDCFIcEfGxPUZ9GQcvep6TmP6Jn
	 Y3h3SNZU/+RdIOZA034ZnhUrZ/OcaqSr6LrT2JBg4NlHa0wLl89s2g3drpHDw4XHSbCU/
	 N3IBEabf9pIzHRrpSEh4orAleaJCNPqb3jSV6bi4dXnkp4WVZ7O6U3Z5KaaUsINn1Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01875606A32E
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01875606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3088017a12.0
        for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=J1oYFSYnzO4WaAsAxfFYnU/ZVJwC9F5+kcAoNMbVcCT9GZ+ybHK0JIrY2r0GZmBI+A
         k9ic0dtMgXQJ6oN7G1ZIIEUtjf+wHf2cZooO2M2/mssRuU1ojdYQCsvEnMS9WHtJ/H7g
         GH1d1vMEdMTefeUZqcYPstSw8UzjihkqcumxZIdDcwZQqcR4ndl7JavPkh2rld648vB8
         J1oR0uvlgmFcRILBDbH7DFp4vzj+x0ZL6E3sjD6IjmQpMj4XIt3d9XoNrSC66pITyzlM
         I1Hd5/q56CpRNdC9uzWQ9eq753i69n1l+C7EbENFCiR8qJWm0s++AJjo9NCbRaa02d+3
         FNJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=84b62JNeVI3S6b9KOhYnZik5srWejWQQQdvtleK1xF0=;
        b=B3DAIH2OySLYac/azYbis8rHVzg1bS7p1kRIgy0PqOv1eIDckem9uhlSzB+cTOqikk
         oF9H8+klhVjzwglC5Nw2nJ2XOyJGkNYgpg/++Cd+gbLDxexnR+7pGEYMmW2ztbyjZf3Z
         elzVl0RjD47pPWBY1RZL6oFcWjA+ybR/w1LgAeVdnls6VCgRJkrx9sZptttuWe4PN4yF
         1AB0HM5lyLmdzs9/pmBy7H+BvXM2sGUr4D7+rtpPIi9g7kBr5QJa4eZ4Qixvdf3SXVmS
         xpO+cMqmnJrdb0lM3mfxLN/JjUeLfc36Vcosbj25x1YK0yUgsQSJX6rdrv3s8QnSLp/a
         VhJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=gkYKHvJYL1Q/5jF+n9oUYfbcf0LgFVS3EnntZq9pSUiJrmk14gHOJguNJoG1cN2RLL
         FQ/YBYD1Gfq7WK+Jgq/EKFBquP7VSpVNetbETXHL3RYn/YxmBrh3jwh4yqqnQWe7XBmD
         yUmHhuxvu4aBFeWH5Rx0wDPiSO4yiP5Yistpo6fIvrx9ya4yZQD9+2zNimeRBvU1Nq2X
         8RiQ6FQsh8r187zKxqI0yFPd5YBMuIAcFrDiTMs6keDbfXS70mtIjB4eh8Ndccu1S+zJ
         ZniCIkb7BYSS8L4QsOysA1oMuyrCPzxcNSCiUNUK5rmfmDQekfvJqT0HXluqm2fbOqVV
         wZsw==
X-Forwarded-Encrypted: i=1; AL+hErH5d2EeOEeqkloBukckOnAm/IrCmVQgxagInKbRC2oNm8XIi+yh00zSje8D04Dd2w60vsGYwS+1M15lmLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXV48AQ1S2xnLfQQeZm5/xoZI0TovFYKc0CURmuqS7Bn5Oodb+
	EKcYiYv0V68/A3LWJRQZc+lyNlGL5xrrY2Eolc5Pl+GjQgbACcFzFyf1VY4XKxLcRQ5XIpabFod
	yIjBjx2sWASDSzW3w7ziuCuJ+7xoYsIgTr+AuiJIs
X-Gm-Gg: AZFdTZfvNYFPY+hQewe/I8rv/Nv4qwoQ76j9lOsBY71+YsCsNcNQo+nFXQ3j4BHvY/c
	IOTI1E99t80HPiow4RPGQWkNa51UqvZgkjQX225iOYpY9NIwe34/f0FYjX+yZh840h4rxQyOYd5
	dv5JuQGmu7Sax7w52QwCydcGjUFU1c+u+mc4tFjri0tTTywTtjjQXOKCAYy4D5SLbnrGjJDdUUo
	j6OXUCpLdEMGgjgLx1jt+D4cxvq+XLg/Fd/nLFJ7PoNQ8asc8EZguFgpqOHrv3X1eYnP1Nu2OMC
	I/QzbYbM5vhv8mS/k7hceDVOiCORiAQSxlPBb4+zwCj1viCFyh9ZUw7+n0ba3EpK563O5Iuuuth
	+KK9hEdxeYx1esHKxSUwWZi9ymq5tOQR7puym0S9fuTyb0PaDYy4TcTNL43ojXsVBiQjFAX3dNM
	zPayP+cuDWhqxBsYQY
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
