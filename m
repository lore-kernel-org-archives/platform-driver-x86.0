Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504823;
	b=GtFbzxnhAL2Zmynfh/H/MXxtswPkVCV/xDC0M6CjZKo41plEya51+IiqyI/pkAeB6xdG
	 1+YnBFrCJPwixgyKG7bA/DU8aIgw3to/Qo5qOz+LPoRtXt6brtoRqwiStUj6wJh8uUoI3
	 BHmPwm1ESdRyUderzgvPxDCAiykaUQjZ+pEyD0nEe4J37lOhh4XewzNiiEqILgKC1m7Xt
	 N3Mfx4enEYThnfOp0jFQEIKK17X6N4kDR+AXPRhPjeDUs4OhlnWGIr5Om35GS/sFQLSGb
	 bxgJ2o93SF7WQ7jlcA8XUSrMYDsmkYZ/E/MYseI91qEHrk5MtmBDKMT1VaJI2ODn8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q0KGwRYsqsg+52BxUUK5fVa2Pt1RBcgFjvRC8uW2DEY=;
	b=rFYkPMJRh7o3X6Gf4PjcPv2r0+8CexoWgV4H3Hx8bfC4ix46fR+cxyzpyFVVJzS8PsXZ
	 okBWdkuACRftG5o8hprkmbke1EPl9qzSQB8MLt8UbPygvmVxzYTu/baQ+uLrK7JSKFEbB
	 NLoh4mWwfdwD1iwA2VsZh/eXdVJqvobu4QzXpQD4WreR3efqPkCuLU2SSURL5rGWDqV5G
	 sNuZ82tVrQ/PmS/o58Q5+pxEpwBVvO2tPxVDVPxk0xnAt+spPTlsIn224Rjhq+NO1AKWv
	 mNkXwpyzsnyKBCNOsWQbLOLnjSFTRxbEQGCSZ95hXwgbAwS8VLvAiye9nUG1DdfF+pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2uQrY3Q;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5EA606A322
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 21:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2uQrY3Q
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so404411a12.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 05 Dec 2026 13:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796504821; x=1797109621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0KGwRYsqsg+52BxUUK5fVa2Pt1RBcgFjvRC8uW2DEY=;
        b=o2uQrY3QJyg9CwifgPeMuTX0Sxz+RKfjUO7uxxRngGxDJh+Q26JDZ2TkXeGMrYvKOY
         o/a8kAUakSbvBdsY4mvuKrPVYsiqRrH75XuMtOGZBTyMsJSLu9SFxC+Ys+9JNG2Ia5ec
         cWSoAGpg/iU4gT47aGdYu9zpnPyXmwwr+FQLh4R7XlvV4HVyf1P/fVY1FvnUXn1D6Idx
         rT8v9pFye/ye5g7ONRn1foKK/nutdjifsJT6hoQKJfxYE9/JJsg1e3+oa0SOb/xwQXtI
         Qijqc5QK3XYJORl3rMvYCtFWnSFmIUB/e28Hx3HlEgJqRvFWZ1eIqVmFzFvBjoSQz6sN
         Tnew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796504821; x=1797109621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0KGwRYsqsg+52BxUUK5fVa2Pt1RBcgFjvRC8uW2DEY=;
        b=L/+puYbFQf8RKUj6BQaFPuUseC7uruOOBHcRj6sPHuDaIZOgsjBRFssO22xMbBi12w
         uLSMJkjVdv2dl3PLAeOK4yksieWKHcf7S5MAgkn5h2R7690QSLx4qvHmT0L0dLlSsQit
         68gx2Ezi6DDqLCiYGWOIP/XrJKq3ENcQzwdEbjJ1gs8U9VVLsmOQJYziQqSdNqH+n6lH
         mw2vWOpgRw8Np1i4lIaYeHD89HCMAhcyjX9EcgCWesWE/PyVVCINwu/ec4Iv3UATXwVP
         TcO7Ig68Y1QTuEXsrXDvUlNkRHWB/Z5RcorudrmQQfM41S7m6ld22DmqB0cnenMY0bwW
         JK3w==
X-Forwarded-Encrypted: i=1; AL+hErGTdArb8T/mHxv3YnR6/Wi+9d96ydJaJOcIRvtmlwWUkGiLo/MpQ9HkwCvPEFFg2zX0kNDqXuhQnY7244PmXb6Yf1NJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9Yke49n1IDVbEDkYgX8h0ZhqlcHc5Spgt/eg7JDseJBCRh5PtO
	LU+tBUOKv6pmRTaBF81q4RJJq0E/sI15RYmHM/LBZ8Rpe/VYPXDxoaWV
X-Gm-Gg: AZFdTZedOZhMaBy7bFrxnUokH3LJFCEWNIdNKY6sEvpNC9uO8K8/GqsalxOA90fNgbU
	3gRRnlC+hr0dtyBLBPP1sxUAhwOyAtWymSQJyozHJKG9OVtGegb0HxqKmFefBAMlA0ic5XWDFUQ
	g8zmZ/mGp4SNNAqB9e2Qeg44D8qbfCpsVaQ8+QXQnUSYKCmYcwRvt3N6H/pZZ0IzopxbS5h5bgE
	zMBbqYqPQe8jgrAJJWvYQhvcZ6QUF7QN6KI/N5t5KHCWvNNlDerIhg9SnE/aGhavGU31Y7P9MBu
	a0yC6N1avDS2shFoz847Xzvc/WwGR1/svxUelp5svyYfJn7k11AgBlvGfKXLN/M6foOYzQIqolJ
	AAd/84FTUTrHmUZuebcp97jkx8w99hKAVnnQDhMvPA/7sqqrEJ6OI1O0R+B0Shac/x4Y1K71qb7
	Klng2+160okCcPtfOLsyhZYL13J5I2/bFbD2anMQdW1eyVV0m0YdcvqGgO/5iWhD4qagDJmoreX
	/qYrzCj1fOmvHf6cjdnyfwp4rcr0iE3xAkti+AG62lEpXNcKeJfX/h/qja+Z5YNEkbjLp37bicE
	QxMG2FqYuvupGX3zXPnUZiRZe1erTVr3GWu/NKX/BE7vGJjBa/97FrrbP0DRbUxmDXSI85Wnr1F
	jo7vfhI/Bi3XI3QZSrliH9bjDKOn6YWrljSDn
X-Received: by 2002:a17:906:5911:b0:c29:4634:5c8f with SMTP id a640c23a62f3a-c527c4be127mr195714966b.0.1796504821170;
        Sat, 05 Dec 2026 13:07:01 -0800 (PST)
Received: from kekw.tail0edbdb.ts.net (c-78-82-86-71.bbcust.telenor.se. [78.82.86.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c553fd43c8dsm65249366b.62.2026.12.05.13.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:07:00 -0800 (PST)
Sender: Gustaf Bergqvist <gustaf.bergqvist94@gmail.com>
From: Gustaf Bergqvist <gurra.bergqvist@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>
Cc: Armandas Kvietkus <armundunelis@gmail.com>,
	Gustaf Bergqvist <gurra.bergqvist@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] platform/asus: asus-armoury: Initialize retval in armoury_has_devstate()
Date: Sat,  5 Dec 2026 22:06:53 +0100
Message-ID: <20261205210655.231747-1-gurra.bergqvist@gmail.com>
X-Mailer: git-send-email 2.56.1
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

armoury_has_devstate() prints retval with pr_debug() right after calling
asus_wmi_evaluate_method(). When the ACPI evaluation fails,
asus_wmi_evaluate_method3() returns -EIO without writing *retval, so the
debug message prints uninitialized stack data.

The return value is not affected, since status is checked before retval
is used. Only the debug output is wrong.

Initialize retval to 0.

This issue was found and the fix written with the help of an AI coding
assistant (Claude Code), during review of the following patch.

Fixes: f99eb098090e ("platform/x86: asus-armoury: move existing tunings to asus-armoury module")
Signed-off-by: Gustaf Bergqvist <gurra.bergqvist@gmail.com>
---
 drivers/platform/asus/asus-armoury.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus/asus-armoury.c
index a9926c94eea4..721121982cc5 100644
--- a/drivers/platform/asus/asus-armoury.c
+++ b/drivers/platform/asus/asus-armoury.c
@@ -139,7 +139,7 @@ static bool asus_bios_requires_reboot(struct kobj_attribute *attr)
  */
 static bool armoury_has_devstate(u32 dev_id)
 {
-	u32 retval;
+	u32 retval = 0;
 	int status;
 
 	status = asus_wmi_evaluate_method(ASUS_WMI_METHODID_DSTS, dev_id, 0, &retval);
-- 
2.56.1

