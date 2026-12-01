Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167924;
	b=XzFvijM74f0bGVa87xzaIXuVe5vLw3aP4Y2dluNauIssuboCFYu7soCaeU0Sx5FGjF1G
	 8tQa3NyI53RzO9mfHy/nqVDTe+1KSAXPul86/TdiystZSj3u1dZsQkPxETjuHYJly/qe5
	 su9f87bv1crHGFIXgCzMZZfDSVHoPckYq0HHC4Ia3CNYc50ZUseOLS+cvz8riUHYEttnk
	 wNakzWOrzgFQz1HzIR3kr7yj5Q7oiKOpIJj0ZwzSJqzMD+9XTwIwuMgjqkO/ITiCUyfFr
	 8D3xz/Ke6OCzBxR6tlnNMR2oBMXDiOEFSy7AyY/QSt5atiOZMPl/UvxtAWhzALoKVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VCMhBPcWKfVAWMDRExI92iuRf0NoazgEhbyYpr7k4xM=;
	b=mD8sJ1x1Q+DLIqd3XU7JAZFv64rQjgkJpM85AbI41YbB39jbUDNYg6rNU/nckg3TXcza
	 UVv2nQic2BNjF6ooP/lQY8MIqjzm3JI5W15iInQ2P0xXJfq1fk/Fl4elJ0nJvKqjoL1kS
	 X8wD27GMdDEMo45uvUJiUPpvHQfLouOvXSgoAC0y0NCnY3rjX4C+ntyW/jXpZB1Xo5x+c
	 c5ML5fPHJieiLZzl2KK+2c5TnklgAgr29jGM7Ad2BXCGXFdErQJl6kMUU91sFlyTAvsZg
	 /bZyBBtix9InSMw1VUeUDwKz5v5MDydy/K5BFv/kteElgT0A4NxjdgEf5bLguvCIgFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ais4UAke;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6003606A333
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 23:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6003606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ais4UAke
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5506385f8f.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 15:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167921; x=1796772721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCMhBPcWKfVAWMDRExI92iuRf0NoazgEhbyYpr7k4xM=;
        b=Ais4UAkebuBSnXuhfhKOLoBtaG+GgsS0tGSGkQuhkHUAihc5ScsruXnWDJ4WE3hpcO
         +ipdpnL6TMbCJvTqb/hioSC1cWfTpx/39uZvTXXFEyAqLMbxoUIdxrmNdXtlMOmo7vpC
         /9sU2nNG3JbM0L7rgd5cNXvMGKXl/2Fan19Km6Cb6dMJG653pvfCgVkXjhprsYnGy45k
         8fNtie9YyuiUDKDenWbyIHPKpQDDMNJlV+hupAXGPtMjA3rXgmXP1egzC9oAcEnlS1ow
         18Tgl0vQ2qf7M8hCx6X292TCqM1ZW8+o8CzklJ2RwV9EVumVTl2jhb1aeaIiG0s3JhCE
         KqDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167921; x=1796772721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCMhBPcWKfVAWMDRExI92iuRf0NoazgEhbyYpr7k4xM=;
        b=CmQa9TYBV/R2+H7sHJduZ4te0Riz4Gc2tObb1Us324C9vwEpWpLLOnzo8o6gLJj9iY
         unhYqOuWwsoRtXCi6lwB4aCs7F8oiPbfX2J+RMV6VsBNUj39gRXh4rgDMWE0SxrxjJOI
         Otf2NUyzgPQ05MxgCb0kaKh/bcHljZ5OpFXf270xN3pV81nR8FMnW2Z4vsQuWQ5bHW7u
         WhLim4rt11eMy8snlAmgHTU/Qf2Nxt0sGd5+K5qKBcsYN5uEzhk8xzZsJlfhUU23F0o7
         KAp5ywfBoD6jKdJY6bAShg8yIluImzHgdgolfPZRCgYvLzI412VCSzJuMayTm5LAPnt3
         rIKQ==
X-Gm-Message-State: APuU4Z+23IfHkyIpEIa8yQdhxuIW67WQPhWfOJALQG1CP/zzMsWq8dEl
	WmGwcyIpbhKQQ3ppM+5MKULR06Pto4XCPsQosnicpWfXSuCujugmjg07
X-Gm-Gg: AZFdTZcwFZ3R0zyvWFK6kqtlEDV9Ys5dwpqzXdMqpUtYhdSo3vQO5K6TdHahxQ9KSKG
	X/iYweLPi0Ae71tiACl2v51SBYww6GoZ24zqw6nHkGvx8E2OZG6BHw9TOFC5YIGWvenjXNHFBO8
	Q2xcwWZmeE2y2CVTclzKa97H1VSuZdJKQS+HK7ez+Ao7arR8S1YT8XYctkUJ0PQi/3WFG+YbKsB
	gXjo2pGTtPyxMjMl2iH20aTQpZFgFqWgUUWweGm7Uj1v9qlsq67haC1MIMo7A4Fm43lEMdMapif
	OizvdKk29olf/vlQYJkZ8XCBuG22mIJ12/M4sA0vKQ49ouFSQtj91u8EwttMFrx97kt4chYocdu
	xKw6F+fEcElaawB4JRqlZmS5GHH5Nob1JcE55PwFRami6nRBdGpQHYSvd2O0MmKGCkaGCHToD0e
	AGnrimIz+U2sH1/dxPYm0lYT2YFgCNVM+Abum7a3Z3KOoXQhm0tAIYRh7Y4dRD2LMTvGvL1eb7O
	DSdQS2ocx/HIyftwf8xaSsyRUj1WVHkSaTIWLOOCAXoMZsidb6bOZNiu9RQgElxnQl7ppW1FNkM
	yHM0HR9zzsk3fNodKz2B6TASnuIYXron7opcbReKKo5mXkBC
X-Received: by 2002:a05:6000:2c13:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4abab02d216mr72668488f8f.7.1796167921297;
        Tue, 01 Dec 2026 15:32:01 -0800 (PST)
Received: from [127.0.1.1] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm73983323f8f.28.2026.12.01.15.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:32:00 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Wed, 02 Dec 2026 02:31:43 +0300
Subject: [PATCH 2/3] platform/asus: asus-wmi: Use __free(kfree) in
 asus_wmi_evaluate_method_buf()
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
Message-Id: <20261202-asus-wmi-eval-buf-v1-2-640c12d437dc@gmail.com>
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
In-Reply-To: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bartu Alev <bartualev@gmail.com>
X-Mailer: b4 0.15.2

Replace the manual kfree(obj) and the out_free: goto with a __free(kfree)
cleanup attribute, as include/linux/cleanup.h asks not to mix goto with
scope-based cleanup in the same routine.

Declare the buffer right after the evaluation and before the
ACPI_FAILURE(status) check, so that ownership is taken on every path.
This also covers a leak inside ACPICA: acpi_evaluate_object() in
nsxfeval.c allocates return_buffer->pointer through
acpi_ut_initialize_buffer() and, if acpi_ut_copy_iobject_to_eobject()
then fails with AE_TYPE or AE_SUPPORT (utcopy.c), returns without
freeing it. The ACPI_FAILURE path now releases that buffer as well.

Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
 drivers/platform/asus/asus-wmi.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 4f74fdfd7a0c2..015e207e840e6 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -477,11 +477,15 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 	struct acpi_buffer input = { (acpi_size) sizeof(args), &args };
 	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	acpi_status status;
-	union acpi_object *obj;
 	u32 retval;
 	int err = 0;
 
 	status = asus_wmi_evaluate_method_locked(method_id, &input, &output);
+	/*
+	 * Take ownership of the reply buffer right away: ACPICA may leave it
+	 * allocated even when reporting a failure.
+	 */
+	union acpi_object *obj __free(kfree) = output.pointer;
 
 	pr_debug("%s called (0x%08x) with args: 0x%08x, 0x%08x\n",
 		__func__, method_id, arg0, arg1);
@@ -491,15 +495,14 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 		return -EIO;
 	}
 
-	obj = (union acpi_object *)output.pointer;
-
 	/*
 	 * acpi_evaluate_object() reports AE_OK with a NULL buffer when the
 	 * method returned no object at all.
 	 */
 	if (!obj) {
-		err = -ENODATA;
-		goto out_free;
+		pr_debug("%s, (0x%08x), arg 0x%08x failed: %d\n",
+			 __func__, method_id, arg0, -ENODATA);
+		return -ENODATA;
 	}
 
 	switch (obj->type) {
@@ -533,9 +536,6 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 		break;
 	}
 
-out_free:
-	kfree(obj);
-
 	if (err) {
 		pr_debug("%s, (0x%08x), arg 0x%08x failed: %d\n",
 			__func__, method_id, arg0, err);

-- 
2.56.1

