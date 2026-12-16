Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439143;
	b=XW0SQ+eBVvYCMx7c9LrYaKTEC37hmX4iF8Ij+vyPIoxUxsxipD3EoR+7oMGsDWvq9695
	 U6WC7Lq99Pff+rkS+agAv1wcz4/xCz7z+qHwyPxTPnT2UVjXbFfrtE8/Wsx2etNAeVWdj
	 YAfwIra0Q6QHQIi602asqAsq3frfqBL7fksZdb3GAmU9LSrMxajuxlw6H3LH0OLsJDSw0
	 hT1gJr0Df+oeMaD9EaJGtGgaPrZSrWuJjPt2rscw7A4hrQTHPqqvbahUhXWgm+f93zX6O
	 VuL1Dt7FnbuLE1civ94DVKnQLrO9xPpDGSGAJN3cvMb8p2fE9Gizfx2L+zsPbQj+y3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=;
	b=rBXLeQfioY4hjiCANQNYSByTVVFRa2WOWGb9l5LoWnCE5TK0emcuHMTUfxi1g7VnTbyy
	 y2qY0h6ZJ2n6V+/+i5Tfzax0nJMovShtkerfbXkvN2Y4TR6f8QGzexx7F9nIThfPbCDix
	 wJYfx6y4IkSad7klQqUxtRTz/t8PVZigldORt/3omRvoLOuO3GlHdPFw8tB3L9aR9cHqL
	 TKe1CWPD8O3nr0h9xfkuys6p0gM6WqC8G8Ars1StirbCTIwUZSkl6HbQhP71o0j9yUbUy
	 dciUTj7BZcHkYl6CRr9Gj3u1C7ThusN6CSl8zCQUIofng35J5hS4fvT/Fd13DknY1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ant5H05e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJE3HHMr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4DE606A33E
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4DE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ant5H05e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJE3HHMr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPC04076764
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:39:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=; b=Ant5H05e+wdhr9Kw
	jaOOQpxIfjYuReltu+QVPOT8p833rfrSZSwH8a+5N6kap1mlvOB701oGej/enokk
	gqjCXbVMxGHu3fMcVVvi0V9RubuCWeE/NmCxxHWDbV0N9/gDnsdMPRArvb5/2QDO
	vW7EU9XCcKKpY5DIcWZLfArYl2Fbc6/1e2+p02cYfYE1o0rruOzBaW4Wk3ZMhgOd
	TTuZIeittymYqroY9+3VjqcOO0XcM95V/43pYU25Nc8sd4bDUFd+qi4U5uCrvFWo
	4dBIGhfB8abRi9wDMR2KbX7EDAq4M9PdRMcJJaOIPU/voWyaj8KzblnJgWvYogGY
	4Qt17g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7v0b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:39:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso113241cf.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 08:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439141; x=1798043941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=;
        b=QJE3HHMrQY7/uMInjXsdXwAmQHiwwRxtzfNMbGNW2x4/49c6GTmWkkczL7lZlfSdlJ
         fJ8ukc+PJSN5tmcZzLkoA8Hs7CO4oHSIWs7UTrhcu7t7uWkLZleuE6rwD9Q2cURzW/lJ
         MTr3XHjiqgRWWRs9q+kC4d4nKT3uHTEl9bkjYGkluuAtl7b1NlzFL+45NgGM6P3YE7cr
         oujPTj+LvPv6urVskTvz+OdLfH6uyErtTe3bTjlxD5l0X5PPwvTQHBrGSZaPsHuEXQJA
         +WI7dg477pk47nel+ajTDMGt5gMMcocwTnh++untkQCWNz0fZyO84XD/9sZeoj7dzgGL
         S+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439141; x=1798043941;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=;
        b=FL8HrmRYOWbTj3Vf6FVxYiSdmKWkceQBxDvGkzfm+QaEISpNuX7/FBNTQFoR/5sew3
         U3hTtdrOTUh/Q9mqDqdORj/C8+/z0f7lcg1ULKPO/2L9wsRV09Uc5vB1WXpkr+g5IDEd
         WkG0SzJd2Eq/XTo//P6ITJAmGrBDUKO+cpUtsxVBuYXxnOW298WNjl+6JTTcDyjuVqAX
         ZMN8RKF7uRUalxppEucy0+PTI8YHqCK/sSx/ypwanbME4Xyzw7IH1VQk5EDBtB3geiTX
         +Isyp2uMPCJgWIC/fvw5I2tfIQxKp2xUxoUIwN3vRXgMKNLc+ncnzivL+bzNIJ8BBsS5
         Fw5Q==
X-Forwarded-Encrypted: i=1; AL+hErGrmm8bbdp4YuccfgqFX5dsUN0KiIP+agtChau3WFWLqynydTmekrbY3ijCqp90W3ztLGYc/o1Jc7GtgtENCJ4KT49n@vger.kernel.org
X-Gm-Message-State: AB4q+uFwlT/l9Ttyi/TnMYF6y/LGrRzwx7LvUmHHhEHEuy1BU+cdPHnE
	4qbudyzNAiRInLr1Yb4TaLj2RDxzoclUBsShodQZ6cg9Oscxbla3m8NI0IPKll9yfrGiG89gYjY
	M3fdUTqWMNvoNWfb+NLNOC/+nTN29BY+arbIYlAVq2ikDUUEThvAICtspi2OGMB43/bqeiOnKZm
	ZZ
X-Gm-Gg: AZFdTZcnmcIjMVntp4HMV8rMi7iTX0ikQZiPa9ejiqsRVRyc6/mg9p+zQooB/xDVLiL
	s9d6bJQBCfTlUW2PfgoN52dThmggwSKx76r5b/strgCf14Wdc7zwJyv0y1ah+1dTQkNvYZJHtmP
	yXoW162VgyfLGPX0M28oCru0mF7s8C6eaY1k+RzkbZdymNT2D20Cm+Wr7Ln4HOnbCmAj6hjxH2h
	Vd7byR4fGclEF7XUX4HnH0tUIYig7ysyvoIA7jcAxsehY7kN1YLhFfjepeOjhpPLZTqQQIXzLW/
	tosoX3wq46EmmrH8t+ek0JJeYij/D42dE+YkkIqOTy6kaEVU9mTMa9bfU22EDtWVk1JqimCW/kX
	Rc6aZqiXl7d4fZgMAh+3e+W5PFIcTx7En83NBQ0Y1w8uPHEf4artcaSOzhTuyhyhqeP5+qlVG8C
	SZAfl50tnn2RSx0tIV1vZdJksKadpAIT+IFmHj5ce3X7X+cKsuLyUsLc1s/cJ0Fp7O0dEuPG+rD
	WjBU6D5oWZOvvBKZfnemU+7eK6g5xnfSPqecdAo9B3XLNHs5cCi6QM=
X-Received: by 2002:a05:622a:7a8c:b0:560:43f5:bb89 with SMTP id d75a77b69052e-56043f5bd28mr24298691cf.66.1797439140842;
        Wed, 16 Dec 2026 08:39:00 -0800 (PST)
X-Received: by 2002:a05:622a:7a8c:b0:560:43f5:bb89 with SMTP id d75a77b69052e-56043f5bd28mr24298351cf.66.1797439140274;
        Wed, 16 Dec 2026 08:39:00 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm96792466b.14.2026.12.16.08.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:38:59 -0800 (PST)
Message-ID: <f7df5836-75e1-4e61-8e4d-489510a22c3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:38:59 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: cht-wc: Add Athesi RT80 charger support
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-kernel@vger.kernel.org
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <20261215211327.11875-1-kkituyi@hotmail.com>
 <PA1P192MB32600499F33732355C63D98AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB32600499F33732355C63D98AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX9enYVNcePio1
 KP0uu7d44mo0z3ZYmkAbENp4s5pmO99MTZDlbWRwGod6+mQUW2nedA/k4sM7SG5bsVmzfAqKakQ
 u9khCdOuhETFBiV8IZMhyuvotMDuYT805euj1FAgAgUeUB7Tacz7t3840VnEuKahix0ohr4pMSn
 LSC9pmQPoRfO2bd8evCdrVRjfyAbhRFGGStsj7DBzuidY0WGkQjFlHINxm1hJsP7tly+n8aACK0
 nXoT2gK+TgAuTUxFIdtj9DFyk+ORKm+b6/RNLs+KzOmuqqeTYi0a5ptoMjtlj9Ne+GcVL6/0+K0
 DM7eNL8MepjB40l7W3xDd4wZ3G+LfAkgB3UBUlA5icDEUmpTghZHuQq8gyfa75sxCgLB0X9T6BE
 4zJ9h3BYxlk+xVk4vYVXAibNlj2Npr1Pg6chGUZH0H5ZtU0Mx7V52rwcybq+3pvvT84vFJ9PldK
 OT+WoZhlEQPhMb13WTA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22bea5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=69EAbJreAAAA:8
 a=EUspDBNiAAAA:8 a=QIHj-IAyOSTKkVzlpXgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX4o84zwkZK69r
 vEKj+qVoXZ3zGYKpsBjs9u9L17rN6/uJ2F4NOzAMkdFQ0LY7mJZfpR/dHbWQeFcpP40C2Dfw1q/
 KQESIpCJyerc70YLEqPPWUwI3ttBgbM=
X-Proofpoint-ORIG-GUID: 1mA96tMnScIfqNRUkbXi0Sg68kVQe6oJ
X-Proofpoint-GUID: 1mA96tMnScIfqNRUkbXi0Sg68kVQe6oJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160066

Hi,

On 15-Dec-26 22:13, Kennedy Cheskaki wrote:
> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> 
> The Athesi RT80 charges through a DC barrel jack rather than a micro-USB
> connector, so no "supplied-from" ("cht_wcove_pwrsrc") property is set;
> the bq24192i hardware defaults to a 2 A input current limit.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
> Changes in v2:
> - Match INTEL_CHT_WC_ATHESI_RT80 from intel_soc_pmic instead of using
>   dmi_match() directly in i2c-cht-wc.
> - Drop athesi_rt80_suppliers / "supplied-from" since the tablet charges
>   via a DC barrel jack rather than micro-USB.
> 
>  drivers/i2c/busses/i2c-cht-wc.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
> 
> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
> index 1111111..2222222 100644
> --- a/drivers/i2c/busses/i2c-cht-wc.c
> +++ b/drivers/i2c/busses/i2c-cht-wc.c
> @@ -423,6 +423,23 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>  	.platform_data = &bq2589x_pdata,
>  };
>  
> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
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
> @@ -505,6 +522,9 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  	case INTEL_CHT_WC_LENOVO_YT3_X90:
>  		board_info = &lenovo_yoga_tab3_board_info;
>  		break;
> +	case INTEL_CHT_WC_ATHESI_RT80:
> +		board_info = &athesi_rt80_board_info;
> +		break;
>  	default:
>  		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
>  		break;

