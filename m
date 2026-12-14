Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220364;
	b=0ZYVet0bS/DEEO/I6Gklcj/c/Mhk6YnMMBrCrxaZJvSyyvh2rxGv3aePyDh2I+I3f6eT
	 GwHbJnZJyzcynKJX9EdKI8u3vN1sFb4UoK41xTotlsUlPvUSHe20tZ6W79+N9nOr15eL/
	 kchfhdZu6JqY92aiOOO6cJ1kHE5pAXe0H/V9S6BzDnu1FEH3jfu97cMUOLn7IPBxTjARq
	 o1SSGgwWV3aedaM23inQZ2+LteAmcgle4sBIN4QVlZ47LD4PtoVSbZyOGP+hEn4efhpOu
	 6HGSzGKT2RZbaezA7N3KEwJ0xjkbF4aBcscmu/v+RoXEnc44IioUmz7WzhmF1AQHZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VpwmRhYHb7HrMsW5C0L4CjDZRey8UO7u+LNMKXuSpew=;
	b=sTXAh2H3r1DqkKpAFjhraVHUjWwKkPuOJMbjRsjjDUeS7+dWP04VvB5uDEVtvxI8vPiE
	 2ct7aGYjIYU/n7miOSr7EwLeyCkJZA83rHNrhLMN1bEmEOSlguS2iaPJPNj1dACmFhKAI
	 XwjO5IoR86K6To/GRnX4xM7JKE9+pn607eS0CXOTZYWxjUCAkgxb2ffb/Ea8eZ1bqoAhI
	 vF7Vjwk4w53WLNO63Fo0Sap5Lwk5Z8lVmdSDaPOcHnpRy9MO7YtXi3K/1vH1YtB4wIb5a
	 63XpyM2v7asX4oI0efElwaaOGiSqe62OoSOEWsHRlx9gAwZo3gHfMWekvDcEBOVAG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5qVTqHM;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EC8606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 03:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5qVTqHM
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03eeda984so15474335ad.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 19:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220363; x=1797825163; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VpwmRhYHb7HrMsW5C0L4CjDZRey8UO7u+LNMKXuSpew=;
        b=U5qVTqHMIB0n6f8W7sw5/IhKhWSi2egdngy3AbnPE8K46j8NzeJTUf3g/pKBqIMSnV
         8XPhQ/Gw5zuNRLmuGnQZRYilg63DPu1l+kxsHZvWU5rItLXJxJL8PyLOLhd0FzIYdtuU
         PiJuSq3l1CFIq0GvK81xS/sQAibhCXhLuaC00U93IIUWckfChswidelKUdRvFoiQiCJh
         p5yuDawoZ+eZJQ2GX4Nu008jDIuvTUeWyrT/ahcf4TO4rU6Xms2I3HpzpM4JrNOybN/E
         4R4e6l54ShObu8dftgXi2Nv1V1M/Hv/ss9+UvB6ODxzMmFDHCjUakHty62aEdiKr/t2n
         e7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220363; x=1797825163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VpwmRhYHb7HrMsW5C0L4CjDZRey8UO7u+LNMKXuSpew=;
        b=wnFT/FrcjVA5J6vSecbonKdHguWZYfVztY4BlzcxRPbm7N+strNRf+aOUBNqKtwByV
         Y7D0j+P5yaN1vtIKqhzAE+MJUrXOhHvExYW3T8RajqPwYPVQ4CeFKql2n4Orw7C7t8Sk
         tmbT1YsFYj5jICzyFN1nLTLAQRknu48M9nJv7G/Lq6X+8SPVdMPPlC37OW71lGnw7K4W
         pH6Ho2DPMp19XgMGRp7/XpugkpCdSm7+0ZNgGKPKIfWl42DmqmNnygC9gelhzv95yGRv
         cRu8WwVJ5wQ9vdnlr2rPBagqEnA4e4t0bC9PZ5631seYqQb0Fm2kjfiK69SYIXfyAzNP
         WfMA==
X-Forwarded-Encrypted: i=1; AL+hErGXMXpieVt+pZyLYkpta9nU4FwdvEjoosaIl1C/XP1Qb5+Tu4c6TInwhelvFznkNS87uKoMEhMw8xF8/SzbPZ7sWlnC@vger.kernel.org
X-Gm-Message-State: APuU4Z/MgzFBBIA4sx6V89lJyPXGBaPz2h/h34XnDS2MdQrVK493T+e9
	U8u56Aqqdm3CtIuU+TmXWNro+JXMF9R7JUdMjalHRdLN2wxr1UxfmRon
X-Gm-Gg: AZFdTZe8EHg9TJEkxRGy4msPuu6xpVP4K8ag9XGh7zh+nBm2zIhUy8T0LUufyfIpW0d
	/xm6z+ZUyYVJlwUpvYmOnKu7RYA/MKKEc9yIVOX9QwjaJi4SUUNYfmnUgHkQyrfCFr7+ZxRV/lV
	dKtax5rsB5L/okAqK2gY1tBSD0U1ndLHwiGcOtQWHkPHRudZi52S+ShKfv2X32sXVM2ozCsB6Oj
	UJaGL+KRyd+ncGCTGOy8uewd7OR+iOuYJOaHy41dZbIo5lg5wbWgk0ivOqdBjIZfU45qe/xkW5y
	iQQmRAETgG6PX6qKGWtHD5PJQsLyKvzUUy3bwSQ6IiqMhmi1yzOxV52VU4OZQiyytCUhbLDJF28
	uBW9S1wdZyAh1SSDpttzq+rWQ0SmSBP13IpfjHBYjfRX0f3e+fXFbpAqycFxwYrpFLbiHdhM4Ne
	e+5RNwIB/uQoILu2modiqbKiY5pP2MXZSQt972B3K+5gdAL18kiETWotG82xirq0FjIGmDWlStK
	buWllRqtccx1Awpy/vfviQfteoZHbMDBpU7ioHIiOiNTu9PTmzGCKGLKFd6TIcehd5sU/xn0aqV
	Cv1cPsZI8tYAaE8UvPIaxMA=
X-Received: by 2002:a17:902:ccc8:b0:2e9:7719:4104 with SMTP id d9443c01a7336-2f4a91f24e2mr36451655ad.8.1797220363250;
        Sun, 13 Dec 2026 19:52:43 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b712d9sm28044695ad.46.2026.12.13.19.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:52:42 -0800 (PST)
Date: Mon, 14 Dec 2026 11:52:38 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 3/4] platform/x86: bitland-mifs-wmi: Allow skipping
 profile restoration on resume
Message-ID: <ax9lmirTI9Rr_MvX@qby-laptop>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
 <179719980524.5549.1074052349847247604.wujie-hpt-v7-3@gmail.com>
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
In-Reply-To: <179719980524.5549.1074052349847247604.wujie-hpt-v7-3@gmail.com>

On 26/12/13 02:12PM, Bozhen Peng wrote:
> I tested s2idle on my WUJIE15 PRO with profile restoration disabled.
> The firmware kept the laptop in performance mode when I left the
> charger plugged in. When I unplugged it during sleep, the firmware
> switched to balanced.
> 
> Restoring the old profile could undo that switch. Add a quirk to
> leave the choice to the firmware and notify userspace on resume
> even if there's no WMI event.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 3b62b8d4d949ec4d30ff3a9d79dcae8d9116a397..a524bdbb95ad6f96f2f815e0fef7cc492956ccfe 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -116,6 +116,7 @@ struct bitland_mifs_quirks {
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> +	bool skip_profile_restore; /* Firmware handles the profile on resume */
>  };
>  
>  static const struct bitland_profile_entry default_profile_entries[] = {
> @@ -563,8 +564,7 @@ static int bitland_mifs_wmi_suspend(struct device *dev)
>  	enum platform_profile_option profile;
>  	int ret;
>  
> -	/* Skip event device */
> -	if (!data->pp_dev)
> +	if (!data->pp_dev || data->quirks->skip_profile_restore)
>  		return 0;
>  
>  	ret = laptop_profile_get(data->pp_dev, &profile);
> @@ -584,8 +584,16 @@ static int bitland_mifs_wmi_resume(struct device *dev)
>  	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
>  	int ret;
>  
> -	/* Skip event device, or nothing was saved on suspend */
> -	if (!data->pp_dev || !data->profile_saved)
> +	if (!data->pp_dev)
> +		return 0;
> +
> +	if (data->quirks->skip_profile_restore) {
> +		/* The firmware may have changed the profile during sleep. */
> +		platform_profile_notify(data->pp_dev);
> +		return 0;
> +	}
> +
> +	if (!data->profile_saved)
I think bitland_mifs_wmi_suspend() and bitland_mifs_wmi_resume()
can be completely removed, since the firmware persists the state across sleep.

Before dropping them, though, we should confirm this behavior on Redmi
devices.
I'll send a follow-up patch to clean that up after yours is merged.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
