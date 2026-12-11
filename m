Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015383;
	b=wpRF4bO8bf3Iboe2NvdvOYLQvCXTvtaDWtpnSAQ/1B2a+XkCCDn1DutM3b+UTyZOcNse
	 xYl82jC7epG4AosN6lPgwN53oqF+eHr8oIUg0agek+g1oX1jc/zJwiws2t+F9X6sFapPJ
	 NVxJ1FZInXrY7MwWaHJhICCM8vJBEPuTX6ph5tirsAQXrWg9f28G0KfZbU78ECHE0hRJr
	 JmfyOPiMPnzRagUxYe+dU75lraejOZzstB59f7wLGJRDadqUOw6NK0RIGm1ROA+o9z6KG
	 pmd6kncDy+6nvAjslV4mhvnthRmSjBOO/WBb+b8SFgb4lIedoow8rEANwbdPqIS635g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
	b=i6wzlh9xzpqTxh7wi4pdwQu/+rR7zuGJkK/yYgOlV4JW9uQn0OI9Rr0A0Wo5Wy6/YEZ7
	 aQdp5y0TjgYVwQuXDR0VgAURY3XxKyQnEs9xlCuAOWsc5Dlpw83lrAAj+9CtMRO3JxoZh
	 PYfQ87gDIuy//x7ye5tEmniMN7VQx9e2RNq8Yu0XV4CFX92MhIipksla+iJJsI0Icd+Tc
	 Dit7Z/0y4vN4/YqhN0gxWXvd1jzfkdA3ua2VaiZq77q6q5+V9/FopAZ/88Qa67rITVVqH
	 PiB3pMF0lLK0/HnQe16F2S+R0zc0+vC0qcTfzxsJwsgww0GZ6nZNS4MUFd632uieJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGqs2s9h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdM+U5dm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F021606A325
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 18:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F021606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGqs2s9h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdM+U5dm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBI80n6576739
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 18:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=; b=NGqs2s9hixJhWKAD
	hOb1VBmwFlIzkQ+5184qmgKoz5oX8M0GWCIWD1VTV8pBgkmuNSNpZCiJeCaS25NJ
	GMKW36qrVX+cMhqIi2PnhwiNfJHTNS06rkoaekmU+cgBGcO3gcQ39oTTaFRTAKqG
	Fu8Vc9W8ZJCrk8fSjSIIP5CyEz/vROTZpRJzifzhYQLsAgYLadsQo4udj+Hk/y/5
	sOz5vp1rKX5y2GmiMXDDEU/3lS3v698rFOawdn8i3VmG6o4uaRqv/UtggElg+evM
	r8Wzdg/w+KtQ2GFHpUqPZnHpJbycj4jygeksJkRG5UNN/qmHwkOJZN9CkYCDa1d1
	AZNImw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6br5fw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 18:56:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so25304101cf.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 10:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797015381; x=1797620181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
        b=SdM+U5dmM7Qjz+hIKnc3KcPhZrJBECn9vexPTr8GSwBKDXD52TTmaEMDM16nv9z911
         ZvOQHIAT0QK3i9hicP5Du5ggI2HnvTDYJBgnscwJCbccRNgKVx4UqZryaO317g8rJx2R
         9Mn+IPfUJNeVROlRxtiTf7381HWT2HKK71VGTfEKWrqJpFxpdTUTiK0gdM/eoCWays2z
         ePTK6FTvuAtBtRxfidCBuEkj265D8SMRZmC3ASS+yEbm/IgaF6VBpODY6W1X1WpPGSPg
         UP/tqjimLOnBHfk2mTfG2yT+uX9JNgyWaz/95jNE0nVNT3LeaSAvQGDgyZP+xR9Dyj9g
         O/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015381; x=1797620181;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALRiRRTmuR4ltcvLi8NUWTF6+sbM0ibKTbHHToKK8Y4=;
        b=Q2M0DPJV6JtFO6VQpfOgaOMSgnpHoYDExUUTRw57yrDbt0eeIVA/gHN/Qct6zpmsdN
         HzYojQHmsJiIEUoKzBOYzAflkmm6XodCAqsS/4fp8Lb59ipefkVusQU7bZK2pcOo86d9
         TA94fis5TsHNjr4PFNyyIl+iK72n1ejZhr0R7NrpV7mXxdKxmXd4fdhF0Z3SaPwkj45T
         tdZKkNdpxiOXYaxyNye9jvoaVx9wtYYP2J7qgLwSEEalQ4k5pNl45maeHX1zSfmmbIan
         ynS9q5CgXgEvIbxaNh5r4gCOM34Fr2reN/AERLfZo8g9kiwpTl4U03FkHL1/vmS2K+Uv
         6kag==
X-Gm-Message-State: APuU4Z/8BqQDymtv4tPkzNE8sqxDawuxd1o4O1CfaM7riOU3GOsc9MHX
	cwFWFDE+e9ZnEbWE7qv1MeX1DXUbs6HJkAu1n7cQZcvL2Q45piqZYXYVQ0b2hvxkdp48VzxCIM0
	cbKUpNQZDquSEuMKkqnzzcc5G8LBigyHKwEtbyEZX3xKKSm7pNd9+hub9lfihATZaOQocDFfbFU
	WV
X-Gm-Gg: AZFdTZdAvERfDFU2KyAF8BtAI24NG7LzzA5mcmVMYsK1pH9l0vSj7r8ym4zClF0Qg8k
	BlAX9OiWuhD9waGLcC8iHgE6QZfuvGc5o2rZR32m3ArB61CaU/lQoo3sY0/hTB9XA8+HHcNg2Br
	ITy1UgxFpgZsOrZFtT9yKj+N7jMhnKWzt9WrahLd6U93hfRKHcCfKxjZ8fLLQpg91J0H2ybibOi
	lL5TnJr4qZAgDRv96D/IxFzduXQgJKYF/38JEiA7DcvZmGpieo4LYSmtmxCPfsq3NNAMtj9mWUD
	Vll6OemX9ijU64n/l4oP8bTynOXDEXZaBQGYGLGYqLwoj+HFnGyC1R3D5ta89AOkxgKdCLXin2Z
	WsbzAnpjN7jeSco1uS5++0HGQ9OupPdWeCPzemt3VcwL3sfsZ8p/4PBVbAFHLmBSiI8iPeSNwq3
	oyjJLwBSwHtQKCrXo+dcwymU2e096jrVUP3XSl3VNcvQjGle9YewV7Ft9YZ72sl6LkGpX8D3Tse
	JJ6613ImsxZPAfCUhStn0hPz7B0yfE2AgMVFgnOx1gX3qJ5QAgyaA==
X-Received: by 2002:ac8:5f0e:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e99112fe3mr61587521cf.71.1797015380706;
        Fri, 11 Dec 2026 10:56:20 -0800 (PST)
X-Received: by 2002:ac8:5f0e:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-55e99112fe3mr61587181cf.71.1797015380240;
        Fri, 11 Dec 2026 10:56:20 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm110145566b.31.2026.12.11.10.56.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:56:18 -0800 (PST)
Message-ID: <56920106-65b8-445f-b94b-90fa906442ba@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:56:17 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
To: Andi Shyti <andi.shyti@kernel.org>, Kennedy Cheskaki <kkituyi@hotmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
 <axsdWBTF57fA8VTU@zenone.zhora.eu>
Content-Language: en-US, nl
In-Reply-To: <axsdWBTF57fA8VTU@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c4755 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=69EAbJreAAAA:8
 a=Vb95vKTBQuLr27NvtmkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX3tqYU504z/mv
 t9I5iBbY7MsxAXsUUOMtao2yt9TUyY3vtvp0ykdFB2eHEYOVbkz/3ryXeQVhV6bdJbrB7Wd6+7V
 HMvb4ldiVFHJkhVp1Qt/d4VYJN8FikuS0r7xk2sFn8t2iQKmR9HsbRi4n2+fvb5RDyMICrprE7O
 aWT3hLzKpralCtwAd6PHjnfUTJ/vsVn9NFjURP6LxQe5KO7QmOH/Xk65oR4uY0izkHZ6pIdaMGm
 5J1rpEyNQ1zfWsPPMV1bqp1I72ZELKeojpeydCanNXTUQnx6aNPKFunDFvnpLjzAfO0s7BS256u
 Vy+uRK4b3Y/VttFEJ2JIm6ujEZKCOmXaATNtE9C0OKC1H0B8X/pnIZ9sLx/8B3AsZVc1DoSDGn+
 WvZ57aWHGRgjKhNKO01lWzkC5zV0J4r/YNgWqGgN/jaZ2SGQ/nSWxAw1HfDL1zxOhU1BbNxbCKt
 JdVA3KIRzMN1WgERM7A==
X-Proofpoint-GUID: j_1LS3iwmSjuQuj06F8lsmzRZYx3ZsVL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX5mZyXsV+b84U
 PJly7I5kulVlTWr3+acDX45+sAlRakiOos/Yra6T1EqdmusNwuW5+hurJA8+xmQmkeIrZIE42F7
 v5KzLyVpndiw1vLDabTHES3xSdJ83JI=
X-Proofpoint-ORIG-GUID: j_1LS3iwmSjuQuj06F8lsmzRZYx3ZsVL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110075

Hi Andi,

On 10-Dec-26 22:46, Andi Shyti wrote:
> Hi Kennedy,
> 
> Can you please resend this series so that all the patches are
> properly arranged in a single thread under 0/6? Something went
> wrong and I don't see the rest of the patches.
> 
> On Mon, Nov 30, 2026 at 01:08:22PM +0300, Kennedy Cheskaki wrote:
>> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
>> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> 
> Please leave a blank line here.
> 
>> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
>> ---
>>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>>  1 file changed, 27 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
>> index 0f1701b..22bf83a 100644
>> --- a/drivers/i2c/busses/i2c-cht-wc.c
>> +++ b/drivers/i2c/busses/i2c-cht-wc.c
>> @@ -10,6 +10,7 @@
>>  #include <linux/acpi.h>
>>  #include <linux/completion.h>
>>  #include <linux/delay.h>
>> +#include <linux/dmi.h>
>>  #include <linux/i2c.h>
>>  #include <linux/interrupt.h>
>>  #include <linux/irq.h>
>> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>>  	.platform_data = &bq2589x_pdata,
>>  };
>>  
>> +/********** Athesi RT80 charger IC settings **********/
> 
> Please use read the coding style documentation and use the proper
> commenting format.

The ACPI tables on these x86 devices are incomplete and lack
info on the charger chip.

So this driver has per board info to manually instantiate
the charger chip on the few boards which have this chip.

These lines are used as a marker to differentiate the
different blocks of code for each board.

There are already similar lines in the file for
the existing 4 supported boards. So this is consistent
with the existing practice.

Regards,

Hans

