Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797031177;
	b=GhJBRpo4bwVljhKoSSd7iwKZH5B3nWbsQZtSR947msT/stxTZTiFGnv+9PzukYfVMBKT
	 AZubdO5/CzKgF+M/0rYMv1iNEI+cN8mqukWIT1vFSPmWG32o4q5NvwxIk6WZIFvujr/16
	 4cCk7YlX6BuwOC1BtiFvGK8DmD6kEz5mo+s3/Kvi4j/uc+i1yaJIRvpkp3BYFm6eWJ/ij
	 bSwqU7rZBaMwe7HzbNZNz54mhJyqtwhiQd7G5TpvkeUncrRMaYWY9/L/iuq6JyNJAFx2G
	 sncri5dNfbOYRlYRtW1ePYchhEpqXSfTf8wqexoo3yULEmuCDKrc83hxOPiai8O6xqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031177;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wVaJ/16EzsMFA1pJ+5BpF1wUfiMxngxFgj9ab1cojU4=;
	b=D5BS2ToMb0pnrcTuIIMaHNh/NQFm2RfH9I494tfLWumXTIz/WZh+/WIWylgWFv6q1Wxd
	 soaN7/qfBKTWW34uTubf7mdI8IxjPy/3qclnS3zyLO56zCcst/gRy13BrdPBJw5oPZZ3W
	 NZ7QWtgT5akimUTloeJMCx67qqbXArCqQVF4X2rrMOvMTjMskhtLOfX1qxtyQEDnYm7jw
	 LAq3p9Lpg4hnntgBRB4vRWHrs8MPWo85ErQ7aT3Poe9lVEKHBvsk1ZsBEwr+MRvN0WFER
	 GaPcaRYfewruex50HDj+ULYH8pq47vdYGyjDvkHg7YTVVl/xcbFZrg5+DY58ttUbZCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJVKC8UQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07905606A31A;
	Fri, 11 Dec 2026 23:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJVKC8UQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797031176;
	b=ltZAZUYotgbl9MtKfbwwHLKLpzhhBhJn+euBhltoi0ygnCD7LDYT3ih/6l5/JMN/sjuf
	 LmZxG84NmZ4R8xq0ofASX3ZZAKuM9p+6gMQ65cZiW4oVh7SdD4owU7SyjTrBe/kyCIgXu
	 BVZjjGSnADgwMQoJZuGA3Jr9f2ex0Sw0CM/hQfw42WbPmZ5pY/L90WWt/MT+mUBkoFPzA
	 ZeB/EZn0Nx1klhQjXYEFlIeEl0FO2uCS3kXOaBz+awzgr/UFPeHdlDXF/GHj5QiPYw5YK
	 p54I0W4EQSkZFL1SW/z/LoebllGcLJoTeEY+9rREKZIfNzZITZll309SByi9adO7zvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797031176;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wVaJ/16EzsMFA1pJ+5BpF1wUfiMxngxFgj9ab1cojU4=;
	b=QrgUj/HZ40jrOzk6OxsuynkyC8corUBQ8Xaq0qOFeSBTPiIUWM12vlnqo+rcmhDOnoiC
	 JpxTXgLdF8y6cCaUMmJiz0vuqpwsl9mPVEycLPg49Wmc2DGq6jmqW/Eo/LEzOw1+q8zng
	 sqDFiJQzvDu+UnKj21UjfYhA4YqULHy7Rwad/WA93aQQxUsVSS5DJvP5ZiQPlHMZ3ehWQ
	 +BSOF3x7IcV4UVocQfuAMO9LM7Pmu2e7mUUb3UTWIhdc4cHzubpRrpmAPgO6WK6IEqRxU
	 35UKyTPKp09mT0/P4ytdBTEf/C9kMxNBIe+RspvZ269FbfNKi4bb809xRE/ApgaNuZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BC641F01563;
	Fri, 11 Dec 2026 23:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797031176;
	bh=wVaJ/16EzsMFA1pJ+5BpF1wUfiMxngxFgj9ab1cojU4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SJVKC8UQPFaAXIKBCrhCe9zeZv5h4s7nQtyYRu5kZ5WxsKgOHXDtAE8UZW4MFROzL
	 R09Uf4PrJ3tQwTqBitI/wkU0z3iBeXv88yvVdt9CPEoS2GC0UFKneNJXJF37An2sKu
	 dzmDe77q45pBhkdRl3LE31WxEFSbl0nwyoTHMGbHNpT7YMR3M7m/x86BtKxa1slI8+
	 9FGApp9r6nnPD+r7aWdn8BrS6sPt1wQLxrwIoSwze3+wsbNpdhJs37LfdgGD0oMX/B
	 MjABUaHKej2avp1PEUL4p0Ur3eB05xk9zhPuS+dpZkFDP6i6V9RBAgR6Bl/M89vkpo
	 wOYn6pVX99HLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B3B052B6D;
	Fri, 11 Dec 2026 23:19:35 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sat, 12 Dec 2026 00:19:32 +0100
Subject: [PATCH] platform/asus: asus-wmi: Cycle platform profile on Fn+F
 (0x9d)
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
Message-Id: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB1IAv60Vyku0jipUzRKRqsg3
 t1ol9/ivR2EIpPAM9sh0o+Fx5Cg8wxcZ8OHkNtkMMqU2miDVhbBdWD0AT1OcfTcE1YPW9TOKV1
 ZBamdInne7u+r+VuW95fcfM3gOE48fsj1eQAAAA==
X-Change-ID: 20261212-asus-wmi-fn-f-profile-79a58cc017a0
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Anton Khirnov <anton@khirnov.net>, Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797031175; l=2121;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=yUmB/iWOfNktAFN/ARNPxl4L1E2hqTvTFQjELCsOBeM=;
 b=YlZfMAG+casqcD/rmMMkxz8CGztzqLOu6NjW/DwkvA+9TvJO9P46DK73oxssHePTmIeH3ccTG
 y8MRnqt1VDTDZygC7hbgaDqph7VjrJPGJ7B2CN+74ZAPtoEPEfLHtp/
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

On the ASUS Vivobook 15 M1502YA, the Fn+F fan/performance hotkey emits
WMI event code 0x9d. Commit 3c75dc44ad11 ("platform/x86: asus-wmi: map
more keys on ExpertBook B9") mapped 0x9d to KEY_FN_F, so pressing it
only reports a key event without changing the platform profile.

Call platform_profile_cycle() on 0x9d when the system uses
ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO, matching how asus-wmi
already intercepts 0x99 (KEY_PHONE) and 0xae (KEY_FN_F5; see
commit 601eb4c8e150 ("platform/x86: asus-wmi: Modify behaviour of Fn+F5
fan key")). Systems without Vivo thermal policy keep reporting
KEY_FN_F.

Tested on an ASUS Vivobook 15 M1502YA: Fn+F cycles platform_profile
between quiet, balanced, and performance.

The problem was diagnosed and the change drafted with the help of an AI
coding assistant (Gemini); I reviewed and tested the result.

Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/platform/asus/asus-wmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5..6c5cfbb28 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -69,6 +69,7 @@ module_param(fnlock_default, bool, 0444);
 #define NOTIFY_KBD_BRTDWN		0xc5
 #define NOTIFY_KBD_BRTTOGGLE		0xc7
 #define NOTIFY_KBD_FBM			0x99
+#define NOTIFY_KBD_TTP_VIVO		0x9d
 #define NOTIFY_KBD_TTP			0xae
 #define NOTIFY_LID_FLIP			0xfa
 #define NOTIFY_LID_FLIP_ROG		0xbd
@@ -4769,6 +4770,12 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
 		return;
 	}
 
+	if (code == NOTIFY_KBD_TTP_VIVO &&
+	    asus->throttle_thermal_policy_dev == ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO) {
+		platform_profile_cycle();
+		return;
+	}
+
 	if (code == NOTIFY_KBD_FBM || code == NOTIFY_KBD_TTP) {
 		if (asus->fan_boost_mode_available)
 			fan_boost_mode_switch_next(asus);

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261212-asus-wmi-fn-f-profile-79a58cc017a0

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


