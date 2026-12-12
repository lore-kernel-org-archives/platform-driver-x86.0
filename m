Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081817;
	b=GCvKpkks7ueVx4U+BKzLWGYph/e3bM7NBoSOKYkhqKCR+bNuDh0MHhK4T8XaZo5l78at
	 wrShN/+UP2OsVFVHbb/sjh/uzzZpIu5URCE6jIc/8CrU4zJ8juKTrJSXyhIB+lbsq+TNN
	 HGwFEedArVzqwdZpctQM12Q/V0rtXY7fa4gxTHllH05fjOGn/9ZAkVcR6HMmSOF2BnStf
	 7JyBO1ZKS8e7BJAJlM9JObIBPSFrI9Z0KwC6TeJfDxuNocclBPmb8ME499D13LU6L5rb9
	 1rfUaSLr5IBi8il3QNTs/AOuISU3JuGTxYRdXcB7kw7Y5xU4pI8kpGnaDXEIZBfgvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
	b=UkxOdoce0bmBBAK/rysvqLKXgucijRXILva9RClPhCJNZh5ieWEXRrWqf6aHJCyyj5DX
	 Ge8yYBkT9wWm9xuOLR5thK35zpzCdRfNIpdiuLJoFcpGGdvCV8c9lHOhu4FVLsGx94Hq4
	 TD3EtxZ/PbHDqhg8UsRL84iKXEkIf4OQ7CR0PKmaj0PhvSoG70TLd7E+V8l7RxfnPPU+k
	 FP/SFi0nO1lqM5b3RDh0Eqctdi8Tm3MExXU9JWc5YWFfo1L3rGVunO5Uxof0/mqKIjvaP
	 k76DMe1umLdX02OOCg5v26GNEAcBwhivLeZZdPs5E7eJXLnjmIegSagQInq1s50o8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE34606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so811271a91.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 05:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081816; x=1797686616; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=sl5EEOhcuW1w42v418oE6oXAH76mcuGOeS0eO2YejxW+s2Go4wUVMlb0H8G8S2rjhI
         3eSYf4UjtIXIto3OPiupkkB6UaS4ON+iomDDA5zokngOmfPG3Qwm3CCWLKL7iE7i1qqX
         ECML0aVPvoKC3zQh8kjfm2U+hKJAGt2tNAjGTSV/wVvY9RkGVCurCArphdVK1BkSp21x
         lgNRdAJjPA6B18z45JY6cdMfDEaf13nkSs03Mb/UuayC3XrEpWlQ+igyqxnssfM9jTjR
         CagJ5ud4mrDiiidHvdIunVVcyvSFHhvMzrESotlMKoTlPCgmxaEvt6TY2riZ3DCaOYpU
         vr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081816; x=1797686616;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=haL8RwJ6LxiiXvaSKYxNoz0QRl1OfqskUlQLy6UW7Y1mU5qJMmKAZoaNyLR0EqmpnP
         KlGTjaJOM6sziM0Nw8Uw39Caxd0xO9eB5HmStpi3OyVSPwKrzL5VO0z2uvkBDvorkusN
         J58JvPlkPyL8P4RyIuBN8Gf7vNutijA7Yj3k5AfwICsY40OSgxepcpyLA4D8X73/2s4Q
         ZoMYg6Q464izNQQDyxTljjkIQETsy+YGTXr5oTiU6RkNRGiZmnT2vAml1LvW1pvWriuM
         R1W9N3sHP6Hbpo36a0x4YsSGpj4zVPqHVhWqmcQhWfZwa/Iz1G1jZrvzdAKZ+S2iT0Gd
         4RwA==
X-Forwarded-Encrypted: i=1; AL+hErExgqZbQPzcwrt4FtB5sf87/71pbigQUELy+mV6MHei4gNL/DRKUHiP5G5wxFBisePp2ZLXc2sAv9GXHikx2fvwyzdh@vger.kernel.org
X-Gm-Message-State: AB4q+uGT70guL0P9pd3AU2Px1EN+rhU5FGMdskFwO0g8DXp5W3/8rSE6
	FleMWnl55tS33BPvC6qUEOZIa5fC9D6b3Hqc+x4xlh3gzNGgUxvAP1IL
X-Gm-Gg: AZFdTZcCBmRqMiIZXVl2hFWnblEOjmq11qc91EnPBCRV28OExKruc78eKSpcPxTCknu
	Ehaxoklkr5TOqbn1GmzdiOjEnP48d28X4vVlnOw6u9z1x94xsLhZyatCdarXSffzkfFfT2rsHq3
	nqrwW3aCzprcleXoDjDHMpMFRzSV1aXLbLpsSckGF1ROculs+SRnx3e2Pw6YSqJW3nRuGagL8ZZ
	w5hf5rngtzrIIWdvgZaL+V+9NK04TcYZCb/IKaDfxNAkq2ULKT7HPSPZU/78pSy5FrxL9RUMqH0
	FYXISjz8hEHuFwLkJutxhuuVUMinhwKJfxgvUUGZvjZxaL96jY2HbcmWNEJCMegxi2xc9a/5k7x
	d4I7rrjNdU5MtBnAgyhwcBenwgsa6s5CfWkSUFPcegryzM/3rL8mWZsDdf5olt8pgqg5QHKcbGI
	MbPo6uyLS65elCdUbsHxKp5waaRG2qKgMqCClFge7aEDnnk3mUXvB7EzJhl5cymdJ5nil1nlzhW
	3t0yiAzlPUHSeA7NbXcS1RLVUVf0aDN5t+gOFu9FcWsG9DWODe3YvDyvjWNdu3eDQiEOdte0O1o
	/+vDCR9SMn8IyxEZxmcIAKFFXHAEVcqKHNnUXlQKDtU7n4D1fZrgbkWjFdWY9yNzSDrUcP463La
	zydu079YUo5nIsst8RLDL+8goq95nHpwKNsk=
X-Received: by 2002:a17:90b:2648:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b8e0696f46mr1375222a91.26.1797081816148;
        Sat, 12 Dec 2026 05:23:36 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:35 -0800 (PST)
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
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector
 numbers from refresh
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
In-Reply-To: <20261205002923.1370-2-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-2-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:20 +0800
Message-Id: <179708174099.96393.9216386841992281434.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:21 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab95c2..8b322ec4a6b4 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -326,18 +329,18 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  
>  static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  {
> -	int idx;
> +	int num;
>  

Please use port_num. Then

Reviewed-by: Pengyu Luo <mitltlatltl@gmail.com>

-- 
Best wishes,
Pengyu

