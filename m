Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283158;
	b=BDmjcop6bJ/xpHQ78fppCq4Ppq4atksfRh10KxUDR63j7d2M49+chdlEmIGKkEElpkkF
	 zfhLoUQDHOm79PtYOFwWBRbsifV/9zOtibdCeT38NegLnr5LFpBZo83Z0Otn7t9u61ck4
	 PrfPMEodVRhXKHZ9xQSHWy/xihlAEy8AeVivc48QYodzUuNYgfTGvFsfbFO+Yv4cYhWTC
	 LQl0F3FVlQATnlPtzXdFFT3QbPBQXpfLxI1t+Ek3Ylv9zspvvngHQncyGjy3VvJPuEdxJ
	 i9GlYW+Cy+jEfwHZWF7FvN9J/emm1zy9jk3QjYYPQTOYq7bmzahwb2xvibSGAPzZiOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZADTZGXuwzy4gM+xn9kx+iXj6GtTXMFGj5oxZnfrUio=;
	b=axA5mAD+WJa85L6D2nZpuEyy/9gCBTrldZpUfGKjZ43cPtQR1WTzzrH5uqsvXgRYzQyA
	 t0lnGeK2u5YRcasnravs1tKKzAiph4VwqjzVarttz5UpVtJFc9Fjlxeu74hUE/lT7XlvG
	 RmmRkcJoXxvUm8N1OOxp7ftmAQE7frCMQpwaReBfqJUB5PLF2nnzZXOHJV3K4Qf7EngcB
	 rKl/HcFQiGdllXr8DG4wLQ9rOyP//3mnN+v4rM2oUvL2d9bsKONG/0XvA9ikDJgLejBd8
	 jQsIYM1sxnAE20KOkKWfUDBo5J00JXryFomf7jXAn7ztNGr+r2e1ZdhTSsLmx7crdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCpgkXNd;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD76606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 21:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCpgkXNd
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so8267890eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 13:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283157; x=1797887957; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZADTZGXuwzy4gM+xn9kx+iXj6GtTXMFGj5oxZnfrUio=;
        b=CCpgkXNdcX/btaFUBOZtVLjIwLKuPLrbht2oAcCGYqawwmthN9FLo3PwpqJy/HRJpo
         hBbz6h7sm1phcs/73hqWH9w9dQuocylx6TULZXiuAtyd48MWVAQghwLVN7j+oz4YivkB
         eMxNJ6b43GpdplTn08mwR6EZvi/I+vUi62CIrRTZBphLCZqG6WF6VVxJAMJaGMuqVh1h
         Tgdm9wJRIhtY+THdqMkz87rWYcRWa/j6G2q+9TqJbrkuUSS8PSB3r//7x8uipLnyjzMc
         6yxnqAye7YzvaVzZZn7ZiPyEu4w9eiJxWi+iRpMHjoLsAuLw9e3oBN9OylaDstchQz6y
         KOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283157; x=1797887957;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZADTZGXuwzy4gM+xn9kx+iXj6GtTXMFGj5oxZnfrUio=;
        b=qTR4oBrp6sUiKlRbNWHm+hVNGEY/bQlfJByynCwaD6oxBbI0eCyKOxEzI5jO7Zgii2
         5soEV+rbYwE2nFdnztVecd/VoSJEkIuYBXm+mBVdfiIWE5P1vRDtVDf1NCIncJ6tWed+
         GgCrtSZp22FWNO+k7EE5mnsJkagvgVzU14uRSxvf8WMr26GlWWz1k6bszd90mCcobPbV
         wl7bhoqvKfJrP6Sga1oVYNDiTiA3UaJ6Ur4vjA3cZcBg4XLrA272n9q/TeJ1AZeoJRnw
         yjrvdEud3DRaZpmdfqErrPfi2TqF6DXsgKPCOGC4M4BIbgQJzd0OiDr44uEysBA2lkbF
         OijQ==
X-Forwarded-Encrypted: i=1; AL+hErH9ds01SPHVRWIAWWaaTn/YI1YUF62En6y0Efllf0Vf3eh/O3eD8fGYXjFarKgBEfiJByGE2NHP3NjBC71WMuZv3a/K@vger.kernel.org
X-Gm-Message-State: APuU4Z+qIDjGahtl/tzCeHJkScDIxGMSVPRy4pDLELSlmdHiuh0VAvVh
	6VrfxwPp7t/4gNmjIIrJpXpNNPnrBJobg5De9h2zGiDWT4pSQbuXq0r0
X-Gm-Gg: AZFdTZfNzVS/KB3IUQlQbypwS028i2UGierJc6IbYOSbMGx+WbXVhKwoMxtFu5UygTA
	thSFUe3G6P53p/3ZtoLUvH1vHArtQxbv2dhS8ElOXF1mt0986JgfIzsJviCk7D31p3oCuoOvUWn
	QZu4JsRuBzbnDyXaI9+pCSiiL8+sZhyVP5VmBLvDV94NGcx+F0SLTVjDSRWpaqh9NqxFolTlSRh
	gKlU4lN9ktV2td0hAvrWICJPcd+ZtwC170XT7ym2aZ7MfffTxHM4faH5qdF6HuqQytv4WEgRIjc
	jvum4jvhmEtz85T20scsD8+PvlvbYccFb9Uoq8KJxT7ZXd33sTEIECIrt3eixEjC3N7H0IkgIfP
	Ff1M096WfHvs3PthDo9O/wcKQBh5wdWMYB9wXDFYQuw6kI2miu6t96Ut7mVjf9Iri7HdDt8CCzz
	kxCGC1nnku9SeTs+mC0qKuQ9UZojZYUAPDk0hBbpEkFARvwvX4j3qbSkKxGvfPkBUNSMqmpeEtF
	6YirnrFjlNKuCkJW/8VkNMIOIRaL5M8KbaTJtUlVzs2ozqMVwyWC/q+i7GK744aq17APgsSO/Bc
	FFu1rtpfnjvh8OsgGWoUbQWMXBcQqZUOnIiwnigUuc+jX4sntFGhPhTAyXQXHoyJj36qEYM=
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr9430069eec.9.1797283157066;
        Mon, 14 Dec 2026 13:19:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e2be:b9fa:5707:e0df])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm28536577eec.2.2026.12.14.13.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:19:16 -0800 (PST)
Date: Mon, 14 Dec 2026 13:19:13 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, ibm-acpi-devel@lists.sourceforge.net, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close
 under HOTKEY_POLL
Message-ID: <ayBckqAoeL3pySJS@google.com>
References: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
 <46277884-9dae-4a36-9b02-caaf3501a9ab@app.fastmail.com>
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
In-Reply-To: <46277884-9dae-4a36-9b02-caaf3501a9ab@app.fastmail.com>

Hi Mark,

On Mon, Dec 14, 2026 at 03:20:00PM -0500, Mark Pearson wrote:
> 
> On Sun, Dec 13, 2026, at 8:09 PM, Dmitry Torokhov wrote:
> > 
> > -	tpacpi_inputdev->open = &hotkey_inputdev_open;
> > -	tpacpi_inputdev->close = &hotkey_inputdev_close;
> > +	tpacpi_inputdev->open = hotkey_inputdev_open;
> > +	tpacpi_inputdev->close = hotkey_inputdev_close;
> 
> Minor - but shouldn't this change be mentioned in the changelog. I think
> its an extra fix/correction isn't it?

No, this is a required change for this patch: you can't have &NULL
expression which you'd have if the config is off.

Thanks.

-- 
Dmitry
