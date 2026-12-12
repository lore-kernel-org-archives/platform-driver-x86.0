Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061408;
	b=4xmpNCf8GnJQ3fJITZ1bLsD3OYNnoXOh9YtanQJO20qJHT9Op88RvldNWuYLYR4Nn7XI
	 pRRJfiWQbtvjG547t+jR/jp/mhaBMd3P5jEaCCSg59u7etDQ1/AqKbj0Wf47JU25kOsuf
	 F9DloVM676GNScd0nE5PNW+SFpZaQK1HxNDd6Ay/JJR8KTP7cr+wv9yi7HBDTrNNG5FEi
	 bm8WbOZ2oj4uvFTsGbEFAB4z2KQKGTj2HKQKbiJX4mJmSEMtK51yysPi7M6Z68fcPO8Zf
	 AkL33/PNgV4+wbZJN8hfStKFPhuPl/MqZjZgk97P5flOH+6XxYdkyrseql4eMqLRo+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061408;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding;
	bh=nXGaCb0ImEhXqev27KPHtDnm4wjzGzFtyjntB0uZsWY=;
	b=rNYfhbP+9ZTODt50ypXiB4a0hXlQbmK8k11wAul9X9PJuiDLkFObRk/XeV/0x5ev+2KL
	 JmaM8Xg+qo16atYVrf21ZsHLt0QhuMqQY1xm5IKuGwtEjnXg0MAviqMArtrdz7FvrV83I
	 +YmMkcfBfWAJBVDTjD3AI4dykJTfGOyFP8659Mrslu+17uMGZMrvWBFMswO+a5FOjAL59
	 h9jCudz31mLdXe9oVgH+K1MA5C4i8gKwrylUMlx08IrzDmECNGgGxqhrr+TxymzNno/i4
	 fIfo5uJdCRt54I4/07EGQayxbOOjmFMYx04NUrHcZKf2/K+afFp3xnQzN1PuEyGuVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=oLV5GCDa;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546FF606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 07:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=oLV5GCDa
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 319DFFC309;
	Sat, 12 Dec 2026 07:43:18 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psfNezJ3sKQs; Sat, 12 Dec 2026 07:43:16 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 0F042FC123
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797061396;
	bh=nXGaCb0ImEhXqev27KPHtDnm4wjzGzFtyjntB0uZsWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oLV5GCDaMSr39H56dEvUBVJ5/ZlaTPCIpigc+MZ3A0cE9YviiU4x8xJMSHuntSbDR
	 lFt5w24hNikYWMddvYJ0QviSC+/hr7BYIAXGu2mUPw/4cFEennEQiBiUvKjtBr9hWd
	 WGHjCJ36CjFyDEXwYVMSMdT4haW6n6B0vV6jfnak3h3hSZovm1qrgVZRli5CwdwUIH
	 dAPLHNjtfbAEx8QoUNZxrU6A1c9yfGjA7T3zW+DgZtS4K7RBNgTCAkUhPixvJaGhP2
	 POu2iH7lGR3uh55nkCz3YUeQXkzcgOA4X3UjEJQXTTbjfTBerSfEI3XKY0ylJLkiep
	 iI3VdA7G4/pqg==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: =?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>
Cc: Denis Yakovlev <mfthesun@vivaldi.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 10:43:13 +0300
Message-ID: <20261212074313.173820-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net> <20261211201436.79072-1-mfthesun@vivaldi.net> <20261211223404.113450-1-mfthesun@vivaldi.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

Hi Eren,

A short update on the \GFNS placement.

I tested the direct ACPI \GFNS interface on DRA-XX using the existing
honor-fmi driver, changing only the DMI match for the test. Both channels
worked: fan1_input reported 1560 RPM and fan2_input 1320 RPM.

I have therefore moved my fan patch for the upcoming v4 to
drivers/hwmon/honor-fmi.c. It now adds DRA-XX to the existing DMI table
and preserves the honor_fmi chip name. No HWMI wrapper and no competing
huawei_wmi hwmon device are introduced. This also removes the temporary
channel-mask probing issue from my previous implementation.

Your MateBook 16 result suggests that additional models can be added to
the same driver after testing. A test there would still be very useful.

Thanks,
Denis
