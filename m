Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609773;
	b=tvdWRKjT/Y1H3nA+9CPzer5kzEhNCxJQDcJ84G8Uan76q2m4GIWai3iq7wPzibh404DL
	 yh5uNGQTlNquXMMQ1nPgUfwbpv69dMqtersS8CPjUFy2/PiOg0KF60PgGrRHuNwRmOIrt
	 LZY88Uacbycmhvhh/yF6TkbD/s77UiAnjmnT+PfA6JfSPfmSUHMEUO60yLA+f3NbgyMv8
	 hIISHnw1vpjO9WgRccZrvQpKOSUIAU3IRcqd0iCJUX9+mNXPwjOdA+gXg/P/qko2cXdXg
	 dmcNNhLrQyGYhdb8Z8kvHs7GZgOjOtKqQD8wfiyTx6rM0V7FOwcQc52kNW4VGoYBUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/w5ChCQIZpsCtGgcmn7cpPLyjiIk8yn6oXCLjV4XnbY=;
	b=vaaClw1GpeNa2QEzs5UJmCq7uN3islyYsaVoKv76gl216jCbf98MeLYSdeM1h127NDhO
	 zmDoQrLWnt0CA2P1dafJ5kZlFWeQHxHhEutBj6pQKsfD0XXDck7vMk7g6ln0IBN06MNWJ
	 2rqZhbPV3qpJuNHS6FMVa92y7Zbv4SHCQu2LProI2j6NQxRyzL7Ku0GBevhSoY+Sy/KH+
	 oVYdo3EHvD/RENHwZHyWfPIw9sYTzzctVgveX8PzYWlSRSBDQli+RnKknMPFaCmiqwfqI
	 DLDwE8Dt1f/AxSL4n1smUNQVi/rnkCS5FOC+oFPu8tp5dW6tQAJARRh0xD84MjmPMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f13hO+1K;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D148D606A322
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 02:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D148D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f13hO+1K
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso2756443eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 18:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609772; x=1797214572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/w5ChCQIZpsCtGgcmn7cpPLyjiIk8yn6oXCLjV4XnbY=;
        b=f13hO+1Ktwxf47kDk/XjYD0MaCFOL2BPXTXYJMON0MObiESnmrcfK71iwz79KvypOx
         Hoyb2ZbLw1TKlDxVRc5WsqdJ8guiq1elLtHhUj91dNGni/NUbW1PSCt5XxDzTYbmGgp1
         W+nFJngBzQ8Ha+oa1cvgxvEJbdoyDhijuRBcwxxyEnnEYMbt4jFUz60JnVQmkBTRblgH
         30HvmwN1JtmCQkVlEuV+ofPYq6aGIkBlTvJldRO9jiPyMWmC+gd5oCD/BCdkhIe4WsnB
         nuWuo1+p7HRSpdvjrUSkOC3wP+TXrGue+TDyL3Tmfizxf3J1E7zZc0D4zgsa22tfR7rw
         JZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609772; x=1797214572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/w5ChCQIZpsCtGgcmn7cpPLyjiIk8yn6oXCLjV4XnbY=;
        b=JfrmsDbY0M1OrAiK8rTUWUVpsyZgVCzDLa97ysf1gKhZmKykUbb6Q7CV+BHM15XRFo
         NWXZaC/Gq2Yc3dkMGwuUEMpqJvDZMQ1UM2ZlAJN5vyH8DSyc0PW/70WBh/U5hsEkLa5Q
         5YpLyFdxlCtL0NTOP+CfTfKe8i6vOMSuUQ+KGdCzdehTTytG0rvuNv8GR/XSLP0vrjni
         aX8+XKlXJbrC4s4S8+LMV5QZWaTXGIjfw5GrDPCA1DEHSUrFiGP+KwVweIVDrAzlDG0V
         QiqFqyNV2x5vA+RajOfCFCV1AU/9+i4/lUq5+tJ5baH5zddrFVHwnRjxilD88fJAXixN
         g4LQ==
X-Forwarded-Encrypted: i=1; AL+hErH8jUR74JnxNUo5LA8YT0jOvr21KvVGVx+tCyTzdzoB9CWhkb0yAt9jbLWBCgF3ydqiRJhTJMO5/QKObQUewuhCS0Wg@vger.kernel.org
X-Gm-Message-State: AB4q+uFGPO1qxauvrZjpg6C3cHFeLPuxpxWkgdDepRfj1I2zBq+IIrqU
	wZcWGWp+3d69jQlrbXnB0ACZ/0VtSVrMhAUL8W00xkoTRqDWRlV60nTZ
X-Gm-Gg: AZFdTZfap1daKSfXx6bo1DnMsojLg3Sznz12t3lRF5PmPwErKg3nd6S+uJFKNMZp8WM
	IY5XJOZqF9YG/526C65kW5I0/47Ub4eptiEBRpZSYOEOsu/Ahtu9xZo+HP8z7BZcSY8lrdbf243
	BP0Ko6MIqMytETlF0WobdCgekLp4CMjXP0npb6cnFygPwwZnvj/HCmxjsvH/S296+SkSqLcnCPe
	X2lAeF9OR8cS6ezzoWee6fzJLcZPSnyrhg3PTqWI1kqcaWy7dJ+j37vZGlpQ3uGfXCnVpI6gngb
	4aeDQHconoglkkHFZUHH8JONPpOajuw4ONbmno93+1BSzOFW5OVON7yc8c7ajx6vXxjen87SE9y
	WS9wSJ46foxENyQNjWRY2DjmbIUmSSqPOCZfyWdVyIZa0D3qanYP2Xp4KyZbyzedTffgd0RGRrh
	KXigEJyT0dq7s/2MswyR8sCixSjhAUNLlJgFgbgrNI+nyprGNR7P1QuxUOqhciK6OlaVGPs0Wd8
	Me7bGacz2udZikwikFOVB3eyEsB8AyrNMrHNyUCSanNvvRBafrOzlYG1nUsGjixNU5uQzrjNWBv
	JVslX1zY6J7kHUTl6bW4
X-Received: by 2002:a05:7300:7c13:b0:386:9618:309c with SMTP id 5a478bee46e88-38742dc6dc8mr17086139eec.22.1796609771657;
        Sun, 06 Dec 2026 18:16:11 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm39726752eec.25.2026.12.06.18.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:16:11 -0800 (PST)
Date: Mon, 7 Dec 2026 10:16:09 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/4] platform/x86: bitland-mifs-wmi: Allow per-model
 hwmon configuration
Message-ID: <axYVq9jGc4B3MFAp@qby-laptop>
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
 <69f6f76b-47b7-4414-968e-e076571ceb2e@gmail.com>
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
In-Reply-To: <69f6f76b-47b7-4414-968e-e076571ceb2e@gmail.com>

On 26/12/06 02:35PM, Bozhen Peng wrote:
> My WUJIE15 PRO HPT has two fans and no CPU temperature reading.
> I moved the hwmon layout and fan labels into a per-model configuration
> so I can describe its sensors separately. Existing models keep their
> current sensor layout.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 43 +++++++++++++++++++------
>  1 file changed, 34 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911faadd10c52e21cc4e19d362c2c2c0aa41..417574b39bb66119678c2eb322bc19bd0dff0878 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -94,9 +94,18 @@ struct bitland_profile_entry {
>  	bool battery;	/* Set in place of the AC entry while on battery */
>  };
>  
> +struct bitland_hwmon_config {
> +	const struct hwmon_chip_info *chip_info;
> +	const char * const *fan_labels;
Drop the extra space after the first `*`:

	const char *const *fan_labels;
> +	size_t num_fans;
> +};
> +
> +static const struct bitland_hwmon_config default_hwmon_config;
> +
>  struct bitland_mifs_quirks {
>  	const struct bitland_profile_entry *profile_entries;
>  	size_t num_profile_entries;
> +	const struct bitland_hwmon_config *hwmon;
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> @@ -596,12 +605,18 @@ static const struct platform_profile_ops laptop_profile_ops = {
>  	.profile_set = laptop_profile_set,
>  };
>  
> -static const char *const fan_labels[] = {
> +static const char * const default_fan_labels[] = {
Drop the extra space.
>  	"CPU", /* 0 */
>  	"GPU", /* 1 */
>  	"SYS", /* 2 */
>  };
>  
> +static const struct bitland_hwmon_config *
> +bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
> +{
> +	return data->quirks->hwmon ?: &default_hwmon_config;
> +}
> +
>  static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  			     u32 attr, int channel, long *val)
>  {
> @@ -647,13 +662,15 @@ static int laptop_hwmon_read_string(struct device *dev,
>  				    enum hwmon_sensor_types type, u32 attr,
>  				    int channel, const char **str)
>  {
> -	if (type == hwmon_fan && attr == hwmon_fan_label) {
> -		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
> -			*str = fan_labels[channel];
> -			return 0;
> -		}
> -	}
> -	return -EINVAL;
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
> +	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
> +
> +	if (type != hwmon_fan || attr != hwmon_fan_label ||
> +	    channel < 0 || channel >= config->num_fans)
> +		return -EINVAL;
> +
> +	*str = config->fan_labels[channel];
> +	return 0;
>  }
>  
>  static const struct hwmon_channel_info *laptop_hwmon_info[] = {
> @@ -675,6 +692,12 @@ static const struct hwmon_chip_info laptop_chip_info = {
>  	.info = laptop_hwmon_info,
>  };
>  
> +static const struct bitland_hwmon_config default_hwmon_config = {
> +	.chip_info = &laptop_chip_info,
> +	.fan_labels = default_fan_labels,
> +	.num_fans = ARRAY_SIZE(default_fan_labels),
> +};
> +
>  static int laptop_kbd_led_set(struct led_classdev *led_cdev,
>  			      enum led_brightness value)
>  {
> @@ -944,6 +967,7 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  {
> +	const struct bitland_hwmon_config *hwmon;
>  	struct bitland_mifs_wmi_data *drv_data;
>  	enum bitland_wmi_device_type dev_type =
>  		(enum bitland_wmi_device_type)(unsigned long)context;
> @@ -1015,10 +1039,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	}
>  
>  	/* Register hwmon */
> +	hwmon = bitland_hwmon_config(drv_data);
>  	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
>  								   "bitland_mifs",
>  								   drv_data,
> -								   &laptop_chip_info,
> +								   hwmon->chip_info,
>  								   NULL);
>  	if (IS_ERR(drv_data->hwmon_dev))
>  		return PTR_ERR(drv_data->hwmon_dev);
