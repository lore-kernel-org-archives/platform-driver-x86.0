Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028750;
	b=QY0+5CRyLhCVtvjZ/DiesGCJ/PRwVC19X++8wRRs8x9xCT9FAkbdAY6cJXPZVOKoWeRf
	 f/xVBZoux1p6vC91+9h9TKSu7/SEjlA7OLA1HJDXdG1G/IP6G4eUokwazTSGUNHMCB022
	 6+GiOOLHZKFL1sSIn27o9zILWNDezftsvDOu0sFMTHhHS7VoTuOzHBIiCMwxiS5CqIyKL
	 T8z6TWdbDmzB6eSInHk+mtE2CY4uIdt6KKa8xlsbAOnT21bVGeSo/j2puMA1bhfsGc21Z
	 WE9w7xXjIOs6znuRZ6lLj6Czf7TPiu9Oik7xnuJtfiet8qweg6jX/1tVanHaHMR9Vlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=;
	b=BpOHVF/gDQ+qhwSpgTwM69hEwmaP5KGtJUG3/wNHi8NGWhfPBDBzBVplAcxh6yWOhqqr
	 s/MfaUsx6Fh5tNK9lLlc+1nW2IG9L3OMRp18JpZxrX7MWmZ2n1pDvJcQefB9nYL8Oqobt
	 sY6y8ZyRt/EzACaBYP3mI9NYVex7uN+ts+NJrMhGQyCmZgzc3+vefLDWwdhFYIMhr8b5y
	 t4MbPSY8hphmtJeWLL8ulY44cX7a8ajoKouIfphtD2PhiJdhA37G+vt1dr3Y1b/L22aT1
	 qJcWutHfHhSGL9nmF/FxPvEQ6wDpgXcubZl8Y/+mj0oNCeYI/c8whhHjco62duKHlIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e95lmbAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaBXObgN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0A8606A325
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 08:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e95lmbAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaBXObgN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GGhr2653258
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 08:52:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=; b=e95lmbAutaGwTpn8
	SfZuDLbMnUXrTVFYF5835xEG/ZysXAN/rtyfbd9yLSL7Xin3jWzuoAJnuNqx6nju
	VV5sSv5LRj5V5fT5+61sYz10gQ8ERhRCJ8mWXrcr4ihhmaZn4kNDDiG9vgpSwYpd
	oFVyX02XU8rsoVVkNIqYX8+MWkJtsX4IlvZ8RkoRSC2dot/dKDwN5xr7TIetwQTd
	6RBI/mnAa1TT8MoSzf6QVwNBUy9jrhd6i65mvwxr/aRSk34Zm9FYiHBvC/TU6iUK
	G3JaDoSFIDFHxmB/a45VPuVIRCPEJ/Y3UBzh8ICjOA+d6Xnmjf9+pyRVUhTdGHyZ
	RWA1IA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnent2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 08:52:28 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd48746a49so5796104a12.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 00:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028748; x=1796633548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=;
        b=ZaBXObgNIDWIwq68YW3G/klEcJz9TkFqILvmUKOdAWxW0CpbTGzD4641OtjXoA+tfY
         Df7p3HBjfQrvqFz9C9r3K4O5aqEsP8dCBvXP6mKWIq1UHgyzhaWYJWJufRn+Dz7wNXjv
         hrZuCEzvTMsILBlOydq49Bssm8NIwDnsDA1W3u8x4QE0bhglMHYaYHYMa/m7vGEiBt5v
         EqPQtjyUu7sgkF3nv4GcKzMtr+DdXkZwrdBgwc2M9EKJ59DQZUlT7fO1HuByPhADJQ3O
         sF5MU1sMUN1jKRR0BjYvMFNYLCqyizJFk++nMljnCdnrnWZDEynWr6U4Dm01iKSUMJjb
         ztmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028748; x=1796633548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVCQ4aYnbdnzcRVc3ik+gFEGfxZdIqbj8aSCH6Wvvw4=;
        b=W4R7Zv/+H6c6/rpihBAZQp5pjEP7D9bYbLXhvnj3TG98bQCANhApsOGae8IDKE+LiW
         sjPhftIsxVaemPAqfrWkDKe5wFfAV+giavSE1U4tb5eVHRZgXoeLJ8+Uw6taPApgjR7X
         /Nmi2QVrAstQ5OdbTbKlXGlg2rGAoVop9GDYstNcwfbi5HvTPHkxlhFiXrLszu64dc7K
         XWVSxRKSuSey4MMD6oVFi6ADV1IfCbEl3Wft1fXTCCtU2Lq0w0XlGHpBOo1lFNwpjyDQ
         gwFOLlmBIKCxjlQAVR62OToc09scyPdjvUw8pMdg64YDVOHRp072yvuzR/2EWH5JZHX8
         t7vw==
X-Gm-Message-State: APuU4Z8w/AGG+fy5+sX0u4D5/qAFt3KvtvVyyqwOR25b9TUo8JybPQm6
	UgPS3VgAj6YZz/42TniuVpp4OludO7UcxKm7pucvSDM1eWcFOooKsNJjNMzX+G2nfCNPudJYlA2
	UgzbC73xCowyS2W/eV3PGAKBc3zH9s0QCIfGcgoVhhIKGGOOHErB51nniJOrmsBQgRKcp9s19Ho
	yL
X-Gm-Gg: AZFdTZfcPjOTD7Kc4RA1oaqlMCSaqixsa1yfhaFYsGqhka+0KXf4XKcTkpu5UY2sVel
	3dSuYCZdm+R2QULob5YeJYNkeqUSXi0dRYjzpiwlmfBtWcjAo+AFTVfzLcf2Cx0Os108A5344eY
	XnslzneY/7JfKGi+Y7wjyzlp2p9+r23gOqlvSAWtz477mHHplCF9MM1e9wHl/Q+S1CT4vAVoT1W
	4ake80ZuotG/b4I1whVO3IN2iTBeUUR/85Ft+v7dzQknbSQ32mYESMNOmDSTFau8FKDrjjeGKnN
	xLkqm9Qk3eujcK8Ue6ttOPzGZ3c1xHtWsMca2Zmf0mGo0r47tAWsKBjtgXulxP7KDwFuu6EaXJ0
	wfWOKHiqqc6M/Fu39GGaZwkYUImgNk8OouQT9hLxir8BUwRcvEeKYX+E52isg6L/0hREMhXsjO6
	vg542Oblvo8IFMRTYDNzN4q8a+CZxbw5RZp0LJmofjlwqcFELuIYfewi68FGaG5Hdp0USnU1w7w
	xA=
X-Received: by 2002:a05:6372:a708:b0:3ee:acc6:1c2c with SMTP id adf61e73a8af0-4014d55f847mr27526379637.74.1796028748207;
        Mon, 30 Nov 2026 00:52:28 -0800 (PST)
X-Received: by 2002:a05:6372:a708:b0:3ee:acc6:1c2c with SMTP id adf61e73a8af0-4014d55f847mr27526371637.74.1796028747774;
        Mon, 30 Nov 2026 00:52:27 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm15751052a12.29.2026.11.30.00.52.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:52:27 -0800 (PST)
Message-ID: <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:22:23 +0530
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
To: Maximilian Luz <luzmaximilian@gmail.com>,
        Hans de Goede
 <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 7NNIHBRxOroVk8AXsvtU2CJOWjSVB4JH
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d394c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gMf99rEotrNtwX7NT9cA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX1FqkeLAYsfPz
 KxBVZWpIktCTQdR1Pd/3qZOqHMYhg9XWu4fM7W9Bk2Sb3ZzfT+vu3+VQzYNmF6JC+DyG/5JmLD9
 dx8iUeyzdi0BvVrqZorUKXeZgY3NREhfZj/X9ep+cAD6XYIzb5EuPGNA9tHh7oXIfpW2/zEPDz6
 XjqbMuim+gZ9s43mECdVKpxw2wM2xE7X6olGHCsPpuPqxjW+ba2vQgVOB3Xeey5qLyInGcuMEkO
 UvQ1o/O4wTnTqMjf7bNCIvzY6cHYrhaClKzIbJQ5bIR/zDqAP8EErHafhh+EDgyqw4pueKPzU/I
 wnmF4NFU95Hc5t98IcLmKxN7nDbgQCmJvqX4XK1upqLHOomEDVmkFT5BQSkda2PS48Sr9HS/YUF
 +6hBKub/GIr36NSvMGmR2rvRv1j8LCRHx3yGexMgQTVM9dkJPieg9BX3GF5AzEa0zHTzx0LJO8/
 PrWpe1/HXcqP9IHQ43w==
X-Proofpoint-GUID: 7NNIHBRxOroVk8AXsvtU2CJOWjSVB4JH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX+7g86pkxrAdM
 odnsO3dSZIEgbNrZRO0Qr57tuiM/6MG2/B0yS47nDKF3HOpzMVLe/5Uv+5XEydGb/snMe4mG9GT
 8jSdZEPwggTlZUyuGGeAJE3jh3PrOmk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035


Hi Maximilian, Hans, Ilpo,

A gentle ping on this patch. It only fixes the compatible string, so the 
SAM client devices (keyboard, fan, platform profile) are registered on 
the Surface Laptop 8th Edition (13.8"). The board does not work without 
it, as the DT compatible was renamed to microsoft,surface-laptop-8-13p8 
during review.

Please let me know if anything is needed from my side.

Thanks,
Gopikrishna
