Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237264;
	b=Cwo1wqse8hBdlKjAoNaX1Meyl4JfhmjogYUvMKHMpV6U3qIhTw1qe3RuUC8Y4Cl3PKkQ
	 hf5gXeXOYr045SNHTO+YCquGBdDM/Trhl2ZFxcondPz+ynVwRuiLmkFpAsHStMHIhp0VC
	 xgpuWagj01pr4H+JcPw8WRSZG6jCGI5to8LyigrdSMo8iPLoxkKazI/ClAqSpjulROciK
	 ysiJqc1mHO6F4RozeZjV55TMEe9n064x62gdkugJWzn5ASczFT+WyBZSPSZsbfZgkCr7E
	 6/uNfNNXNhWMmJZnUXX9rJlWqpZEZwuW5XB8z6UMsoKJIO/Jwnf5J2t9jkDy5SvYfxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
	b=DV3rhN5W+VwNkiOSs8D8QKnWzvX5qDJNKfn5/dsnM+tuPdX4U0Sx5XwsQFWZne6KxrCY
	 agIzoDED3a/6IRYKE0ZpG6ec/hUBIHL4t0tX4DSXRJDkcx99w8N/tLUs9uSyn5SzMcn1R
	 b7NoyEHJunRsf8kLrDiLR7Cz5z6ReuCaCMxe0efATpuIarcjZLZXcGpn+TNG1ldnd2dxX
	 uTbUDZD6STAqI/86t4iyjM8TELa2Z/VBDZfUjZtBs9HZ2YtvmUooLfr4UXd/2tF19FKRu
	 TqkUCuspvoXovKVAjc4UZDy7eRVvVQlt7ICmxitHN+IaZVRm3ucNoLS4klRrNDuG20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MybKogLB;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235B4606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 08:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MybKogLB
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so7142409eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 00:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237263; x=1797842063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
        b=MybKogLBvWk+xTGul1n+v7YHpAOZrTNyvBCwQbB2cC4fWzdhzl1JI0bLh7qGvM6LxI
         5TKPKDxQ3GfB4AFKUbT8VmgJLuG4aIBP+K/A8RjOdQ1hO6uMScKKSmzQFO8Gh5cA61Vf
         X0v5rlWbBsX0fj6Jc0yZ1Qz7eLCL52dLXGJZ6F1bJMp/1Y4scAlGU100WBCcrTXsEjTA
         67N4XgUwpEPO2Rh5LZkoEXqCP4tXmMVqld5S02bOqnzTxWiQbpoqKhRi2kG5KQhtoGcp
         k4aKzqAiKGQS529aKwIobS2a3K24AOgb3QiYse0UMSAKtjcmMYvBL6+Iswn7N2KQ/ew9
         E6yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237263; x=1797842063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lr3jwbdVSA9qemSFHjFcyY6nU/bViOp+xbjTZQpOuak=;
        b=sdTfpXWzcwDcRdGSd2UPsUU8Ufw5M9UwTb6tGCTNaTSzw3FhY1lntTd8RRKQdvU4zk
         ayT6lSQCC5wn8Wty0fJVdbs4pNQ2+vY/w/3NpW3FK2h1x1d/N/pJdxBH6+a6FnFBUIlU
         VdWFI7DMbLCyx1+0XHbSoQsGXyPvQE8eTNRgZ0JprE3whUM6uUdsJ1SWj4j2ov+GlIgc
         ybly3rvcQ05uJFWfZecNDzj1wvIocB136eXmRoCqjpfrfY+U0algQlp1pd4yacVEiIkk
         yeh7TJJavNvD/yXJjkNBlUmyk6SONqAQTp61sEw/xHJz+LoSvywvKY3o1s1aR+lRr1Hf
         5/iw==
X-Gm-Message-State: AB4q+uEdx/3poaYbrQW9K5MRus5Tj8qUr9p2uRTCHnwJZEFUd823Ngvx
	qnPXeUWPcRm9Gjp8mc5zTLjm/AAIQ+0TmlaOiw/S/wLZQnwjMHmNkwa1
X-Gm-Gg: AZFdTZe4wyzc9JC94F+y2IL7ZJ6C/BWBH74afx89G9sbDXP5A6LXLL7ezlB1eadd4MM
	0dnAukqBgQyX/zyFzK0CSDmrcQrPEeGa8HvISpGDuAxIcfmgO3zlzIzH8a5GAFUIgFBvwFTcPTm
	M4AJW5/xiaU3sPDq+NqSw6uT40gqJg6+qK0lEmABD6DAhpn6RWOJb+c/iQLQ4VgI88h1lsn01+F
	5pcFV3pfJIdEiOBrOE7p5WO5oFI4qlAee7en/bWnN+co8+2LkXYi9CiXzefw2mbp2iQzKJH+gqb
	adk9TcBqfRvcN6yvM1+Yn9z7J21D6ySivkhnN+kFe+5Jmh9HU/3cCTacmIgQBuw1bgxcaq2eRb6
	vYN3T9IPy0bFOrYlUmK9lrxr3CEKupqvXYbo931zD/uPCz4CYx1mQMY0YNyKKOpN84Olfgx8Z5x
	xC3nDiXTTJDjIoPc9lJyHdELoIEq3lNeUJ7LL0SbSSa3F7xjwQ1h5C8CSusXRayRmgOvGWfEjQO
	ZheD/hHMXrhGZXp6fr4smGXnCLUWY3zd3Rlm5nSX/3gy2RFk5w37Swtats29a6lstmDT7yeAVLx
	pPsb2R/qTz+5apmtodaH1+duGQ==
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr6634713eec.25.1797237263138;
        Mon, 14 Dec 2026 00:34:23 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm29004811eec.10.2026.12.14.00.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:22 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86/amd: pmf: Clear pmf_idev when input registration fails
Date: Mon, 14 Dec 2026 16:34:17 +0800
Message-ID: <20261214083417.3846607-1-0xbeac@gmail.com>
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

In amd_pmf_register_input_device(), dev->pmf_idev is allocated via
devm_input_allocate_device() before input_register_device(dev->pmf_idev)
is called.  When input_register_device() fails, dev->pmf_idev remains
non-NULL and amd_pmf_init_smart_pc() jumps to err, calling
amd_pmf_deinit_smart_pc().

amd_pmf_deinit_smart_pc() checks `if (dev->pmf_idev)` and calls
input_unregister_device() on the unregistered device, triggering a
WARN in input_unregister_device() followed by a null pointer dereference
in device_del():

  WARNING: drivers/input/input.c:2488 at input_unregister_device
  Call Trace:
   amd_pmf_deinit_smart_pc
  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: device_del
  Call Trace:
   __input_unregister_device
   input_unregister_device
   amd_pmf_deinit_smart_pc

Clear dev->pmf_idev to NULL when input_register_device() fails so that
device-managed cleanup frees the allocated input_dev without
amd_pmf_deinit_smart_pc() trying to unregister it.

Fixes: d7186dfd4192 ("platform/x86/amd: pmf: Simplify error flow in amd_pmf_init_smart_pc()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/platform/x86/amd/pmf/tee-if.o` (0 warnings).
  Reproduced the input_unregister_device() WARNING and device_del() null-ptr-deref
  in QEMU/KASAN by failing devres allocation inside input_register_device(),
  and verified 10/10 failure iterations pass cleanly with this fix.
 drivers/platform/x86/amd/pmf/tee-if.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb..7599d088ea5 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -477,6 +477,7 @@ static int amd_pmf_register_input_device(struct amd_pmf_dev *dev)
 	err = input_register_device(dev->pmf_idev);
 	if (err) {
 		dev_err(dev->dev, "Failed to register input device: %d\n", err);
+		dev->pmf_idev = NULL;
 		return err;
 	}
 
-- 
2.53.0

