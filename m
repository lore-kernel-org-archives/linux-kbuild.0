Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297261;
	b=LINREjHu2R4q51q6JVA2oEL20wzPT49/2LoUMiehOtMpuKogJ+ETknsoA57tXFyGgnJ2
	 gssuw0bvnD3aey04nSnxwXXzRjJ5gONG+TAMyznoCKx7+2rE2h6vC9qQC3olt3HO43QAx
	 bfquUc5/4udQCEbEGUZYwYRdU7NAuXEpOpLtO1CxO0ro0d631PEqVd8HwbWL9M5x5Og3s
	 u6IgI6cqadOVHK4tcNBlsGTxA3uqsNZjgaT8KMgBD99qpl+QCpVGxtbwm7TludN8ib121
	 4v6zY8gbq1RsRIbJlOkHQJdivRy280KF0xOo6e/fpA1d5v+hAAmb9hjcaS7BEMcQPlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297261;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q+G/Kk84xbGKDvqx7RuGX+J6IA4a1daK908+jhRztpo=;
	b=0mZAlr6Y5kjsznufNST+LNLIS2srs1300dayEiSZRaDDXcTZmN2Cpt0VupoaHk/do2/z
	 6pjfS9gEYEX5+7F81ZKgQDfiTORSEAAaOR500B/GGKT5a/v/hKtiX16/wRf9ZJ7buTxDn
	 UTeXmoaxusGR6ZdvFNRgbgjrNAcLp4iH//fJE+oF7Vt0s9YI5NZFRNhR4tXZGXsxylAFw
	 +MbLcWS5Sjic/N4WVsxYDS8/rAM0bQ4L2+11CX83SMlr8apKHLEbBm38D5FMRVKfe9v2s
	 8P1ANNefWMbe7mB3Gkd7+niFAgM+Pcgtr4qvD4w+ncdqsMMZI2X2XUrQvWjJKQCX4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4zc9ran;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8245F606A322;
	Thu,  3 Dec 2026 11:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4zc9ran
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A49431F000C1;
	Thu,  3 Dec 2026 11:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297261;
	bh=Q+G/Kk84xbGKDvqx7RuGX+J6IA4a1daK908+jhRztpo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=P4zc9ranue4kgO33LLgEKKDNft795WIrH/zENK7i5duXUIymlVa9La/bkqbSmlHTT
	 gVVefBqLb+BR8M/z7E6Z3Bpu4Td8gT2INFA22aLrVa5ltCUCYC6ZMLXT5phHBQ2J3E
	 emLbgK7pg4pJIxQPnvrdz2wrUU7JEZRkY0Su+qBHm8Luhw4QUfg2SJin1cqYT8JkwA
	 ZTQoDdjec1YuLLYihdMcNdTXUhEjmDL094IO/q6xA2QFRdaut4bMPwYNdsJHjLs4EX
	 INYyjgAY9mAiLh8QQX7n37e/Ad9zPIlhNr1Y/ZYmXJrvNybAuICNd61KE5V/hH9yqo
	 QB2E0jLxmK1Zg==
From: Nicolas Schier <nsc@kernel.org>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Masahiro Yamada <masahiroy@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kbuild@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261016-topic-dtbs_install_fix-v1-1-8cf50b642cba@oss.qualcomm.com>
References: <20261016-topic-dtbs_install_fix-v1-1-8cf50b642cba@oss.qualcomm.com>
Subject: Re: [PATCH] kbuild: dtbinst: Create destination directories before
 installing
Message-Id: <179629719317.515545.4553738373435504192.b4-ty@b4>
Date: Thu, 03 Dec 2026 12:26:33 +0100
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=749; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=8pKYH7eJtRyCS5pMMxHmepg3XNuJuVK0TWqy//hFXg0=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrEVHsRZMhIYL9HKP2dEPa/XGVwUa3xDz0aY1aP
 8ovzxzfgLyJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxFR7AAKCRAHUgpwFiYS
 aRsbD/9r6ovoO5J6751iCpVl5OvNzsM4Dyc5KVXyN+YaBwYh2doF92OZvrZfZbYNK1ygGH0JM61
 SBDzOje7lhwuolGDs2xXUXhp6KwPtn60OdAXryNxpzaogLVj9MQR/fqsYppmigqOHtqKV8vv/NI
 rcBj0KqkEUscXTE1gEPIFzi+kvWffqlpSlbnKOpU3zKG0gdwRDq2agTJXOdDLRiIFjOg+flq8CW
 5F8HMWHaYTQD219sMjHWOfnP2IDVn+3ebMU8NEeIcTiFGnaGr4M1VVerhQ0AiYjU9AuK+mixTKC
 kTW4ho2Wa/jsadGOmBu0GldDGT2LmX/Hf9UHHqZ+c8NWc4C/SsSrAeHweVbp0Iy16Nwbpa2VOTJ
 xF03EIWevDTzcHH9Zg7GGWyExYrd28NrhXU+5PnLikh8oWxDJrEPrIdAL8oO9Qk5zSzcsJHEoV+
 UOy/X54rZEQQRc7Ycrak71HRRvRnIQX6GbaH8LYAGjTJtuKn5pu1ymraP+IEGDcIveu9Qa98gIG
 A+aGi5TTFmcCh2U5nfwFGj3aYMR5uyNe7woNA//s2aC59bghw7+JRgPdXO/1zRXdixF3BTgt5Tv
 6oMHT6E3AZTuj8a9Xhj8uohTz+xsEqkGdc7Fy4wl+ZBYI5WQrWBYwJDpFC9lS2fFSOEkSx2D3Xv
 jONsuKFsNvIaHbA==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Fri, 16 Oct 2026 16:40:01 +0200, Konrad Dybcio wrote:
> kbuild: dtbinst: Create destination directories before installing

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kbuild: dtbinst: Create destination directories before installing
      https://git.kernel.org/kbuild/c/63469804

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


