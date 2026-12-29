Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544478;
	b=aSVZNNUtHuFTJ2mAHzqEkkhSMAUqHn/GcsrtXBTzPBZEiqfHAlPbxftvcMqaQo/bkHaN
	 fdAuLVFcS3kSNAYicqIV8Y1air5z9kDeyPV5w/RLqNhLI6oYZn4G7ytWXEqachreoXQGq
	 nLAdrmVcpAyvwLasdY5CIFr5y02YvgrRDTWw54PJSDxkdqwtSpOPonSY7p+r4qhonW2A3
	 1Q5Qkc+cA+hbMEBIjz1RpOvK1OxYFJpkQAO363O/BI1wYlQwIPj0tJZb1w7icWfYwu/i1
	 62wXUunO/+q3+JvWH2PUhB/9L4FFbuXEJa6rJnrCyGHruKaFYnSGVQG2nvRS4pUHdug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22M34DoSehUsuwIY7QHXGZv1c8gtVMuvUdp3b34u9BM=;
	b=ld1hq+Qnlg3YeiDQ12TMzvwjxDj45D+uez0qN0ZhjeDiIWMTN132jeeavsh72o8KAty0
	 S1lpvw+xDu5wmTCvuUCy1MDwqu6iSCQdz1GAbIVfs1n+59xl9yTHzJ3ck7PXJA9xR5pqJ
	 ZQy0OXVxbYx3xvwOOOBByR0NDdJ9pNG6fhr2bUh5qNduwuD+2FVFhiDjKQGRHBIh6PTJH
	 mhtah5T3lAvqLNeXc0C2os580XfNK2N33SUwh4u9R7W2KjyNH0eml+OPUK/Sd8y+Yn9FS
	 QfA9GFnxRDlX6JTxpRYuFIZ4H6BZTG3c65kYBzmwsKT5cKt5eXul0xrmkTPmXch3JoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNoTzhIS;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0623E606A31F
	for <linux-kbuild@vger.kernel.org>; Tue, 29 Dec 2026 11:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0623E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNoTzhIS
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c38122fbso3411885e87.0
        for <linux-kbuild@vger.kernel.org>; Tue, 29 Dec 2026 03:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544476; x=1799149276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=22M34DoSehUsuwIY7QHXGZv1c8gtVMuvUdp3b34u9BM=;
        b=FNoTzhISqR73Ol7eUHU4cSrQgTUl9XT3BYHkEoDqbgqoVX4QoIwlQRj/Qr5yc/2I1H
         UMFY6hxtA4JYabuDE54mLbaWxO/roL05eyhNJwvpGLxWQgSjcMYO9qc94TFNaUkYnP8d
         KJrJDVk/aN3WvTxUDzAgN9rJIITZKRXXSv19NaHpcBdmw9BHirv9GmQV+0mSmpiFnwyX
         EFB06x7FR0vecX9B0ZQcquUVAeOZJR3HSfmbB6Uf7+8ialOWu9/vw5MGzYgTFGtr+1Do
         Hfs50i7RNJ8La8ttGs/y2kkQaqIC/jRvXcHDy4ATAzIuGDDen55QGvEPuVqya84DRFIb
         CAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544476; x=1799149276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22M34DoSehUsuwIY7QHXGZv1c8gtVMuvUdp3b34u9BM=;
        b=rK9ZwNrv8tn3nhDLP7FK9z9PoUc2MWsMQ0eEOBG34umrvzlYQxJViQI1CLWEyywwgH
         gbtFhkvvxydMUyOjJIyaenmUWb+1A2Tf+JD3N4KH/I6iHtny0a9cilrJzFzZHtRBhfj4
         E1JoCe4eFcY8Z8hAjvpOfh/AgtHXRSOnUr0Roh6pjPmyggGxe3Ipx3cK+58RGGbPBtHl
         iNr61ZXIFHfsCP/I2acbZRswPAahk59n1ffev4limbt4op1odED/JHq9hOPOp3YWeyVl
         uLar0Zr9xRxhilbZGvfPxqxuKV0dboBNOgws7/BJqZtiW2aVbJhrZNVGWcLVkwLDN0M8
         T1bQ==
X-Forwarded-Encrypted: i=1; AL+hErGjxlg08T9F5lo7rihHGanBkZ6nM/4z9SFMrpbzk76SCT+38ujle6+Yp4cwtR83UpL004b6gMg8IBrv3HQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwrYKhynYsQ3tvvSlUyaP0fmFrys+CfcvAWyWJU03H0csDLn9l
	aLnK+LhQNC9Xfi2EvUe0bnjCqJRKsDJZ16BkvRIjVNQovjCA38h0PBGOIceSrZMy
X-Gm-Gg: AZFdTZdhjD/jxbilgqn9ldAcSmb3/kn1aOeIkdDTHo8UUjpY/StnRnZ0LBgdZHEd6Eb
	+hdb5BGT+txEQW/Bof2RFpphgYw+ziTCMjMhHvUBCG/cjHTNhWsbqnyrug9SUkcp/EWFt1bqFVy
	QyAyNZx0H702gI+vt0HVkX6XOTmd1BmYtks2sR0AcxxYtQ0N/Z1IoO8giKSYdtIc3+BDlXIWlbf
	RotgzUOnLNeiqX/ypB+2HTJFQYN7iy2nAp/8w3lkqBskcRa2oRBqoX1hIKM02t21vj5llp9k/aT
	dufGvPYxxE5jRycwuJX+bapVLSDG1Z1s5rBLn65OYZdFWAaYeBHQAGVdE3JeuEak83ifTQG6wOt
	ydzGk1VA3EPZS6ezRK+izEQSy2F4GIUwk/eMm2Nsw/LM5AGKNEIrFFmtO9Je/U9LxZCtDaML17P
	pAxUUU7Pr5O/57qbNm8EnIfHyVrhulPIAxw4kdc3RfTorx/pkk0OMIqL7uzH7T3KwY2GBelGE3K
	vUGmyv2zKQPV0S4SqXLpUKhXU8sqqrx/JOykXxZIkJGfpBTpnORsCDuvZItu6q3MJra5Cq/dpA0
	8s+k7qUaDuwvpDwTtjqkaT1EOSZqUfTEjTPVjYgzZvCAmSgP8A3uoER2E5A0aNdQaLLomYsco4j
	3CT/tyKd8zVLU4/FzjPXE/ZDhvV9Suq1kmR8=
X-Received: by 2002:a05:6512:2527:b0:5c3:9ce8:2269 with SMTP id 2adb3069b0e04-5c5a3d2c5b5mr4834511e87.50.1798544475752;
        Tue, 29 Dec 2026 03:41:15 -0800 (PST)
Received: from medrics-pc ([2a00:5400:e050:98da:5904:451e:ce24:4028])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c583d375sm3624631e87.84.2026.12.29.03.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:41:15 -0800 (PST)
From: medric <medric.zu@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	linux-kbuild@vger.kernel.org
Subject: [PATCH] kconfig: merge_config.sh: keep file names with spaces intact
Date: Tue, 29 Dec 2026 14:37:44 +0300
Message-ID: <20261229113744.2391358-1-medric.zu@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Passing "debug options.config" as a single fragment makes the script
look for "debug" and "options.config". If both exist, the merge
succeeds with their settings and ignores the requested fragment.

Iterate over the original arguments instead of joining them with $*
and splitting them again. Use newlines between processed names so a
word in a longer name does not trigger a duplicate warning.

Quote the base file and output paths too, and pass the optional O=
argument to make as a single argument when present.

GPT-6.3 Astra identified the problem, wrote the change and ran the
tests. Claude Opus 5.6 reviewed the change.

Fixes: 4b5f72145e3b ("kconfig: add merge_config.sh script")
Fixes: 09280615a0d9 ("merge_config.sh: Use the first file as the initial config")
Fixes: 409f117e2d6b ("merge_config.sh: Add option to specify output dir")
Signed-off-by: medric <medric.zu@gmail.com>
---
In an empty directory with merge_config.sh on PATH, run

    echo CONFIG_SMP=y > base
    echo CONFIG_PRINTK=y > 'debug options.config'
    echo CONFIG_HZ=100 > debug
    echo CONFIG_USB=y > options.config
    merge_config.sh -m base 'debug options.config'
    cat .config

On ec4bfec84a86 the result includes HZ and USB. With this change
it includes PRINTK instead. Both retain SMP.

Tested with -m and with real make on x86, with and without -O out.
The spaced fragment now gives the same .config as the plain name,
including with -n, -r and -s. Plain names, defconfig, kvm_guest.config
and tinyconfig produced byte-identical configs before and after.
Only configuration targets were run. With -m, the output directory
can contain spaces. Kbuild still restricts build directory names.

Quoted globs and lists are now literal names. An empty fragment
argument or -O "" now fails. Wrappers that set KCONFIG_CONFIG could
previously pass -O "" and can omit -O or pass -O "." instead.
No in-tree caller was found to rely on the old behavior.

 scripts/kconfig/merge_config.sh | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/scripts/kconfig/merge_config.sh b/scripts/kconfig/merge_config.sh
index 71c85cd5f..e04338008 100755
--- a/scripts/kconfig/merge_config.sh
+++ b/scripts/kconfig/merge_config.sh
@@ -74,8 +74,8 @@ while true; do
 		continue
 		;;
 	"-O")
-		if [ -d $2 ];then
-			OUTPUT=$(echo $2 | sed 's/\/*$//')
+		if [ -d "$2" ]; then
+			OUTPUT=$(printf '%s\n' "$2" | sed 's/\/*$//')
 		else
 			echo "output directory $2 does not exist" 1>&2
 			exit 1
@@ -120,20 +120,21 @@ if [ ! -r "$INITFILE" ]; then
 	touch "$INITFILE"
 fi
 
-MERGE_LIST=$*
-
 TMP_FILE=$(mktemp --tmpdir="$OUTPUT" .tmp.config.XXXXXXXXXX)
 
 echo "Using $INITFILE as base"
 
 trap clean_up EXIT
 
-cat $INITFILE > $TMP_FILE
+cat "$INITFILE" > "$TMP_FILE"
 
-PROCESSED_FILES=""
+# Separate file names with newlines so spaces are part of the name.
+NL='
+'
+PROCESSED_FILES="$NL"
 
 # Merge files, printing warnings on overridden values
-for ORIG_MERGE_FILE in $MERGE_LIST ; do
+for ORIG_MERGE_FILE in "$@"; do
 	echo "Merging $ORIG_MERGE_FILE"
 	if [ ! -r "$ORIG_MERGE_FILE" ]; then
 		echo "The merge file '$ORIG_MERGE_FILE' does not exist.  Exit." >&2
@@ -141,8 +142,8 @@ for ORIG_MERGE_FILE in $MERGE_LIST ; do
 	fi
 
 	# Check for duplicate input files
-	case " $PROCESSED_FILES " in
-		*" $ORIG_MERGE_FILE "*)
+	case "$PROCESSED_FILES" in
+		*"$NL$ORIG_MERGE_FILE$NL"*)
 			${WARNOVERRIDE} "WARNING: Input file provided multiple times: $ORIG_MERGE_FILE"
 			;;
 	esac
@@ -265,7 +266,7 @@ for ORIG_MERGE_FILE in $MERGE_LIST ; do
 		STRICT_MODE_VIOLATED=true
 	fi
 	mv "$TMP_FILE.new" "$TMP_FILE"
-	PROCESSED_FILES="$PROCESSED_FILES $ORIG_MERGE_FILE"
+	PROCESSED_FILES="$PROCESSED_FILES$ORIG_MERGE_FILE$NL"
 done
 if [ "$STRICT_MODE_VIOLATED" = "true" ]; then
 	echo "The fragment redefined a value and strict mode had been passed."
@@ -282,16 +283,16 @@ fi
 
 # If we have an output dir, setup the O= argument, otherwise leave
 # it blank, since O=. will create an unnecessary ./source softlink
-OUTPUT_ARG=""
+set --
 if [ "$OUTPUT" != "." ] ; then
-	OUTPUT_ARG="O=$OUTPUT"
+	set -- "O=$OUTPUT"
 fi
 
 
 # Use the merged file as the starting point for:
 # alldefconfig: Fills in any missing symbols with Kconfig default
 # allnoconfig: Fills in any missing symbols with # CONFIG_* is not set
-make KCONFIG_ALLCONFIG=$TMP_FILE $OUTPUT_ARG $ALLTARGET
+make KCONFIG_ALLCONFIG="$TMP_FILE" "$@" "$ALLTARGET"
 
 # Check all specified config values took effect (might have missed-dependency issues)
 if ! "$AWK" -v prefix="$CONFIG_PREFIX" \
