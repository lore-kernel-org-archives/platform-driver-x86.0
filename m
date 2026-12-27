Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798397040;
	b=IqGO9h7FgvykTXAYTHN6MgVAvgvpXldzRHcNGGISXhnezs6jDlVWF7sr5ifgEqJRvckA
	 OAZGsIcb1VBeDztw7NTIGKRDgmefvsJs9kPfvURY8PLhbKFfuFj3WH0RhyetxKQ2iYF4a
	 cprYMlZefNCMe8B0feQzaAaDYoa+jilOLSZsj4tru9DYehXUhbWzVEptc4d7gBEr/1LzV
	 q6pgCEXWE/B8Ib8YYsFpqgFPVX+dHbJfdhOenmboCObHV3F3z49kKJhnLKRBf6Hj6M7O7
	 q8HTg780GsBqTwh3vZKyMQRGiQL0dEWJP4tkv9ctMFMiaOvJk5vYPnepD3Xu+QP4+FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397040;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Ku9rJ/eLTP1FPJvoHGesiERKdc9z+ZKiYSTq7jGot0=;
	b=Wb/zoM2pF0p14YQPcUhLiA2LXiV1DOyo6Vhu2nTIIHP4Mdh7LsTgCnLakgX+oZ7suKKe
	 a4JSGKa1ohIAdHp/VNZORMMi+qc0V/fjOznOqaD7toNIY9ACmHIVOifvd5o80/j5/olgV
	 etyFPjokjnXQ6qlxPN4lxV+RB3X5ukqNHOqPi2gvg4ZOZ8OFfproouCOO0LUvqyZITyg6
	 O6qGLtdTfxFjO8FLolD3kdGgT/YpfgU9fDI+9u7MI6CLhPdSz4OKMzO9bqk2jWJc/nXdB
	 RzMiTShBkBRot4DromTAHA0B32uyc/AkxOLzkapniM+dKMkD9NMhoteamMqq58Iom2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJCKvRc0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8DB606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 18:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJCKvRc0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798397039;
	b=iKGAZLGD4SZ5fgF/bfcYcGRhkUSJYWrUJPWb9up7p2Nj/sNLYhDZylQTNV6n2zBmEUaG
	 wCpQ3lQA2XLv9MyEQlgddQAy3FkMGosW73anwdFXEkyI4o0RxqeX0b34DC2+LfwgAls40
	 nZGhs/gA2EkFVli6u9tHvq0ulKuo9kbue9Z3jCRtxksU0gEtY07Ep3KBcGVWz2sB+zTwn
	 /foYBC+KhBB3VYO/K2spA/JOcVI13m6J5GlW4ExBUdt86ch2NDyzvfmNPGBRBYMOG88k4
	 wLtt9xfEZtflEmskW0Fot1lmLE4qdtOvCJcG5QaQ7LRl80iNwACtejmeMGSqsJjiOqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798397039;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Ku9rJ/eLTP1FPJvoHGesiERKdc9z+ZKiYSTq7jGot0=;
	b=eCLhYqNZ4765hxRQe0NBeTgg5mM8yPD0pdSvhmbpcUQB6b8EYySua8dqcMIZA3vd42+A
	 VKAQahRZ5MtUcpnODsgXjXzsD7GfmRkyn579r2D1AJ/ky3htvudlfUhiWZbBbJWi/OzEk
	 SOKEjiZCxo96Nvoy2ZCsZsFZRJ5SZdyUdOqWmpVztnGJ07LInSGEwEKGmH1W1+Q0amevh
	 +lXNTxcLlpz38I0MM/UQ5yUqcbXUm10AJe3n5/0T0BdE0Up7OwRI2JsLTVoL4Squ0DQuU
	 uG5Xy+pQm4Hks7S9o7kt8Ch6KinNsxxim16d4o3fn6GfO/YW7j3jUc115ojOYs8KFxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D8061F000D9;
	Sun, 27 Dec 2026 18:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397039;
	bh=3Ku9rJ/eLTP1FPJvoHGesiERKdc9z+ZKiYSTq7jGot0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dJCKvRc02FO8bal73++Nwb4kvlLmSCAefhql0xsrEmz042u6d6BtVgN4fm3dxlZwC
	 IiAmPF/LdzRiJ+LC4uDkCSsgXMVX4ECx2bmtVLHu7+jGBgYLJOTn/jIViOxnn/mqdI
	 paNooFneZPQoCrPqyV31ZTto2XjwgqHSXW8bSidJMdlPximGk+kb6Asb0Oz5OnwZVB
	 UpZD8F8Y95uoEimovTIR3RtscHuFIyy3LOr8rJ6wXTz5ddQFRnpf42pRZKAsKwMPMA
	 ypO9lFzDw3XYMvNATmNdmlkYJ22RZH9QC523DFIvmxCxJNaalt26Ax8PWaDGLa17s2
	 Ljy6DvL3+pLMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B370958199;
	Sun, 27 Dec 2026 18:43:58 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 19:43:58 +0100
Subject: [PATCH v2] platform/x86: ideapad-laptop: Drop unused SERIO_I8042
 dependency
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
Message-Id: <20261227-ideapad-drop-serio-i8042-v2-1-9cd5ff1b7ad9@how.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0Jm7Rg6VousvIdhQdtBqgklLaKGc
 HdbvIDLl/z33wKRg+MIdbFA4NlF54cEtCvA9O1wY3Q2MVBJJ0GkEnI7thZt8CNm2aOrSkmo7IG
 k7pQ5awNJHwN37r1dX5sfx6e+s5nyX170Lk4+fLb2LPLuj8wsUKCuJEkqFR/JXHr/2tsHNOu6f
 gFJ+ho9zwAAAA==
X-Change-ID: 20261227-ideapad-drop-serio-i8042-7d324bf7c9bc
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798397038; l=1952;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=R6HLONPaykHcV0KpgrqpZx3GFCWhhLPKDb7jFbt9yIY=;
 b=SazLrOfqpueeQWZFOOdi1E11SnFw6xj+vhi+qEy7xfw4AbBS1dIDheNdi1gwCUI908+4uvl2a
 UVxzcVkuBnAD0CyvJ5K+X7N2LU3TGWRxqrl0+T6Cc+wFphxYJaSvD5r
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Since ideapad-laptop switched PS/2 touchpad toggling from i8042_command()
to an input handler (ideapad_tpswitch), it no longer calls any i8042 APIs.

Remove the unused <linux/i8042.h> include and SERIO_I8042 Kconfig
dependency so the driver can be built without CONFIG_SERIO_I8042.

Fixes: 9b53eafc32de ("platform/x86: ideapad-laptop: do not poke keyboard controller")
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Peter Favrholdt <linux@how.dk>
---
Changes in v2:
- Add Fixes and Rong's Reviewed-by tags (omitting Cc: stable since
  9b53eafc32de landed in v7.5-rc1).
- Link to v1: https://patch.msgid.link/20261227-ideapad-drop-serio-i8042-v1-1-b8424207e52c@how.dk
---
 drivers/platform/x86/lenovo/Kconfig          | 1 -
 drivers/platform/x86/lenovo/ideapad-laptop.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index d0bfa6673b..fd0daef830 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -8,7 +8,6 @@ config IDEAPAD_LAPTOP
 	depends on ACPI
 	depends on ACPI_BATTERY
 	depends on RFKILL && INPUT
-	depends on SERIO_I8042
 	depends on BACKLIGHT_CLASS_DEVICE
 	depends on ACPI_VIDEO || ACPI_VIDEO = n
 	depends on ACPI_WMI || ACPI_WMI = n
diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 882d0e83dd..bc41e7a328 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -21,7 +21,6 @@
 #include <linux/device.h>
 #include <linux/dev_printk.h>
 #include <linux/dmi.h>
-#include <linux/i8042.h>
 #include <linux/init.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>

---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-ideapad-drop-serio-i8042-7d324bf7c9bc

Best regards,
--  
Peter Favrholdt <linux@how.dk>


