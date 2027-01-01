Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786038;
	b=hN2l5qsEm2iCTl2ysz8LfJcUGMuGjqyyKT2ho3wl1P8FDl1fHqIoSNanh6IR7M7E5+cM
	 li0egMoBgMyx1XfzOkLlz4uTeFWu+UYxdC9c/vozIvRena8CtDKRbIF0XZcAylQnZv1Nz
	 nvJqev2pQ3MFmmslx41GhrHtaXh65uJ5CVsYS2j/jD7DAhRKrhW5Rj3LW59nXPxekrOP2
	 F6f1HknaBGLIBQUMjXkT72qMcZ3hUGg2d0rB+hhwGpDNyun+fIt4860O+/jeaq5iIBRaW
	 2zRTed0KFnzXJE7wZ5xd3bL5HGZD4Bx/YP37ppavhCkXFuSbLmwnNbcl4Zo6/XF1DoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786038;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YoIndm6KIBUN4zYi+45bHkI+qMOhHMYFbX29F0rkMEw=;
	b=XHlEEGx/rH6nSuMAXc7rfzTC4AK9xcduO4XWY98peyrTmTc+SRGZ/78clVQBcmFgjgRp
	 bv5cJX4IiS1NFcYrqP2eUHiZB/Fwr0qjzpkPvM0AiA3xAe+Jufzwk6bX5exgjdDwEXoCa
	 A8X8u1+Qh+/JiNzPdqbPSTa6rG4ipvLq2eV6FvaewSJ2gzP5I4nhwGXOolPLvI20f9HMK
	 4wx5t7qBKDVH7iLPVBor2c+nJR0K5yeHRwafX9dvqBTGPFyaapiFL4fh3MrT+6YVl0jZ2
	 2hFhPdTCh8RsuuBKEQPGHhTUx66+rg8W5q9ZEWm9iSCSkLxbBh+VB6qgT4kGGM02X2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZINMO82T;
	arc=none smtp.remote-ip=91.218.175.76
Received: from out-76.mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851BD606A684
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 06:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851BD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZINMO82T
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nxzVmBlEkxMn0FCi6yq2fJlYN3ClUPkflbh623MC3OA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798786035; v=1; x=1799390835;
 b=ZINMO82TFaa2X6vHka8r2lAkdRViDS+TQgznoVOcCiYkDVhNzff+ujl90hZIvosQTYasx1Ls
 ZbDfrHV2GZ2qaDtLHt9SoVNOR4vnE7MYN2z7ElYyrZIkWmYAzR/63NrcMBO8+ooHehk6CPU1sdR
 If0sG4NX98/xQkfcxprlSjuc=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75b9b7905dede837;
	Fri, 01 Jan 2027 06:47:15 +0000
X-Mizu-Trace-ID: 75b9b7905dede837
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: prasanth.ksr@dell.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: mario.limonciello@amd.com,
	divya.bharathi@dell.com,
	Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: dell-wmi-sysman: fix deadlock on module unload
Date: Fri,  1 Jan 2027 11:46:57 +0500
Message-ID: <20270101064658.62772-2-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101064658.62772-1-muhammad.bilal@linux.dev>
References: <20270101064658.62772-1-muhammad.bilal@linux.dev>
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

release_attributes_data() removes the sysfs files with wmi_priv.mutex
held. current_value, new_password and reset_bios writes take the same
mutex, so rmmod deadlocks against a pending write.

Drop the lock. The files are gone before their data is freed.

Tested in QEMU with lockdep, with an SSDT providing the WMI methods.
Not tested on real hardware.

Fixes: e8a60aa7404b ("platform/x86: Introduce support for Systems Management Driver over WMI for Dell Systems")
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 drivers/platform/x86/dell/dell-wmi-sysman/sysman.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c b/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
index 0a5410bd9ad8..11b92888a1a2 100644
--- a/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
+++ b/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
@@ -327,7 +327,6 @@ static void destroy_attribute_objs(struct kset *kset)
  */
 static void release_attributes_data(void)
 {
-	mutex_lock(&wmi_priv.mutex);
 	exit_enum_attributes();
 	exit_int_attributes();
 	exit_str_attributes();
@@ -344,7 +343,6 @@ static void release_attributes_data(void)
 		kset_unregister(wmi_priv.main_dir_kset);
 		wmi_priv.main_dir_kset = NULL;
 	}
-	mutex_unlock(&wmi_priv.mutex);
 }
 
 /**
-- 
2.98.0

