Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421828;
	b=PaDiaE/hCYkh8+MDDGEWqlH+3D2KIhK00YDvISoCHltrzh/nE70Zwt9CuNOJHYW3b/Qj
	 X2t5d6DDsy+Q/jzRxTWhsMIOuuq7SBSl+9frwgo+/yWw7tcvpuBS2biirkdYmjZbpTVq3
	 aqLfudc/Na7uWk9a8sseHQ4mvPoMvxKgLHvvf6yZvfnjqLABVKTMmfmm4REZxOTzux48+
	 8LnS3tkmtiJc8h1B3amfkrmMIn20gGycz+yqVEuDEMMqn+75nW+/y2V/R8yYI6z2zisWV
	 eh3+bwxzyGED3sBer0HaHLQCX1SaRVHdM/alRAnw86xjwZNJJyysDGmw53zWzzBHwAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
	b=BtJAssyYtLLhtV/LhEr04qjJdMYTRIjey2TKkbLwzAwHeIbr7NBfJEotyaurqnA3X8TY
	 wODlaM7gvdNW7XneP962utzytq8BnGn6mLzDJ+9/wtMTeOTCWuugYIG6ZXzqgLQgDmmfb
	 WsBC6V79YW/bRYAAcGAXSP+dKiNIfviQPR/IakGFcjTbGHWYPbgH0ZcjypGiuz7T9iDKB
	 N4GnHyHQW48ab9zHKktSwK1bLZ7i0nxIng35ayhJTZz1qs0Z0hyqMz9UnAFnH1fIDi3Eh
	 xJy3uYvRUm9xfL9iJeT2N52i3NvDlR5yLaQRvZb5ePWwm6vroXGGYgOLO8uEiZIlDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244FA606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 244FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEV33506337
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=; b=Gq48VNqh3USSayiT
	mSdKJkFFS6v9CKQRFZE7wL41AHDvNBkoeZ3MZgwCuoooEF5f4pYOrvyvArHUEgoT
	B+aRM1Ry8K7MyPNvr12g9odwD3/Hg6XLOmVadUU0O4cf3PkAyGNsrzQkrZ9An8Qj
	B6bn9G9aWLTgOc4SOc1BUMNoekM+mWoOPzpIlKhF0JD0HfzrNLxBadlGOgkRe143
	8bEn5YQxjB7f+x73L6Ipj3wI1p2xna4oeXKz/3X8YT+TyOxSOP5a9essyfkCum+y
	r7MhwGeI5K2qLO4nv9gO2cyxdvrlDTeGeTSWSHQbFqw1uo1VRNCE2cQEsu3uc6aL
	vlNyug==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tse4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2574891cf.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 03:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421826; x=1798026626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=C12fQjE4sUxMMe/4kNYC/ksItPeZ8k55smg+xo84r+p1tmUvq1eveKVP2qHHnSOiAF
         o3sDiWVTPyrYOuI3P9fQwQeZXII3WSiajRLggv7cOr6IyYVlAtzO839XE/4LRpf19ojc
         bmsIMWr6z2ciEtzGpOJ84dAfadrKpTSxvA747YNEFQeMuSA2Tx8g/uiAC/5SlzH/Ghaz
         xzLWO7zLt0AYq55y2Dd/EDjwmh3me7RQRH6xyzY4XQd/Ym3hN0+zjXVW4qgshwCu0Jda
         IDDxEie2ViM5mv8s4phODz3G/k5muRD8q+DR6V5NfgKQVmOXof49rmXA0MDhHsYTrdnz
         Rorg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421826; x=1798026626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=mcKfODh9naajDjfU8/4+Nrz+onXU2iuYL7PzWGeFH7WMKES2KloNjBIYKiUTtIGlVp
         GPIO4AyzjUNZTdBVmsJYkjEWmovzMF5DUO0/tAqsdr9X7eK8cxzmVypw6j+dGIAIuMJG
         x7ApzpnXqcgEWxIhVcXwW+Z9dFY7NUwHSL1p9SIfqxJZjCK42e1DoDKtdVPGtCC58aII
         MiK5RePR9LwUMagbz3rVu+PHv0qXZAAKeSUC/OkLBYL8/oEpygF1kQE8dZcYqKDgbEy7
         wP/QM4HqxfceZTe+cmKOOiU+o+zqyTyIEPYQXmbJUA/SZoz8bjb23VRextQxslVsWuCN
         eAeQ==
X-Gm-Message-State: AB4q+uHGID+ZfmrK50HnKQZX4NaX9eM8rxIKDES1dEEN5cVMNgeRz03g
	6YXs/76XMJyc30nGWVC/UF4yeCvW4bHWZZ4TcX1noeSVA9NaadB0yMv2HpxIjqx55hlsGQbdTum
	Swq26BVCzNk90S3iXDkKvcQT0z1U2BR9pGCTkTkz9TzHlXD/cffqEtDap5GEShgqHIzuwQeYVWC
	Bs
X-Gm-Gg: AZFdTZeSXbYVaBIO+++1w6WmDM1h3A6Y2o4au376ch6d6N30Ur1kMhGdFD/bn3zi7zV
	573UOxzIknYy14PYC8FlAWt1RVIkINQ1i9vKx169efU6fUO912DeoNCSOW0I5Pl23zH+RDsmbVN
	gRVgOxAiFJM0wnTceJ2NJiqMuCfJpW+OE5KNPjub4L2kju4NAWfY/v1E5wNN+JUTxb4TdPT3Jw7
	aaEKOMlbkEpa0iYpEoYe0ltwPAPWFqkOBfLUO4ItigIjLt/rwB9XkIctJCJZMOzx/SKwfeZ55/H
	CuUBs6Tw1I+TvWUP7Xqfg1xC3t1IsiyX09g/Rx5ntBgxjmJ9FfN6dAaZPzHAbbDhxZOzhl1krpk
	sgz/E+kuhRfH/EU+Vfk77eUYX1Zsmq5B4GKPpHQ6ccLO5XKY9erMtuSbRIGVTRn0hKuTwbFmrJU
	rX/pYe4Q==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45441361cf.0.1797421826257;
        Wed, 16 Dec 2026 03:50:26 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45440841cf.0.1797421825594;
        Wed, 16 Dec 2026 03:50:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1b4esm71780166b.43.2026.12.16.03.50.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:24 -0800 (PST)
Message-ID: <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:23 +0100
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
To: serdeliuk@yahoo.com, Rob Herring <robh@kernel.org>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX4W4r5Ga7HbYJ
 qselc7XAQTFNZ0Z1OI7hZ60rg3MVh/LaSnHkcqYYlkBYjFgicbDtPT8UZYE2wpAE6VUKs5gBpHm
 JO21hUX5ziU6o5a/uTIMyngZLu/LBBBJsYvowsQvnbJLOGe3WNmMOB6hwrPcM66/JO4deeUmKyk
 YyllWBMrp5viczIBTOfWzRwD1TH11pIZPfCIu9YIpwKl4a3eXKpwxUIE17gWPGuermalHkcw/eM
 JGoGYYrFyQUP/qdEk/9zVT4yIVQmaE1OnZ7518ymokEFEKTlNnOiztpmun4YmVNEUAjkWpVrijU
 N8TF3p9oe4AguENypHF8oVCxzVxd0C+OKXnOAWKbZoWqLjYuFNGkznZWRr4jBsbg0K0YOwraAct
 qNB6JglfXq2N/I2W4mNP/3cQJabAKH2aGpu+rPhiMbn3VLfAgY+JpOa4uvXNZY6do/WxEK4fHXX
 1ItJAr+yxYlJO9oELTQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227b03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=CjxXgO3LAAAA:8 a=FqPoy-119Wrno91gxCsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX4xrVOLFs6aPW
 ctvCUQ+13yRzCgoWkTVMuypA5Ul08zKEGSV389TTyjjnSbpEL4BlDyQEOpIENpvZc4+ywSc68zW
 VJtwZMbnWGnWC2G12TkjBpP66KSUwPw=
X-Proofpoint-ORIG-GUID: M4RtkNvKNE3GxPt8OTStW_87I3RaXoDV
X-Proofpoint-GUID: M4RtkNvKNE3GxPt8OTStW_87I3RaXoDV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/16/26 12:37 PM, Alexandru Marc Serdeliuc via B4 Relay wrote:
> From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
> 
> The Zenbook A14 with a Snapdragon X1 (UX3407QA) has an ITE embedded
> controller with ASUS firmware at 0x5b. It is the same custom ASUS
> interface that asus-glymur-ec uses on the Snapdragon X2 models, but the
> Qualcomm derived interface at 0x76 is missing. Its version, event, RAM
> and temperature reads return 0xff or wrong values on this machine, so
> asus-glymur-ec cannot be used.

Did you throw a clanker at the DSDT? The Hamoa ECs generally need
a temperature *input* from the OS as they don't have a side channel
(unless the manufacturer only relies on an external thermistor..)

Konrad
