Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765206;
	b=ot0BT/q9Y/ZjOVDxESK2ifO7KHPcbwonoEKyrLQAr9rwb+0eQFChn0dd+PJ7WM2MEw72
	 rBpIqm9CsmJvep1gHPFgWd9zIoPZfc0afgVgU27QW/egCNcGh4irSJBj0vqELk7cgSZ1F
	 uDy7lBqSq70lfnuzlu1eC5Sp5ZwKScycXLcmRAhzGqTo0UniptpdUlZUpmkKylJAt5Rdc
	 uj12vB/5aJAJzwIstO+i8UCFX+RxM0e0DNeejNx1MOEalXIe8T4rxndeZmyQcQa/oWz4b
	 wyg+llW22GFiABQMKRWwDtHWzWJA2JFsv7evDf+vkDN0ri9/c5UlpNH8clbltgrzW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
	b=P6Vii6MOLVs/Uups3UtfyKqBvudNBcaAlQDU9HtLKzrP8bvnbrTGvoHhUazXfawngKx4
	 UEfRcrrA7gTaSHuQr8fYSjV8pSlBfqDfZuzi/nm7NGuUMQUoEyp+mUH/oIXE5Hvgva7yt
	 LLHJR21zd74q+RwvOXdjHLWNFc/HdFS7qpDqkNyJscohuqORvAy4YwRv/d7KjUNTtXOds
	 pwgdqk103NNCsnkgT0WPgfiuc68/Kcr/ztEoDBbCrMzmCrj0MYnmOrkI+UnKH2ldGuZO3
	 QDqlwKXhwanLFMvT5aN0rAz1GoBzSkVxflxKdu1xDtnIFOTg7sHj8jpsKkxfJN8AxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKY9ReAQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56D3606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 01:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKY9ReAQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so17666915e9.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 17:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765204; x=1799370004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
        b=aKY9ReAQmqjIiUa1y3CgFkt5S8/C2itKhW/r/5G8OeJGShVqQUNOkW/+WtTgJfbxhQ
         gVDMtNTWXC84WivFAatqtC3y5hIA7sp+dT6XJ7h0xGSRWN5Wb9AZ1YRKZfZtoangPSIr
         ZBPUZ9qbMESGNszWST6GNUWFEDQzKSLuvyeP13Rny1qmcw9aqd713YLdEB2d+AqLXVqL
         h8JJqHCrCG/NT7EzZw6nMUmsT0LshV/YVkLCShwMH5YJYxGgtdk0Ux8SFah+vr3lhmWz
         /h9cz7t9sennW/gDaA+LwkvIJsUGps4+auVldrucG8VzS6zo/PU/oRwk2IX7SyOFT3It
         HFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765204; x=1799370004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
        b=1s22LcjUF9yZJISr9u+36YtU58XbcIsuSxWDZRVOVVJjtWNbfVOw2J1XXPsNlBGNHi
         Ct8Rt2//8p5Hdy3IehIkYIeX7p1lYc93mQCPX0OAiwjV9aDGe+YDD+cjh41e225KPVG8
         ziTdbC71KF3QvSJ7qmfTH1kok7BbCF6Q5MF20R8kMUXAxjQThNIxnFPGB6XPrQardRjV
         2VDQfnnaSZ1gDE0vzpi5zP0qZioA4gl23jYLjCyWCt1/v494Etn6UElCRpmABCC+ntGw
         wr5O7xcjdsHeROCg4+zwj5FRLrdfPFHl3imOL+JnuMwxvlHHAbF6468hxeEuBO+lnZut
         Bf1Q==
X-Forwarded-Encrypted: i=1; AL+hErHG0DFyq9qjMwtMZidCSJ7iOSrcMfOIMAT0jJ3sg18EJJeKKZ+/3SGGn2m9ec9m5O/WO9mJlCms0lhx/nxTelt41Rxt@vger.kernel.org
X-Gm-Message-State: AB4q+uGakWr+QFKZtsqBux9pg3LtpMFEJfHNdaHEhCpJiU3nUfjQUWzJ
	c/igHbq2HVZa7SwTRJS6XmYhnzvnsK76I2Wf+z4iImH+WxQk2Jjzv9bR
X-Gm-Gg: AZFdTZcVRt7BmtaVlP1dsLOqPgAeLiiJG7Yn0hrsmuHavpETlqipU2amdobpit7vsOQ
	A+YR2xeXSRWDDKrXBIq1La0CqLOCQ1qgZQy+X31jeEUQiyKbqPWHDJhls/7Vva3YdRMnQvL2D1i
	aOEZZXmx/fcRQbS8haz8H5ICEkxgZ83inT7AzzJ08GZV+NCUQU30S7yb3VqWJoSEUIk8xPIvTIS
	A+1C69KeYX0G+ePzwEHLPeKmrbi6xxYzumsLUH3aoN4limkFMuEXp8s4+MqKmPDiMYW8gPk0t4+
	/fLFML5BtLZn9xhM3PIIXt06Y7wRB1lcQy+RXq/eKq30DF8zc776Ay6/tGrB0mR81q+6YkkGw43
	z16fB3f3DvIURcsUC+WRJkgraRn7uOvZAyk7GINcAryNyzs2g236WvgjSVJOO7KcyPgDgL8v+aT
	3/TEb1uQN6HquKRffFpSWhn8ImrQ240mRtaQ94fWePkE3FzJs0Tq+FmIkhbkcBvqJDpn3szCftr
	ifHWgTjmlmyDzY3Glef1Up8VEf4r/ABoLGwEI2//jctVfI4SInairJonl7TLBT/V+hbdEMGCJOL
	CLmGmIJybrM1epiQns3AngaT+OWeaBUX5E5G9T3QraVkvOiYAcu2hoXxjIwO2g==
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr505632355e9.4.1798765203868;
        Thu, 31 Dec 2026 17:00:03 -0800 (PST)
Received: from localhost.localdomain ([94.252.74.13])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1202828165e9.2.2026.12.31.17.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:00:03 -0800 (PST)
From: Oleg Keri <okerixx@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add __must_hold() annotations
Date: Fri,  1 Jan 2027 01:59:54 +0100
Message-ID: <20270101005954.307198-1-okerixx@gmail.com>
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

slim7x11_ec_command() and the helpers built on it run with ec->lock
held. Annotate them with __must_hold() so that the compiler can check the
callers, as must_hold.cocci asks.

No functional change.

Fixes: f6f1e70a9d24 ("platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261231223132.H9vkHgG0-lkp@intel.com/
Signed-off-by: Oleg Keri <okerixx@gmail.com>
---
 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
index 2db46fbf1f75..306bd4c9b9a2 100644
--- a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
+++ b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
@@ -69,6 +69,7 @@ struct slim7x11_ec {
 
 static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
 			       u8 resp[SLIM7X11_EC_RESP_LEN])
+	__must_hold(&ec->lock)
 {
 	u8 req[SLIM7X11_EC_REQ_LEN] = { cmd, arg0, arg1 };
 	int ret;
@@ -92,6 +93,7 @@ static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
 }
 
 static int slim7x11_ec_ram_read(struct slim7x11_ec *ec, u8 addr, u8 *val)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 	int ret;
@@ -105,6 +107,7 @@ static int slim7x11_ec_ram_read(struct slim7x11_ec *ec, u8 addr, u8 *val)
 }
 
 static int slim7x11_ec_ram_write(struct slim7x11_ec *ec, u8 addr, u8 val)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 
@@ -112,6 +115,7 @@ static int slim7x11_ec_ram_write(struct slim7x11_ec *ec, u8 addr, u8 val)
 }
 
 static int slim7x11_ec_fan_read(struct slim7x11_ec *ec, long *rpm)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 	int ret;
@@ -211,6 +215,7 @@ static enum led_brightness slim7x11_ec_kbd_led_get(struct led_classdev *led)
 }
 
 static int slim7x11_ec_kbd_led_level(struct slim7x11_ec *ec, u8 level, u8 *old)
+	__must_hold(&ec->lock)
 {
 	u8 raw;
 	int ret;
@@ -294,6 +299,7 @@ static const struct hwmon_chip_info slim7x11_ec_chip_info = {
 };
 
 static int slim7x11_ec_fn_lock_toggle(struct slim7x11_ec *ec)
+	__must_hold(&ec->lock)
 {
 	u8 raw;
 	int ret;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

