Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862390;
	b=10xIlaXLBnxBpUzkHTk/zxJqs+ihrARjSIdsOtFEoozf1iKV0LpmhNe0Fm7nYhH0cNfa
	 wWWzWRpdkxCsDwAv39c+/cG9xrdXjTGGu7l0XxkqPAbOsBVjDNORcOyR6G/dYwg+O6Yt0
	 ODqsujl9jaN2Fqsi9DgdVdk9/PSS2hydr2UGgnjVNh3rz0pH0hAv2HZySe03ah9Jdt4FV
	 zWTOCfA9gQnXuGNK9+qzAo/fchPyHvHjp6sNdDZeBFPAcL3kTbJJLBeaH6zY321ZHu9AP
	 HvE2ZvgJwLpFLxNXMwLM0FEM3do5fTlGXfOM2lhecQ3W1aLDSAmQgPowAYyrq2Drigg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
	b=5DtwGj733wn/sloQVZNJWapGZx44OZ+pzkteE2draRHgC/dYlrJMOB6/Di6YfZHSRba2
	 sFdybpFuWW3Ts+2StyT3vKE1Dcom0q4Tkx9hICdTIlkIQfUiJLiiI7U8JvURWH5mMRbqj
	 ZuK9auHcMF+Kq6qkhDSvGZ+SEBk4MVpPLe8Bbi7+GBZTsPXGnC5fIi1D9xujnNCtTn4m/
	 hsdXSpCU6s0FlZX2jNj/u76bY0iUqcO0TrZwfkqAOMvAchXrpXwwSFSCce4jPBgokjwnS
	 k5g54mrmaMFtJvij3tEFlCs5L69abZ+5VAAdAMJ1iZbcmu5+DyDa15Qf5DVm1DAw0VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B031E606A323
	for <linux-kbuild@vger.kernel.org>; Thu, 10 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B031E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so851135e9.1
        for <linux-kbuild@vger.kernel.org>; Wed, 09 Dec 2026 16:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862388; cv=none;
        d=google.com; s=arc-20260327;
        b=lzaA1IR4b96m8hJO+OuyJsST6rWtovQhl0S9dMBUp9utTxXGCyc74d15LuaZ73u0oQ
         iRwdKDBPfJJ41/D25P45RkATyrivLG06iFZdNDxSMo1m27T+stadozINQ1uTcr18C6hZ
         h3dOuhJ0WoSd5ylugYPIqJ+DaWcwxKqTbM4g+TpJzjQOaRr/s7YD8CMS4tj9EOE4zYyr
         NazYk88Qd29W1AlFsF1sqYa6ZpR6tbsTTWrTJq3xKmiyDYanHvUGVajfKra1IxqEujDM
         163hf8q2VYvAK5Ss0c5jYSz/dWkUvAltyPnru6ypv+OBndIzjc2YhmJQuX2pk88SnzxE
         YBHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        fh=6I7ohW7El+uWpa6BCG7IreHWs5He4bSyl11J2n2NqSc=;
        b=JiscMqziayuM3JWEzhNVW6z1a1Q5BWd5yowcEiIiEYCEA8UptfVzdaJGNGJuqZlfLP
         m0q3uPFVIul9My5IIMiVE6WYMaJOnEnLHxQvtgBqrNfGOjoQlxvjuqp1DEBOtNvEyZvP
         UBTZFktmOJElLD3VOkvNWtbP/Yz2//evqVEc+JbleqemJe7uwn5fImO4QL8Z3ojTOck+
         9wFW7HXpTcGYnqsGXDSnHtiRne7UQO+Uj4xlWrlpBBslnnu+GsBg9jEXIDfYg1VjS2DU
         REH1vNYxUP7qYNf96r0wLjqaujPwjcXI1kumcE0/WfvcCpoN+82x4BYwlJ7yETTOC6wZ
         pN5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862388; x=1797467188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=0RnLjTwB7hK3NGOFJk8q+9ilF+q+vnssICTlTUWp5UPvBPhDlwW6y90mZWjMLux/qb
         TepGpKrkHTNae02PxeXncsl/sI/As7/DYaK3BTYetJUfm0gn8w8rkN4NtEZvDu8VqSBY
         w3NGrw2ZtiWn3s95ON4rOpAme3YxA3iMREJ5yWUJ52wwjFIoH0Zvpc33biqFc1oeCmIc
         kBIQUJZPqMFedIAAQknBZG4DaT6ehdgSVNFuPMjiI+UOUK8OWAB02aVHDu23gz931kI0
         pDWE1SSCsw+aULBUYVTUF9ynBs7yXpoCj3ow+8yPNTZ7tJ0mRxXxDrCYLwfa+1AZpIfe
         nyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862388; x=1797467188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=tD22I1jB4/C4d267L0aNrEF6dNt1NO/YKQiq4Nde57yF3MnGUvoBcVwJUST7gVWSfe
         zNjW+pzihapWRmyrfowVoaVyd/DcqNR+qWQE2jpdOHr/nLGK/v6phpxqO4L4+WzM0uXN
         qOJC3Jb0lLAb2SfY94DBiVI1iE/Nq+CFLmjDrTs8wOR5MvE4PbxCMJZe24fDTGwgI5iN
         SgS/e21HahGtHXQTPqHH1Nn7HmI9MnGWMUM8bagKWDNgWR+ouYsQbWEsOMBZ1smjLkan
         oq7rE68EKxjJfhtlXSd4etncw/Z5UaPNnFU4amy5A+kOFaVC7LB8CY7/AnFfyZEY5m4n
         BS4A==
X-Forwarded-Encrypted: i=1; AL+hErGTTTAztOcQDspD4S+5XiLw8QkiJi93vrGLqhypeInjHcLSEoV9gUPWJnb2wj2De1dSe2zVwG/EmwKHP00=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GiMvleeGwMNgqcKojHQ8PzbZ0cKruzljaFG9KQxVW4/yznZGs
	C3ZCjJkjsUBYSFF5xDq4XOIx3pj7PTUqDKkRHUmKaP3Xh70hwPhO8SaS8d05fd0U82GsM77r5Oh
	RfeAbqxyrCfJMT8Cp46K9lYvlw/3afS8=
X-Gm-Gg: AZFdTZc5nIt5TWxUKeb53VN4iearbS8nB9SqFwaHeCedMht0q3jkeMZUmSscrTpYzry
	nKW+9xuMxLwmdTA0XwRqHpFxHbtI5UdLeTmGed4+7szOXIljQlM8YzQs3MJZXHYo8p4WQ7daSGw
	DnjGSyegrpDFgoPqP+7N87x5lCfou6UcgLoKPm5uiK3nJXHXfKhHsNLXjQeCdm4RvgMv+vfjdtY
	MLE0yEfr2obC+WzQB+TCPb07QkM4os51Tj6BX4YUmv1BFDIF6quHsKsPeDia7MH6QCaweekgbRa
	RwsgrAMQDH+8KQOOLk0EflfD9kGryeKKH6xe+p3H7AVF109rxlmPJPpVkCsKuaKwyUdK4+30SBg
	1sXJ5digi5pe3GLKm2z21bi2kqsq9vdjUWaWRSr/q21DpyyUMRqUu4Gj+oKi+2ZpUKgYVhGhMLT
	VZ0Ti1ybUSFL6Sl2rNFbx1+CDHLFZ9yQ/KEsQbj7E=
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bc0ed408dfmr60160455e9.10.1796862387971; Wed, 09 Dec 2026
 16:26:27 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <87jyli3tda.fsf@oracle.com>
In-Reply-To: <87jyli3tda.fsf@oracle.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:26:16 -0800
X-Gm-Features: Aa3M54rAI8W6lsM1EYjBApgjRD6LHXAZ_t_hChrDmLj25oc9EDM1chcosSu6ZoQ
Message-ID: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
<stephen.s.brennan@oracle.com> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@or=
acle.com> wrote:
> >> > Since this extra BTF data is not expected to be frequently used, we =
need
> >> > a way to have it enabled without costing much system memory. We use =
the
> >> > same tristate approach as was introduced for BTF inline call site in=
fo:
> >> > a new "vmlinux.global" sysfs file is created. The data itself can be
> >> > built-in, or built as a module which is loaded on demand.
> >>
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> I can't really speak to this. I'll let Alexei explain his reasoning.
> I'm willing to go either way maintainers prefer. At this point I have
> both approaches implemented and ready to share :)
>
> >> vmlinux.inline is loaded on demand already.
> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> >> The kernel code doesn't change, and the next kind of debug info can go
> >> there too.
> >>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >>
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.

user can at least enumerate all of them and have their type and
address. you can imagine situations where what you got is address and
you'd like to figure out which global variable it overlaps with (if
any).

also, why can't we encode CU path in DATASEC name or something along
those lines? or, you can have decl_tag attached to each VAR with
file:line info, or something.

all this is super custom convention, which is why having it in
separate vmlinux.globals would make it a bit more palatable, IMO

>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable
>
> Thanks,
> Stephen
>
> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> >> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> >> renamed. The diff doesn't do that.
> >>
> >> It replaces the whole series:
> >>
> >
> > [...]
