Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046223;
	b=RzI8pDJ5JM7QOAIZ+DeNvarhcS9LpAOFI8IaklsOuVPr0WGghO4iOU2wKE+V+8nzQyj4
	 woJjtJt5jQySTeXD70L3Xo0xsRcsUiFhlzaVP2q1it+KgHQf7tKKEL1gOiuNumWuV9JSO
	 HKvnutCCTK1yBPuM0VKin29pPUo/eR0HLgmurwUMqsL1s9Ba+2Wz23TJGkGZvvLj1fqxV
	 YpjId9DwcMW2I/WoTPPgajzMNRLwaEiMUnE81v7QCnM6l+uPkRJqHOosehLKEzeEGU23y
	 WFXf3hrtabsFDdLCzRGQ28mA9WjPsPBTQtsCwBzteFRNWccH5VJ5KFfTQ192AJ6iB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=;
	b=yyPTLX7mRzdqkt1Y7BmDtjJCwNh5SEtNFYWU2xEEcaK4hN+cHEJptyZEojuk8ZyDpTo4
	 Yg63lLei+AWG/blDbEgxRbWw7pU7RxbFouo2U7gg5rOQSJM3HJo+NpCfTro4JYctke5VM
	 RM6mVoVShsL4xnv5dGUc9foGF9/foaw76LZjmPNjC4uutPynC0vmIBmuSZT+sqsNO2qhq
	 zG1QhlZTk2HiSCzuIT5sS938t/SDk3YFnk8Tlizhyb8RlxKTQ4JU4Vo0wykbAFU70l5Ia
	 jmnMe8JM8GFoB6bvLb4C69FNvO52CLNtLBKUi4cVb3RTz2kjmZlUh7+0e16WGvoZ2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ad3DpbtI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ytm2m2Gh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BEA606A32D
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BEA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ad3DpbtI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ytm2m2Gh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CRX2205413
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:43:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=; b=Ad3DpbtIQLbUd5dn
	n7F3p94iWyoToq1GLyPeNlT02uqm9S90fkd1bzFHMAiCoWjKxdPH30CVF6ZhfDBP
	scQlTSLuoLA7Yv6nm6oddPimw8ogU72Hx9toDELJb64XjP5mIaiBZcMVjPsvPWsp
	lW2fHm448i7xoUEVDRgHclmA1Vh/eMmNSkD7RVLhmprY9clvSR9CPzqH7bDR+aoj
	PiSymv6RUVUmAV+i+OR+9oktm9/q0utDR/DM2XhfG4AQRII8THXnNLbvnTIH1fCJ
	Q0LFEVQGUVOBb8J228wppQnADe7LrxrHSZ6pidJIbrZGFTmKwRFtmmflhNdHgZK/
	9EBjZA==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsen6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:43:41 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5734c551a7aso1444681b6e.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796046221; x=1796651021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=;
        b=Ytm2m2Ghnqi6xfUc5XldVSXO4V8HTFCkF+G2ry0+UlVdU9Q/Vph05st1P84X/BM+Tn
         pA38JHfuEwRR22JzuTfzt6lGeAQ+4TlnBL135r60meNHNa67smsdoSprmhZTGTERF56d
         Ac/JKW+XvUSTmF5cu+Rlui9+6WtmwApBkr7eicbg1i8NBe8VxW1g44v1A4u4vjpuqXFm
         NFsVwHMK64hMSLmLCXjY5MKlHd2YureER9qCPW5pAk4sVX9u4c+kM3u3s4W+E+9y3N1s
         5vSWnB1B5Gs+KJTnZPmrrGDpqQsA+TXm1c5IHcWkpZQ3BPeq4ERoi79Kzco3GmYqfdcq
         wxOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046221; x=1796651021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=;
        b=AhDMSnwIvCl09X/cuJhadJyreUuSwte2VjYf7Ooqd9ZdKUKmW1y0yiKJ935a+otRWe
         ypMFcuIpq5x4Joul2mlvmSnzgbNJeuFQyoRwQmk4KVStE7qmJ9T8zbJqloJxkNMheVm0
         muUz7Alw34IBhgUSDhg76dKsq57qoMvruWvh8YnANUgKFj2nsqETy7V219xex2Ve5ewD
         p5barRnwNlz0v90fofXTixC/ZtudBiob/UB+SACeDAgxlUW6Td4cZbKGF0gxgPvBNcJc
         N1JfAyBrUj1zlGPrGlPkxKCfNoISRKQdXuIViFnm2yq0hC5vf453iz2uSBGuRhjB0iZM
         LKXA==
X-Forwarded-Encrypted: i=1; AL+hErGdRvL0iPddhk6D2V0QZN1uTud1HZeOyAsI2nPOcolRHU70cwwinVnrfQWZuSw+khLFAAPEYJ5pk3GCsm8TaYyVBeQ4@vger.kernel.org
X-Gm-Message-State: APuU4Z8dFKuX9On3jTMxVbNe1nHPsYjMrM2hM7WXc7xY5GCMzoHFH9V6
	uzEeMMRdWHVJiVMsabv9BuUuBb/ALc/YaAsml43l/CUwiO3Z+vGyWG6zwbt3I/F2lE7JL5sRa3X
	z3B7qd4iSvlbJ4UidnomM7RVQRul2H4EgFEQJbpA3fdd9UjQUZ4JKmSZothgTe1sDd3xJSbEje1
	ZP
X-Gm-Gg: AZFdTZe3Er0/qaV8qmHNzTuIHasacHDZ2WDBkiCq2HdVG/nVT73f34AIJV3fPrj8yiM
	DK1+/+vajS3I+eTxIgBY5qfTz/bsLGt+K4hm5L7MvczspPYXjzrgG4hhFmheMD0oB8BAZ2vi1LG
	VvMxJrDH+fRwB3v93w8+DB8YZYDB/EWiveQVLCQ+GPSdItqBYiEjYQT0oeEwisjePN+3a7gZIE0
	LvR5PEakc6XnYGVMPbfYdegazCAvCxDX0eil8dMd0O6V77f7lk/98h1meacqEdzOplrEgEYyKNh
	KMA+aRpbhL5WGmAZJYqh/jikt4g2to6ilUAQ8WwPazPsycPL7xnqTk89iU7B4gc46WOBUQV15o1
	K5qCpCb5HEvdBABQbkIxCeJrRyQPk8aWIk1ueRumm9d7fyxaoHpXz6xAtXgaGNOAANQiQGZU=
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr49608489b6e.6.1796046220501;
        Mon, 30 Nov 2026 05:43:40 -0800 (PST)
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr49608457b6e.6.1796046220058;
        Mon, 30 Nov 2026 05:43:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm13759424a12.3.2026.11.30.05.43.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:43:39 -0800 (PST)
Message-ID: <5a2d3e3a-ef6c-4d07-9d74-12554ae33a67@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:43:36 +0100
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
Subject: Re: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add the mic
 mute LED
To: Oleg Keri <okerixx@gmail.com>, hansg@kernel.org,
        ilpo.jarvinen@linux.intel.com
Cc: bryan.odonoghue@linaro.org, platform-driver-x86@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130133327.3015-1-okerixx@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130133327.3015-1-okerixx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX5566Jbab5N6J
 ynm+Egg+umzfvPsZ5z3/qdYANLY+WYrlcA5dgfApruygN+skuTY4PVsW3otZLc9DicEDCynmRN0
 mX3njWnQwrLzSwvbgK/grfOgh/rmZHo=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d7d8d cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-zId8x2GQhkGR5NnnYMA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-ORIG-GUID: VXIQQwI3VS4iawpROa_-xfNgcdHJummS
X-Proofpoint-GUID: VXIQQwI3VS4iawpROa_-xfNgcdHJummS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX4ZnMrIjfYfCR
 XtgAu7yrjIZ+bkiaCESzve3kuNmfRtN+IfRpwj0Wp20krDvgtc9TqmBmqmUMKmP42lhN2rrViuA
 /mGqwKtzbI+JPNNNIPOoDUhwQUR1OlRF6rtzuuvhqCqUciHioM1SSUA0O9q8U32aT0m10MvxYGC
 UHTJ0nfnfJ8Bd/A22fvTpGaA7TzGk+ll24HacUmG63SNfBaL7cOtB2yf4OqqNDYpajPVhU9hJyf
 3y14S0QGxpNXXvt13XAuu6iEt4AKcgickjF6SqjBL5zjTf6t2eBTviYjwq1vYMbOs81VhRVCYq2
 zAA01XxBMRCh6ujYn0hDkuIsZexNEhYuvwZtc/q8WrBzqvAPwExCo7ziu5AiPuihA1qBvPnUbsZ
 jIX88AkW6hooL3pfzYwm6qtaepVywM7FDANaLQkTmoXvdNE40sDWpb5d0dqxRMknfDA4M1vT7yM
 Uk5eIJtIKbRyvQv28cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300054

On 11/30/26 2:33 PM, Oleg Keri wrote:
> The mic mute key of the Yoga Slim 7x Gen 11 has an indicator LED which
> the EC does not drive on its own. The key press is only reported as an
> event and the LED stays dark.
> 
> The vendor ACPI tables implement the SetFeature method of the Lenovo
> hotkey utility WMI interface (CE6C0974-0407-4F50-88BA-4FC3B6559AD8) for
> this LED by setting or clearing bit 6 of the KBLT byte in the EC RAM,
> the same byte that holds the keyboard backlight level in bits 1:0.
> 
> Expose that bit as the platform::micmute LED with the audio-micmute
> default trigger, and select SND_CTL_LED so that the trigger is available,
> as the ThinkPad T14s EC driver does. The LED is turned off across system
> suspend by the LED core and restored on resume.
> 
> Signed-off-by: Oleg Keri <okerixx@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
