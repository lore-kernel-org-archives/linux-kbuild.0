Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224317;
	b=cJgww1gK6U/e+0GxBGdJYdtLigyDJl/ExYTDrJItksZ16TKPVmXrG/EHBrIJy6XHF5k+
	 O/CL4aad2vkzkjcldc3l11hCEejFD6NOUFr2vYU90yQfwtRr4Nl7BIrhyhfZsfW2QasZw
	 PchxN03fo7TqsYfX+PPyi3GwD5NWaqxvubpoEg/xZe2oyT/eHTaJe374/gsRaZjEAj3RQ
	 OCNkdLsrv/yjhxQAg4Xz3zm9B9MCvIu4BQJ0QzgIbycBcnZHahG0Gx60C2aDp4hD8g+Gj
	 HIn1zbWic2JhClLXk/K0F+yDy9mrrTHZVWG34XJ+ug1dOFggfwXOlDcKQroR0VguJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224317;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7w/Tv0871GHMuj/dwb8ZRYAS97BE4Btv0Dja67XojIM=;
	b=rTFJGPja9u5PX7E4VJGiahD0mb0R98H38Dd0k4+0QoaZUo1lKhyWNLlZBwYuJsWR71Yq
	 IaWhq5igleOrxPp+eZbNuGtOKOXs6aQyc7hK5fx5BZFIckskajV94d7xxbrsG7nPhXdn2
	 NzNzgnqt7wQLRlhVFI+RFznvU4ulWp9a1yMZ2vnIqY9eTywMUek1ELaKB24mbh0QAXosQ
	 RZwXckI0G3PZ6KbJ5SoLggJGdVaUMOTxdD7iTh6xwQZgOB2TW/ZJMGCpUeCgLH6N50LLn
	 du6PQ6+WKutvEhTIulxc2o7ZJDXyB4lM7ufbrj9yZgCnPYFPavsoNab45e0UYsNm6nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZn0nnkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90355606A32F;
	Mon, 14 Dec 2026 04:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZn0nnkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB051F00936;
	Mon, 14 Dec 2026 04:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224317;
	bh=7w/Tv0871GHMuj/dwb8ZRYAS97BE4Btv0Dja67XojIM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cZn0nnktrvdYd4QhRCmt6s/msdJcE0sSp+xK8QCXmmyT14yeNPT6Je7bLiBk0Om58
	 xPek1orGKJyGj+sVthb4b39PBLLNclA4Huw+QQ1+qqNaPs4AWUjCpUeTU7OjN6FShu
	 zMW4TkdX+xvRbdK5FWeI8s/wLBDeDFR7DKFJlvOV32mzg2BZYBkK9MBuafRs0JEN0E
	 In0eEBTxeGvef6QYBdq+JXXLnBtnIBc4nYiYcKH78vXU8r2CavuK75yaeCsYtIEtq4
	 fKwirJgbBinl86YW8AE0kYnOuUZAXKOCyEPgt65ofgdHCPJsAZcTb369dIyBjRwILk
	 TvoQbn9xAuXmg==
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] scripts: diffconfig: return failure on input and
 argument errors
From: Nathan Chancellor <nathan@kernel.org>
To: liushuai <770722922@qq.com>
Cc: nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>
References: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>
Date: Sun, 13 Dec 2026 21:58:31 -0700
Message-Id: <179722431132.5840.8805304190083202042.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=684; i=nathan@kernel.org;
 h=from:subject:message-id; bh=aR8ExPrD9TylQFvV+gXYr54W3oEk7BQ/Isz4/GwoT9o=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNny5eXf05lW/vO1+zjRa+dJw8UBU84s33RIkvnjbOtcl
 /BZc6wEO0pZGMS4GGTFFFmqH6seNzScc5bxxqlJMHNYmUCGMHBxCsBECp8xMuz589lE9uuK7yyi
 x1d3CzX4b7z+miPPg8+5+sKkcovgpRWMDAsvdE/l6N975EZhbWuhrOaH9O7dX3dPuPJNhdX9u+a
 t7bwA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On 2026-12-12 18:44 +0800, liushuai wrote:
> When diffconfig cannot read a config file, it prints an error and
> calls usage(), which exits with status 0. A caller checking the exit
> status cannot tell whether the comparison ran. Passing the wrong
> number of arguments has the same problem.

Meh, I don't really think this matters in practice, as I would expect
users to be using diffconfig interactively, so checking the exit status
is irrelevant. I think the fact that the Fixes commit is over twelve
years old should be an indication of that. That said, the change looks
correct from what I can tell, so if Nicolas wants to pick it up, he can.

-- 
Cheers,
Nathan

