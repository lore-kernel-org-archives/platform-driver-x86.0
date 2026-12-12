Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097771;
	b=D1Gq8k0qTGi5wxPJTfYW9m/RhQrU20NELeEQcKOIO2Wqh3h6BPVg5h6MOs/nIIT4da8K
	 hv266chbqKaPtedDm5RRCOE4Gzpt840+LjyRWH3jbkhVOPmv8ezG9Jlw8jgCMJ0sxIpVi
	 v037J9b2whlFgI0GHYos6t5EyOFvuAr2MH5VFkKxeCI6ZA0jjBHZF9lmkdH0p9Jeshisg
	 lzv/sEvu0DBzM65W6FOkkN6Ys75cRhykzGBQzmgjQhfBFS7xXQcwnCKxUORQhUcaDtzLJ
	 2OKLZgoVDDlJaj+erZpOtHIG/3+XNyerHZfHn4+o9P30avE85jDRo3NJsXdlCFZsRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VpNT1kQpnisvUYPJb3QHGC1maaT6D+s6csp1i3KLvkg=;
	b=3ez41SZoH31CCr+BK9SRk+iM9beqhVoQr2lG5tjYIg7HZ5V92SpC4e2JwLb1t1WmxrZZ
	 1ZgIFyB/MvfRzz5s0deDLgfoRNYGunpzKctR2DpY9z1QrGQBmeIN6bi8/2qkl2nLkq7dd
	 I77fk1pRm06Mei2QxdPJ6rrrD8m4H5Rixc0dx/3oZj4VgGHzo9RdeP8GWaOveFe2cu/tq
	 3aI3bdjiJtUkuvlxQsvtJ3HuhVkspMy/CVzjo6i8zIYW5f7bxXOUMxMmoUtIIkkcLfk6L
	 Dknmx+Gk4NE7QuJ33YrAIBQHCg8o4gy/QyTLPmlBBuS0PQjzpTKIWC1bgdrwSBBTb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J79bgtNP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6608E606A327
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6608E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J79bgtNP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so1743145eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097770; x=1797702570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpNT1kQpnisvUYPJb3QHGC1maaT6D+s6csp1i3KLvkg=;
        b=J79bgtNP69JvLP78hOuB23g5hjk3pfLzrsSqimMqA5cUSlKu2+RTcYB7jeXrcIeMma
         +xJ83A9o11Jccq76PifnMApub9VL0F2rXE3VOjRHh4w6/H43+viO7b8025sI4sOtMQok
         q72ntLtysy2chQyfTAhlUoutD5XAVB/jj+aRHM1jROSWXAInEWGYT2MpwCo599n7a9hw
         RF4wH5GYgZ3iEhNmf6+ZzrrsBNj/GG+rnJ3xRy8Q4Ymz8r9JdFFptrN3h2qo4XxMkYrG
         3ZC5F22iiITlXZkwdNJb5Sh24Sy4ElySLl/5iVyWmI5gcNQlM2q/JewVtg9V3xT+9De4
         5CKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097770; x=1797702570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpNT1kQpnisvUYPJb3QHGC1maaT6D+s6csp1i3KLvkg=;
        b=GBZgbB83/0PkHmmDYyfCag7VyH+jQkdQWseQzyA9upLz8KUqgN4g8j4QmSw6/UhLlq
         ze727z8s1n42sn5fVo9FVF1era69/w68grhKihe3UzqjU2yXu+qzWlMtCz2EeQTwqWel
         TLW0IDofmdTtq4Op2pJvcNuxbVfo7b9oz9mSsHL7Z5PZhUcD9B6+dwh6nqhpgs8P4hIs
         BlPy7bKaNCvbNWMeFaDo5WG+fpebZEg0R8/hcbfC+wJagZIlQnkh83ffkvHge2RSjtg6
         GE+7ixzfrNZcke3n/Ej9BBU2L+13hRF+x5QOnnXLGDyyVKPR2HmsmcyJAb5/Rzf13Q2P
         H1iQ==
X-Forwarded-Encrypted: i=1; AL+hErFix+Dm1tJ/vdMda8cL+9c3ptIZPxWNH8olohpicW/qGjl3mkV/pw0YCb+AgkYnkMi7ReYPtq9BlTxM4aQrJgVg4Xf/@vger.kernel.org
X-Gm-Message-State: APuU4Z//yl4MZp6S3L1CSDx23DF4NONJW3NnR00sTS4ImdkQoFynElGz
	Pa0FVaHeBnfQquIK+uXOkZFhIsEGTewGCsODyYemZ1qS9dzn1VRNIKWR
X-Gm-Gg: AZFdTZeJn644XfgzL4bE4ZLwzWRMzFVCMfwKlrwidR+pgd3whK7kROb2RbjxO+M0dvq
	9NhpXplLFCPXc4jJGbNDUvChwRfg0fxZ6ndlyqkYE8pCm510P707m1s2B9UExheY5fvzrr/eivj
	WHNgNDhhx62V06HnTNG1s/41TaOJwMJTsVVl3vBehFri64XpV1Ee723LTuKZqxMfK2XhjrLWMpu
	CSwxJLp7W1sX8bOtSkhyNztI3eEaWfQFj4fWX0Y52fmrP9qLQ4xOCnn170ayCnNjoXhhtigyuTr
	vGkZYjjb3pFk18cXvClQJV4NjqDrnH4yINyP5S/xnvZCtqu+7Qzn0c8d8ZIZ1Ntm692pb5y7Og4
	mUIqp34n00bYxvrrlcRjcxcJ/jMhRph3bAt8O/5wB1PkXu101CrCUZCoTMroxLgMfLjtKR4t/r1
	8OsoWtdsClSFiDoWWnSgNJlwJxlswciQxcrIFUtTShbzytVuJGpnVucGGr/w1H5ybBvgfHZoKD+
	MAV4cPhcmWxOWYW51eZRTJQI7RDXMi8rDSTeKqEJUExbJKpYTx8laxAzjeMCvjz6F4/6FaIzpO5
	FNTorTCULAeyw7+r8EEfNRffeY3J/in71wRHMXPd864adNU0Dy7o6BO7zruCqLJ+Iky8E9n4lo0
	=
X-Received: by 2002:a05:7300:ce85:b0:386:d466:51f1 with SMTP id 5a478bee46e88-389f4879f1bmr2205675eec.4.1797097769603;
        Sat, 12 Dec 2026 09:49:29 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:29 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v5 3/4] platform/x86: hp-wmi: fix boot initialization order for Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:02 +0530
Message-ID: <20261212174803.19785-4-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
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

On Victus 15-fb0xxx (8A3D), hp_wmi_hwmon_init() runs before
thermal_profile_setup(), active_platform_profile is still 0 when
PWM__MODE_AUTO runs on load, It writes 0x3 (PLATFORM_PROFILE_LOW_POWER)
to 0x95 EC offset before thermal_profile_setup() read back causing to
boot as low-power mode.

- fix this regression by reordering thermal_profile_setup() to start
  before hp_wmi_hwmon_init()

commit expects zero regression to other boards.

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 117ed0d33250..73da6a1a37c2 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2852,6 +2852,8 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 			hp_wmi_rfkill2_setup(device);
 	}
 
+	thermal_profile_setup(device);
+
 	err = hp_wmi_hwmon_init();
 
 	if (err < 0)
@@ -2861,8 +2863,6 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 	if (err)
 		return err;
 
-	thermal_profile_setup(device);
-
 	return 0;
 }
 
-- 
2.56.1

