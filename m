Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134152;
	b=2UafBz+6yioNMOzvd3UZDtW9eFckIyN98G045kYkVhu6bRV3s1Rh2ZtOVbNuCJFhG9Zn
	 dKHty8paTsSRbjxQU+Di/iDI3YgtLsr01z8TBOMckHJjIJI8G36IOTpHrnoM0MsX1+c8r
	 TamPHQTp4S42wgHYTRbADs0AWM3qQXcUy/zIFt+gSljEwSKxEb2UpGMpRtATeAxIbtMRS
	 89NelyWdXxg1hTsjEjGLvr8UE+mx2vl7lbkTbT+90ENvUBQ50DzgnHSKIb5atDb8fXHJN
	 PNcnrvF8O1Rwv1l6TkuXuTHdH1zam/eN1QKsY/vXXlOR4JQ6GM0l/yJOj7hyVKqHolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134152;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QFkJNdl8IRaCcLrqT5cOZsow3ZM1k32Tt2FLZKwAFg=;
	b=fuCop1bXyxRKCdG8Mrs7LtGxsQmu07hCtGTsj01nl4qUZQW9FCfdyXX/a7cBZ++aGA8o
	 zWzfad0hzThO7yN8GtazWTAerNQf/YmvRbBROTLRvg4sApphgsbfgbT3Pzz/rIsjLD7Pm
	 gqE9KkLCFWU5Udiaj1aqsqzAXq286riVGxtDOxhR0hzO/KgKouDt8ceQjOz8ZdGWXgcqj
	 Wz7fgSxZtpMtNzGSnIaxcnPz5X6ULIv61UfMwXQH2saw3/NhUaQlGnArbaCMrhvWkGq2m
	 eaHx9OK8Hgs5oMpCr6AKTGxqx/vyClQohAxr8D8jxcb+SNbbwemajl9MjcCMebkVuAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nsin4HIS;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7910606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 14:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7910606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nsin4HIS
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/QFkJNdl8IRaCcLrqT5cOZsow3ZM1k32Tt2FLZKwAFg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796134148; v=1; x=1796738948;
 b=Nsin4HIS0GScs/H0vraoazQ7OZgfJNQMOUXveSeafk7MMAhA9ceTqBiz5M6OOlMjsx6QuKZ+
 mdZu8p/Mbs3Tt8xfzKOJ2Jy+2B7c3C8vHdNJPWMoz53KfOrUyuJ5o7TY09t4Q7d0OxfubQiW0N7
 fsDfr47BFuzPoXpPGLjVmY4g=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3544c2fb2fce322;
	Tue, 01 Dec 2026 14:09:08 +0000
X-Mizu-Trace-ID: e3544c2fb2fce322
X-Migadu-Flow: FLOW_OUT
Date: Tue, 01 Dec 2026 14:49:20 +0100
From: Denis Benato <denis.benato@linux.dev>
To: =?ISO-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
CC: Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>,
 "Luke D. Jones" <luke@ljones.dev>, Corentin Chary <corentin.chary@gmail.com>,
 platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_MAINTAINERS=3A_Add_Ahmed_Ya?=
 =?US-ASCII?Q?seen_as_co-maintainer_for_ASUS_notebooks?=
User-Agent: Thunderbird for Android
In-Reply-To: <4dcfe0bf-49c6-d4ea-f508-db6a8b02a380@linux.intel.com>
References: <20261126-asus-armoury-maintainer-v2-1-2091821519e7@ghoul.dev> <9d749653-e1f7-4290-a043-c7458c888c9f@linux.dev> <4dcfe0bf-49c6-d4ea-f508-db6a8b02a380@linux.intel.com>
Message-ID: <94248155-8283-4ACD-AF97-A94FD92C5F6D@linux.dev>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



Il 1 dicembre 2026 14:36:43 CET, "Ilpo J=C3=A4rvinen" <ilpo=2Ejarvinen@lin=
ux=2Eintel=2Ecom> ha scritto:
>On Fri, 27 Nov 2026, Denis Benato wrote:
>
>>=20
>> On 11/25/26 20:53, Ahmed Yaseen wrote:
>> > Add myself as maintainer for "ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRA=
S
>> > DRIVERS" as privately discussed with Denis Benato=2E
>>=20
>> Hi all,
>>=20
>> I have no idea if Reviewed-by is appropriate here=2E
>>=20
>> Anyway the gist is he's tha one that has worked on
>> this driver the most (especially with fans), so: yes,
>> thank you!
>
>Acked-by would be more appropriate for these as it's not really
>a technical change=2E
>

Acked-by: Denis Benato <denis=2Ebenato@linux=2Edev>

