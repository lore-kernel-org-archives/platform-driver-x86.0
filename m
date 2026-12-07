Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640490;
	b=R+L/uR9G551e7E0Caz9VFwg8NGOtBn8KS/vWshm26xASwzF8KfLeNkVu24+sfqCW3+hC
	 7lBggK1/2Qu1VA6iSz/UfdF5gHR3P7h+ClBqRLFAEEPxRaFWhnvffUF7C8ITgb0uke7YV
	 bP3mwaVeZBWCQkKRmsadrkMyOgFBIAjUWn3KLYLwoY0F8oUuKxg5CB7FICxfrkUU3F9Is
	 o3JMJsZIqERjsIRfC5ZFZJa5pTGrLcdywgLCJO4fyLsp6fKk4XpAxh15sMI62bh3WDx3J
	 Zl46d45b+Xaz3nnqOZ4i87WkV1B0GS2PfjvpG5rKwxkMF8rTlQcDS48iZ9VnNZgp6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=;
	b=dqKfarmMTEwGW3JNqQjlMe1pMa/3KZ+EZh3/8y8r7ZD9/cgxj+oj7sDfkbjBMIisknJ4
	 uyTBqHIDe7u/hhMr0VZCaiCf5m0Y2SPfDXQDxjp6KhZ2FtvdO97bJ2Kkd/+bdnMdK22ia
	 ftUK9U7W6NZzbo2t6YeKWyjVJJnMpmHTBtJCofttqfOIT6KRUX50VWDLlSVa3eim0pVy3
	 RJMaSMLiGaVG3V+pAW9PJ97/mU9tZ1YCnorwLqsO+kg0JJDvIas8NPQu2yymFnmm8tEPh
	 gC+TbE/sw3RIcMRLFAW+5xjqAC7qo3vA+uhm1OItJHxjw3PW2B+CVrA1S0xlmxMlPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hUG96t/p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CraPqXqT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A19606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 10:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hUG96t/p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CraPqXqT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APvKS3779459
	for <platform-driver-x86@vger.kernel.org>; Mon, 7 Dec 2026 10:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=; b=hUG96t/pLBKqBWIN
	Yv8l2PMhDNMmhtw5JnHMtViaKyLH9A4IDtozgH8VglOTH4INjEJSRj4NYXk/lc6U
	2G3uHKW0dFROkUlx8ByOGGOx/pr4n/nvdEtVYjHN2npM5AQR+nTDIiDfix9so2mA
	BOAtvU3OYtHkI98Hlii5cts6zUL8jDesnjCld5W99f+yn/Q+L1/LyH4hPl9cYJ3+
	TcCT+XMPSKnmqhe7mOdkL0D5fMvgKzTuqjIRPI8Lwlw8Y7SDIQscUoSSpQhHTTeP
	ExeWTOLWbkt6p84vZ6h1fGrnG+jjy0u+UI7aJOLcMo8qa9vwMlGKViEfNSG1Vr/B
	k70xzQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y658-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 10:48:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6247231cf.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 02:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640487; x=1797245287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=;
        b=CraPqXqTFAOsk/7VHJbBKAilDfx/E8UXrs4zn9jThvu5j8wvjUS3GrYj6fMWeXD4qY
         xYf3ErY52dR4Yu31XXujJNrc78UmHbCABuceELp3RkN4Lrsj62v31EPJLDtJ2vVI+aLw
         2OVt9ktWiShbGarI7qqMELW9l1hCmjZz5oQ1QBFFnZaSYDma+LjrN56zmOwEV3AJKMy5
         sRodofE4obC7h9V+VnUyKn7V8iLaK17Z8xHOc6xNIABY3APNPGa63prb2FPq2WMQa6nE
         FIYRmsiTSuGfteGfiBTB6eXrkrGx4s2qMxwqAjAe2piCPy2bsFdd/eJesUY88OkxVZzN
         G6CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640487; x=1797245287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=;
        b=SPBvPY0eynFmklj5c7R9dB46N+CJOy/Yyr3Jj/jtjZlIurYPUi6l9GF9o5H6Jzr2C5
         vxO7U1KEgQfE1GwCmkSC1aZ85PYrJqNn65qSCM+34AoMeqLGVy1Jk1J3hfsIUIslqD7+
         vFcIHVOk0bqxtJf0xwu0apiaKWM7Azx90jinVhNSOpel+rGT7lhPDba7WXPa4EdOFGMA
         r8RVSlpHbSR/uDv/oVffgjBHiRxCf/8rOnQbwfEI8d2cxfc6YNGo2P43u8eiPEWbKjX7
         TRBOHU4ib3QyoeKP9CjP3jVsl0l8yC+wZVcRsGG7+UFrppPz8jfaE1ov84WYxsRyTFCl
         6sAw==
X-Forwarded-Encrypted: i=1; AL+hErGa7n69wxNpwHVAILR3uEeBI3VQFMrsKk0bQAjdDwi5xPhjpK1Y5aBKpXaDY3OTAjCfBU1ArmKlmRNBeEOji+084ED9@vger.kernel.org
X-Gm-Message-State: APuU4Z9SOO4wznFNz1txSneoE0nFbX2ifEBf7MVvgX1jQRJPaVk9mjn+
	xo9u2cb+2PKenXGHyTacLI2TUypf2qacho01+1sWoIA9EXdfIQRHP7BvaayHzaY2l4peNDkkbCo
	e+lf+wJNhAAS+tP2K0RDmYqMds5oJzgm+JqejwyitS6MsEAX5r2yiFOnw4JfIlklQ1mC4r5h5G0
	TW
X-Gm-Gg: AZFdTZcSwQF5xXZtGpTltcO0GeQG2ZArKmk0dLy8akD0bzfk8DETzlmSyuSlhk6X/Kh
	wjjcPN1BsoW21H/CGbVR2g1+OFfyzYMSTp/o12AOgO74GleIimyUwiRsRTmxDlx0bTpnm2YzdMw
	plOABa/xYCFxCUmyqqj7z5AdllTks2/Pxuknj73dkwWgkGIckDQhufpHXH3s3S5lSz1ENchYSUu
	nY90EHWDvaFSDYdlHLSJRLjVob0RzYXJPe0XOusFWY/G8RY/qGPAC/8WDAqYb5q6PIeqPWWKY0O
	6+tw2y5W4PK+k1IplYvrPOd2B8bztqkBqqcQRfGggZmBdbmK09iFfDcKgMPYMwBuccmrfUMDopV
	i2rKk36Sn9r43faHgnedatq/nv5ogm9wpCji7uVheETRKOmvo0qzcNoeHuDiiPgeDes97Wg==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr102346041cf.1.1796640487066;
        Mon, 07 Dec 2026 02:48:07 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr102345731cf.1.1796640486484;
        Mon, 07 Dec 2026 02:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm413079866b.6.2026.12.07.02.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:48:05 -0800 (PST)
Message-ID: <601f6fca-7839-4a84-a885-9bcced75d02c@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:48:04 +0100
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
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
        Hans de Goede
 <hansg@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        platform-driver-x86@vger.kernel.org,
        LKML <linux-kernel@vger.kernel.org>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
 <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
 <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 1X1kfEcRBX5kewr4QSxz17BKwTPKKaww
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX6zkFymEDGlW0
 x1OkA9THGMDI7WNePqiuhU3IudYcyXlasJUMMqxgfRqf8FuHZ5wP41W1F/lA6sevJpsEt9klQYH
 HNjUGgnEPuqGbtaID4RtugbE9e3gulY=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168ee8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QV4Mz7Ye-qSaO53PffYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 1X1kfEcRBX5kewr4QSxz17BKwTPKKaww
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5u7ZdtoiIxRS
 DoDlO8OGKrbR5Kd3S4gC0ntUw1FTwBdnHtLx4b1vRLxKgIGjld0SczRfZYCL/U+gzWBIzyM5/da
 FuhPvFLc3HZPI70W8H8lxodfFxKtyYNVYHPjnA3iS6HNh8kO3LyEN7cvi3NcSKgkUu39sfm5zLG
 tZii72lBdyLKVEdnIDm6kChEuqsTfiwQQ9Ac/iGdxELd5RA1SsPZoJQqyk+pC9azU0hdMUgBGmp
 ARR/mWxppcrn/qOuCTqaKxGG0nUUDovcs9Dve8XtUvZcvBulf/MXkOl4AW+cKFx7g/adht3pNiX
 ThqlaqpoRtcQ0gt42435oGXTJ3WGY1+WpEphgsBmR7wu1AbuRelmLYVMfRtzyl+gLZpQ2MmKeZ5
 sd/xUzF90I7yBppCKh4kbn8s3f1RmTKKpLNOMpzelLfRMsls/ekMYPJpZ6xd2gdzz4F2eOKSz3I
 csdEG5YofLAxsJUPQ6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/4/26 6:48 PM, Ilpo Järvinen wrote:
> On Mon, 30 Nov 2026, Gopikrishna Garmidi wrote:
> 
>>
>> Hi Maximilian, Hans, Ilpo,
>>
>> A gentle ping on this patch. It only fixes the compatible string, so the SAM
>> client devices (keyboard, fan, platform profile) are registered on the Surface
>> Laptop 8th Edition (13.8"). The board does not work without it, as the DT
>> compatible was renamed to microsoft,surface-laptop-8-13p8 during review.
>>
>> Please let me know if anything is needed from my side.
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

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
