Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914596;
	b=oIMV2BbmKzaKxXf0JZpgbv8ZrM7VoTGnMF0it1mDSuaxTePRf9X+qvPg9it0I/GIq03Z
	 BfrlK2j3paQglVN1ic3e5niKHLSABZDr6VpU626fde/oLnwKaqPQqODbAlyo9bGvvHjSE
	 bogIO+FEcLRJavbTW0zXfiEu+IJX9Pd912kKIxNR6kTaR1OhqHyYaszdym4TGgZTbvaxI
	 oOgT8BM5xJjJsB8dXz3SnDK/ZFvWGUreVn6SxFhm87Pc+CRQILPWKAOCLJpWXd0yO+3tN
	 zad/DqGurSwt5qSNJxe/5KROMnzunyTh0BzYp1UXphK291+DpcbPyKhNAvG7vxZt1ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ik+WJTgdeIqqiHyzDgmGSJw8APcvwIsIHIbVBTF3M7U=;
	b=IqPIeu7hVj+Y3b94up/aJZWD+3CyuLxAptoFiiS9xsVpkezulHeFSNUCMGg2yH2duASr
	 /QryI1JLS5AfWuSwsPwz6sZplOp5kb9nBi1dfsZMn+s5kXHgcvcq63krQyRWg1P7RLQGQ
	 BIgh7iX0gIx0dnUckbQqKkw8fnqBGR1msXMUsL+KWDnAkSPADEniaiESdJk+jftsBSorr
	 ubu3YIDG8AXcCPD/XWcxciij8f5om0p9eCl8waQGOmbOeFnTSM48iex4jwYRH4hbHiuaD
	 oQSAMzSR9RoPeg83c43Wc5HxtIt68oHUGcZCa42VCuGvyEMQH2sY9KKElAT3OXNRg4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C+Lty/5K";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D6B606A327
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 14:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D6B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+Lty/5K
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1126910f8f.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 06:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914595; x=1797519395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ik+WJTgdeIqqiHyzDgmGSJw8APcvwIsIHIbVBTF3M7U=;
        b=C+Lty/5K5xJY9MCGDWeH5Pwq6xwuRnMrSK91LnxUEhEnNssv9Pt+KZtJh7JNvhY7Eh
         SoEBGrVagOAaCSShO1VqKocK1w+unDzmpKa8Yu7oRCEjAVAKETrHlgs/xThrrLeFQWmh
         h3dVp+UcoVgJFaFzn2p9drkORSDn3S6r0ub5Og4unDvYkn5cPAgMr4/pnBAFk/S81Ixr
         81k9EXlllkveytE/7A9rVy66w0tsNiY+d09C5aygrSVr/zPQEfHn+1sMTn65NdcXpZFZ
         8zH/MWLRSi3d6RwOSHf4VQN/BIOZpUrwJ8gyu37L2yXsuuwRJzCbdD+EdoCiDtp4i7SF
         UG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914595; x=1797519395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ik+WJTgdeIqqiHyzDgmGSJw8APcvwIsIHIbVBTF3M7U=;
        b=eXV/ZjsE3dXWEpYUEykXtN0V1ToCFxKpCIxWM32xpTADvU2FKtm4WEqcJ8425mmXE1
         iKb3DO/aR64PWw2xL8jfC8ICMhN1URCQaeq6FSZ2H6EzvYBAYop3kkUNmKfQ9R8NJ87r
         615EDhTBp+iYPELYIVBOM0kONMNIOmCLztPbkvf/WuB2STurqV6KKkcAZMurxBApFSSx
         2hqlAGEGLqY0+PgcfT6Lg6tq8jymo38BUvdzIOoAk+aVvpzsO4esytyZ2M+WZO1MVybs
         /3g54yWWmHRGqu2nHjmODqWvzj/2qHbeheoESgU6q8xIj+thI7cSV5XhM4b7zuUkoSTs
         O8vQ==
X-Gm-Message-State: AB4q+uGIExxAzg1KcbPvPCaluAsC5O9WXvYeT6iy3rOhVzqvXaaVp2lC
	QLar6av3JGgRdNSpxEaB7CEjI/EmVexU+qe+FOT44trpy6jdIBrKCCWZSJsgDlta9jBv+2is
X-Gm-Gg: AZFdTZdQ0DU11ZDNcyuwi4XveopUGONpXfpuG+T2PgZfROXOqBss68XpjFrpXjQ19Rb
	mKOeZLczJ7dg/KQnTiThTD/HqCZq3/6rBd47TsaShoIFifRgg1SutqezPBitom7sqjUX8H7HBG/
	TkyuwYQLvR9m6dTTC9ljNHw+iaGR49pLGgHrUMuhe+rfHUPnWkpej2NR4R1inwSYkxhMWUDkFGQ
	gxjk6tOefEbIJ8dtIfTARUkh1uCKBNnv7+zeHaRXElpFS+iQfBNdyRp27OtVL8ybqFp25KhTzu2
	wAqyq9vcGsFbeC/GcFKVh3UuM9dv85uY5pjl5mRO9kWyTULz3P8qQDScs4Tu0dJpn/YUNTuZZUB
	ahu6sGaLxaLklE0+CGVrhxOy1nGleH0+OgBd6ETJQ1mjSN/AzjufWHzDI1d6FuvYFJ34UjMubSV
	hp6pphownANFMmSUBcwwmPzdkbvbfg3RFa62kXoPV8SqZYRjhjNh1qSlYjp46p0rBqoFJqEQXpK
	RTh0Pbiv1eQ9pSvZEgG/02qO/IajlFTUv88UUNBXLJdxVZ4DIPz+NlRhjzYaxAq0xISwi/Av33B
	DW+4Yw3irqwJQpTJyDBu+Ufb7+WXeA==
X-Received: by 2002:a05:6000:2c08:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4e047e045camr10787880f8f.49.1796914594625;
        Thu, 10 Dec 2026 06:56:34 -0800 (PST)
Received: from archlinux ([83.123.30.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm14113975f8f.58.2026.12.10.06.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:33 -0800 (PST)
From: Martiya Aryan Mehr <martiya.ar@gmail.com>
X-Google-Original-From: Martiya Aryan Mehr <Martiya.ar@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	qby140326@gmail.com,
	ilya.gladyshev@linux.dev,
	bozhenpeng93@gmail.com,
	Martiya Aryan Mehr <Martiya.ar@gmail.com>
Subject: [PATCH v2 0/2] platform/x86: bitland-mifs-wmi: add TM2309 charge-limit support
Date: Thu, 10 Dec 2026 18:25:46 +0330
Message-ID: <20261210145548.28536-1-Martiya.ar@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds per-model feature flags to the Bitland MIFS WMI
driver and exposes the TM2309 battery charge limit through the power
supply CHARGE_TYPES property.

The first patch introduces a supported_features bitmask and uses it
to control optional sysfs attributes and keyboard LED support. The
second patch adds the TM2309 battery interface and exposes Standard
and Long Life charge types on BAT0.

Changes in v2:
- Split the original change into a two-patch series.
- Use a bitmask-based quirk for optional feature support.
- Replace battery protocol magic numbers with named macros.
- Use guard(mutex) and scoped_guard(mutex) for battery locking.
- Remove the dynamic kb_mode probe and use the TM2309 feature quirk
  to hide the unsupported attribute.
- Sort the headers.

Testing:
- Built the in-tree driver against platform-drivers-x86 for-next.
- Tested the charge-limit feature on Xiaomi Redmi Book Pro 16 2024
  (TM2309).
- Verified Standard and Long Life selection through
  /sys/class/power_supply/BAT0/charge_types.
- Confirmed that Long Life enforces the 80% charge limit.

Martiya Aryan Mehr (2):
  platform/x86: bitland-mifs-wmi: add feature flags for attributes
  platform/x86: bitland-mifs-wmi: add TM2309 charge limit support

 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 341 ++++++++++++++++++++++--
 2 files changed, 325 insertions(+), 17 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

