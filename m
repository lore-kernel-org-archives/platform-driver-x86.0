Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067906;
	b=OtPw+L48X4sRnUXFipJN/S1kzib8YeCiRdy5DGonNigLSHgGe32jWXUcic3nj6gziMQx
	 1E3mzIffSKeT4Q3Ah2/nPHJZsTDxfEj9R2jPsaMyFF9yGE7G+D//K/uQfKShSaHMgndmZ
	 TTAdl3ocxgM1y5cijnGayJLD64ZnP4aBJfEwS2RdFn6dNRDZlgtjESZ1w2RMxPtmpRFRa
	 cffycMqQpoeC4wI2pN5taV3ZDrmpbvS6HGqP8Q6tg9d3RXrKHkNnWneGCv/Fq/uDh/rup
	 0ir1njTjhiT2keyGkLlssJFRjJl1YwicDEdTcG55NgqzihuL7zz/ORP/IZDJumHQVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067906;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EKmylOdZuh7ai9ZvSamrzpHKa5JOWe5+ptMrnumOQwI=;
	b=MOn75r9YwpbqYXAhUMlIpZxxg5Ly18NH3ZSTwmhZivhjuzDVCbUnIYq67RpUNe0tnbFd
	 E15HoHyy1LIMWgGxyNfxv6YUxF0b/3Hlb4qgMlORoagTxRntJtUabAWPx38hxCjnxQLE5
	 vw2axxHxC/63hMWS2t9rpMcuNfZ0YhXskaDuxnAiz5Jsf7j8dGFm4YzZlTFnvWpkDNapx
	 nZWkfaOkMNN3mnljlKUL89hIkr2uc6i48IU5Vo8QAQBd/gO7VLFEug0zIIv7orLHGSGQ8
	 2eFcMRziDWvRRZ02GMni5AWDLg5oR38ai7J2muzjV1V86rb+6G+RGG7Eeyf80oxAP4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SggPkpR7;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A445606A31D;
	Sat, 12 Dec 2026 09:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A445606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SggPkpR7
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad99f9e;
	Sat, 12 Dec 2026 17:31:42 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Stuart Hayes <stuart.w.hayes@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: dcdbas: free SMI buffer in dcdbas_remove()
Date: Sat, 12 Dec 2026 17:31:41 +0800
Message-Id: <20261212093141.2754741-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269980c4103a1kunma68a990811136e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0hKVhlOQx1ISkwfTB8dGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=SggPkpR7/Kh1dTei9p7jOkvc+Id/6dWDjSUeTYe2WqaeqC8fO0nbkxoqSgx/GLEEf1WLYL0ICzr46gm74Y0Ovyc11fz0Z3RdqRtLr1ofnyJ4XvmJTpbicssZXwivCalASU+iJ7UwJqDuc8VKIcpsUM4vdB72kEDnSfo5o7OOaU0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=EKmylOdZuh7ai9ZvSamrzpHKa5JOWe5+ptMrnumOQwI=;
	h=date:mime-version:subject:message-id:from;

dcdbas_exit() frees the SMI data buffer with smi_data_buf_free() before
platform_device_unregister() removes the driver's sysfs attributes.  The
sysfs store callbacks can still be running at that point, so a write to
"smi_request" that is in flight while the module is being removed keeps
using the freed SMI data buffer.  smi_request_store() takes smi_buf.virt
and then reads smi_cmd->magic from it through dcdbas_smi_request(), which
is a use-after-free read of the coherent buffer.

The window is small (the pointer load and the magic read are a few
instructions apart), but it is reachable.  The report was reproduced on
Linux 7.4-rc6 (292ac9b693fa) with the unmodified dcdbas module, and the
same report appears on current mainline (07aa4b02beee), where dcdbas.c
is unchanged.  A KASAN report in smi_request_store() is included below.

Free the SMI data buffer from dcdbas_remove() instead, right after
sysfs_remove_group().  sysfs_remove_group() drains the in-flight sysfs
callbacks before it returns and the platform device is still alive
there, so the buffer can be released safely.  The comment in
dcdbas_exit() that claims the buffer can only be freed from the module
exit function is therefore obsolete: sysfs_remove_group() now waits
for running callbacks and removes the attributes before the buffer is
released.  dcdbas_exit() no longer frees the buffer and no longer
dereferences dcdbas_pdev after platform_device_unregister().

Fixes: 435a80f610b2 ("[PATCH] dcdbas: dcdbas_pdev referenced after platform_device_unregister on exit")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_KASAN_GENERIC=y, CONFIG_DEBUG_SHIRQ=y and CONFIG_PROVE_LOCKING=y.
With the unmodified module an in-flight write to smi_request reports the
use-after-free below in 5 of 5 runs (one without the window widened by a
probe module); with the patch applied the same write in the same window
reports no use-after-free and no warning in 4 of 4 runs.  A reproducer is
available privately on request.

[    9.938655] BUG: KASAN: use-after-free in smi_request_store+0xa1/0x120 [dcdbas]
[    9.938663] Read of size 4 at addr ffff88800c880000 by task sh/94
[    9.938672] CPU: 1 UID: 0 PID: 94 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[    9.938682] Call Trace:
[    9.938684]  <TASK>
[    9.938733]  kasan_check_range+0x39/0x1c0
[    9.938738]  smi_request_store+0xa1/0x120 [dcdbas]
[    9.938744]  kernfs_fop_write_iter+0x1ee/0x2a0
[    9.938753]  vfs_write+0x5f8/0x7c0
[    9.938768]  ksys_write+0xc4/0x160
[    9.938789]  do_syscall_64+0x11a/0x610
[    9.938795]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    9.938826] The buggy address belongs to the physical page:
[    9.938828] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xc880

 drivers/platform/x86/dell/dcdbas.c |   10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)
diff --git a/drivers/platform/x86/dell/dcdbas.c b/drivers/platform/x86/dell/dcdbas.c
index 678f44252..c712fd05e 100644
--- a/drivers/platform/x86/dell/dcdbas.c
+++ b/drivers/platform/x86/dell/dcdbas.c
@@ -703,6 +703,8 @@ static void dcdbas_remove(struct platform_device *dev)
 {
 	unregister_reboot_notifier(&dcdbas_reboot_nb);
 	sysfs_remove_group(&dev->dev.kobj, &dcdbas_attr_group);
+
+	smi_data_buf_free();
 }
 
 static struct platform_driver dcdbas_driver = {
@@ -756,14 +758,6 @@ static void __exit dcdbas_exit(void)
 	 */
 	unregister_reboot_notifier(&dcdbas_reboot_nb);
 
-	/*
-	 * We have to free the buffer here instead of dcdbas_remove
-	 * because only in module exit function we can be sure that
-	 * all sysfs attributes belonging to this module have been
-	 * released.
-	 */
-	if (dcdbas_pdev)
-		smi_data_buf_free();
 	if (bios_buffer)
 		memunmap(bios_buffer);
 	platform_device_unregister(dcdbas_pdev_reg);
-- 
2.43.0
