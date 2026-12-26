Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294332;
	b=uXK5UbYGaK1a4+Gqnx+uMUGV7pBsNWuGR/djoMrrwwBKpNs1qB1i1JNz8JkE79Vbqyve
	 A0w3465IABjBlcStS8qt627l+k5wB7uSn3xZSBa1/VYT0PxjN0Nfbd9BD094keqSh0FE+
	 OFa7714NHkNgTc/uNWl5rEwkuzkR7irdxjFn7XNQDlfBB5r9u7F7SozP686W4Z2lhDGtZ
	 pUHh3svYRiYe2vwUhiCtXCQ6v2oUZJUAiiMG04xX5r4PUX7JoWWZdHhgYxGLYAhc2X6Vv
	 P4vKAS66Zz6S6SyHHHyEiR1hN/R6MrXf66+Hgn9j80zlKov51tswtoVlN5J6D7CuWmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3PK6GoaknyugpwFVtPB/Le0Rr+OQ6SBJNCMZrNz/fhw=;
	b=J8tHhmGTtOSdbabHohbhQptpShRGeWaRbPnkHMYXDiOhTAfWSTuSgCCWRLSWq4NXx+U3
	 Xjvx8RSjWdo8FdbN3LXylUV6f7wDJqfZWNoQAzcugk72l8qxmJYZO2GlmBl6UqMQd3lyP
	 HeyOqtBK+DSHN8FXH+op9mbX2JC3RjdyOv+gCHLpRB94I/neeEIfLQfY4T+MlU+T53AKB
	 o19IK3pkNCUUMX2vBmPsaXduUNE9KJclcKmDXLUo3jBi/ylTBPcFXpczVSBBltNkquJTP
	 qnHHNgcHkvEfAI7Hr1BPi46khLyGoTPJWqWkD48XYc/IqV/wOjYW/sERU/YXzclH5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOfV+3RL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gtDpnYDq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD887606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 14:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD887606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOfV+3RL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gtDpnYDq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD72LQ2331806
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 14:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3PK6GoaknyugpwFVtPB/Le0Rr+OQ6SBJNCMZrNz/fhw=; b=UOfV+3RLe7w8VAiX
	GB4zXoyoARC5weq5YWKe57h6P5m4bTdEJeoAOwS0QMe1JyB2G9bqj7ZmVZZtQK9X
	V+MshFejeA0eOnUD1BYqbpS3n0RAb2YPmdnpl7E8bTUKKYE2LSbogWJJEdf89Z+4
	cdfhDAsAubPK4U1dynjmU5zztnL2Lf5OLbLxOjOdMyknDfISAioFb46cxlAd2cgo
	31BX4C9igLLLfkRkgpVVkm37ihISBL7uDkwb4vnWnh3G1OtJAT0bv4esxiWgqj3e
	h9ync6fxGoLV2ghpDtBmfJg1bkafJIJPzsf/kkMJrSy1WbG5TjRb/Yrebrrx1wFu
	KmgfRQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f8xyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 14:12:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593936so849937885a.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 06:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798294330; x=1798899130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3PK6GoaknyugpwFVtPB/Le0Rr+OQ6SBJNCMZrNz/fhw=;
        b=gtDpnYDqDGabNBga1WDrsD4g5BwH1nFelnyAcoQjzgHFk/orDKaYA5M2jed4WkSTWY
         /5sjFWR13N0M3so4x42OQjsG0U9FwzlhEHbri8X/vIVZLRCMQDNoSuElIKMEh3AhRRtG
         zavfnzsgT++5IC7fvSsG/z8BjdMwAI0Qff0TJKINxgPsVAbk6KzJ+2qNa74f0xLiCwom
         KTE9M8j8GrLDZF58nkAeJI1MxPcUiSsB2a4yv73l4bWlRruKwxhyJZ/KNtk8Vklx6dpQ
         ZCBaI2rlZXbkmWML0hBDS5f9B4NqVHqziAG+lyZjRioXADdNuashZcaHKMOl0d1ww9Do
         yfQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294330; x=1798899130;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PK6GoaknyugpwFVtPB/Le0Rr+OQ6SBJNCMZrNz/fhw=;
        b=vrVhn3357Pt84wKTnAd0VPy0SveMo9ok9/67YroETS5U5Zw/l3FetAyC95K5vvOydO
         hVNrdAr6afwNBqGoqmyG1I/dkNefZIhyh7KI1eXl7XKv8tuV/9CtANOIXpuBV9jVVsS3
         GgzvTPiUgAvIVq2yKfOk6RHpK1jMytMV+zYBP//gn1d3kO66pvk859tVlKILkzZqNCCu
         Fy8u+uTopPiDeyEukh2LtxDpYW0zP0d09c+rno+2FZQAnoa/whEEaWyib7F2xV2NVXUg
         nz2P14X5tTbpQIVDrk5y2yBmtZXFvKA3Y96Uj1KCR1vVVMHGpK2dYr1Rj/3c537yRkNd
         JTGw==
X-Forwarded-Encrypted: i=1; AL+hErGeHGLbvFu82o7VA8ZNWkO57xlZf7tDavfoZlGQ3Y4YTcR1STRg7W71dhlnCP0/hTWWbwbyn6nLe94AngwzKBc9T4E3@vger.kernel.org
X-Gm-Message-State: AB4q+uED6GpRse2CV8L+lUkrc2U2wHNizfETlRTeDv7io1mAcoUdquoh
	/qr+WleOxLYrauvkJunSaNBshcmabOWbjcowBESTNvO/D9JZ7Ew0iyoLgGY58WZr1SnT6PoFuCh
	zWEBoResx4DvZrehkYlPcq3uPqUOJ1BcUMmjez5A1s4jzMDyjnuBfSkCSWsAb4vaTk4GohGBd6A
	9Cgp2AO2UT3/0=
X-Gm-Gg: AZFdTZc8vuIDPJfRBX+7Dd6CIFYY9An2XIWXAf+EBL/s4KOUtr0yKyo/fIL82xTK6KK
	JtKZf+MdhaWwRHsQSQ5CWCo8IbWJ1tbHy9CEDjuBfJhLmoKugtnNfY59v9seLSYcQYsElxlwtEo
	IXGbAN3pyNXKKhJoCtFcIDlfUqnYvVMDDaNh/kMWBh0pCFLNow/w++LIzIWIyOeDGzDYWfC7eAW
	GrddVU7l7neT1hoTA+B3qtxyEBVqsDZj+0nPmgj8qTN7TvxpIOz4+sW7IQEmc6vpXAX9/yzE0OJ
	r8Jf0Vmoth/b0sPJye51bq4XFQC7aN6lkQgHDoCNkmK8XbTW1451QYDdhEX/YtHqR+h4d1dGA9s
	DWSiU9rMfimEIMijtWhmAl8gSD/tD0TnqNWtd8VtnGI7lwacbikORT/QAdGqHApc1OL7IzP1dfm
	JBhxYmUodhDhQ61kHwBWFNQMbwTDR2q6DIFStv/NR1ZCjY2DtpfZ2l0YJLu1OMxr1REyVAGjcXc
	xsqEAulzpObSOqJGAmjpjJ8em7n9af3RUt+5XvGmFNcuHVVLCMQfEM=
X-Received: by 2002:a05:620a:440f:b0:94c:226b:ad60 with SMTP id af79cd13be357-95627842318mr2445374285a.2.1798294329412;
        Sat, 26 Dec 2026 06:12:09 -0800 (PST)
X-Received: by 2002:a05:620a:440f:b0:94c:226b:ad60 with SMTP id af79cd13be357-95627842318mr2445364885a.2.1798294328642;
        Sat, 26 Dec 2026 06:12:08 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm6150957a12.11.2026.12.26.06.12.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:12:06 -0800 (PST)
Message-ID: <4c44ef5f-28da-4659-af61-fdbf8ac64386@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 15:12:04 +0100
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
Subject: Re: [PATCH v3] media: i2c: Add Himax HM2051 camera sensor driver
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
        linux-media@vger.kernel.org
Cc: Tarang Raval <tarang.raval@siliconsignals.io>,
        platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
References: <20261215210842.11582-1-kkituyi@hotmail.com>
 <PA1P192MB3260A2262B25B0DF7CFF5C41B75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB3260A2262B25B0DF7CFF5C41B75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jEAgjfZm2fn3X-OQxKdEHvc1QtkMcMXs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NiBTYWx0ZWRfX+jOTomEAFn/5
 CCgN2/vbzu+gDcMls7fZpq7pRUz6gKJURqmp+h7+zhcodF4prbT58XDJr0Mpiq7B6IwHsWFjRkL
 q/jj/KZo9PdHRCteCaLuxU4TiNV0AatfLmjLC5qPUcq8C85+QWQIdxS2bvzZiwg6YWBS6Yr4ezn
 RRFHwDRjMNiUMZ3q8+X5HGPgSTVQUTh85v+e6BVAnPSzt7PFW8KMIrX+0/HEngkY/EvY+e1GoiX
 7QaffSa93i4H0fhAUDS3FokhHunWHfRRAItGNdngRAzojHK4hbWVfpHKfIQkPk5xnWguOzC49fS
 7MUgMOh2Gg/+e+YJmHTZtpGcklci8kS9rGhHoYAga0Nmle08DM0GORAAPnlGOO6KvrsyYEHryAN
 4YFoaddBzpudolDpCeVA1/LJzq07XjOrWsqIwFl7gP3HDHCRo37JuCczED80QykN+tOzcll0TRW
 jVYiqvrHAdMv6IkFvvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NiBTYWx0ZWRfX8AodjIB8IU16
 TFWqinhBAD08M+Rd+/+ELDDSIqv/AAOQwPbtqGjqSMK+VYEnwbiibyfLJWpzao9+8myrt+VFZXP
 qQmM8p/snT4ckecS3/rZJE95tMsaeCc=
X-Proofpoint-ORIG-GUID: jEAgjfZm2fn3X-OQxKdEHvc1QtkMcMXs
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b2fcb3a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=69EAbJreAAAA:8 a=9FzR8kkhzRL6YWS2kPMA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260056

Hi Kennedy,

On 15-Dec-26 22:52, Kennedy Cheskaki wrote:
> Add V4L2 subdevice driver for the Himax HM2051 2MP CMOS image sensor
> (ACPI HID HIMX2051), supporting 1616x1216 and 1296x736 at 30 fps.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thank you for your work on this.

First of all I think that rather than the special reg_block struct
you've invented to allow a delay between certain register writes,
you should look into adding a CCI_DELAY macro + handling to
the generic v4l2-cci code. E.g. extend include/media/v4l2-cci.h
with:

/* Flag to indicate a delay rather than a reg-write in a cci_reg_sequence */
#define CCI_REG_DELAY			BIT(21)

/* This indicates a delay rather than a reg-write in a cci_reg_sequence */
#define CCI_DELAY_US(us)		(CCI_REG_DELAY | (us))

Combined with adding support for delays with fsleep(),
rather than reg-writes to cci_multi_reg_write().

and then in your reg sequences do something like:

	CCI_REG8(12, 5678),
	CCI_REG8(13, 5678),
	CCI_DELAY(50 * USEC_PER_MSEC), /* Delay 50 ms */
	CCI_REG8(14, 5678),
	CCI_REG8(15, 5678),

And the same for "Use separate CCI_REG8() accesses for chip ID
(0x0001/0x0002) and exposure (0x0015/0x0016)"

I think this too needs a special CCI flag, rather then DIY code, e.g.
add:

#define CCI_REG_NO_AUTU_ADDR_INC	BIT(22)

and

/* 16 bit value in 2 separate I2C byte accesses */
#define CCI_REG2X8(x) 
	(CCI_REG_NO_AUTU_ADDR_IN | (2 << CCI_REG_WIDTH_SHIFT) | (x))

+ handling for this in cci_read() + cci_write()

This will both make your code cleaner as well as add some nice infra
to make things easier for other sensor drivers.

Talking about making things easier:

Recently we have been seeing a lot of new sensor driver submissions
from the community (which is good) but there is a lot of boiler-plate
code copied from one driver to the next. Sometimes including known, never
fixed bugs.

From a quick glance this driver seems to mostly adopt all newest practices
and not use some deprecated APIs as we often see with new sensor drivers.

But still IMHO it would be good if you can rebase this on top of
the new (very fresh, just posted hours ago) v4l2 mode-list based sensor
driver helpers (a single mode also counts as a mode-list):

https://lore.kernel.org/linux-media/20261226114140.45586-1-johannes.goede@oss.qualcomm.com/

Note this is just v1 and still under review, but I'm hopefully that
Sakari will like the concept and that we can get this reviewed and
merged soon which should help us with merging new drivers like this
because:

a) There is a long-standing rework of some of the camera sensor APIs, to
something called the "Common Raw Sensor model" and I know that Sakari is
a bit hesitant to merge new sensor drivers since these than later need to be
re-worked to support this new model. Using the new v4l2-ml-sensor framework
means we only need to do this rework there once and then all drivers using
this will automatically support the new sensor model:

https://lore.kernel.org/linux-media/20261207124606.304453-1-sakari.ailus@linux.intel.com/

b) This will make reviewing new drivers like yours a lot easier, a lot of
the problems are often in the boiler-plate code (*). Using the framework
allows easier review and focussing on actual sensor specific problems like
if the exposure / gain controls have the correct range and granularity.

So despite the merging of the v4l2-ml-sensor helpers not being a done
deal yet, I hope you can give converting your driver on top a try.

Converting your driver may also provide valuable feedback for shortcomings
in the v4l2-ml-sensor helpers/framework.

Regards,

Hans


*) Note I did not do a detailed review of the boiler-plate code in your
driver and I'm not claiming there are actually any issues there.





 

> ---
> Changes in v3:
> - Use devm_v4l2_sensor_clk_get() to obtain xvclk on ACPI/ipu-bridge platforms
> - Use separate CCI_REG8() accesses for chip ID (0x0001/0x0002) and exposure
>   (0x0015/0x0016), as HM2051 does not support 16-bit auto-increment reads/writes
> 
> Changes in v2:
> - Keep register tables inside drivers/media/i2c/hm2051.c (drop hm2051_tables.h)
> - Use container_of_const() in to_hm2051()
> - Convert register read/write operations to the V4L2 CCI interface
> - Use enable_streams and disable_streams pad ops (with v4l2_subdev_s_stream_helper)
> 
>  drivers/media/i2c/hm2051.c | 896 ++++++++++++++++++++++++++++++
>  1 file changed, 896 insertions(+)
>  create mode 100644 drivers/media/i2c/hm2051.c
> 
> diff --git a/drivers/media/i2c/hm2051.c b/drivers/media/i2c/hm2051.c
> new file mode 100644
> index 0000000..1111111
> --- /dev/null
> +++ b/drivers/media/i2c/hm2051.c
> @@ -0,0 +1,896 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Himax HM2051 CMOS image sensor V4L2 subdevice driver
> + * Register tables and mode parameters extracted from Intel Unicam Windows driver.
> + */
> +
> +#include <linux/acpi.h>
> +#include <linux/clk.h>
> +#include <linux/container_of.h>
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/pm_runtime.h>
> +#include <media/v4l2-cci.h>
> +#include <media/v4l2-common.h>
> +#include <media/v4l2-ctrls.h>
> +#include <media/v4l2-device.h>
> +#include <media/v4l2-fwnode.h>
> +#include <media/v4l2-subdev.h>
> +
> +#define HM2051_REG_CHIP_ID_H		CCI_REG8(0x0001)
> +#define HM2051_REG_CHIP_ID_L		CCI_REG8(0x0002)
> +#define HM2051_CHIP_ID			0x2051
> +
> +#define HM2051_REG_CMU_UPDATE		CCI_REG8(0x0000)
> +#define HM2051_REG_EXPOSURE_H		CCI_REG8(0x0015)
> +#define HM2051_REG_EXPOSURE_L		CCI_REG8(0x0016)
> +#define HM2051_REG_GAIN			CCI_REG8(0x0018)
> +
> +#define HM2051_EXPOSURE_MIN		1
> +#define HM2051_EXPOSURE_MAX		0x1fff
> +#define HM2051_EXPOSURE_DEFAULT		4000
> +
> +#define HM2051_GAIN_MIN			0
> +#define HM2051_GAIN_MAX			0xff
> +#define HM2051_GAIN_DEFAULT		200
> +
> +#define HM2051_PIXEL_RATE		48000000ULL
> +#define HM2051_LINK_FREQ		240000000ULL
> +
> +#define HM2051_NATIVE_WIDTH		1616
> +#define HM2051_NATIVE_HEIGHT		1216
> +
> +struct hm2051_reg_block {
> +	const struct cci_reg_sequence *regs;
> +	unsigned int num_regs;
> +	unsigned int delay_ms;
> +};
> +
> +struct hm2051_mode {
> +	u32 width;
> +	u32 height;
> +	u32 fps;
> +	u32 hts;
> +	u32 vts;
> +	const struct hm2051_reg_block *blocks;
> +	unsigned int num_blocks;
> +};
> +
> +static const struct cci_reg_sequence hm2051_init_regs_part0[] = {
> +	{ CCI_REG8(0x0022), 0x00 },
> +	{ CCI_REG8(0x0000), 0x00 },
> +	{ CCI_REG8(0x0100), 0x00 },
> +	{ CCI_REG8(0x0101), 0x00 },
> +	{ CCI_REG8(0x0005), 0x02 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_init_regs_part1[] = {
> +	{ CCI_REG8(0x0026), 0x08 },
> +	{ CCI_REG8(0x002a), 0x52 },
> +	{ CCI_REG8(0x0006), 0x00 },
> +	{ CCI_REG8(0x000f), 0x00 },
> +	{ CCI_REG8(0x0024), 0x40 },
> +	{ CCI_REG8(0x0027), 0x23 },
> +	{ CCI_REG8(0x0065), 0x01 },
> +	{ CCI_REG8(0x0074), 0x13 },
> +	{ CCI_REG8(0x002b), 0x00 },
> +	{ CCI_REG8(0x002c), 0x06 },
> +	{ CCI_REG8(0x0040), 0x00 },
> +	{ CCI_REG8(0x0044), 0x03 },
> +	{ CCI_REG8(0x0045), 0x63 },
> +	{ CCI_REG8(0x0046), 0x5f },
> +	{ CCI_REG8(0x0049), 0xc0 },
> +	{ CCI_REG8(0x004b), 0x03 },
> +	{ CCI_REG8(0x0070), 0x2f },
> +	{ CCI_REG8(0x0072), 0xfb },
> +	{ CCI_REG8(0x0073), 0x77 },
> +	{ CCI_REG8(0x0075), 0x40 },
> +	{ CCI_REG8(0x0078), 0x65 },
> +	{ CCI_REG8(0x0080), 0x98 },
> +	{ CCI_REG8(0x0082), 0x09 },
> +	{ CCI_REG8(0x0083), 0x3c },
> +	{ CCI_REG8(0x0087), 0x41 },
> +	{ CCI_REG8(0x008d), 0x20 },
> +	{ CCI_REG8(0x008e), 0x30 },
> +	{ CCI_REG8(0x009d), 0x11 },
> +	{ CCI_REG8(0x009e), 0x12 },
> +	{ CCI_REG8(0x0090), 0x00 },
> +	{ CCI_REG8(0x0091), 0x01 },
> +	{ CCI_REG8(0x0092), 0x02 },
> +	{ CCI_REG8(0x0093), 0x03 },
> +	{ CCI_REG8(0x00c0), 0x64 },
> +	{ CCI_REG8(0x00c1), 0x15 },
> +	{ CCI_REG8(0x00c2), 0x00 },
> +	{ CCI_REG8(0x00c3), 0x02 },
> +	{ CCI_REG8(0x00c4), 0x0b },
> +	{ CCI_REG8(0x00c6), 0x83 },
> +	{ CCI_REG8(0x00c7), 0x02 },
> +	{ CCI_REG8(0x00cc), 0x00 },
> +	{ CCI_REG8(0x4b3b), 0x12 },
> +	{ CCI_REG8(0x4b41), 0x10 },
> +	{ CCI_REG8(0x0165), 0x03 },
> +	{ CCI_REG8(0x018c), 0x00 },
> +	{ CCI_REG8(0x0195), 0x06 },
> +	{ CCI_REG8(0x0196), 0x4f },
> +	{ CCI_REG8(0x0197), 0x04 },
> +	{ CCI_REG8(0x0198), 0xbf },
> +	{ CCI_REG8(0x0144), 0x12 },
> +	{ CCI_REG8(0x0140), 0x20 },
> +	{ CCI_REG8(0x015a), 0x80 },
> +	{ CCI_REG8(0x015d), 0x20 },
> +	{ CCI_REG8(0x0160), 0x65 },
> +	{ CCI_REG8(0x001d), 0x40 },
> +	{ CCI_REG8(0x0006), 0x00 },
> +	{ CCI_REG8(0x000d), 0x00 },
> +	{ CCI_REG8(0x000e), 0x00 },
> +	{ CCI_REG8(0x000f), 0x00 },
> +	{ CCI_REG8(0x0024), 0x40 },
> +	{ CCI_REG8(0x0027), 0x23 },
> +	{ CCI_REG8(0x0065), 0x01 },
> +	{ CCI_REG8(0x0074), 0x13 },
> +	{ CCI_REG8(0x0160), 0x65 },
> +	{ CCI_REG8(0x0183), 0x00 },
> +	{ CCI_REG8(0x0123), 0xc5 },
> +	{ CCI_REG8(0x4b50), 0x08 },
> +	{ CCI_REG8(0x4b51), 0xe2 },
> +	{ CCI_REG8(0x4b0a), 0x06 },
> +	{ CCI_REG8(0x4b0b), 0x50 },
> +	{ CCI_REG8(0x4b20), 0x9e },
> +	{ CCI_REG8(0x4b07), 0xbd },
> +	{ CCI_REG8(0x4b30), 0x0e },
> +	{ CCI_REG8(0x4b30), 0x0f },
> +};
> +
> +static const struct hm2051_reg_block hm2051_init_regs_blocks[] = {
> +	{ hm2051_init_regs_part0, ARRAY_SIZE(hm2051_init_regs_part0), 100 },
> +	{ hm2051_init_regs_part1, ARRAY_SIZE(hm2051_init_regs_part1), 0 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_1616x1216_regs_part0[] = {
> +	{ CCI_REG8(0x0022), 0x00 },
> +	{ CCI_REG8(0x0000), 0x00 },
> +	{ CCI_REG8(0x0100), 0x00 },
> +	{ CCI_REG8(0x0101), 0x00 },
> +	{ CCI_REG8(0x0005), 0x02 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_1616x1216_regs_part1[] = {
> +	{ CCI_REG8(0x0026), 0x07 },
> +	{ CCI_REG8(0x002a), 0x43 },
> +	{ CCI_REG8(0x0006), 0x00 },
> +	{ CCI_REG8(0x000f), 0x00 },
> +	{ CCI_REG8(0x0024), 0x40 },
> +	{ CCI_REG8(0x0027), 0x23 },
> +	{ CCI_REG8(0x0065), 0x01 },
> +	{ CCI_REG8(0x0074), 0x13 },
> +	{ CCI_REG8(0x002b), 0x00 },
> +	{ CCI_REG8(0x002c), 0x06 },
> +	{ CCI_REG8(0x0040), 0x00 },
> +	{ CCI_REG8(0x0044), 0x03 },
> +	{ CCI_REG8(0x0045), 0x63 },
> +	{ CCI_REG8(0x0046), 0x5f },
> +	{ CCI_REG8(0x0049), 0xc0 },
> +	{ CCI_REG8(0x004b), 0x03 },
> +	{ CCI_REG8(0x0070), 0x2f },
> +	{ CCI_REG8(0x0072), 0xfb },
> +	{ CCI_REG8(0x0073), 0x77 },
> +	{ CCI_REG8(0x0075), 0x40 },
> +	{ CCI_REG8(0x0078), 0x65 },
> +	{ CCI_REG8(0x0080), 0x98 },
> +	{ CCI_REG8(0x0082), 0x09 },
> +	{ CCI_REG8(0x0083), 0x3c },
> +	{ CCI_REG8(0x0087), 0x41 },
> +	{ CCI_REG8(0x008d), 0x20 },
> +	{ CCI_REG8(0x008e), 0x30 },
> +	{ CCI_REG8(0x009d), 0x11 },
> +	{ CCI_REG8(0x009e), 0x12 },
> +	{ CCI_REG8(0x0090), 0x00 },
> +	{ CCI_REG8(0x0091), 0x01 },
> +	{ CCI_REG8(0x0092), 0x02 },
> +	{ CCI_REG8(0x0093), 0x03 },
> +	{ CCI_REG8(0x00c0), 0x64 },
> +	{ CCI_REG8(0x00c1), 0x15 },
> +	{ CCI_REG8(0x00c2), 0x00 },
> +	{ CCI_REG8(0x00c3), 0x02 },
> +	{ CCI_REG8(0x00c4), 0x0b },
> +	{ CCI_REG8(0x00c6), 0x83 },
> +	{ CCI_REG8(0x00c7), 0x02 },
> +	{ CCI_REG8(0x00cc), 0x00 },
> +	{ CCI_REG8(0x4b3b), 0x12 },
> +	{ CCI_REG8(0x4b41), 0x10 },
> +	{ CCI_REG8(0x0165), 0x03 },
> +	{ CCI_REG8(0x018c), 0x00 },
> +	{ CCI_REG8(0x0195), 0x06 },
> +	{ CCI_REG8(0x0196), 0x4f },
> +	{ CCI_REG8(0x0197), 0x04 },
> +	{ CCI_REG8(0x0198), 0xbf },
> +	{ CCI_REG8(0x0144), 0x12 },
> +	{ CCI_REG8(0x0140), 0x20 },
> +	{ CCI_REG8(0x015a), 0x80 },
> +	{ CCI_REG8(0x015d), 0x20 },
> +	{ CCI_REG8(0x0160), 0x65 },
> +	{ CCI_REG8(0x001d), 0x40 },
> +	{ CCI_REG8(0x0006), 0x00 },
> +	{ CCI_REG8(0x000d), 0x00 },
> +	{ CCI_REG8(0x000e), 0x00 },
> +	{ CCI_REG8(0x000f), 0x00 },
> +	{ CCI_REG8(0x0024), 0x40 },
> +	{ CCI_REG8(0x0027), 0x23 },
> +	{ CCI_REG8(0x0065), 0x01 },
> +	{ CCI_REG8(0x0074), 0x13 },
> +	{ CCI_REG8(0x0160), 0x65 },
> +	{ CCI_REG8(0x0183), 0x00 },
> +	{ CCI_REG8(0x0123), 0xc5 },
> +	{ CCI_REG8(0x4b50), 0x08 },
> +	{ CCI_REG8(0x4b51), 0xe2 },
> +	{ CCI_REG8(0x4b0a), 0x06 },
> +	{ CCI_REG8(0x4b0b), 0x50 },
> +	{ CCI_REG8(0x4b20), 0x9e },
> +	{ CCI_REG8(0x4b07), 0xbd },
> +	{ CCI_REG8(0x4b30), 0x0e },
> +	{ CCI_REG8(0x4b30), 0x0f },
> +	{ CCI_REG8(0x0000), 0x00 },
> +	{ CCI_REG8(0x0100), 0x00 },
> +	{ CCI_REG8(0x0101), 0x00 },
> +	{ CCI_REG8(0x0005), 0x02 },
> +	{ CCI_REG8(0x0025), 0x00 },
> +	{ CCI_REG8(0x0100), 0x01 },
> +	{ CCI_REG8(0x0165), 0x03 },
> +	{ CCI_REG8(0x018c), 0x00 },
> +	{ CCI_REG8(0x0195), 0x06 },
> +	{ CCI_REG8(0x0196), 0x4f },
> +	{ CCI_REG8(0x0197), 0x04 },
> +	{ CCI_REG8(0x0198), 0xbf },
> +	{ CCI_REG8(0x0144), 0x10 },
> +	{ CCI_REG8(0x0140), 0x20 },
> +	{ CCI_REG8(0x015a), 0x30 },
> +	{ CCI_REG8(0x015d), 0xff },
> +	{ CCI_REG8(0x0160), 0x61 },
> +};
> +
> +static const struct hm2051_reg_block hm2051_1616x1216_regs_blocks[] = {
> +	{ hm2051_1616x1216_regs_part0, ARRAY_SIZE(hm2051_1616x1216_regs_part0), 150 },
> +	{ hm2051_1616x1216_regs_part1, ARRAY_SIZE(hm2051_1616x1216_regs_part1), 0 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_1296x736_regs_part0[] = {
> +	{ CCI_REG8(0x0022), 0x00 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_1296x736_regs_part1[] = {
> +	{ CCI_REG8(0x0000), 0x00 },
> +	{ CCI_REG8(0x0100), 0x00 },
> +	{ CCI_REG8(0x0101), 0x00 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_1296x736_regs_part2[] = {
> +	{ CCI_REG8(0x0005), 0x02 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_1296x736_regs_part3[] = {
> +	{ CCI_REG8(0x0026), 0x07 },
> +	{ CCI_REG8(0x002a), 0x43 },
> +	{ CCI_REG8(0x0006), 0x04 },
> +	{ CCI_REG8(0x000f), 0x00 },
> +	{ CCI_REG8(0x0024), 0x40 },
> +	{ CCI_REG8(0x0027), 0x23 },
> +	{ CCI_REG8(0x0065), 0x01 },
> +	{ CCI_REG8(0x0074), 0x1b },
> +	{ CCI_REG8(0x002b), 0x00 },
> +	{ CCI_REG8(0x002c), 0x06 },
> +	{ CCI_REG8(0x0040), 0x00 },
> +	{ CCI_REG8(0x0044), 0x03 },
> +	{ CCI_REG8(0x0045), 0x63 },
> +	{ CCI_REG8(0x0046), 0x5f },
> +	{ CCI_REG8(0x0049), 0xc0 },
> +	{ CCI_REG8(0x004b), 0x03 },
> +	{ CCI_REG8(0x0070), 0x2f },
> +	{ CCI_REG8(0x0072), 0xfb },
> +	{ CCI_REG8(0x0073), 0x77 },
> +	{ CCI_REG8(0x0075), 0x40 },
> +	{ CCI_REG8(0x0078), 0x65 },
> +	{ CCI_REG8(0x0080), 0x98 },
> +	{ CCI_REG8(0x0082), 0x09 },
> +	{ CCI_REG8(0x0083), 0x3c },
> +	{ CCI_REG8(0x0087), 0x41 },
> +	{ CCI_REG8(0x008d), 0x20 },
> +	{ CCI_REG8(0x008e), 0x30 },
> +	{ CCI_REG8(0x009d), 0x11 },
> +	{ CCI_REG8(0x009e), 0x12 },
> +	{ CCI_REG8(0x0090), 0x00 },
> +	{ CCI_REG8(0x0091), 0x01 },
> +	{ CCI_REG8(0x0092), 0x02 },
> +	{ CCI_REG8(0x0093), 0x03 },
> +	{ CCI_REG8(0x00c0), 0x64 },
> +	{ CCI_REG8(0x00c1), 0x15 },
> +	{ CCI_REG8(0x00c2), 0x00 },
> +	{ CCI_REG8(0x00c3), 0x02 },
> +	{ CCI_REG8(0x00c4), 0x0b },
> +	{ CCI_REG8(0x00c6), 0x83 },
> +	{ CCI_REG8(0x00c7), 0x02 },
> +	{ CCI_REG8(0x00cc), 0x00 },
> +	{ CCI_REG8(0x4b3b), 0x12 },
> +	{ CCI_REG8(0x4b41), 0x10 },
> +	{ CCI_REG8(0x0165), 0x03 },
> +	{ CCI_REG8(0x018c), 0x00 },
> +	{ CCI_REG8(0x0195), 0x06 },
> +	{ CCI_REG8(0x0196), 0x4f },
> +	{ CCI_REG8(0x0197), 0x04 },
> +	{ CCI_REG8(0x0198), 0xbf },
> +	{ CCI_REG8(0x0144), 0x12 },
> +	{ CCI_REG8(0x0140), 0x20 },
> +	{ CCI_REG8(0x015a), 0x80 },
> +	{ CCI_REG8(0x015d), 0x20 },
> +	{ CCI_REG8(0x0160), 0x65 },
> +	{ CCI_REG8(0x0123), 0xd5 },
> +	{ CCI_REG8(0x0660), 0x00 },
> +	{ CCI_REG8(0x0661), 0xa0 },
> +	{ CCI_REG8(0x0662), 0x05 },
> +	{ CCI_REG8(0x0663), 0xaf },
> +	{ CCI_REG8(0x0664), 0x00 },
> +	{ CCI_REG8(0x0665), 0x2e },
> +	{ CCI_REG8(0x0666), 0x03 },
> +	{ CCI_REG8(0x0667), 0x0d },
> +	{ CCI_REG8(0x4b50), 0x00 },
> +	{ CCI_REG8(0x4b51), 0xcd },
> +	{ CCI_REG8(0x4b0a), 0x05 },
> +	{ CCI_REG8(0x4b0b), 0x10 },
> +	{ CCI_REG8(0x4b20), 0xde },
> +	{ CCI_REG8(0x4b07), 0xbd },
> +	{ CCI_REG8(0x0000), 0x00 },
> +	{ CCI_REG8(0x0100), 0x00 },
> +	{ CCI_REG8(0x0101), 0x00 },
> +	{ CCI_REG8(0x0005), 0x03 },
> +	{ CCI_REG8(0x0025), 0x00 },
> +	{ CCI_REG8(0x0100), 0x01 },
> +	{ CCI_REG8(0x0165), 0x03 },
> +	{ CCI_REG8(0x018c), 0x00 },
> +	{ CCI_REG8(0x0195), 0x06 },
> +	{ CCI_REG8(0x0196), 0x4f },
> +	{ CCI_REG8(0x0197), 0x04 },
> +	{ CCI_REG8(0x0198), 0xbf },
> +	{ CCI_REG8(0x0144), 0x10 },
> +	{ CCI_REG8(0x0140), 0x20 },
> +	{ CCI_REG8(0x015a), 0x30 },
> +	{ CCI_REG8(0x015d), 0xff },
> +	{ CCI_REG8(0x0160), 0x61 },
> +};
> +
> +static const struct hm2051_reg_block hm2051_1296x736_regs_blocks[] = {
> +	{ hm2051_1296x736_regs_part0, ARRAY_SIZE(hm2051_1296x736_regs_part0), 40 },
> +	{ hm2051_1296x736_regs_part1, ARRAY_SIZE(hm2051_1296x736_regs_part1), 50 },
> +	{ hm2051_1296x736_regs_part2, ARRAY_SIZE(hm2051_1296x736_regs_part2), 100 },
> +	{ hm2051_1296x736_regs_part3, ARRAY_SIZE(hm2051_1296x736_regs_part3), 0 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_stream_on_regs[] = {
> +	{ CCI_REG8(0x0100), 0x01 },
> +	{ CCI_REG8(0x0101), 0x01 },
> +	{ CCI_REG8(0x0005), 0x01 },
> +};
> +
> +static const struct cci_reg_sequence hm2051_stream_off_regs[] = {
> +	{ CCI_REG8(0x0005), 0x00 },
> +};
> +
> +static const struct hm2051_mode supported_modes[] = {
> +	{
> +		.width = 1616,
> +		.height = 1216,
> +		.fps = 30,
> +		.hts = 1800,
> +		.vts = 1260,
> +		.blocks = hm2051_1616x1216_regs_blocks,
> +		.num_blocks = ARRAY_SIZE(hm2051_1616x1216_regs_blocks),
> +	},
> +	{
> +		.width = 1296,
> +		.height = 736,
> +		.fps = 30,
> +		.hts = 1800,
> +		.vts = 800,
> +		.blocks = hm2051_1296x736_regs_blocks,
> +		.num_blocks = ARRAY_SIZE(hm2051_1296x736_regs_blocks),
> +	},
> +};
> +
> +static const s64 link_freq_menu_items[] = {
> +	HM2051_LINK_FREQ,
> +};
> +
> +struct hm2051 {
> +	struct v4l2_subdev sd;
> +	struct media_pad pad;
> +	struct v4l2_ctrl_handler ctrl_handler;
> +	struct regmap *regmap;
> +	struct clk *xvclk;
> +	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *powerdown_gpio;
> +	struct v4l2_ctrl *pixel_rate;
> +	struct v4l2_ctrl *link_freq;
> +	struct v4l2_ctrl *hblank;
> +	struct v4l2_ctrl *vblank;
> +	struct v4l2_ctrl *exposure;
> +	struct v4l2_ctrl *gain;
> +	const struct hm2051_mode *cur_mode;
> +};
> +
> +static inline struct hm2051 *to_hm2051(struct v4l2_subdev *sd)
> +{
> +	return container_of_const(sd, struct hm2051, sd);
> +}
> +
> +static int hm2051_write_reg_blocks(struct regmap *regmap,
> +				   const struct hm2051_reg_block *blocks,
> +				   unsigned int num_blocks)
> +{
> +	unsigned int i;
> +	int ret = 0;
> +
> +	for (i = 0; i < num_blocks; i++) {
> +		ret = cci_multi_reg_write(regmap, blocks[i].regs,
> +					  blocks[i].num_regs, NULL);
> +		if (ret)
> +			return ret;
> +
> +		if (blocks[i].delay_ms)
> +			msleep(blocks[i].delay_ms);
> +	}
> +
> +	return 0;
> +}
> +
> +static int hm2051_power_on(struct hm2051 *hm2051)
> +{
> +	int ret;
> +
> +	ret = clk_prepare_enable(hm2051->xvclk);
> +	if (ret)
> +		return ret;
> +
> +	gpiod_set_value_cansleep(hm2051->powerdown_gpio, 0);
> +	gpiod_set_value_cansleep(hm2051->reset_gpio, 0);
> +	usleep_range(5000, 10000);
> +	return 0;
> +}
> +
> +static void hm2051_power_off(struct hm2051 *hm2051)
> +{
> +	gpiod_set_value_cansleep(hm2051->reset_gpio, 1);
> +	gpiod_set_value_cansleep(hm2051->powerdown_gpio, 1);
> +	clk_disable_unprepare(hm2051->xvclk);
> +}
> +
> +static int hm2051_identify(struct hm2051 *hm2051)
> +{
> +	struct i2c_client *client = v4l2_get_subdevdata(&hm2051->sd);
> +	u64 id_h = 0, id_l = 0;
> +	u16 id;
> +	int ret = 0;
> +
> +	cci_read(hm2051->regmap, HM2051_REG_CHIP_ID_H, &id_h, &ret);
> +	cci_read(hm2051->regmap, HM2051_REG_CHIP_ID_L, &id_l, &ret);
> +	if (ret)
> +		return ret;
> +
> +	id = ((u16)id_h << 8) | id_l;
> +
> +	if (id != HM2051_CHIP_ID) {
> +		dev_err(&client->dev, "chip id mismatch: 0x%04x (expected 0x%04x)\n",
> +			id, HM2051_CHIP_ID);
> +		return -ENODEV;
> +	}
> +
> +	dev_info(&client->dev, "found HM2051 sensor (chip id 0x%04x)\n", id);
> +	return 0;
> +}
> +
> +static int hm2051_set_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct hm2051 *hm2051 = container_of(ctrl->handler, struct hm2051,
> +					     ctrl_handler);
> +	struct i2c_client *client = v4l2_get_subdevdata(&hm2051->sd);
> +	int ret = 0;
> +
> +	if (pm_runtime_get_if_in_use(&client->dev) <= 0)
> +		return 0;
> +
> +	switch (ctrl->id) {
> +	case V4L2_CID_EXPOSURE:
> +		cci_write(hm2051->regmap, HM2051_REG_EXPOSURE_H, (ctrl->val >> 8) & 0xff, &ret);
> +		cci_write(hm2051->regmap, HM2051_REG_EXPOSURE_L, ctrl->val & 0xff, &ret);
> +		cci_write(hm2051->regmap, HM2051_REG_CMU_UPDATE, 0x01, &ret);
> +		break;
> +	case V4L2_CID_ANALOGUE_GAIN:
> +		cci_write(hm2051->regmap, HM2051_REG_GAIN, ctrl->val & 0xff,
> +			  &ret);
> +		cci_write(hm2051->regmap, HM2051_REG_CMU_UPDATE, 0x01, &ret);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		break;
> +	}
> +
> +	pm_runtime_put(&client->dev);
> +	return ret;
> +}
> +
> +static const struct v4l2_ctrl_ops hm2051_ctrl_ops = {
> +	.s_ctrl = hm2051_set_ctrl,
> +};
> +
> +static int hm2051_init_controls(struct hm2051 *hm2051)
> +{
> +	struct v4l2_ctrl_handler *hdl = &hm2051->ctrl_handler;
> +	const struct hm2051_mode *mode = hm2051->cur_mode;
> +	s64 hblank, vblank;
> +	int ret;
> +
> +	ret = v4l2_ctrl_handler_init(hdl, 6);
> +	if (ret)
> +		return ret;
> +
> +	hm2051->pixel_rate = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
> +					       V4L2_CID_PIXEL_RATE,
> +					       HM2051_PIXEL_RATE,
> +					       HM2051_PIXEL_RATE, 1,
> +					       HM2051_PIXEL_RATE);
> +
> +	hm2051->link_freq = v4l2_ctrl_new_int_menu(hdl, &hm2051_ctrl_ops,
> +						   V4L2_CID_LINK_FREQ,
> +						   ARRAY_SIZE(link_freq_menu_items) - 1,
> +						   0, link_freq_menu_items);
> +	if (hm2051->link_freq)
> +		hm2051->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> +
> +	hblank = mode->hts - mode->width;
> +	hm2051->hblank = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
> +					   V4L2_CID_HBLANK, hblank, hblank, 1,
> +					   hblank);
> +	if (hm2051->hblank)
> +		hm2051->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> +
> +	vblank = mode->vts - mode->height;
> +	hm2051->vblank = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
> +					   V4L2_CID_VBLANK, vblank, vblank, 1,
> +					   vblank);
> +	if (hm2051->vblank)
> +		hm2051->vblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> +
> +	hm2051->exposure = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
> +					     V4L2_CID_EXPOSURE,
> +					     HM2051_EXPOSURE_MIN,
> +					     HM2051_EXPOSURE_MAX, 1,
> +					     HM2051_EXPOSURE_DEFAULT);
> +
> +	hm2051->gain = v4l2_ctrl_new_std(hdl, &hm2051_ctrl_ops,
> +					 V4L2_CID_ANALOGUE_GAIN,
> +					 HM2051_GAIN_MIN, HM2051_GAIN_MAX, 1,
> +					 HM2051_GAIN_DEFAULT);
> +
> +	if (hdl->error) {
> +		ret = hdl->error;
> +		v4l2_ctrl_handler_free(hdl);
> +		return ret;
> +	}
> +
> +	hm2051->sd.ctrl_handler = hdl;
> +	return 0;
> +}
> +
> +static int hm2051_enum_mbus_code(struct v4l2_subdev *sd,
> +				 struct v4l2_subdev_state *sd_state,
> +				 struct v4l2_subdev_mbus_code_enum *code)
> +{
> +	if (code->index > 0)
> +		return -EINVAL;
> +
> +	code->code = MEDIA_BUS_FMT_SBGGR10_1X10;
> +	return 0;
> +}
> +
> +static int hm2051_enum_frame_size(struct v4l2_subdev *sd,
> +				  struct v4l2_subdev_state *sd_state,
> +				  struct v4l2_subdev_frame_size_enum *fse)
> +{
> +	if (fse->index >= ARRAY_SIZE(supported_modes))
> +		return -EINVAL;
> +
> +	if (fse->code != MEDIA_BUS_FMT_SBGGR10_1X10)
> +		return -EINVAL;
> +
> +	fse->min_width = supported_modes[fse->index].width;
> +	fse->max_width = fse->min_width;
> +	fse->min_height = supported_modes[fse->index].height;
> +	fse->max_height = fse->min_height;
> +	return 0;
> +}
> +
> +static int hm2051_enum_frame_interval(struct v4l2_subdev *sd,
> +				      struct v4l2_subdev_state *sd_state,
> +				      struct v4l2_subdev_frame_interval_enum *fie)
> +{
> +	unsigned int i;
> +
> +	if (fie->index > 0 || fie->code != MEDIA_BUS_FMT_SBGGR10_1X10)
> +		return -EINVAL;
> +
> +	for (i = 0; i < ARRAY_SIZE(supported_modes); i++) {
> +		if (fie->width == supported_modes[i].width &&
> +		    fie->height == supported_modes[i].height) {
> +			fie->interval.numerator = 1;
> +			fie->interval.denominator = supported_modes[i].fps;
> +			return 0;
> +		}
> +	}
> +
> +	return -EINVAL;
> +}
> +
> +static void hm2051_fill_pad_format(const struct hm2051_mode *mode,
> +				   struct v4l2_mbus_framefmt *fmt)
> +{
> +	fmt->width = mode->width;
> +	fmt->height = mode->height;
> +	fmt->code = MEDIA_BUS_FMT_SBGGR10_1X10;
> +	fmt->field = V4L2_FIELD_NONE;
> +	fmt->colorspace = V4L2_COLORSPACE_RAW;
> +}
> +
> +static int hm2051_init_state(struct v4l2_subdev *sd,
> +			     struct v4l2_subdev_state *sd_state)
> +{
> +	struct v4l2_mbus_framefmt *fmt =
> +		v4l2_subdev_state_get_format(sd_state, 0);
> +
> +	hm2051_fill_pad_format(&supported_modes[0], fmt);
> +	return 0;
> +}
> +
> +static int hm2051_set_pad_format(struct v4l2_subdev *sd,
> +				 struct v4l2_subdev_state *sd_state,
> +				 struct v4l2_subdev_format *fmt)
> +{
> +	struct hm2051 *hm2051 = to_hm2051(sd);
> +	const struct hm2051_mode *mode;
> +	struct v4l2_mbus_framefmt *framefmt;
> +
> +	mode = v4l2_find_nearest_size(supported_modes,
> +				      ARRAY_SIZE(supported_modes),
> +				      width, height,
> +				      fmt->format.width, fmt->format.height);
> +
> +	hm2051_fill_pad_format(mode, &fmt->format);
> +
> +	framefmt = v4l2_subdev_state_get_format(sd_state, 0);
> +	*framefmt = fmt->format;
> +
> +	if (fmt->which == V4L2_SUBDEV_FORMAT_ACTIVE)
> +		hm2051->cur_mode = mode;
> +
> +	return 0;
> +}
> +
> +static int hm2051_get_selection(struct v4l2_subdev *sd,
> +				struct v4l2_subdev_state *sd_state,
> +				struct v4l2_subdev_selection *sel)
> +{
> +	switch (sel->target) {
> +	case V4L2_SEL_TGT_NATIVE_SIZE:
> +	case V4L2_SEL_TGT_CROP_BOUNDS:
> +	case V4L2_SEL_TGT_CROP_DEFAULT:
> +		sel->r.left = 0;
> +		sel->r.top = 0;
> +		sel->r.width = HM2051_NATIVE_WIDTH;
> +		sel->r.height = HM2051_NATIVE_HEIGHT;
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int hm2051_enable_streams(struct v4l2_subdev *sd,
> +				 struct v4l2_subdev_state *state, u32 pad,
> +				 u64 streams_mask)
> +{
> +	struct hm2051 *hm2051 = to_hm2051(sd);
> +	struct i2c_client *client = v4l2_get_subdevdata(sd);
> +	const struct v4l2_mbus_framefmt *fmt;
> +	const struct hm2051_mode *mode;
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(&client->dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = hm2051_write_reg_blocks(hm2051->regmap, hm2051_init_regs_blocks,
> +				      ARRAY_SIZE(hm2051_init_regs_blocks));
> +	if (ret)
> +		goto err_rpm;
> +
> +	fmt = v4l2_subdev_state_get_format(state, pad);
> +	mode = v4l2_find_nearest_size(supported_modes,
> +				      ARRAY_SIZE(supported_modes),
> +				      width, height, fmt->width, fmt->height);
> +
> +	ret = hm2051_write_reg_blocks(hm2051->regmap, mode->blocks,
> +				      mode->num_blocks);
> +	if (ret)
> +		goto err_rpm;
> +
> +	ret = __v4l2_ctrl_handler_setup(&hm2051->ctrl_handler);
> +	if (ret)
> +		goto err_rpm;
> +
> +	ret = cci_multi_reg_write(hm2051->regmap, hm2051_stream_on_regs,
> +				  ARRAY_SIZE(hm2051_stream_on_regs), NULL);
> +	if (ret)
> +		goto err_rpm;
> +
> +	return 0;
> +
> +err_rpm:
> +	pm_runtime_put(&client->dev);
> +	return ret;
> +}
> +
> +static int hm2051_disable_streams(struct v4l2_subdev *sd,
> +				  struct v4l2_subdev_state *state, u32 pad,
> +				  u64 streams_mask)
> +{
> +	struct hm2051 *hm2051 = to_hm2051(sd);
> +	struct i2c_client *client = v4l2_get_subdevdata(sd);
> +
> +	cci_multi_reg_write(hm2051->regmap, hm2051_stream_off_regs,
> +			    ARRAY_SIZE(hm2051_stream_off_regs), NULL);
> +	pm_runtime_put(&client->dev);
> +
> +	return 0;
> +}
> +
> +static const struct v4l2_subdev_video_ops hm2051_video_ops = {
> +	.s_stream = v4l2_subdev_s_stream_helper,
> +};
> +
> +static const struct v4l2_subdev_pad_ops hm2051_pad_ops = {
> +	.enum_mbus_code = hm2051_enum_mbus_code,
> +	.enum_frame_size = hm2051_enum_frame_size,
> +	.enum_frame_interval = hm2051_enum_frame_interval,
> +	.get_fmt = v4l2_subdev_get_fmt,
> +	.set_fmt = hm2051_set_pad_format,
> +	.get_selection = hm2051_get_selection,
> +	.enable_streams = hm2051_enable_streams,
> +	.disable_streams = hm2051_disable_streams,
> +};
> +
> +static const struct v4l2_subdev_ops hm2051_subdev_ops = {
> +	.video = &hm2051_video_ops,
> +	.pad = &hm2051_pad_ops,
> +};
> +
> +static const struct v4l2_subdev_internal_ops hm2051_internal_ops = {
> +	.init_state = hm2051_init_state,
> +};
> +
> +static int hm2051_probe(struct i2c_client *client)
> +{
> +	struct hm2051 *hm2051;
> +	int ret;
> +
> +	hm2051 = devm_kzalloc(&client->dev, sizeof(*hm2051), GFP_KERNEL);
> +	if (!hm2051)
> +		return -ENOMEM;
> +
> +	hm2051->regmap = devm_cci_regmap_init_i2c(client, 16);
> +	if (IS_ERR(hm2051->regmap))
> +		return dev_err_probe(&client->dev, PTR_ERR(hm2051->regmap),
> +				     "failed to init CCI regmap\n");
> +
> +	hm2051->cur_mode = &supported_modes[0];
> +
> +	hm2051->xvclk = devm_v4l2_sensor_clk_get(&client->dev, "xvclk");
> +	if (IS_ERR(hm2051->xvclk))
> +		return dev_err_probe(&client->dev, PTR_ERR(hm2051->xvclk),
> +				     "failed to get xvclk\n");
> +
> +	hm2051->reset_gpio = devm_gpiod_get_optional(&client->dev, "reset",
> +						     GPIOD_OUT_HIGH);
> +	if (IS_ERR(hm2051->reset_gpio))
> +		return PTR_ERR(hm2051->reset_gpio);
> +
> +	hm2051->powerdown_gpio = devm_gpiod_get_optional(&client->dev, "powerdown",
> +							 GPIOD_OUT_HIGH);
> +	if (IS_ERR(hm2051->powerdown_gpio))
> +		return PTR_ERR(hm2051->powerdown_gpio);
> +
> +	v4l2_i2c_subdev_init(&hm2051->sd, client, &hm2051_subdev_ops);
> +	hm2051->sd.internal_ops = &hm2051_internal_ops;
> +	hm2051->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
> +	hm2051->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
> +
> +	hm2051->pad.flags = MEDIA_PAD_FL_SOURCE;
> +	ret = media_entity_pads_init(&hm2051->sd.entity, 1, &hm2051->pad);
> +	if (ret)
> +		return ret;
> +
> +	ret = hm2051_init_controls(hm2051);
> +	if (ret)
> +		goto err_media;
> +
> +	ret = hm2051_power_on(hm2051);
> +	if (ret)
> +		goto err_ctrl;
> +
> +	pm_runtime_set_active(&client->dev);
> +	pm_runtime_enable(&client->dev);
> +
> +	ret = hm2051_identify(hm2051);
> +	if (ret) {
> +		hm2051_power_off(hm2051);
> +		goto err_rpm;
> +	}
> +
> +	hm2051->sd.state_lock = hm2051->ctrl_handler.lock;
> +	ret = v4l2_subdev_init_finalize(&hm2051->sd);
> +	if (ret)
> +		goto err_rpm;
> +
> +	ret = v4l2_async_register_subdev_sensor(&hm2051->sd);
> +	if (ret)
> +		goto err_subdev_cleanup;
> +
> +	pm_runtime_idle(&client->dev);
> +	return 0;
> +
> +err_subdev_cleanup:
> +	v4l2_subdev_cleanup(&hm2051->sd);
> +err_rpm:
> +	pm_runtime_disable(&client->dev);
> +	pm_runtime_set_suspended(&client->dev);
> +err_ctrl:
> +	v4l2_ctrl_handler_free(&hm2051->ctrl_handler);
> +err_media:
> +	media_entity_cleanup(&hm2051->sd.entity);
> +	return ret;
> +}
> +
> +static void hm2051_remove(struct i2c_client *client)
> +{
> +	struct v4l2_subdev *sd = i2c_get_clientdata(client);
> +	struct hm2051 *hm2051 = to_hm2051(sd);
> +
> +	v4l2_async_unregister_subdev(sd);
> +	v4l2_subdev_cleanup(sd);
> +	media_entity_cleanup(&sd->entity);
> +	v4l2_ctrl_handler_free(&hm2051->ctrl_handler);
> +	pm_runtime_disable(&client->dev);
> +	pm_runtime_set_suspended(&client->dev);
> +}
> +
> +static const struct acpi_device_id hm2051_acpi_ids[] = {
> +	{ "HIMX2051" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(acpi, hm2051_acpi_ids);
> +
> +static const struct i2c_device_id hm2051_id_table[] = {
> +	{ "hm2051" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, hm2051_id_table);
> +
> +static struct i2c_driver hm2051_i2c_driver = {
> +	.driver = {
> +		.name = "hm2051",
> +		.acpi_match_table = hm2051_acpi_ids,
> +	},
> +	.probe = hm2051_probe,
> +	.remove = hm2051_remove,
> +	.id_table = hm2051_id_table,
> +};
> +module_i2c_driver(hm2051_i2c_driver);
> +
> +MODULE_DESCRIPTION("Himax HM2051 CMOS image sensor driver");
> +MODULE_LICENSE("GPL");

