Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958307;
	b=K51n2nPEdsOCEikOF8prP2utxXgaV+FUZ9rprXLJpvA60UhsmRkP/y2Q5AroyyKieM7r
	 0l+S3fasbUHFvG9APH/d8EW4whR9itAvzlMirmSnpR/TTTg3CNoLGT4BpDpbr0ucW5H4r
	 pSoDua9I32TWh213DFtmlYfIHRzqQupqrbAOa8QHK8FWNUjKPGt9U2FAYRL+6EQMq1XoL
	 qjb5DqXFN2i1tKXV8lgyBfVzDW4K7Bbbdi3eqO6BwJ3Ag2tNy8T/Hyqe7UZkF2QbJOO7q
	 uHcMHQpxt+A8HP75A2Ms/ZXPBoMl1Tzpnu/z0lSn0JMYdKO0H7cAbPW+LjXjjPnM8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
	b=W6tkfJ5l06iFrtHkMjHHUVh28hSqHWSLqWegtMGqejvXgE9f1diTt4OkWxyzCxLDNUKI
	 Zf2K1Q9Cf9Ubcn8g+NSQL2JPCejvruOYg/PVTl59wCQCFJxUXaIjnhDdYQTmHAMZwqd1M
	 lG9Os3S+U3lebvQreLXrK71XYa/GHibQmau4izD72bs1mUo/qnoQ7Suy9/S6jWpX+9Ufd
	 xVH9z9QIBiaLvyVnxWuTutwzuJ0Zifd6K0C2xCKOzDNBWn4YFul98t+MZEd8pPymW9Jny
	 6GSHY1OffdqChU/YuWcrkBfLWh+yPo4mCdNFB3XddormVDxLFT3GfEOuqw2WEJFRBbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDQ8vYDB;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FF0606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 16:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDQ8vYDB
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce44d36f097so227916a12.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 08:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958306; x=1798563106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
        b=XDQ8vYDBBa/DDjUzBM+C+BzQYkv/Jf2ZQPBJTcro3rjDYoxE6xOqShrC+/ltbMsxDo
         plJULBixNljdQ28Avls3cScR3SAWr2TTUTLP7XlMzOGiRefytAS4NdRXmYBXDWafZdRQ
         C6eyqL17V/aGGhR/q5JpHHsqumzAwbvCvQJmHmFLzeSVOs4Oxm7DiVdcL2//Yf8Tnhml
         hK9ndPn2B/dTRrTlXVvnpsXtaLWPFqq4ITang9XKsFwBfLSSWRvDe5skFW0ahGFZFsy4
         PB1i+C20pV8LCChrVBLwKMbBwpuCAKrxCY4gT026s/O4JL++W1tdzltOQLELYsKx2Qfw
         rrGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958306; x=1798563106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
        b=sQ5Bm25sJAnAONgkx0fNOJSumU4cY8E1ONle+dsywpMqb7YQfoprtP6TxItib+JqkU
         lY0siTAfJzxge9YltIoWwn9n3pBGY005AcMSi/1Jy1XIW00L7dioJ0P6Ic/UBSR/sSI3
         Oe2FiFxxaDH/uGZhfZjXlDiMHGekkhA2yZlDUjfcK6wlGK9UvkdDn3TPNPHVtIgOIxsY
         bwufBEJua+dIgwQurOYydFtOUj7XU2yhW/Gife3H4/aB+dUEVMs6tw2aFJDmHAmx6vu9
         YDxdmdt+TU/79m+3SvfynrNEFzQsGedL4GVAcAheEcW+8m7z6MWSsjRw0bkn+Jz3ygR9
         7b9A==
X-Forwarded-Encrypted: i=1; AL+hErEGnXgGk/C1DKRE5O1FsvBwtAlxbpMUeV8kflPAGN1FSlCG/OQNDUQ8O0PN92dhVmOA+V3jGXMYmcpedcrk12flt3He@vger.kernel.org
X-Gm-Message-State: AB4q+uHYpzYEpBMzZk9igWJoh6v0z9ilYnVwS8K6XbOxBEKoOSFS/zKc
	K8/ZH1qcO2MQlBHl/DOPr6WE/SyPOx3mw0pzGyVjQq58gPi5uh1en/lF
X-Gm-Gg: AZFdTZc/00eDOKYaYHc3qxqOmbjXrJ8dqmy4tcwdg8wD1MOWRZC6t078YdyTYje6Oe+
	mwPZ+va6lJi+fT8oIgZTFRe9HgqOpTOq0x6pKLPTaKuWNLWWbncVoCEdMNs9f4teAHicVdYpma6
	4M7ZWJoAmSD6ykPIEI5EoamwLiV1qy6niog8K1Sjx46Cn8OaD4JYoDPCCY60JYq4jgbpB5YEiB4
	OsXu5JvHHkqSYq+jUJ6Jmqn/q5P6aDH+Uj8eYvSsd2guk6CJX014YiexJhBD1r/y+wY5cntQ8Lr
	ut3vpfoPEJkL9LqMnRA/33dp0PfdEEDnZwIyarrFyTastItTJCvRCuxEFlDJ8qr1wSlISmzoIjX
	STpvjMaODi5UBCDV7RCZpdeTZdPq1RmkZLvNR+k8jme1VDVu5nqLHuhjUuorBzL5qviTGnh4dWZ
	5h+g3Hm8jeRBfRRYUjeKjLpmsvfWqcTNMH69iveop8nI5QwbodN1ayqAON7Bq//1XAG3O4C58+C
	UBLk5bLL7If9h7i6JwPPyvfiuap9BppLU1inEzx045+skpVC9RM/2Jv59nQpuUfiCHZJuWEuAJE
	dr3shkShb98uJts27q7H24/iWI2siF+tZLLe0IxQIQbfR8iCzusigs0n4ZLEfO6g4JqbmuMbdjP
	0/eZ1U7E7cpOCntmCLg==
X-Received: by 2002:a05:6a21:78c:b0:3e1:4fbc:5ce9 with SMTP id adf61e73a8af0-4306c3788bdmr2797647637.20.1797958305848;
        Tue, 22 Dec 2026 08:51:45 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:51:45 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/4] platform/x86: hp-bioscfg: Fix memory bugs and a hang on unload
Date: Tue, 22 Dec 2026 22:20:36 +0530
Message-ID: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

There are three memory bugs in the Secure Platform Management and password
attributes of hp-bioscfg. The auth token can leak or be used after it is
freed, the password can overflow a buffer, and the sk and kek keys can be
used after they are freed. Most of this happens when two writes run at the
same time. Module unload can also hang if a current_value file is being
written. Only root can write these files.

Patch 1 fixes the hang. It has to come first, because patch 2 takes the
same mutex in more places.

Patch 2 fixes the races on the auth token and the password.

Patch 3 fixes the auth token leak.

Patch 4 fixes sk and kek, which Zhenwen Liang reported.

All of this was tested in QEMU with a fake ACPI device, KASAN, kmemleak
and lockdep. Without the patches, the tests show every bug that they fix.
With the patches, those bugs are gone. It was not tested on HP hardware.

Report: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@google.com

Punnay Sharma (4):
  platform/x86: hp-bioscfg: Fix deadlock on module unload
  platform/x86: hp-bioscfg: Fix races on auth token and password
  platform/x86: hp-bioscfg: Fix auth token leak
  platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and
    kek_store()

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 -
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 -
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  6 ++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 61 +++++++------------
 4 files changed, 28 insertions(+), 44 deletions(-)


base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.56.1

