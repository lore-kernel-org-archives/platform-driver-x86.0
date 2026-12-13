Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178365;
	b=zoAAc33y7Z52zoxrk3dg7XJHN4xo1g7cFoPAZilKuXKXTu1s99Y+oEg5tC1hPsoI/ttM
	 zOIef/+6lmZzue9REIxHr5nM53fbK/ecGc+d3rQMOkaS5ifibqvPODX0s4C9pB2FwQiYA
	 Re6RkQlRObh1RjIgkkfgTb081PUxPV+lP2UTQ9g2mFKJfR4tFO4I5kG3jEMY4R/J9ro80
	 gyN7+5bZnF2sv1ydjVoF+eKvAr6JhdVnuRpx/MdRpt+trecJLIDZhem0qQ2xnAeaQhLch
	 HcrklJL3leZ32uxzlzdPg6+b39vVTBPGx/4kTs7r6lu4ACGu+28aoVeORTrEjIBr/vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
	b=cOC7Mm73y/cPm46Fx68PzNj8Rf+mf1LqBOQJstor4oCrLRrKMrU3gq3pEk7Sw88k4REc
	 B0s/bflHblFhuvNdHFlIH+bU7KQW1z0DD8ev2sMM67KmwLvy4WnWjpdLR2jjkgxkmIO+h
	 ZASGB4GfoYQ61I9FlyQiIqtbxGfQ+Qjv1vXUr/gOyi1nNTwIdBzScAMGhAGYn/XFweYfx
	 a7nCWUELgEOIyDtkJ0d/wqy/GlA6VT6YFKnNxzAm2NYVFgyBCo+bVsO+5P9ahvY/K4MFz
	 DxgWGQlQUnW2DuisGSiD5bZ2paUaDoF2re+t3F0k9SFm9QiSM2Ucqc4xrhNsIWUMLYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD597606A32C
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 16:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD597606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eafee7931so11824171cf.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 08:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178363; cv=none;
        d=google.com; s=arc-20260327;
        b=ALH/JWB3dH54T14P7A0tN9ezmLMBeua6bbFmFyh+4jTiKhbm+Ft3iDAh05EhWHdCbP
         aGwpqytVxOGWW1Mfzff6wQtM9kYr+lqmjtVnpm7BjQOrnCiAh2HzuOA14c2WOHmOJRtz
         m9aCzpqUJu0LW4skJVzayoYBg3C04h9//zQZf26VHFV6nvE5andQetqmhHhxoSNSM7OD
         dtmCC3VnAjgyI0YoUKJtszJhJF2gVk9yWUmO/FS7fOck5HHuSUlR6X+qr6QP+Y6wgveh
         WSKAJD0V0RCSxADrEOdN1a9v7xGccfIAAYbInpBk0iUDP6LNeB0vNgJI5CvD1meQMi1j
         0XwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        fh=ooMg6zHVKiv9asdVOL9gU+SpcBuYyAwQdTDJVjmSrlI=;
        b=pb14p5bsmeiG9XUuEbUYcQMImVYR6wuo3mCplJzk4Gw2gIetQt5eDBrhEgiWvq1Ugz
         xdAz3cZy8yswXoRLiAbKWnut+TsYSXomIrE7pxl0JLVHhZP3D7SqWn0cjc6WZeGxAa96
         v1azLBHmKgr/1+rTxYzyQP25uhKcmxYGAmFH0u86VfnRVgq3Ea6tCNq5c+DM20KEq9+a
         ChSt6mAtC/Kc7cs4a4hdRQWWQeINNeTNpAnFTxzJezRqA1kC5KQncgCBht75oVb5XVzq
         KZKb7FfFYLKAv6tMUVsKbS3MT4WYCvn5M1jKNx+iWz3n0EdsfCW8PCOi2IQsF2xfbh5k
         j1XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178363; x=1797783163; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=byp6jcQxQsJkRKTadYiUzudhUmWVkN45lTLBJomguhhTQjOWPbQhWwxQ9U5gLyHT4U
         bmThLuIQxzSSX1/BFbyhk7PYN2Uh1BQKrGjCBR2rZOR9RYs6AGwPTQsCjpj6Hzu1rYWF
         oEDfxsbjP+z91Wg5zfR6ZTyN20ESYbfis1apls5AjLEjNCHIplS2/pbAAML/4RHQamaP
         /FxP049JCXusTWQukFifJltSHO0sEpwFRpKccL6jjR3aAPd4NHtgwQt131PKSE2fxUQu
         mu1ROS03JojSl9QiQc+x3rRdFknuoA8GXY+cAriNA/n8t9xxYJ4fpzQqKuq7TsAvTyua
         nKMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178363; x=1797783163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=xOG+8JnoCLRl1bi7LgaHjnCbp+o2Obu4o2nBQywF14HFf12yJ9bgPESoBUK1XRGO82
         /Caw3Lz35p4GcgycWfu0UeXq5xWwwViH6ywOlI0M1MQlGlJgtpfAGOLugwBULgIRoj2g
         j2kAZVdX70BBmQZXpaOLu7tQcUcs5rqu6QZsWRuaZ0M/mok5P8bFOnWauQrP6g06PqIO
         BhamSBTtWSKaw9MaY++imZVTKf8xSqADGzeZM8F9qtVoSuCw9zfAyn2C6gJrumRnK+am
         6N7xwkelNmZ2kgDRoUiKUqhLvtxSYLKXFgDgVMjp6Ss7A2eXOcTg9jHekQiBRf44VYgS
         rmEA==
X-Forwarded-Encrypted: i=1; AL+hErGqDqU6KxzYcq7+p/3Ys/UO41A5lqUbc+ucSxw8Pt9gL36xdziPZL+pUE8pJKly32DeEjhbG/4SD/PA6WvHy0CwuTV3@vger.kernel.org
X-Gm-Message-State: APuU4Z8mx4QZlACiLFr4Ub2kzi7yrUmPhM/18CBStOqyF8adZ85Cn/T0
	RD+4lSpVnwXkqEs36vsk8qUrj9UMOv1A70pcgHD4hthwWSj7qkViJbpVJYBLs5cNud82A3OqFrK
	AgJHtVxyH9+BP3RMjUF/6rCR5cx5TgOk=
X-Gm-Gg: AZFdTZehReYS4kWoGxF84WmVyx04hYUt138g0gswQ5Q7VNWqRu0ZtJHndwJ60HgFhc8
	drFpP0zlcDeiROKkNPqtuD7vK43e3AIwPPhfQ2v0bIAAAMNAeJqFXRkZvY749ygTMw1q2p4kywH
	8rOfig7krubGXTJVySxekpYbSajHPOkqg0r4ke+0yfG0MZSDm8r5Ws8bujAxKaPgerrpvB2vAXv
	kOHF636LZcAPdm9hkKqxMDZn4HVRoe0Q8azN7+7SvCl8dC9nQqT64Jj3L8GDgiNLj1kU8y7Z1tO
	hU20EShAvumjRLYP3mrXjjka9Zuce8xntdhuyMVnnzJfafPbdzQPAv7iDhMKJci/kwOHMYXhBUP
	IHhmcpelFbEzEPlkqRmGrV4nrrzLVkuzRcfAlC9v6t8DwNoG5E1XQ
X-Received: by 2002:a05:622a:514:b0:55d:3682:d238 with SMTP id
 d75a77b69052e-55eab5831admr66041761cf.16.1797178363434; Sun, 13 Dec 2026
 08:12:43 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com> <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com> <ax6a0ngjf6o-lwEd@qby-laptop>
In-Reply-To: <ax6a0ngjf6o-lwEd@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 00:12:33 +0800
X-Gm-Features: Aa3M54pzmMENvWTvhc1EeuhHQUCWp_av5S3r7SgbWBm_M9LJH6h7eVeve75BrBc
Message-ID: <CAA=we4_ZJHiLYqW6Jhdsxhq0KcA=aZ9JXFJAZXekO_GeK7rK8Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Yes, the kernel community doesn't accept anonymous or handle-based
> contributions -- the Signed-off-by tag needs to use a standard personal name.
>
> Also, please avoid top-posting on the mailing list.

Got it, thanks. I'll fix both in v2.
