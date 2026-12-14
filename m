Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223561;
	b=A10i0/2uFvbUQGdlwFywu7/hAD0F44hB+9ux0XIb8mw5nDcSLL4kalNY8bn5hBxOC7tM
	 jdi/BXKhumLQvkYUhUq7Fco0Gzy7KUsafaFugFnc8Lr5qVmU35Ry1RaiaxL9R02HKycfc
	 Jxgi8sg8c5noqbnz2tjB4sDXTgOcNYBt2kOj04M6wdsQw787tWlXlcQSiLZj++UHIueKN
	 Mz9wOBfyvUD4Z6D2HSeUAA0DjRcgoQXMuHTPU8oDIJGjTfZeXxmPZKEaFFQ6VBLVJl5DT
	 DaE83DHDvlXW0Th+BA41GJ3qK3G4mUseFPFDKywUbAk/UmP9wCmc8Tw3MQvJQ+hAtaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
	b=KdVPXHd/R33xx1sBFOthWTR92BZCa3hhoxaoI/JjNLgWlJ7yiRd1gE2zZ8KPhgumG+nl
	 8ZH3RHJx5I2/qyGuD7tIfVvkZPxhNkCaUpX274tE2yOAFN4rarwf7DXxt4RM2IVlJzjnL
	 luCItQ9t8vH5SaBE5UvxHMdEWyDiC7qEHZ3VdYn00zY4kgoZ0XhQEK6h+Fms/9R6Qqi4A
	 PmDm0dxeC4VGYCiPKmfgzErcuis86eujLg9KgNZlMQvSiXtsKX3DkwXBonwJ8pNeBG0m4
	 86wwNFTjAoPUcSjZUwWK91kz1ebMLwheEXnC16Rw/jTGd9GzltSTI1iD34XHsgwZBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWBh+iTM;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B46606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 04:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWBh+iTM
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1783409b3a.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 20:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223560; x=1797828360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
        b=yWBh+iTMtBmU6qtFrrK7DyAgS6rRHRBRepvAjDjyO/cUHnb31jojS5shjKCRQec99F
         Nm1Y0VxeXOHPZLJbrVKWwavwL1NeyH12wu6C0KkDChuuchprPmu/Rw+s0e0cnN99jsIt
         8BNApBNKjYs3WS5hnAPg0zgarBFh4mDfMBi7lPlz2EwKP90bSd/ns8NeQrQf1sxnrDUR
         uy3K54outf2uu2qKdphhwr4zZlIsXitIN1NZhWqXBofkd0Md4hyHrCdh8gS7s1ejgvq+
         D84xsMmAAY2+/rpTYwCV7fI4mFnTaUANfrpiTIVp5mNtDnKb9caqAm+HLTv+BwUhtFjT
         XkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223560; x=1797828360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+/OwQAQWEcENMN0gAG0cpl++/iBcVXGWVtvrIUXjr4=;
        b=uowc4vUJPl5/DsSKnJOnmh7DvKgt7DquJOv2GK/OuMthylVMSJU8L2B/KZvTDfE3NP
         WrhMyqajpzBApZBPg6ki4rOqUCFTNVsOUkozC1SvlSFcophX5HSXVkCVHGM4S7J7Grqf
         MOV5sLWenGNAMhOUa8ONojlMWUt6eegdMKcg1NRfaLSJWwTAvtgnmhgoEBQwh/yrF4bz
         u4kOWJZODIoYGxYlqh4eFaPJZfF2lKNspWghubuT+IzR+DDSB8kwS5GOpJiSCXWlvqti
         ym7ZZLNSLOFkFKtqNQ9xpNOs666ccz6K/1iZWT/bfVbW1Dt2U6hMeK55wPisW9g4gORs
         DDcw==
X-Forwarded-Encrypted: i=1; AL+hErFz6HAxJf3XGv/4LSzIU8fD4H6gDrqCGUr0bt2QbN30kZtMpliAnwrkm3h2Ike2lVvN/OQ/pZA6UJGXjEbB7u1aCKxj@vger.kernel.org
X-Gm-Message-State: AB4q+uHMiXmUjQVf2E4gETiL8Ub/e0ibWx1mk8T/c885eNLstKwgj9i+
	DEXd9c2Hb2QbL9oitChV8hGFgI42ejKPVgtFt/GAclVBF1+NLdsOOrnG
X-Gm-Gg: AZFdTZfiwxqBvexZK7KEQym1uGEVFW8K0XKVDmJlLHP/c2cVgTSlqI6rSmzyYgoMOcc
	Nm10JN/EmEn54IIyQ34jf1k5LmzCNM+jxTtQmC9Cq1tzLdNufM63cqRxXE6rvyxMAWtRfss0PoA
	gU2E/m5WJQyNdtqgd8Ghys2bBM/30noNNGd5x6o5Bm1vI4raoEpZN9NQHFa5egU4OAIMR7lZtli
	SFXgpvPe4wazdBh/ZQ2THfDxDJm5RkTA23ztFY2ZBagXVQnPQAWBDJLtnmkZBH8yJsKdHuQFcPz
	Qu/h5WjztEFh3cUcwHOh2l/CoPPC7Nn+gE31RXh5y7D7qyCiwpilQn9qObO4GEEkaaSJ23mDEay
	dxG/F5m3OErllr5HO3nhbpLGAQiMa+X9XwyXziC2IXkGzx+VCisafgqR8O2xxjbil4yp/ua2K1o
	EcN+ZqrQRNoO0RM6tOiN70kSvvvn4iHgojOpYjTRHg7xoxh7jYSM+zKOJX78ypNFOHXpCdavYgS
	xymHH0wcoSVKQLzs1hbdfYk17zGCeJOcm0FAAbNIg40889yz+TgUeOaO7BHE8k3qMOJ0yBwuAbr
	tDtxLmx5bk16ciuLfWlVIEBxhG2mK7QQJQiX6g+wQjkYHkS3gHFSeIKoJzVgSeNLoOVIKGrQ5Vk
	+l4L9gAzCkX473EgkIA==
X-Received: by 2002:a05:6a00:1885:b0:8e2:5619:fda3 with SMTP id d2e1a72fcca58-8e9ea5d81a3mr3696657b3a.26.1797223560474;
        Sun, 13 Dec 2026 20:46:00 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e53dsm2372190b3a.28.2026.12.13.20.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:45:59 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Gabriele <rocchiagabriele@proton.me>,
	Aditya Dash <mradityadash@gmail.com>,
	Antheas Kapenekakis <lkml@antheas.dev>
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Mon, 14 Dec 2026 10:15:40 +0530
Message-ID: <20261214044540.215275-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rong,

I'm working on read-only custom fan curve support for Legion/LOQ
machines. Your series overlaps with it, so I'd like your input before
sending mine.

My series is based on review-ilpo-next (98cb5733b225). It adds
lenovo-wmi-fan, bound to the Fan Method GUID
92549549-4BDE-4F06-AC04-CE8BF898DBAA. It only reads the curve:
temperatures from Fan Table Data (87FB2A6D-D802-48E7-9208-4576C5F5C8D8),
fan levels from Fan Method method 5 (Fan_Get_Table), and the active
thermal mode from GameZone method 55.

The series modifies wmi-capdata.[ch], wmi-gamezone.c, wmi-helpers.[ch],
lenovo-wmi-gamezone.rst and lenovo-wmi-other.rst, and adds wmi-fan.c
and lenovo-wmi-fan.rst, along with the build and maintainer files. It
doesn't touch wmi-other.c.

The overlap is with your patch 6/6. My driver exposes read-only
pwm1_auto_point*_pwm and tempN_auto_point*_temp on its own hwmon
device, while yours exposes pwm1 and pwm1_enable for the same fan
through lenovo_wmi_other.

This causes three issues: the curve points and their PWM controls end
up on different hwmon devices; your PWM scale (0-255 mapped to
fanX_min..fanX_max from Fan Test Data) isn't available to my driver
because Fan Test Data belongs to lenovo-wmi-other's aggregate, giving
the same fan two PWM scales; and in your manual mode, the curve is
inactive but a separate driver can't see that state.

Derek suggested putting curve support in lenovo-wmi-other:
https://lore.kernel.org/all/CAFqHKT=ozs1i1GwTwhh_A3DQauvn78cL8GHvJJGz+arRsZ=1Vg@mail.gmail.com/

I chose a separate driver because the Other Mode dumps I checked
expose no Fan_Get_Table method (newer ones handle at most 17, 18, 19
and 99; on older ones, id 5 is a different function). So something
needs to bind the Fan Method device either way. Antheas also suggested
a standalone driver:
https://lore.kernel.org/all/CAGwozwFNanrMj4TG1LuxQmRzVXfqc-3Veridf_Xy73DeOO8k8g@mail.gmail.com/

I see two options:

(a) Keep lenovo-wmi-fan standalone, with its own hwmon device and no
    pwm1_enable.

(b) Expose the curve as auto points on your lenovo_wmi_other pwm1.
    lenovo-wmi-fan would read method 5 and pass the levels to your
    driver through a notifier (like the thermal-mode path) or a
    component. Fan Table Data would join your aggregate too.

I'm fine with either. If you prefer (b), should I wait for your series
to land and base mine on it?

The work builds on Aditya's RFC:
https://lore.kernel.org/all/20260821214728.87773-1-mradityadash@gmail.com/

Aditya's family survey:
https://lore.kernel.org/all/53842308-7AA5-4885-94D9-527F6140CA6C@gmail.com/

Rodrigo's method 6 capture on a LOQ 15IAX9:
https://lore.kernel.org/all/DS0PR18MB5477DEB7537E814909B41586DBB22@DS0PR18MB5477.namprd18.prod.outlook.com/

Your RFC reviews:
https://lore.kernel.org/all/f0a05df88c4e0ea2f9b7680b24a94c227e5375e1.camel@rong.moe/
https://lore.kernel.org/all/3dca1e1efa285d8644b8ac681a5fb41742ce06a6.camel@rong.moe/

Vladyslav's series:
https://lore.kernel.org/all/20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com/

Thanks,
Punnay
