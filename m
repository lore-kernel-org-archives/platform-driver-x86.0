Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064443;
	b=LieE4bVFqbXyAF+Gn5U7V+uuoibHQ/Jvc4LaedHMVIsKAzsWbF0z0jxxCUZ8Fe+7bh6m
	 3FgxRIEmBus82QThSJIvfNfPI2gtB19I34Ml8gUm+/jDewUyQKc74RIqNCPwGFgCEYNU1
	 42SCoRjZyZ7I3HNm/AJNdbPYxMQBdqc1+YmHJhKJYbvHSD3BGVjOGeaAN8GW0G8vMu6S6
	 SGsQwwqBdyD7k2g8Upo4XP5y37tYq/64HMm/tc9cr7jdXs69aGuQwala2Z3PSjd/UuDlI
	 wHruVlt+O7XbePWzYuGJz9azYxj9i6SNchhlATSdI0cuBB0ekj+8uAfUX1vN26g9irw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
	b=WtgU11DUQA2Oht9Xn9ZL7od/zOtmty/y7sTxIyugt1BRpU6sCvglb6nVdhzTnyi//vDB
	 lr15/EjXcSQ4OykYQxrJmXnRoLxktg3FeFG8AVFIbNXNiOGV/bDaG+KAWrNmfM569qfVI
	 A5LnqSFRABVcZ5yDli8rBq3C6WMnAF/6vGBu91uSqMyhuivhY6LHXRpjlsjLxIutsRzzg
	 r0i4C+K9Ge1Y9MvHMPH7l9vCHEPQ7RQjzB2Wv8HLfUs/9UeWeE+uuEcIv62m+iTA4vouA
	 vljbuuihQaDwG5DoPxc0njYsJkPbqx9fPDcBPYkbNzJxty3uOtpKpGlmymajtAWe9Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMpLlXfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzSrIj7G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE78E606A333
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE78E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMpLlXfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzSrIj7G
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLiQP158344
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NSUiYhNEcV/ntSTGbL5uSb/2
	KUU/jb24T4vT2K5FZMk=; b=EMpLlXfZKSsfiagauvJ3eWckvJckkrRW3yNzrw4w
	DrRUTKKQDvFKx/5hqfIIesBesC0/JVOw32438WLXcxlOi+iI5DToic4Ntmfmx+3d
	XWw190vzTrEdugBhMNzbIRRSd2uWW4ZaeqYN4qS31z2iBY0rTuO0qQEFgHa0yKLJ
	VUGUZhIq8UXc1hnPvkDtMHgTbSK4gGXFKQio9euCAe4iSaVJ4yEI+dSsKO5IBIO8
	BdPcStJ2i7FgddkHSSXYy/0G/+9JsMuJQFDOtO0CMmChh8JQIk3aKbtVmkg3p5mP
	/T+VLUkd1L4quQqz9ekiCMmGHbYBf+8SrMCFQtT1T81cEQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5ufhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso790480eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 14:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064441; x=1798669241; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
        b=bzSrIj7GKqxXEw3WZfTa2ApIas0WiLROG1PoI4rvqUidxiFa9XwidngF+gegmJb4nG
         NB6nTWYafqFmvu+hho6rnHn7LSyVHIspYe8PcoaxUDP23u59eKqfl8B8foBh4E4yEWLG
         FwxtcHu66puR4j0n63Iv3HnVplz6wwv6eCEcMHOI1zvAJYGR5AQhVujtzOlWIXgypRFU
         4oHX4CMkTd6wphn++B+I9vL5ESZ6q4MJBeARNcyQ3JoFjmQ+SJQjNC4kDT8cfnEJMwCd
         0RM77OxfbKk3DZ/tFthxnD5ydZW8YjvEkv2n6mMIkwh1L46hiTZryr2JmDmd1025yorj
         6b/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064441; x=1798669241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
        b=RxKf3S22ih6ztLNxmb5w6GYkXs5HCzVOaVIUVGnE90wDk2xngfu/x7mti1e2QDfntx
         i/7f2cQjU5zS6e8zNSNsRiZ/vzSfZRbTdCrRFWfWcgdap2w+iKLm7Ekxdvl6Igl4v3Nr
         ZvT/FjNe1hrog3JrJMmp87P0/eBgfPuqsbUtImQxUYOCQFZpT2j7HtafhxAW5ECQNbl0
         8HvdOrqriVvCO0r5fl9KXfEaDSySJOGzu86abBfrCgyCJ5nOpnvYjtJbhPvnUvNH59on
         oyGsCLsiASg2P6iBio10HqkBLXcvE8DscH2uB+LkX1t+Wu7WB9Hw/NvNzgZymN4ljOwf
         Grrg==
X-Forwarded-Encrypted: i=1; AL+hErFRFK8vncGnGjlvebPRVck4bqb30FszlVCSgzQQ4HbT9a0mYbg6RDom5bxDpBs0ZKrnpuyZ68ILymkAGMCY8syF8RgK@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Kd5x/N5tBvw19guPqmLDRuwKZx9kLUB1vLG/WEXNVJDEDjs9
	hWZBlqeNESZu2dqiM4ofgETJZ1phXS+XyDwO0uyT0x1oO43Nz2KIREprsxYD6aAlMwLHKx+cqAj
	gf3+VsViDmamNDSqOq1PzKPXsHNZvRCmloLw9YdyCmbEs3JMAgHXWGLrVzum3+Vu6MHf224uvi+
	Pj
X-Gm-Gg: AZFdTZdj8kpAknrRTDJAUGTSWQC2K1hrWuIWFb9uU9bl1j2jXrWJuV8xDQ7mGxFoZF1
	FNhxYCaedeJiM7vHiH9nISfF/2VwV+BuD02vJSYAizzk2nIZufPvJqd1BEWodafMJf9Gy0Lakvt
	2QjsAb6aeLxYj13+/xq4kNzFBpTbriQwmPhbIzKCwJvUExRk6TKClmeZsagHTbLqYyrGFVS6ExC
	Ej5uyGl+s1ELKC0YD0EikDDXzSiDdaA6Pb5Zg28cBSIf2LHpljxrfUjS2Z3I2NCnTMDIHRHtCA4
	gyJcp3cjdnhUhTqTOtMf3U3Enw43FO5oNtTF4KGxqtMyZ32q9jnZn6er06UMDOMkM6gzdTBhxd5
	u5NFY1gTM6nRhh98S5vnUXk+OCONRIzRs3EXRClFbWxxd2aqpMwN7990PcwVzc6HgzLDWtNuxxj
	AVNlPRt+q5BYWWCi/fvUrygtEK8/0T2gwBRg==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr9138269eec.2.1798064441152;
        Wed, 23 Dec 2026 14:20:41 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr9138239eec.2.1798064440531;
        Wed, 23 Dec 2026 14:20:40 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm44400476c88.6.2026.12.23.14.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:20:40 -0800 (PST)
Date: Wed, 23 Dec 2026 14:20:37 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: ilpo.jarvinen@linux.intel.com, hansg@kernel.org, tony.luck@intel.com,
        ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org,
        linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com,
        bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
        hpa@zytor.com, rostedt@goodmis.org, mhiramat@kernel.org,
        mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
        peterz@infradead.org, sathyanarayanan.kuppuswamy@linux.intel.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v4 01/18] platform/x86/intel/ifs: Revert SBAF feature
Message-ID: <ayxJNTbwvHvV-D0n@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-2-ehab.ababneh@intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216004853.429364-2-ehab.ababneh@intel.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfX+dGG5gnV70Ze
 ofBs4qVVRT+Hg7EroLQi1E78HjhAnNWXSx8f8qS+9T5AHflk6J6AB5D6Lm5aj6kemlcjVfNRBCv
 gtfxwCqRcQWYnSPoeQFHooXgtsV7bIN4bQ8N27BB6E1Qk+R6hQWQsFO5SbyFySKg5zYtz9prfm8
 cSljfWJh0mk4VGmh7BlKBeqtiylZwVI0Xjz2OniKIe0AVQD4YViCGwDJoUTCjxZw+nPZz+ukgSn
 uqlrjwY0Zs9/OwT6xcskwk5PXZlGI2G6BUCNlK1XhArfIy7oGco87r3NNh2oBTWI7XUEcyhJkqR
 uG+eRBRheDcWj6pqRsl8hrPxLI6ZHYDvtnSQ+D8XNtywzFIJBmngG/iyMA/UkMROlFXJiAH6XJC
 N8sG+Ip0XAoWgWYGSmZh7IZ/PYEO0OKfR/4SwoH3cRIrNep/Pqffe3B+JxNvcoYcyHiawzEF0s0
 Qk3Zv+z8DHtJTEjy/bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfXyXuQuIua6Gg7
 5dC/1z84Glz2vAYs6Mhdq+GZm8lXiDKjTcYFJnu8hiYCXwQyq/vGbfbIIfvIZOj0NVhM6PqYrFk
 bfP+ZMjjSu+lNFTiWcigYzvk2Wu6bSU=
X-Proofpoint-GUID: Cx2swjmds7diFXfNY0lt6vs84XRFHjQe
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2c493a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=QyXUC8HyAAAA:8 a=siee76M4rwd90ZygA4MA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Cx2swjmds7diFXfNY0lt6vs84XRFHjQe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230086

On Tue, Dec 15, 2026 at 05:48:36PM -0700, Ehab Ababneh wrote:
> From: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> 

[snip]

>  
> -	if (ifs_meta->test_type != test->test_num) {
> -		dev_warn(dev, "Metadata test_type %d mismatches with device type\n",
> -			 ifs_meta->test_type);
> -		return ret;
> -	}
> -
>  	return 0;
>  }

This check also applies when loading a .scan image for
intel_ifs_0:test->test_num is IFS_TYPE_SAF(0). 

Is dropping the metadata type check for SAF intentional? 
