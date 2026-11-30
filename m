Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049922;
	b=z8dpUfItME25DPZ4XH9fDpe3m9YBpJUIR8146N+CszqG7msMDis42zhT5+lPiXLTtA6A
	 iYrkLff+h1oIHWCTPKqnVTsrxyJJEjsn/IRd78IzBcqdaF9vFqml0RgYHaRfz/2OK3ZgX
	 5logrMAYilscAXosYLYx+/Y0VHfaR2etDpggzjgtteULuHwyDvWoP9+dg446BJpXcWOJR
	 nrQN2T6xkGEssj0AyflCX2rXRhUA+daToGSp913XT3DBCrHRTH38qBPzM56NXgEGj2z1A
	 uGTv2FlG7teqjtEkhcyEZrK/PTjvpERvzJGIcnzajjy6A+pEVJ6sxP/YOO1OTDZZqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049922;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-JNJ;
	bh=e3nY44ofMj4c8W9mVDLMh96iLTw/u2a8U9bzuYyEZwg=;
	b=XEKDvpswdYkFYarTzHVZlRvLKd+VOvgXzySRcR8P2XToQgBdhh2Y0Ce6BBUFez5TlYG9
	 dppBaW+BeE/KbQHxkQvynRko3dAjl3qp43fmskcTAxgCtsDhvkznGGqUF1hVsVuN+2fV4
	 7g4ewmI+XDQf1xwwnrPlD3blGV7koJ9eST6Dihhlpw/Ka1bVRlA1OnUu7tK/Z8oMg24u+
	 zLFZ/zA1B/fl3logZ/x7HKwkEp8db65bqZKckHM9951euRHCNpBeLbX517xfi/UjgZ4F/
	 mFbbz95oi9ZIj+kvASDqiZidIr2UNJex79i7yXrLESi9LbdQIU2H8P8h8okEFzhyf4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibsonbell.com;
	spf=pass smtp.mailfrom=gibsonbell.com;
	dkim=pass header.d=gibsonbell.com header.i=@gibsonbell.com header.a=rsa-sha256 header.s=sig1 header.b=rOZX0Syb;
	arc=none smtp.remote-ip=57.103.78.232
Received: from outbound.st.icloud.com (st-2004g-snip4-1.eps.apple.com [57.103.78.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF856606A32A
	for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 14:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF856606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibsonbell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gibsonbell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibsonbell.com header.i=@gibsonbell.com header.a=rsa-sha256 header.s=sig1 header.b=rOZX0Syb
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-10 (Postfix) with ESMTPS id 74DF818005D7;
	Mon, 30 Nov 2026 14:45:18 +0000 (UTC)
X-ICL-RepId: 01a22cea-d9b5-7683-8472-de767bdfd9d3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gibsonbell.com; s=sig1; t=1796049920; x=1827585920; bh=e3nY44ofMj4c8W9mVDLMh96iLTw/u2a8U9bzuYyEZwg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=rOZX0SybPCGxrKwQmdo7RxjXJZcxTrjl6RFons46kva3OlZ19OywURXyKElNmnL8Lzh5Rlujy0zbI7/OOqeyYKgQOt52bU6ZGcipdmdW+ZRzLruSL0VWEHa2eYiELVFNGXW/wIJ8QRfTPqmWAd10EtieibI7pUlXuThPI4K0HDgVvJ5HiB8qIRwu7aIINSdC8f6vRDNxlCkdXea+PCWtoTKDE6jzpNAXNYEb6AAZlrzASbrffi6lnUIhd4rCpRanRtlYF2WaYq3i761k97QGzdrrwPZzi+sxDwFUFKSIkvwwSIO/Qy9ikzlXQUYwvKFbNT1W+qMSvIVn5eyaXiVw+Q==
mail-alias-created-date: 1796007999388
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-10 (Postfix) with ESMTPSA id 4C58B180016F;
	Mon, 30 Nov 2026 14:45:17 +0000 (UTC)
From: Gibson Bell <gibson@gibsonbell.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: Gibson Bell <gibson@gibsonbell.com>,
	linux-kbuild@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>,
	Mikko Rapeli <mikko.rapeli@linaro.org>,
	Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH] scripts: kconfig: merge_config.sh: treat =n and "is not set" as equal
Date: Mon, 30 Nov 2026 09:45:07 -0500
Message-ID: <20261130144507.76327-1-gibson@gibsonbell.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=XZwcX455 c=1 sm=1 tr=0 ts=6b0d8bfe
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=_sc8yBGypS8QVasv:21 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22 a=ip1r3hEevcMRvXd7E94j:22
 a=qWhOSe6uAAAA:8 a=24JR5hkBc7-cHkMriv0A:9 a=6DiTyLCjRwd0QxlHT90i:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX0JXsVu6U0VTV
 he1Qw/7l6hXsNe3/zNCSmau13paaF/EH9vAqmgAbhFiHu6UnumphlyFMWg4qDYFTxCZ7URXFoAV
 f//eYquILMrQtprY/XsIelNqpcML19+fyL+za32cKOSD72F/e8+wnpUo+N0ifkWOG8+ZzSHgCF0
 DxpgwpKEL6ZiTT87TBcPqUgT6xSk6BdrrcmdTKzfHG4k/+8wgIIWheUfH61pgihtzA9/FNmWbiE
 UL90zQlcaVfCQ0jtswm+frZbaA7cJiK7fdxZvbmznpybv290zelUof0Qm0dKQj+5axAMZgXEutV
 KxxPJVMVgIJCrd+BL2YWFsIUyaix3bVGR/dcJo7lKoUfY8YyWFX4mWGC+EH7f4=
X-Proofpoint-GUID: oHG_9YHUQhsWb3S1POQpg6-uZ_2ASH7N
X-Proofpoint-ORIG-GUID: oHG_9YHUQhsWb3S1POQpg6-uZ_2ASH7N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXxD+6Tq3yY9P+
 jjoeXowTuqPey9jDuA8UCJ9jcl4twiA6uG/gSk5TpvXTzA8tjr6ecavc78J2WuuaBcerN6lKZ8Q
 y40pVJa/Ym7u5c7xePMEOL6i4OSDtC0=
X-JNJ: AAAAAAAB3va3y5QSpSAZu3pBnd9yvtOBgmyC+dbam2JR3Qv5oDHSUusGDrCrdJ/5fQPKMh
 m5+T7nMTGdH4HHoy6l9KpPdQq++13P9G+giVUr/Iz2FZVZbpkwOHdI3gKqfE5cOglaoyXD
 ai9jMNpftcc44aUfP/xuT8g2JjJlVACZGPG+sHxF21fEJ1iT0FRTWomUJ7DyECvKeID0bT
 9wWfpWjeT+NfoCylnqOiCBYVEoJ6KTewb6z5e7iTt6kWfmB7OhAHqy+SrpQ3yvDQWussgV
 VQInI3+yECy8MpuZclF5Mxyxpt/OuCY3FyIAO/ejzaEx85HFUcT/Gjhjp98NdTZtklsCq7
 lX23tml5DMg7Oc4Os09MpkDU1gRLEkRPZChU8oLHqOBRAIcNBienbqHflAR9VIvBIBRq3J
 jep+Cy5S1yfI+E2Y9SudFi5n5DD9NKhabIzO/ERlaWFAvEg5358PMFAFLtNbeBt7niY61I
 nsePSvuI/rGfDP0MC7ZBKBVGSzlYeN8hgHcw7++2Qabvku0opqhJYTiYknl8lIDIJeJv35
 NKW7qVcqEQ6FXHz4B0btOxnayzYrw6azmS62sIzMAB8GJEAdjBqpDwYzjH1yFlD+p4by3V
 kmkNY1B0eSKLKL83iHG5mqCzIJWTVkwe+c76a2vUkcPN85IDm7EGeUt+ftthSDPMSNV94+
 SYWUyRtmfTHFBLDXF+abc3FuN5tM4/5gpKUUtfzPw2lyH/cW6megCIg7FvRF9LtYWrpycJ
 aRiXYv8lFgDG+20o1zjx7twsJDjEnXKOCZO5JDdxT7JxM/xds2tndJ+FzV+r90ro0OAVsH
 8T2FsO2NA5MK+ZISVISIGKL7gY7ilaRonLX/gtvo4LEuQy6CTfOgGjMFAk5xboctINC9rt
 7hed4r09zcTG3adUtVj1WlgxIWbbEPD6Rcri1EchW+rotQk9MTf2pmXDwRbuDQo8v3g+NY
 17NBuysjnvWemGFFJYlZ/4FfgTHwUZcmJpZVT7Hi3T6vcAdaHWpiNBfiKrQ8jo1YYZmjAC
 6701cSufCTVR3n86VVK6I64iHRXAly3ZfL85Bus3ljDX43Lgo01kU0ylZd6+mXmdLCE3fz
 IfU7wjuxuBUUyy2b0Ri1SFfkJJTYSpxmAjLCb5iIlKD/AtFPTo0VY2eOlFNezH477SNDmi
 YTIs38DCrx+MBQkfXkNzFPAlIXqqH+BIkFFUUpFvT4STB1MD0hbETwHqywgcavjiXB7133
 8TqrAffud+ZfECGe4GvQs2vPApEFMOxFMdRb5a/UHsUC/Bs/uBbKh702qxAnMMVO8UCvAu
 5KxWs=

If the base config has CONFIG_FOO=n and a fragment has
"# CONFIG_FOO is not set", both lines end up in the merged config and
Kconfig complains about reassigning the symbol, which is fatal with
KCONFIG_WERROR=1. Merging them the other way round trips strict mode
instead.

Both forms mean the same thing to Kconfig, so treat them as redundant
whichever one comes first. Before the switch to awk, strict mode
rejected both orders; now it accepts both.

Fixes: 5fa9b82cbcfc ("scripts: kconfig: merge_config.sh: refactor from shell/sed/grep to awk")
Signed-off-by: Gibson Bell <gibson@gibsonbell.com>
---
To reproduce from the top of the tree:

  printf '# CONFIG_PM is not set\n' > base.config
  printf 'CONFIG_PM=n\n' > fragment.config
  ./scripts/kconfig/merge_config.sh -m -s base.config fragment.config

This fails in strict mode. Swap the two files and it succeeds, but
.config has both lines. With the patch, both orders succeed and .config
has a single line.

Tested -m with and without -s, in both orders, under bash and dash.

Thanks,
Gibson

 scripts/kconfig/merge_config.sh | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/scripts/kconfig/merge_config.sh b/scripts/kconfig/merge_config.sh
index ec242e0..bc8e607 100755
--- a/scripts/kconfig/merge_config.sh
+++ b/scripts/kconfig/merge_config.sh
@@ -228,18 +228,15 @@ for ORIG_MERGE_FILE in $MERGE_LIST ; do
 			next
 		}
 
-		# Values equal - redundant
-		if (prev_val == new_val) {
+		# Values equal - redundant (including both forms of n)
+		notset_val = "# " cfg " is not set"
+		if (prev_val == new_val ||
+		    (prev_val == cfg "=n" && new_val == notset_val) ||
+		    (prev_val == notset_val && new_val == cfg "=n")) {
 			warn_redundant(cfg)
 			next
 		}
 
-		# "=n" is the same as "is not set"
-		if (prev_val ~ /=n$/ && new_val ~ / is not set$/) {
-			print $0 >> outfile
-			next
-		}
-
 		# Values differ - redefined
 		warn_redefined(cfg, prev_val, new_val)
 		if (strict == "true") {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0 (Apple Git-157)

