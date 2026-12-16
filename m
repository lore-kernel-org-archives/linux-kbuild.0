Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435105;
	b=aPr8hnRI2uB2xy6CgvlPTLEAnD9B2z/DATtDRtVdz1wamfzp1Fs4MNa2wSD3BcwgOAeb
	 Uugd11jkURYClY7vkGZXx+HJOm79Ga6+McjjC9FuZBMbeDaph8vGlacC18djK3GkfMZiX
	 To1r71fbfZfm3Cx3wiuYf8NzLh3OjuSfr1+2F5mQM0nTaDL2zWj8XcpQ6/Fzl4UdB8O5y
	 SpM3UNt44Ptn83Q6oN9RxbsnG5wA6mtQ50jSaZ6Nu/Zqg1dTQLO234yYp2cbwQ2GD22lv
	 aWzd0AHZfVQ+CffioJxEhthE8kv5NUd/ySiyTtCifFnu6RlpCsgGkTwdEVRHQpriLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
	b=2ohDNQxyYOZIMYYTrq1T4fWMKYIyCUhBzmjfd1nhheuqT2M32A290kvZUjtdEbH74Txx
	 vifXf/wXSYGnllGj3WAvUbELcmNcEUrqhROcOkheSze1bvpa+NT7iQVN4NLlzcpqEYRNj
	 2OyqF+NTj1dmn5qZ+g9Zi1OCLs4qinxjE0oOWPhmPE15VR4MjKwNEjb1jIJ/vpmizqCHI
	 W4Cz0w3SVKwZL65MRUsoxbyaj0tVtMQyT7sec4pN5YT00dXDe4dRh9fhGNTWyVPfN0WfB
	 zeiH4asCOWwp7CY7BFtADH1UEBEcQiwpgTFwYRY262fAbsg3ro8kySsI8SJRuVO7H6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879C2606A31D
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 15:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so15826875e9.2
        for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 07:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435104; x=1798039904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=zPyCdNxj3ONp3yW5ynpxCw9Z9ntQhMyxZomc1UtDSfvG/byMOGxyu+thzR9E6gzRb5
         6N0NzUNpDxdyhW/tj1iG3FI+z+my4evJJMvrD0OiMev2ckipfdOv5yt7vAjLGE4qRYUX
         Mk18/EwbzzwuVHx9lSRVz8iAGJD4eUURtgOC4O1Eq8XmrLcCi+ThpJk8CEI9gRjxizsZ
         6wNU1/ChwuPjg4i5GEe8irIDgdaXSnbgA3y72zwmSOmDkjflxCGAsfbpahtDMBiuLHb2
         SZoWO4QeyFSehYdZaLTLiNIbf7fVaFsX8ca0X2udlmvS24znztWec4slDG38ZsNYg3Kp
         39WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435104; x=1798039904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=RmdV+Ymk94AR3A405R6jL6FEG2QFy+MesUiF9sPdmixZJgpZO1Y3ceoTP5pJbKKkC0
         lAJzc9u51Uhnc5sMHcsyXGtmTnJyFcldTj77bIxSs7cP2dViFiJd1/g0EhY2iwqS3gbN
         vGkkJjdqMka1M6ekvUrT7QX3XmcducwDeON5ygAHhkdUaIQXJrYXzHJ3kSyICGSUhVZ4
         Ns5Yb6OHSfM87xb+5rk41xbOMknZT73xD/FO5UuV/gak+qKQf93M8F2JQAqk0EMcocME
         /xzMpk/FTcf9ozolmbbPSXhNR6LTD5kQMR55NrTQqel9zq8p6GYemAW7uwVf/RaQLj84
         +Zbg==
X-Forwarded-Encrypted: i=1; AL+hErFolZl/EcZjoMPWXlKZIsvWRs1SsgfuDLpmwZ+Hw9ob26t0E01Tyk6QC9bkiWneyQEq3Qk2IOTQFnUk41E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLi3nEG57taRqnRq6c1FwoTTR8j8sR229W65OuQQzZJN+X+Yud
	7aqmfDPla0PWEamYm6fIW/1MeTaZtttI/zobxUyMGgMuPufd+AV+w/FW
X-Gm-Gg: AZFdTZdTtKnk/CyLx8o20a5lZuk0Xa+lmogxdIeM0QMhhrWjIBQHhrFslf56NrKmxx4
	ZBpiupRbOXbiuWzhbiZo39iiVPyDsJBSN47mRMrHQKGtJrsD1Vt6XjCkR2zwgxmQn3QpiQJyN21
	O/H3fi96Nmt2ouXAfBipJdldOpTcspwIQOKvftvy/Luwls1SkejnGC/EDoaeqUJswIeJpiElxqr
	my0qPmcrqgBnY8vmHEMK9rGseVAh/KvzaFtWoc1IfC/6EXIv/IBUdusFXu/21CEY+qaPfV70JUN
	9MjGE/LYrjxAGPl9SmlyCLeEB2sF1cSyJWenauKBsRtP9b2V3ZzvHZRIPvdqFvZ8M6lKRDzCBeM
	27JxvONkqC24YrsprSFZpaedfUMZUJ2m3WlHRQwxcobzDM1RsF9VyG6dZLdZ729GyebaUJNzCnn
	OnxbnyDFWHMM1UPN9p1mg5XZtCFwZ06UwJkVQ5xsosjthB36Gw+FxttVhxf3dbZg4nNtSRTnGY+
	HGXcHXYXCl/S6Cg4B+mX4lUojpklxUats3jIdN2E7dALisekIcjjc5KNxeR2BLm0/eyTmYyciPA
	xatZvuunUFO7MZu1Fa7Ntb5Cgk52MLE+3nHhTfrGzJn+2CXVgyqQf16rCINOGgjGlqnYdwljyWI
	ISu1enMXBooQ=
X-Received: by 2002:a05:600c:1d2a:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bd936a263cmr49471655e9.10.1797435103889;
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm31827235e9.0.2026.12.16.07.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Date: Wed, 16 Dec 2026 15:31:42 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>,
 deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261216153142.043ad2ff@pumpkin>
In-Reply-To: <20261216092130.58e4b857@gandalf.local.home>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
	<20261215222547.2715a8a8@pumpkin>
	<20261216092130.58e4b857@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 09:21:30 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 22:25:47 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > Is it worth putting that code into the module loader?
> > It processes the symbol table, elf sections and relocation information
> > while the module code is still writeable.
> > It could probably use the relocation info from the mcount section to
> > directly patch out the calls as well as determining which symbols
> > (if any) they apply to.  
> 
> You mean on the user space side of the module loader?

I've not looked at which bits do what.
But I thought most of it was in kernel since 2.6?

David

> 
> -- Steve
> 

