Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309936;
	b=ni484S4STpu7+7nhFDLJY4glDuxCvng+MQOh/kQbyRM1aXGJO9iTJq3A1lyWlOoH3/hl
	 JuTHnwIhVAj+NU5xhHbMmzL8oOcp9nUHK2zHzsPS2UAs/UY1ERRp5CYvECtbn5eLz0y+/
	 yikz9L1p6Nk4EOe1NVtj4nyGkZgNZnejq2f9TwPYPv5GSXtHI9Nk/cZVrYl0PehwBgCz5
	 3i7hKeYl8KqC7V7BgYfZRfgUZ7rRitMiBqKxylB2Cz9Bbuclftwo8K5qgp/vbWCCsgeh1
	 lrB1/zRB1texA2nXxT8J9tMoMtmXLzM8Jh6bw3B3ZcVz57d47GxEbYILUI/I9ipc3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:To:X-Mailer:References:
	 In-Reply-To;
	bh=xj3V81MkYp8nIWaVO/uiIaswxT8Q0pxPYsoSk43iQ90=;
	b=klQskNF6mu0gnj1SgSBwf2Mv45iclvVeJ1YgH414WVFMmFY+WDYsTm3o37E/imTEy2QS
	 u7ZeDYOnvDm06PKR7jnOrza/jXIwsUfXwtSt7e6fw3v479oWMqUxeMYMkGdmxfY6Xo62m
	 oZijwD6F7aKY7hfemusHZEwxTtYEhuzZeg9L8lFBj1Th6JouDclQMxNUTL2sB6bHUnsnx
	 5vmzMxGQg1JIZF/GHdZ97YCI/HoPPMdG6kj1XqeJkXB6r7e6K58ZU5yI/Aj5AcSUBdZZK
	 lNwCFBW8EU+zsGAN69/lDSk/tm6q3YAB8Bmz6Dh8qhrmPh3PSQOlZlCnVFuzMcrXHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUfS3hyI;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889CB606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 04:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUfS3hyI
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so756538eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 20:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309934; x=1797914734; darn=vger.kernel.org;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xj3V81MkYp8nIWaVO/uiIaswxT8Q0pxPYsoSk43iQ90=;
        b=VUfS3hyIxl+212kKmDq3HvGdTtdOl6XZAYIB2MCo/bumQ21DChf5B1jLiiR71nOTYh
         U6tc24m1VeUvXHV3kRct9T2ATKwdIbHuvn45ogtJaJKfCLov1F1xJqwmgX8t9lAYucpn
         65qyuM4zNAxxR3ahXHpWCVOSxsNz2aF/afoKCoJH9IbtXPT+B4hfFuBmeTVlhQ877m38
         ojRR57It7W1mVre+OzVf4cIN9TiHEHn47MByMMHdXD3s8qkz3Fz+21H1+U5je85azBtZ
         ELzE2+Z5FLhdXodT2RiKq8ZBkvWPXinzCf2eTirPvZtuxmt+2GtfoIWH8hGNQrsJTq69
         JyoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309934; x=1797914734;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xj3V81MkYp8nIWaVO/uiIaswxT8Q0pxPYsoSk43iQ90=;
        b=kUqk7AY4nMW33M6N4PYrUsu9p66HkzSICJAYChXQpzUWUTnpcXxzhRp4J4Z2KcGOa6
         sV5MaKW/5jUEK78W5CY0fo9x1f0bJsj77suvt+f/Sdpdpydn5iEWAv/X+H+R4jymdnoo
         ZVhw9jxN+0UNkfjBqrSYX/nuQe7KCEb6FuCEPD5IlYXGfO8d7aOsXygRGXffa559xOzL
         vDTKEIbfxvH73S86TAqzq7dn6P7bFYulKuYtsQ8hIB4dhAI8EafX+1iWa/zUKYcjQVtI
         Q7bhGc9LNdy8V6DM24NNMUzaLU4f71kxgmZFRysjACglY2N0tu8SSRGVNPVDYoqSn1aW
         +1yA==
X-Forwarded-Encrypted: i=1; AL+hErHaT7ZpgQot0XnVFhqygyiZF3OPAz9mZFTveObv7+UslfGuWR5PjxVa7flGfFnQtny2hLZJZey9DYWX96ot6VcBgKkE@vger.kernel.org
X-Gm-Message-State: AB4q+uGlUvGrBu/XPY8lJM3vKbS6fNdCyX5gBHDwmNzhOd24LWP7ps+2
	5bbLquUTNYNMISbT2oxHcNhQfhfNb+IFiuf27sbffUJfe+Esu8sKCRbD
X-Gm-Gg: AZFdTZdGSElk0iUlpr3QwpQMRD0kuHCiuHWNNfrodDQ1VekMaeY+S5MRtiKfKQtLbsY
	RU3HWS1ft7LLUMi57i9YNBSplI5X3A7rNkog+HENyDT0zvygOuLSosWYq8flK6pA/ABZHQoxr+8
	/sw+xZfuS3djhOxc5Lfm6ikWjoKXULizkt0ZIsNFca2SohtNP4Fd1ltK+TjybBJwJJurXMzxEaA
	zIn4glWmIEVVFTmET0g1pzJtHGBboCqIO1yStaYReiis7ZbRkZOymwC6rL0pCwZvvwV1DFzgazX
	19PQiRI0SqKwjS/gZb9Po29z7Q+s5J+Hf3nwSSpwml0isPQ/RdWdURz+djGh25qwpv/h2ddeRZJ
	Yb0fxjwtp8mrrB70/AFtDYja8kDbUvhWmBIE+ZPPVtVB/EOXRSZM6GShMt77FPB5rSC/FtyHgx7
	jAn9xEhWkGzhbfqCY9c1OEtqdaFSeRn3NNzLC1NYhAfk501cY1TikvGgNeVILGU5TTEYX8kW4yY
	S64ukg0HfuS5Nc4FcAi8+RDT3PpRRKPm8JisWpV0vWwVOJd0FJOAcWJn84IfoJzN5lwxpuD2pec
	lo7RwPdkoGWz+0rdGgeMB0n009iOAlY=
X-Received: by 2002:a05:7300:6147:b0:385:b8f4:756a with SMTP id 5a478bee46e88-389fc912a6cmr11905364eec.12.1797309934287;
        Mon, 14 Dec 2026 20:45:34 -0800 (PST)
Received: from localhost ([112.166.139.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm2055143eec.1.2026.12.14.20.45.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:45:33 -0800 (PST)
From: Do Yun Kim <dykim04162q@gmail.com>
X-Google-Original-From: "Do Yun Kim" <dykim04162Q@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:45:30 +0900
Message-Id: <DNL173OE3SVG.2W6U36RPJIAOP@gmail.com>
Cc: <matan@svgalib.org>, <platform-driver-x86@vger.kernel.org>, "Hans de
 Goede" <hansg@kernel.org>
Subject: Re: [PATCH] platform/x86: lg-laptop: Advertise platform_profile
 interface
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, "Do Yun
 Kim" <dykim04162q@gmail.com>
X-Mailer: aerc 0.22.1
References: <20261128123235.77998-1-dykim04162Q@gmail.com>
 <22e3eeb8-2aef-003b-83d8-83738faf6015@linux.intel.com>
In-Reply-To: <22e3eeb8-2aef-003b-83d8-83738faf6015@linux.intel.com>

>> +static int fan_mode_set(struct device *dev, u32 mode)
>> +{
>> +	return lg_wmab_set(dev, WM_FAN_MODE, FIELD_PREP(FAN_MODE_LOWER, mode) =
|
>> +			   FIELD_PREP(FAN_MODE_UPPER, mode));
>
> This is misaligned (similarly wrong as it was in the original).

I'm not sure what's wrong here. Should I format like like this:

static int fan_mode_set(struct device *dev, u32 mode)
{
	return lg_wmab_set(dev, WM_FAN_MODE,
			   FIELD_PREP(FAN_MODE_LOWER, mode) |
			   FIELD_PREP(FAN_MODE_UPPER, mode));
}
