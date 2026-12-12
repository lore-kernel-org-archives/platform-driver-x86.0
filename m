Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081842;
	b=XUW1BOWktIZnEdhW+56+OV7CynGa8ZST6F3oNkIWLAvIRZbKGqj6VPnbDgSaa1h+K3sq
	 sBtsRuP957NJp1bu35kdsbPlfauhs+SUym03MLjlGbwbFisR+lNen58YsGFZita9T0Np6
	 AgpyN7xkTx+etU2bkhekuM0uCSMn8qK71Dr9QHYCH2JfLAwfPQjTcxpJ8HXQ8wzT3X5gd
	 OjFMgi/g9BfKDDBim37Q0N5KLGur+3o3me/V2U/7O/NhU+/mV/FlE3QrOsCUZpLMje0t6
	 iYoO+cwQZ8UPKJ74eNai+E2i2BuhHHuXg3zm9lWE94MkQhqZufz1dnAcaVUh1e6r/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
	b=hMMLiZd2Ryy9pxuQfm5Sh59cwdD+5ChWO6GRYJGyZGdpe1oAqAsECmVZQ6cLn5lDfwz/
	 LIH6XgAKiXoAiYd40Ifl/GCSQgwvgmB6ZGjPvwMn66Lo22t/zls3lut8rbK/oZ98CYjDI
	 gGHgr3QwdC6XiucNxhQz0/VbIJTrIHmR1y9vuX4QOTRiduTedyOQByGA9a3qyPn5zWaAS
	 SY8YpBDz0GU16y7TDVa5TRtBehzAYCe6u8soMe8yd6/11zvS+21dCicVBx/O7GQgEFmCB
	 NxgurSGKbHnFKIkLJfskKB1wRX/FQg59eq1pJCsf62nzfnMk4LRaZ4KZYsNFKuSbEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ED7606A339
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3ED7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so850799b3a.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 05:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081841; x=1797686641; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=NLbFIqWIjQ8xaXZ5FtbP3hwnW2rbMGdhQgeiV1Im/Jz5VYyXYWWTl+HwFHVrcwZP1H
         vPqRMjxmm+rAfXmLAfK9igVtPHJkvMN8vQ7giKoXIgv23Q2kJFlg+28WQDtb4H+FEH+V
         lB8ty1UTYmxy23y4tEH5QINQrzeEzz1omSdCrOfVciayXN0O2t6ix7zyIf5jklGM7ogr
         StNh5fr6mqlZ4+wa3CaqZoxjF3LRUNx9DI4MHE5g+K2W/3jUm3hc2SqcKitgsHmQ2Pv+
         cLLQf/GqRysI1ZdAQhKAtQ59fGUg0WgDfbeLtV0l477LNiehy5WFpVdiO4k8waNhpJ7Z
         w94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081841; x=1797686641;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=pmGu4UQAtFuND4zqQASaeBs1nWPLi02ZPC70H1NZKoihOpIHacXFAOHhOAF+CsrpJp
         yy/sEQrg+iD0JYBQ2JElFgCg6SfoMy2C+RLc5uOzA2r8lDq7Tnm/ZCL5w2ofjla7KQ01
         Jitd1/YDoKX8xUAijjCxzc1NuuY1/9Ayv58/PZ0QrsLQAXMd1iMLQbNCY0CRjHLyPrQn
         mK3JMuvE3Cde5dd0EQXRV3UDok5IArLjKiVQffdoEv3OdIpiHFTOW5vGr34xvjGOSE3A
         plp66d6/uEHv4NRsjKI1w45TlUCLTujSh1p3kMISq8xJxw2dNxl7ur8IlDAXnhrsqgP+
         BEYw==
X-Forwarded-Encrypted: i=1; AL+hErHccvpUpoRHhEtDbJk6OOkeHS+Uole8QlZvCkUkpKdaSpM++El+37cSHslVHuvI+yZtSbFkUqudBs6EPK6BqDrHQ5D4@vger.kernel.org
X-Gm-Message-State: AB4q+uHPx+3mqDaGD9I+qf3lBcd4f2dRI8WrAEw6jGeyRwnL2gxPO+EB
	2cHjE75ssnby2MNdK0pT1PQrJuxWKYf9gOKsWOIpxw5lyBVSLBORc7fadFPt1rB2
X-Gm-Gg: AZFdTZdLvedICXwlyPQs4kHFWpG2bNBkBYexA2t+yn720ZH2kgSCBq+EXdexHjXTGZ5
	ppBeRrQy2yK47RjDGH6+DAHZEBISaMVQ7o0d/L7d1+J8/pg9THh7VYS+yKtVCTMbLpNIn6EO5i1
	aFMDNy5by7AwkZDl/kOYVkB5zK43BoW5oie1AkjtmK0IJLUmv13mXEaeYTswYuK6C8n868oc8Aq
	J3Vfbi1zAvtJEouJlkklcFNRgS2h4X5vlhsH2zSVv1V4gfiOVN8wSg2AU7f+ySA6z3sO3pe52W+
	6DTPw+pu9Wo+VEeG8TumRJg9YhnzKFyrlR3c0JQ6tJy3FgBscVv6hU8ZJaC8hxxv+Gi7dUiir0G
	TbIg42hpw+C/jR9shWGZ3wIuSrMtTcDoDWm0l6B/7Fh6/vlqqVuc2nO0jSJMc6LSup7N+yQ+GMt
	SlWv9IxpgeAkntBroBbEwDc0bqdh3D2+cGcE5rgodLLDvVE2NllksHwSpzwPURG2IykL9gUz5H5
	thE5yObsxvbWZOz0BYFVgzY9QQEDAPH6RJqn96PpF+MT8CEWXdR5Cd0KuwAMRLRn9JAX7LqIR80
	ZuWONqxZ/Qrh/BuZ2kFiYJgD1n1NAeC3gCcenp9HsYg/BGLkvSAMbAhNuNu+V4tonE3Rh5oNgKk
	tiz0BrO5lE9+6uXcozciJagqyAnGNksjGUmOWfhWE8ekLuYAhjPWHWnRg
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr698302b3a.58.1797081841298;
        Sat, 12 Dec 2026 05:24:01 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:24:00 -0800 (PST)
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
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB
 events per connector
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
In-Reply-To: <20261205002923.1370-4-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-4-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174101.96393.7071592579081158475.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:23 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 22ffc13c49df..6a9d50c1c11f 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -329,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> [ ... skip 69 lines ... ]
> - * USB event is necessary for enabling altmode, the event should follow
> - * UCSI event, if not after timeout(this notify may be disabled somehow),
> - * then force to enable altmode.
> - */
> -static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
> +static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec, unsigned int num)

You removed the note. Please add another short note for why we need
a fallback.

> [ ... skip 10 lines ... ]
> -		gaokun_ucsi_usb_notify_ind(uec, idx);
> -	}
> +	guard(mutex)(&uec->usb_lock);
> +	port = &uec->ports[num - 1];
> +	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
> +	port->usb_fallback_pending = true;

If the port is already in queue, should we refresh/stack the ddl for
the same port? We need one usb event only, then the fallback is
retired.

A little explaination:
We need to enable PAN notifications, as in
pmic_glink_altmode_enable_worker(). A single USB event confirms they
are enabled, so the fallback is no longer needed. The default pin
assignment works for ordinary USB devices, but notifications tell us
when to configure the mux (the QMP combo PHY). The EC appears to
enable notifications at boot, but the DSDT exposes no enable sequence.

-- 
Best wishes,
Pengyu

