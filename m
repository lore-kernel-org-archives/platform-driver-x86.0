Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218268;
	b=k90zAtv9frgESryeFzQSTfSANG2TuUQXgBfdrcJ8oF7OcWNbq7XYFq0eouuxDXcfVra1
	 /ilaaygCbB97vUCGKEPX8rOh9He3fojIp/Hn+x2zoa4B1Y8z83pOB9FiDY2HjJ9RJw5zy
	 jkZHBVGWk/vLSqde7C75CCIKRixX42afR4kSY54Z/+epgYG4EeuP30sNLZwrlzs9ai44L
	 H8dNupyZpscVcM6/bc/dl8fdVYDClYNSN9oTxlf1WzaGf7juxf12OiPla47OMasN98bJc
	 0AKZEmblRI6mN3Rnny6PR4TaYxOiSYLVPGm/RV992QBubul4pMFNsOttTLfG9eQEniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218268;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=skzSwew1/iwMCon/hJkVNsBHj4dBnJcpLzgWCviKmT8=;
	b=yYwu5MDiVmAX7N5MlmFeD3NF2zXZIkYmmuRvoWQG4QMWsx6eZeA3buBUaV6hwxQ6cFVG
	 jI2DwmqPKP/YTtusY5d8EdJ1R+60W41WoI5S9JIIsVj7P08A2usNdioS4zJHD7nFJJrMf
	 0N4JRsylaPWrDfOtSewPV8CbcERvYyEedc0KapYG5DRUymo0w6cY+DIvQ9v+LJ42t8I0f
	 4qMJBOKmpfWjhjg36Q6/nEo0EHSLNgeJjTTRwidzEis/XVh3P6fn69ukYZdW/KU+BQjrP
	 TItUl5K1OifaGOLdYN8kiHRSnGF0ItWYpN+NKoexExY3oUAiJdGeD+1vBSJ6WNy8uvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=P3PNpW9q;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739D7606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 03:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739D7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=P3PNpW9q
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id cfg3xzQP8AR1icwZQxJYMW; Mon, 14 Dec 2026 03:17:48 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cwZPxYO03I1BWcwZPx48jp; Mon, 14 Dec 2026 03:17:47 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1f5fdb
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_jlGtV7tAAAA:8 a=XeeZtBIlBdv8ciqBIZMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=skzSwew1/iwMCon/hJkVNsBHj4dBnJcpLzgWCviKmT8=; b=P3PNpW9qqPsM
	+gjkhcbyOFKCxNOfsK+XzbsSU6iUkuCAFviR/tfTHC4k6khAJucotKII1fhD6t09vMsbXnWwPxll7
	0k+sIxswxDWc8Dmj+QGC41pe17DCH08SHznmDKQ/pzadrLP6pLX3xxjYZcE6b1dHyFa8VakXKbicw
	xnZcr8rCs60HiQMatcsNgFjyQfgJ7vzBYXTVarYiHM1xpG4acrKpjS+019XdiMV2kB2o2PKtSrOlm
	INv2lq/2lbLWVU/RbR63PwIEtUfrflKXcNEUNmCgg6phYhMdZaHkJd32nlUeNuiFfWxOXC9mssj6U
	38Nhxte+22fBK3o5AfvTfA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36744)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcwZP-0000000043n-0rs9;
	Mon, 14 Dec 2026 08:47:47 +0530
Message-ID: <2af16b1e-5439-47bb-9afd-cecc08590018@roeck-us.net>
Date: Sun, 13 Dec 2026 19:17:45 -0800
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
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
To: =?UTF-8?Q?Luis_Felipe_Dom=C3=ADnguez_Vega?= <ldominguezvega@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
 <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcwZP-0000000043n-0rs9
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:36744
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBqqNSx4z3wx0im8YUna897eYFp/nc/uSDcP2dr77tDAUrKQbg2ba1bNbDmaPexO9PHMcs2I3iPDcQ63BR+iQYoD1H3lXTK+G7FLtRqhWDffdGx8s52p
 ycKtYM0NCnWOo1yl31LUwtiQvNmL8PUDvvmRF+1KOX6bhM2ZfTZ4xJe4Cbpz7JiNMR8Wpco6r4IKc/qtr4OOZKcSPDR8+o78aMvMY9s5YJRKC2aowsHn3rFZ

On 12/13/26 18:25, Luis Felipe Domínguez Vega wrote:
> Add a hwmon driver for the two fans of the Bitland embedded controller
> on the Lenovo ThinkBook 16p Gen 2 (AMD). It binds to the bitland_ec.fan
> auxiliary device that the bitland-ec platform driver creates only on the
> BIOS and EC firmware release whose EC firmware was analysed, and uses
> the EC RAM helpers from <linux/platform_data/x86/bitland-ec.h>:
> 
>   - fan[1-2]_input reports the fan speed in RPM (EC RAM 0x8830/0x8832,
>     big-endian, clamped at 4000 by the firmware). The EC updates the two
>     bytes separately, so the reading is retried until the high byte is
>     stable.
>   - pwm[1-2] reports the current duty (0x1805/0x1804) scaled by the PWM
>     cycle (0x1841) to 0-255.
>   - pwm[1-2]_enable switches each fan between the EC fan curve (2) and
>     full speed (0) through the duty overrides at 0x883E/0x883F. A lower
>     manual duty is deliberately not offered: once an override is set,
>     the EC firmware has no thermal fallback and only sleep or power-off
>     clears it. Suspend, shutdown and unbinding return both fans to the
>     EC curve; from shutdown onwards further writes are refused under the
>     hwmon lock, so a racing write cannot leave a fan at full speed across
>     a reboot.
> 
> Tested on a ThinkBook 16p G2 ACH (20YM) with BIOS GXCN50WW: switching a
> fan to full speed raises its duty to 255 and its reading to the
> firmware's 4000 RPM cap, and switching back returns it to the EC curve;
> values other than 0 and 2 are rejected; unloading this driver, or the
> platform driver while this one is bound, returns a fan at full speed to
> the EC curve, and the driver rebinds when the platform driver is loaded
> again. The suspend and shutdown fan reset was not tested on hardware.
> Built with W=1 and checked with sparse and checkpatch --strict.
> 
> Tool use: this driver and changelog were produced by an AI coding
> assistant, Claude Opus 5.5 through Claude Code, working interactively
> with the submitter, who directed the work, ran every hardware test
> above, reviewed the code and is responsible for it. Its code was moved
> out of the platform driver of earlier versions, which Claude Fable 5.2
> reviewed for correctness and security (its findings on suspend and
> shutdown handling are addressed here).
> 
> Signed-off-by: Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>

Acked-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter

