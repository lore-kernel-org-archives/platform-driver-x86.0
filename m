Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426302;
	b=ZdpGith8Q8OmKYs/EU/OZPUc1Tck5SCaJCwYnWtDIyJqYwoh2m3q4XdaTvZpI/zsa3eD
	 wGpa5clzcKzYPqdSlfwzWkJvMHSxDsaWW1zqFM4ot0QB3twk2ZNuq0/0YoxNW6FUGIf8O
	 RpaAW21oo4h9e54BMXY5KpwiwwM3w+Cc8sPLZB70itJqYDlT06yh2rkGPeun5ZhYIYdpw
	 vKw19MrWgWXOX9saxJXxtazFrirnv4XqRvvJvWJijFRO7EqNBHvbF7M+hAF0Bk4TWChoC
	 svB3tY5uxxoweCIotsCYyK3O1Zj356pRKNuX2LnvdRG5hyApjUZVAk3yQPMjXH4pSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426302;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=F13VM/YFhZxrLIbGxGSeHQhDwq+E1zSyLwANS7n2+dE=;
	b=0lts4GN25O+r5upH7302T6U9kNWOuKW8RKPBvZvgB3wvgcR15QlpZL2IicFHQNQ8vx+r
	 hNAzEPoZRJ4fntBZxx969qTpRNiQUrKI1+TrMHywncV8cJX61DJpzBE1SIMqpq238O6XB
	 NU9+qtxmb+hrfZh8PrM98d2yTsz1jHrmXno/wQ162UmqzcTfeKICmaDrgSlFLxtUapK+z
	 4oz0mPvdD1e7yjJ3HNT/2T80vFF+CRcgoXeNqqAk11Ak/Q/RW0q+G9xC9GBdzy15gARrF
	 JHvTGxoMbx7sHHtYCeH03hCvnLQfMajUytCjj9eQvbriggGLa/vIoHY10u8JR1X4pyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5cB2B6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F954606A337;
	Wed, 16 Dec 2026 13:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5cB2B6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1171F01562;
	Wed, 16 Dec 2026 13:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426302;
	bh=F13VM/YFhZxrLIbGxGSeHQhDwq+E1zSyLwANS7n2+dE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H5cB2B6aKxciB+ySM7evqYXskdwzc2zAtwjEUS6gCT3PgMlMMFhpweDGn6OyRUpw8
	 iBSFoGDFOE17VDldZgMsyj+6TbqZ3RV7nnUkEahW1JgRJmchKSEqEA4JRkvWt81hQi
	 p8ZDnWCPUDfuClK9A5KL6PuDClTaShSh+kyswUYZixAmdDPQvnkWir7GCsuDvPP/kB
	 qTcZhZm8eduSQHkrLfx3WrlIgkjas1Hxm3FIyzuo+RlSGcyk4Yk7pIiRaSI7MrXl9s
	 gHrb5WsZmt54jgizqQt/jDb9P3OVOBSnjruHozPVim9h+hvpntwolhj0t2uX5tLToX
	 6qQy5sCpH/g0g==
Received: by pali.im (Postfix)
	id 8248882F; Wed, 16 Dec 2026 14:04:58 +0100 (CET)
Date: Wed, 16 Dec 2026 14:04:58 +0100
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
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
	"Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
Message-ID: <20261216130458.apugwgjzekzsgehi@pali>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-10-bmak@nvidia.com>
 <20261214215326.kz7bfj6fkrwmigrx@pali>
 <bf54a232-4704-4a5c-990a-03891d9466d5@nvidia.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bf54a232-4704-4a5c-990a-03891d9466d5@nvidia.com>
User-Agent: NeoMutt/20180716

On Tuesday 15 December 2026 01:02:06 Brian Mak wrote:
> On 12/14/26 13:53, Pali Rohár wrote:
> > On Monday 07 December 2026 14:19:49 Brian Mak wrote:
> >> Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
> >> buffer-based WMI API"), the WMI core rejects SMBIOS call replies that
> >> are shorter than the request buffer, and the call fails with -ENODATA.
> >> On the Dell XPS 16 Creator Edition, the firmware returns short buffers,
> >> so every SMBIOS call fails.
> >>
> >> dell-laptop still registers the mute and mic-mute LEDs and the battery
> >> charge control attributes, because they only depend on their tokens
> >> being present in the DMI table. Every access to them then fails.
> >>
> >> Before registering anything, send the keyboard backlight information
> >> request that kbd_init() already sends, and refuse to load if it fails
> >> with -ENODATA. Skip this on machines with quirks, as SMBIOS calls are
> >> presumed to be working on those machines.
> >>
> >> Signed-off-by: Brian Mak <bmak@nvidia.com>
> >> ---
> >>   drivers/platform/dell/dell-laptop.c | 18 ++++++++++++++++++
> >>   1 file changed, 18 insertions(+)
> >>
> >> diff --git a/drivers/platform/dell/dell-laptop.c b/drivers/platform/dell/dell-laptop.c
> >> index 514449fa6e05..e1089284c2a5 100644
> >> --- a/drivers/platform/dell/dell-laptop.c
> >> +++ b/drivers/platform/dell/dell-laptop.c
> >> @@ -2480,6 +2480,24 @@ static int __init dell_init(void)
> >>   	/* find if this machine support other functions */
> >>   	dmi_check_system(dell_quirks);
> >>   
> >> +	/* Send a dummy kbd LED info request to make sure SMBIOS calls work. On some
> >> +	 * ARM64 platforms, this may fail, leading to broken devices being
> >> +	 * registered. If it fails with -ENODATA, SMBIOS calls are not working, as
> >> +	 * the return buffer has failed validation.
> >> +	 *
> >> +	 * If the machine has quirks set, we don't need to send the request, as the
> >> +	 * device is presumably known to have SMBIOS calls working. This is also to
> >> +	 * protect against running the dummy SMBIOS call on machines that have the
> >> +	 * kbd_led_not_present quirk set.
> >> +	 */
> >> +	if (!quirks) {
> >> +		dell_fill_request(&buffer, 0, 0, 0, 0);
> >> +		ret = dell_send_request(&buffer,
> >> +					CLASS_KBD_BACKLIGHT, SELECT_KBD_BACKLIGHT);
> >> +		if (ret == -ENODATA)
> >> +			return -ENODEV;
> >> +	}
> >> +
> >>   	ret = platform_driver_register(&platform_driver);
> >>   	if (ret)
> >>   		goto fail_platform_driver;
> >> -- 
> >> 2.53.0
> >>
> > 
> > IMHO, this does not look correct. If the CLASS_KBD_BACKLIGHT does not
> > work then only the kbd_led interface should be skipped, not the whole
> > platform driver.
> 
> The assumption here is that if the FW gives back a shorter reply than 
> the request size for this SMBIOS call, then all SMBIOS calls will be 
> broken. -ENODATA is only given when the FW gives back a shorter reply 
> than the request size for this call, not necessarily when the kbd led 
> interface is not supported.
> 
> Did you have a different way in mind to check for broken SMBIOS calls?
> 
> Thanks,
> Brian

I see what you mean. The point here is that this platform driver is not
strictly bound to the SMBIOS but provides also features which use
different APIs like PS/2. So it is quite misleading if the kbd led API
test is used for checking if the whole platform driver should be
registered or not. Right now I do not have an idea, will try to think
about it a bit more...

If somebody else has some idea here, please let us know.
