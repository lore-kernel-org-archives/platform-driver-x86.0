Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534865;
	b=R9fb+AFxNHBaTmN1r69l+5kwt4JOnK3CEHdp2fKJ5+bN/tFIzdWKASUOzvxMmRnUl8fD
	 m+2Y9+A7RfjpWUPZ8G1FQ3RUQXXocg8KxO8dgrTsTtocpQUvGM8K9nmV8li2Or6AX378g
	 /00sL9KGjsSVCV3x3InI9s+se27Erzw1q0VcQY3GcoYv7tphDr6oJPalTk8HmXi6EJS+m
	 hPM8BPu3OK5lNZvQqfqI0qaqScoqIM/64Ed6FQEEwv8Qih1DKREbIHQL4o3xbejDIgui8
	 iH71N2jwnpijzlUh6oHZQjR+phiPjtNcPr1bD8KoBNucOII6zciFDnZuuHMkKmMMyww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534865;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=oui8r8NpsFVfraOCY8xu23V78u0MjDNMlbdmhFsIEmY=;
	b=hfNlzcNsiRVPmFYDlBEYdI5qtxKt/oMIbfHKFO3TOuLtJ7uWL4wmFgaGNI6/bhxaH+UK
	 evPS577FP39P8RmUtTFHddnjFyVrt1cbTaKS+B23FmY6oqVDitY4G91+eIEq24lK3fYem
	 L0JLcZeUEe64S/leXUA/MlfEmfmFn2qvySqbqPy4CAZBPHlGEnQNHuiHACo7ZPDuZ+GFW
	 e1QQHfYCb5/hNbdc/O60rhbk7ptni/myP4NZXyXh8Eleq/u9z2JgGxq/UEmEkA1Gt+jqb
	 NwfmtdfCKOLn69oGi7x4f6l2iH5MHqRCxJYsP1UfYTyhL5+W3amEzbTDnNqaLQzzpvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RpZ6Exyv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A942606A697;
	Thu, 17 Dec 2026 19:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A942606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RpZ6Exyv
ARC-Seal: i=1; a=rsa-sha256; t=1797534740; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UBjaVlO6AVZKvv7E0a3delfij3tNckYURmIq8jhOhtLxuFrtP4F6KijBXHg2dsV8butTCkgRQuznw8OFv1E9ilO7Jy+EgjbRPtF7jDLnmg/yCuJ+GUni2i3JDAe+ZsHAYSsbAkbtgU6SDa7JN62z8EICFz0y4aedrutdHSc+8HE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797534740; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=oui8r8NpsFVfraOCY8xu23V78u0MjDNMlbdmhFsIEmY=; 
	b=JAbS2L6C7La4lTV1ZEBCeyoHGxVE7vqAKMH4n0jz7CXIG95MoZ7BKV5+jG5RfMo8ZhjBRiEl/+aLdByiNA9Xa4O0rStMdPh65M2dFzvdZuZaJlB9SVuoo59Hskm+cYqbWZOqTxPRFWsVdTfpP8nZQRdHtxENSYjMhxpokWgGZLU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=RpZ6ExyvlFKRoEH2EtrDPFRsJB/CE1/63QtJFUKBkE33ZCbbOfw6oxZT3cK7S5s74O+LgSRrh+Z8JTboa3c5TKgPIGhvi8KJ5RXjQbt1VE8aV136Zp+IvIi8JKByV5xuf9SyxY3XndyfVq4yZM8w63AitT0vnvNqJ3wfu4WnIXORuqjLk/7Ny5EukfrY8ZxzuvNzLgVqPb2SDK0DwC0AYV3JXD056nodpPWcN+wPCYHCEQtThOuYNlOk4UqAZtvnQ0kUXNdxwikMC4n6r54znkwVLo4FPerx1RinAvtY8TLsGVlou0jpIbxTGTZJaQbEKSYNHOH8r6GdRhuVpIdM4g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=oui8r8NpsFVfraOCY8xu23V78u0MjDNMlbdmhFsIEmY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797534739752861.728040383709;
	Thu, 17 Dec 2026 11:12:19 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 03:11:25 +0800
Subject: [PATCH v2 5/6] platform/x86: lenovo-wmi-other: Repeat HWMON
 channels with designated initializer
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-lwmi-fan-pwm-v2-5-f2546bdfa010@rong.moe>
References: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
In-Reply-To: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 Punnay Sharma <punnaysharma805@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Currently all repeated HWMON channels are open-coded, which is hard to
read and maintain.

Introduce LWMI_FAN_CHANNEL_INFO() to conveniently repeat them with a
designated range initializer.

Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/wmi-other.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index c00e24f7e367..dc5f38a6645f 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -488,17 +488,13 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 	return -EOPNOTSUPP;
 }
 
+#define LWMI_FAN_CHANNEL_INFO(_type, _flags) \
+	HWMON_CHANNEL_INFO(_type, [0 ... LWMI_FAN_NR - 1] = (_flags))
+
 static const struct hwmon_channel_info * const lwmi_om_hwmon_info[] = {
-	/* Must match LWMI_FAN_NR. */
-	HWMON_CHANNEL_INFO(fan,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX),
+	LWMI_FAN_CHANNEL_INFO(fan,
+			      HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
+			      HWMON_F_MIN | HWMON_F_MAX),
 	NULL
 };
 

-- 
2.55.0

