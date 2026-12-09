Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795715;
	b=ezA0x66ZNSYcQLfYN30lE9dWXqD5RueYpXvmiEsfD6A/YkMkvEjTuEr3LVphOMNyYpFk
	 jMInCH9y4OgNhCoWZ3OJukwRA8FLKYfQO9fu57CrpyoWbDrDmNHPO085rNQkCsBMu3y63
	 Tx6WuB18ky8eSrxuzZbQ66kJpKWF1dFWWmSh3Sb5/u95ndVpdQXhe1rH5L0oDBYScd9y2
	 v5bNgqhaKHNmD2/p8zEqIGu3/7bqjWf1O3RXGJwlG/POZ9HpQYiYgOAav/CMrh7xQo8nT
	 +ZZJThlay9655B3q7n8jnrRVY168tWvJj2N2ohSfgkRdQpgZai5hyJDCcUrJybJ7P4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=;
	b=YFwnV61EBgQReQgC8cCt/cc9rMi+Wdwpz3dweslUVDq2muP6hLhAm/BuZRcve+d4zN9j
	 PT0nIg+GVCw1Ph6UyhtdiwRZoPr4s+6l0W8PUTHwu2UEcinnQpVaN3bfx+aCXN5AeHjI5
	 7OrN7a9fz2aqcTuOETaGfVmSY1SfeJIAOrHhaig3zaM8xqOX/1OtksI+u4K8ns0Fhd2T4
	 7852HA0Ok5kMeLpdzDoX3TUUwDSisc0vSqSrloRzeT4DaHL4w9Ed83plXnyAtYc0zJkKx
	 mOI4gD1moWHBHTQiJUmpJ1bKaruJXZWrK2tx5FT5xOYbqGUV1usMmT0WEnfFGYOHGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/PZeC9y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJo6kmsO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEE2606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 05:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/PZeC9y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJo6kmsO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94O7gG495158
	for <platform-driver-x86@vger.kernel.org>; Wed, 9 Dec 2026 05:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=; b=M/PZeC9y0IfB8Gg8
	Mv8fzO5gp88Veqce5WeCj9Kx3wYf7QfqBXe11ABwtyvdfiXQI0CqtQ1UF/1UOfnV
	QIiWIQoGBvltolv3V0HJD6OI2F9kLzqib2uumae3xJqcksG3a2/IeSsi1c7j1liD
	5xe3zKb4XkLxpdQRcMxbETMgecCpersUE9z112x3sXSZG2WKwagI8F2rZdyPdwXj
	YL7RnabPihKhtKs/uEc2AO/9DKvUtXFo9lgUNY3ipqIzdhfU18sFfidz8UmAdEob
	D2f0tPWwilKFvaUXboqfVt6pESkKbQzRA6frjruIufHuJF0NRdci4Np4crnTWU/N
	Z1jXKQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3p91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 05:55:14 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso500059a12.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 21:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795713; x=1797400513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=;
        b=ZJo6kmsOeAls9tIEBojJO/eibvA1acdaTqTrohI8kL7K5azRISjLMvgTOFLJJuLLua
         6b0ztr4QctK1DfRmMpHAk88/5bubDqhMIW/ZTilH9UOr34RcPUlTCxMG5wsduFvQ6OkW
         uaEgcU5vaNWJYJIphwIGc+8q1U0YPbqvcBN/PL1C3+hJ39VaXsS6rRVl9D82hrgYn7kZ
         nORrZVYYkSC34ZOrG6a0W+P4YM1LQ2JH2Vdqcjl77xXEZPJCR9wM9Us7UH9XDSztHNRc
         OLkJ5ndtwKJvi8DQw0lSGwmcppoN141d/iRzW6sz/sS0ij0P2ndc9/5c2guZeAZSJ/+7
         iZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795713; x=1797400513;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=;
        b=wCIMt4ZLYZKFGGYm538ZVMobk4qejrZzH0opPf16UM7wKUhdL13PJoQ+qW+NlL3Rar
         QGCBWjPehMPz2wxlZ2Na7UGv+wnjvcjhdMnLuGU0EKjMgRA0Y4jBb6mU3XUphKw1OvJx
         ZS6WqtE9kodPYwWgg+wDk2MjeQ8/KaUieZwNk6wB0z4T9wekiV5WnwhdvqfgiptW2z/5
         +8sId8762OlIoguPPMi9xNoEL4zizsdSTXgMl27s2cI8wMugjw9f2uqe6a9Ogj7faABR
         yjNuC/98/ybXzagpr0PIe0zuNPjYXoYqmjhvrl5QCGrB8wMPNfkp8IZS0r/Xd6+4Bnfw
         pnew==
X-Forwarded-Encrypted: i=1; AL+hErHijd3GRmLGkhxFv0jYNI8Ingy5hqRAc065V5h3luX7WkItUgewaPntdsWVkACg7vtwxdS3G3QXuBddduiQhgfI3AdJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFr5Wei5eGwpBHBL5Y8xmeqnafNlWSfuafvWAEGfGuYdX/VsDIl
	jXYFQ1rnxSg/o00bjXp22O7F9x7SLxRoRfPn4aH1qHL61tw8JRgD4PR0ESZ7We4PglQNuCW7Fzc
	gAFY8N6YbqUfkp36/PZw3RTun9yHFl3Z4RPm3/4Di3TGCg0WN/xGOs8YZSKedh29gpDN2LJCgjS
	dtXuqmmj9I
X-Gm-Gg: AZFdTZeb2MSSC0C3eMJvYAB1nvuCIoykC1VqCj8QkC91MlC720nYjgL6yjchr//Mf1n
	eQNOhwDfk9Gq97yCVHeRO9txal8yz0enRuPHl0/yibd/+wBb4HImCIyGrFdfBg1GziiEfR79dSk
	/Tge+Ebk+mFsUR6j5t1qUFVq/fbOYCeHOIBpjezOZwTf1Qq38nrLc+uis/Okj2TZDJb1l/nyRmG
	e5vfk2GQHVqT50Shb89IWfx7b4GCQQZvuBj+OdA+KAa3Y20nwp4dOLF1+dlDkard4x+qdJ7d7uf
	Z2K6gRIgab2aQOlbz4JRsBx3+pw5AqWf6d9/drEuKwU/WNEjutEDx55nqIsDKRpuUAXuVIHqPgD
	Vw3ghaqejWXB13auHHgKcpDp3qnnjLmwtIMxsAlZ6W9kZIfRiv5Z/HkKzzqQ4glcWV6Ez7XIKfa
	P9Y/aXhBkPdFSLQgqpTOX2QWA2tHK7Z2bcLEZ2DBTVuuNnRr+pVxFPGA5OR+sF1Wgub1YehzUhF
	vE=
X-Received: by 2002:a17:90b:3944:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b86f536014mr2138878a91.49.1796795713293;
        Tue, 08 Dec 2026 21:55:13 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b86f536014mr2138860a91.49.1796795712795;
        Tue, 08 Dec 2026 21:55:12 -0800 (PST)
Received: from [10.149.108.218] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm805974a91.3.2026.12.08.21.55.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:55:12 -0800 (PST)
Message-ID: <9fe943ae-40da-47c9-bb5a-65ccadebc241@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:25:08 +0530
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
Subject: Re: [PATCH] platform/surface: aggregator_registry: Fix Surface Laptop
 8th Edition compatible
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
        Hans de Goede
 <hansg@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        platform-driver-x86@vger.kernel.org,
        LKML <linux-kernel@vger.kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
 <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
 <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: pvvRgzqsbZ8h6sWRwrgrB4hp_PlZM6E0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX1kebFqsaVk1Z
 RMWQpvzU5KivV3ymxJ32h+Bcxm1TlI3hYbM0StXopw/NkmxVdY6Ri5emeMMDPuQtzGiWe45287p
 GMEwCXKLSsuRw+MFWeryrGkqveIAyLlt+8fMwhvxjqwp1KlTgrv9VS5I30HVqXy+PFHLcZU3c7M
 +4GriyavPBiIyyBl7PCpnH7qaXVap9vF79GGF5bLnjY6TX5TZJTjWBxGKCvh2eLBc5w/mbSe6E0
 yn92BkzF0CrkXF8apk/TqA5btk2IaT755jtg83k8MrxA5DEyFXjafbzMQt2GY3cu/oyvrWVWzCK
 an/aqip0SZP9HqlIFoN/rBGmo1jBzgimA/D/sipxclZk1asl/SoMcRsVG3YwYQcjcT1T8JxU1IJ
 Wy7BhatQiGxVCY9jp9yX7auwb0BzmWg3rXsErokS0ExRW97LBOG1tI9CF6NHKwulOaXi9/s/CIQ
 DOk4yvNBz+obd1MoBig==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18ed42 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=02_O6ZE6Zc55mnGxJlsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: pvvRgzqsbZ8h6sWRwrgrB4hp_PlZM6E0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX3Aoe8P9/L3kA
 2XEUFCPJX68jwvhtsGfK0VWkdjV199i0abYMgopAq5sjnNk08lrYyaNEH+fGhJwc77+QY3hsV1u
 l91NeC6TfCka1EMuPeZ14GCahOnhFpw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090020



On 12/4/2026 11:18 PM, Ilpo Järvinen wrote:
> On Mon, 30 Nov 2026, Gopikrishna Garmidi wrote:
> 
>>
[...]
> 
> I've not forgotten this, just haven't acted yet as nobody has acked this.
> 
> So this is now the right form?
> 
> I'm sorry about the mess with the initial version. I think I only
> quickly looked that the 4 patches that looked so trivial I didn't expect
> any problem with them and missed the replies (and Konrad's warning mail
> too went unnoticed). It might be useful to mark a patch RFC if you know
> when sending it might not be fine as is (but admittedly, I should have
> paid more attention to thread so this is not meant to assign blame on
> you).
> 

Hi Ilpo,

No worries, thanks for looking.

Yes, this is the right form. e93536b1fcf7 is already in your tree with
the old compatible, so this is a plain fix on top. It only changes the
string to microsoft,surface-laptop-8-13p8, which is the name the board
ended up with during the DT review.

Konrad has given his Reviewed-by. Let me know if you want me to
resend with it added.

Also, sorry, I forgot to mark the first version as RFC. I'll do that
next time when I'm not sure a patch is ready.

Thanks,
Gopikrishna
