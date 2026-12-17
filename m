Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519474;
	b=mJCCyF5nzzSefTeo2eoF+cyUKsspPZou5YvTi8PjZ5UrWZVS0NjjMWY7y18FftUBIsgt
	 ATqqjIzkog2q9zwAXbDD8GJYEr8I0YSeY3MP3B2fBx3NP4VEyQJwQ0eHSSGLKz2pp/+IP
	 ALEYamlOIn0WSt78FARco0G/7RBOZfv01cmsuIMkfAQRG9CHOZmJqfvn1HRa3aoS+bOct
	 7MsaijC5cHwi957uoUC1qoo9S5q8zL4UXic4QKtCFQ2KlHSUfEbmdTOcfmd91ANvaTvfz
	 OGuWfrDJB3Pgs3lr2DSUTYGaoF8HBOVjNoCiHkqmcDZ3vucrXu12+y2aIsIc/4dk6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
	b=2rjPxyOWY7yJ+WCHG7RhbPU0fsS0nPHpgAPwppPu4U2k5WyYd4AHJNeK2PHnzSZ5NAK2
	 kC+g2Rc06nSCEhfo+suqOQC1zCO/ftp9QMnoAeVJbZzG7XqJhT6hgr4WXd2H8XLwS1a5X
	 T7sTmiMG7SYdnqX7Obd/0ynwi89ALNEsqqL0bsQ+u0ICUZ0QnOZKKpM7u42e7tyBtJykF
	 AD9dK4IZQM8obunEKhPcV+KyrWxVcr4HOzCEbi92VWERcTPG3p6V6Zz+lok1xwzOWukhu
	 cQ8RYuaDq7MojdVwd4IMeyBvS+SoTj/bDCZk4h6do0Hga+ElbLv3AlCQNqDLY1FIoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZtHMLVVH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732B2606A32C
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZtHMLVVH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQcld4090611
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=I0POC1vZbIS0k984
	ehTaNxQaoU2acWiMlFF+JbGllalAz8vu+NeYd1zCw5/YTvsiRqp5U3oQfWu5meOn
	QJxbDG6wwEIsyly5lg94X9wI4F+B9xOY4FFaQh4AXisfFjx49rgRW7j8mcnoGiGh
	HlgIW982mmclv02/jSxBip+SSj0Vq80jgm/AvJzD16x5deKS/sotxygEiUEfYvd1
	stociBVUaYoCui/xUr5fR7L4ygeaekTqqG/DoMP/eftFXV9WTp+guh1MNMT/bMjA
	vnZzNzJLqnwZpgC+Mfk+lyC8w3weuj90cmfDn18EI+vzh19YhAsnequaN1God2vp
	FxYJ2g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce96ms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a1887059f0so27971241.1
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519473; x=1798124273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=ZtHMLVVHCfeO3B7/gxULvM3khmwE9NN22fhRBn7jJwtUjyvBqQt1e2f9lUaf4qC+pJ
         wzmDzvSKQoATasKwDF97BvDxb7LQ/1Cv4MDzM+kmEUUO7UFBXWymoNtkMeIJxDFZRgbI
         jjcDS6cnqznpfp65iMiEhE1+IW+uvCzPM1cdMPAh/2rhHpl54dICHAjqZGA5SAZpnyyU
         BbykM1CfAMrhbnBE1TW35UvR2H8+RcCDW8r01yu+W/SZbTkQmS+1fGLQT1/WUdBZeSGC
         Q/H5DfUy3XpX/Yq4G1ZiA42cnEq5+gpMpZJoYrSSj7qw8rm0YY/zQ3MqfgX8qrLrlqK7
         bL4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519473; x=1798124273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=UFgceoh6sFs8Pn0t8ODJJDOZmyq/hyPZF8WxVrW7krEz7ecUgIyxRLM6VO45T8vLnb
         pGWCOkD7DxjjzPoP+leNZsONNZpo7zJ5srRBASl1hVupH9x121lwqqGTGZqvIuMgZb5d
         sovuOWxVGkT/4fsuvyYZbW53b5bqNnukZgbMPM0FcsqxqATOrGyjoqliZ7ak3zWAeF8h
         Vckdqqw7WOfX7bPWiBFWG/cZTkiAIgGuQCAwh7oNBTIxohPHB51Qc1IOnpVqktLHrhKv
         l6S0oRYIE5OIu6lTluNKwEdWL2gmi+CwqHP9UL7dFXkoSl+l9q3ocSMiZFbMIwkzLG/a
         OIDA==
X-Forwarded-Encrypted: i=1; AL+hErH7BNkNfrPkCrgJ31Pkl9pZaktJrtzKM4NkUbelday6FGBaQ2qipJpSd9cymLDm6LwKI9hYwr1U3ZL7IPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhBZnoyCGJbuL2NqZUJhUlGvpMjQL7uoUooTC9akhI6ejZDY7M
	/I18PbZ20heeo6ChdWYSDS8f1V+BqkefkspyJz4QIuXpFGbj9iwsXreQ2Z3J4bY4ouEewdQZGOx
	iNA2lwBwZoTkLCMKmE1U7X59P672G/WklJDRnM2Tb81DCW8wyDzxrC/3q2EOcYmVHkmg=
X-Gm-Gg: AZFdTZcVhgEw7wWj4w50z9hsNoAGu89SZwG/m2pkLuTQYOxEbVG5IenzaGll5PGnq5t
	nrajVhvOpgTOWm5+HVWa4i208sHLTUDdtF7RM0pLkVVClTndGPnUSfz+TPbdN1VofrGly9T70d+
	bBPAPdRd0HbYjLBa/kH+msNMVyvAEMsC9viDorB5v95ZQ/vU+vYmkvOlv7ZM68swiF6v/eMAJJt
	w2PITR8U7aRS7fiRC+AHtKVpiBBQTnOetyhh/0Z9Us5w3NSs3l5hHiCH2Qrxxg+rxrKYRzFBt5/
	KnwiqZKm3Mtbe0LVIwj+RsQhgc2XuergFjU03IboelLk5H5EZV5yROg97s5V9AT+apZcY4Hw/+Z
	u3boH2mnhL6+y8Z3l7iAsWFP4axnYkks+JAnwbXEOU5z8JzFx6mOsObX6GYQFjZb4JYk+fFM+bI
	MenfkY8g==
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713149137.3.1797519472537;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713126137.3.1797519472025;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2923749a12.17.2026.12.17.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:51 -0800 (PST)
Message-ID: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:57:47 +0100
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Michal Simek <michal.simek@amd.com>, Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23f871 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=66ue7kCFh25jMv87FVwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: vTQm503PTSQRwJdhOumZ0B_gk4cv_sO3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX8w1KDNp841JJ
 xqtgG/J+qCRH+NbI84uYtsMEAlsFeFeSFcH2+rtkmbpdrvhZQueD502E/Wxy1/sKc/mJGovwSHx
 gPv8K80sBkcxlcqt9LyqZ2Dd+JacHME=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX2MR7AzQfMFB6
 fcnPZJ88ghGecS2CTNhD680s5FUpPlpU7mbppZxVL9KDx1QQmt7y3LP6glkQpw6LsJ7kvR+RD1D
 9DdM0mN8V49aEb+eXhJKmC5+A2VfaQVRqXjqQ6KiJeqm+Y9QTgmM8fSwEzhtHuyVHG87jR4OSeb
 yCUdwmZA+j7Oq7mf5s0gIHniJJ/ydImAkxNrt0sRe6DfCIGkBNHu/dm01Rz8BQX6PiNEkeB2jWt
 trAhgBS8Xe+jDZ+gjXcZfqTqSbl7cS9ISX4HMjmwzQcWFoDGooqIVJpSmKOZ0yUgYKfu1nXeCzg
 ZiYwZ9VwF93oPPUrJgl8smd9E3t2uU/aZTwfWKlEAhRUF9k3Ef2Ey+ZXAatesi+fpMjnUFw0qUt
 wqTXGpTcA58bEXTUhG3onWKqF2e7X3WCO3rVN39j9NnZQpsEBoy7YQK4qMV83Lp5SHIShXgQOEd
 LO2buxzmL7QQ1SO9B3g==
X-Proofpoint-GUID: vTQm503PTSQRwJdhOumZ0B_gk4cv_sO3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170059

On 12/17/26 3:55 PM, Michal Simek wrote:
> 
> 
> On 12/14/26 20:34, Doug Anderson wrote:
>> Hi,
>>
>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>> Konrad,
>>>>
>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>
>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>> FIT image to be built with:
>>>>>>
>>>>>>    make \
>>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>      FIT_COMPRESSION=lz4 \
>>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>>      image.fit
>>>>>>
>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>
>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>> ---
>>>>>
>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>
>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>> structure.
>>>>
>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>
>>> I'm not quite sure what's the subfolder supposed to do here - just
>>> hold the ITS file?
>>
>> I think so? Maybe Michal would want to clarify?
> 
> Yes. Just its files. But up2you.

In that case I think it's fine to leave it in qcom/ itself. If some
day we face the problem of them becoming too numerous, we'll just
move them.

Konrad
