Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556239;
	b=3VQgzx+iQBEyfW4lBM+Em6vP9oG11gTBm1i3mbF/ZYWIhOjUTDOQhHyxwQriOA87cSUn
	 jUq7+s2no4ECzNpOf0E3oZY+Y2CxMB4l7rXzSrWUrFrph8YRz+xd1GpMaTWcnw1HEyafp
	 v4dRv51ToKt7gKoJzyc/9Dna0FlnihlPR/Z9YL4ToebPSh631/P3wINFuEZK962HDpCfN
	 dV7EmPIxyyNTJzDZi7ZGHlToxofb6iQiItx8X0tTSsduIXMU7Ylp+udS+lZVpdmj9tent
	 XZ+i+oC3Wfc5RZ1ayUAFoM+cXFCOpFasnK0B7f441ZSMHGNJ2xRRC5I0qbPsq7vhkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556239;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GN5mdUxoQscSiUxUx1drneHPpWrXajUdqyS3tA0KdBs=;
	b=veZTlJE+cNcVXq6+iucx+PUE3C2TrE3HmecJn9rCWBT3+XC+YNEI96trrKt4rjGwKhpJ
	 qi3I4ULBob2YLPdVWlJZjl1DYlFDw0CWl39Oa0AVrV3B4xMPDcV0wkFHVdD4ifQcV5Qhj
	 SYOoMG1dEGjmT6LEATVp5UF2PPkER0hlyrX9eFOTtKbUuU8lxGUA8nOo3bvxTktz2nloj
	 X293rgiobFJz8FhIJ5JV8ZFQUTFqYiE9n6uispQjkG4EyfYpiQqivhkfmPyhDFoyfPOll
	 sJUS6mRn0K8Xbzj5McVfo8CQ4Owo3iIjB0H/IPM+EN9Rz0ajCHooT1sA/58G3MhyFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2AB606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 14:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so982310966b.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:57:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556237; x=1799161037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GN5mdUxoQscSiUxUx1drneHPpWrXajUdqyS3tA0KdBs=;
        b=jDum/tRX53xcoVahzcW6DEotbPg47qtFZEgZhXYvPkYamoF2756oQnTc8qGPbk+iD7
         flgoRl17UjTEJHhUiBzg4ofaYxwGWb9jbAK884Xog77bRautz0/euPz0xyiSC8ZIZKEK
         NHCxlmOIUCeuqbGjU1TPdZdU8diJyM8IMAccmkn5WAJuWPMgocYEUMnOoLBwejj2zLa7
         ZpXgBTkWozV9w52/LWJXW0pBif0q8x41oN4/bnFuIE91rcE4DJynoEO6rJUmKgvBFVCG
         aAbYo1MqG8/1yRUAcd+7bmLQeX4QSV2YY5o5k64EUpXo2vxm0eAnrAZ0OqqGkqcnjJxF
         5Ccw==
X-Gm-Message-State: AB4q+uEcrUv7GMTc2lqBVzcE+0nljCgv3gpiW58rilMWrFbH2QeJAk7l
	IQ9HCeCCJZbrmuPLduHlWvy6LfFB13ns1TMW103saw8gfZ0VSE663naa8/RkoA==
X-Gm-Gg: AZFdTZdcw/+3oKCiReJbG8CZL/VjBOssxNauKC784Kzg6IVS779f4yYwdnqPYl5Q2Sr
	ZyYOkUax7akprIg/LLOLsQusq5fBWDS2CccH0xRD3y1SyB9G5kG6pgp9E6n3H+gy5bC7TdBe+xC
	1TkCwpzGL0HHRqkaNVRfzn2rIsg16ZtzKJQptqScluVH+6zadBUZmIsqdX7opNKY9wie4c8ZSvq
	DOsDTSNkpfJCg5CpW2zWQy9E2S2s/MblPDuNyrMfQwrNLcmIoTJ29mw7ofVTq5ZgxZiIL0Rwz89
	JoiaVqv5KPbyIIclrzWfNH7UfqzJBGiiD3KaUdHY3m1Z1ZIuCj0MlS8D/Tg6msRuyraRet0MU1f
	U5OwdYx0SYfxEPK/E1yBIQ6OU5UlNi8XHJltfokqu+v+Vh6pXiwEuIU0goKmj/zI4MT+mV3zQlk
	5XCV5sILrY7ye+MyhLyVBQIB6W8tAZmZj1DzBSrsQDLBrw9j4z8Q1vnaIw2pNyo9YbLtZnCslI/
	UiYkgZq5OKiLNLLG6eF5KFl8S0fiRScUEGmXWD1xuHbRD3kTfympHkyLlnzanjflA1dgI/qDLiF
	6lvgQk/kuNp/4LuODPlFBUPRxuwo37oHLzjlTtUv112OXZlzF4b6134r0QrmXB11VY0s9GObkRI
	qVA==
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr1392769966b.0.1798556237100;
        Tue, 29 Dec 2026 06:57:17 -0800 (PST)
Received: from fedora (82-183-24-76.customers.ownit.se. [82.183.24.76])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm858138166b.0.2026.12.29.06.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:57:16 -0800 (PST)
From: Joshua Grisham <josh@joshuagrisham.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: samsung-galaxybook: Skip unchanged charge end threshold
Date: Tue, 29 Dec 2026 15:57:07 +0100
Message-ID: <20261229145707.368069-1-josh@joshuagrisham.com>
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

Writing the same value to charge_control_end_threshold over and over, for
example from a udev rule that runs on battery events, causes the battery
to discharge even though the charger is plugged in. This has been seen on
Galaxy Book3 Ultra (NP960XFH) and Galaxy Book2 Pro (NP950XED).

To avoid this, check the current value first and only write the new value
if it is different.

Tested on a Galaxy Book2 Pro (NP950XED), where the battery now stays at
the threshold with such a udev rule in place.

Reported-by: willmcginnis <40506393+willmcginnis@users.noreply.github.com>
Closes: https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/121
Suggested-by: willmcginnis <40506393+willmcginnis@users.noreply.github.com>
Signed-off-by: Joshua Grisham <josh@joshuagrisham.com>
---
This patch was written with the help of an LLM (Claude). I have reviewed
it and tested it on my own laptop.

 drivers/platform/x86/samsung-galaxybook.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/platform/x86/samsung-galaxybook.c b/drivers/platform/x86/samsung-galaxybook.c
index 9e4f5de0f339..4ef58118790e 100644
--- a/drivers/platform/x86/samsung-galaxybook.c
+++ b/drivers/platform/x86/samsung-galaxybook.c
@@ -476,7 +476,9 @@ static int galaxybook_battery_ext_property_set(struct power_supply *psy,
 					       const union power_supply_propval *val)
 {
 	struct samsung_galaxybook *galaxybook = ext_data;
+	u8 current_value;
 	u8 value;
+	int err;
 
 	if (psp != POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD)
 		return -EINVAL;
@@ -493,6 +495,14 @@ static int galaxybook_battery_ext_property_set(struct power_supply *psy,
 	if (value == 100)
 		value = 0;
 
+	/*
+	 * rewriting the same value repeatedly can drain the battery on AC power;
+	 * only write the value if it is different from the current one
+	 */
+	err = charge_control_end_threshold_acpi_get(galaxybook, &current_value);
+	if (!err && current_value == value)
+		return 0;
+
 	return charge_control_end_threshold_acpi_set(galaxybook, value);
 }
 

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.56.1

