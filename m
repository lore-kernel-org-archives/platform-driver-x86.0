Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148062;
	b=2xKvdC5zLTULH2ADddMCll05x8Mx+bR+LojNW9QPFyggEv2/KC5r7FcXOWKzQiYtVGft
	 z9V7IXAlpJd9s9fnO/J2NEtQkgDCh9N2gR+EaJpd5JTXv/Y13ohTjg/fh6PF4i8+9koql
	 FWvXp6heV0DMljlbvUpcDrfC68gGG+BmripMKdmJ20u4x5EVxJYgSVhaw23o0QvH5stH9
	 TPkPncl9VkG/K8Z/QLBLRWNngM/ZU9g/cQCwsVX6YKIzu2IA/vz2PwBR+lrw5+ncLgl0T
	 4MXWEQwVQzty/6MRCKxr5+1pEgBeIm+pLPQq1ixOXTZdLHFvJ2sEfBGZfyyOrfzQtJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
	b=rBzf0GaGnI2XdqenbBYbfUMMcCcTDL45FJ9zY51MDYxnlQL+N62feugyxZuu3xuhfZf6
	 yu9g7CiewP+qzTTAFYBgVzpT+IC15srLhZAyk1O+qGNQ7FVg8eClZko1JBl3ky2ititFg
	 aLM+DMpxaiAUZfIJYRXkoxHAesvPKB3nMtc5tUkH9b9zKjO8GpPeQykV3urhDbDM3J0LZ
	 sGetiS9boawXMrZq4VYy501C05zlW7WopQrCt/+mM08h24hWwvw1T1s85KB3/peASkgOG
	 e5BLlNKjfgD3jvRflJF3CELFU23KHAidWKUNkFb+inJm+LBgj3l7UJH39tw0Aoix8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3FUcVDy;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CD2606A68F
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 21:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CD2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3FUcVDy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f154008758so377976f8f.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 13:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148060; x=1798752860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
        b=z3FUcVDyqRWILv+TqrJmIo7tTfEwaiAbESSFJmGurVjyY07GC59WiHIy4B31T+8yGZ
         slh4omtLmgPpXu6f67JaSCwgAESIp2BDXY+j+pa8xg8Rme2EPX4vz0FvdEn3nE1F8KlT
         W7Jt8Z4XTi66sOJwI3TMedTICkQKooe0a+KtqSXbZ3YZ7QFcLQEVViNT4lvfo1YzU7ZM
         c9M6XW1noGm7q6MT1iNUQHFfcoLIc2Z9CsO1p367XXZbAGaFPy9yhPY3DigGpGmjPLLa
         D9j7b2oZ4ru1IHw2FUmTPIqIELbgBUvidvQ0EAvhOKmgg0h7RCQf0WDWFhEfRN0a5mCx
         6VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148060; x=1798752860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFoVtcC81y+PGieoWMq6zntgbSBYp2ZjLbOxGzZBtgc=;
        b=uFEXROH3H7wYp1bRKrywhEkOT4CTzxWASlx4wrru6mnlpTNqBF5Ucc7c7rgBAIBXCR
         cQpVWBWjsh6JmSySes2heXdMVdg0GKdLA1neZqr13XMnslDMA8qtbvS6viiAVhYK8nFL
         eX6IiFKJrQvR9hAf/aNYuSFEnsOglM0aKO7LJkm7hzlFAeD6kvIFkrgWcsoMPa5CPAC+
         9J5DYypzDZsX/4p4GyUzMZAgkcpDaXIjh096mqnayzGHvayR10fZKyJOBCWu31CKlvky
         GF57yE+fUc46QnUqHVnq7vC2TM3I2z1PEsSfZX2RM6T75KA+V3n+e4gMbXfjM2Ux0gfo
         shDA==
X-Forwarded-Encrypted: i=1; AL+hErFKHssobk4JPvpamWm/eDIIUBVlZI41xMIPIiuGz5dQuDX4OYJg82GpMdwrkm6AGms/uM4+PLwUIwQO5JPw6yH9pB2z@vger.kernel.org
X-Gm-Message-State: AB4q+uH2FEIAUkIxw50RRcDW+1GFjyyd/SCx4gkWHNJsRPTx4p9bLdfB
	hl55gIZn2Wau4yAlSr0Br5MVnRxH/UUMyh5QWC8b+o4MVemnxwe0s/6hiARJbcbu
X-Gm-Gg: AZFdTZcUgid9wNoanVaYlhyd1Q5L+5lm2Nuu530JRD5rBjyMbt/136vC13jDERbZTkN
	GkrF5a5UFJG4MIxc7u3CF4BoQEDJki2R3/bDCBJJsACEHnz8nQVMJbl6HG8wWApsY/MG890evJ2
	jf6gQjn0DES4t97D7Rs7SwDGJUPfBHy3Z3T4q52JmU/4FGY8Opu8+fW20MgtOcuxigzL8fMNw/v
	ez15+Qiylndl7ohUDFbxCLbRuKh4piQJrzUAwPcy7PDkp/TJBEYlzBM12ReCxpw6fKR6Cu1rb5H
	+6s8sFjY/eFmEcHi3DoT0vIXBIQPnS4qLbyv7fOfSBAzelfo9imL03pcjbHyGkKJQLT/NDdHLXa
	MGRLs4ptEvsuhla0eDVuxhK+pdaWuXse3ScZD+mQ94oCzqcd5oCHWO7J0skvX/LRXjPBDskavqW
	6wiSd9Yu/xwu2vYjaZm8hsN5wcH5tPIKUHTBpIT6+hd4WR6DknGqkXT8z4UlwGzttyUG6i1GWUL
	4iW5GE0d54qR6ZUJ6tyT43OYjhBmzdkF8PdS2IFHvNrewd4xep+qYnYdRnqh2aY1U5TCNSD6zuF
	prkYe7VtbpRwU9AShM0ihr42798aqqRH1cB2J1he0KmlYWyQdQZQfx9nyot8Hh/wD2egsmlBf0E
	rQp7n9J8wqFW7hbGzww2/tHapbTEvfLnTNRY=
X-Received: by 2002:a05:6000:2999:10b0:4eb:a977:cb96 with SMTP id ffacd0b85a97d-4effb7abfe9mr12765693f8f.7.1798148060418;
        Thu, 24 Dec 2026 13:34:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:19 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] platform/x86: Yoga Book headset detection and haptics
Date: Thu, 24 Dec 2026 22:34:10 +0100
Message-ID: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
and properties for two firmware-enumerated DRV2604 actuators.

This series supersedes platform v5 and the standalone Input patch.
https://lore.kernel.org/r/20261224015911.1697193-1-mauriziocasciano7@gmail.com/
https://lore.kernel.org/r/20261224022339.1755098-1-mauriziocasciano7@gmail.com/

Changes since v5

- Keep patch 1 unchanged. Failure to add the optional headset client
  leaves the fuel gauge available. The sound card still needs the
  detector and the tablet probe does not retry missing clients.
- Request pinctrl-cherryview before looking up the jack interrupt
  GPIO. Leave trigger selection to the switch driver.
- As requested by Dmitry Torokhov, supply the actuator properties in
  Lenovo platform code. The built-in helper requires built-in I2C.
  It runs before client probe and holds each GPIO provider reference
  through removal. The unmodified drv260x driver can be modular.
- Set the rated voltage on the two DRV2604L devices. With the
  previous defaults both reported failed auto-calibration even
  though I could feel vibration on both Shift keys.

On a YB1-X91L with a local Linux 7.4 build, both devices bound
to the unmodified drv260x driver using the dummy vbat regulator.
The first status read after GO cleared returned 0xc0 on each
controller. Both retained their calibration through s2idle.
I used automated force-feedback tests and traced each actuator
returning to zero before and after suspend. On a further desktop
boot, I felt vibration on both Shift keys. Regmap traces showed
left Shift drove i2c-DRV2604:01 and right Shift drove :00.

On a separate boot with the companion ASoC changes, the JBL
microphone was detected and play/pause worked before and after
suspend. I tested I2C client removal and provider reference counts
with simulated devices in QEMU. I did not test the X91F.

Sashiko identified issues in previous revisions. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
