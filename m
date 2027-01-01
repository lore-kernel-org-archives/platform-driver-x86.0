Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835442;
	b=yyoKiTyTNI1mRGz6MxXiYatMvkgGj4piLoNLl8iBVYNU3jEZlRXh6zMEGxI2hYgVzCAo
	 YDkx22yYMGxXqtmP8A3XJRoXGykKgorM0Rg87LJ2eFr6QNWngnOh3MN41ugLDf1pLD5HT
	 +jZJ9b9Whzn+W16bHOZVQgO+5Rrh9nPZX6pUxfBCrg6MjQAK+Tp9LjD6rDjuZ+BjKygov
	 lMqCQcp1CqefLhZLTmooXl38+67vWS1ZHEDpD5opb5mFQgARn3H1fXiX9UwSI+BcEUfQs
	 hezbIy3iBAwalcLYrQyeZBRFvtw+1lpFrHh+7v9R4CGuZlsFOWPy4yAu3yfYPD8OJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yay1QOWBsD3UrjnO2k+AnloDVEgE8QHlPqqE/sjH6P4=;
	b=nWz9If6cFtiepj/AL1w58PDuz9liuRX+YwJDfWBRD9+Lxfurytv9xjF+eGZZBQaU2eco
	 qetij5hG0v/ungHqKexR2iE17Zah1exQK+kesiScQ8F7Y0IwZx/9128Ba00c7AXeRHWs0
	 i8U1GTn3hNTfdMuPpVaefntY0QzB5qwf+vy3upQza+4+w6X/qOS7sCHt5elcE+t2pPYx6
	 pKbZQpmL832UyoP74XtclRazy7sNF42QzS7udjeeogW25V/xYhRc5kcv3gKsv5DDdwJ4T
	 /J9cHSQK9Ow+uMtw7CoLMQE8ygsjeSK40gz7DxgENzKffKGth9cuEZ4ng3IxURUYkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYNpw8zD;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8020B606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 20:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8020B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYNpw8zD
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566cf8359cso1373435166b.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 12:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835441; x=1799440241; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yay1QOWBsD3UrjnO2k+AnloDVEgE8QHlPqqE/sjH6P4=;
        b=jYNpw8zD0lZqwCrpWkN4Y2USCOcGSsB9ykKXVle5GqoWh1hiEtN4HY+AtUGXK7EcwQ
         s5TsQbQyphQDIvCRgN2EYSpzBIBTL1f2pX+zK5f9coNDl1Q34Rz0n5acD/h2tMpDM5qc
         SnsPw3ZSvILA/6ZkXoIHSTaDtCQE3iW2tp2OFyaerXcvb/jDuyAD9hhCcSQRq3MdF7co
         MZGTSwSqALZpbFsJdP7zlGC4EPlZ7EOimTkLDmn3aNVVRaXcxB4GnadsvOEUajnTd+Al
         mC5d4B2AfO5SAwGSu3SEgaBfBnxUQdRdtc2C8nTbViKKs8RPQWKrJCbZIBuj3/uNZLEE
         QPkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835441; x=1799440241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yay1QOWBsD3UrjnO2k+AnloDVEgE8QHlPqqE/sjH6P4=;
        b=peDDsTl4VEq+GaAqvGRFRCsDo4OCO/0tRiqqYyInoTWxeaZ6LM1Dza2aQaBGMzQNRK
         fYIqEPlqZ/Fm2mGxuDISlvn5zOliJ9w+8xbt1OQwFik27Y5lqhU+KMToi+r1C2sv9BJQ
         Sncb+qpwgC9HPXOU9yhcG57p4cP8aKg6HqOx9p4T8zyuS6iMP3yavTAOxgS2R4cQo3HE
         Ra+vmH7xZqGMFBiuEDQmf7tCZom2PC/GO/8pPWh8lJK86xpIrybxlikLiDrmrmeImLWf
         ETigRugn+k92WslLPM3ZNI7jjOJmUOIZ7GQY2M6kfaRA5BuJfqoAA6Yo3eKtXj3Qv4Vo
         fI6Q==
X-Forwarded-Encrypted: i=1; AL+hErGXRH+9a5gdFHBU1xIgHhe6b5qlvePBoCBdbtwwFpXx7sXAHumFfdE3PauVkTJFmOwjd/uOn2Wd65NpDdp4NxAqeX9F@vger.kernel.org
X-Gm-Message-State: AB4q+uExVwavsp0cn0G9tbp5zXw6J1hI8uXIki+lglDmPJFBnyvKOpvD
	+Ur/b9tQxUtSu4vRiZsjF2eR+isvGYJAFDzIipF75byoK8jYRIZR8duR
X-Gm-Gg: AZFdTZeXRbJZACejahrivRlR9NsB31P8JHkp8tJFyaaNcJOb5WHMZHlmsuTdE6dkHpb
	rMa+LFT7xU8IgOuhQE2ljHjydVz1SPdrU6Heamme5thlgez5f9MJNy9ncp5twmA7cgfMsrzmJoT
	L9yCIfsZpqu4YAHNTXkYXoveCsyrpN+l78emqxFbXMC7LsHFpzZnCqpZvdBvzSFwRmhk7W5ERQT
	jJUyj9LDV4uG1V+9mdeWqhS+/zkxb5xfAro8AtEyfH5Pe8bCpL5ZtotMaKJxOI5Yg7ZQEl2hkwe
	s20Q8ZOdFh5Zi6q8HK0T5Dl6KUs7wjS1M5WCAzX820DFKJkQMktZ6Eo9x849PTNNiKggfn1NXW0
	ro+VR36pQLKvgmqRtyBHy64gdk3kU66WbPCjvt9A4C353mfcRLWfOweM6iAqEZL4OvldkWlTeyV
	690U0yTI6t9zPGC4Vo0eQrI6Rt5TVY3bPUMuHrTCpZ7FKn8jnGZZJG3Trq8kf70OP7TPfkXZPEb
	E29PF+vuv38OOcqV6lv5wBv9lyLPUbB7rbucC4/lXsaHI/XtADY5B9KwkqcHWvytr2jq+XOmQgu
	eIoAFbkEJ1XBmmrETn/5bieUpWsECoPHP2rsFLUi0109DStk77vvOwqZfGzLdg1N/STPMF9VFWg
	=
X-Received: by 2002:a17:907:d310:b0:c55:8c17:379c with SMTP id a640c23a62f3a-c59ea5d56f7mr1866093666b.2.1798835440553;
        Fri, 01 Jan 2027 12:30:40 -0800 (PST)
Received: from jekhomev ([46.251.53.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm1214330966b.12.2027.01.01.12.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:30:40 -0800 (PST)
Date: Fri, 1 Jan 2027 22:30:39 +0200
From: Yauhen Kharuzhy <jekhor@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	lenb@kernel.org, Rong Zhang <i@rong.moe>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	dakr@kernel.org
Subject: Re: [PATCH v9 3/3] platform/x86: x86-android-tablets: Add Yoga Book
 haptics
Message-ID: <azgM75jtW_9kK1gq@jekhomev>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-8-mauriziocasciano7@gmail.com>
 <7535d3ca-39c7-45a3-9d86-a91298a0edca@kernel.org>
 <CAO7O_xgmx1QuC5KOShJL9YdXa_86UfvAz8-T_sjCUB4AO-ON2w@mail.gmail.com>
 <CAKWEGV5at7YfBzJUC5SbFRxj5ju2buF=SPNkUXpVydGE2tY8pw@mail.gmail.com>
 <CAO7O_xjkC=EOPLedp0B42GOXUOSnqvfLBw7pJr6y6KCE7jzPtQ@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO7O_xjkC=EOPLedp0B42GOXUOSnqvfLBw7pJr6y6KCE7jzPtQ@mail.gmail.com>

On Fri, Jan 01, 2027 at 03:07:39PM +0100, Maurizio Casciano wrote:
> Hi Yauhen,
> 
> > but I also cannot understand why just registering drv2604l nodes and
> properties
> > like this was done in
> >
> https://lore.kernel.org/all/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
> > is not enough... This approach simply worked for me and looks clear.
> 
> I agree that the board description can be that simple. I added the
> extra code in v9 to keep the fuel gauge working if I2C4 was missing.
> As Hans pointed out, that isn't a configuration we need to handle.
> 
> My concern with the X91 part of your v3 was probe ordering. It adds
> properties to the I2C clients after ACPI has created them. If drv260x
> probes first, it fails to read the mandatory "mode" property. Adding
> the properties later doesn't by itself trigger another probe.

Now I understand, thanks... Probe ordering is always painful thing.

> 
> In my local revision I've dropped the custom registration code.
> Hans' ACPI quirk skips enumeration of the two DRV2604 clients, so we
> can put both in the existing X91 I2C client array with the properties
> in place at probe time. I've used your wiring and device names.
> 
> With the GPIO supplier fix in 1/3, both motors and the fuel gauge
> worked on my X91L after suspend and resume.
> 
> Thanks for your original patch and for following up.
> 
> With Best Regards,
> Maurizio Casciano
> 
> Maurizio Casciano

-- 
Yauhen Kharuzhy
