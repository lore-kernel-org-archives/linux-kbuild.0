Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409882;
	b=b9IVVxyfoJBo688TwBzUBRtyDQsVx+ZqyRL+ZsBg7P2UXsee/+v8yxjuno3Yfce5VYh4
	 vTx5PxKp8uWvtmy8vS9vhXmIkjOS1S9DU7QUFC7aF5Id2peRSCZ+dJjK+mMc2OPadN4Jd
	 M/lL+fwo5O2szgTs+uRq0OS2gxL7VMTtzwkEnR0lxt1UadynyBjTSYGOORHrjzg30gond
	 G/N7PD8NI/7/VZCMZq+b3XuDJ4x6G5PsaI6v4VTtuFK5ogpMSUXee9DUH4l13TKWyu9eu
	 ot05Y6LgySy5qFDLt0VCDskVnEtQzg/eq2T7pmE8DrSmwMvTn7+sSKx0xvFCJko+URw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409882;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3w+o2zYFy5t1WDZYzn5odXDnevBBA2F9O6pbvKmvchY=;
	b=oiJIKU9lm+zdYeJC8L3phoyIrfw1L8RVMOQ2iFdufDkCdb76Dw4Uu396VNSstxLgz3ha
	 ccWM8AwRDsnoxusi6AnvzkEdq4cdW84K8X0UbsiJ8WnuqNVP5MP45jfgHcrvMGn5k/vFW
	 8t3AjQLOwoXiC26qOWIz2sL90JnkiK+nQ5jV5HXvM80fGcF6/YcO4Twedb3Co9UGyqwVp
	 aEEMX9I4U08Kti8Sn6DCx+p4S4m7P3j3bu+iErT2YgfvjweMADzvBeqB5ZFj7XmasDdCJ
	 kHYHd0ib9zHsmfoFqzRZkrBrXvbpen4w1hShjSAtzOZ1xdj46+Xyh11ShvrsxhEJnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1q7e6+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0D84F606A335;
	Fri,  4 Dec 2026 18:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1q7e6+0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 287E61F00A1A;
	Fri,  4 Dec 2026 18:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409881;
	bh=3w+o2zYFy5t1WDZYzn5odXDnevBBA2F9O6pbvKmvchY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=K1q7e6+0/icm8JCMs7/jOK8G09F8jh2/5mI3VlRkrWoVdAZiEnURx3u7X7ck0I7fA
	 UgvXGlATGqQIUyKr0Dfa+5OAbhwlI0AMc2yurXanhSfvOopx4P3LGNlNX7tR+LvR/v
	 3LuDLHXgeOEMQTkguLwxtXYwtDm0IQkNNX8FPWWA9wqZ43S/MBooPxZH+rIwLvy8fq
	 MVLCyCM7+O7LC5FuAPC9kX3MIV61CXbN0BdR1Ceq52r8BNvAK2zbgnixNvys/NyskB
	 a9rSHiYRp1vKz986BGWq5XRU667UpvR53UXdFw4CzGS5Cj4o1rbSZBRJd2dqo1YG+Y
	 SXskXuuyNO5kg==
From: Nicolas Schier <nsc@kernel.org>
To: nathan@kernel.org, Hamdy Abou El Anein <info@daylightlinux.ch>
Cc: julianbraha@gmail.com, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org, ue081723@gmail.com, 
 valentinrothberg@gmail.com, stefan.hengelein@fau.de
In-Reply-To: <20261202131558.6820-1-info@daylightlinux.ch>
References: <20261202131558.6820-1-info@daylightlinux.ch>
Subject: Re: [PATCH v2] scripts: checkkconfigsymbols: detect references in
 visible if statements
Message-Id: <179640372706.630805.9610941837997661630.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:02:07 +0100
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
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=797; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=N8JIaUZW2OZ4UmG6mr/PuFFDUcZba0R0umdZmYt0uIA=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrEvR82W2Gq1+Srd/pPOWd8/qDmr5E3BizhkT5w
 a/S5zX+dWGJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxL0fAAKCRAHUgpwFiYS
 aQ+REACAucXamOP/XJa2PnXhVKbQIG1zvwn5F30tnAu6H7fmetVC7Nb1kjgtxNyk9g9gffnY9+w
 WRNfTz3npMHpKo3+DlK1x/+jc6UoaEyposvKMjgRNNtc2l4qy3Vyh1+GfOz298GBsI6meVj9JUi
 B7wKVJo4de9fQUmmD9IwgDZ82PzNiz0mUmpz3phR30uorHGa5oeJwV9azxxAA8ajwPT0y0n/3G4
 SBxlvcJTxDKAoSNd7DKSzSCkuRvLY3fyGYyQ4vncPR4TAb3nV8AnFAQmMeyi54Luzv0Rf6Q3A0G
 6vgHwLacuuWMm2rVC1wDgp6t2gtlfcr+Y5A0FvqKSMs9FGgUrs1dLMsfaOj/xE6whY7yoOKMhmu
 41LIGHk4EMXrm4h7nImkTbfjNgmE0ecQ8P8sw+Mbq+qqR+dmQE/uLmfVX/pfRgBFdbcEV7L4tQy
 2bBoCl+ohzl+zapz2YSwqsCFtOCY3ecxZpMZRmN+qQ1nTgGQHdhGU0y31qWGnTl+geDYNK17SCd
 f8rFWMw7gnL8YL7h3tvoHxuRRrKq0kku/CYveEf8P8P/gzTE4I4iVBdb7KJ/aVc6oOqJ5pgJ5Zd
 BbjbwLoAcxPguw6blNKzX60cruohj1GfVrX6GQYgidtt1Du6rSZCsf3taSZwy45cMWYZWx1ZCQH
 kwsGCEKL9q2AM9Q==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Wed, 02 Dec 2026 14:15:58 +0100, Hamdy Abou El Anein wrote:
> scripts: checkkconfigsymbols: detect references in visible if statements

Applied w/o the explicit AI naming to kbuild/linux.git
(kbuild-next-unstable), thanks!

[1/1] scripts: checkkconfigsymbols: detect references in visible if statements
      https://git.kernel.org/kbuild/c/9bf2ea8b

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


