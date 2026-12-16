Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439123;
	b=cm3ncFWpYL831McDxEZ+gurVx88LjoXRk27nlLNxILO/mvHkv+zkyBpzh4xfp1lmpLf9
	 oZT2gi9vxY14J3eqzBXkXVZisDHvQ35oYxPtnrdwyzDDTedCU0PXyT+DKWsaDS3DLRzFJ
	 OKLqFfpdui+qwxEbHuQRM7hA6qWMgE9m0IhT6jtR9q1d81Oieblh+5RG76NqMeSTUz2lE
	 +0lwscYWz2fvzNbGBHoNw5Dw/sFRSmXbwzefzbHnsBomlMyhYaFLRe3vstFuMt/znSBeP
	 tqiPbzK56Tac0yrOobEd6umqPbR3txoYa1xCj0KlvGKBtjawnx/J6DIKjMtkKk4yf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
	b=3W84/14cMH223s5BNcYm8AJkIoOX4vuWcIQT9CU1FjiQJPJU6w7s3GG7DPwlTCeZk5cE
	 Np7TxnyyqbLMgsya6blSegAGTtYpkoS43xO15dfH6RkgAKmtlT7IbzbML1DbN0VoPN62w
	 KJ+bkth3PI3dMWbeeIfKTNT1qO7tR8w6Qrr6l7qk82trsSkoELDDaQCH2UZMEjsj/jZA5
	 lSl/nk0d0aXFDezJFj2+OcJhJOOmdc3+XVpxwTqHqW7UPJrYxYRhJg9cnytgXD7fdDJLw
	 jpVb1zdq542Qeje1oenzQPMgO/vAMXUCNOuSEpEiB+64v8+m1uLgGutX3LlH+MxM9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+moeczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EakRlJuY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00F7606A333
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+moeczF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EakRlJuY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpN8c3501568
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=; b=b+moeczFy4NVKO3K
	D/DOt1gOuRdh2kB1Wp0uLgEoLIUQOVoIbJz1uklpUt0LDHpYaCc0V0EDYqsZvsdH
	kn8STDUb8sM2fMomw2LHd4Z6CORjJZfH1U01z0r0jnk59Utne1mCB/nKCeGdUi0V
	X1v0FsbxzG6gHGCuZ+swJ+nPSYLPdyU7MggDLLqL94wzRuqHHSs+PpQe3RTucuMO
	Umh8JTNdvPFwcoLN2Fo1FcC6PxeQJC6Uld8bcb3tTtlr88cay+lm0SFt8DU7cEha
	VaFQRZFO0Im8FtQ9AIinOhZ3xMz6VZAQ67nMOVMoIKctW5BEGxYNjl65UVsFMB5D
	3Giz3Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46hw1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:38:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso9974471cf.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 08:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439121; x=1798043921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
        b=EakRlJuY9auQztgJ1yi58nAlJZzj4yvrlKXFhQqQadWi6a+UND3sYJbgFg/N40VGWl
         vTX8wvF22/NToCz+k77+sbQbkZooU+kKA20by4SVjNo22Uh9BoV0Gb8YJ+yG9AXHJY6N
         fY7Hp62lJihtKCCBAOFFvYHfa+eA2+u4nNyhvXVpguPXXZZQ3mEW1PVSTbi1mE+tSVr8
         3wqVskozpX3DeG3dXNJKEQ3KlU4ZY7anXb7Zr0Ez6NyJuzr2zraoYeQuGumO5tbXgEHU
         gvxYDqvCu6/8pGm54AbewGi34NKVZqKHxQLdPHE8QKvOdKO1QJirmoKpSODXLKei1yMT
         QEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439121; x=1798043921;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypZdlGtcicbhGI6r9UwLcgnhxFwoLdz3sxVHRLHNrjQ=;
        b=wVsh5UwvkUxSfES43p0k5VUfeGoV/C+SR60Uwfrr73xRCRsb3YgcCZ0Ltc8Kc6PnCt
         4vil7G4sKgJTfdgIgHpYzKjUesv/ctIVCwgFH+FLPmc/7GTcFdVvlzLG3JooX1BsDXOK
         3Iyk1HeCVO5aZpH7tFg8hse9gpRVXLv+kfYy2snTcyRBqzmor/MPW/6IFpHnvfQs8mH8
         GKqkejEKBk3CfdZrPKZtspSCrXrpuKeIv/sfI4lHChDxdGzXLnPFfIOzN6+6j1NvTtYK
         gqjPXRmQaDWe6ItZ8Z6n1y9akEB40wGyU/pZ66RnqIjzgHvnIQxgkrboro+/onjpNbmJ
         sSkw==
X-Forwarded-Encrypted: i=1; AL+hErHctudfWDfzL2gB+GDlXJMeOEOT1yfw1j87H+YKp0MiF+zpStv9YttVDs9OeGai8BcZPSAQqx+sJC7Fzf8N6k5VBCEX@vger.kernel.org
X-Gm-Message-State: AB4q+uFGI+7cRhSxTJbjOfMvl7pNskte+fGDL/engKPKAR4glz6CqKl3
	uOH+P1TjegkyzWa3SXvVmrMvl4fAuCLa3ey5k2HFbNlWoPUtSSskY7ElCPExyHPwzrf/5s7e0ed
	AioMYFsdx88JpDs9D3q0bdEbLHn4rChT6uh2FFForfwMGL0HgyIiLWqCM/V5poiL/ZH2IVinT44
	x9
X-Gm-Gg: AZFdTZcqrriYnXS4quB3Ef1AQOY+4vtmI//5h2UqGLD7yJMeAnyhYZOPYusbX+f+GI0
	KG3wA/V5WcJgtcgmbioOsJmDwCDhIj69sOB5X0/yCEm7j6GmKn0/OiMin9TzHAn0bJEr2PBYV6U
	XjILjZpOD3tdUUMjJbyJx6vNKslIsIQx1qpMx45zHGwXT4jHVN6OERB5KyakGuLOckHZ4R37Dqx
	DnVOKam1uvjD5UejJW+Jfkw1ZdytDJu65fE1dgc+3Sg4I3NrvzH8YYAeDCiE0bTa86JDo7NRTxq
	oApyTPXrxsCJUsR1zId0lrgZnmmQIvGsLV71Ove61YUEpB4TqZ+kL8+q6kufzaMgwlgURplFZrn
	sjvktRKu3AiDQ8rg1K7XIJLJ4np1BjQJhl+g45nk5R5Di4qlTkH6/SOGnQpW78nFyGdNQelmp4v
	lCLfo2RDtA8HUrrtKzCrVfrDOb3HBut0g4tSWaaaoRAn5VMA/x5F2SGeLNwSENtvchNo0QP/sH8
	9wblCycPbg73FqqLeq1Fjt5rjnRiZDyX9B10rr9cW2B4Cjo3somsA==
X-Received: by 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr46572971cf.48.1797439120726;
        Wed, 16 Dec 2026 08:38:40 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55f:e4d8:5b32 with SMTP id d75a77b69052e-5603dcd60admr46572531cf.48.1797439120101;
        Wed, 16 Dec 2026 08:38:40 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm93543566b.17.2026.12.16.08.38.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:38:39 -0800 (PST)
Message-ID: <5d189db8-a7b7-49cd-a548-eb9e350184ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:38:38 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] mfd: intel_soc_pmic_chtwc: Add Athesi RT80 model
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-kernel@vger.kernel.org
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB3260AF733D90400F8124AC3AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22be91 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=69EAbJreAAAA:8
 a=EUspDBNiAAAA:8 a=bBKSI6PuS2ACXKguLicA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: TNlyMcnUsaoTqHXYAWdI9YBD5eK7TJBw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX+jwfYsZFegMM
 BnKfOHsopLvxQUyY3YdhhcKEVV3ULQf4R29bWXbANjr4Eqk3cra6qJR602tMlY+BimVNygI1jnn
 rapt5PaHh8Qxl7WC0YVp8sP4nugAd8c=
X-Proofpoint-ORIG-GUID: TNlyMcnUsaoTqHXYAWdI9YBD5eK7TJBw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX+FiTYu+2La12
 X/km+4c5MjBe1TTuyneXU6Z5vfRdXgojV5MPyjjQoQnhxAgaPjaVwP0ukO46ZGmFHjOe0OADR/G
 K50/fRGO53/1W16TLpXjFg8PDObE0boBkSgY52OFrYlCxkfxH4+3RgWbKQ/uoCurwvrsjl/a/+N
 blVyQq1c/OeqgkgSglwGsw5tKd7EWjIbl2V24R7GyV4s8pfvKhtZyHlTXLKVp2/5XRX/GfGj5Az
 nE6bcHkUtTbVXswxLua0vOpOQop4wxNVOb1Zm/AVFQ06egoCSUbCHxBA1bO1kAXIX98Pbttya1J
 LGHf5KplP67pAPkaZmoodv2TxHRXkeKlbfOAXhhqkKTwHEqXfO90EalEFPcsAR8IE7nBdgX16Ou
 QK0nqqdBGuGxyk6tfo8/GNhClokf8ItVmOP1iWjLPwT48ARN9ZQoDNfvvqj2I/HIQyoV1zdI83p
 ghH/r3qrE2Hf0H8K0KQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160066

Hi,

On 15-Dec-26 22:13, Kennedy Cheskaki wrote:
> Add INTEL_CHT_WC_ATHESI_RT80 to enum intel_cht_wc_models and match the
> Athesi RT80 rugged tablet via DMI in cht_wc_model_dmi_ids[] so drivers
> such as i2c-cht-wc can identify the board without duplicating DMI checks.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
> Changes in v2:
> - Split MFD model enum and DMI matching into a dedicated patch as
>   suggested by Hans de Goede.
> 
>  drivers/mfd/intel_soc_pmic_chtwc.c | 7 +++++++
>  include/linux/mfd/intel_soc_pmic.h | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/drivers/mfd/intel_soc_pmic_chtwc.c b/drivers/mfd/intel_soc_pmic_chtwc.c
> index 1111111..2222222 100644
> --- a/drivers/mfd/intel_soc_pmic_chtwc.c
> +++ b/drivers/mfd/intel_soc_pmic_chtwc.c
> @@ -180,6 +180,13 @@ static const struct dmi_system_id cht_wc_model_dmi_ids[] = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
>  			DMI_MATCH(DMI_PRODUCT_VERSION, "Blade3-10A-001"),
>  		},
> +	}, {
> +		/* Athesi RT80 */
> +		.driver_data = (void *)(long)INTEL_CHT_WC_ATHESI_RT80,
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "ATHESI"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "ATHESI RT80"),
> +		},
>  	},
>  	{ }
>  };
> diff --git a/include/linux/mfd/intel_soc_pmic.h b/include/linux/mfd/intel_soc_pmic.h
> index 1111111..2222222 100644
> --- a/include/linux/mfd/intel_soc_pmic.h
> +++ b/include/linux/mfd/intel_soc_pmic.h
> @@ -19,6 +19,7 @@ enum intel_cht_wc_models {
>  	INTEL_CHT_WC_XIAOMI_MIPAD2,
>  	INTEL_CHT_WC_LENOVO_YOGABOOK1,
>  	INTEL_CHT_WC_LENOVO_YT3_X90,
> +	INTEL_CHT_WC_ATHESI_RT80,
>  };
>  
>  /**

