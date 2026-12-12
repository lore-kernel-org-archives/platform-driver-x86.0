Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101944;
	b=MmzsV8HYRgyWyW/S44tBG8iEIpQNnezqzBXS+7fDzQWROQbeps8jXmcdH++BvqH9uVtn
	 U63OLuGtx44fHHJu8PbpoPHTMpSa++tecjUZ73EOqGQNOE9Wkyz3TqOIbGpCxlCOnuS7r
	 juLbvPx2Irwjig3OUo5DiekXlvjXeg7Pv5yBHUU794ZUe6pCYFh8ChzrrYBDF5MHwYuKP
	 4bYQcPEAVDPa2+zrMCDdLPx70E94q7d2Bv8g7yZ0D3TKz+iO5eRYb0e36h3lCNqUrI3Vl
	 ONGhmHlw2oNiSab9hXPB+bPTWKBQ7bOeBmxfL7Si5XE8UOKUKZ45DPGSPshWenqDGYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101944;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4aXJCerlltmc2D2QOvoqzutXFeFORfYCdtJr18m0SWg=;
	b=opbfKh3LxsjpeLhf5g/ZtTRZTTiOmlKLaP6D4pq8gsgGRdKd3dwIUX7RhUVmVyVm/D9J
	 qJ61NfVon94iCH77ENWkIePN9vm1lr0zByDldFL7+SlTwGHWRanU7wVJLqeaeDjU/xc0M
	 mJ/WEHyhX/AfBDZC1hKJkKg8l9nrkiJtRvd+R5Qvc5OFWMrP43+dweWCe9qm5XWODqcm2
	 VWVWtWoAr1gEpAHTUffIvH0sZ6+/FSivezKWCRZxHHNUonx0ux26u4HbTmPcwhIL4RkT7
	 TSWluNDNL4RXxL+oaueedfqfQXW1zJpOXbAYF2UYRxmXDxKlaF4E6u0B6siHMVwF0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=fail smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=sMvLqy1b;
	arc=none smtp.remote-ip=195.121.94.185
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E40B606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 18:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E40B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=sMvLqy1b
X-KPN-MessageId: 13298f5f-f65e-11f1-964f-005056999439
Received: from smtp.kpnmail.nl (unknown [10.31.155.8])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 13298f5f-f65e-11f1-964f-005056999439;
	Sat, 12 Dec 2026 19:58:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=kpnmail.nl; s=kpnmail01;
	h=mime-version:message-id:date:subject:to:from;
	bh=4aXJCerlltmc2D2QOvoqzutXFeFORfYCdtJr18m0SWg=;
	b=sMvLqy1bWBAQCBBd1bfAUESbPS6QwgyhhYAHvYSNxoo8pZ2mLoAxxIZf2a4tkf2Szy+leAO4QPHRm
	 GcYjSmQiYNwTfyX1p8eusZ6eoYruVZSmZxqxZxrcuLPC8ePUUOU2wnRzviFHd0BIrn4aUUP2RskBu0
	 MJj151nAWdpekjnM=
X-KPN-MID: 33|YOYM+/f15BIvfL9Z+EwLuN72taRwY6GP3fTyTJGVi8vvrC0ljtWCKAPpEbuC+Zg
 9Af1eJAkfxX32TYyBp3uc+iL5arVuvI8JWEC/EGwjdYE=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|Mh8puL0FdcOq7jQX5PLxveeDdTByfHnOz+L4RzZLaYq948k7GkBFINATB11nqNo
 B57bf+pvw28IJR/9jVAhcRg==
Received: from natrium (77-171-66-179.fixed.kpn.net [77.171.66.179])
	by smtp.kpnmail.nl (Halon) with ESMTPSA
	id 1312b02c-f65e-11f1-94f7-00505699d6e5;
	Sat, 12 Dec 2026 19:58:53 +0100 (CET)
From: Jelle van der Waa <jelle@vdwaa.nl>
To: "Lee, Chun-Yi" <jlee@suse.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Jelle van der Waa <jelle@vdwaa.nl>
Subject: [PATCH] platform/x86: acer-wmi: enable hwmon on Aspire A315-510P
Date: Sat, 12 Dec 2026 19:58:28 +0100
Message-ID: <20261212185828.528383-1-jelle@vdwaa.nl>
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

The Acer Aspire A315-510p supports the Acer hwmon interface and reports
CPU and external temperatures.

Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
---
 drivers/platform/x86/acer-wmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 3a018fdf5138..db44a7bc382e 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -654,6 +654,15 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 		},
 		.driver_data = &quirk_acer_travelmate_2490,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Acer Aspire A315-510P",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-510P"),
+		},
+		.driver_data = &quirk_acer_aspire_a315_58g,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "Acer Aspire A315-58G",
-- 
2.56.1

