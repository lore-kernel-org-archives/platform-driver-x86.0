Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733130;
	b=YgGJ+geK5OVl9UzrClmByIfS9wZppnJSk7YbykO5w+zZgw3YH3mdcCH1LQdA6h0wTAgm
	 lurzlYmaWPTwQW8G3/5FXLilwStNAoKFdR/6l3OhilZfpgJjfPV+9e2ySvHNBT6yDC6Jz
	 fuTsLsUdTNwRYXulszmx+6udObk6QmEwN56aLscfPi/vJpzb4GI4z2lRznoVjaSvori4f
	 bxrASYYLshMQGyncQgl2IonTEclQjBJNTU7qMNBxsP65kVEogg8CnjLcrDhXAC200s9/Q
	 8EmoA8KtdUNWjez2FX38wk0msQUJ4o9ucg2JsAwcAyoh7ZRN3gf5T6Q9yw9GkI1uCfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733130;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ppEjgwAQ36cvzq3+yX6gmu+yhjKgLODa9V6IJCJ90NE=;
	b=mnFkBgtnvrcOGITGC/VdPYFT51FrzMAI3IARgLOYukx5h1F8i+1Q/URC33picVRVM+QX
	 rIc/Pn2NmwAKuPJpjLoqjnqZkAL2IOzU5gev1TKiLbipECeAsT3BD4zAkUOc6Emjj9HFw
	 q/AFzfAYxJU0kDo+uoxtXa6Pbjl7Jh8AJxxtYBE8dNSSMFNrqxf0kE2wSne/dU1Frdwtj
	 QK5kpvIEGTsnVe29Cq5rj3knBwB08K99B5suXaF57mTe/2D5vnBt0adCuRsvSi92nqFRX
	 yhg6cUyAYaxlouMmmpj+xV4xl1q5ic9teBKuAUxz5cC26NJFmngUjEOstHxi1jxm/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6PVQxoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51503606A31D;
	Tue,  8 Dec 2026 12:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6PVQxoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA8CF1F0092B;
	Tue,  8 Dec 2026 12:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733130;
	bh=ppEjgwAQ36cvzq3+yX6gmu+yhjKgLODa9V6IJCJ90NE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L6PVQxoWKJKDx75gzH1asKPiOOFfAZn2+VLVWc3tK7QYZFKEd4o5WjaRYfaDfhEiH
	 6zf+jLltlaM34hA0XL7cR+yRLwZFpLpra/Bsm2QHIGYmJc9YmlMJ0AZYEQSi9ze6ut
	 u6zlhiwdUn3GyTFhDELMgW/ddujly7RXVGaMAGYWv1uy6yDr8xe4IpYUD0Y7pbOWOO
	 vxWm+W61puRrh3L4GIcQVdSNl+dyu/WEq4czySY/36m4KA9n5b9TswmJ0xBcCdxLUS
	 TjTsI7b1umRJj5J7lm7nrCPCkZ4WDFoLtXONHZPreE7hPXptXmJJl3B3BppuJeEUaZ
	 70JAFOzrcBsPw==
Date: Tue, 8 Dec 2026 12:32:07 +0000
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Xi Pardee <xi.pardee@linux.intel.com>
Cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Wysocki, Rafael J" <rafael.j.wysocki@intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	tfiga@chromium.org
Subject: Re: [PATCH v4 0/3] platform/x86/intel/pmc: Disable ACPI PM timer
 during suspend on PTL
Message-ID: <axf4x2mHD5PF5oQ9@google.com>
References: <20261119030117.3943303-1-tzungbi@kernel.org>
 <eb6167ad-796f-4867-8ce9-c5a7494e4eaa@linux.intel.com>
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
In-Reply-To: <eb6167ad-796f-4867-8ce9-c5a7494e4eaa@linux.intel.com>

On Mon, Dec 07, 2026 at 04:57:12PM -0800, Xi Pardee wrote:
> Since the series adds a hook to the ACPI PM timer clocksource suspend/resume
> path and touches include/linux/acpi_pmtmr.h, please Cc Rafael (added here),
> who may have other suggestions, and the clocksource maintainers on the next
> version. scripts/get_maintainer.pl on each patch will give you the full
> list.

Realized why v4 didn't send to clocksource maintainers as the series only
changes a header include/linux/acpi_pmtmr.h.

$ ./scripts/get_maintainer.pl include/linux/acpi_pmtmr.h 
"Rafael J. Wysocki" <rafael.j.wysocki@intel.com> (commit_signer:1/1=100%)
Randy Dunlap <rdunlap@infradead.org> (commit_signer:1/1=100%,authored:1/1=100%,added_lines:6/6=100%,removed_lines:4/4=100%)
linux-kernel@vger.kernel.org (open list)

$ ./scripts/get_maintainer.pl drivers/clocksource/
Daniel Lezcano <daniel.lezcano@kernel.org> (maintainer:CLOCKSOURCE, CLOCKEVENT DRIVERS)
Thomas Gleixner <tglx@kernel.org> (maintainer:CLOCKSOURCE, CLOCKEVENT DRIVERS)
linux-kernel@vger.kernel.org (open list:CLOCKSOURCE, CLOCKEVENT DRIVERS)
CLOCKSOURCE, CLOCKEVENT DRIVERS status: Supported

Also sent v5[1] to clocksource maintainers.

[1] https://lore.kernel.org/all/20261208122218.1180301-1-tzungbi@kernel.org
