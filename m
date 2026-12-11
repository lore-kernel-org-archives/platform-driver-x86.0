Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016655;
	b=Qe0K65Pzz1ODJ/KcQSvYDr7XCxihcX3kvJj/vcjQyJoBfSxFqJfmuAmRqLCsvpyzrDYB
	 BH3YCk5rDinEqtVu57qx6aDVoD5QLMkrQ0kq86nhl/J+1Hf3hxWj29ZBnKhv5clYhtZ2x
	 6YfBm2UTYiyiVzIdyxDaeU9mLx06c4xztbaEgzG1oe8NxZNRyErpGaHHbpwcIYzzOAX8z
	 4wZTNzyG1Xz5riwggbGrakMZf/X49L2Mty8SCQbfPjwLog+Rcts/DZZKZpkN1rQpuUfmD
	 13vuB3ElZV8gzQmudpZBQybbUc9nb77PbGXnXWfydjLtwRFGpzqK08ajq4sgyJpVUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=;
	b=uihnMlazm05UwtFtkXW01BX/7duyJu4Ny5a5Q9oqIS93gd2V83q2A3iroC7rglFf4v1V
	 YLZ/w/CS2tYe1ebZZjs5O/3TrOqkLctaGxZmlACkIR/GG+7spmvJK6h1kh43UoPFb2qaJ
	 cOjIzX7iPVkTGRSusMeO72VAqv+uYfdQLGb54Ck4dC6nEYXPe+l/ld1vOyyjivk1Gg7OP
	 gVTVFUyRzL1L2161wXA7vnwI8EQP1ZrO9Jf4LslnN+Rhr4E3d4YN8wAF+p2JwZuM1c2cF
	 n+sVs+KdLXx16c1IuVOsgNq7g4JugN1wE9abZGcnciolMFn3+nLEupPKM2Q+UdXQSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jW6x1SWO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kV94jdCY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D28606A327
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 19:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D28606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jW6x1SWO;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kV94jdCY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBI8IYL577782
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 19:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=; b=jW6x1SWOfJseSnVZ
	gQjcJXTT29CpTBhaoPkuDTP0JIEGpAnfx41GMyXopt65zTmXAWxpcIVokfmQcIih
	0wxN/g6XgpWYW4iZHD1juorQl0TIZvOvwhIAP7clp40K+GrYVb4V1tRWrSrmNqyL
	/3vTq6qgw4U6L6jA8H7MfwgG/X8OfuuxEGvscIK4X8rxSdxv2OOVogsjsf4Jt60F
	s+vSwoGe5Zdwj7EF+6pV0IOR7tRNL1AO6H9Vtn/e5j4oHSK6J3eX8z6YO3TuVFE+
	jyyk8JjvU064tmrEDii/lbm+MHoEWGM3XH5lvjpsf5e+B/bXYwanfuFgtfyRQJLV
	6Hrvcg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6br7u2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 19:17:33 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e8d663d7aso46902581cf.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 11:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797016653; x=1797621453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=;
        b=kV94jdCYg+kwVr0v4C+XOmwnh8hWoC+8ykRL96egk+AEp1DeQ3L0b3gxkKFhFbvLcJ
         SoGyQoSfE09MQHPxU9LK7aNPr4s1WGGapAjkIlZX6IxwutT2tBlC1IKqhlI96TTOkoVM
         BFvSIcbVkTa/uDywv4wAmH4dgu9LOfYc1xlJbH0YYOqfANt+Rb6xLt0q2jgs9PZdUHV9
         Ow0Bs7G1RxlvnmgksLh3bRLBrLKfNco5Fo+2PyGMhCvFpK6EthqOphqe0ypxFnryS0Ag
         C7QxNYRgByH7HPmRxhT6irHmHkI9uOQFRk5vHwi6sIrJvM7vnmLgUm3XjkVT53EnF/qP
         bphQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016653; x=1797621453;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5bpaZbl7eviRIDoN6Zr04OFY4u3pzH0oFCs8wYWD4c=;
        b=U7Jgneg+kW78Hd4MhEamr9qRvDceXHw2+swrh1day3FVmb5c8AJFOI3DN4agHZLpUI
         Gx+6S4zs8NVzBJWjiwngLopVgLzUqgTuBXh/c7Q61N6BLn9RjtWuGsAudsP3gC5kJNHs
         GT4Ubpi2YCGg3rnD0v1HBkkSV653XHS48c+0SQf+m0FYzNK+Okg/9+owThm2bYqGu5Ay
         rAbX7QLXKprBgC59867sByibaJfDs0lL7xtNw3qlaGs1MgjMonDbHM86ms/wApR1vOst
         20ZF5WKEST1nUJSQtm6UUsX9cvws4Qdkub1MClOOeK7ZbVPKxB/QVuOnhntq2Ftu0WKo
         8i+w==
X-Forwarded-Encrypted: i=1; AL+hErHGC5oETDmwWSSMVyGTHJaNZMyu1keZ21izpEujE4UjXnt9JUJbVHlkaIeer1/FWjqRllqg2U8rNmflxz1TcR+Tv0fy@vger.kernel.org
X-Gm-Message-State: APuU4Z+hSUELEtJZiRoph2rKatpICJ4m+2uGkRXpcp6MRF5RZvsmIRmn
	Bkx4wop3QN9zAf2Na+Z/Es8Qz8xVtzLLFEFzTvZMMioShTSrPhFT7b2M0Z1FQMMz4CVyX5TQkSq
	95ml5+lyeTy3Xt0d/6SK/PW7fzqQQTgKXhhMrjpUvysI+S9g+CigK+UxMn0SRK1ECAEVPcQ1z72
	QL
X-Gm-Gg: AZFdTZfUek+k5Z/XBOzUcqcW0ikdIaphd0qpiwqt2DtJ4xcm0b4dRN6VGZ+iWO2Gd9m
	hX4dWowkOLV64LptPEN5lFwFMjJKDKAja+l8fPgWgZkOMFpeidZdsxTosgMDs3wqb9+qd/U3t4A
	WhcEVOylbVlXCxoTIfuTywCbnXpSSplknpLGGJbMshLzj4Icb9Fu9KqPTOo6qYz+xBf9PutVGjF
	f5iDBPRWMd4wM06CsV6EVI1hEbJ7NNv8wkh7k6NlvLSFggwryvYo5r7rtzMqJRiNvoWodcdyt7h
	3n/XlYCDGci1LK2fXFw81ZXGn6dl5cjv6VceK6JeospYixWQrP+/mvHZD8HGihQ2mmz0q656VlM
	nTd8cBqRm2jvFZ6gLYCGEWzvq9z1X7HfrcywmiqdBe5pyxfWxHImeOO2Scyz26uzR/V3TLkUPIu
	kdc4aR5Z0ZgsrPavRRV9vMYTx05nF269MKpbe5vse3uVaQBJLLO5IhOByeQmdjYptrVYnWC1Jcc
	ZEvdJvATDhmpdSkrsr6JqamvjdHUxtKHyslLWe60w2Fp+NHSdE1pQ==
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr65871391cf.42.1797016652744;
        Fri, 11 Dec 2026 11:17:32 -0800 (PST)
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr65870951cf.42.1797016652163;
        Fri, 11 Dec 2026 11:17:32 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d065687csm113567466b.1.2026.12.11.11.17.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:17:31 -0800 (PST)
Message-ID: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 20:17:30 +0100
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
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
 <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c4c4d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=69EAbJreAAAA:8
 a=uMZEXute2yM29QK2yS0A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NiBTYWx0ZWRfX3FSwdLiGfcfv
 b/D6a7eZ7q5ZioAf8Gx9/mTnU6pxraqse5QEzEu06qGcYB3NFVku62JGcChU0Bu7APKLa/AXZNv
 KVjjdhDRMrPhYIIUKqe74Ppd5TjlRuM67NOsAfDZ5sZ6SffbX4vZVYAkjhCfCbkwbbKSEsDcVHP
 29mfQpu5ieEsZP6+tvVO1tkusUzZqk2RUlz/kUscsD9HZ/FfV93gbWBTu3e0hqnt3k764Ew9mqw
 QAazSn/Ttk5Pn2/hQmOAChj0Vodi6oxaBpXYw9/2wpGc0w/xZb/fI7DbU5jfB/0zaJTD41E4lZs
 dz2jQSlsOaBU4GGXLFbSAIvFl9Vjo7X/1d+ik+nsCUIXSGu1wCnaAW8Hc+sfNnDfrIbPZBOctij
 4eqXu+oA/obqjWtvHKIr0qoKHK0F/eQqGyDnUuwm1+4Pv7rEQD69zrOwwRsEO++KYVW2FbWKKwG
 4vN/gmPGppUEmIl+asg==
X-Proofpoint-GUID: VhNuV_P5q-hK89W8b9be_ZlzanR9Pof_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NiBTYWx0ZWRfX/qxZ3GEKGs8d
 A9Lk1B221579SVYiDR6KCFNSV8WGYn3WHlb4tudYpnTUEhPmC6jrwX27EeH/70cfu7DQmBgJ1vR
 tTLewF4M8XUB/BjKGSly6iVrf5aKN8A=
X-Proofpoint-ORIG-GUID: VhNuV_P5q-hK89W8b9be_ZlzanR9Pof_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110076



On 11-Dec-26 20:04, Hans de Goede wrote:
> Hi,
> 
> On 30-Nov-26 11:08, Kennedy Cheskaki wrote:
>> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
>> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
>> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
> 
> Thank you for your work on this.
> 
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
>> +static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };
>> +
>> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
>> +	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),
>> +	PROPERTY_ENTRY_BOOL("omit-battery-class"),
>> +	PROPERTY_ENTRY_BOOL("disable-reset"),
>> +	{ }
>> +};
>> +
>> +static const struct software_node athesi_rt80_bq24192i_node = {
>> +	.properties = athesi_rt80_bq24192i_props,
>> +};
>> +
>> +static struct i2c_board_info athesi_rt80_board_info = {
>> +	.type = "bq24192i",
>> +	.addr = 0x6b,
>> +	.dev_name = "bq24192i",
>> +	.swnode = &athesi_rt80_bq24192i_node,
>> +};
>> +
>>  static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>>  {
>>  	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
>> @@ -506,7 +528,11 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>>  		board_info = &lenovo_yoga_tab3_board_info;
>>  		break;
>>  	default:
>> -		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
>> +		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
>> +		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80"))
>> +			board_info = &athesi_rt80_board_info;
>> +		else
>> +			dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
> 
> Instead of adding a DMI match here, please add a new INTEL_CHT_WC_xxxx type for 
> this model to: include/linux/mfd/intel_soc_pmic.h
> 
> And do the DMI matching in drivers/mfd/intel_soc_pmic_chtwc.c like how it is
> done for the other boards with an Cherry Trail SoC + Whiskey Cove PMIC.
> 
> The reason this is done this way is that we often need the match in multiple
> places, like e.g. also:
> 
> drivers/extcon/extcon-intel-cht-wc.c
> drivers/leds/leds-cht-wcove.c
> 
> I'm not sure if there is a micro-USB or Type-C USB connector on the tablet,
> if there is you like need drivers/extcon/extcon-intel-cht-wc.c support
> to send 5V out when a micr-USB / Type-C to USB-A host/receptacle dongle
> is plugged in.

I actually see that you are setting:

static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };

	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),

for this to work you need to have an entry in drivers/extcon/extcon-intel-cht-wc.c
to actuall register the power-supply device.

I think you can just add a "INTEL_CHT_WC_ATHESI_RT80:" lavel to the existing
yogabook / yt3_x90 handling:

        case INTEL_CHT_WC_LENOVO_YOGABOOK1:
        case INTEL_CHT_WC_LENOVO_YT3_X90:
	case INTEL_CHT_WC_ATHESI_RT80:

this assumes there is a micro-usb connector. If not then you just will
want to set a property in athesi_rt80_bq24192i_props[] to harcode
the input-current-limit of the bq24192i to whatever it is the power-supply
which connects through some other connector (power-barrel?) can supply.

See the bq24190 driver for a property to specify the input-current-limit,
note maybe that driver needs to be extended to allow setting
the input-current-limit through a property.

If there is no micro-USB connector then you should also drop these 2 lines:

static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };

	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),

Regards,

Hans


