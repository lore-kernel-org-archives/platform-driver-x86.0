Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424738;
	b=aET4HncvjNGqSUX2m5K/JW2LcehRba8GvZErp/UL5RlNcZOqXg8sP9ROfl7XMIKW1Y04
	 qVnEej8LqAJseUnUq8SDix9STodeyqtbbJN9mlxqyX6QKP6wkHalprkTrkEF0L62Tr22h
	 9BQCa2tUaUr77R0mpv5dPdRiwTUR5vdQa1KPxoxJBu7kBY3Y1GgmkXWykYvjxruB2wJRj
	 /lexpkm0QmCHMGcR4tdPQINWEbFHImnzR3nOINVQzgrnwnyO9+YKRkJavc0MDqNu2CkRG
	 doTFkLL7s8eD1yPkCfc68+z5LDlo3i27TW7Z/DW1Cx426t0RIWa7vGKny25eLPScABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
	b=A2a3HVUh6mrhKIpU0Iq7cFssyKTnq/cJDPEe9VvVljrvr7I8ItZWdazMc0rYTrvzyX4p
	 a2hXbLBlo7IVxhXaoh7URjMeU77G2NW6ThXUXPv5Tjt8Wmwjp8jF6k/LBQfX1LKyT0sGd
	 ZgJ8ABtPvUzyQtcQeVlN6lug/FtQBY+W3H/ubRaWM/pplyuGW4ehHSfz2G/fGsCYxDP4V
	 E31cTbzdbP0I83Wg4DnIkp64qBPDUVZu3cc3G68yGy0HcaRAS6/hQZPWkvem7d4NHt08/
	 UunUdysO3T09wb6tlv0iVWR7J3k4357q2cIfMFurv5FZYmaU9vjAIPt31V0B+gZDJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336BD606A32E
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDDc088760
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 12:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=; b=ktsHLO6EM6wqP2te
	q6vwGEtMtiIZjb6mjwsn0UZG9V4TZP4EAV0418tsjSRYRcW2j3BZbO1gluThEjvJ
	eLx818OdBf4JQnlbVc5l9i5MTyn8najf+18q7sVSpSNPRFqgwfrn5lsyNUkNzsgy
	xRGc6NeDYLqCyBaTm+7z/HPtAB12j/AnA/9h7kj5fR0id6VWrEhftvk1iwO5SIBj
	NU1YGX5Hg1id38yv2W8mcJsoqnPV70s9/PdvMszWyiBEseH8jp/0ELNbbPNmOTkt
	xkvFrDxdNY2rD7tehQHpKviSkgOevdIvkZpK+yC9nFRFU4uwMZyyLMvLCuRJRZVh
	UGvIaQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2ngk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 12:38:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2659631cf.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 04:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424731; x=1798029531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=h9ngSAn9w8W7sJDrjzDXIzjlO769YzhYQuUDbxKtM3Zmwt1utgG4K2VfdkOCQhmXSx
         ZuD1HFwArifeM1wCZH8PdZoo1BUbRrvTm+71b8Ge6h0/Vk+0xyRMlGJ6q8vMr/Uaig7+
         WrhYUCkeVCFufpHR6ZWHUZBU8KJZmhkkpxUssGjWBzcF9OshY6klF7VigwHhUqeAfNoh
         BxWD2p7AScAjjg2J0ARhYbr+5zRxpJWPLxupNdaF+t5UkSrDJWuv3VbFR2vHfvQktwrF
         CS9OPqqq9Q6a/mEB4Dnn+xaI3BtW+YPtkmkIKwABaUyfT6i0eKCjKS+TZ6Z7rVkkfJgU
         vmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424731; x=1798029531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=AUfImZKfnGJK+bgnWnasHlS/jarHpYnJrvs0i979cUqDiZ6g3K1NDc2CF4ZHCK90XJ
         q3Hg+Qd/1ExY1eItasLaBs44+1u3aKxoO9AE7h6LABBvcg5qQSb+eEdFKX3jEYAffKHM
         WhSnPy0H3sRT0feYUQ/g7a0xTwRsVWpQAkP0VPmO7FAbZPQhQVhIBWUfspkwWlJ+zXqe
         d+wqtzbewlBnDXlJKqb/M2fYHyU7jANdHb0Mmrdin+RtlQYVwKe5HuCUjci7bNFCjsD6
         kjVrW1a+GnHZJ5BzRPWllNdwehJUmoI7FCFTN+gyogxtJ6z4cyVGBxMKNug+r8odGFGc
         tB8w==
X-Gm-Message-State: AB4q+uGkgUQE4K2RfYxveCEtL9qZ3/MjjoxtnJh0wzuT3Uowb86soLh2
	XBs2TtX00RTVyDzwJBfZ/WklZCQEftLJsnCda1m68Vd6lYPSEbIdWKiUA3bfoD0ug8xAY00nMTP
	6Q+lEXHQHsVLLvWKUgKr3gCv4/3hgOamqq4zd40yL/+9yseltJvTwh7GRnSIZqgIz9gVt3NchNk
	kF
X-Gm-Gg: AZFdTZdNwtD0ZXj1VeMW/X8KiF3jTYxobEgaBPUg5afN0gwGbozWJd3a8TORDosnv32
	s1vT1g2/rEFb625bKsfBnZi21U58zF8ZAY1TAQfUq2jl7MoOAmPHIM0Z17iOBSF4p83sFljyu4P
	pi+lHrXe+fdpmyLrttWTP5u0mkDG7JBF2ArQw+hLA5vEsr/F5daPZX2HASJ/Z6O0pAEmIGBlHDB
	tLWNsIMecl60keaIxjB03Izp8z+0n0zT4f3DmG/JmVEpz8574rGfP6ANq257XMso7Ya3JyPyLKv
	IirbIMa4p3LZAVg7I5lcNrVLJrv2rRxS31SkZ/6ukj46d99Ua0TndPDh0kdni142zZgoioTwMDp
	xQdfpJiQ8lbqsVAIvSktxa7dEnpmhZj3HD9OVzhiVOARKbxhDVM5bsqwQBr6eakOEu8tp2RPn91
	3orSb3YQ==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57802471cf.5.1797424730944;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57801811cf.5.1797424730226;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260f5sm1835443a12.2.2026.12.16.04.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:38:49 -0800 (PST)
Message-ID: <65efeea7-be7d-40a7-aa85-cb7293aad1f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:38:45 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: Alexandru Serdeliuc <serdeliuk@yahoo.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
 <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
 <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22865b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=k95cKpEHDzzcfcEyQQgA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: -Jc6Wtx0VVKBC0i3jGCoSW8zCLFwYqrU
X-Proofpoint-GUID: -Jc6Wtx0VVKBC0i3jGCoSW8zCLFwYqrU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX7TeJfzJHmznE
 59S7Qn8YCwxNGNmp1C4rx0GOHBhioJYvT+DL0nsDsxzX8W35UFX7r/MTL4KZZQzeVdHc/zWfZ9i
 JYK65hVQdiXm4ZPAd3eL5j9jZiD5XJM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX5+NYm/XbK7NJ
 wuV3wfmtXWJWwDPdZQmuGCuwf7h7/QFhe9KMEQqm8Ucf2i5Pg2ev+aZGMNglUrajJk6Vy20/Bcz
 vK3WASlNDo9QS5rYuWV4eo1rv5ue6i9EZToThWZ2NP9tUHsDOy/pGua3BFtZXWejzuYpgh2TNuZ
 LravI2m6+7WgAmNIU5/AKNwQyTuX0ReoQ3+wtwcr7BvGAmY/hV8xMMwvAWvtec9Pkv4Ay1eZhpp
 XteaujRqp/SyReyUD9NIwwVpogFu+LRiEUa3WAUD+fl1KcOlPpy3q6FSsqg1UzMNsZ8q7tqvPvW
 8Ku6859s//if1QNwIEVFS3DwER0f3EW013hw5S0P5pL+860R8L3li2cI1gOKk7NMH7ep9F2KCzq
 FtKoG4tv2rY92U+Eeq2qGYSsby33d8qVtc3p1DCYlwph39uXr0gYVup2Qq6N22ktYqMvv2/DBFk
 IbeRRiQP9qt6fM41dwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 1:33 PM, Alexandru Serdeliuc wrote:
> Hi Konrad,
> 
> Thanks, that part of the commit message is wrong, the temperature page
> is there with a different layout. This series only does the backlight
> as the temperature part is not ready for submission, so in v2 I will
> just say that 0x76 is missing.

Please try to do it all at once. Modifying bindings in the future
to accomodate that will be difficult.

Konrad
