Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212598;
	b=CQKGcfi108Evz6pOjHINfElOXo3ooaWixH48sloID6gcl5jt7dL3itSYQDsXXi/+s6VA
	 i+KsjvZmTv6mcrIsPzyNKoEJSysptfISQrWT6Ulu0aSAQz7m98gNr6zy/UY087HtOt+8O
	 NEvwTUGsiYN4If1MpmYb4oP9Fjx4EpnK+0ghZ3bn/m9F5XKbdpibvMY9gi69JG4X0XYFW
	 +lmMoQpNst9mdKjZP7Gb1RfRYDIN2PTOLGlSpY6kyy7U6EGedOpbvhCpEEfhsP9Zf/2Vc
	 9qzCWlu1QMyLgZWPuMLqERv5ySXmYOIHpMOfdfO/qaZCe7iKh/LP7P3FK44YuGlJcfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212598;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:X-Debian-User;
	bh=uVOclV2Se90bfVbt6E5jKhZVjN2898ITI9TYuwcOVbk=;
	b=FHtLNCiqX1DDdp9sqbKKtwflaDIdsZ9PJvHVYovDcFlbkGGNWapeQyGvl08XNjksaSw9
	 GZeaAo4NxgFYmOOROHNKY7SxgfDJHin4rTgwGSZpdRJvKyiiFcTeaLV8/btOKNUu0YtJY
	 7AbvzZrkK/9PsIfva5uDwoXRuMvQoD/JCGXQKoby+/kMoqJdj0c3JD/eaUJl0u81TCRfQ
	 UCt35b4r1GVJK4WCIUo+m+iQyV7oY5XoWbYRu7WbEq207cAnLb+taytWLccN0iJaZrkKT
	 32WwmjvVOS+9ef5GAdNUGKjION7LhXcBUea9L5WfKDPZ+rt18Y9Cjqgz1sQw2uMaUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=NHw2gpDf;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3DF606A31D;
	Mon, 14 Dec 2026 01:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=NHw2gpDf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:References:In-Reply-To:Subject:Cc:To:
	From:Message-ID:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=uVOclV2Se90bfVbt6E5jKhZVjN2898ITI9TYuwcOVbk=; b=NHw2gpDf/GMTbGkyH1D85Zj9ax
	qENZUFG86CVUM+2V4Iox0SbHf7C+bT7BMWMmmCeTdOHuBR6g87ndMQZdzXDM2hqF/A7ACwN/GMWsD
	LJgovPUg5lEXDKWEYeuMxD8Ffq8ImeRSBsmxk9Ve7mw8krMSSy4kxjxUjcYZS1q4byGWaEJLWCXFZ
	vZFYn1gwulSr3BO05pWmxtRkvc5Le9GkkE9pkQzviIEBPcVHUSvnJ0D5s4iAzzDmHKVjls4DaO1yi
	wC2+NdNoeg4ssMrfUY00omGyLpeeYiSaKYGmUZhNLqD+wUbkLQh7vxcwY0xPKBqPe/lBELQyPBfPM
	hzUmv15A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcv5r-003Kk7-2i;
	Mon, 14 Dec 2026 01:43:12 +0000
Date: Mon, 14 Dec 2026 09:43:05 +0800
Message-ID: <6731e34c56e9e2c42682f4daf9b9f90d@debian.org>
From: Emfox Zhou <emfox@debian.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maximilian Luz <luzmaximilian@gmail.com>, Ivor Wanders <ivor@iwanders.net>, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v3] hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
In-Reply-To: <fc9999e4-59b4-488f-9990-c3f0a609c10d@roeck-us.net>
References: <20261213163100.1193405-1-emfox@debian.org> <sashiko-outbox-266975@kernel.org> <fc9999e4-59b4-488f-9990-c3f0a609c10d@roeck-us.net>
X-Debian-User: emfox
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

I would gate both on has_fan_min && min_rpm: has_fan_min is the EC
capability, min_rpm is whether this driver has set a floor.  Gating on
has_fan_min alone would send FAN 0x0b with 0 on every unbind and system
resume even when no floor was set, and can clear a floor set outside the
driver.  The write path stays as-is, left to the core fix.

I will send v4 unless you prefer a different guard.
