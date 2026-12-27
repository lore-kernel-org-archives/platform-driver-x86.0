Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.239.196.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403177;
	b=2lbm0KmN3a/OPlT9LH0l08AwTOSIDVORFhzIrAoHRmJgTZSMVA/6KwUnMtop7U/gXi9y
	 Ux4J6eTghHwcgKCFepbRU2nAlDlO2DJHsV0LE7BCt5TwS+H7Nn6cQWkn5fOnR8ZHPK3Zw
	 yvpQbsZ0tU3y6aFN/3f/TNbnijPxVGmIzOGq5J12NVRYV8M4vfYROm2NmCX+nGisFxyVr
	 8kYBuSy2S5hqlU9V6erRLv0AhNv0dwx5jkuwaaFHJMCdEd04xMzrKxDsJMCV1P5XhEB2T
	 L7jdSXOVXKsjjljVdgOVWkU61tO1/O9Hsq3PktcA0QmkYEZ0Yl8iFxBp7qshqUck9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403177;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Score:X-Spam-Report;
	bh=KK7Iq/lfvQUC/+vJmV8usPRGUATFh5vWxskRdVm4rn4=;
	b=ZKtF+WJueEYUpKluciq992MDmlEEVIanwr8yuNvQKE97l5oWt1+//7W2z+Xm3eSdIG7H
	 q8101PygKHz0NWu80J4ZhyX3UMWNRRsjo5be55f+PZi96Z2kzFIkqufYCX+ZonylPtcAb
	 rOrzSExlxSXDtI2qqQcPZukO54x2jdNnwtZpqAnDjAjnRWV3mY2MFzgmcN9FN/DfWaIhC
	 7CGmLhaIv16eB6Ig9BHzKxGV/nsf+YYQURK98uMDM30P7BfE/e6nTAu4VqDlAsw5hK+XQ
	 llTtric9onCaodIiQcNoxfFolLkf/C4wiMmREci5IenfuBx3gdF1bv6Ui/ahMnKv80A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=how.dk;
	spf=pass smtp.mailfrom=how.dk;
	dkim=pass header.d=how.dk header.i=@how.dk header.a=rsa-sha256 header.s=s2026 header.b="yW/3SLuc";
	arc=none smtp.remote-ip=89.239.196.34
Received: from mail1.how.dk (mail1.how.dk [89.239.196.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C3E606A31A;
	Sun, 27 Dec 2026 20:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=how.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=how.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=how.dk header.i=@how.dk header.a=rsa-sha256 header.s=s2026 header.b=yW/3SLuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=how.dk;
	s=s2026; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:
	To:Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=KK7Iq/lfvQUC/+vJmV8usPRGUATFh5vWxskRdVm4rn4=; b=yW/3SLuc+qviSt9u/nxtqg39kb
	V5niP96xaDICSurcYclByJi6Y9ykdMplE4h49S7nMpWzJvXgv/gwX3QLCYXLnApJqlkpGIcBR87JQ
	hFoLGpxYBuRu9uCe1c+nNam5/+iGqbYKOvprm3BxvmP8zkbT+acdm/GzIWxuLU3waZh3fAOtYaATI
	oLbYyoPJiCPWPp/t2nYlMFE/nMIVsn69XIbsQHk2DBTZrMjwdQ+PDv6+gKYR2ZNPn5hfgTThbf6k6
	hoYeP0ZUE5NYTxcgqKA5vcg1XqjdfwOyshdKaHrZB10cK+qPZ9TUdg7Q2XM2781a2oU0daneKdb5T
	nwkUUM6g==;
Received: from 89.239.196.35.static.fibianet.dk ([89.239.196.35] helo=[192.168.20.10])
	by mail1.how.dk with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <linux@how.dk>)
	id 1xhuod-00000000O6L-2d53;
	Sun, 27 Dec 2026 21:26:03 +0100
Message-ID: <dc86505d-0ee5-47ae-bb73-e9bd9e73dc88@how.dk>
Date: Sun, 27 Dec 2026 21:26:07 +0100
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
From: Peter Favrholdt <linux@how.dk>
Subject: Re: [PATCH 0/6] platform/lenovo: Enable ARM64 builds and Lenovo Yoga
 Pro 9 15N1X11 (83SR)
To: Rong Zhang <i@rong.moe>, linux@how.dk,
 Sergio Melas <sergiomelas@gmail.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Ike Panhc <ikepanhc@gmail.com>, Henrique de Moraes Holschuh
 <hmh@hmh.eng.br>, Jackie Dong <xy-jackie@139.com>,
 Dave Carey <carvsdriver@gmail.com>
Cc: David Cemin <dcemin@nvidia.com>,
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 ibm-acpi-devel@lists.sourceforge.net
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <d4750cdb7bb18ab4b03266fc48e4f723a6c1fb79.camel@rong.moe>
Content-Language: da
Organization: HOW - do IT right
In-Reply-To: <d4750cdb7bb18ab4b03266fc48e4f723a6c1fb79.camel@rong.moe>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Score: -1.0 (-)
X-Spam-Report: Spam detection software, running on the system "mail1.how.dk",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi Rong, On Sun, 27 Dec 2026 23:37:56 +0800, Rong Zhang wrote:
    > Given the mid-air collisions, it's hard for the maintainers to track too
    > many correlated series. I'd suggest you wait until the mentioned seri [...]
    
 
 Content analysis details:   (-1.0 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -1.0 ALL_TRUSTED            Passed through trusted hosts only via SMTP
  0.0 TVD_RCVD_IP            Message was received from an IP address

Hi Rong,

On Sun, 27 Dec 2026 23:37:56 +0800, Rong Zhang wrote:
> Given the mid-air collisions, it's hard for the maintainers to track too
> many correlated series. I'd suggest you wait until the mentioned series
> enter Ilpo's tree and rebase your series then.

Thanks for the pointers and the quick review!

That makes complete sense - your fan reporting series already covers the
read-only fan RPM case nicely, and rebasing on top of David's
drivers/platform/lenovo series once both land in Ilpo's tree will avoid
the conflict.

I will hold off on this series until those two land and then send a
smaller rebased v2 covering the remaining pieces (moving ideapad-laptop
for IDEA4003 battery conservation mode + battery hook deconfliction, the
83SR wmi-gamezone thermal profile quirk, and keyboard backlight OSD
reporting).

Best regards,
Peter

