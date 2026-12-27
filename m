Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.239.196.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403530;
	b=qR5xnRJTptKVfW/XKccjpfr8TS5p/pzGx+0EWq7i0YxmCOlJnAWqKPOxOGykZ/ag0u/3
	 FGv1e5Fh3Snhbs/NIBU2YzcG/2qr7TseKjYKEf8hgK/mxPBeOYFABLZSMQIONknskC5OP
	 pGBM+SfMJ1RukqBTJ1gVbawA3vwJh70dLR7P6itoX8wIsANKl4fbqwjFj0iE6iX8Q57EW
	 0jNlMrR7PuYfbSlgjuMLHp4pB1Qd4Ue68NXOlfWIbUiDVab8grPN6eQcZEFKkAXgNH6ru
	 X4XID4oW2+O8pjRPZillVrl01CMOGO6yZpAL3jL2RLCl81C0l3u8f559A4axoaib4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403530;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Score:X-Spam-Report;
	bh=KK7Iq/lfvQUC/+vJmV8usPRGUATFh5vWxskRdVm4rn4=;
	b=fcaxrDG5cQ5JYYM4pBmn0KgHJ/QVyxp8HIY/cQuDEqIKIbNcgpvBuJz/Y6Z4Zaw97/Ht
	 NoiUVVD08JdsQywI9L2GbLBHvMoIUBAxt0W9OJZ2rnz2oxuEXVVWfbnP0+XjyyTphO8hI
	 JflHY8NfiSTCjLRPOzeEwTwvuadgWnuLXoGXTYnmk/dJ+0iWOcwVU6btdtxLYRht+JKRI
	 Ih2tgrtxxT1WTWN3BU4lPevnd59E+DI/svvvtS3YGdsgWLugm7bndHn1wAG/tYv7KNfoI
	 JLRXQjQ2Lke08yRuyE3AC4kHMymZbZPp473Z/bwMTNxzOQF+R7i1UXKtEXhlnM3SL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=how.dk;
	spf=pass smtp.mailfrom=how.dk;
	dkim=pass header.d=how.dk header.i=@how.dk header.a=rsa-sha256 header.s=s2026 header.b=fYkgsgBe;
	arc=none smtp.remote-ip=89.239.196.34
Received: from mail1.how.dk (mail1.how.dk [89.239.196.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA07C606A31A;
	Sun, 27 Dec 2026 20:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA07C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=how.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=how.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=how.dk header.i=@how.dk header.a=rsa-sha256 header.s=s2026 header.b=fYkgsgBe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=how.dk;
	s=s2026; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:
	To:Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=KK7Iq/lfvQUC/+vJmV8usPRGUATFh5vWxskRdVm4rn4=; b=fYkgsg
	BefhYcuSnJg9bnUU0pBOpEW0rv27p9UlZj8BivCwS2Eq/PHj8s2/qUonhAKaqy9FuC6IrKPe4TQCC
	8vQ1rp2cd2+yfENc7TOcs48tZc2803sjy5L7V6X+Ozj1Psae7L+UKQ7KtLDzKYk8b3we3HQNJ3f5f
	7SFvgAcY+Js6tGJPLry7YH6U4CLnNI6fX6JH1kgQX5RWsZVzwzrwlhhZBppE3l+wRcQdp+LzEE8Q/
	qWHiTmObI8ySG6kasAnNcvlQoXU53K+72/i0DleFplGzN65YOOF43+CjWrU+ROZQhK263DP+0rW6b
	md07cIeLsVI3Xs6oQ/2IUd4aa+cA==;
Received: from 89.239.196.35.static.fibianet.dk ([89.239.196.35] helo=[192.168.20.10])
	by mail1.how.dk with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <linux@how.dk>)
	id 1xhuuH-00000000OO8-0fBu;
	Sun, 27 Dec 2026 21:31:53 +0100
Message-ID: <8129671e-85a9-41ea-a3d7-1b60b002510f@how.dk>
Date: Sun, 27 Dec 2026 21:31:56 +0100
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

