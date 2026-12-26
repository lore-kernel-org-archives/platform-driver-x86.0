Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323915;
	b=PtRCUHlBDHZK857I5JCIsc+iD5+RirfZpIolrHQLcjk0J4F5wR9R+3CVu4fAcZciTBNa
	 +hHRD6U81XiYDbQuuazoUE88Tpm0d70xbdru6j7tQFH58uzNaK/qVsL90NHa1ggci2IPk
	 1FHOHM97XHV5Fh3TjHe/E9GXHraej+wkOt15qRSUjbPE7PWYGzsd2p6rShJ7zjTYldfnM
	 35k33WgrjONlRtBmwuI63fjp6fXdOuTxiG2l5gjfc8FfCjYEbdpD0/GYX/ChhpsuO1BYW
	 qfvk5VXF3PL4aLveqfghvbah8kyi8Q52Tz9PaJlNlrOIfoq6yowEnbrHim+iCoqgrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
	b=hkFicygNskAYdiIiX6qccgVVPnxjw+GVUD2ny2+I/aZP48bl/yM99W2VZAh760l6aY+V
	 Tnr/UUuBrK3xblokB+h4EUJbvpyrT7iiXt7YbgtzV0krbEFC+VeYa8UkTvnlh6g3Ot8Cf
	 41kQ4aKDQO/xksgWIGZsYcUKktfibceLMVGNssDjUKeKhyVXEzyshXq6heTHpWyiFxEHv
	 FBQPqBZmZu2BgBusENHmENcXMO/0kuKSuy96WIC/p8KBMNFDWBwoWUZUSddd7qYcldTeY
	 imckMscxB4bfBnSOm2GWA4c6HXDaDyYrHAGZ+YhsuBgyBaJYBojM0Yv+gucaTOTP0tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QuR/vh6h";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9BE606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 22:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuR/vh6h
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10032223eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 14:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323914; x=1798928714; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
        b=QuR/vh6hb3gpis4bw7IMtAAu5x/gdu4MTloCgPyUtfmGujAlMoqHo+CI+3iYAGdbqM
         IgfCA6cZmqiTW0/vqgcMZf3rPeCEMgvPx2zaR9fWhsP+6iB9b43sKBf3J1p1y3WDoVlY
         A9jUWkHHJX4994+13rlbn1/0CdxADjmh1esuuIjCtXIKWuh7P6qwP9Z+6u74fm4CPU/L
         1kQA/lDr3kLt7vMy/hNq2oSsK9ICLBZ0H59wcoQvUgWblIyHPu0PwjY4rg2UGT1Zfiy7
         NbEO3Z0g9soMRRjV20C0Ahkf7FiXnGXyQf+zl1p7J7CwbedYUjfHVGk/GmWfXgeYmUxH
         hkQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323914; x=1798928714;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
        b=gFS8O715ZDC7OPvrW282ox6Mij7IIDwpTO14l44fxFyaP2UGlyBZCihHear1o0Fk05
         y3s4hOmrtSnMjha+nLZjvoVgXRI/tlZcdKic0okZF/DaGQ1v270HnMWXw6MZOQPK8mnM
         dmDJ5sELxDkhhOF4a8fFI9j9qrMLcHQo6wZK4GzM9i9A6haNMLagZkuFhOe5Fz26n4ho
         bXdhDlFg9j8N/15+TUxDZDrjMIrAM0fHCcKZhPLXE+8XJscojazH6ReyKvVPqfzeDOSm
         GctaYRUQjMteuXuBWtmwbWEjpvxHr3dKe3s1HRoG0I7ZlcqhUwPYsTc9mpfmFbcSTjJp
         BK5Q==
X-Forwarded-Encrypted: i=1; AL+hErFOKp60jrcVgHR2zfojh6zFHsSp7u3UO6O9etkwqMRyi/W63r5XSgJwg1yLB3PhCFFRPMdO8I+77tj95+zTMdbBKbD2@vger.kernel.org
X-Gm-Message-State: AB4q+uEYR+KBgeFRCidwBibOKiw3FQbIJYN5iSTvWESHjCB6XVoTVkpg
	keTY9WiYGCsvML40wrIGznT9zHjqU3qvfGUF6Atd181fx1O4mOeh4A7+
X-Gm-Gg: AZFdTZcIfSAmWvjVGlq43842LPg3s3vivZ2siZ/1fCt2oSg/64Gg7FjCR6qTjQXJeIw
	k/Qqk8kVlICm0rjE9IFNaoBHr67EPTretW34VOu1nOVGXd83JWvlAG3qWG592xN5DxQ3XNxuHAK
	9BI/8pPDwmZ5/eXi3Bsi4ZBZpgraYCBPm12IJMQrEzkQa1DGHvDQDIT0HgscAlIHqHftfDxn6Kz
	Y++8YpssWiWo/Fb3cN4AQY3g70Oetp1cuPXq1JbwIC1s8A1U4USepI9+kL/H+cEm8wKecqpZl+W
	1CeRixoMiGRXOgBmWsXV7dVbeTeBTLSlUKx/Ogy870LdXy9Vdi0+PTf2kv4G5kO9fYo1qHLIYJB
	pVrURq+dzszt0BFo68vRVyPRiBm3jnwl3CtL86nxPDbuTysZoa3orGNu9SV2ZKKhlf56j/KVZCA
	36EMZhcansNK5QmQXk3m2/lZkRQq7V+00ysmiqUOXjN0mpduvrKOfi+Xg/fq4cFZKU+0YtDsihl
	9aStkNoBbif0fgL+YSJa5mZV83CZcTWz6sKcdbrIwAji6aDMUxe1v6nUs+cs54KVNQJXHBhFrIR
	hGn8lnmyu8zTU4e5M5EY/XIuj2Fe9cA0Aiw7KXKDf/rlWdqbQkitIequGpystexqXkFWVLl5oWv
	x80XrlbOhGq+/AA==
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr18068685eec.1.1798323913863;
        Sat, 26 Dec 2026 14:25:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm42631994eec.1.2026.12.26.14.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:25:13 -0800 (PST)
Date: Sat, 26 Dec 2026 14:25:12 -0800
Message-ID: <aae33d9b86ed44c6147cc178167e2459@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org,
	mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 0/3] platform/x86: Yoga Book headset detection and haptics
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Maurizio,

On Fri, Dec 25, 2026 at 12:29:32AM +0100, Maurizio Casciano wrote:
> The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
> and actuator properties for two DRV2604 devices enumerated by ACPI.
> The companion ASoC series uses the headset detector.

On patch 1, adding optional_gpio_irq with implicit IRQ-trigger side
effects to work around x86-android-tablets not supporting -EPROBE_DEFER
looks like the wrong layer. x86-android-tablets already relies on
dev_info->modules to preload required providers, and if real probe
deferral is needed it should be converted away from
platform_create_bundle() and __init annotations instead of adding
per-client opt-out flags.

On patch 3, I agree with Rong that adding a new built-in arch_initcall
driver with an I2C bus notifier and an XArray just for one Yoga Book
model is too much. Unless the DRV2604 ACPI nodes define _PS0/_PS3
methods or power resources needed to power the chips, we can suppress
their ACPI enumeration on YB1-X91 in drivers/acpi/x86/utils.c and
instantiate both clients declaratively in x86-android-tablets/lenovo.c
using the Cherryview GPIO software nodes. Otherwise, attaching the
properties from x86-android-tablets/lenovo.c or lenovo/yogabook.c and
calling device_reprobe() would still keep this modular without a new
built-in driver.

Please wait for Hans or Ilpo to weigh in on where they want this to
live before sending another revision.

Thanks.

-- 
Dmitry
