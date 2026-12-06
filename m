Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522179;
	b=n2o8JK74MxtJYyYh8ScPf/lGoGTPWRGlv+1q28tT7ZVuYTTIlWYDcghg/FLwG0uP9e+O
	 zCPMRfbNk8An9SCJ1ky/PZu45ZYWNNVXFoL5QDUvT0G329x8uydWK5Y3WLB07KBCCFOtG
	 WiGZnC6rLid6YlCTE8mLHIz2Eccf9kIcPQYNw8XGFjzCHcyL3xQbPOn2NHvr6qrUgNQuX
	 mHhqCqewnIm18veMK9FvkXaTbw1cL+1gX26zHe/EI9+KZyO22Yk9nKL3OHQeOm7A/BazK
	 OPiW57OVO8WOzLnK5t3YPQE4iM0Fv4xq1CmGFiwZxcTK/P2PLUd9lGVXI7uFikvyYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522179;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=GtrsqTUzOMl7yVKDdbXOWZKLg8dFS3SscBncxMgI+Xk=;
	b=Fp9eFcuyRo3iF5H+EvUaXkZTy5dKpJda7uW+yMbt8N+HvElz+6Cv1lwHhloc8YBijMW9
	 e/2WYHE4Plg/tdXDBl8cL4PaCHq33OgK61ZufCU8EaTHT9aV+b3Gggw63hG2iH8MtdS1v
	 XUHXSpVWbSa5S8dwnhuVrmQkPXDk2a71ZA4omlSuwiT+LkpiutEoXVVahWo3HURac80bZ
	 LDNajJPMTsPOfakdPGCJZd+ieBT17DwMxF/vIH5rHDpQ2nLdGTdV42sKny326drk+LfmL
	 CE/xY180lwoCinIHH49CwR7dnktCtzE+iEl0JwUNWQbS6PIznNBauUN+VtHpDKvMFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=enuNxj7v;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54021606A321;
	Sun,  6 Dec 2026 01:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54021606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=enuNxj7v
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb54d32;
	Sun, 6 Dec 2026 09:56:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev
Cc: ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] platform/asus: asus-wmi: Fix rfkill hotplug workqueue lifetime
Date: Sun,  6 Dec 2026 09:56:13 +0800
Message-Id: <20261206015613.3417733-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
References: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24910ec0703a2kunmf67466b699375
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGUtDVhpLThlKGENNGU9DTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=enuNxj7vCK3e4foePjbvy5oO92s/rOGOX8Q4VeIR54M5sqSvSUuz0DXjlIAx4X0i5PB3A4L9yYWUQ19gbHoK+KOAtUcCzxtWnRhx2Z+7yVj2dogjj48iO3+UW4KM+LlKoE7AWq+RuI+FKJou8uwP6n5lr93juwhHYbMgHnvn+7M=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=GtrsqTUzOMl7yVKDdbXOWZKLg8dFS3SscBncxMgI+Xk=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

If PCI hotplug slot registration fails, asus_setup_pci_hotplug()
destroys the workqueue while its pointer is still published. The caller
then registers ACPI notifiers that can use it, and error cleanup can
destroy it again.

Publish the queue only when setup succeeds or another driver owns
the PCI slot. In the latter case, retain ACPI notifications to refresh
the WLAN rfkill state without managing the PCI slot. Skip notifier
registration on other setup errors.

On teardown, remove the ACPI notify handlers and drain the workqueue
before releasing the WLAN rfkill device and the PCI slot.

Fixes: 279f8f95493c ("eeepc-wmi: serialize access to wmi method")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/platform/asus/asus-wmi.c | 47 ++++++++++++++++----------------
 1 file changed, 24 insertions(+), 23 deletions(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5..b509a91fc 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -2459,18 +2459,18 @@ static void asus_hotplug_work(struct work_struct *work)
 
 static int asus_setup_pci_hotplug(struct asus_wmi *asus)
 {
-	int ret = -ENOMEM;
 	struct pci_bus *bus = pci_find_bus(0, 1);
+	struct workqueue_struct *workqueue;
+	int ret;
 
 	if (!bus) {
 		pr_err("Unable to find wifi PCI bus\n");
 		return -ENODEV;
 	}
 
-	asus->hotplug_workqueue =
-	    create_singlethread_workqueue("hotplug_workqueue");
-	if (!asus->hotplug_workqueue)
-		goto error_workqueue;
+	workqueue = create_singlethread_workqueue("hotplug_workqueue");
+	if (!workqueue)
+		return -ENOMEM;
 
 	INIT_WORK(&asus->hotplug_work, asus_hotplug_work);
 
@@ -2479,16 +2479,19 @@ static int asus_setup_pci_hotplug(struct asus_wmi *asus)
 	ret = pci_hp_register(&asus->hotplug_slot, bus, 0, "asus-wifi");
 	if (ret) {
 		pr_err("Unable to register hotplug slot - %d\n", ret);
-		goto error_register;
+		asus->hotplug_slot.ops = NULL;
+		/*
+		 * If another driver owns PCI hotplug, the notifier can
+		 * still update the WLAN rfkill state.
+		 */
+		if (ret != -EBUSY) {
+			destroy_workqueue(workqueue);
+			return ret;
+		}
 	}
 
+	asus->hotplug_workqueue = workqueue;
 	return 0;
-
-error_register:
-	asus->hotplug_slot.ops = NULL;
-	destroy_workqueue(asus->hotplug_workqueue);
-error_workqueue:
-	return ret;
 }
 
 /*
@@ -2571,9 +2574,13 @@ static void asus_wmi_rfkill_exit(struct asus_wmi *asus)
 	if (asus->driver->wlan_ctrl_by_user && ashs_present())
 		return;
 
-	asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P5");
-	asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P6");
-	asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P7");
+	if (asus->hotplug_workqueue) {
+		asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P5");
+		asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P6");
+		asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P7");
+		destroy_workqueue(asus->hotplug_workqueue);
+		asus->hotplug_workqueue = NULL;
+	}
 	if (asus->wlan.rfkill) {
 		rfkill_unregister(asus->wlan.rfkill);
 		rfkill_destroy(asus->wlan.rfkill);
@@ -2586,8 +2593,6 @@ static void asus_wmi_rfkill_exit(struct asus_wmi *asus)
 	asus_rfkill_hotplug(asus);
 	if (asus->hotplug_slot.ops)
 		pci_hp_deregister(&asus->hotplug_slot);
-	if (asus->hotplug_workqueue)
-		destroy_workqueue(asus->hotplug_workqueue);
 
 	if (asus->bluetooth.rfkill) {
 		rfkill_unregister(asus->bluetooth.rfkill);
@@ -2663,12 +2668,8 @@ static int asus_wmi_rfkill_init(struct asus_wmi *asus)
 		goto exit;
 
 	result = asus_setup_pci_hotplug(asus);
-	/*
-	 * If we get -EBUSY then something else is handling the PCI hotplug -
-	 * don't fail in this case
-	 */
-	if (result == -EBUSY)
-		result = 0;
+	if (result)
+		goto exit;
 
 	asus_register_rfkill_notifier(asus, "\\_SB.PCI0.P0P5");
 	asus_register_rfkill_notifier(asus, "\\_SB.PCI0.P0P6");
-- 
2.53.0

