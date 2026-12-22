Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979576;
	b=csFVoud/H8ZIpXxtHYni737G2OSKONX9V08tzrUjh+JN3plYf2GJNo5v2/aVTRN9QyKV
	 dasiMSP9hsX4+7rFGMzEa7p4wBi8btfJfKTbq+lFs8/ayquEoK8EFFQrW2M1X81ENQgN9
	 OQBPeeiFEv09Mk36D6u/4hT/XhRJHQwc9DSs/YjV+I0LTDQl0dtT7TuskO3nz2tJSD1PS
	 UQvE2zgp+RGo8fwTWa4lu9p7C13D8ZtrEXugt22RXseh/9vQGNj1Ylcdrv2srn097daNO
	 yVqK4mvkXOSr3oHbErIwDDCJwtO3l0vJ8cNcx8D9dVLhx65eIt1Fp+QoXn8S3qH7Cpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zwGI70tkgDhQuaLbbxR23jPDcbYM7EMyJRWWBlAt6Yk=;
	b=kcKwQSDBS7AYevD8QESTInnBpfvw1rPmgbc+Ar6xj4SupDsjcHtlKt8MM/RwKZGZetiV
	 yG03ug5MN2+bsv+rYo098kvHDAr0bc5xZ7K4/he2mKXFCKPYpyPuns/7Q68rc9k6lq2ZS
	 OvokrQervPKk+bap2U/goNjVXPu8OTo1j9F2sNcCdfu/CnURD8heUZGGDyt+sP6r86hUy
	 fTU9L9TMhwDMi/WwqJK9ZyhGxWUtLdhkfoRVNsjCBk1xx20OK3iLTHi1IoRJ4G3yhWyCZ
	 oLPUYT1Oo+pBnc4ynbK1bT/gaylDMfonI+m75zDXom4NaPcngUfuJ3i8yO2dh6uRUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hIdEFM/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE19606A31A;
	Tue, 22 Dec 2026 22:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIdEFM/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00B01F000D9;
	Tue, 22 Dec 2026 22:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979576;
	bh=zwGI70tkgDhQuaLbbxR23jPDcbYM7EMyJRWWBlAt6Yk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hIdEFM/h2wIosdRqXnGhvacYpA56KbN86RKGpR6oXtBoFVvyes8zMYPKKmNumtM9/
	 +x0jgSFPOlxHtktTHDVnUHXuEzz13ELxVo4AifGSt0vmk4haAPMfLPIkUUzE7TihEi
	 1TJTxcVCfw8yq5VCCkHzOhoNAoq5qwe2Feh+Cczs+jCQsIKt21eKp9n0RzPJhQKGEf
	 1c5cbuams3NYUWcID/QN4op/PC8dJk6TcW59if/57oQ+t4DtEmwRPXpKiGUGS8xsQV
	 1oZs6cpOJs62elobp5kx7oh4VpslvqgdP351tjPwgx+A1WexrMR4IYw28ZVAynHW9W
	 nGcK4gnjjmTLg==
Date: Tue, 22 Dec 2026 15:46:12 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Seth <langerseth15@gmail.com>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: quote variable expansions in
 scripts/build-version
Message-ID: <20261222224612.GA210245@ax162>
References: <20261222023407.41401-1-langerseth15@gmail.com>
 <20261222170241.GA3243299@ax162>
 <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>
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
In-Reply-To: <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>

On Tue, Dec 22, 2026 at 11:28:57AM -0600, Seth wrote:
> Hello Nathan,
> 
> > .version is fully controlled by this script, which
> > ensures .version is always just a number.
> 
> That's a fair point. I viewed this patch as serving two
> purposes: handling unexpected input and defensively quoting
> the variable expansions. Together I thought they provided
> enough value to justify the change.

I don't mind silencing static checker warnings. If the justification had
been something like:

  XYZ, a static checker, warns about variables being unquoted, which can
  cause unexpected behavior in the general case:

  <warning>

  While this is not a problem in practice for this particular script
  because .version will only contain numbers, it is simple enough to
  silence it by quoting the variables.

I would consider taking it because it is a little more honest. We have
been getting flooded with AI assisted patches to these scripts lately
and a lot of the justification is just bogus because they come from
contrived scenarios that do not happen in practice. These scripts are
not working off of arbitrary input, it is typically quite controlled.
Otherwise we would have found these issues already, most of these
scripts are quite old.

-- 
Cheers,
Nathan
