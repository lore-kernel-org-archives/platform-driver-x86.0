Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377026;
	b=P8sc4urkae9+Fls4klEjN4azdg1JldbA8bbLrqTYy/k42u9JcFPtCawjB+UVzllsNYBk
	 L1uRKWnodEvECTxADYvbLrh1sst3w77f1TI5F3J/0UZv+HsbfDgFCfRJlHnEIugYQh9cS
	 AzzeKgUI05boPZWu5QLMkWRUFlKMkY1h6do0CJ9jRofPVC0HiiPA8Du8S8iES/R4eFxAq
	 +2Ea/zHRXimPk/liWrNIAR+OQ9Citl3GvcYFtyx30A5DMVG6bLZVYEqMBKPZpNZ0JMCcZ
	 whjbgpq4DH5xSsFDWIf/jNSiRSITlCSU/mcxSUUV0lVUpifUnGlDXkp9jMOMwjyjfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
	b=omQ+WzX7CipnpOUwXMOXPrItzao4Y5xSIdAjwjeLEKrf0tp3zlOvADyFFSUtk61m+42i
	 kg6ZCFRLe9OwkeAfriFvmSTzFOzQSSbA8E/0CUmgEiTlEFKCbkqJhsA9exJPAtjdnVwD6
	 jfdB2kP5N3zRNItiO23raeLva9Zs012dFmFAbw5q7Bg+6sG5xb/eWO18tZ9dMuGRNYcQc
	 MmVvlN7uS0v0R0DZqMlZje7gX2FH0/nbmRDwhmprEGO+uS/+20BvBcCiJ1V9BCOda9PTe
	 8a/sa7fPv3ycOBTwb4WB7y567asGbeMpW9ceQ6CgWxdKfPuR6ZZMigt4CDEM3qYlOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIbaNKER;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE48606A321
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE48606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIbaNKER
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so9913345e9.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377024; x=1797981824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
        b=kIbaNKERQFFry90DDQ0Lf41d4fXK7XXBsu2m+b4m/eXXuTKXuLSmSWfnApnzO577fF
         +9MjQl4JhnD4jGHRTcAqRK/hmZGSQzeUNiB6bXoZofZ0rq1PefmY6TGDL4ebwRoGvx8a
         BL5E7PV4C1IEyjCr7LaSL0ZBYmSo/ASBwLfss6SNPdDdpau+jHxpJdzvppOTjvKdH7y2
         TIQRhuO/zEP8F9OqDehaKea2HlxSKwgkfgk5bZ2QmQ3SBnm5UUH9SupFhaDW3iEWmEUh
         iG394ZqIxLIDsNl++mifm7RL/3KXAoPrsm+7dM0fY4jD0uLWt3ayI61SN7hgYAxwfAXd
         Udcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377024; x=1797981824;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
        b=DwxXKTLpJmUyfwcGnwiacg7GZtLlaID6qnqjeUOUtxb7FMfNQgnMSq3/JVqWLY5qJo
         g2PB09s82+MqICuiY1j8zj6VzfRW4bNqOnXReWb0Z2e9uk3ksNBZash31dc/z3SCUTon
         4RC81AZBJoJRX+plRMDsSzXrKWhaMaCCzAb08YOGJHyY71hPXLIx7ecFRh9virnXBkRe
         QJADVyPGJMyQcV12/T1yPipTTAiYibXVVZnmq0m+/HpM//XqXDK9nXRniolVjyA0LNqZ
         L6/YujZq8mzgn8jHIc++qG5Obkv0x+zZNA45yJYMSVYeBhzqIDHpYXfvSOgPNIWP4v1S
         LdZg==
X-Forwarded-Encrypted: i=1; AL+hErFthxznSAb2PGtIRgZtkxth+1gm82PNkRse3sAvrxhpLdfvaHRVQ8zn5V3ca2fOpAB3Ep4aNLVi8TYURaK1wrtuKzla@vger.kernel.org
X-Gm-Message-State: AB4q+uGZfdLqK+EXwERTWySNMn6C+qn0Qqi1J0IhHGW8r6fAxSpvLhWY
	k1rx94HmzCXSJ73Hdf3z5ViIELk02YhL8LnYLZ7W3dY5f9EIlNzmzBRg
X-Gm-Gg: AZFdTZf5V0/fQ77tsYqDgzX4FqwlxDZShF/rFEOhTyJmdiRqVYGqAIH6nN5iGNZ4NPf
	Hhin+pBXtGbxS6Rds5d8z++GSLqdYjqz2ImcB3shqlwhwWlRYfKQuF0A2cW9GwiG742JU6reHU+
	dQwrxZd33oo27/oLuiXvNZ9+poAjBLwCNPC5ixyR1iSCTZQJ9Mwxv5lkd9MLpOPqPRuLh/x3pnf
	8q5VHIuG2hXW1WWkSi3lZn3wl/ameK6qGW9zpJU9mSEIyR1E0F38TTkh+SxM+rVD4NPU3wQBTwR
	wj7F5WcPbk+r+5EE+hZp9DWTPEH8tBXUsvhrL+QUqRuIDHLJ2xl/EqMFXKEKDziEu9L0z0EyQoS
	cp1Grk2B/dkPHVuo858zf7QKi5JRFDHvDUc30DAjqfQ/jme8pAxcdeGLrXbL2v4KYiVqTBziIoA
	hFr8KP+8vF1Ex2v3Gwy4/xJIBdNL4zSXWnAv3uKZbeuRvB0VLWpb5MAhl6YJaFWJFl0epjnVoY+
	7eglFZxBHKw7FM1Tf6Pt13txWUPtEHi0SVlYUxjtOPztC1UGyaGn0LySfWDrdrXia/dkUQJtWri
	7M4pjSJJrTSlxPwVJvCwTlV0RPs6NBE2AvDGCAtiQ/Ex2RuEH7xDi52Z7gf6eDt1u8t0EejE3g0
	5sy+uvWC0ifnWPPVHsusx7sX1aXsGyK86Bkr0fgiJBXRAVvbIU/EhP+i9ows+VgeIYGsXTypkcJ
	ihwmiXiK56nXBR+P9xIFT97e/Z
X-Received: by 2002:a05:600c:34cd:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bd936c6c12mr8453865e9.13.1797377024279;
        Tue, 15 Dec 2026 15:23:44 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:43 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Date: Wed, 16 Dec 2026 00:23:36 +0100
Message-ID: <20261215232341.2420890-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first patch fixes the charge thresholds that the huawei-wmi driver
reports on the Huawei MateBook 16s (CREF-XX) after the battery protection
has been turned off. The other patches add the missing EC features of this
model: the keyboard backlight, the speeds of both fans and the turbo mode.
The last one silences unknown EC events.

Everything is enabled by a DMI quirk for this model only, as I can't test
on others.

The series was tested with 7.4.0-rc5 on a MateBook 16s with an i7-12700H
and BIOS 1.25: on AC and on battery, after suspend (s2idle) and power-off,
and with unbinding and binding the driver.

Christoph Müllner (5):
  platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
  platform/x86: huawei-wmi: Add keyboard backlight support for MateBook
    16s
  platform/x86: huawei-wmi: Add fan speed support for MateBook 16s
  platform/x86: huawei-wmi: Add platform profile support for MateBook
    16s
  platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s

 drivers/platform/x86/Kconfig      |   6 +-
 drivers/platform/x86/huawei-wmi.c | 372 +++++++++++++++++++++++++++++-
 2 files changed, 372 insertions(+), 6 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

