Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613351;
	b=IL2bg7TwuUzqHtSvc6SuONbRUX6fHxbpKfdnXxa0F79SvVwqwpkscR6q7j3Cj4JjhheV
	 W/9jruOz4nrOTzZg7KU6a9zQiflKTIVMTrKylHT+CEVODaKpfIHd6C8Z98LVmUQZmw9r3
	 bznmUTldVB01XQScpBlWH3kkLbPwCgOy2qqmrS0RrftE/K11XkrzfqeAbDPCyGjmQ2FvE
	 +va/yZUcaL5QDNFANZ8UcBqAGAB+IynKburXUFH4Bw/dI+PeiN4pFUGEBZnR+gk6B2liw
	 c19SsmR9xK+3LE0R3Qye1ZUkC51oBiu4MiMPFfv0Wa5coEB/MErWGErkt5s74KaTQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i4s7arDMmZ2PvT4U0CAg93KePnC7kXVp++LbklPYOtY=;
	b=1Vk4t3XM5u6XfUe+YQI6D8rkd6eDPphYwmhlhSm1yN9i2pSf9xJcBUDMCua0pUT47ziD
	 a6FRWQsjGZ1OxteIAS5fsePI7Ckj9tGceriHNylO5LB1tNa1vWsyBq+HxhIPHgYHNZKAj
	 dycIQXyplvMzob59JpHTzAJ1WYrgVgUXkdzIcHkI9MQRH4D8ZABHXg5xwgcSUNG5/P9Ic
	 dbzmSao7VpnzbW9fdSO8I/aq/+fcj5JRZeiLDfIyXC7ObFo/LMzYAf9fLSWOgGw68F0E9
	 y39HLa2663LY2kKtrRxTugk2r2fJHwf2Sc3u4ICTMqAIPAW/+2ur/C6GB2n94lsX0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1na74Jx;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A083606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 03:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A083606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1na74Jx
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so176294a12.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 19:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613350; x=1797218150; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4s7arDMmZ2PvT4U0CAg93KePnC7kXVp++LbklPYOtY=;
        b=D1na74Jxqay0Evggkuoi6XUQwcdxMGSxoUis6v0ByDlhyz+5kUSZ6MOAQjKCGkwWtO
         +b+bnLph2l6YkSxhASNXAu+Hd0H7DiBRr9AqV3ebXJmkxrt7d+Y6yAHYl27fXsK2XPjl
         tQWrwq8+g7RF4FD2xPkoyw9izKNrWVYkBaZGjvr0iLkWMZAz/4OJjLdGQ9wLuTK0rBHY
         BlQ1JjHFvEn1KhfQnWaCuDjINiUbVgnsDgilu9FYwSeMJRyPnScsjnAea0+HPjRI9uKo
         uh7YsV8c4yhqxsmXEogKQP5E0YhwOdyZUcjT7PnVi4MQHVP102/4e2Z0UdpS+GS9mWUC
         mrvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613350; x=1797218150;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4s7arDMmZ2PvT4U0CAg93KePnC7kXVp++LbklPYOtY=;
        b=Jiis7oVFOXEnTk+7N3JtwnCP6iLsVXMLtWoGEuZLY+/cCKBLRet2nwJ9Qcrdu3P6dJ
         SrOe/rRnLqtDP/N5Sz3wTPSlR1CA9Y3XLkzY+H5AsA9ruOufnUxbdcdRPsQlFIhEK/mK
         MDceo6L65kFTjIVs2yayf8wOd6JzdsvrBN+MhDuu3pVqtHb6+XI62xzB8aB3pgqrLycF
         aVC4vw5afFgUmhsbRF2zTvA50aiCxyBMRzB9AfqcI3CUbVD/2nSVWAqWIetGmBaWzGLu
         kSHl6+GD4k1PaZL6yzNBxCs+8BoTNmsnZEshDu3Y+FLsXLU5J/USpOPAqWvAY6SFKXY/
         VZzA==
X-Forwarded-Encrypted: i=1; AL+hErFAhr701ImK/HCC0S1H3ij14taB+z/yDRy1asR4D/XVuumQFFYWR3Z/Y04lFoEBzGYS5UW8hxXXOnFa5qeiDDOzKwb0@vger.kernel.org
X-Gm-Message-State: AB4q+uHntXK0fCx9Ilu5gHrMIOkv5YiV+/lakxjOkZQv6aUm/BqOboNl
	h3SDoiRcs1aLpIsFmPtS2eW3M4M1TWJX2RHDKUohFuIMZr8YvvSZLUbF
X-Gm-Gg: AZFdTZdkO79sdlt8gLt5d6HOZuf3mwgDjj58AhNKb21cjI5IGIljc8Lv+R62hmzPeMe
	ckyeXY1LZeD7BUtcDgw+uvkU515I2UWAYlszFWkLXnrdAQU5x92i7QXpxo/zh4y5zccEnsznSpQ
	dXpgi2j1fFbV4hFLjiwY9jKSJZXhvWhiIWYleWF9yHgG6fumevzDQg6LaiAG8i8jUqaxuQXN6x7
	fSjzT6rCf7rCdmLBqkgAvmAFDl41RlREQBRVJ0DIEMYrsFbEz9PoYgjmo0bhUJhm6+yZ0F8TkMp
	n8ZJNQtxzXNUxzrkOEMU6mWQUkvyi5wdzru6NfC1XTOv2Wq4qHQ5UQ5ZrLUBEqwYjSQEmWuoJos
	rl9Z4SZjls7m44qu3ChKx/1uR8JpWbmO83+u+qlVmf4gQUVLdbsqcYP49q+olGcxuoy3mNCvSeL
	E4X1OjSAYUbzA+00aZtI0gVreRHrdPyTavxTrzoPJA5U3hzI89eUSdzKyqriNKoll8T0ujX9Byd
	0GKxyjdNC8CvVEvysYjJ8QyqwYALIybyu78bqEiUkBNstBUMQFbbIuV8FcsQCpKs17IjRkWjSoN
	mxE3/OmE3F7TgfyTrQDdHnmv9hscugQK/Za8Jul+aw==
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr8741942a91.27.1796613350177;
        Sun, 06 Dec 2026 19:15:50 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm20102845a91.9.2026.12.06.19.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:15:49 -0800 (PST)
Date: Mon, 7 Dec 2026 11:15:47 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/4] platform/x86: bitland-mifs-wmi: Allow skipping
 profile restoration on resume
Message-ID: <axYj9CeGhEVWkGy8@qby-laptop>
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
 <8e70ca3d-213c-4dc8-9f93-79246ca0c760@gmail.com>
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
Content-Disposition: attachment
In-Reply-To: <8e70ca3d-213c-4dc8-9f93-79246ca0c760@gmail.com>

On 26/12/06 02:35PM, Bozhen Peng wrote:
> I found that HPT firmware handles the profile across s2idle: it keeps
> performance on AC and selects balanced if I unplug the charger during
> sleep. I observed both cases with the resume profile writes disabled.
> 
> Add a quirk to let such models keep the firmware-selected profile.
> Existing models continue to restore the saved profile.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index a0665b6b224725f9400b7c2847f33dcf564b78da..1ba7375ae025261122797ca87b4a71ee0d4d5fa1 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -120,6 +120,7 @@ struct bitland_mifs_quirks {
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> +	bool skip_profile_restore; /* Firmware handles the profile on resume */
>  };
>  
>  static const struct bitland_profile_entry default_profile_entries[] = {
> @@ -588,8 +589,9 @@ static int bitland_mifs_wmi_resume(struct device *dev)
>  	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
>  	int ret;
>  
> -	/* Skip event device, or nothing was saved on suspend */
> -	if (!data->pp_dev || !data->profile_saved)
> +	/* Skip event device, firmware-managed profiles, or missing saved state */
> +	if (!data->pp_dev || data->quirks->skip_profile_restore ||
> +	    !data->profile_saved)
>  		return 0;
>  
>  	ret = laptop_profile_set(dev, data->saved_profile);
I think we can drop the pm ops entirely.
On my device it still memorizes the profile after resume (I removed the
pm ops in the custom kernel)

The behavior should be verified on the redmi devices before we do this refactor.
