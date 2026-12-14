Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285210;
	b=tG539B5gz05dNoPLg8U47nj2KpxkJzNHwLUGw4pD9VevsHZaspe32eLzjBU6OuNDRhKT
	 zKN2VHSxOBTuqOubzvMgZD8FnPFgUJSHeB4Tw/3aJC07FEunXo/V/T0hNMhyvPhBNYFRl
	 jSbH+PvFLt85JHkE0V9eIti43CrY6ooOcEeeFM+U89PbA34NqZSFXpt/lPPzurrLFCEPc
	 7uv5cnLVEBE1DHUs8IDqTFnC/CTZEMs1sfBu9+GOX/FqE0AD4JvrI6xQ8C6sSV/J7eGa3
	 vrL+LoG1/mOggQ9uJ8FMHbv/rmJdGpoeHWGOB3NR/pPSfoyjH/mHaHuktf6dxhDV+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285210;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=WUL6OR5MlmlAJyM4dpykgOJ7p2lmXcpW6oSdcpjyE4I=;
	b=fiQQS0etlRaJJ/+rOIBBTcvhMhSqkyKlfMci66ehjy0UjUdlvmNYbQ0MJ/bclkJgUWpa
	 +y3pJZMXRLiqwTjOu7Yih8/JOAY9flU+KZVhvofQ3uLmSEDtvKr5fAyl/L8EEq0ylljJa
	 Y9i4IKwVhVJIkgtjuZ+pd0qqvimwK/XEX/JweiIq+8PHZ27Myc6psQwojXXoLPb3PRNjd
	 aDcxNuocqm9DWp/Hd2v82iSdIhkb47hNjLTPCVsLWTF8XRSL2h1dMSzVjWJh/prpeG8Y6
	 6NsQ0/k7FbtclJnbwewRz97GSUI86IWHlMAqKacQfw0EiGJFcOni6cg1v0LNPgoCMAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvE4VP5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F61E606A31D;
	Mon, 14 Dec 2026 21:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvE4VP5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C84391F00936;
	Mon, 14 Dec 2026 21:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285210;
	bh=WUL6OR5MlmlAJyM4dpykgOJ7p2lmXcpW6oSdcpjyE4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MvE4VP5mJqqPK0R36egLZzZNOnvcfG0rz2vbj+ibstHli23muaiN67G7nJgM7i72s
	 oUX7BCiVkBVjhckymS9vLwzsrZYo6DdqSRbZA1I4fKfNBAAFBEXmoO2w/SRSZ3saEb
	 lAESgmZxj79vwMasvj72SidzbTVLtvM10F8X8Q72YB+JsiEyreolJCtL6y9UtHvjb0
	 VOqZ0JETASv1G/Ztj9g5Z94vfUqaa4vX32O2hdrqX5C4VODs5NxWUM3svceskBmn1N
	 66A95zYRiRQPzS48W9GX/aHnl31c4sIH3YNsC36HYqcJuMOS1sgOebr6SNDtH4dtvY
	 S93AIj2Ae+RvQ==
Received: by pali.im (Postfix)
	id 4BEC482F; Mon, 14 Dec 2026 22:53:26 +0100 (CET)
Date: Mon, 14 Dec 2026 22:53:26 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Brian Mak <bmak@nvidia.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	David Cemin <dcemin@nvidia.com>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	Kurt Borja <kuurtb@gmail.com>,
	Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>,
	Lyndon Sanche <lsanche@lyndeno.ca>, Armin Wolf <W_Armin@gmx.de>,
	Prasanth Ksr <prasanth.ksr@dell.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	platform-driver-x86@vger.kernel.org, Dell.Client.Kernel@dell.com,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
Message-ID: <20261214215326.kz7bfj6fkrwmigrx@pali>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-10-bmak@nvidia.com>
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
In-Reply-To: <20261207221954.74225-10-bmak@nvidia.com>
User-Agent: NeoMutt/20180716

On Monday 07 December 2026 14:19:49 Brian Mak wrote:
> Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
> buffer-based WMI API"), the WMI core rejects SMBIOS call replies that
> are shorter than the request buffer, and the call fails with -ENODATA.
> On the Dell XPS 16 Creator Edition, the firmware returns short buffers,
> so every SMBIOS call fails.
> 
> dell-laptop still registers the mute and mic-mute LEDs and the battery
> charge control attributes, because they only depend on their tokens
> being present in the DMI table. Every access to them then fails.
> 
> Before registering anything, send the keyboard backlight information
> request that kbd_init() already sends, and refuse to load if it fails
> with -ENODATA. Skip this on machines with quirks, as SMBIOS calls are
> presumed to be working on those machines.
> 
> Signed-off-by: Brian Mak <bmak@nvidia.com>
> ---
>  drivers/platform/dell/dell-laptop.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/drivers/platform/dell/dell-laptop.c b/drivers/platform/dell/dell-laptop.c
> index 514449fa6e05..e1089284c2a5 100644
> --- a/drivers/platform/dell/dell-laptop.c
> +++ b/drivers/platform/dell/dell-laptop.c
> @@ -2480,6 +2480,24 @@ static int __init dell_init(void)
>  	/* find if this machine support other functions */
>  	dmi_check_system(dell_quirks);
>  
> +	/* Send a dummy kbd LED info request to make sure SMBIOS calls work. On some
> +	 * ARM64 platforms, this may fail, leading to broken devices being
> +	 * registered. If it fails with -ENODATA, SMBIOS calls are not working, as
> +	 * the return buffer has failed validation.
> +	 *
> +	 * If the machine has quirks set, we don't need to send the request, as the
> +	 * device is presumably known to have SMBIOS calls working. This is also to
> +	 * protect against running the dummy SMBIOS call on machines that have the
> +	 * kbd_led_not_present quirk set.
> +	 */
> +	if (!quirks) {
> +		dell_fill_request(&buffer, 0, 0, 0, 0);
> +		ret = dell_send_request(&buffer,
> +					CLASS_KBD_BACKLIGHT, SELECT_KBD_BACKLIGHT);
> +		if (ret == -ENODATA)
> +			return -ENODEV;
> +	}
> +
>  	ret = platform_driver_register(&platform_driver);
>  	if (ret)
>  		goto fail_platform_driver;
> -- 
> 2.53.0
> 

IMHO, this does not look correct. If the CLASS_KBD_BACKLIGHT does not
work then only the kbd_led interface should be skipped, not the whole
platform driver.
