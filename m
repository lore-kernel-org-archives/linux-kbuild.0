Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025186;
	b=LIowETOKLVvDgUgHobaIYw+GxqDlBBbFcQh4gD1LmhRNjWhac4VO+xZS1m/L4pxP7CMU
	 L4TKEScMmd/eyg/FLNt3CDFRh7ZaiOiWRmc0D2Popn6mAaaABHpXGOz3Z36hAliBM0u3J
	 hx1UB+6VJfZP9QMw2cZK7RsSK6efLmhyuP/CiIrHZqAZeT98zjzmvtHorkmfzusyRhEY/
	 Vi8pt8xaByhKxwvjaVACtv5wEp/JQlpASaBYyM1OPiqRzdvV+RwUhag+Ab2gklRCum9UB
	 sVSp/7x8tMBDfQDOs3gAMsO5g6VZKX8+sw+MvA7jx195ARx+4FkB4DXpYNSUz56iO3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ASwxxkx6sZg04oOd0FlEM8FLK+9kDQzMJ+woptbTOVM=;
	b=24VzmXkTU6SPtqlRzaviJqD8dT3A/G3XHBvaIpeOgJsHs7oJicBKG9uBhVaXNiK499nK
	 YezZIYYLvgpuuD3u6o0kAmDgNljVvhTpDy6ZJhibPe9nqcKpCvfP5DWT/HYHcaRTwsCn+
	 GN+bGem+XjIMW3DMerFGyheW7FpaykDD5cSzhs3TikqWr1BhuFq/W6JDBbYY+emQVWFJH
	 QF+u2MAlxtHY5NeD/JcZwbBIAF4DG3dueeQzqPmLHGPq3PJcfgKXGhSSYIFbwkTdmWY+Z
	 rw6kezfugtpaEB0nzy8oZAt797sg99fEBirmUGlwu8igzVWjdPwZ69ONsbmz3p1qa5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b0f/bZtr";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD272606A327
	for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 07:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD272606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0f/bZtr
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb2893531bso5358202a12.1
        for <linux-kbuild@vger.kernel.org>; Sun, 29 Nov 2026 23:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025185; x=1796629985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASwxxkx6sZg04oOd0FlEM8FLK+9kDQzMJ+woptbTOVM=;
        b=b0f/bZtrnYBCr10g8KEpsTYKqKMX6ExZZDZE6zfPTaXXL6Y0OOjM/9NYJv8FfYh/fc
         02yDzalRdGKxcGhD2TTYXXDZZE9C9aZ5dGQ+bkjOFV0enUAT6v35mj/xx9HtjvSfZYJL
         hEiZ6wxe8edKAM3XDzjLLjKBr5wFSQkY63HVg0N5jVj7B1uCVieR/nE3bBhLPTUsC/MJ
         Lf0ECCs1xuUWHpgXxXREyprlKoYJbB025bVYC9RfxMvN26JuIdcvnwC67cxegcr4cIaz
         Qk/hQgdG4BA0m7fUwG+glWfdQoKaFID4f4iPmq270Ff8nWbq3d7p6dmVuzngCGKaT2t5
         xxPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025185; x=1796629985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASwxxkx6sZg04oOd0FlEM8FLK+9kDQzMJ+woptbTOVM=;
        b=XSVlBagLFOJGIjRY5kXn6xJ++aaO4SnNJo1IwCLi6MFP0ai8QnCihvI3XrEEs1SgE7
         aJL60zHRAHxb7z9m15PUTJWwEkkz/FHV9ueaOSeN7oo8txMR0qfEsK5fTRk3hhM1h1MU
         yo8yOOodQRSTXkg89FylHMxBIDKAGvbrVaW9tMdLM7kJhfwulSPO3x2+RHiorkLii4H0
         GIHEPdQ+UG7K4fAyRRBIY/v/zjpB2kNZKTaBNBHYhb5rcBUqHNixC5md+WDcFoBQtN25
         F1ybqhgppUX/TzLhVIQEJoM1xN4Y74afYk0FQM4e0OP3LFZUZUIfSp3VvYUDSGNGQiSh
         eA/A==
X-Gm-Message-State: APuU4Z9vxou7o4k4OOqmg49QSz3630kn1Yw55KM2gQucLa15nFIo+dbS
	dB1F3V8Mkvz3Icu/4iwiqnsvNiTHYSrdmEILRG0rLKSD5wRA+17EGqvIP9iR8Q==
X-Gm-Gg: AZFdTZdGHSwr/kY8mZEfH4ENYSJ0DkJPQLW8h1otSUz+uZTA1eKyKgPRY+PsrrxBcOJ
	kjCG53AroFbbdlhV5I3EdHV9QuWIcEpJP7aGvLL6q/+i9ZceAFXStTSwEq0rZrkVdkFFSZTiNP7
	t/sKJ+esSgpV6wjxWDU87pWeJTFeB3z705DpUNyX0ng/sFKYZl98kTELghLHiYIssErnyqBW8Zd
	0jKC3O6tff3BbXGgyI2QzH8PFVEuqSjcsOhIOPj4ofzNCnFogIUPTyFtuZMLmFEFfImKjaJBMxD
	54BikxgeQW3Le5ZOaAQiQEqtTRVcjnAnRa6NntdtIdeuzG0lyobYrGJRnvAaG8Bq8oSR6NIIRFX
	z4YStiJoBgCoSzABDEUFMR/w+7cDBxytN0/9yx/ci3GVCcXRh3gyYYZaNyF3U8yyBEv9jdUwwUj
	tYL359nnZdZju24dCQs2QAlYBGGg0B6fbQP2hvU+GiVcUrdsxejlpilgCZ+U+sE+OyiRJ8wmujH
	PCL2z90jGa7RjabQUSPwr4rDyA4Ne2OY+WXr1oHmNU/VKVn7WPk6BqKPpgAPPdzn3mWm8uONfin
	4SCit/xFM0Fwf1kP8C2oWw5Al3CnFBnMC/PxnIcTz3NMT7Q38640HdqHWWWxKFM+UAnzF4Y1pAW
	mhZ8xdFzdwjod
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr32997889a91.1.1796025185177;
        Sun, 29 Nov 2026 23:53:05 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:2217:b3e3:b06a:f264:36d2:5fea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm54153698a91.11.2026.11.29.23.53.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:53:04 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scripts/config: print string values literally with --state
Date: Mon, 30 Nov 2026 15:52:49 +0800
Message-ID: <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796024119.git.syauqicode@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com>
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

With CONFIG_LOCALVERSION="-n", querying --state LOCALVERSION exits
successfully without printing any bytes. Bash's echo interprets the
decoded string as an option. Values such as "-e" yield only a newline.

Use printf with a fixed format so that each query produces the value
followed by a newline, including when multiple queries are chained.

Fixes: d6686da814c8 ("scripts/config: properly report and set string options")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 scripts/config | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/config b/scripts/config
index ba66b681d..143dae061 100755
--- a/scripts/config
+++ b/scripts/config
@@ -214,7 +214,7 @@ while [ "$1" != "" ] ; do
 				V="${V/%\"/}"
 				V="${V//\\\"/\"}"
 				V="${V//\\\\/\\}"
-				echo "${V}"
+				printf '%s\n' "$V"
 			fi
 		fi
 		;;
