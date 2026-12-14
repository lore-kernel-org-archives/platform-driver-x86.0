Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255120;
	b=AjZDWJHh/1DxE5Vv/AbfTZu/9BAkYlrXxWt+qkKQVmf7k4tsp5mGiqwT1b779IA9vyWs
	 VlPzE5WfuIVu8fTaUk17jwB81/ZKYE9w4lXbUyxwOCRe7hVa1QMvwDD2nGSMqT0GFxpo6
	 LUuWwUFtRg9UiUnZLb1yfXN4ev2HG+0Un3SaBFnuGW+Gv5cSqOEeu3wEPtsiiF+Hm9veF
	 VYV56NrVRVG9HGgURFeSTjg6ITeYqoyAtoh/2ADJeWxylZaI4rx5YxwYFLgBKPSE6g9CI
	 YGvQ1N8JJxV8J07tw9aLrRqEUlRBGnywjQxbnTrsBlsrGz2LLFo0MrXwqCnyyuFr8bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255120;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wdrVDGlPoo/qlcmB4Fy6y28ew1JBnTwQHyqh5suC+3w=;
	b=MOcL5czNEAikJx+mTYJJilTx4rzKBeywzBGN8z3hT7z18Ex0/dqaBcsiCCk/2FgkW9f0
	 ws/10PEUAweRfnEXDgTj9xxQ9HtSFKCIUit70Zgjk4oWwNVT129Rdj1YeV/21bagE89x2
	 /CKOpS7Mqp33VcJvP5FS8u9w4PasRnYZQdAXJk+ZQt85O+P/8RIi6+m/04TRdDk7nlBM1
	 Z2ZqdlEHA/h49XZSbIUXia8P3WV4dn0fdHKc0Le6YFRyJxMmAe0mfCtBvqsjV0u9dmMte
	 Gixc0bQL1r0o/t5kPHia7fbNZLdVQ83iE8NeOWxSS0o4zymy0OvB2cqd5T6u+LD/geA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaIK2pNW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEE5606A31D;
	Mon, 14 Dec 2026 13:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaIK2pNW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797255120;
	b=wmanyoplGYXLxUhfWHT8TvVsfZXxP8kCzlrUwsgauYc5dtqo4O4sxZHn8Dio2DV5SLNH
	 CQX9lHUzmQXqWWeDxD+/DoHTy1S7DMc4JvC+GBte7kt3gsYAHyyq6zDWeByK9dm17yQO4
	 5KP974urBXT9ubdrN2UbU7sFdfNFAsigT6fL81Ytyz7foRPzIgubfpmZ1kOLD4oHiDOuv
	 DR4ZxwIEhEKJMqyzWY3cMecrGT2eEBNurWr/q110UvcdLZzSWnTGYbjrSwOeImJYbaayW
	 JBMpsMYvN5PpxLq65l58Jl2m4VntDA00fu6JWN/0/Ei9Wjjz9dIOVlMjbCPhnZYfVPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255120;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wdrVDGlPoo/qlcmB4Fy6y28ew1JBnTwQHyqh5suC+3w=;
	b=L+z4QdTgeDr0RgavmndSIcNVuQTGKBe8Q4XWa2xAhzDKpHNvmQGYy5eRdlUXDU5MWfh1
	 96t1eM+Oiz9GXtlyD23C7j6qvp66/nO9cLGRUtARxQImgl6dTpub5kkkIAl9O15PJh9LY
	 NPvbmYAd6O+76IQfL5gWu4b5bskTv1GbdC84J5kqg3GUZRZXuVLJyWNLj5wn7UWJTG5wt
	 dyfsjvww838MZ0V8Erl4xf29IW7VTqronVUzQD+C7ubzIHSetMkrg+YyUWJikUuF2MBVs
	 VsIfHG4DVKza2QKqLWNfhbNpbwNHVDrZuszE0ISmNEx1JA/hHMRfd9E/Itb+LzCXpWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DB101F01563;
	Mon, 14 Dec 2026 13:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255120;
	bh=wdrVDGlPoo/qlcmB4Fy6y28ew1JBnTwQHyqh5suC+3w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TaIK2pNWwV9z43tti3Iolt1XZhduqojWUoPfiqy6epfKWspf7z5rCG2e/m2hA2Si1
	 9knZ0nAOBaqaLmiv4bnWprvEh8M58FMZgRbAoF5rXxlC+at9LVK8vKYAok5Rb+7efn
	 3153omijUmkvrWZHzyf7XkNMEKNFSWgVUtCaH4ymYbsf6V0u6wbee4gqeCjbPgljhQ
	 LYQqhq6ZItuO/trj37Uz3ioqtQy+uq9FQJ4WSDmZDJqTkcG74sU+JzrCIVZbQn/o3d
	 eeE1YnfkjrWLQ0f37UTrPBLxubZbvroUD2xCucFzbDZtQt4f6UopZuR/IG47yQob8D
	 reL1SshtCKYKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B569353BBD;
	Mon, 14 Dec 2026 13:31:58 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Mon, 14 Dec 2026 16:31:47 +0300
Subject: [PATCH v2] platform/x86: huawei-wmi: Set battery charge thresholds
 through \SBCM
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
Message-Id: <20261214-huawei-wmi-charge-mode-v2-1-b8d474b25711@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNQQ6CMBBA0as0s2YMUxGElfcwLGoZ6CSWkhZBQ
 7i7kQu4/Yv3N0gchRM0aoPIiyQJIzRKZwqsM+PAKB00CnSuSyLS6F5mZcHVC1pn4sDoQ8dY9UV
 v67Kgc95BpmCK3Mv7gO9tpsBJmkP8HJ+FfvUvuRASXuu6KsyD+Hqpb1MMcxi9kefJBg/tvu9fp
 nNnjsEAAAA=
X-Change-ID: 20261112-huawei-wmi-charge-mode-7f4fc964130d
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fuwei Xie <12313607@mail.sustech.edu.cn>, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797255117; l=9115;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=F06PYN1KqQNlQGGQ1Wx1+MBrruYk9MAzNBZxVfgYvWE=;
 b=RgYUwdc4mWPY5TXTCWhoFsh4Y8BSiuNi43vds65aLzvXMWvszhIFUxu9Luyg37nIhUGt140k+
 KtPsurUNpEiDzhcnZuvLOwntqDb5k0mzyV70ZbVupE45+dVwgLydtq1
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

Newer Huawei firmware has \GBCM/\SBCM ("battery charge mode", HWMI
functions 0x1603 and 0x1503) next to \GBTT/\SBTT. Besides the two
thresholds, they hold a charge mode and a parameter byte of unknown
meaning.

On the HUAWEI MateBook 16 (CREM-WXX9, BIOS 2.32), the charge mode
decides whether the EC uses the thresholds from \GBTT. With the charger
connected and the battery above the end threshold, the battery
discharged in charge modes 1, 2 and 3, but charged in modes 0 and 4.

The driver turns the limit off by writing 0/100 through \SBTT, which
stores it as 0/0. On this machine that switches the EC to charge mode 4
("smart charge" in Huawei's PC Manager), after which \GBTT and the
driver report 40/70. In this mode the battery charged from 75% to 87%
in 20 minutes.

A later \SBTT write does not always leave mode 4: 40/70 switched the EC
back to mode 1, but 75/80, which UPower writes on this machine, did not,
and the battery kept charging at 88% while the driver reported 75/80.
So after turning GNOME's "Preserve Battery Health" off and on again,
the battery can charge past the limit.

When the firmware has \GBCM and \SBCM, write the thresholds through
\SBCM in charge mode 1, keeping the parameter byte, and write 0/100 as
0/0. \GBTT also reports thresholds set through \SBCM, so keep reading
them from there, but report 0/100 while the EC is in a mode other than
1 to 3 (set by another OS or an older kernel), and report 0/0 as 0/100.

Only use the new methods if both exist and \GBCM succeeds with a
non-zero reply, so other firmware keeps using \GBTT/\SBTT.

Link: https://github.com/aymanbagabas/Huawei-WMI/issues/55
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
Tested on a HUAWEI MateBook 16 (CREM-WXX9, AMD, BIOS 2.32), with the
module built out of tree and the EC state read through raw HWMI calls.
v1 on Fedora's 7.2.15 kernel, charger connected, battery at 83-84%:

  mode 1 or 2 with \GBTT 40/70             -> reads 40/70
  mode 0 or 4 with \GBTT 40/70             -> reads 0/100
  in-tree driver state (mode 1, 40/70 in
    \GBTT, 0/0 in \GBCM)                   -> reads 40/70
  mode 4, then write 75/80                 -> mode 1, discharging
  GNOME off (UPower)                       -> mode 1 0/0, charging
  GNOME on (UPower)                        -> mode 1 75/80, discharging

An earlier revision with the same write path was also tested with
single-attribute writes, 0/80, 40/100, invalid values and s2idle.

v2 on 7.3.8: reads in modes 0 to 4, writes through both sysfs
interfaces (also from mode 4) checked against the raw \GBCM bytes, and
probing in modes 0, 1 and 4 and in the in-tree driver's state.

Fuwei Xie tested v1 on an NbF-XX [1]: 75/80 moved the EC from mode 4
to mode 1 and charging stopped. Fuwei's power profile series will be
rebased on top of this patch.

Not tested: other models, firmware without \GBCM (I only checked that
this machine's HWMI dispatcher fails unknown functions), and a \GBCM
that returns only zeroes. Tested-by from other owners is welcome.

This EC does not seem to use the start threshold: with 79/83 it charged
straight back to 83% from 82%. The patch does not change that.

I used Claude for the ACPI/EC analysis, the test tooling and the patch,
and reviewed and tested the result myself.

[1] https://lore.kernel.org/all/5556899A230C78D1+20261130101218.243426-1-12313607@mail.sustech.edu.cn/
---
Changes in v2:
- Named fields instead of literal indexes for the \SBCM argument (Ilpo)
  and the \GBCM reply. The \SBCM argument bytes are unchanged.
- Fall back to \GBTT/\SBTT if \GBCM returns only zeroes (stub method).
- Report only 0/0 as 0/100 (v1 also turned 40/0 into 40/100).
- Code comment: the EC behaviour was measured on the MateBook 16.
- Rebased onto for-next.
- Link to v1: https://lore.kernel.org/r/20261112-huawei-wmi-charge-mode-v1-1-89974ab1e859@protonmail.com
---
 drivers/platform/x86/huawei-wmi.c | 115 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 110 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c9b8..75d74badb8d4 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -36,6 +36,8 @@
 enum {
 	BATTERY_THRESH_GET		= 0x00001103, /* \GBTT */
 	BATTERY_THRESH_SET		= 0x00001003, /* \SBTT */
+	BATTERY_CHARGE_MODE_GET		= 0x00001603, /* \GBCM */
+	BATTERY_CHARGE_MODE_SET		= 0x00001503, /* \SBCM */
 	FN_LOCK_GET			= 0x00000604, /* \GFRS */
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
@@ -61,6 +63,7 @@ struct huawei_wmi_debug {
 
 struct huawei_wmi {
 	bool battery_available;
+	bool charge_mode_available;
 	bool fn_lock_available;
 
 	struct huawei_wmi_debug debug;
@@ -324,10 +327,93 @@ static void huawei_wmi_leds_setup(struct device *dev)
 
 /* Battery protection */
 
+/*
+ * Newer firmware also has \GBCM and \SBCM ("battery charge mode"). \GBCM
+ * returns the charge mode, a parameter of unknown meaning and the two
+ * thresholds in bytes 1 to 4, and \SBCM takes them in bytes 2 to 5.
+ *
+ * On the MateBook 16 (CREM-WXX9), the EC only enforces the end threshold
+ * from \GBTT in charge modes 1 to 3, and 0/0 means no limit. \GBTT also
+ * returns thresholds set through \SBCM, but not the other way round.
+ * \SBTT 0/0 switches the EC to mode 4 ("smart charge"), which ignores the
+ * thresholds, and a later \SBTT write does not always switch it back, so
+ * write through \SBCM in mode 1 instead.
+ */
+#define HWMI_CHARGE_MODE_THRESHOLDS	1
+#define HWMI_CHARGE_MODE_PRESET_LAST	3
+
+struct hwmi_charge_mode {
+	u8 mode;
+	u8 param;
+	u8 start;
+	u8 end;
+};
+
+union hwmi_charge_mode_arg {
+	u64 cmd;
+	struct {
+		u8 func[2];
+		struct hwmi_charge_mode values;
+	};
+};
+
+static int huawei_wmi_charge_mode_get(struct hwmi_charge_mode *values)
+{
+	u8 ret[0x100] = {};
+	int err;
+
+	err = huawei_wmi_cmd(BATTERY_CHARGE_MODE_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	/* Skip the status byte. */
+	memcpy(values, &ret[1], sizeof(*values));
+
+	return 0;
+}
+
+static int huawei_wmi_charge_mode_set(int start, int end)
+{
+	union hwmi_charge_mode_arg arg = { .cmd = BATTERY_CHARGE_MODE_SET };
+	int err;
+
+	/* Keep the parameter byte reported by the firmware. */
+	err = huawei_wmi_charge_mode_get(&arg.values);
+	if (err)
+		return err;
+
+	if (start == 0 && end == 100)
+		end = 0;
+
+	arg.values.mode = HWMI_CHARGE_MODE_THRESHOLDS;
+	arg.values.start = start;
+	arg.values.end = end;
+
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
 static int huawei_wmi_battery_get(int *start, int *end)
 {
 	u8 ret[0x100];
-	int err, i;
+	int err, i, s, e;
+
+	if (huawei_wmi->charge_mode_available) {
+		struct hwmi_charge_mode values;
+
+		err = huawei_wmi_charge_mode_get(&values);
+		if (err)
+			return err;
+
+		/* The thresholds are not used in the other charge modes. */
+		if (values.mode < HWMI_CHARGE_MODE_THRESHOLDS ||
+		    values.mode > HWMI_CHARGE_MODE_PRESET_LAST) {
+			if (start)
+				*start = 0;
+			if (end)
+				*end = 100;
+			return 0;
+		}
+	}
 
 	err = huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
 	if (err)
@@ -336,12 +422,19 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	/* Find the last two non-zero values. Return status is ignored. */
 	i = ARRAY_SIZE(ret) - 1;
 	do {
-		if (start)
-			*start = ret[i-1];
-		if (end)
-			*end = ret[i];
+		s = ret[i - 1];
+		e = ret[i];
 	} while (i > 2 && !ret[i--]);
 
+	/* A 0/0 pair means that charging is not limited. */
+	if (huawei_wmi->charge_mode_available && !s && !e)
+		e = 100;
+
+	if (start)
+		*start = s;
+	if (end)
+		*end = e;
+
 	return 0;
 }
 
@@ -353,6 +446,9 @@ static int huawei_wmi_battery_set(int start, int end)
 	if (start < 0 || end < 0 || start > 100 || end > 100)
 		return -EINVAL;
 
+	if (huawei_wmi->charge_mode_available)
+		return huawei_wmi_charge_mode_set(start, end);
+
 	arg.cmd = BATTERY_THRESH_SET;
 	arg.args[2] = start;
 	arg.args[3] = end;
@@ -506,7 +602,16 @@ static struct acpi_battery_hook huawei_wmi_battery_hook = {
 static void huawei_wmi_battery_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	struct hwmi_charge_mode values;
 
+	/*
+	 * Some HWMI dispatchers may report success for unknown functions, and
+	 * a stub \GBCM would return only zeroes.
+	 */
+	huawei->charge_mode_available = acpi_has_method(NULL, "\\GBCM") &&
+					acpi_has_method(NULL, "\\SBCM") &&
+					!huawei_wmi_charge_mode_get(&values) &&
+					memchr_inv(&values, 0, sizeof(values));
 	huawei->battery_available = true;
 	if (huawei_wmi_battery_get(NULL, NULL)) {
 		huawei->battery_available = false;

---
base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34
change-id: 20261112-huawei-wmi-charge-mode-7f4fc964130d

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


