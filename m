Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586262;
	b=Ramkli5WzMnM8AG5xJqbFQbw/czdAGeMauS7vZy0TmE7a09KeWdFNWWFmWCIjj8HjxK0
	 o+t/Rcelb7UrHL2vbjrkDtOjrDtIGeVU/0wehUPbkpG36e3lWRKI21nUxm9mDmavf0ZVv
	 kHAcgYmsbfkMHkkTQB0R+GAtkJE+60DC0N9LRxfcup/NvCiuH1gqeOI4Wucn0fa917IAX
	 GNeQbH1IbODqc20IlESW9rG5XqN9ky7VCPLwhwZ5AqnQvfiZQrFuAFi7BqG70tXY+B8bD
	 JXTpCJbOCrQXqUV8A57a34rC1a7QkQyIaRhfBj2SDVcwKTS+ed7W3rGNOnnoBT2MVfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i14kkJj/p7NdSJYTPKHw+NURtqWU1LamJhMp1vcpiMI=;
	b=kNH8yOVDDO2CJG6ZQNMTQ/3SnJ8hipWU90kwUpOGMzv333ZT1e5AEmX8VaIqItSWSsOe
	 3wXXe+PO3wTK9jX+awokURC4mJcXvUHjTK3zb/bmZIOeXLW6eJkOhqClnYiClCPiywvA7
	 jR1CiF9I+SotQFkE7LC/fGjllclQNi2yL62Gn2rcYK3YeBeQRQtzQYNP4V94gLFoB91ZV
	 3AhYbOSTS5PHUxE5wV4ZRk0Bu9XLOO7PJDRXF2MkmbCvnlIyAu81DWhrN+4ijMee86JH1
	 UQozhx+KrCGp48xkZiHrIqZ67iqWe9pFPje/45V2bolrx7KcMwHIpruC+4DtJdXpDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU53cJPe;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE150606A335
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 23:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE150606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU53cJPe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso58338675e9.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 15:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586260; x=1799191060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i14kkJj/p7NdSJYTPKHw+NURtqWU1LamJhMp1vcpiMI=;
        b=UU53cJPetdWP6mUEgkKF0yJkqwiYP2vL4vYOXXcOopk6owPVtBZm2eSsW2UT5K5zKr
         W4K1xiQIWCtCodUkQrbFhPKupGIRqeOObTLq0/gxB8iJFrJJOymxUru34qy5D/MEbzv/
         AsvGxVuRGv87m+Yqy0XGyMqvotR5afQI9Sr97ayHXGdihyp8mrVGptQpcNXntl590Hcj
         FqdXIZcumxH0kR+b6vdHiE0liu9Eize9xHmHuwzf6wL0dJBCmMgJKaUHP0O6rkhPHIo6
         Mvdp/OVJrcWikr7595wfD6jQ1iiwvy7ogM/UPWvTBCio6Nbjl1tWHMaqV9PthMM8+sEi
         VfDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586260; x=1799191060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i14kkJj/p7NdSJYTPKHw+NURtqWU1LamJhMp1vcpiMI=;
        b=EhBHOzFmNj8ZYVFR6Hkud7SkVWmzHc/QXe0uyEYGhGAPaNp1Upk0uA+I07HNHwdwvA
         a3nWFj315zRr+Swxzsj7sny8q/LOPDYp+tZ0DsJF1iiHK8S8d86bQL2Q5vFjdS5/wftH
         /GZ1KrxIwEdJFDyD2HdJCwnXYLHmU7+4f59TqaWlpcXY8W75hWDKIAGf4nG5p+uzLYw6
         6VtWzhqAWsqTU/Ea2HFFeQoEDcSSWpaAa8zipQTcKkRlkBLD5VwtU5MBEJTzP7gavTRF
         JhTN8hfEur2gyKvPaOvCvJgJv+TkfF3/yjxuzePCfSL4VtHg15Mp+1ub6w+hbLjd2r/8
         iVhQ==
X-Forwarded-Encrypted: i=1; AL+hErH79+v2Ai0HGYbbfysbozpv69oyrK8UcFq57h9g94FWJsiLjxOV62L54w+RwLysYegW6lcQavmllJhuT3YEPmDB34TE@vger.kernel.org
X-Gm-Message-State: AB4q+uHt4qZvzGkUua5g187ou7loai2ND5mOEWhn1C6pr4/ISWXvJIoI
	LYn2fOJ/+MC7U3Nai44+5hTcAmCQa1Sq2igPM9lTDBE4gpVaR2YBK46x
X-Gm-Gg: AZFdTZcyPdGVyVczHF/s/O3N0e0mx+Er0eXuRYpKKwLAae1IbhDq9sEyuKW3vxVnRL1
	xzzSaH60gEIcDxugMozQUufP0W+UUxRVLn4GxVUB8J7EbW/uVdKDWLOY074MiFe7YBZH6H+Rca7
	Abd9iKM0aWs3CwwSGItAdQYK/6t+KRQeNfdt+ybe2qbOhYUHR0RyqhyR6tFYw/pVWLoP3GpzyHi
	pygZE867HejRhMdvuU7blMU/yPfwAxeHRBWIwmRg9k6rxmXaf0kIg/ixdoxS9j2NnFjkpsbHJnZ
	fgg1MRkhtMwjeN3NpgBSgo9DjSYKBfH9diYrZxaLBKIgAKlyVCexJxwWJ2PFv0T9h1LL6Y7MO1Q
	rywTiRmKSYDgDBjLJzxrMnsvirs1Pw3VrRpS2poIzLVO4Yu6Bmp2f64DKAOcX0N8HUIkZ0xnWnN
	e4XtM0HbkrgUbPIcYQCL7jk9tiYSz9p8W6G760onFjjAuYC2fMBGz8vLNNsWgd4x/PIu+jtIvcv
	X1d7XF36x17pu1XN+5DoXVC/DYTViXFfGANFVqpqyBW7AXm3hV5NTTc7KLll9NKr/IFO3Kfr2ll
	P61AZ5PxIZdMxppQcDf0Z1dze7IEWIWcvHV+F+cpzRPNad548RIcd9J2VLPj7KCZ41PHgbY0oXJ
	OkJeZN3Z/13T0eRttl7XQezKXHhgpmlEwrfw=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr411728845e9.6.1798586260138;
        Tue, 29 Dec 2026 15:17:40 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:39 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
Date: Wed, 30 Dec 2026 00:17:31 +0100
Message-ID: <20261229231729.1593026-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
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

The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
properties needed by drv260x. The driver fails to probe the ACPI
clients because the mode is missing.

Leave the I2C addresses free for x86-android-tablets to register
clients with the board properties. Skip only DRV2604 I2C enumeration
on these two models when tablet support is enabled. The X91L firmware
has empty _PS0 and _PS3 methods and no actuator power resources.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmail.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 drivers/acpi/x86/utils.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index b6ef5dfb662a6..183028a657851 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
 	const struct dmi_system_id *dmi_id;
 	long quirks;
 
+	/* x86-android-tablets supplies the missing actuator properties. */
+	if (acpi_dev_hid_match(adev, "DRV2604") &&
+	    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
+	     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (!dmi_id)
 		return false;
