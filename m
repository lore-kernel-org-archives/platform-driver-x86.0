Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064849;
	b=BGf5may9SN2GJ22v5Pqmu0HgAfyLvab5L3oU6Ccv8RJ9b9cHdBGj3jrdTyYR6HxCnHBm
	 NbHOATIM5ibXvgD95H0Y4VyFUp4yYylH21IKvevN1kcrXCcD4sUvRNSSBjS0iUG0nPzKy
	 xQ2j40dyvHD3AX0Wt5FqIXIruZosv2nEsdX79FCH37i5IOYJzyYINPMFQSTeFxRsaX8gL
	 vCJKbveAjtO+29TKFvYDTXAjLLCbx0afY1ONSyJL201HuvlKnxA3W19kDJROqNp5ou2UG
	 ovqjcaSAURh78AvRdlin6rgfa2VfS5UuEomuoSeREuerwNmW39Hh5doWJQfLPKyYOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
	b=y2bvczrt7o5CrJ3KmWncrIKAv03LpAOrqndFDEfwWKHgQbz9Qv8UChdMO6izVXLfa+ZY
	 MwwFDHPBJrvfgLtsbShBjcGl0BFAkNMe1ZEn0/8/z+x4T1INlXwG7GRmV0JjV+5kMSTsh
	 kVxfxrv8QHvOxXkkzidqNW4jFW6mjyadEnTY97+ZRc8FSReI+gJOKoqykVuFINSnXPVyV
	 CouNGRvSLLXcp4jxJw7WA1n1cR6sMi8xRsYBM9B0LpyGhv9kpe3tJpN/63p0ssc3LpXUr
	 cGy8CSzuLESvEMkT+8+pifKiTkss2u4XJa7E7VtcJwLbhqt11BjrT2OWJd+ypJLjKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCHISmYI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OMJAr4YZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37D6606A333
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCHISmYI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OMJAr4YZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNL4VWC1195768
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ARU2hO/Afj6E10RsHnUIitoy
	ZZ7PtyCVZ44T+vA+sCo=; b=nCHISmYIKp2i73S0BqA1tzw7C6JHC6muu5lEbM27
	DEO9l6SxYu0v84sTyh0Ki599d9297WrDZ8KZvR+Ap1ylCILy13/8iWqEx/xhuOPc
	YASet4/wRSUj0F+IoxRod3mgIDzmKzSVwY6seZC/IRzrE4kPyunxBPpvvHFSXifE
	cCieDp4I86c96FwpsGr6rXAzreSsMVWBFKitBeCV8heHMttNfYzN/tjqGjcaNN8r
	Y3bcz3vCPjgM8heq4kJup4JvVVukgjRjxko6FNk2FYO98jDdT7LrPlPk6ZwhaRNO
	4UZAA2PpefOG02ZNs4yN42PTFvax6HjbzSim7XOAcF4Y7Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw705ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:27:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aad61c18cso7588924eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 14:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064847; x=1798669647; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
        b=OMJAr4YZ+ghbcqfP/fKp2loJYlxVJkxKB43UhSJKlkV2XPwT8TcnSfbIjUOrf2vT5R
         GC9xOZ6Dmr72aHwcYqgcQMeEXGXn3/bmThvUuGk5rKKoUmFROJmfpmTXZuDfkKduUXyj
         pkCqfoM4cHtTxqDExWdz+JS1C67nY8yGwJ9iVvRpSageIl0//r1gpyI4bHgZ1306pvsQ
         x4fdRAJNhplNa1SC78xYv/QJ7mt9dz6MyJC80AP9Oc2KCE1qnyv8bLuoElUlRTUa3O6n
         lsk8C1tUYJANnRsgk4zsyRC7qkMhNTr23s2OOogMuHDuBVbdAjTcWcTVGbvKmm2JRdIA
         QDMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064847; x=1798669647;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
        b=0pOfmCw+SdsZ97OFzhPueEBvenA9xILe51EyPB0sP0UruElm5esJ9yKa2tAMzq+Ci9
         qpvDDrrumBJMr0hU7ngLSPk0Nunb2brdJOO2UsgJNXxzDYvXd8XdhN8EvQ1ruq2NwSJg
         ZBGup74R00DZHU+fHxCX9mN7quIp/fkPhdZi4535PvYFzcdnIi+vRiQlU8qr9fdgp0aJ
         nfgseoO6THNfPSb1pbh1kVDQwYan7s/d69qu8Qjnswnh69YdSSTZ7T2vFih3rsYsk9Qm
         adanhkln+D5Yg0M7BILzDlczY+zoRBlUhxGD+wBQ98ED4Xi/Fe3rmHdxYd3dwawfTaIY
         O1NQ==
X-Forwarded-Encrypted: i=1; AL+hErECFKAIY4l6vrFcJrxL695T5um6j3bZnCn6DHgNLBfjzM12Z/p4Zig2+pDrQk8AaqO0rDvPfbxXd7RbcS/MrbqRz6Ir@vger.kernel.org
X-Gm-Message-State: AB4q+uGJo/bIZCBu+LpnvNA7XUysIPv1jT+O5rHaMPU4jyk8f3GhkAlm
	s7Jk54ZlHe1p/UmRNKXNlidZVtFhZFte1IX8gYyixdPFwDCoIUiWehdM4jopuD7nBa9g2hEU01L
	Hj5cX1kUb/hnWTTaXrlQpRFNPBD+Sy/RzVnOxZpflbVkXZL2tkSiZXxyIkqX81oucQD1e+C8Qtr
	r6
X-Gm-Gg: AZFdTZcLXPEUNdo9Vksz9QP1SbnnkvDIW0l2GvcSBuccjHK9bDUn3303XvJBCmcH6vq
	3qrL50dUsliGrRMRbFprTgLcbnLj/Gf3+muYGDW1S2nscXCOQTdiduleHp3X4Jco8BCyEhck3Ry
	5WLgNWxooOx87GzY/LZ6G90dxeDwe6fvYAo4kLEm1cDuSjXLAKBBADh2njkUvm9NExZwo4/f6Nt
	qSBjnf1IwJmhzjWp3/e+S9tHO2OzDd5rKxjRmAQ36GBYJpL9A4Rr9jnvc2tVV6jrCnGKKIAYIX1
	0pwaIDxTOlUQRBgLohtE1zjdrmrmbWHHvtGYF4b8J1B6CpeNBW9vjz2OB1+FEiAtVQLlzgH3+5G
	FoBgTWwu9WP6UbntWp65acSO0e6P1+W3ZOyEX7d3obw+eWxwDoZUQk9tgdqxTd5ZeYM+WbrqiDH
	+wgrhdMnztjbh/XdByEorsmnI3g+NviZFolQ==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr8509123eec.25.1798064846434;
        Wed, 23 Dec 2026 14:27:26 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr8509096eec.25.1798064845876;
        Wed, 23 Dec 2026 14:27:25 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm40648148eec.4.2026.12.23.14.27.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:27:25 -0800 (PST)
Date: Wed, 23 Dec 2026 14:27:23 -0800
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
Subject: Re: [PATCH v4 10/18] platform/x86/intel/ifs: Warn if a group test
 fails with CPUs missing
Message-ID: <ayxKy4U2RwSFSs0N@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-11-ehab.ababneh@intel.com>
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
In-Reply-To: <20261216004853.429364-11-ehab.ababneh@intel.com>
X-Proofpoint-GUID: 8PG8iAdFvZpQwmOJbtNlC7WifgbMTj2w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX6UAmOUs5LzXG
 L8OQ62o0UpOuwr+8C3XhPcFwvQPX6cbL9HCBSLtab6zlvQwOuRKGNc9UkZ5U6eQWdknXUkpE/4P
 3JXTlVvG0uCeu7GhPvICWMrEE6e4A0nkNz4XU5f3w947NpobySNsi+4XcyB6A1mjIuNV8CS4lpS
 8sK2QEZCIAtpDCyXafmAneiAD5w4mmfWNdgMfIPiAVih3Fal7aVwtc+F4RM0gYHSTh27EfuN0rF
 QoqltcXS7mhsAMp4CB27E+Ge9D4ci7qb5h3LkgmO377XnCT/PlMHNn+h2vmTdHuKUIpOAJumBqK
 G2NjUSzVwsDQW5S1HrMDl87+aRKlXNiMefRxheQrUFx1+OFk6Sc3EImzvk3r34/2gSOJ86wHvTd
 FL3/4kFvVJB0F96eEd3OEXKDZVvmjch79AzHiRM8dCfmbn1jbo10Dc7/opXrj3dHAW0s975nJBl
 wQ+VrtAFNhxyMG79y/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX4c3+dxor3+yZ
 Ls+6myLf3Gw800qJuhBahyu3H900GH+K2iFl8bHdXzeajaZn+YSfKiaXZFGIupHO9fYwzjVSveF
 UhzGkKmPUsx4lK1VF7Fc3X8S0Djj20A=
X-Proofpoint-ORIG-GUID: 8PG8iAdFvZpQwmOJbtNlC7WifgbMTj2w
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2c4acf cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=0gE5aR6RZITUj4z2RYgA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230087

On Tue, Dec 15, 2026 at 05:48:45PM -0700, Ehab Ababneh wrote:

[snip]

>  /*
>   * Initiate per core test. It wakes up work queue threads on the target CPU and
>   * its sibling CPU. Once all sibling threads wake up, the scan test gets executed and
> @@ -471,6 +500,11 @@ int do_core_test(int cpu, struct device *dev)
>  	default:
>  		ret = -EINVAL;
>  	}
> +
> +	if (!ret && ifsd->status != SCAN_TEST_PASS && !ifs_group_complete(cpu, ifsd)) {
> +		dev_warn(dev, "CPU %d: test did not pass; not all CPUs sharing the scan engine were found (group %*pbl)\n",
> +			 cpu, cpumask_pr_args(&ifsd->grp_cpumask));
> +	}

Should this warning be restricted to just IFS_TYPE_SAF? Since ARRAY is
documented to be core scoped.

Say ARRAY doesn't pass while the other core of offline? 

Cheers,
Ashok
