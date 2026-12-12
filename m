Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067901;
	b=LKVb+7/2s8PKy0ffTfa7ufFTdseuBZ7ARwNmAgp7tdfNSxvRDcI9BcY8OfuUdo9G6g4s
	 OHoBTQHHCEP3jTZZgh1nxCZXAAZ9DL7G6OSukvT0N/9MpRt/vMWGhlYSVoXWFJZGh65uK
	 k5/Hzm+Yac+91ybu2GVbcMUu10rL2XmdupdDihtQJMkh3mYZX4ONfF9mYn+TW7iQ2fyTQ
	 n6DZvVHfPRvYu63hK5D1xq31k2PQGZVaDO81+WXe+cGQDYms84ahEmdor18ylqpSKsdjq
	 q4ytBir2xyvhFQ0aW8T+3EDZyqTtpe7eD+HcN3KhiWdknBWhIgW0+WxkQk00iaeEKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067901;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+jVAxoKf7xiW38uZgmV3kU2ms6yfzuOJLOG7L5IX60g=;
	b=Sa35+sIYElBS3IkpdV+dSm7f4UXL4t2Eoe9kR3kMNX+BYuiWRBGaRf9oZmhXzlDi16QW
	 EZqkvzHaQpmBEa99WVyWjJE3+aq3GgB0nVXTE3YiHmggxva7hbBZaZWErkUU79sl0A0au
	 sHJu+3MTVJ7PE2q/SCpLH44BlmEXU+dP4++Ism505/hQcPAQPu6wu8nm6uCRlsaYJ/ot+
	 dswDuWz2AMd83yeQPy7NfxnQcjaWyN+5Q37Ig2ZEOM5n5xpTTwwIZclnOGNLZDCVQq20A
	 HCGynHLTvfzRzxJsAKIp+i8SceSdJmIAxKM1nCBT3HlHT85/0mINJQ1nsk7Iw4BSNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Ps3TLng/";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3037606A31A;
	Sat, 12 Dec 2026 09:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3037606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ps3TLng/
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9ac42;
	Sat, 12 Dec 2026 17:31:36 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Ahmed Yaseen <yaseen@ghoul.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: asus-laptop: drain sysfs before destroying rfkill
Date: Sat, 12 Dec 2026 17:31:35 +0800
Message-Id: <20261212093135.2754670-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa26997f74903a1kunm7660d51711135d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSktKVh4eQ01DQ0lCS0JIHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Ps3TLng/6Xjz3B1Q1VSwywa6G7kc81g/QnGUP+HqjtR8jhAxde7n2U/2McSaRukieQeC7615CwwiS86en5pwijR5dyzhjGH1koWgZ4ZJ3P1Y3o3XeSp4RLZtSE+k9qsO9YClNTM0Jww0q7a1NrB4rNpK/+jUALFfVY4JVFjkjuU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+jVAxoKf7xiW38uZgmV3kU2ms6yfzuOJLOG7L5IX60g=;
	h=date:mime-version:subject:message-id:from;

asus_acpi_remove() frees the gps rfkill before it removes the sysfs
attribute group.  asus_platform_init() creates the driver's platform
device and its attribute group, which makes the "gps" attribute visible;
gps_store() calls rfkill_set_sw_state(asus->gps.rfkill) after the ACPI
switch.  In asus_acpi_remove() asus_rfkill_exit() runs before
asus_platform_exit(), so rfkill_destroy() drops the last reference to the
gps rfkill and frees the struct rfkill, and only later does
sysfs_remove_group() remove the attributes and wait for store handlers
that are already running.  A write to "gps" that is in flight at that
point reaches rfkill_set_sw_state() with the freed rfkill.  The window in
the driver is a few instructions long, which is why it has not been seen
without widening it in the test environment.

The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
unmodified asus-laptop module, and on current mainline (07aa4b02beee),
where asus-laptop.c is unchanged.  It is a use-after-free read in
gps_store(): rfkill_set_sw_state() takes the lock of the rfkill that
rfkill_destroy() freed, and the allocation and free stacks point at
rfkill_alloc() from asus_acpi_probe() and asus_rfkill_exit() from
asus_acpi_remove().

Fix the ordering by calling asus_platform_exit() before asus_rfkill_exit()
and the other exit helpers in asus_acpi_remove().  sysfs_remove_group()
deactivates the attribute nodes and drains the store handlers that are
already running, so after it returns a new write to "gps" gets -ENODEV and
cannot enter gps_store(), and the rfkill can be destroyed safely.  The
platform device is unregistered at the same time; it is the parent of the
rfkill, backlight and input devices, and each child holds a reference on
its parent until it is released, so unregistering it before the children
are torn down does not free anything they still use.  The attribute group
is removed at the same point relative to the platform device as before, so
no other ordering changes.

Fixes: 18e1311ee71a ("asus-laptop: add gps rfkill")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_KASAN_GENERIC=y, CONFIG_DEBUG_SHIRQ=y and CONFIG_PROVE_LOCKING=y.
The machine has no ASUS ACPI device, so the test environment provides a
fake platform device and ACPI return values; the asus-laptop module under
test is unmodified, and the short window was widened with a probe module
in the test environment only.  With the unmodified module an in-flight
write to "gps" during unbind produces the report below in 3 of 3 runs;
with the patch applied the same write in the same window returns -ENODEV
and produces no KASAN report and no warning in 2 of 2 runs.  A reproducer
is available privately on request.

[   10.909967] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   10.909988] Read of size 1 at addr ffff88800c804018 by task repro/79
[   10.910259]  _raw_spin_lock_irqsave+0x3b/0x60
[   10.910272]  ? rfkill_set_sw_state+0x2a/0x150
[   10.910286]  rfkill_set_sw_state+0x2a/0x150
[   10.910316]  gps_store+0x139/0x1a0 [asus_laptop]
[   10.910416]  kernfs_fop_write_iter+0x1ee/0x2a0
[   10.910782] Allocated by task 83:
[   10.910835]  rfkill_alloc+0x71/0x190
[   10.910844]  asus_acpi_probe+0x1587/0x1bc0 [asus_laptop]
[   10.911064] Freed by task 101:
[   10.911126]  device_release+0x70/0x100
[   10.911152]  asus_rfkill_exit+0x10e/0x130 [asus_laptop]
[   10.911173]  asus_acpi_remove+0x6c/0x120 [asus_laptop]

 drivers/platform/x86/asus-laptop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/platform/x86/asus-laptop.c b/drivers/platform/x86/asus-laptop.c
--- a/drivers/platform/x86/asus-laptop.c
+++ b/drivers/platform/x86/asus-laptop.c
@@ -1914,12 +1914,12 @@
 
 	acpi_dev_remove_notify_handler(asus->device, ACPI_ALL_NOTIFY,
 				       asus_acpi_notify);
+	asus_platform_exit(asus);
 	asus_backlight_exit(asus);
 	asus_rfkill_exit(asus);
 	asus_led_exit(asus);
 	asus_input_exit(asus);
 	pega_accel_exit(asus);
-	asus_platform_exit(asus);
 
 	kfree(asus->name);
 	kfree(asus);

-- 
2.43.0
