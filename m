Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180557;
	b=QqelNtXFrfc+kYB3z+MV17a24btfssGgi4gnDWwTBH4ec050q97y/GygYP2+jEffiDGa
	 1sWxBwYDP3RlhDfOMntKdHgb6GqWoQTMRdyEuhL7ofKKvS51IhJ5/Kfiqnrnp8zJuQDcK
	 pyyRWp+MphQJaOltvliDxTGBQt7eoMLYBlmX8n5NeGpjcRiO3LUmQOvzI6pXtEAEeCkUj
	 gQytbhZ+kgcrQmvAD47RkiM9PavYPKb7w0Pi/etOoGM18AKzyPrwDNacjnaKUIaqnJDQF
	 doApnBsYDqpY97URdYIRBGiE/gCy1y7wRgUddj59/rbr2R3onPrgNkXrWfMMc7fklzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2MYJu7gXqCFpCWr9ggwYNlqwXJcNnTMPb1lbvTnBIT8=;
	b=dLQtaUKt+0JYYHziOn0NJf3iF/cdh0CmvpKv/MH3og76rCFGUBQ3bssIRhGkbnPRtKON
	 +Ud2oI9gewA+fGFHPGimXMZ4CP0HZVXKZvHQ2K74KLgT1X1MzvWgJ7GUnCL8/AGeOxIsv
	 XjqRxJB6OECMKPnq3wYydcEGVk+kwNK1ijetM/Ea4q4xyEoQfiZzFR8GrB7R3ZMl9jVMc
	 sw9E3RVHmwmZRpUPsVkNswKvDNtxhhVRtolZGXYmy+eItx8sVElSjnFHmZ5dpjaZqNjJQ
	 c/vEUhOC9eRZYn5aEDPrIltN4WvZqdM6gvEEzbw0zrDXO25xtwvrGHPJH2soahzs0Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mf0HY5pe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B8F606A32C;
	Sun, 13 Dec 2026 16:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mf0HY5pe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180557;
	b=3nv5BiyrRv3Q16hZrrOEakGeKTQd+L6IFitM5DH0CEt3v4/fawXvCC3/x4+MsUipl7nv
	 Z2oPz6ccyPERzWD2RB/y0XJg4jMcmj41eoW5dyCLN/AZtq2kTDgdAiu+UzA8jwrLvyKEA
	 cpsErcJe4dixUL4is5JPwsqX9U02OuTrw7YzvIyBfKuvjtvyvpQp6iQ68q5yxZSpSpGEU
	 4OxnDox9+Q384j7VWGPBc1N8/eTYooqO9VhjZzfHFVJdo6T1yq8n5qy29rL24XHqOBSUZ
	 VmnQDu+NHi6rxTzYUI3BSHrXo1CYWoqqwhqPSDzl8N7lV9nFSRly3WnCNHELdNM3cYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2MYJu7gXqCFpCWr9ggwYNlqwXJcNnTMPb1lbvTnBIT8=;
	b=FgsDKprkkkcQkOqmhY7yZci3TW10bl20uRvPoQUszAsX+hZeKV5uDREb/fG3p2cuTVzk
	 TZnUxPX8F+h80fGo9V8RifytShvsbgQ+otXvijhUNQq+iykNchKraokQDKZntjG+SFWZQ
	 HlsCPAH9gQgXVzPL3K8b5xAMwpBLdjEreQoooaalIbOVCWqY6oYZ4+5wHbZfLIvQoXgvK
	 hN+aIBhSwLARsLS3oRk8tuaKhrgyQfMCDNtvLY65Mutpgu3W/LhBrGde+nD1J95ZFPGVo
	 a6T0jYP8eER/ucWnY6OXfMKbCZEJsjuJk4h+Kea2cRPMMU/XJ+Ww7RBQlWoY5o1GfFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE0DF1F01563;
	Sun, 13 Dec 2026 16:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180557;
	bh=2MYJu7gXqCFpCWr9ggwYNlqwXJcNnTMPb1lbvTnBIT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mf0HY5peRDcFtNR3dCuXpa9fSq9/OXdjXX6AfMTb+4vAIdXnqUq0+xaiMQ7x9Qina
	 POG9OFOOYeq4OYhCSBhk19eUtBvvx/9D9X0uJVKFdw66P6tvbLwVE8Mw7xwzkdVf1j
	 c6C4R+7FlhctFUOSJqMkxi9cxoBwnUAYY7oskaijNjz2w0aKcfyQGo+xj9YrhFZ5db
	 kg8bZbIUS/KLGkMBC60P4FMJo8DtnhEr7OiMnp5nglbHIuCDyuCTwVdMrzDe97PdfO
	 J0GcVT9CH0u7rU4gdEaX9do6bLM02aQWP+SEg5WQ3etXvsZf1RsX2ucFeOQBGpiGqV
	 wjD7tcXcpurqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6931A53584;
	Sun, 13 Dec 2026 16:49:16 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 17:49:17 +0100
Subject: [PATCH v2 2/2] platform/asus: asus-wmi: Restore battery charge
 threshold after hibernation
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-asus-wmi-restore-charge-threshold-v2-2-0d87da032862@yandex.ru>
References: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
In-Reply-To: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180555; l=2042;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=HtUhIT5mRGMCLSVSz0tYsCH7s4jfBAHa3iF6qX2ehFY=;
 b=4UWGZOIWU5qqT2KcbeMBBsVOuOOJ7R6dSZjsgXRv859eCNzNC6saAHEPHf5b4qWcJ0YmRR7j0
 Sf+LeVwA3PrDs/w8o5T86VEv7SHXfuE3c3/b9C+rodqi3t1Qh0kSdFP
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

On the ASUS Vivobook 15 M1502YA, the firmware resets the battery charge
control threshold (ASUS_WMI_DEVID_RSOC) across a hibernation (S4) cycle
(normal suspend and poweroff retain it). After resuming from hibernation,
the sysfs attribute charge_control_end_threshold still reports the cached
value, but the battery resumes charging past that threshold until
userspace writes the value again.

Initialize charge_end_threshold to -1 (matching the existing >= 0 check
in charge_control_end_threshold_show()) and re-apply it to
ASUS_WMI_DEVID_RSOC in asus_wmi_restore() when battery_rsoc_available
is set and a valid threshold has been configured.

Tested on an ASUS Vivobook 15 M1502YA: with charge_control_end_threshold
set to 60 at 68% battery on AC power, the battery now remains
"Not charging" after resuming from hibernation instead of switching back
to "Charging".

Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/platform/asus/asus-wmi.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index f5b6d4927..5b7f3e54d 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -1596,7 +1596,7 @@ static DEVICE_ATTR_RW(mcu_powersave);
 /* Battery ********************************************************************/
 
 /* The battery maximum charging percentage */
-static int charge_end_threshold;
+static int charge_end_threshold = -1;
 
 static ssize_t charge_control_end_threshold_store(struct device *dev,
 						  struct device_attribute *attr,
@@ -5482,6 +5482,11 @@ static int asus_wmi_restore(struct device *device)
 	if (asus_wmi_has_fnlock_key(asus))
 		asus_wmi_fnlock_update(asus);
 
+	if (asus->battery_rsoc_available &&
+	    charge_end_threshold >= 0 && charge_end_threshold <= 100)
+		asus_wmi_set_devstate(ASUS_WMI_DEVID_RSOC,
+				      charge_end_threshold, NULL);
+
 	asus_wmi_tablet_mode_get_state(asus);
 	return 0;
 }

-- 
2.56.1


