Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977756;
	b=zr4RGgbxUyt/ENCHZQU0vj+enf63VCuBk2vEHxkEvrrt4pI3ArnbJepwW5rBBIjJamKU
	 /wBn9EZoSRCyO8R9t5XsD41SLs5HKX4erY0iUL9DQmR3shMW5vPJ4BWPljOOOLozB72fG
	 kNkFXA4AH/nDEq7IklSPEzXNAVXinzxi27Gm4kScLkmN9qhmRUV5hn6lPmipLpD85BDWB
	 e9TclqoumXkC3f/p0Sjk7veRW7SH8Z50sl3E9omzjjerzgUAEIDMR2qFjTJx3Z3YUJT/L
	 enK/jm7tdhzjhhNLzBw4eT9M6Y0WNzt68eo8L4jCOrmBEGcw2fCvZznUV8FLy6onAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=rN6wf9IA5Tg8aRIdECTGiplAj89wEdW/3qPOrb9lz7s=;
	b=Up3sH2AfhEmMzAqZBaMeUi0WrOd1Sxs6sBE9fRQDxrQXYD2gez5sFAINr42lm1aORmJZ
	 JWD9gAaH+2ALxVoqNaT/sfxRcHAQLIoV3pdPKUiKxHwnl2g+X1mw8qYANx4HmZdfn8UXs
	 LTseolSZBIOlL9ZV6m1jDGWtfzuOH7AZtiqgNKRP49OXZfd93HGlBswc+Y5HcdNfZfwh6
	 7NB7g6BPSaWiESsdg1NF2THjNrwGs4NMZJmoAQfCK3x0YaSLi892Ot45c9AuwNoAA7PBq
	 YDdRLuHnQL8/iOg5RecZ2m0gjCpFqq15FKbgGR+XYe8FBR9QCxry+eHF3xijf+J1nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lrYLY7ac;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E633B606A325
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 18:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E633B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lrYLY7ac
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5363c8de563so96428021cf.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 10:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795977755; x=1796582555; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN6wf9IA5Tg8aRIdECTGiplAj89wEdW/3qPOrb9lz7s=;
        b=lrYLY7ac4MKJ+fki2+B4s7Pt60y+sThX2mJqVOGWM3lAf1UhWZdlTYh/YUOfZ3MCH0
         E/Yv6zcQ+Rv5k4Hs89seMGrpAK2+q20BhvB3BZzpPMqJQIqqeyxz6anRd5O/JVR0w1BP
         Wzy3+e4+eyxm9erydWmmUnvLJcRjBndLELXBMa2eMd1YArSQPVzn8/gPJu7ogRv3+M7H
         BsiFAmK/mwy+W1BLBG9FtmINYGpALCMhc9mmIn2jju2HjvIF4i+gKzyNlEpfA/u3NmB5
         dKofh0CIs/VctF8cZLbTsVDIcA7fx0n2mnkVGIDMN7h93+BQH+WT/4J7d4nugevtNhtf
         ev4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977755; x=1796582555;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rN6wf9IA5Tg8aRIdECTGiplAj89wEdW/3qPOrb9lz7s=;
        b=UzAk9wjOXiGvlcqwKXK/39+vnpnJX+BjLn8h8iuXoxaFaN7Sttbikn8EG9ysbyfTas
         6BOXLCfbzE7ikFO3WskABFscME7B4vdBSs2QoCiOI6JrdF0YXsftvNo7cycx4+QvIjiU
         BgHzRxgKlXzR7sKHRPcSXxNF9gbryRZnBJDcyBXemXucSDkwK3iUUyyewa+xjSdb1K6O
         edUGdlVgm610Wq29HBsmkPhgz+h8SJEY8ZBClN5ttwvtiM0waZ8SbS461kIsJjizm4Aa
         mRauIL+6C83smmxESFlpLNS36uKvvWLWWTIbGym4xd1EhZzBRN8HtRRVqpAzAYndgjiy
         CUGQ==
X-Forwarded-Encrypted: i=1; AL+hErGZNUvDbfOAtUe0YsoB0TcNeVdYvapgT24i4djuakhfgRsTQHZdMKzuoKeAv4c/UdEmYp9UrrtR8d7uqQAwsojCT5EB@vger.kernel.org
X-Gm-Message-State: APuU4Z94rvbk1eVUQ4EeWi6qf5DmD8wp8Q99CiHnm/LjRFXzZV1VK56E
	tmmYlRqmBjoKlprhWDPuSLue3UeZcPt80wxYkBN4JWpiTBRRSm99IpIU9uNCfAoL/B+5Fz4HERt
	qGtgCN9c=
X-Gm-Gg: AZFdTZcSMBrlbW7CGWpF5ygw84A+MI14QK+6gsIDAFZUyTnx/3y5pKdE2e6Kyk4056a
	jpLSyrLmwaMSuIzLyczW2O/56uQa+8VIXvt3KGxqFxNIGlHaNqZBnen6XwXErE3ZY/10Td2U+Rb
	3viyfrVytC5FLvh9+n0C2Tnzq+/D4Pc2GBG1zeq3WC1QszYEZx/uHSVvBrj8pWQXZigiCfx2uv+
	Q6uYKeMBZB2zKGWnZMzbETh6PBlpUpKU/yKElG5lvRdsObm4COrn2ia3pzFT7uXiFQuikDMx30/
	tlzT8ga34SMpdShTmEolRpltmBQIF5PT6541kAVqm9+/Mg770JJZT7rIUu/P04aSAiHLQgEtam/
	BetfnGYfePdsURcekAfyjU7MEtNyH67XQYM5l/k1kulLICU+XVCTzw2tv+vwm4gmq7ddvZMbJyV
	uf8+qTBdC6vW91Q54EBF02GEHxajQPcVauViZn4W/eB6xPbuZN/5Qlbq5knNr9qnvDqCkZ/UXwo
	VQ1ja6ioMo0zsOdRJVJNzByf93ulPRiseJGsxyLk48DU2U+Y9lbuHU2N18g7nzpchboL9xWktLv
	4mzklxEws04KSseo8kuFLz3v2wBKICCMVejQ7fPfzg4XxQce4kCOft5gXyic+zY=
X-Received: by 2002:a05:622a:1b10:b0:530:430d:87f7 with SMTP id d75a77b69052e-55d76a713d4mr515682271cf.47.1795977754805;
        Sun, 29 Nov 2026 10:42:34 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7887b610sm257770441cf.23.2026.11.29.10.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:42:34 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Samuel Wheeler <swheel33@gmail.com>, Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Akhil Boyapati <boyakhil978@gmail.com>, Shang En Sim <sim@shangen.org>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111-omnibook-8eb4-v1-1-3127f45cc338@gmail.com>
References: <20261111-omnibook-8eb4-v1-0-3127f45cc338@gmail.com> <20261111-omnibook-8eb4-v1-1-3127f45cc338@gmail.com>
Subject: Re: [PATCH 1/2] platform/x86: hp-wmi: Only use the low byte of the thermal profile
Date: Sun, 29 Nov 2026 13:42:04 -0500
Message-ID: <179597772412.39.14132285344011156605@rizvi.nu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Samuel, Akhil, Hans, and Ilpo,

Corroborating this on an HP OmniBook X Flip Laptop 16-cc0xxx (board HP
8EA2, BIOS Insyde F.07):

- Disassembling SSDT4 shows the same GTPS/STPS layout: GTPS packs the
  active thermal profile in byte 0 ((RDMB(0xC3) & 0x0F) - 1), EC status
  flags in byte 1, and the posture/SAR byte RDMB(0x3D) (clamped to 0x04)
  in byte 2; STPS writes only byte 0 back to EC 0xC3 and calls WPMF().
- On stock 7.2.15, HPWMI_THERMAL_PROFILE_QUERY (0x4c) returns 0x00041101
  in balanced mode, causing /sys/class/platform-profile/platform-profile-1/profile
  to fail with -EINVAL ("platform_profile: Failed to get profile for
  handler hp-wmi").
- Masking to the low byte fixes platform_profile on 8EA2: initial read
  returns "balanced" and round-tripping cool, quiet, performance, and
  balanced all read back cleanly.

Also cross-referencing Akhil Boyapati's earlier patch for board 8C15
(<20261026030658.119596-1-boyakhil978@gmail.com>) and Ilpo's Nov 9
review requesting a named mask with FIELD_GET() and standard if (tp < 0)
error handling (<741290aa-a266-7589-5372-1554d281c632@linux.intel.com>):
I verified the FIELD_GET(HP_THERMAL_PROFILE_MASK, tp) variant on 8EA2 as
well.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Thanks,
Shan Rizvi
