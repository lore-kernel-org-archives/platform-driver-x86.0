Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005232;
	b=qu7I6xfx9aNGXPLrvNi5BjiIPOIKAtKZmWVZ0xTgcJz4TJJSq4if0qkOAig79QeFDpC/
	 C8+mOrODrt7nCxuEeadwehgzL6HblpysGf32HvvxjWgjyIlVQTScZnTsAgCru20IkNIU9
	 Tx1fnyKrDxz6+5RRBCJ7WSVFrxjrnbbCL/cdT4t27kyPfrS2ybDEDdx/Ef1J1L8Tb9OsJ
	 4MxTiMoJK3GhRqUoFBa88p8z7Nap3NM9kreyVuxlGDmmAg94YTH6RM5z1RbM5gmIxzg7c
	 I9cWa2Vc9O2pke6aZyQlpdkdoNVYA1PRJP1SUmDSKoh6pU0h6dShwDyIw5aCJs0Pt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fRkf0xMCBPunEp/U6Kk/gFXq4QpbtOWpUDbp+zBWE7c=;
	b=K8gladlDpbLBEnPVW0mq6wepeHaB9PKY4aibuC+Owaxs5Nu1stXXiF49bOLbRDg4ZlHP
	 JJGbQ7t3HnwDoa0R+Fp8rzYw8Xr9ol359BKYMD+QuUC/ftU/sgRu9qo0oc0dy32EFgOA6
	 2zJlm1JsMB50qx76TrEaTPPi3GIPZpWtdetGAdDEJeOCDdolmMqc6GCIphIwVfg6OxT2H
	 14vzNe7s/qZgNFfcOI9j4GVmOUc+3OFcymVrqPZlsWBPfmwV0UO2tdFn1o1JOkVnpXIM/
	 YdHyUx5Pp7a9uq8pC+PhFR0LtLJPmJbVhfHnfEqqYkOuSQ+y6o+boi+jzMlGC9TP/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Acvctl+/";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D71606A334
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 05:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D71606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Acvctl+/
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso547858a12.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 21:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005231; x=1798610031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fRkf0xMCBPunEp/U6Kk/gFXq4QpbtOWpUDbp+zBWE7c=;
        b=Acvctl+/ii1BkC83v1CE31MxDetmJl5nxRhCY+ToSdimDASWrllYQazWgvBfxPHB//
         Ebeqt3UYIyklBxubrM8Dc8BO4awKTA4/q4RTHYJOnTlz3xOy19ReZlvnPagk/91Hu7Gz
         MfGjWV0AShlLMcZDHzPZDBed3jyI6o1eBfWYGW91mz/DuRjkDhY5jMo7d6kRa3V6DGB6
         RHW3QfDOY6wAMRuNmgy3OIOyIfiFkCeuRFnOkjOCsUsYf9kmee3bQoujZqKOEqplMSz+
         VMG+pyI2fAnTPeb+AXopxy5N0IIxCmCyO8kntRnN+4ysAZKJJU5xEesrRvPDJ2nHK8U2
         dOXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005231; x=1798610031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRkf0xMCBPunEp/U6Kk/gFXq4QpbtOWpUDbp+zBWE7c=;
        b=W/A6Okm9DG2h2KpR3PZY9Y/UtUwAx1/jqOldPCuCXeAZ++iQgOSUW0ANG28rJdZo0B
         WDn3FM1JGPU4nHzxPDU1m0vvWFbUSE14hUHWZifKf59b/ezCA93uCEYWiczBnBSV/67O
         INAZK086YWa7ykONpAB6kdvyPW8aV9fIdKjRX0hYmuS05SnzNkQSvAhBJmaXkuBfVq8c
         TNB8RBuTFqbqffsLqBrRm4+idWh3jL+Co3AW5UwKSrovQW0dZ4LVmA+CDSdK98IluMVT
         mb9t0mzZfp3xoVeKgusk51iZM6gnzOp4DIn9fbvAyWgBCmGs8drUUXHlaj//V8vJfr2l
         bbNA==
X-Gm-Message-State: AB4q+uFH05tPo62uxmFYwCbWcZsr6CL/TuiF2qfsncYlfa3tmBRaOCPQ
	OFkSrGdIz1GoBA95lXI+MBsfi+oBtcfPLlyZvK/FXjEBCReZuSdsKGEW
X-Gm-Gg: AZFdTZfJHnjnz6b6iSUD+ZlHLhRC/80rNNUFk6o5fszCEj0bNFJQziy7Kbst7vpFQUJ
	gC23qbbBPh3jw+UVPzOj8FU4GldDIWgMYwXOrPT3mVj5BqbKfYUtlKxgnODxPFFohPzzje3jlal
	pxoIAeMjJSfOgftZ0AgN8IqQzi2rIN5IGcU7TGVGipSACFdkR9UmtTBL9qCsrydsZMRskYTsXZ+
	5SiJguhTC0t7QhlZLRfTI/XpWmhb0VQpIyc/5vFGSHZoZa7HkbT2CEAr3hjOMsNV9RE8ldI0iQv
	CtXn+R63xzsNEMK63ouElRltQnJJKac6+pgfOzRQddcNhiUtSgTWqc1/ugSSitTPD6o2wmDACXJ
	VSJat0qIXnFpwKeprYwUB0cttwSvEcA3hXsb4SU/synbDLMs4FJ0UNoeZaIsQD6XLwp6yckW+eb
	1AIWMy9/zfsgnzhG/7xGQ2bruKXwnzeguvsLcPqzX0qkJ9jb3UsVBHyPoYfY66hldklmD08NpFp
	OdHhE/1gPid1RxsShPYdI37ujGGvcmSgiUyjm4OR6BkKzh0itE/l3fARtjRRzhTNmSf+2j7b5fy
	nJV8D9ji140Tvh2QOpfsp2TYKMTS5jVFI+fDKeNwt6UI2FGjkW4OwLCwlVxm5A==
X-Received: by 2002:a17:90b:3b4b:b0:3bb:6edc:fdb4 with SMTP id 98e67ed59e1d1-3bbbaf8e837mr3495759a91.2.1798005231238;
        Tue, 22 Dec 2026 21:53:51 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([188.241.6.34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fdc52sm84382925ad.27.2026.12.22.21.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:53:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] platform/x86: think-lmi: free signature buffers in kobj release
Date: Wed, 23 Dec 2026 13:53:43 +0800
Message-ID: <20261223055343.2121280-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tlmi_release_attr() frees signature and save_signature for pwd_admin
and pwd_system before dropping the kobject references held in
authentication_kset. A concurrent sysfs write to signature or
save_signature that already holds a kernfs reference races with
tlmi_release_attr() and frees the buffer a second time:

  BUG: KASAN: double-free in signature_store+0xa7/0x110
  Free of addr ffff88800f3528e0 by task think_lmi_user_/357

  Call Trace:
   <TASK>
   dump_stack_lvl+0x97/0xe0
   print_report+0x153/0x4c6
   kasan_report_invalid_free+0xa5/0xd0
   check_slab_allocation+0xf8/0x130
   kfree+0x119/0x410
   signature_store+0xa7/0x110
   kobj_attr_store+0x57/0x80
   sysfs_kf_write+0x1da/0x270
   kernfs_fop_write_iter+0x3e7/0x5d0
   vfs_write+0x6e3/0xdf0
   ksys_pwrite64+0x113/0x230
   do_syscall_64+0xdc/0x4d0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

  Allocated by task 357:
   kasan_save_stack+0x30/0x50
   kasan_save_track+0x14/0x40
   __kasan_kmalloc+0x7f/0x90
   __kmalloc_node_track_caller_noprof+0x1aa/0x470
   kstrdup+0x42/0xb0
   kstrdup_and_replace+0x28/0x130
   signature_store+0x70/0x110
   kobj_attr_store+0x57/0x80
   sysfs_kf_write+0x1da/0x270
   kernfs_fop_write_iter+0x3e7/0x5d0
   vfs_write+0x6e3/0xdf0
   ksys_pwrite64+0x113/0x230
   do_syscall_64+0xdc/0x4d0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 356:
   kasan_save_stack+0x30/0x50
   kasan_save_track+0x14/0x40
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x57/0x80
   kfree+0x162/0x410
   tlmi_release_attr+0x155/0x360
   tlmi_remove+0xe/0x20
   wmi_dev_remove+0xab/0xe0
   device_remove+0xc8/0x180
   device_release_driver_internal+0x430/0x600
   unbind_store+0xf5/0x110
   drv_attr_store+0x74/0xb0
   sysfs_kf_write+0x1da/0x270
   kernfs_fop_write_iter+0x3e7/0x5d0
   vfs_write+0x6e3/0xdf0
   ksys_write+0x12a/0x250
   do_syscall_64+0xdc/0x4d0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Free setting->signature and setting->save_signature inside
tlmi_pwd_setting_release() instead, matching
commit 23dcd7497c22 ("platform/x86: think-lmi: Move
kfree(setting->possible_values) to tlmi_attr_setting_release()").

Fixes: 36560efeab32 ("platform/x86: think-lmi: certificate support clean ups")
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Include the full KASAN call, allocation, and free stacktraces (with
  timestamps, unreliable '?' frames, register dumps, and shadow memory
  dumps stripped) and wrap commit message prose at 72 columns (Rong
  Zhang).
- Collect Rong Zhang's Reviewed-by tag.
- Note: the KASAN trace was reproduced in QEMU using a minimal custom
  ACPI SSDT exposing the Lenovo ThinkCenter WMI certificate GUIDs while
  racing concurrent userspace sysfs writes to Admin/signature against
  WMI driver unbind.
- v1: https://lore.kernel.org/r/20261221161022.557060-1-0xbeac@gmail.com

 drivers/platform/x86/lenovo/think-lmi.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
--- a/drivers/platform/x86/lenovo/think-lmi.c
+++ b/drivers/platform/x86/lenovo/think-lmi.c
@@ -1263,6 +1263,8 @@ static void tlmi_pwd_setting_release(str
 {
 	struct tlmi_pwd_setting *setting = to_tlmi_pwd_setting(kobj);
 
+	kfree(setting->signature);
+	kfree(setting->save_signature);
 	kfree(setting);
 }
 
@@ -1458,14 +1460,6 @@ static void tlmi_release_attr(void)
 
 	kset_unregister(tlmi_priv.attribute_kset);
 
-	/* Free up any saved signatures */
-	kfree(tlmi_priv.pwd_admin->signature);
-	kfree(tlmi_priv.pwd_admin->save_signature);
-	if (tlmi_priv.pwd_system) {
-		kfree(tlmi_priv.pwd_system->signature);
-		kfree(tlmi_priv.pwd_system->save_signature);
-	}
-
 	/* Authentication structures */
 	list_for_each_entry_safe(pos, n, &tlmi_priv.authentication_kset->list, entry)
 		kobject_put(pos);
-- 
2.47.3
