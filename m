Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176881;
	b=lRvcmI4Dp/+k2p6Io9RUQqpxVmUa/HXtoV3D4B0FgUxtDeun748UXC4xfJowtQI8W9KW
	 xm/2dZEuMYUvT8kDXLX2kHlG2OqoNHjsc6IrMkLtnaXKDD9d46+BXD5W3QmQ+QfJ3Q3+N
	 eR9MRZQVB8XTYxj1KYnaHvQaERe/WEhciNVO0xGcYkLTjg3JX3uvb+YAl2Va7ESxpfYHw
	 u4xtPTX+B24lfs0QZXXPX/Nxk0OTa36wGcUpqK2HIKmAPg/ExYChk8z/GfWsuIjjwZPQJ
	 S2H2F9fUrFDvKcJWP3HS0r8WFRcc/ImDIAAMsTrgF1kA/TwSOobvX8MhPE9WDrX/NrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lI1GhWYZ3KLCR72HlkewPdpg437DUNDqxKeXZpYnGaA=;
	b=tcISVtfb9j4tgQibJk0cNW1xq6xOXH7C9iQMyz/M/3EtMYW7Zd1XNgnIl86TXHXtflyD
	 OHPG5nivhRQ66kyrt25UGjEY4BrqPMDvn0iak/PrqapS2eTTeLi5khU/nUW8UKwbaO4o+
	 XbLGFu2DDijYpUtpIqxAc+Sp6Gn2Eqkkz1VQurkLDjQI0pWsHd37OkNhw1aVfkZCsUI9k
	 w9CWJlR+enNtKX2LwiiBILnJeZvWwrhNnK/VpKCb1eNcFJ5BHqSsuYcyyh+9mjnSZihFW
	 PGdjpaoQDN7VyBhi5vvGAbB6RBvtFK1Bb/f+vv+AZbBxy1fsBXvvgnmY6Hm+dVTokLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGZvYVw;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AD3606A323
	for <linux-kbuild@vger.kernel.org>; Wed,  2 Dec 2026 02:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AD3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGZvYVw
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so2598194b3a.1
        for <linux-kbuild@vger.kernel.org>; Tue, 01 Dec 2026 18:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176880; x=1796781680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI1GhWYZ3KLCR72HlkewPdpg437DUNDqxKeXZpYnGaA=;
        b=wsGZvYVwE2dykSYTTpJ1xwPXsbHoNfQnz6cIxNDzfbhS162nBO7oUkLnVcFZctOor5
         fIb4traNu3uvnevT9hkwSdBGnIRz+xJdCVfUJIE4/c8YTTnylnIx0+k3v31zvfiVhX1K
         gpbt8Z94LGjo2X6g4RuaUYiOYIn6Z+OWgdkWFgvxsTS1/BbMHQaqqeiFqDRmvBts8AGe
         1DllDIR3sJbKogYsgLkDB8f+z6Ma1Eht1rbUwLhQZJFDj0ZIjZ+d/11l2cQDeFMNxo+U
         Bwfkn5ppbsLe2eG0Acia44BVcXila8pUDx4hLJcm4t73TlmhPlTBb2gdp8aw56+HcOcq
         P1Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176880; x=1796781680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lI1GhWYZ3KLCR72HlkewPdpg437DUNDqxKeXZpYnGaA=;
        b=n8iFm/vvrbYyhtj0zTGPeb+cQ6JvivQ/nV0FB8Q1Jp8ngzzL3kFb+HysNrvkH0Q2Ow
         v9etgZcnh2caSqlNimBA4iaRv9v8QGCRkx0TtXBmk6JSzf57HI3BUy546KBj0FU72In4
         BiJQsP/Xr7qzPGOpdZFz+/1Wo31Ie+Gaiy2cvpG+QTj42E49M1r7yIx7iNn6JVsCWQE/
         8CkRIHy+GgmQm6gw1Q3h+bJrDDXEZ4mxoiIKT9M84ue7MW++aeUn5M3zGgzzapqyqUkH
         /+p04XvMH3zpHTJsBH/FLARxHE5UqHGO2S329RwUnfN8dXPK0/2BBGRmfOcXR6WlnW8j
         +FUg==
X-Forwarded-Encrypted: i=1; AL+hErFoT/MdTN8HVEzmTuIFoogHkTucGSCs0EioDTclHdccVhFh63vpjS4+LTBq6KsBaOe/yT4ndwPkx/y4fHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FIJO/JaCJ2NnHZ6seH6YjKtcXOTpHueNpAqLWkzqvMbaL66HF
	ehNLoStMOf9cozTALCxu9GJjsDS9mbJzY45jYv7rO3okTVByAZ6ELJ0f
X-Gm-Gg: AZFdTZfT0Rqq12Z88V/8do5wfa3Al6svnWZQlCwHiOCFyy6GDpql5xauvCK6MkUAC2k
	TY1mhdHY/vWT7XyC4kxlANEgugfgmk3s3RuQHWD3EGcxGi1KXjobwSHbiiVDJto3JJHbIPiEbI8
	cVMuq8nJ1jxStiEFcxvzcivWN4SZeCu5hBznXIaV4HLad6r9UhORKA0LwLG/VD6oPEIypcWbI4O
	rRChjMuBQHCnCxlChICsSsrBRzaZtnZB8imxJWvdELqt6OzVa/PpCwAmfT5B0wFG1gOSLsiYEmf
	R3wG+IS+DvqmJEcYu6ccf7+j0FUyvYYYBJuiXKaNzVrVGsQPYR9K52J+E6J1yeZECh/jK6mvVMG
	ZiCvbTfOTQkaQrLBPCY54cuN/8HPhu1tFUcYD/l3s1kD5lwQIcJwobdGZeNqsB4f0pSi2wAuiMe
	9eLwga+kkeWruc+cACYYQoU2r/CDgX84jPN1yyvp/Tky3VMFh6o4JhjeQE4Dlt8oMzxVGZ6CWm8
	lNePGBR5Ocpjk4a6+c7v820xICYz3B6A5WBuQ7mzGTHiVEKtkidRCO62Y8/pse28LsZy4/rtRrc
	DJXnnxocNBlvpGUBomgDNxgIUfVnm4hWCRtFk4d5LKFZDts3PJmulkZhag==
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr50892107637.36.1796176879663;
        Tue, 01 Dec 2026 18:01:19 -0800 (PST)
Received: from localhost.localdomain ([161.142.150.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm20818055b3a.51.2026.12.01.18.01.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:01:19 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: julianbraha@gmail.com
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] scripts/config: preserve ampersands in string values
Date: Wed,  2 Dec 2026 10:01:11 +0800
Message-ID: <20261202020112.43567-1-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <3ccda48d-02a6-4594-92f6-b7d988cef2e4@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com> <a8f4130ea986dcd8e627962632e83e20032e50d8.1796024119.git.syauqicode@gmail.com> <3ccda48d-02a6-4594-92f6-b7d988cef2e4@gmail.com>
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

Hi Julian,

> (This 'a=1&b=2' example looks more like the end of a URL to me than a
> boot argument...)

Thanks for testing and reviewing this. You're right about the URL. In
an arm64 Lima test, I used --set-str to change an existing CONFIG_CMDLINE
from console=ttyAMA0 to netboot=https://boot.example/image?a=1&b=2.
After make olddefconfig, the value ended at a=1CONFIG_CMDLINE=. With
the patch, the full URL survived. This was a test case I constructed in
Lima.

Thanks,
Daniel
