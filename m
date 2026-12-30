Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669222;
	b=nrgqEZ6kdu3cOq7S9D4ASG9psYOxvkU8PQ4JXOwCVstZnjUJIwQS+H3kj85h0UG3h2p9
	 0/qQpnpN6AdBp36o2xEwaiokiMe928NHvbmqoZGa78tGEAIvGa2fTB75d9BEg8+Iu+ZzO
	 UFCHEyp/O8/qXwcfuow7O79b4o2z75YrDfrS7FGz+rFGWZizfW+BfY0FhkOOXak23Bfot
	 hvvHtemP2YbgrO1+mNqnjfM1QI3TPfiY/vlZiqTJIXGO2QhmQsPjdGIS0wy8z//rf82ij
	 Zi3kpXYh8S5W7mdQTdygE8ho2jsAJvmDyFCGDkRCr/qhHNg4PnDRrn50MDaBKJPmelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d425s95PxmCQ1Qlf/jUvkyH/+87ZxAZbX+e0ntjCZ0g=;
	b=ZwQTnyaybXV9EpcPFcImsuNs4SWL9lrqs3KpMqzQ1zIxuXUZAw7SX+IVKQu8tBnXjR2b
	 vwhfOQz+ne+oJ/0s8dpXUSxjlIhdgt3nuFnTHU3CabNRkfYx2vAsayyeJaL2ApzS+gpAo
	 ykoBRaAiEHbRVbTsOJdoLXaGyoe1LW/vulhBNmT5of9ciRQj5F35k1A4HdfavQ+U0ZOVj
	 xeKw6N1t3bjfRqiq8NuNEXFqTXAIfmwJtvjCPT8qAiGPe+gFy/ZQH2DDU8KXrLJe6s6/O
	 0ENI6/oCdc5SOuLXQ7pIj5nxBvERWJoPRVlLaQJXnK2wRKxyfkrQ3Y8siXC4Calnotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0PiXrTi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE86606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 22:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0PiXrTi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4105591f8f.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 14:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798669221; x=1799274021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d425s95PxmCQ1Qlf/jUvkyH/+87ZxAZbX+e0ntjCZ0g=;
        b=I0PiXrTiAmM+LTeRJwEbOBKroNn2j1sw0OQlMQS7gZIOeGe6EdSSa6fU4p7VM+k4yf
         1AmfSpHQXpAHuDwCeTkndQEa6vxkbHQNdoDXomvl7IrrOumnSXTMzT/sX2DuzXP3dMD+
         1bpugoQu+SmccPQuzh/3ksOPYxIdt0gLLsK7vgv2eMn/2f2AMSDBwJ3Im98tI9+E/I/e
         vUDGVGh9+B/ts0zpKDt4qvAFv9gyCvGvZD3GoNmpmSFSHOL4LTXRxWipmby4KNoyfdBN
         613V8SNvR1QVGW+o9jiBoNlZ8IEbmwYIIA+qh1oD57fBFiSMKpnRIsi3l5/nd4K0gN12
         3hYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669221; x=1799274021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d425s95PxmCQ1Qlf/jUvkyH/+87ZxAZbX+e0ntjCZ0g=;
        b=O5xBXjo06auDyfUxvXehtrrl1AUMoCpc4DaPekRcOrwbO5ZXbLoI0Qag9DE1863ZXd
         Tu+9nfvHEKHdVwOhLPPi60ME4js/Alw5tqxvRFb+lTXNP2Dd5BDWvGkNom/57eZC9vlQ
         +WIcRL/7wh9uX3Zj6novFfM7Zaoqea5RK0efnGFYyoDponcgs4h3oBp1LXgNCbTZpzFc
         Z0ZYfZSMDvxkw3LeY0ZWCDugnmQK2Gh2GsUwzHCpXOXqOIX4p9IfDAxejLpdajI9+AE8
         dUWt+Md5Q5HVaM3NDBdC064N1qxZ8y7UcCI0m50MLzVzar9s9luyDbDWkT2GN/1fljsD
         bh2A==
X-Gm-Message-State: AB4q+uFmcYklG7LByRGA/3tsr5QYsmw5pa/T1I3qg2Ig/6m5mpZ0cMWV
	e6CQpbeyZqHxzNXV9VIXIJFUZpbMyJwRwprQaelfPRUdsdCJaVImN+Bw7xVgRc+3cd9F1Q==
X-Gm-Gg: AZFdTZczr7F3UPB7D5NPyTSoFlniXtPdxok6QQvXeVWgPocm/bihALfc9J+wZvhnunM
	+ar8jPxYN/AhztpoHvlyb5i/3EV8xYL82C1SbVfmruxT+xgZ5RfXfYDDxgDzidKFSztsMxD6K50
	hkWdccQOE5VN8yUo+vbygkpad8tbskovxAER9OSG3TYELLJsOaWsrd73H6eBuM3s5kun39CWTm6
	QfjNH/q/q1KEBe5CyievxWiGG/MGL7FJh8QTKV6WX8fh9yu1XrwaX4HKzs7Spib9FKRt4yeYiNd
	BX+SbQnqCg4aBfFOjckEOwTaJCCq8LJjpyr0OVKOBmK9jUbMNFAIh6nn4/y8Lk3gdlhXvpr5mv0
	UjpCPA4pC1IUFoziYm2mW5ZBt+uOTHcs9KPzqwIZJIr633IDmJiKuGrbggXgC0s7Fxe7yCQASHe
	j+IPSRc53cktNtBmE1yuieizIk2al/3Ew0ULAeuIWlVMbsNFWrXOV3Qas52x8E6JRM/xLl/b4oW
	hGusV2Y8sYJgOCLccQmVOi2tav0BYeCtR78v0NvCpln/9O/p9te1lHArXAlr3Lq4/vfSV9mfP6n
	7vA0uMtiaQEPgSCqhV2QcHujHnzI+SpkJnSB9rbmihM=
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr30636633f8f.18.1798669220876;
        Wed, 30 Dec 2026 14:20:20 -0800 (PST)
Received: from arch ([185.24.60.226])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm66406508f8f.42.2026.12.30.14.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:20:20 -0800 (PST)
From: Bashar Haitham Antwan <bashar.bh32@gmail.com>
To: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev,
	yaseen@ghoul.dev,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	Bashar Haitham Antwan <bashar.bh32@gmail.com>
Subject: [PATCH] platform/asus: asus-wmi: Fix keyboard LED brightness-down key
Date: Thu, 31 Dec 2026 01:19:06 +0300
Message-ID: <20261230221906.7937-1-bashar.bh32@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When repeatedly pressing the brightness-down key on ASUS TUF A16
(FA608UM) the keyboard LED turns off, requiring an equivalent
amount of brightness-up key presses to turn it back on.

Also cycle the keyboard brightness levels on repeated presses so both
keys loop around.

Tested on ASUS TUF A16 (FA608UM) running versions 7.3.11 and 7.4.

Signed-off-by: Bashar Haitham Antwan <bashar.bh32@gmail.com>
---
 drivers/platform/asus/asus-wmi.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index d116b607792f..2789431d75b9 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -4741,11 +4741,17 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
 		led_value = asus->kbd_led_wk;
 
 	if (code == NOTIFY_KBD_BRTUP) {
-		kbd_led_set_by_kbd(asus, led_value + 1);
+		if (led_value >= ASUS_EV_MAX_BRIGHTNESS)
+			kbd_led_set_by_kbd(asus, 0);
+		else
+			kbd_led_set_by_kbd(asus, led_value + 1);
 		return;
 	}
 	if (code == NOTIFY_KBD_BRTDWN) {
-		kbd_led_set_by_kbd(asus, led_value - 1);
+		if (led_value <= 0)
+			kbd_led_set_by_kbd(asus, ASUS_EV_MAX_BRIGHTNESS);
+		else
+			kbd_led_set_by_kbd(asus, led_value - 1);
 		return;
 	}
 	if (code == NOTIFY_KBD_BRTTOGGLE) {
-- 
2.98.0

