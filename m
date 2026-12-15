Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373551;
	b=GdQV1Pi9X0eJFXiHaSR/VW8UcF/JSv6w/V+2Rf92rtRXRZfjC82U2U7aKU7nAw2xLPbF
	 UltTjs6qp3WF/g0i56CaFnr0u+jfhLkEdeoWPGzD4+CsjRRBEkkZiOFCYwguZolf01wDh
	 K6oUus/94j5BrBNTA6hNZAcDLW6dNty6jEsznDVIpettgAedSi4XHpBYAj+7PgWOTIGVv
	 dE4XzAjl1dwBYx9tpB3raGDov2QPJwhVdD7pkGNMnYhMr/M48xTUoVnj8ncL2/AyyTheR
	 P4Jb0B0Dlr51qj8E0M9jIB4ghnWTGS/9/sKYYF//VxoC2vBX+UtiYgwqsINGoUVwNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sv1wv8UI8XdKyzqQG638MrIBCFH3KsSsGbGT7T7r1n8=;
	b=lw0mP3qpqQ045r8lpwJZyIlvQSSKOoyaj9Bu8Z7ONm+Lxy8EtiHaqZaNcdZlfUStbYy5
	 8w/i1mOsf5e+yDPjgLeOZTsLwdf/Zd38R8XdT1rD8TGbiePe9uWSxrCSb+xIt9aO5jC5P
	 J0FeyhG9IwwGEC/oCdb5YYJcc2nCrtWdAzjzsm4d75qyIImbo2dTqTGmbL7yA2okytFhX
	 terXS2BQp++q8CKkFYlNKq/vdK3QXtdY2EaHGmrtcRqjlBn3KWI/hyeBaKNKkAmZTgKxT
	 FG/QKxgAFAVkgiDYQkm5yfq8T4P/qimYcAmUpJIgzyMkMoC1qgpbhiOlWysoj0WLIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESYuI7hY;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57E2606A322
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 22:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESYuI7hY
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso937661f8f.3
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 14:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373549; x=1797978349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sv1wv8UI8XdKyzqQG638MrIBCFH3KsSsGbGT7T7r1n8=;
        b=ESYuI7hY0sw4F36nRa35PL+b+cVX8juvKP7jb0SOyB7Mqy7PTKPPgVAx5aNcvvlF9c
         hWdkF3VPB4rAAoWMXP8b9tsl9DtfgTiwkMNrna9bHB4LFqSDXjHi89Rwg8q8iA6bWZAE
         jwvUcKMgKTQcrFG5x09R5sCtZmEQOT1ZJWugFQZVDo30u5E+0p2D6TR1t84VwX+uSdid
         wjDZgsPXavykQd5vxrhbI0DuivUEb+EXiqRRKMc+2a6unfuDWcfYoZsEzUCrfNNLONLl
         Fz0udDED5xcTVnntD5e+QUAA6g33GkgG9u/+vBCKI1xJPYFKhMtHS1Y491EVTiLWO456
         4pCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373549; x=1797978349;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sv1wv8UI8XdKyzqQG638MrIBCFH3KsSsGbGT7T7r1n8=;
        b=JdRf2JaAt9WRhBcDtwDJLjhfB0vQVpjLREV8kic4D2/c1C5atGy+2FgGy09fC5CR70
         vLo3edGo9AIbd9kHf8rIiQM/lcMLpY7rgvHSUi/Vip9y+9InvLNK1nkuGKQapNlog3Vm
         ormVl/pFFZZYuYktD8P07FzB4uQUAemLaE3L4YgAZ9jDyafR54cBA0SicqK//wBaMhH8
         DX0zZ3H7W8d9zXFqNGqSM+AnqnrazB/3zZoa/ipGLTC2LfwizYykJiEiGWPZfiMvU0y9
         CyxoitStRvADmZm8lvsnMo4fstTPBljjHGvNQ5XWhFR/zkm608xZQogBqL6x7p7151zS
         gyCg==
X-Forwarded-Encrypted: i=1; AL+hErETgrqMyBYV72rl3xibI6fZ0cBWzddqYae5b9CakacODgwFmVq8g1QxdIji67gqc1hs/pFNfPAEjE5Tmqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE6qMKhq+xeG9QnB35rai73pit2430nroLwqNfdpSXwnRxYlWJ
	xpd2vTW8yZkfEp+Y7VirQLDQKoLAVz8EfBj+dGRhQNcL7UKBdaVNd/KB
X-Gm-Gg: AZFdTZeTiZF5n1icQG5+pLjW/Jtbg8sp/Wzsvx1G/nErfrTeg0cZQMY4OKuWXiMF00H
	uqW25p2T4Ircfxi/NQpxcgFB49XQT5GdW9V5viCH+axl8sScR2WfYW8RaB0VXbOoqIrl1+kSOQe
	UVTB08cjRIl81rrI9d3itPAXjmcTxwDys1+NFtw9YxkQ0dkZWFPBrc2Nw6RXQeHNN4LMNVBzUKB
	QUQRGHIb9gv5AYF6/zCIAs8MdUxW0B77HODYpPW+HAOuM47qci1DDSiswjIvPFq0TzT2LVh5Pph
	b/hXCIId5xChiy7sM/+Nd9vrfXjQzRjupF+HcYtUhzDwbKVpvLgbxUztE39CRHNOuowgCdQjrM4
	3h7S2gQ9pIzMrCahakEqWSoiPYNsOk4AnkYXTMCOMVvSIp95hkVHvAdi4Ln3KhLM6qEgZTJIlXA
	xHalaIEJU04N5kIEvMht4hmIsF7yrCvan+NxEU9Kr+09YPiGM+RFmWqWKXbsebWPruBJDdKkqBk
	jETZkvuyxmtL0RwEoO7jhQqsGJ3ybbuAlde8W+wXDZMe/9kGPZrd+2nWt9HUrD0seiULPPkSF0h
	XvjnjeU3lTr9xWTo6baJOAkuPG/I82Nf9cWY4UD1ZkxhKZ2dNWdkBrurzBD8BrjFUpE7ijWWPwV
	q0AajkoHTpIQ=
X-Received: by 2002:a05:6000:1a8f:b0:487:27f9:840 with SMTP id ffacd0b85a97d-4ea5cea9101mr1113454f8f.53.1797373549050;
        Tue, 15 Dec 2026 14:25:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm1177293f8f.17.2026.12.15.14.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:25:48 -0800 (PST)
Date: Tue, 15 Dec 2026 22:25:47 +0000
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
Message-ID: <20261215222547.2715a8a8@pumpkin>
In-Reply-To: <20261215155952.40471032@gandalf.local.home>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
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

On Tue, 15 Dec 2026 15:59:52 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Sat, 12 Dec 2026 22:35:43 -0600
> Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org> wrote:
> 
> > What is not solved:
> > 
> > - Patch 2 breaks modules whose local symbols were removed, as with
> >   INSTALL_MOD_STRIP=--strip-unneeded. kvm.ko stripped that way has no
> >   symbol for 629 of its functions. for-next and patch 1 disable those
> >   records. With patch 2 they are no longer disabled, and reading
> >   available_filter_functions hits the WARN_ON_ONCE() in t_show(). The
> >   build step cannot help here, as the symbols are removed after it. If
> >   ftrace_module_enable() has to keep a check for records without a
> >   symbol, it is back to what it costs in for-next, and patch 1 only
> >   removes the placeholder lines.
> > 
> > - As in vmlinux, the call to __fentry__ in a dropped weak function is
> >   no longer turned into a nop, as there is no record for it. Nothing can
> >   reach that code [3].
> > 
> > - x86_64 only. The tool reads ELF64 files of the byte order of the host
> >   with RELA relocations, and does not handle entries that are in front
> >   of the function, as on arm64 and riscv. Petr suggested to do this in
> >   scripts/sorttable.c, next to the code for vmlinux [4]; this is a
> >   separate tool only because that was the quickest way to try it.
> >   
> 
> What I am thinking is to not zero them out at build time but instead make a
> new section of ones that we would drop (in sorted order). Then change the
> ftrace_mod_rec_is_valid() to simply search the list of functions in this
> new section. If it's found, then do the full search of kallsyms. If not,
> consider it valid.

Is it worth putting that code into the module loader?
It processes the symbol table, elf sections and relocation information
while the module code is still writeable.
It could probably use the relocation info from the mcount section to
directly patch out the calls as well as determining which symbols
(if any) they apply to.

David

> 
> This would keep the same updates as exists today but would make the search
> (and module load) much faster.
> 
> -- Steve

