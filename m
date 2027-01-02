Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848951;
	b=SDdFH8LLDs9kHLI9vZW+tq1XZt8/gRanZNMvEwsVhJn4tINXrg9jCh+Jzj5EOsnGFLWJ
	 i59U8G0c2sAHgUPrPsgniGHLVlgkuxsQMn7QtLm1hLwLEaOBgpb+Waj1ak1YYen/tGi3n
	 MQZ4yjDziMKRXLaSr41ImgoNW9cg5N8+jqWlAlV1tFqwBWiv9OKIw5mMpytX2cqKxu+CL
	 gSTn4gT1H2XYsRIIAs9umA87x1N4ezbpcqtXV/aDyzaFCz1b1rXtEZGjeZx4Wh6Blo9rk
	 m96N8GjMymgCeo+cRK2EzXVKP7mGGM6V9RyoH9JSZKWV/L4eo3owT9vPQns1S4EqRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vla8HnOCFhfh6/KIGaudI0FM3bZrj5Q4mF+YiHtgK30=;
	b=Ga5+ms7tRfPn7fV4ldDkxj1oDj9n6KTJUCJQRcXlC/hQ3PtYTeVxUWfkkHeEvvtOKdRi
	 DuFW+/CaAeGjhqz1SLDTrJ4uszoblwXr4QrKzFryQuUGWpdcb/tFlXZFX877okbpKEG5M
	 MMnlLsVqCrk++jSAZLo6PF62yJqjf/QiVwPGZvUyrraeiYJO87dzQ+t4L56qdd88DaGnI
	 ywM2h0LY93stkXDNH5XGUbBNzMIeJMgPACE0utgMBy5e7RVJ8fGpewxj9Jz/cmTJq5CHp
	 cvy5AFWn4hav4MA8Q14+zwptZ52DHVKPFwyD4YJTRiq+cGfZ18KUEbdF9dAiU5u+shA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iq3ROhyP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BDC606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 00:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iq3ROhyP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so60689455e9.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 16:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798848949; x=1799453749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vla8HnOCFhfh6/KIGaudI0FM3bZrj5Q4mF+YiHtgK30=;
        b=iq3ROhyPPAmnbilxPrbV+Gv4zgrr59U2H9MElXJDl8XAlWLrtZTgYgiOaguxURN9AA
         f1/2SK+IxDmz+hxqP0mEGVJ279jD3Ge2A/Z5TtJVxH+cZL3ZTp0jjAPmxE1+RByQg6aU
         KXmSadYb4rXkJNTK92yZtrc9ivDpemA1EWo3zSZI//z8KUBdRa6juWVjpOZpQRcT6qYr
         IYObEzrxKzbFjhj2vQkyOAIrhUhsMwD/5B96P3V8zjW0EfeCuD36ucuX1DlILEJhQdOQ
         JlfXTys3EEcVD/264LHdG/Cumvekz5Yk3hYJtwMP69Yy2cxlEzpzjJ2gtjR5HD6KmNOr
         q3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798848949; x=1799453749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vla8HnOCFhfh6/KIGaudI0FM3bZrj5Q4mF+YiHtgK30=;
        b=dT39WSXvw5ppWmQN0tKD2y1AgIekyriYgkSLuQhFxYmQearD1z89gYkL2+S3p8i+yU
         X2ErpNRUPnfGGCWJx2BoE9oq52UVS1Ssri4Md+CgC+gbRDFbXysEM6wWqcKlhmABLl5W
         vZM4TaTtA12SfwCrLp513RQalrPpdJAobdB88JgvkT8UkZRQrY7Bp7xMuAJ3HYit90ps
         ZKyaazKhfRV990fBebboJkfOA7QPZOmB9YqvvVOWvs+Lelr4WYG83Wr8GWIcnxmnYm5s
         vl0dPhuuNWUTJMmK28h6yDQu7/myB3gRikIOfbobyTXe0oCeqe+bELQ0BgDxnyk8bYns
         PqjQ==
X-Gm-Message-State: AB4q+uFrbkjnaFeRhpEVw/hlxYfTbrkp4QVXoKb+8TkcjzMvS2tY9eVV
	brXAO05Q9swp3qek9Fwq6whWyUmFnmv+hPqVtgVrBd25XHz3bmzUdLIm
X-Gm-Gg: AZFdTZdJ5YZmQnDYWaB7q7LI6K9fIIoZMYJKo8SGVQid7adErOSXhqPQI/Id0ZYB2Pq
	jZ5nUdvwXMUUGVPiZwPLi8ccS7AyLbQuhj7tqTeRbpId/CSp0cmoggwWQyclwyFTgvvaGrcLCRM
	JoinfJmIfDX6faGfLGoBphz3rXFgd0B+rKG2zO2L4gTxUvRicQ7tLzDbb2M2DfNh4o/9oEK5R6a
	wGjikBdf1JD1sL04VPo3bHMv1g3gZtFVoA5wnMSNfBWtmBOKaLsPVKZyuuWWLk1KEgP/5RdjyVi
	NFOnxPvmlgI8z8vlelupJJCNnt/QxXhdc+I6gbNAvGzKU9M2KSHPXu3Tbr3/UZQXOdW82yI14zy
	9oc83V6OLXc9P1SUO0LE6NF+aNwMtdhjgoUbUlo5TyjrDw5j2Y79jS8Ef5bDfimQ2pPnjcVyB1V
	MNYRxAQimP6oTgXb3L3SoLoWMnMXtJ+kKHDFaKgtxrduSuwtoB5oFIa8qh+j6uZWuS1Lj7WUKMM
	R5flkiF7PfxWMNN07VhwhcYSgTPzRqz9yAp5+2iXheDR8UIhB+rUzePbdQxIH79Cb2ygROc6++o
	0LajQRbG/s+zFiiIJkN06ZBvY6wCCmeNGQA9QQcYWTflCTkt/ORwF+3YesGIftCATdhkbg==
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdccf635a4mr606161155e9.15.1798848949028;
        Fri, 01 Jan 2027 16:15:49 -0800 (PST)
Received: from arch-portable ([2a0c:16c2:500:c50::b4a9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm61864786f8f.45.2027.01.01.16.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:15:48 -0800 (PST)
From: future_undefined <evgenijantonenkov456@gmail.com>
To: Nikita Kravets <teackot@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	future_undefined <evgenijantonenkov456@gmail.com>
Subject: [PATCH 1/2] platform/x86: msi-ec: Add support for MSI Katana GF76 12UC
Date: Sat,  2 Jan 2027 03:14:20 +0300
Message-ID: <20270102001421.78855-2-evgenijantonenkov456@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102001421.78855-1-evgenijantonenkov456@gmail.com>
References: <20270102001421.78855-1-evgenijantonenkov456@gmail.com>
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

Add firmware version 17L4EMS1.112 to the ALLOWED_FW_13 list, enabling
battery charge thresholds via the existing CONF13 configuration on the
MSI Katana GF76 12UC.

Tested on MSI Katana GF76 12UC (board MS-17L4).

Signed-off-by: future_undefined <evgenijantonenkov456@gmail.com>
---
 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index aad2fbdda..6d402ee6b 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1059,6 +1059,7 @@ static const char * const ALLOWED_FW_13[] __initconst = {
 	"1594EMS1.109", // MSI Prestige 16 Studio A13VE
 	"17L1EMS1.107", // MSI Katana GF76 11UEK
 	"17L1EMS1.103", // MSI Pulse GL76 11UEK
+	"17L4EMS1.112", // MSI Katana GF76 12UC
 	NULL
 };
 
-- 
2.98.0

