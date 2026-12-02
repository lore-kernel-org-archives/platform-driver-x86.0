Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190007;
	b=Yn6puaqvl4vrEa9nyKsCIklYUlIrB1wLgMpQYkYicqnvEYo9AtrQT3Vq181VNwtlpYZ0
	 vQ242dbd5Mn9TrKBUMkUdHclYFHgUvwweUx1oFPbIIRxx7O/qygkAJXurnaTrXQ8DUcc4
	 wtlicdKQ5mqbXbzO5c8nuEiLIwWzVXpCZgTrYqQVqTZYT7DhEBJ9RAcgEAlnbdkJkHYdX
	 +u1HRY/JSEDMehrFePS60g/VNqbqN9FPQB4LCTKsQO6rTgSth9mDrlxITgjnXsDLX7aAt
	 mTcS2CJgobsinRXICJ1TQygvm8qAersi/pBa9CaYtadU/AqBbLIHdsbx1rOXqBOJuug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=57ZmyIBzLaxBwtNTjCVdlr9LMDRylIUgOeISCwBvv2k=;
	b=q8GOd/3IHNVzO1m8iArklb6GVX94n8jpquDO2cPM0hxND9p2ZJMDp2zgNXCFAmDlm7it
	 LvVoVCFL4qzhsGycG3rgQisK6vO2Vr/J0OvBQgNrw0mpDuJYbeOZGWhhFBmaWFa0HetUC
	 IJzaYpL5iZ6doSJIPysKRnv0hY1S5NWrjRpGhlPu0FKT098THq/r2LXNlKs26JUIUbERJ
	 47JsCOl3nDmy5mBXREIKuIwTgn3zgQbt0uQLe05MM9weJvOJ26PeMrmyDMeBZEj8P+VTf
	 922dJh7t4I+KxEezMcbzWYWhzyid5/1ScfnHoc82LXhdoJlLeE7LamMpd5KB9cu8shw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLigxP9q;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BC9606A322
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 05:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLigxP9q
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2611437c88.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 21:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796190006; x=1796794806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=57ZmyIBzLaxBwtNTjCVdlr9LMDRylIUgOeISCwBvv2k=;
        b=cLigxP9qI+f31HHOpW4yxP6wcdexn/4XwtY5qOBSH/XuRTpbur+6UVXJgcCa/oJ3tz
         BbzOqyDTf1Cs1t/K33wgwJ6hcBEO17Uq8A5JwjqfNAgqX/+2bg3U8SKDFWJ70qrFAviy
         aUKZywzPxrP1EV0ZXyl2aPHAhEQYQWHgUcB3KsUXPnPaUGdMYhJ/Jdx9vk5iUYpc2fBn
         hKza8IxwIxcQNEk4zIDkZUaLsnYGc8lzQM+k1gHMEkvsPbt2onNRMV0Q38ZODwPP3D8M
         23E+MPFI4d6Jh4+y9nuCxFCBubAUWvzr28HABeJVi03kZvhvAqdtigGDjvcEl4Q0jfcN
         85Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190006; x=1796794806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57ZmyIBzLaxBwtNTjCVdlr9LMDRylIUgOeISCwBvv2k=;
        b=RisF6LV7lUkeHNRbEbCTzwXUKw5a8xvNvow8JY4vvDgmkbY5rPWs3M/qNU3ax7FLCY
         S6XptNAwsGADxQwbG+9PBKnOop1cYRxHlWZxFoatgBmFo+mRJ58Clws5kYwT9Ehh2wGc
         j5/p7GpvXX3ItJdCK6xTIjnyDBUIIhPtOYVYHkXq8Hyl9xMPQO512IdaDA9otfXf97d+
         vK+nA0QEboErOtJCebZ/aoHkRY7/D1NCz0hnHaoFniOx5GsEirle7vfGHw76rvlKz9Y/
         jS7+/GUhqvEAWnv5g1JVft21SriXI+osLY+pArbwGV0MJYPYRgsj+5RFLAoO8uJ/5+Kx
         Lc9Q==
X-Forwarded-Encrypted: i=1; AL+hErGdqyNhOCyjUHBG1owiQlHvPNz//OHZA2Gqz/AS+frYYs/HzDuXQG0i9bdpYvTFxJ8b7F99gUXfEzkaqGJAUYmSigkN@vger.kernel.org
X-Gm-Message-State: APuU4Z9GDCSBbk6sxnTRtTAEyMQOBe3Wkh14UeHPYS0nX9lSZXtFfCAZ
	5affpPcw7AfSVMMYP8m/XJVorjklQS6Z0OsI2uBrJkZZRxicZFePh7Z0tH3AhvtH
X-Gm-Gg: AZFdTZd6ejaISOcRlkHGeZ9mPk/mhtB42lbyE1OFwRptDvdwXNQqbQ/wTilIU+j4CNh
	dXV058duGIO8aXYY0aFPgDGQtT/ABK1v5yn8GFz+aeW6f+HQsQp8B0dLXJ4kYgYXCuztC80xG73
	0X4VV4Ub7wnURU64KT8qx+XqiFmmwWbeoVwaZDnJNQVd3zwww8pqjgotPVdZA/KobLwWoGzXQ9D
	+woZ0dhfgtRleg2he3x0b8hYITvxbgwX0CK4EBK7GjQGU+G3+D4+yvacifM3T8EG3WNt8ttiuwR
	2ckbwkAB6aZIUlw4bqZGg6spqzaGQ11l9sGB2BbzRBEBHE1ffXjbi2utVsma0YjwjfCnJGyaMjm
	olmXwTmWph5Zle+ESZR0nDmyfl+yXvSrqdlrU8RZSBT9Wmr8so9KlvWhERrjROp/7DMZtgXofBW
	U+Ux1DKouUWEIpshXt28Y9PxSabR1uDb1xYjM+DN0wJhZ2uLNbfvXmgNOEm5bzW4E5v68czSWxP
	m9DATtMNyRbnuWy7cf3iWq8N5FoStjH1MK+dWIYyb054Lixw/NdUJUywofUTgQivIxrHIdddUv4
	yIJuvHwxm0nIxVp7RXS91hn4uQ6/LPy06yZnd+F1sRQy56s/yA==
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr36847692c88.5.1796190005605;
        Tue, 01 Dec 2026 21:40:05 -0800 (PST)
Received: from localhost ([2408:8210:2436:950:d967:5f76:cd5a:951d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm111719964c88.5.2026.12.01.21.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:40:05 -0800 (PST)
Date: Wed, 2 Dec 2026 13:40:00 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] platform/x86: bitland-mifs-wmi: Add a quirk to
 hide extra controls
Message-ID: <aw-usStS7hBv8Hub@qby-laptop>
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
 <e4264510-501c-4d27-a60a-f37b5e23f3d7@gmail.com>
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
In-Reply-To: <e4264510-501c-4d27-a60a-f37b5e23f3d7@gmail.com>

On 26/12/01 08:03PM, Bozhen Peng wrote:
> The WUJIE15 PRO HPT does not support the GPU mode, keyboard RGB mode
> or fan-boost controls. Add a quirk to hide their sysfs attributes.
> Existing models keep the same attributes and permissions.
> 
> No functional change intended.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 43f709714edac3d731378349f9fb5cbf6b1fc09b..9fa77e667a1a8ec7e152555fd47a56711e484095 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -108,6 +108,7 @@ struct bitland_mifs_quirks {
>  	int (*check_performance_capability)(void);
>  	const struct bitland_hwmon_config *hwmon;
>  
> +	bool disable_extra_controls;

I'd suggest adding bitflags like the uniwill driver.
Then we can control what sysfs attrs to enable with the bitflag.

>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
>  };
