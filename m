Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544383;
	b=1vf8NdNbbvE7CngMBRUZgp5XJr2M2cz9NAlOqhFohCTqESNZ8CaavsbCKIEVhTBt8pxL
	 AddR3yyOftdasUF6Wo7qV4J0Hv8YZ019iy+jrsuUNj8xIj8kJf8EZon0xLxdX6DHuIx0C
	 YntwOgkQOvBH7zfxH6W/HPXqvKl/9f4s6FJmIQMRpPwmZhWNVw0BkK+67VQ6MYw3yL0JQ
	 EqrwHW2csCpJSONUO2pgtqGoQHgZKtNtIkPOuuKKakU3X2ag/0mdG1LYceL/Flejjh30r
	 3oxS9kOEm5vbTS367qJnC+2dYlnfQe+WWHCcupjFNX8CWmOuLAsD/81tMOm3aNQJgJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+pIy/8yiORHvvQl3xJF246oyeJzDMEujHFoz2h4qRgA=;
	b=pBsu679dUbEbmR2JZfSoucOLcWEO3cYpzcT/M/q4pgIap1X92Q6UITMTMDatjDkcPnfG
	 YS30eZmQlKxNcBDE8A4aZKAwr7PcX6oPY+ANmqfjcWzCUNa/zLgzh2OwcoZlTfS4YjUPJ
	 GNcTfTde9sVaYNJbx0jCMOXwQ3O15vtfluHQNSbpZ+7wpk3U3oHvtzFCkD/jGWeNdZOty
	 +UzcKIT+aXyTA77BtJzwQXWwWtmn9HbzX9UrcehAUYrtje+bf27Ru3a4gHA5P69bfD0qO
	 /8Rn/O+0Z0uLWfCsMaK6ywu/WX8hFaPvRzFn9Ffz2MEZoTo9BHyxGoh4hGP6qjr3V5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xH7GuUpy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E069606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E069606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xH7GuUpy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1865215f8f.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 03:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544382; x=1799149182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pIy/8yiORHvvQl3xJF246oyeJzDMEujHFoz2h4qRgA=;
        b=xH7GuUpy+NZwnQ2UOg8W9uqWbjFgNpg6Cy/JSyiYM+78GPUg0KQCcFwI6u4tgvTodc
         9OfM+znv7lENB4VE21nEWYpcQisNV3mbG83H/EFiYtZuVzvavV1SnUsUOHgsyivzUF6v
         d/pUSNpVhcxu04L1kv+4vET2eFDEtpk1nuTsJRuX5acLloGB8bNjeLOWF+5tgNzL2hcP
         9f5bTb3rUZLJdiiiY6UJUD03Mb2m4yrLdsnTPxcqYrJBFDnD8iZtqi+wF+4tN7iazAgq
         WX7QYOlqrZNA9gsoG4b5JYEw1bJG1FJrvDafhOsejEBW3YgMthJeLijGuhs8gvVPGUj4
         uUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544382; x=1799149182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pIy/8yiORHvvQl3xJF246oyeJzDMEujHFoz2h4qRgA=;
        b=tBvZh+R1Bcs+I42fL6iRNP8Ynn5QOOzn9eBG80ueiXoLH/txC+41xkHCEXrXi/FMCo
         lDpG7/ZL4+DFl+nh0LhHT8XcV+U70RZIe0u+TfOEiC/X6HHmSutp+7YEunZWBWjQSmo+
         wFwCKMCuuRxINfugg8d9Hg4zwdVwMSBToiFalqL36vccyEoab+TFmHnfDHT+z2wPdEhA
         BYGhtFdawtECAv68650gY0Z8cvA3K2Orz7yy+rl7e702/y0LoPDWlusj/Ejiz0rZazh4
         aNRW4MdCnFuRicZNwnBrcRe3ENtR4mekbOEmVOMV4YOt6wXd5Vbdu9lNml59kh12c3dA
         uEuw==
X-Gm-Message-State: AB4q+uHRH9dE2z/1tk40Vj8FaeB320yPR9b6Rh6Sn8JHCRcyxoPluwWA
	ZR1h/jzvYkxgZn07xrM4brQAdfY2A+bJXdgAhBIOHWfB+LkUwCqGLvFq
X-Gm-Gg: AZFdTZcqfAesgVQuiEi4deCIijqsLHd1+jRjfoEEwi4wVnylWANPtaEBGqE1tdiSBrv
	5Qc1tywdchh3khfm6cmjTjlqkvgOV4i1pqAV7jJ6a77pF6U9zq/3rzIYlhILW6udiE30CC4bRgJ
	IpREZu9TxRAsbWQoN9hhY3AwVdqc6LBwP+sj5EG6CDw2EVOjNsqCUEG9dpI6LlOKBiTsC/dSPqP
	nHh7uIVXNrH/8HKp5l3FJqy6RMgo8oKgYEKgPw0IeMs/SNNPDEAfHpr0zMDBQFxeSAONckOxlhc
	Pmg1uZgbHmyYR9KbbY8Isk05Vqmc/JcgDu/qcBuXiepQ1+kpMangiP1CqO4/qZ/fXaICIBd+287
	wbm3eZ+Xraf5XIYPHutyhrEhn+dlzVXHUj/oIyMRmclyUjEITIONWn4COYOFuMuXQGlDDWRo564
	lyECDSNnEV4E/O4Y30SMYqT80oDSJZc3N7KP5c6oKxQKSA0WTz+Exaoo+7NXa8QepbLYWbMw9Qv
	Yr0ha9m3skccDDpetGlFBXe1KF+KkbDcZm/sQsjiCk9qBg1EQ4vEGQwJQheI0k7buMKARiQw9eP
	bWNy4S5SS94gU9V35jNRahBVP+L1Fl6jidZUw5yM+dd40Ss7S0rQ9crIMe+MVABwY0m71Upxj6P
	tx2jCMBUuTC0BofR5sIhSwjFYxb5T9w==
X-Received: by 2002:a5d:618c:0:b0:4ed:b752:f36e with SMTP id ffacd0b85a97d-4f00def1e92mr31750354f8f.40.1798544381701;
        Tue, 29 Dec 2026 03:39:41 -0800 (PST)
Received: from msi ([90.156.193.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm63797581f8f.58.2026.12.29.03.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:39:41 -0800 (PST)
From: Jahongir Qurbonov <qurbonovjahongir17@gmail.com>
To: Nikita Kravets <teackot@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: msi-ec: Add MSI GP66 Leopard 11UG EC firmware
Date: Tue, 29 Dec 2026 16:39:35 +0500
Message-ID: <20261229113935.664553-1-qurbonovjahongir17@gmail.com>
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

Add EC firmware version 1543EMS1.115 (MSI GP66 Leopard 11UG, board
MS-1543) to the list of firmwares handled by CONF14. The driver
currently refuses to load on this laptop:

  msi_ec: Firmware version is not supported: '1543EMS1.115'

The out-of-tree msi-ec driver supports the 1543EMS1.1xx firmware family
in CONF_G2_2. The charge control, webcam, cooler boost, shift mode, fan
mode and super battery addresses there match CONF14. The fan speed and
LED addresses and the fn_win_swap polarity differ, but this driver only
uses the charge control settings.

Tested on a GP66 Leopard 11UG with EC firmware 1543EMS1.115 and BIOS
E1543IMS.323, with this driver built against 7.0: the module loads, and
with an end threshold of 60 the battery does not charge at 85% with AC
connected. Charging starts after the threshold is set back to 100.

Assisted-by: LLM
Signed-off-by: Jahongir Qurbonov <qurbonovjahongir17@gmail.com>
---
An LLM (Claude Code) found the unsupported firmware message in the
kernel log, wrote the one-line change, the changelog and the test script.
I ran the script on my laptop; the LLM read the battery state from sysfs.

For the 7.0 build, the test copy used the older battery hook function
names and <linux/mod_devicetable.h>.

 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index aad2fbd..9fb520c 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1140,6 +1140,7 @@ static const char * const ALLOWED_FW_14[] __initconst = {
 	"182LIMS1.108", // Vector A18 HX A9WHG
 	"182LIMS1.111", // MSI Raider A18 HX A9WJG / Vector A18 HX A9WHG
 	"182KIMS1.113", // Raider A18 HX A7VIG
+	"1543EMS1.115", // MSI GP66 Leopard 11UG
 	NULL
 };
 
-- 
2.53.0

