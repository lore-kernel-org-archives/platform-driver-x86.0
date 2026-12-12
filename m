Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106153;
	b=N6AK+nv8e37+RAk0g8NF8VCK3XSOve+d7a6Ffz6xVa+V404q36A/Irym7JY+8WWh+gcY
	 VXzMyYcwizxMZKJ7X6KPu7afc05SaZBxvKkQ5iqOsx2iEegP1Lor9sk3XM57cdKuqewZ/
	 IZ9/m3xAy0XZMRuNkz2TodcoJeaalbK5hLyo9krTkW3vHj5n1dpQXIp+yWNb9j4U7rQNH
	 SCwrqcXBLkF7hzwbWM5lFtYUNwAmJNWxzWM6OkOFkW/FOszS1N/zsmntTE9H66J9VWJDg
	 xJcl3ATEpn40KlwcVaRY8On5gSM9m97t5QGG9V+XwFCyRrFj2PnBkcxhNj7TvIUZlBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106153;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=co4KqfsnclaF6gFFcDpo44pICQpi4MQI+aZRzu8r5IM=;
	b=Fxm1dHlxe1IS8Hw7bcU78oMG8zZcRB4NhiDt9tyUh3KjpoL0sZdnJznn7xwUxYFtua7F
	 F9Q/eVWMODeujdgRkXDxmfY5PnzuPzO28+6kkjiCH3N0f5FSWWO6F9mPQZ1d26zu3NkAQ
	 hx70JQhhfvRXSJ5ZD8lGTyPvx2mbM/cdgFPnbwhn1h5wthdrQBLH0jvcN6xog0khfB7Uy
	 UpcRRFgJwVqycnqrQaTpc/Fps+a3GwagQmhnsFr4zaW+H7WaIhqTxR3BMEfm8w2VZmnGs
	 28EpBHAuaeyD1GhQPyswoVwFUTOqxyNktjMCHd1633DPu3cLO1UsOreSPQRyLadlnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=fail smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=XKn0S48g;
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4EF606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 20:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=XKn0S48g
X-KPN-MessageId: dfd02d00-f667-11f1-8e60-005056992ed3
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id dfd02d00-f667-11f1-8e60-005056992ed3;
	Sat, 12 Dec 2026 21:09:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=kpnmail.nl; s=kpnmail01;
	h=mime-version:message-id:date:subject:to:from;
	bh=co4KqfsnclaF6gFFcDpo44pICQpi4MQI+aZRzu8r5IM=;
	b=XKn0S48glWq2kBYTs4Ei6XZX7lR1ixqm4rnUTmtEr6HTyPjbH+iLzqb0dQwDVmoAAT0/xPs33Or3F
	 o6CiWYQMvTO6V38oF7IEga8SK2jRI2OgZFZRrSp0yQfab4+o616RcB2NszAr8+fUhXxHDKzq7CY84H
	 UvsqEec5OV350+kY=
X-KPN-MID: 33|cuKLRdYV0uaJqIGjuyS9rQMoPdZHt4qwZfK/nEpsdMX0sYVPBko6v2y4G6vJbwP
 NVhpbOYqiHWwktjGcei6z56UTYz01rZLVylZoTi6q0D8=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|FcAF1LfUKGfa9diyjWbnL+08bsi9HpQD3zZ4wcN0XuY28Ww76lZqG/stY8Wr40D
 GWrOXn1XQ09pzsRgi5s4fcw==
Received: from natrium (77-171-66-179.fixed.kpn.net [77.171.66.179])
	by smtp.kpnmail.nl (Halon) with ESMTPSA
	id dfb9771d-f667-11f1-a96a-00505699b758;
	Sat, 12 Dec 2026 21:09:02 +0100 (CET)
From: Jelle van der Waa <jelle@vdwaa.nl>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Jelle van der Waa <jelle@vdwaa.nl>
Subject: [PATCH 1/2] platform/x86: acer-wmi-battery: Remove duplicate DMI entries
Date: Sat, 12 Dec 2026 21:08:58 +0100
Message-ID: <20261212200859.1240297-1-jelle@vdwaa.nl>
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

The "Aspire A315-59" and "Nitro AN517-54" entries were accidentally
added twice.

Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
---
 drivers/platform/x86/acer-wmi-battery.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index 431f1bdc669e..cced9fd95e59 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -339,12 +339,6 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-59"),
 		},
 	},
-	{
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-59"),
-		},
-	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
@@ -375,12 +369,6 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
 		},
 	},
-	{
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
-		},
-	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-- 
2.56.1

