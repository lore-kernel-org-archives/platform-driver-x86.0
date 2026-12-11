Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013720;
	b=HqPggkWJcWvqDze/QCNM/4GS03eJZNM6BrNtZsedQRcFQbSEdwPR4Qv00Fimwr/kRkHW
	 QFbksMKuy0TtHctRgtH7k1CbGGJFLjDpVkjHhqdMbN9EWJmRgq6sJ1aCxTBLSxKdbNM46
	 0gc0Axz8upAQ15Xpsp42eWJ3HmQEFkse/soiFPGJeQq6ocI/X38AqyLzcobr41mf5/cFa
	 DYo5R8DIqgzvU9PrL0uv1WELQnZzMRgogiKF2nJtbql6RETUoO4SKAC3oGtqkrGaNhAl6
	 ki565rUDqxcEi5zzX6EP7a31RJ2a67xEUjbtiXKWmcLDGbxw2p90kAosQ45jpuio/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013720;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JchfETAnx89S3vqdewUb03xVMWVIiWDT7AVS39gLFr0=;
	b=Sq0rJF1OioFs+x+gVndn72BcuUgX0oBzVBShYVOJZRunoGUL5vDfgIxyNL8SJ9k+9G3x
	 ca/FrkMjG1hAghYEuEx4ZasAR3zxbNPuAbiyBvau8eME1miUAR0Qy3RhxSdRv0SCdozoG
	 1xbM248QZW3wyNqYgn0A+U9ZB2OfRJgRqsciGFrn4+xcXhb/5lwvIxc+/J6qMeNSlJqEz
	 MNs+vFfyS1WyMfO10fQboJkqVaFZxjtDiFTGQvtpBaeItIGukL3XVuP7dqkBDRyyF2WcS
	 GH6GaivQk++vXM/nae4X4aed76VhbIDDaqXBF+YpO+VKXcMsyxRXOngKY/fT4eDkOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866B6606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 18:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 943443B4;
	Fri, 11 Dec 2026 19:28:30 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 82189602D131; Fri, 11 Dec 2026 19:28:30 +0100 (CET)
Date: Fri, 11 Dec 2026 19:28:30 +0100
From: Lukas Wunner <lukas@wunner.de>
To: erfan659-github@yahoo.com
Cc: platform-driver-x86@vger.kernel.org
Subject: Re: Audio on/off toggled by rfkill
Message-ID: <axxAzny-YygRUlMP@wunner.de>
References: <915727986.416542.1797012730568.ref@mail.yahoo.com>
 <915727986.416542.1797012730568@mail.yahoo.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <915727986.416542.1797012730568@mail.yahoo.com>

On Fri, Dec 11, 2026 at 06:12:10PM +0000, erfan659-github@yahoo.com wrote:
> 'ideapad_laptop' kernel module's rfkill, amazinly, toggles the speakers
> sound on/off.
[...]
> Manufacturer: LENOVO
> Product Name: 83J3
> System Version: IdeaPad Slim 5 15ARP10
> Processors: 16 × AMD Ryzen 7 7735HS with Radeon Graphics
> Memory: 16 GiB of RAM (12.7 GiB usable)
> Graphics Processor: AMD Radeon 680M

Issues like this are typically caused by shared power resources
or GPIOs, e.g.:

https://lore.kernel.org/all/CA+1pjEmQgcfhjj56yjuXWVshBM+soFC7RZHaGwaaF=ZFCr1Lyg@mail.gmail.com/

Thanks,

Lukas
