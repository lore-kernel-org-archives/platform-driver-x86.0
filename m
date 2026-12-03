Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310576;
	b=RW9BMgNv3zGwEI+plWcaMAINf2rj+riCwANywLniVXe5gj45Wl7+aHzhiboHhLNjl7NY
	 YNbfd0gz4xpqSEZD77hq6Hv6k0M9OT7sOwOAgTK70nl1tv83iQusZNu8z177ylvgdGT7+
	 IkrgNdxJ8SbqqLjTbOWJbiumfwalD+atljxP6lIAYtLJ6803Xb+LviXOwIbhQXee+fjzY
	 1LSh2P1ibHSSNfHuQytM5KO4ABAD4t7sdScY/VqezlSXNbqzPW/ttiPWvEB7VLZ9q5XKG
	 RpXFBrIV3ooSCn3eVBCuFikD6XJSRLyastx/cJV7LB6HwldUd4kd/DbHv6pqdeeaATw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jEwnCTf8bsFFrEj6M9MiWw6B/uXsF0CrofyKg22bDNE=;
	b=yu39Q/fRk9GjRnTMkGj/7mu/TmIV4lcGp31WR0ZOZ76K4w82cmguImMLIYRG5XU0Po2t
	 i3u3+ciw2A2lpyBnMazBJx0Ism7h4GMrAix0FWvJTYlCIoNb1E+O/dBtcNtF8FQ+JFUGa
	 dQiCMHELp12fIESF86kUg2BJ/Qemq0D5AfXZ+x2ICXvzNJEkT8PIr6dtYNQAdn1pbDvK6
	 CrUlc81E/rY6Vmk+ZUWiW4W6aVwtULPTxj+WCQflDkZJ4kMkHW05ZVRcZB3+Yyod47SB8
	 2o7at3y4q0zN+QdAuS4Hiv9SC9Wjpy+3q1MkhOs4dXlrFsDL0RpAzTUsKOJjb0ZCGZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgfhjZqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB34606A33A
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 15:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB34606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgfhjZqH
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3acef9307c7so122217661fa.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 07:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310574; cv=none;
        d=google.com; s=arc-20260327;
        b=ReA7suxnxDAZ738u5hAh5oUxyDhMgOaj6IFyElmcJehoZbqBxLGKYENymCFQq+7yLk
         POiGgVIgL4isJOC4Fi+rYeJ1BOnA6LvsYVmiyTs2dsgprQQwf5q5qw2SNWDG51EP9djA
         VWjA5B2C3cJ0o0eamSXx9ijgEfQ6LMwe5xYTto/UTU1L7OfcNJscH7OQKyjTX2ob670K
         QvwQb+oA+73l5H6aMc7vzJLNGyqobEXSiqBkjzGFblQ7KFQf9rySWk+BPHv1j1i+MC4t
         CkuozPqVrMPmYZhuYKGf4xftm8q3jhD05JU/FFuuSlYp4qEAQrHOz0vTxheRzI7jBM5S
         hP3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jEwnCTf8bsFFrEj6M9MiWw6B/uXsF0CrofyKg22bDNE=;
        fh=bl3oaCkJqJLi1976U6daTIbmpx9cT8+79DLB542x7lw=;
        b=nlIA9Q7tizQpGH1kC7dnw+VADkp6Ph59v6W599X8kVup8rR9SR/WgCDQvYlqncoael
         hZIo7zo9jhAxYGD2bd4KM1WO8BDvKXXmqaBYWqBwkBNWbZ6UqWEMGuG7s/NY4eZvG652
         oz9f5Ves5+o6tfJxKsW7v7M1yh3bu3SIaEsAw7Kz/o471IvWxmrTG1XUSLCirTV/WDIN
         kkQz0P5Gxr6+nsqxylfE+NUPYLRdG8B1gMqi/B7yOFt1sj8+Kbpv5T5i9MGvwu5uhQtL
         JmwVSzgdyNyFZ3z4YD9iXIGDg+kzFvQNL98lwTB2IWYiZxZIF+2TU0V6wTk8JrZM97Wb
         1ndA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310574; x=1796915374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jEwnCTf8bsFFrEj6M9MiWw6B/uXsF0CrofyKg22bDNE=;
        b=IgfhjZqH7/D2Ru2CISlmKutT9ENs/luWZCyJ4R3bMgObdL9ZNALju/G75CEIuOdvVU
         uSQUwTvkGLG6oOii+C+bvHVf7AsghMyx+PGQGzAbIuK0Rqj5sqlJbcRwnNrzEGW4MQ17
         v8jzJhVSBpmZH/yCZgicjjM6Yo80hWHxWIBRrp8vxirRoM68DyFPxOeAdk3Irz5Afr9k
         eMOGhBEBfhGy04kPfxMJeLgrWsJ7WtOq3WTZfhYIPT07y1cOlNKzr4YMEzEViKTl8z9U
         iqwtkl/cdpz6EHAXXLMXAKDXjmDXfl/R3sHbHPMc2stDIVJCDwduIxbpNlLCHWaQpFqS
         JqBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310574; x=1796915374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEwnCTf8bsFFrEj6M9MiWw6B/uXsF0CrofyKg22bDNE=;
        b=np8n/U8OdmAvEWZY1qxXpixzPP1GHWbz4SgsVFnq1fLBXZBescHik3vNV2KOvGO0Ep
         GWifr+uCti0jRfIFYpLZE1CI3XTEo/6I5QgHudjG0E5zjcsqrDwvA66smpHa5L6s6jLq
         LYpzkiFeOgXdEOqXeR2zZbmn2oZuCWOrsuBDlu7jrZnHoQtf6F5IX2av+FBYE7nK4h1F
         aAdM9waxYplGqszy38gROiyK/vrr7pp7RGLH4fkhOQSTNphZID2atsBG1NmpnEDAXAsT
         twOpkzTXrH3BNkfPXbpQpA7tSRH1zI2cKWPG+lTd/Utm287rVBa7FUNrrM/AilYooUt5
         g4lQ==
X-Gm-Message-State: APuU4Z/JGp94iLUfaOn80I5FyhmFsGjnL7FG2xwi/CO7jy7J9av6A04J
	DDPpaAxAXwFQd4h4uvlG4LeFtJk/YHUrJWEdLMOuesZIJXBEgakOaglZ77/PT1X/ildpqC1ALOe
	Ce5O+9bdLs5mEn0frX6u9z1e5Xe1nV0Y8OHnR
X-Gm-Gg: AZFdTZdwR827vaHcDuXq0MgwxjO0tpfssISZZndAm5fc/YTNAuTVFZfnjv8WrttmkTK
	6ITy9nyH3MEiru/afrw16j0i5G+G1uVbpkflrjGI5xZPJqKrQkaU8ptUcm82JN0jJelqYpFkSj1
	TFZE7CGAFXRq2Pt1QQgM+gJHR92M/aIBqxD+kKXSKA86PD22n3iNRW0ukpQmzlcTvgeoJjD8aMN
	85qlAGTeDKxd90O6YoGQDpd2f0XPqvNje57YQDIZImsK3pJLl5SXE4ftGYYkYqJrEIaGU38eA1J
	oSzs8IB+B6rGgIULhQv72YbX/A1zhRjNQ6Sv3qy1Yv45dwR4YwprTyMQmy2zowa3wFlaJDrQ/qH
	hcA3X7v27zSqdsj3SgMYBkto2ZL6IzS0jUe1GVb66tE8SDqBj9G/a538zDH7f4M+cfBx2sMLsLS
	ikWnG6qzp4c96ETsE92zxn5XiapEgp5FWo1VA4FKZQOV1E2ln1uTiIii3Sgr8UKEhWgErtb6r+Y
	yX5D1RkQoFC2FW/glJVqh+zDtZRqgFyOwsJNvVklIPWtOCaw66O1mTdbHJGa8mojDVVorh9cj26
	sq2v5S3u5zCJMgFilqB/2l6RTnsJ+2Cwc8HqPIzLjXtFynvrEJJDZa4vm2BYXHwEefp6DiGuNxq
	cG/TEpuxomvungyGj
X-Received: by 2002:a05:651c:1585:b0:3ac:ff0a:9d85 with SMTP id
 38308e7fff4ca-3ae7f9b2233mr139327611fa.7.1796310573792; Thu, 03 Dec 2026
 07:09:33 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANsc=4Uec03px3_Q+4YQDwL9H5FugS_QyEGPKAOy0Nq5tTOmPg@mail.gmail.com>
 <d6ef8523-6e72-4fba-bf99-3cc24ff41af7@gmx.de> <CANsc=4XWjHcDTiK907_Pu=JKBgcLi0R7OPkMhqSddpE9gYFRwQ@mail.gmail.com>
 <f75792c1-55c9-433a-877e-267d9ac7076a@gmx.de>
In-Reply-To: <f75792c1-55c9-433a-877e-267d9ac7076a@gmx.de>
From: =?UTF-8?Q?Adrien_Verg=C3=A9?= <adrienverge@gmail.com>
Date: Thu, 3 Dec 2026 16:09:22 +0100
X-Gm-Features: Aa3M54oVxQmPVfhyyZvv67-x5LFFZgqr-MOiFgWJvyVZEUo5054ztNAUZTYeGzE
Message-ID: <CANsc=4XWiaZaeWV1xePVrh2XReRx3uR5Z_u_Q-niY+X+rbER0w@mail.gmail.com>
Subject: Re: [BUG] platform/x86: lg-laptop: Windows key not working since
 native ACPI events
To: Armin Wolf <W_Armin@gmx.de>
Cc: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Armin,

> Good news: the patch has been accepted upstream and will land with
> kernel 7.5, but i believe that stable will pickup the patches as soon
> as the merge window for 7.5 opens.

Thanks a lot. I've followed the discussion with Ilpo J=C3=A4rvinen:
https://lore.kernel.org/all/ca64627f-5eaa-43e4-a518-47ca47dc1091@gmx.de/
and I'll happily wait for stable to include the patch, or even wait for 7.5=
 if
needed.

Thanks again

Adrien
