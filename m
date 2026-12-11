Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015878;
	b=HvEDvdwsWoUBWeTL4+vGbKSbONh65fq3Z9/CjaJrkBFvgpB0YMBj9y11KmsijOxafoxZ
	 4Q51VPDwsoqwzMFyLHPFUdTFhmm4dH5LZ9ksRFixu+VeS5ktWKGxx+mqQsRz/8Ept0WKs
	 3Pua0cn7VhUlApkYmpPndO22FgvkOOTSQY/cPetvsu3O3cyLwoihfHfXYygvFsppLqGqb
	 f55Ix7AH9FH82wP5B+DIXzRdlFJMZBrWJh4c+F9zRbdHSTpCwHQf0y+y5nWS8p2VUSIU6
	 4tpMb31Pf1v6E4Qwlsy0R7IJbl/EComirdSVEWTeQXBF59rYQvCw9ZJa6KdHoN7/t1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
	b=UJivymGL5WAsxRgJFJZktHDk8iUPVS3EwLs+IuBHGUYqM67oiz6SzwJTIa/5O6j49l21
	 uEbeirW8sRRBb4BeIwia85avo7y7ShSyvicbp1FpTzL8MEac8NVcHPLGw6dt+G2PwbqT4
	 0xzblXM2sGLRczwpSPuvV4VsXE8wfKw7lbXWRPN8h8SSsEN7U4A8t/YBwqpV19pKYqeIF
	 h/fTDc3oH3o+Xbpup+S4kYZxQYfABBE6dJXQa67rVCCOd4M06s39n15nCCXE4yXK0L/sm
	 7YmMZaflhNmhFdnaiVRBp4diK7ZnCsdzr9jxICuIK06e1Xuzw46usjNxhsdfEvFuUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NR9VkKi6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5R0L1EW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67292606A325
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67292606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NR9VkKi6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5R0L1EW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4LDd4071348
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 19:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=; b=NR9VkKi63w07LOxY
	SnaX1t/04Psa1lzl57H+85seotn79IVvaNDrZN/FKcsp4uWa4yziOQZ4yxWyYhdB
	ZWe2ue/VhhmsfgZMvM13f3BbRpo0BqPFzki7JsENGx+uu/Pz8Pk34UWfNybJRvVA
	xeFpZRusXZwnk/74LapQ6BoRArGN5hAFQ3QhX39uZA6KnL+i5AleNXGZPY764fTd
	i/oiMuUC7/04bGtop//QFLANph8/txhBbiJnZ7olQEwBl6W2yELT4VFOVsFJsVWu
	G8H5iwIin7apYf4RmGLBvMgD5cAnRUc5W0L+eVKo6ePtXZQmBnNfuRcvy9rR7hfo
	IkQo6g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h0em4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 19:04:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so20993141cf.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 11:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797015876; x=1797620676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
        b=Y5R0L1EWs1sb8BP91W7GFl4AmS/EC8YMZeT4ClLGSWFbvMsRzm4Iuo1GsYr507/W0R
         TmpRsi9QVoUNxCSRg9LCIC54emEksXxPcc7uXQqSiT3W7m6OruskcrsFRH54rXhFdF6C
         WTqkyxui676Fe1LuN+1jPOLujzhPPq48XTf71CHf1K53WHpPCePd6ap41Jyt0QrYZzoe
         1E6eF9dyidlTEPMhDqZdU7OeH3XzaGchKB+T068roYqLJbXoDx0Ns1ZQkheZziWrhtov
         Ho1LlfjsGKg80GMo4ts5B9bLJ97RiGSwgPFp3/Yg1LKyJhOCekdkC0nY/VCnjDmTiXwN
         wNHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015876; x=1797620676;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
        b=J704A2e9fSkILp4yH5cB4XgiozBWGHlJHyaYfxyLa8paj/PVGtmqB9uhgvTpp1IQ8T
         j0Ck0Skg7sTrJLUVBLWa0xu/wYBx0tpR+1ghGRe5PiDtdraTbaDW43Mwi634LYqDab3B
         +5TnpEKDDaRwjKHhynq/mw/CUb51Q27bggk4J+LVBpKcmLdHgcgy7MGrtst98Lq1En35
         itJgT67hBFhU1MVaVfMhaz9Y9mX6DcsuaaHuINdr9DCzClIAn7WSnqflSp47VmIyPLbd
         R4WaLjgXSjoR+xn1DXBukUTXJFpkzxnvLFQjE1es6X73IJS2ZE+jBgzoBk+wBm5uoGNl
         i2eA==
X-Forwarded-Encrypted: i=1; AL+hErGNFbLxEm6IF3BhThdKFGWjVdYt7Pxk99o/fT7uUk50eYWJW/zen+Q3XCTv4cN5IhbIculW/HYoqxO5zunz8sWXqKx8@vger.kernel.org
X-Gm-Message-State: APuU4Z8LoHU30Hwokw/5Uf+5dsDJIBA3002TbNFJoOc81kWIX75TjKeG
	2NqehemoXs7/ljsC739ZFj36wh/IYF0D3yYx0TD0r7WXR8mA8grt7ImOPmWbwSpZ7s3kHvZYIkj
	XotLelgQ4ETgY0voEQwXSukxvVJunadaGmbWjJi30JmNjIO7HwUm+gWDI2KPsRQZdP0Ioj+sX/o
	IZSqfA/OJt5wg=
X-Gm-Gg: AZFdTZdBRDoOmwvLe/PCe+kG3wUnI1ddqRyjp/hOL3BmFyIbZ3uPEYGkeOrRmFnS9Cg
	8ddSuKt1dpFd5bL27BTeHcl0l785mcBOZaXQuydDImRPqhLW8bO/K60jjVpFUDSbm/4cDD02oX9
	7PrriWu+n9uF6KqdSXYtE8537EzdHcfL9hGZR+7wxjM0Idk6eNVZGFzNIFgC0lY8MJqhAoO8Uvo
	Hu8gejVxC8T8b0FICUjh/rhDG59bcChpu4E/U/igK8PaiyMWVxPr04Lwna40Xa1wLPCH+nSwr5B
	zFM4OnOdvf4BMDny+CSBhenIHles4Sg6Jt9shB2ceR5G74ljLRlQCXTmCGjMaT4+j4QDfD9taKI
	UcfiB3cY5mAbby6/8rp/B3EUOCuOLgPnjthBtKQUeHGmKrGiMXn8V35bG5xN62pZd7eNATDKMjr
	pLRYBfLD/6fi8NtnyqoIx39nzOAPF6Oj5K2iaF9hWk1I4Gt4Y+dJ23dKmAvhrTrfXsUqjBa07My
	RDHqBwkvo5tds+fQPNv0tSug8p91P3FOR5onCv2Xm1lnBB50Lh0bQ==
X-Received: by 2002:a05:622a:50d:b0:536:1287:552c with SMTP id d75a77b69052e-55e991c115amr62022421cf.22.1797015876449;
        Fri, 11 Dec 2026 11:04:36 -0800 (PST)
X-Received: by 2002:a05:622a:50d:b0:536:1287:552c with SMTP id d75a77b69052e-55e991c115amr62021791cf.22.1797015875773;
        Fri, 11 Dec 2026 11:04:35 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950877sm110080166b.28.2026.12.11.11.04.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:04:34 -0800 (PST)
Message-ID: <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 20:04:34 +0100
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
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfXxLmhV3GfBZS4
 GmsCnF1c+mL8mMqcH70Gruxlf0HKbbibwJT69SKneS1QB0O4V9zJTaUVDsKzA5QQZnKWSNE/cXT
 maLB4j6lAquG7bpEOT3cr2Ov8BP9vTs=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c4945 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=69EAbJreAAAA:8
 a=niv629CSO499cM3ztgUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX2ekZSX4W5AR4
 W+lDH9BhI0K1Edol4tdB7Un1WC7rYKOKstHwlIzzXGijnotYJ+uku1rsXyvBhP0aWWaqFKZpO90
 j8kbCAIxSEw1LsD+IxQbVdRiOLD2vTYQ0ahddPhEuBw1kbaFd3EjkkbavOd4gjEuadNVLqj6Zjo
 KTcHSLF+PQ7tNWK3lFmAc4wNctTtGVFrB16Tjjm3jcJXmD7ai8+HjulKEZoNiaqs8ThlFVN9Al3
 zWnvMgUYy5FT4NvCKmW/xM0sYLOEP0jB7CAX+dF7PTbOGGzRIfVWQqPFLu5cZ/uWT3SWo/a+p3s
 w4N9t4UVJVAHCnjFxr6JjvS2wZGbmJ2kL+r1F7VN+tZ4+vRZaJh97Jk4iFvpYTSjZY1q/2FJ8o9
 maad2bRbXNV3EnB0GhEhDYJIINLYzIXnkjQALHapNEpSJaXFL5PQveCI7FiKgezuOglFpDUAaEM
 3vqkzKEkUd6Q3Mp1rZg==
X-Proofpoint-ORIG-GUID: 48RwgcnWg3sjfXEf3pax6gy_4WN-HZX_
X-Proofpoint-GUID: 48RwgcnWg3sjfXEf3pax6gy_4WN-HZX_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110075

Hi,

On 30-Nov-26 11:08, Kennedy Cheskaki wrote:
> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thank you for your work on this.

> ---
>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
> index 0f1701b..22bf83a 100644
> --- a/drivers/i2c/busses/i2c-cht-wc.c
> +++ b/drivers/i2c/busses/i2c-cht-wc.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/completion.h>
>  #include <linux/delay.h>
> +#include <linux/dmi.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/irq.h>
> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>  	.platform_data = &bq2589x_pdata,
>  };
>  
> +/********** Athesi RT80 charger IC settings **********/
> +static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };
> +
> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
> +	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),
> +	PROPERTY_ENTRY_BOOL("omit-battery-class"),
> +	PROPERTY_ENTRY_BOOL("disable-reset"),
> +	{ }
> +};
> +
> +static const struct software_node athesi_rt80_bq24192i_node = {
> +	.properties = athesi_rt80_bq24192i_props,
> +};
> +
> +static struct i2c_board_info athesi_rt80_board_info = {
> +	.type = "bq24192i",
> +	.addr = 0x6b,
> +	.dev_name = "bq24192i",
> +	.swnode = &athesi_rt80_bq24192i_node,
> +};
> +
>  static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  {
>  	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
> @@ -506,7 +528,11 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  		board_info = &lenovo_yoga_tab3_board_info;
>  		break;
>  	default:
> -		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
> +		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
> +		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80"))
> +			board_info = &athesi_rt80_board_info;
> +		else
> +			dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");

Instead of adding a DMI match here, please add a new INTEL_CHT_WC_xxxx type for 
this model to: include/linux/mfd/intel_soc_pmic.h

And do the DMI matching in drivers/mfd/intel_soc_pmic_chtwc.c like how it is
done for the other boards with an Cherry Trail SoC + Whiskey Cove PMIC.

The reason this is done this way is that we often need the match in multiple
places, like e.g. also:

drivers/extcon/extcon-intel-cht-wc.c
drivers/leds/leds-cht-wcove.c

I'm not sure if there is a micro-USB or Type-C USB connector on the tablet,
if there is you like need drivers/extcon/extcon-intel-cht-wc.c support
to send 5V out when a micr-USB / Type-C to USB-A host/receptacle dongle
is plugged in.

Regardless of if this is needed elsewhere, please handle this the same as
the other models for consistency.

Regards,

Hans


