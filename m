Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217176;
	b=f4d94iXuEWHwWDb3r24nG89gxqM1iK94q1uw3PfA9k012WXrbGADsYJ8atl2WK0+ePIT
	 ksSe4+CLIdqqBWcaFGw6bR8YPHFoKdxTcjtJRIKeFmMIutqrnrCR3wUkO0M5ux4p15LTA
	 ncy+fnHZHjVPEKFzfV15tiTQ6ISvDNr92q4DvgP7It3xemRQkRSZKzduh4V4ER0dYzZCQ
	 nM0xqrrsb7cNztC2jN7vu7dlABPhQNj4Ju9xAc4XQ8KgkH2uvbSrQe4rKsT6bKz4W1X/z
	 Y83RAsu9+H2tVdGKNmf8Bme+9r7c4o7XJtmzQwWP6taXPqdJv5zqo44D3ECzdTJbWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217176;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:X-Debian-User;
	bh=dXpBjZnbudJ3ytHwQdu7Aj+Nu3oUmW08rCd+BBdh9rc=;
	b=I6gwnQuxhMhqgGyAJ4fKiU3sKZ0qS7F+FWAu0bvJ8+ayi1BJlfb2dQ02zjWkYqPp8bZ6
	 x1rNhUqMeUTeg0MDLzR/V2CLAVSopJlziYQEOCQz3IINbAMd3b/UGjTGIh5BWBsdRntZg
	 +S4cgdWjPwQTKuocBwl7IrOUKwh3lQ4rTxZLOkHBADDgjj95gegK3OwUzgGEBB/6znvZF
	 fQFczirjvDUc42BXd2aE6yfiroxsD2R5vjUqXPCAWh4MG61eB413ldIPQIsX9ri0AvgCc
	 ZXDoOIb019lpr6RK2dM+nzmjC9RZftqqirkmcxPRERoHS/npMnGZ0gNrIql9pw4BxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="aXLl/ujo";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3285D606A32D;
	Mon, 14 Dec 2026 02:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3285D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=aXLl/ujo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:References:In-Reply-To:Subject:Cc:To:
	From:Message-ID:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=dXpBjZnbudJ3ytHwQdu7Aj+Nu3oUmW08rCd+BBdh9rc=; b=aXLl/ujoKuSAPonuMY9KNiLRpE
	WeXfleLLw0k6ZtJJEhy1wQLa4Y6Uchw/6EBP62ctYOMipGM9qDjH7taiswAKjNc8YEJl9MVeYCO7F
	GMOvSoc/n5AgIQTF+T77Z1vcwEozloopiqfL79meYB9rs4/ZxfwEG9Twpe5JgQraq6N9l0H+w1kWI
	lWf9tRhaUc3UvXWWPp10FaMH3sN0UZffyApunfvlwGE4lmBQ3tNzNsNrbRTBvtFiYZf6zglLXYryP
	sYG6acmJA9At1FGDj8CytlUHWzJx7zzTdmPQLCNZIcIDRdhim/ll9bRXbdy783g3QyPtpMkzK9FLS
	vwIJmi/g==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcwHd-003NEv-1s;
	Mon, 14 Dec 2026 02:59:26 +0000
Date: Mon, 14 Dec 2026 10:59:19 +0800
Message-ID: <cdad1b2aca0d534a7cccc23b0934e5aa@debian.org>
From: Emfox Zhou <emfox@debian.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maximilian Luz <luzmaximilian@gmail.com>, Ivor Wanders <ivor@iwanders.net>, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v3] hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
In-Reply-To: <3970fc1b-8609-46f6-a9e1-8f3e9019f653@roeck-us.net>
References: <20261213163100.1193405-1-emfox@debian.org> <sashiko-outbox-266975@kernel.org> <fc9999e4-59b4-488f-9990-c3f0a609c10d@roeck-us.net> <3970fc1b-8609-46f6-a9e1-8f3e9019f653@roeck-us.net>
X-Debian-User: emfox
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

On Sun, Dec 13, 2026 at 06:18:45PM -0800, Guenter Roeck wrote:
> I didn't look into the code, but does that mean that min_rpm is
> 0 until it is set by a write into a sysfs attribute ? That would be,
> at the very least, undesirable. I guess it can't be helped if there
> is no means to extract it from the EC. If it can't be extracted,
> I don't think there is a reason to use has_fan_min. Instead, just
> document that min_rpm can't be retrieved from the EC (or that it is
> unknown how to do it), and that the limit can and should only be
> updated if set from userspace. Checking for has_fan_min would be
> unnecessary / pointless in this case because min_rpm != 0 would imply
> has_fan_min.

After reading the code again, you are right: min_rpm is only updated
after a successful FAN 0x0b write, so it stays zero on devices that do
not support the command.  clear_floor and resume only need to check
min_rpm; I will drop the has_fan_min checks.  has_fan_min stays only in
is_visible().

I will send a v4 that only updates the documentation to say that the EC
cannot read the floor back, and that the cached value is the last value
successfully written through the attribute.
