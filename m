Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063279;
	b=Ue81AZVWiThrrjPfl4xhjalZK8ToGPzmW8ZvDpIiCHOZFfzEXimvUlxq2kMa6UlikUnQ
	 2B7LhVxJx8ca6yeeGq8g4y+hCqy1p6WKHcYDAGAK0YaG7vQy7WS44NgV+82Ci7mnw7+HH
	 zWkDD5s0sEnRYm5UVwuyAZqbINQbOoQKDK7DmRVNNol4M3at1ZXTEJOgwcghX95rLHWpc
	 dkIMkDEFv/4HQ2ulAreVrBGGWQQKhWDs3PkPNh6BXDJT8eGBYmD5dNLNPw2vsGj1jDhgq
	 8e7DafZUK8zhkPvNKrgSlYekrN2X7p9Q42weSCaO4humyaJ7Fu43lkSFVkwk6RE/deA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
	b=5b6T1eTp2NPFeNSIkwl6MAzRROysNJib6P4F/sGjnj3ZNS40gVbY/elLo351swWch1tf
	 RR4T5Kl2Byycc3fhPBjaqh9rScJY9GwfqoZoEPukyZLKiqWFlEWQOfGifVNM4k9NN9FV9
	 LCL5bfK2kODi+h/WFbNAKrrTlaaQl/izvCapYhdfNDGQydyHpdf7F/C9YkOgzPBtKtlkD
	 J5MctEdYvScnZbFus2MUfR/UpG6O1fUPyT3ZgL3Gfbg86LczX2RN7IprneziKWSrthhxT
	 gikfhlzh/iRqBl71PpH0INhHBxI8/RtKBLepkzVxZgYHpwYQ0boe8Zq9EFVJFW/o97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kATyysBA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atR2G68v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F22606A685
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F22606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kATyysBA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atR2G68v
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLpmw3697283
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:01:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XN+HQO8gAUx15ffyPXMRFRM7
	FJNkYN/BCPa/XWoiewc=; b=kATyysBAgVIuxVfkxYhI5ST5uGOhF4zB4RkHjJq8
	Cx0OFdOmFgqJ00GBDOXkbWt7CYrsEsmcmXOXhDtcjPq/Y+y0L7IL5gYWjNQDeUEQ
	6usFEWy+NwF/HBS2dWd/E4lImUHMEv2hohUAo+aCVrvGIXo5PMFomYC2E876SFxS
	icBZa50DDg04BHDj6mJt6C8jgZ0jpvvJ+6oupQ3DXD68SrST0EcQ0VZTkTxwm7RX
	D9j3zqJ5kjuDnLTsBnf59Ckkg6PEWJcfHCyVjTQAY0PD+tBt9ObnN24rt8tekCAY
	dyviSYTBIXFVXeXuTytmre7zHwsMua2f6l/3MbZRJYnk0g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stanh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 22:01:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso3082298eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 14:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798063277; x=1798668077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
        b=atR2G68vJJUivMQ702pAHPWpM3rD64GvY77OMbb/O7seXLcCgYp9xMjpuxSRy5I2BD
         j4IXmU6kUVUu1Kyab3K2tbr2RIj8ncgo+hQbU0cXhHaNn11oJhlPhNe27hwFH9+YQ/Vv
         l4XL6O5Jsxa6la11xbqsgQTgTEuUgEnbFqp/aYR4HElnaQHSGohnksxQWQPhS+dNlZkf
         0PuT6qPsZd7HpSCwsbui1RcfyDHZMXrjQrjRIFdliRFDkzmjAJBGKuO6h84HoHHD+fLL
         qsCIvZa1D43cbq6V83GLPYaZ3yiOPTwwdKGE1HZWk0PrmEXEAuFpgZmox4vT978zXRQL
         MUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063277; x=1798668077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
        b=ToG8jFVY3xHke+bJQvaNguRYmxOcpP2q8cPSlbg/lxqutVQG8mvJQwbMu4bNxMZiFt
         OXAdzn7yBlWgxZH8p27Z2uMOZHJ4yIiVwCkeVVS05dVoBQAYkKNMZXd1WVVgPyv733Y0
         JoNgtolmNoJa0JBHXPGoNK1ovG/QHdym6FvL+Mt73Z3dnQ8exEEawGFZbGXJmDztOMGe
         ZfQMbepyIHaOosyuDP9iwRhNnGim5WSWi0n1jNG281tULGvVj+T3EaowGoaH5AlkzHxl
         ksdmG1SB52q/eBPZ49i1uXJ+w9eO2/qIf8gl8ShMejSu/Oheckc4zMLwQwp3d0jKkUid
         A/Xw==
X-Forwarded-Encrypted: i=1; AL+hErFRdnhIiTx9KFYIp5nPPeiwPqfJnMi0OCPBYNPnw9x2j4e3fmcRc7e7bDSOjRzED7ZffgFi8gzE/sRkDItS5WTqDBWW@vger.kernel.org
X-Gm-Message-State: AB4q+uHbeIXklev6hb55mCi/WoiFXVsNtnubyoSvXIoRuvGb/nG7X86m
	WwRKXVwhlfEZuvyPtoUJFB4kkqxO/7N2AFMAgENLpk3MayLLLjf/EBWfWXnnEcbuH6VvG4n6kOA
	sxXnRBqBzzwNdIpqAT9MwMvfy7dzw2HM63cLx/UyjNu5HEefEdIsqWtD18h/yHqtvwkeHjdACS/
	lj
X-Gm-Gg: AZFdTZf+UoE8KBzTuEXnw5G/AGpsUIz7qqQEq/2wfzsrw5cUMFMSuIx0BLjEsJtQhOK
	0Kt0wQC0SCQAke+9+tQyPsAx23rXB+5s++yiICcqmLXUBPdTLI/uCAAIRqHa7nlbfHbGOHal0kV
	mfduj4wBIrisyscXW73y0G0S4y36Ix6MY7+Tlh7SSatt79yhJxExkskgkqK2Hh4zsiJqm9QL9GV
	Z0p8gFxMdUm86yayXQyLLa4ygtMBKyxZ+skyZ5rB9+CTvJk9l56qzBQ5svns5FLsm/3utjx4tI5
	gH9UExrFlADYDggs4rWoYLRmCNapOlau5Bsgz2rOQqGu2Xr3OLE++gFdAlJzOS6sUfPXFQAOacm
	8bKR4kSC2lUk082Iz1HvPfk6HxzLpjErB93DxudxKvpraPV7R0QvFWwjNcKe68NCZYV4CenHy+o
	vppNKTsehndMIdxeSMewS0wgbvF5INn7mEgQ==
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr8368046eec.0.1798063277115;
        Wed, 23 Dec 2026 14:01:17 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr8368001eec.0.1798063276581;
        Wed, 23 Dec 2026 14:01:16 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm45419525eec.14.2026.12.23.14.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:16 -0800 (PST)
Date: Wed, 23 Dec 2026 14:01:14 -0800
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
Subject: Re: [PATCH v4 09/18] platform/x86/intel/ifs: Select CPUs from
 topology_cluster_cpumask() for simultaneous IFS tests
Message-ID: <ayxEqpjTaTVZEoF3@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-10-ehab.ababneh@intel.com>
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
In-Reply-To: <20261216004853.429364-10-ehab.ababneh@intel.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NSBTYWx0ZWRfX0PbT5BjxKnJE
 U6cakMv/J/K/qCimg8lM4nJMEbj+GfiJlTSgs5JoMO2qXT6Hi4BP87gxKAMHTt73TnNyWAKTQt4
 6bQoGwvHJKPwFRAnTJSSzddkdUvxd5k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NSBTYWx0ZWRfX/84Hjy++PPV8
 cpI2DS6euCoroRsOauAt087cRdsRQIX+VkHNROWR7HOw+5f7Hl44DDGE5Oxhmn8JCltNtUKiHxF
 AzPdJtCsvXs2MXiXiiDCwYJpfCZCWSofh+IEHJq/M9JM8udvDeqh2MIJTUqoqF4skWIIx+82AfQ
 0UpfEs4cHRbto72PO3fXVXGIS0NGDPNn1asUJK4o9zcdaeP7JpYlrD6cJxVbfc6ko6aHf7p8Gse
 5wiqPmDA+s6TeKIT57adKNB3Gc/86eniL7X7Y98K/Po3sIeVIwgHnNpSaJHU1QnAE56fMO/RCRM
 ypIihDdpjAaKQPP0hN1bM5FG2J2w0UUgQPxeeoAEGfaMmbr1UJ9nvDTEcHFD7Gt2sdHrv7diiQG
 7vEflTF5pEm2V+PI7bvHjmHwt5FhL8MUZbqAOj6E/CAlnKAsUN4R7F9qQGNyunt/301v6rttrxH
 X8AA6g+WyTr+S7Gz3GQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c44ae cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QyXUC8HyAAAA:8 a=7PH2oCCeVbEOQfVSQVwA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: l3PhTLFrSSit_ZK9FoDj5wGGf9fmP1NR
X-Proofpoint-GUID: l3PhTLFrSSit_ZK9FoDj5wGGf9fmP1NR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230085

On Tue, Dec 15, 2026 at 05:48:44PM -0700, Ehab Ababneh wrote:
> From: Jithu Joseph <jithu.joseph@intel.com>

[snip]

> +/*
> + * Run @fn simultaneously on all CPUs that must start the test together with
> + * @cpu: all threads of the cluster if all logical processors must join,
> + * otherwise all threads of the core.
> + */
> +static void ifs_stop_cpus(struct ifs_data *ifsd, int cpu, cpu_stop_fn_t fn, void *data)
> +{
> +	if (ifsd->all_lp_join)
> +		stop_cluster_cpuslocked(cpu, fn, data);
> +	else
> +		stop_core_cpuslocked(cpu, fn, data);
> +}
> +


When all_lp_join is false, should SAF run only on the requested CPU, or
on all its SMU siblings? The mask says one and the dispatch seems do do
something different. 

On systems supporting HT, have you tried disabling HT in BIOS and
running the tests? I suppose it should work.

Also just for sanity, having the sibling offline and running either just
on the primary or the secondary alone should also work?

Cheers,
Ashok
