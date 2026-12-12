Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081829;
	b=UUUh0me6KtAoU2+dq39yNukbTNeyW7itZDggvORoHBA57p57liPbpdsnOaZtRfk/jA31
	 oD4bjjn5DwAuMb4N1Y0AWkI9ldZCs7MUVz9Atfpi9bowJ2f6ySKdZ6I4ZZzSb2yQslXG/
	 bZCF6sPhQF9gyL62rZjLS6dUDZRtHag9wR0DKD2lV+YPasGe1esABq38HClVpiH6Spjgj
	 vSG4eRybvEktcG3iDSL3LvhMlZ5Q39DTdBdiXkHpv+qCvnke8C5xrtCjS+UotK5lovjr/
	 nLjg4HynWz3MwVmBMrky/QefwVukh5XUJjWKriG4UsgiQDjA8BldwHeePMfhVdbrBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
	b=NNsW6Bj+MdwL6kyv/W7+DxwPRC5DhkQxKWG3qPjamEJGIDyRZOi0TsMZE12vRuIgHN0y
	 oV6MMDuWWnyqGABvJDvZkQC8Yg9E299a2yUzeIzqvtgCtjh7DzYnDTDB0+LUXjaIsj37G
	 HAcxXP5rcmj72UciAUqjpf7bl/P44z02oJrVojt0G04Kux1KEf7zb95RZGbbX6tenXmi9
	 TiImQNCS3HsktCSM6ifJBAgmd/6suICcFE7eBvui9glzq4WVKKN5j2799yf9PKE5C4hI3
	 XsI8QfaFfO92PA4bOwFphbFnrfoEYczIiYGU4sch+kpBiJEnPRV1pgnRhOy1Qs4ha2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D62606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1421500a12.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 05:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081828; x=1797686628; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=Aqp5HTxk8SWacp2GFpbuIq+rz53N+aS9I333Bmp1nQ7SHqxhMhwvjcqrE4LtJV+Da7
         pEt8y9hySv7QcxVYINRYSzCqU3GT6vNg3/h3ODj4p6UcMf76gS4p4tjx7Cng4DOnw/8R
         R1cUxKO61KCjfWtgsSsa8xEdqLhmbAMGdZ+TPV2Pf+UHgMmvFnE6a72Ryn9D0QnyFK0e
         2Ozy9WnZ37GFL6JwPoY1uB8JSBvyS4zbal0/GsKDVr+upNie5iFX7hatlbNZf+wTWUot
         KttdtJ0Bd252aEbR7jngatuKLVK+/kbjTJ0n4fexg6Hz4WfYKXARY06e1MDKzBO4HpXe
         IOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081828; x=1797686628;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=JngcwSrBYPf1mSgIGrmS5e6Ph7v5n1Kma6KGPawgSzY/bE7WAxficNzPFEzN8iLJ6b
         d5vuNPihcXHQJ15OYC6EeZauvwQWPeEmacL3Y4AaL8C8+Yv4iDLvWYagcvIo2iJxg0aX
         sGlBwTSZ3d5FqN4/dU32FXptflYQkoWfSNXbaf/GbxDwTP8HUBt8lHP6U+NHh8k4eFBC
         achMHNlgSovlRQNGZ0HPK5bY9lPC4uoQf4dm/8vzkp3/1vLuT9f9QG2I2mBqhQrXOCDk
         6vRdzIT6nYMv3Zct6eOL6bna78H8F0uw7EaqRiQWSwV/S8SdXGO6X2Qw++AUckiG8kPU
         P6jA==
X-Forwarded-Encrypted: i=1; AL+hErGL30kKiDt59XaTx6yxMXMgkpvkLQvZzIS78iaG9GtJB1zcG5GN2kdBoZ+PDI4TVYJSjPJisZfbbutbUEg7UTHEibfD@vger.kernel.org
X-Gm-Message-State: AB4q+uExk6hQVBury7Ra7xTbFW2GC4VWDhJadTP0+DkZjtuINq56QkG5
	JeaZDfTOrn0LO/8SXbOUDcmCV8vVcb+vxTlWZZWUWeLnF5lsKXdVFPTo
X-Gm-Gg: AZFdTZfW/GvQECmN0QA4JFKRB+jJGGG6WklOfdcZIZVbNK621ur7OQ0G2Scwa9ZX4WL
	dyQJfpkSVfLOmSNKxvVs4FPDrN/0QcVjir3Pd6apTCG5TZGv3Kfer5tSRJwx8kA5IWXvZjE0VXU
	HKvLo1k0Y0G7ZHRaX1fAC2Xw5zpJusVeJTaSoJxHw2JYP5yJJLZw7UaGUc0fMuqqRvxA+JJl+F9
	5FsMzfu9nNAnABN8G85Ti7tq5qQ0lkBeJO46gZha9IFz+GIk5zj23AkCY9W7chZJid2SC1YIU4I
	j0DIAGM6dE9srkufBF5FWbNyWNjQzV03Ed5m4FhQVNq44pISUaMPr/KyFtCmJErpInibHbSWzH3
	uaTOQ2I7R64MgB5TE7121bZqUp+NlwrFgnxdZtdIKV+RVMdhZQ9onP3OP20uu3dh7epIPGXqsAF
	35rzZ48nYcL3USIHrdkgjv5JDNa7YIv4xB7NudD0YBdzQwEYNjkMyk+pKQTD4pD6lvVgqrUBrPV
	t8XFU4AfZp4h4AcazCnvEVwsXq2ZsM4nz5UIYIlSUjLOHlUmTWrI+EB39dE24DdJch2N8j/VEAp
	4rmHzLNMlearEQ1m/2ykMNtsELSYt+QZ+SKLFS1Cx+XLbd8vMH5w6iogoCHAOUNbHZJmF15FHqL
	3JUDMwdUPf+Q1XrXsD56m/o8Ve2jytwgCo04=
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr645260a91.4.1797081828060;
        Sat, 12 Dec 2026 05:23:48 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:47 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates
 before acknowledging them
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-3-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-3-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174100.96393.11764144456235713079.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:22 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 8b322ec4a6b4..22ffc13c49df 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -274,7 +277,7 @@ static void gaokun_ucsi_port_update(struct gaokun_ucsi_port *port,
>  }
>  
>  /* Return a one-based connector number, zero for an empty mask, or an errno. */
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {

expected what? If I understand correctly, refresh specific port(idx)
or selected port(idx) makes more sense. We can talk, if I
misunderstood.

BTW, in the past, we used idx as possible, but we mixed num and idx
cross the file now, can we unify it?

> @@ -336,9 +338,9 @@ static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  		return;
>  	}
>  
> -	num = gaokun_ucsi_refresh(uec);
> -	if (!num)
> -		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +	num = gaokun_ucsi_refresh(uec, expected);
> +	if (!num && expected == GAOKUN_UCSI_ANY_PORT)

As I said before, I hardly remember the hardware behavior. Is there
a way we can observe the usb event with null updt bit?

-- 
Best wishes,
Pengyu

