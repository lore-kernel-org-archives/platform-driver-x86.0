Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869429;
	b=uTRTw9QqryMB2yVRDFsmRp4fZ5a82IISKQgKUTDpUPP3283wWYMTeJ/Vp3VrlKWxZvAe
	 OilhoDntb5FIyT+79wSQ06VJSlvC1MmavM3yQxSNVcPUDF4qEvtfIFmZ2rLVCULn7F6Ug
	 G/mtJ1hdCfmFK1G/w0Ev0uDarpPM+FLhJrNTVY9i68aSUSsssqUfY4pif3zyJh5kCZHOn
	 5cntbFcAuZHt+m4vE4xCky+jB/iazK75D4od2GjWZRpPWshHKje7kCbnuYF/m3OPesdIa
	 n9Gm6wNOQSrAOg79RsbmD1ZKuuHWFekOcX4ZROgxiQegeVV5yHPfAmrsbJenQ3C1DJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VlxePShxo+1xXRU94XTpEZimJE8k0APA1Sg1Kko+QXc=;
	b=VOy3V0H6A4Vf84tvGPrivmidKB03LRgl4YZQFWFzXYjKXiyLwNavboQbwcnYRDOHo2Ld
	 nXw8h4+qoPv7oyeMEmbHkxxVhN+rf4Z9sihjo3E/zYX/apK9VY7wcWHbofsrAISmwa8gp
	 C0yPn1i7lVAIlvvMxJDEjBhfX+yEgnwn3Fq6mSba4b62eX8wf+ike5bFyOuwY7EllOJI7
	 /Y769Ik9owAsk44X9PouyHn92IT4I7NO7qn+XLHuWI0irr5+NDRU9yg5agQo+HReo/iYh
	 6UwhQEsI2cspGKbzZwlnsISwmtTRbJ1odE3mZEf7D9YOGVSxbOL31vJ5c3RWQeMsjkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0feTH00;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0EB606A31A
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 16:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0feTH00
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so35454a91.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 08:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869428; x=1798474228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VlxePShxo+1xXRU94XTpEZimJE8k0APA1Sg1Kko+QXc=;
        b=v0feTH00ARzTyespHcrnlymsIFHV6L2rDCO/E32sGFez0W3o0LH+6reuCZgOQMDgUz
         fAja5xx3Jsx0sLp6tgg/unGPcOBkB9SqYsoC05pCav05fga2Ia5+gZktImgrwrxmpmyO
         LMDgEC4TlFO8YjDESE5fVbF7OldgsZsujh/aLwunNZQgFiNjxeojxwaSJfb2R3izyDqS
         1mYZzZiT7DLIS14uIyLTyCL9vA2BkwWHkJcYwq4ZP1rR5gMNXVEVToZrT5zYqKhEVQKh
         voLhzAeehkSmkTOWUPSq1aWQiungPvN7wS/MwyLlCrqa6+9ZqA+ivBSdIt7q7R08YKmx
         AVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869428; x=1798474228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VlxePShxo+1xXRU94XTpEZimJE8k0APA1Sg1Kko+QXc=;
        b=ueLgLzv0JlfoWUFWwSVvBM1/San1eQr2CxuisHJf8RkkvH3khNokoeL7cxTQc5Pr3w
         5TNT0o72A1kqR6CqRCOGrGc64KJMYKlDG6YV61TSSpfIur5O6CN99rPRLhrB2b/FFDtD
         DK+BorIs5SM4WGiluYiaeEwdSk3NM8rsEuh2j3H/OzxJ5A30QfB6A4qzpu9zW7H6omUk
         mCWMxuVBmbBMEF/868rXZMQn+l9hh831qCX4/J5+Ny2qIKGqTysSlal2heQzeekh7lFG
         To3wi7ojT/yYP+trSWPH+fbrwDIx/MUflzDce7kSZViuP5X/48eQ7MZvRuQiTfzHvGie
         pYPg==
X-Gm-Message-State: AB4q+uFT8uL4GOAHmgA1oiwidQeQNSecVA7YmCkD9eQRrhHVH5vz3kcl
	Ae5KXlx0xgQ9foJmChAOWJ73kDz2Xrrb6E6T/AHmWFzZH1xLcG4Rt4jH
X-Gm-Gg: AZFdTZfFh6Z9iD0hEWR+CgX3kZDT2uyxZqvGfob/VayRatyA1YIWo6fiiRCiuM+1gym
	EXHU8ZGOceQj9r+is8/D7OURuIPf8PwPMGZXPSVKoImt2jrFhZy0VnvN92LG6lV1CGRmOCJa30h
	kL+vRWxMLQnnDBhKlHOpQYdZtjV3RkDLpvkbZChdklWCV4WwOkisW8BAeaGYnh4Wl1tIUO+t/EG
	h1HzLxbpfwEwfoCF+sQTaPB55B5VuF+Q0dWlsqfHGqQwF91DcJ16UwjgndKkJBK8oSVTKhAjgUU
	pL/QT8+ZqrVJoVYW16jZfaO16hmLRy65O5aRIBypDS1TJjYMjdPmehEG4pH0xxm6sdXdenPcbn5
	NV1sfdxufz736EGGc4o46RC1hCxsCFF+zGz/MSzVy+KOA1aKwUH0PaLt5J7PO4EudxoSEA/GjvB
	ih+kWez1A5KskaEQRVK9tznQEvOPm8Tmcv46Ng9kD96GeU3Hcjaq2ql2o75VS6DB7gDFbjKjDDG
	GpT5sIgSw6+YTpBGtFf96t26PIS+vUyex09JsczPGGBR7HNQQgjeqAbuIn5Rp2Bd4eOwSFihnTh
	sIJq9Wbko0wfsmCltOUCYEgI9NVqI9YSR+Or84yEX0vv/95En902RB9k9dSTjAigx3X+4NHOjvi
	IhGGL0hDyAzQaJTs=
X-Received: by 2002:a17:90b:4c4b:b0:3b1:8300:f48e with SMTP id 98e67ed59e1d1-3b9b3c2c428mr6302058a91.49.1797869428192;
        Mon, 21 Dec 2026 08:10:28 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm4403362a91.3.2026.12.21.08.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: think-lmi: free signature buffers in kobj release
Date: Tue, 22 Dec 2026 00:10:22 +0800
Message-ID: <20261221161022.557060-1-0xbeac@gmail.com>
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

  BUG: KASAN: double-free in signature_store
  kfree
  signature_store
  kobj_attr_store
  sysfs_kf_write

Free setting->signature and setting->save_signature inside
tlmi_pwd_setting_release() instead, matching
commit 23dcd7497c22 ("platform/x86: think-lmi: Move kfree(setting->possible_values) to tlmi_attr_setting_release()").

Fixes: 36560efeab32 ("platform/x86: think-lmi: certificate support clean ups")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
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
