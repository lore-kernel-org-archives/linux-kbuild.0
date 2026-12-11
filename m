Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025835;
	b=xZrsUURZvc8gIPPO5at7qgPklYjdGeC98NAiRVahG4hfAPcaGgDK5UCv3xNw/Wh0feDE
	 oBzcAko3CUOQFhFfplFl58fTTmFXLs6RE7YqvJ+kG70Y5A2lK69Mbe626hoFHeqBbb/ia
	 +1kAL/JqHgY+LI5fYlZMMDYv/UvquhLA2FBuSKlR+jnqhACJd1RBZuP9RWVRgTCbHx7zX
	 f0GvKt9PSW9Elk+8i8k6XNjxZcSIfZ4S2AtQHQZXIYB5uoP5xnOVMJhC7C3Zp6QBde+Zs
	 3dB5rpp9xjTB1kvM4RW7/ZgdVXagPWr622pCMfBmKKBHgrcG7AWqM3amMMZLGkQ9w1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:MIME-Version:Content-Type:Message-Id:
	 Date:X-Infomaniak-Routing;
	bh=LG3XH1PY7Svx+192/QlWNjfNSDrlsaaYdrmVv23efn4=;
	b=bvB9QS37Czappp3wcWvGVaQOS3GiyYudxgD5XulVdgQLHKkyEc1EFzfq1lRwKBSafeZH
	 wv7WgbBuQyHI2XvxDgILGpLYYBzWsV4dTRy3fgAV5w0IntT98kNfL7wf6cEBbk9TiJnIm
	 UEWM82e9QZldWXSOT7cGpVO14/Hj3w+hr41jm0CvREqpyFPSpobs4BtVsE2MKvo6dAEww
	 5Ca0wSS30QqnhWiFWUJIEmjc07RPuJTFAvKs3rKLk/KVi8N+G11OrweaO1QgrFKaa4eLe
	 0AqqxGtAQxb0KQd0VoOKyPZn4/CCtyre99CfY5lPJjs7JogmOvZloHu1x7K0NzN/rIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daylightlinux.ch;
	spf=pass smtp.mailfrom=daylightlinux.ch;
	dkim=pass header.d=daylightlinux.ch header.i=@daylightlinux.ch header.a=rsa-sha256 header.s=20261016 header.b=IOwFLQFt;
	arc=none smtp.remote-ip=83.166.143.174
Received: from smtp-8fae.mail.infomaniak.ch (smtp-8fae.mail.infomaniak.ch [83.166.143.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA92606A32E
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 21:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=daylightlinux.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daylightlinux.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=daylightlinux.ch header.i=@daylightlinux.ch header.a=rsa-sha256 header.s=20261016 header.b=IOwFLQFt
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jmNXz1qdvz3b4;
	Fri, 11 Dec 2026 22:50:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=daylightlinux.ch;
	s=20261016; t=1797025827;
	bh=LG3XH1PY7Svx+192/QlWNjfNSDrlsaaYdrmVv23efn4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=IOwFLQFtsJYa6iPjVGTmrwyqK0amnPcwY65lRGQiyy9wYiylgdpIIrO7yy9IaXASb
	 /ol5zL6VB46inCR8QCVq4hPZuF5Vfl/64WXsYdDPynO3fG4tDivYnYewRrlw4sScX8
	 WvXIRyp+DUWAjCoEb2d7tOeYFDcC2aI2Q/5WjOecvrXUKsPSanIBTKSRoXBO3iln+x
	 3S4iSaZI95ABdEA1eam4rIyhmxyTppK3SopT1M8y4F//yNKAKoLm1cDjTEO9OdDn4v
	 SAA9NbRAf0c0lKt8OxkzEr0RTz/LaWFrh4syHzDmgtEx5uvr3C/fGvd5JvZ9rXHACL
	 g/kpE+aHSLy8A==
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jmNXy3Q9LzSKJ;
	Fri, 11 Dec 2026 22:50:26 +0100 (CET)
Received: from unknown by raspberrypi.home with local (Exim 4.96)
	(envelope-from <info@daylightlinux.ch>)
	id 1xc8VW-002uld-0I;
	Fri, 11 Dec 2026 22:50:26 +0100
From: Hamdy Abou El Anein <info@daylightlinux.ch>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: nathan@kernel.org, nsc@kernel.org, julianbraha@gmail.com, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kconfig: diffconfig: ignore comments resembling unset options
In-Reply-To: <20261211165711.57486-1-enjoyyourlife615@gmail.com>
References: <20261211165711.57486-1-enjoyyourlife615@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Message-Id: <E1xc8VW-002uld-0I@raspberrypi.home>
Date: Fri, 11 Dec 2026 22:50:26 +0100
X-Infomaniak-Routing: alpha

Hi,

I independently tested this patch with eight scenarios in both normal
and -m modes. All 16 tests passed.

I reproduced the incorrect handling of '# Status EXPERT is not set'
before the patch and confirmed that it is fixed afterwards. I also
verified that the previous fix for input without a trailing newline
continues to work.

Thanks for the fix!

Tested-by: Hamdy Abou El Anein <info@daylightlinux.ch>
