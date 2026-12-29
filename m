Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545566;
	b=1Pu5Dc7FZNo4Fs8R07qU0yR2ykKp4sL9Zzm6/cTxJq0Z9eeojMknPz7394VD+2YoW9dQ
	 jwSpJFpleimjJsJL6DiMgw9xOZHEvet/V6qyKKODKhPIo5XD32nXteN8a8hpLYczWKmU4
	 wjlXVvFQcLiV24bZMB5Tlh1ZspdRmtTeFu+vYgOqy9aQVeFWOO0FbvUtbd/UrcyVzdOGz
	 ULaZ8a02kbeOCn5IpSUBTXF4W1mu4ApFo2d10icJMd8uKr86yo1JkTfWMCndUmlfMb0um
	 wCwVy+WHp1NLPSPhO0nv0lFQZBvSngOsxImz0iCBM92X+fn1JTU9sPZKq+P6XrIrVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YWobvdVIhL1PKobQKQlf6dc2aHcRgermi6JrZWyGic=;
	b=bp/tBkLWbBvPyTX8Prga9wxF+h7QHhp8fcK73dXnDRW4tuUiziP/yDRljWahhGMgI8ss
	 7eauaFDf1gT6Dt//pgeSXyGKnC4U8jc3lYpfvQPqeMPzRDv0UwDbcZ3afZtc9GlKd0mGE
	 /SIEi/ZhSzhCROCVVaqdU77mca9GBBXE+eMW4jzfpdLp/joc8LyEKNGaBiKpmzNBzpha0
	 GvQJ1g0XK1/MC3sigRgiv98yFD22xyJNMqgcpdwUts3OgOFzk9RKKydstEbB8FuatTEHV
	 4UrGnVXY5kXMFXC6RHuuglFdH5xSEAxRdvsGoA0/PfrndvM0D1dN9ZfPLDJjYb4Ka1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBDBgcth;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F0F606A330
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F0F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBDBgcth
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so3729827f8f.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 03:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545564; x=1799150364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YWobvdVIhL1PKobQKQlf6dc2aHcRgermi6JrZWyGic=;
        b=yBDBgcthFkrt/yPMHBiPX1s2NoA3HdD2EhbPJrrJIiNS0P215bHHIsY+ahuqc2Nbo5
         89IgBcI5lindoIsz8RwYs1EHypQSX+/dTVuXi/rs37gzypymIuyBg5wVaMEgeL6eMnkm
         qltU/glat4CG/kD/9Mn3XgEO7ame+rZbGbNl1BcyFqeO/dietiAxM4ydhCoRiaQE8quh
         YOBFqP/akph2JOauaRA/2QFPgiQWocBpCZU8NPVL8WnFcMYLWkGG/N86yL2q6V4Zf8mJ
         W0d9EDp+vh+2MIXhIsB+Zy9dZcPsFzn7v9Bz9pdZfeDVZB286eDb4Xwgq1iSMFk9DDM9
         KqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545564; x=1799150364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YWobvdVIhL1PKobQKQlf6dc2aHcRgermi6JrZWyGic=;
        b=LRClBzCNawBXyvI75bprUGaagtSFdDKd5W2Ib92ZPDO+TFTLEMsarZRbbGQ5JfwbML
         KFqT1RMRxZwiFyDDOmzZUjM1DAjsRXDrQsVVMJdCrpbuFsUeqq/4+8ln1MPIVuyZoJCm
         CDvi08qX4nfNd9VeUz8wFNq4XEp5QbXoM+m/cwB7lxA2lSglnJTUoUZHEri6ZHRBV73g
         5KkdozhMhlV6UjXuHSurwJdeGtvlWkNwQw4hxWhQl+vhyF2TjzALzNg4OWEkWu7OHvl5
         afVIc6IGw397JnkI9EJe565tEBX5/8rbmM/7kPOd7MmYvfy9AryZLODQPm/bLQ7YeRv0
         GIGg==
X-Gm-Message-State: AB4q+uEb/B1Y3dZFIJOOun4K4boMkYmwyk5psJWn2uGgBg84u+kxog8j
	ZiTp91zpxelaKOCHKFpi7LR7l+biTZb3tn6g94UFJ6amM6VgEFzKHQEK
X-Gm-Gg: AZFdTZdDyRdIBdfXN4vCw5h1zFFlMoz6gfGTYTsjlYv3vXAz3LzSit/RxFP35ncA6zL
	eCTkfQkYJkK/LVMbgANIpD/1k1h1jK4B9JnJ2tA2MeFj9gvs+4hUmOD+zKHXqEaYHtQltMg9o72
	U0HAl0dB0tGDbDG8XKgc6mWzlnUbMCU6iI5IVGeKX9pebmaqCNxJQ0gflIYGbt+ipcyi4NGHDB6
	zXwqydQJPtg+hnQcIsp9otaqtteWYk6XibyZqAi7nM2U+5yN1dkXqjRiCCc1Jr1TfZJK9vN7FEM
	rnJlTdbVFKG0ZJ6DSONpxm+is1y6mtDGG3Qw9uLw2j61+WIOMtY0F6FEGBLuhzAU/3V8VZ3m0c/
	rofxuwyaV4He1YilfcMZpRpkcJPwpA3PWbEv7+3g+a+t3gWlVpbF+sPEeO9o/313IZTBHWyn/8S
	DztAbFn/3rMGUUgcnbRck90OKqHLof83hQJsQkxOhGo3vklyghcIaJ68KEnshBoYJSAfkCWb0LQ
	U6RoKs4hwOfYEoLeI6qkx5G++Dm/1gTkzNzLFqrGyNo2MWy0LmXI+GqM5/tHaKlU41QnaFdpi0u
	q/Nuhwo4gKQ2DTL3bVD3ZrhGj9I+rIOoF1MowzYipYVTVKBKv751kEJ3Tat2DF85vSrmxLskWm8
	8zsCm+cJ4W+tWE4rUqi+ehXdx2TntPANHl0iHbddsKH/Rx38izON0XVzs
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr16409763f8f.54.1798545564210;
        Tue, 29 Dec 2026 03:59:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm63870006f8f.23.2026.12.29.03.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:59:23 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	rafael@kernel.org,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v8 1/2] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
Date: Tue, 29 Dec 2026 12:58:15 +0100
Message-ID: <20261229115813.791807-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
References: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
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
This change belongs to the two-patch X91 actuator series.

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
