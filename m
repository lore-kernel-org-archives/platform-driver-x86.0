Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693005;
	b=LK/YMZVHFOEvt131IYGY11sxzARZDaZf/g18ds/cmvxQG+uLn/TDaKWG7TvxawUA2y8h
	 nlwtMBJfNs2EFFgKZwlvOmJh8qHb2vCj2M9vu0u6r3C9pD6NJ8G9CJnehw/6U5ho6txWL
	 jX087AfOhn/wjaiQ/sx+pQ50y4PtZ9F86L8hO16LkHib1N+PYcL6eshbhrrg7p/Nh5daR
	 ajvTSgNI2ocaakLFnPp/w/iYC3vq8YXoC3Fs2/rqy7Ze357dL+IqG4IIK/15lt6D4Ra8f
	 E7tbjOfG5YyVPZl8z+v9yF0uhO5eW1X04EMrZx0+aeZthdopSeTZ/vusP/7ish0IfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693005;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PHIBfNPStLuJGhpaR2Fg3pyUf0fygzaN9KosX2Rl6RY=;
	b=b0NcEi0ZRX2RGPgdsrPGIu7x3wy9FT+tIP9ooFX6kGNY1Gw2C9rdMNMX5c9IkjCvVGRO
	 EwPi85+dT5h6Qbdr3QIZPwA0lfHudEFHYFLIVprYB4Vmz4BPj8KDigDLTp6AlBPSQOfrW
	 +MlPgut0ssxU0O5HkeAYB5mIRFtuOmn7hD5h+x5i4HnKzLCdNFATF6MpLR0rxIwg1VyJV
	 eqCpbnB6Dj9zYmBgTy3Jjx0JLjN05NeAI/LXQN0trjTe82BaTFm45DTKP+342O+t+lDOk
	 OqM01rMx9O8/p5zh9TKvqb/IlfuVtJfniJZHOzJqij+ILa7VuhFzVlEeqPm3e43krNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkEgUq8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61207606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 01:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkEgUq8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03AE1F0092B;
	Tue,  8 Dec 2026 01:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693005;
	bh=PHIBfNPStLuJGhpaR2Fg3pyUf0fygzaN9KosX2Rl6RY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LkEgUq8pyobcIqtatm4dm0ZNZ0QWSRinExhE3+EbQMLczCbbLgUC5HGV+FgkEhsR5
	 +vfkzVhUunTCandjBEKz231e6eFjSnLJq+wyCLXaDu8ox50hi0TrqUtqrtvs21fpqH
	 5QlxWu6FxX68uk2l10PYd2qmgcOBH3pz2KbmjmShFnhSFJg0F5cZbImqpJn3OxqJFK
	 eFq5FMy1zmJn1Ary+q73hm4GC4RaiVmsS2qiPZW9wOOLyIqzcirc+lyrFMIKVahr73
	 iF+X3bO5E9TdxYUShuE793PcmR59qR9zGdnu8e8+nhM2A61JvLWz3JVSGdC2naGovA
	 qhPQ2yiKQ1LAw==
Date: Tue, 8 Dec 2026 02:23:20 +0100
From: Thorsten Blum <blum@kernel.org>
To: Daniel Dadap <ddadap@nvidia.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Subject: Re: [PATCH v2] platform/x86: nvidia-wmi-ec-backlight: Bound
 brightness values
Message-ID: <axdcCME1tv6k0q3T@kernel.org>
References: <20261206142832.184620-3-blum@kernel.org>
 <DSVPR12MB664020C0C5B33B1535ABBACE77BC562@DSVPR12MB664020.namprd12.prod.outlook.com>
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
In-Reply-To: <DSVPR12MB664020C0C5B33B1535ABBACE77BC562@DSVPR12MB664020.namprd12.prod.outlook.com>

On Tue, Dec 08, 2026 at 12:16:08AM +0000, Daniel Dadap wrote:
> On Sun, Dec 06, 2026 at 03:28:34PM +0100, Thorsten Blum wrote:
> > -static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
> > +static int nvidia_wmi_ec_backlight_read_brightness(struct wmi_device *wdev, int max_brightness)
> 
> This probably doesn't need to be fully nvidia_wmi_ec_backlight_ namespaced,
> but I don't feel strongly about that.

I'll rename it to read_brightness() in v3.

> > +	if (level > max_brightness) {
> > +		dev_warn_once(&wdev->dev, "Clamping brightness %d to %d\n", level, max_brightness);
> > +		return max_brightness;
> > +	}
> 
> It occurred to me that the backlight core might already implement this kind
> of clamping. I checked to see if this was the case, and it does not appear
> to be. This could be a worthwhile addition to the core, to protect against
> backlight drivers receiving erroneous information from their respective HW,
> or bugs in the backlight drivers.

Adding this to the core is why I fixed this and 4 other drivers (links
below) first, as the clamping would otherwise have silently changed
their behavior. I'll post the core change soon and add you to Cc.

https://lore.kernel.org/r/20261120134525.823067-2-blum@kernel.org
https://lore.kernel.org/r/20261127103341.663905-3-blum@kernel.org
https://lore.kernel.org/r/20261127131258.682952-2-blum@kernel.org
https://lore.kernel.org/r/20261127155507.805377-2-blum@kernel.org

> I have a slight preference for using a separate variable here, now that the
> semantics of the return value have changed. But like with the function name,
> I don't have a strong opinion.

I agree and will send a v3.

Thanks,
Thorsten
