Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067995;
	b=N28QCCOjPrZjVg5/hAYeEdMlraildplbfg2ei+IsCyln2f86gyCCcq5Q/tGlPLfhH0rv
	 O6Zu0iB69OGOHwZzf0qITJB2GlcOlVaHKDO1jOBDPczdRUKh26hVO/agzKtekeDxvd6Yz
	 f4es7uF6n4eddmGdxqiDl3gjUbwfzZ6wgV9FwlrDOD/eU0Rx1JBWnobDOLOs3lG8ZWWbS
	 4YJllsS2b8rJez81piSy8LvEdq6OEQzVLu3PK8TnjZjMb1dpP6gqRmUM3sZ6JOpVZa2TY
	 ZcSlpWpC2+oV2KJKgS2V4xwBiIzTPTnr58oCdzQcWku6EdpYs40Nw8Xp20D0X925+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x9Hsyg085US7IQDHKeyqOpNsecFJSNyBYRXWjqxWc9w=;
	b=Qf1fyCmLhKOnaqxxD/cTlsZg/1pkLq/neDsTak4hb0YutIFCCaZAIBdyPyKqPsR+AlzU
	 viSISGBk9J1ZF2fJSxGtiQyHuBviDHFxsMe2TvGqyEJp4Mv4mVDk53bAKAC83Gmvdd2h2
	 rIScMmvCiqpShm9lz6sPRjzjizBu3IySAHCG8tehYKuv7287ruEQL+IBmt9eOQ3EzREvH
	 Aaa43LSEGDtT5ozXtiAxmMoTgmMXeH8djOW+QUPMPqQ5LrF3UP84Chk0AlkljWyl58MG2
	 Jrx/WcFULPm5NxyizkulUYwuLQ0Qz2rqb7FypcmDnnXhXaMld1PmnmRmYYObx4n03QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab6Eldof;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A51606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 23:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab6Eldof
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1321580f8f.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 15:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067993; x=1798672793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x9Hsyg085US7IQDHKeyqOpNsecFJSNyBYRXWjqxWc9w=;
        b=ab6Eldof4qoAQhallAt5ntpdXIdGA7Nqnob21RDQRkweGS/trIxTCkso4mfKcCflYr
         5rh/ncaMTUabio9dqVLr1FBP+XFUIfQAqrWI61pkz/4CL+YO3YtpFKlCB4MBhx7vi337
         OASkbZMIGilyOVx2rBImcJMl+V2QzBk+PuPasnEv1zZnrMfH/eL+vkSVGQFAk8T7bmTj
         PB8Zx1Cn9esCJl7IOGjCXe/3FDwnURPnm5jDGn/WtyfAGWowV5Dm+J3Y3LH5yOxPNj8E
         mwK2/S8+8Ku2MxjD1iMkM5RLk40Hn0YfUeWEzmokUUoIC/PqmWio9bN6Q4C8HBcsnV+/
         Jt8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067993; x=1798672793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9Hsyg085US7IQDHKeyqOpNsecFJSNyBYRXWjqxWc9w=;
        b=KJmhGf2GRaGCNOi8dka/wrXKqXbx27LVPI25OZl5GWlzFQMPW7lPWKqr35U3i1GK/6
         XMoKFtLywT0kXjFCodcEIPjowJaUosW1pdkTV1izNcc/RFUzF3DUto++iNmLZLeKuXZw
         My/PPFL8lCwt0YwFNe0mbxduey61B64FO7hVX5je+rspbg5ixCpjL4ejOFSkW4sgk6H5
         1RYofhoNkIyHsh+TQ4HZwxnlnwpC0K1LGm2PUzVLW5TO3xvaCLuv6NPmoUvkVfe07MID
         JXgB4Vv+YfPKZwX5rj+lWe/PUEEWpdA2rJRA70yvHSMAvOEjxbB+faXu8wa9ODxl2lFk
         5M4A==
X-Forwarded-Encrypted: i=1; AL+hErHLtm1e4n8k7nhZODYig6lvVSZu19nLTqn/DqG+E4v7aYgTUjqRhxVabe90+e5g7K0+smGaYcuVCxGJvrsYh/k0OpPX@vger.kernel.org
X-Gm-Message-State: AB4q+uGC8EDPbD9luxAPLnRpNcHK6lCZyxriAye2po0oCr59/GTIHLQA
	DqS2DVRuVejx/q1Kx9H9PJOF7QNNCgMH7ErAIKkgp9fUyp5e5iqXZhSx
X-Gm-Gg: AZFdTZdUAteGHf4bM3SskNqtHtmoAZ4uP+QtnMBCEzPFPDfrTUqwZU4Y47EnjR+2Nw8
	O5WcZeCSt3sgWxST+MY4L0wy3lcT/pt4dVr3c0FC7oWfADZWxkHAd0gzfVXRFtMw5f25Y9nT1vu
	6ctN/MTHggTbkxiGh7Ad5AOsV0OvSads4iwCcFD0oW37LAirdHDRMuN5Yco6ozH3LmJt7r0eGva
	5pMhz+t8tDiDY4jynTYFYtlg2Z9iAR2a6A2SjOoNwD2Nar2Qxa4YB3rmQtL1ZvLFGOamaZ7PfcU
	HsCq4L8B4rf3Dog4Cf/JeBwsDn9q++ihy6wyVeiWAzsYlqlirE8eLcfb35TVzP6FRkg5qJxV7ni
	RqouJdGcZMB8pVb1M84Upe6iHkU2YaZreqxaaRj+k5zRf38uAH+HkRWRJGdxlXml9Cnuzz5xVIH
	ttayh59Cuu7hqtTEHiJcAfPm4HRMruMSsTyo5Pts2frXoZn5I75s0Mc13BYebfmb1pbd7jz5/9/
	fpMHm9e+aUG9kZULJfHjDCPbrqihCeoZdJwCeJSyHmykGdXxut/XrY6o5bajwHVuTSvV91v8yM0
	UpYquFudB1WZbP/XKmN+uwIB6MOGLDy0OamdPft4vlRkgmZEXYI/yeUZmPoZj4SScfwdjrjGCSd
	ftOfs8OAOLEjuDR7BQ4x6RxNGuSZVzWaFQW8=
X-Received: by 2002:a05:6000:420e:b0:4f1:5058:e5bc with SMTP id ffacd0b85a97d-4f15058e850mr209061f8f.47.1798067993236;
        Wed, 23 Dec 2026 15:19:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:52 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] platform/x86: x86-android-tablets: Yoga Book haptics and audio
Date: Thu, 24 Dec 2026 00:19:42 +0100
Message-ID: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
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

This series supersedes v3. Please review this version.
https://lore.kernel.org/r/20260829225729.395270-1-mauriziocasciano7@gmail.com/

Provide the missing DRV2604 properties, TS3A227E I2C client and
RT5677 GPIO mappings for the Lenovo Yoga Book YB1-X91F/L.

Changes since v3

- In patch 2, match the switch reference to the codec's nominal
  2.7 V and increase insertion debounce from 90 to 1000 ms.
  This delays jack reporting. Button debounce is unchanged.
- Patches 1 and 3 have no code changes. Move the original Codex
  attribution into the commit messages.

I tested on the X91L with the companion ASoC v3 changes on Linux
7.4. After a cold boot, the switch reported a microphone on both
slow JBL insertions and after replacing a Blukar with the JBL
during s2idle. One play/pause press after resume produced one
press and release. No extra keys appeared in this run.

This small sample does not rule out intermittent failures.
Spurious volume events during unplug at shorter delays remain
a separate issue. I did not test the X91F or microphone capture.

Base commit eab8db4c8fd6cf14372469c2103d80e13bb2327b

With Best Regards,
Maurizio Casciano
