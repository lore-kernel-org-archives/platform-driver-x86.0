Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280448;
	b=aQhqxqprJKGWJrNxZkXBYtEbZgVAcAfOpiBFj7Axb9+mNCnsGmHWBnJXV20wZjKUfkh7
	 DYs4+6HrNK+Y96g2pDLMPy0R3f+asOjcza3mm9prQDKATZOs5A7REPelD3kGJ3pX+/New
	 7Q6BhxqsJR92/v6sMZhg2aiJGa6cpTraqK+5pOiC0UcWE31MgrKTU5K1k7odDyZtsxwp4
	 X5xGzAT/i7VkSYbCuaiU52lyaWv6NiB1YB2pGKIoVTNYYTn3HKaBBm1l5xrynA3teKh9n
	 d1Vovk4zcX04Bb6k8mkvTIlliSFnjeYrjVJeIBewKkv/loAbIoC/9jmWTpCJADUmaUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9vkiSYwPy5OoYONC4reBtptVxEGkmHVmLW4icv/vr6E=;
	b=ZXMYlc74Tcf/Uri8Ew4GmaH5TsS2LJOBGuVL0LMqXk3fGHVxfNUMcZAmlYNJuv/aD3Tn
	 gjR9nxHJV65Jk2jYcvZK+DxL5v8+hQJ/pCDhP8PWzL7Gk3JxJHL9YzjmdfQOjfq3nZqfo
	 Xz01n0Svg9+Q+slCn8DTwHZzFK0d85RJfxala2HjxjGZ9+95hEfNatpm3XXJp9kmh65Ty
	 9UI/usXkg2mmGUcIc29l612R0zxTWFKljzZ/oXjG8yWdRGHI0gmrImwHitatZjU1HsZ4b
	 4Iewhf8Fe0zDXS9C6jJHvVtNEtOEXe+fTcQW9qA1mH5AZPPoMWb5X2cHoG12jGojMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrew.cmu.edu;
	spf=pass smtp.mailfrom=andrew.cmu.edu;
	dkim=pass header.d=andrew.cmu.edu header.i=@andrew.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=aD0yaGjM;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB817606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 20:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB817606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrew.cmu.edu header.i=@andrew.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=aD0yaGjM
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5365f9a04c5so47883641cf.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 12:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrew.cmu.edu; s=google-2021; t=1797280444; x=1797885244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vkiSYwPy5OoYONC4reBtptVxEGkmHVmLW4icv/vr6E=;
        b=aD0yaGjMSBozJFwhSCQQNR/2ymdr8cYSIyO8URQg8vZG2tXfp6mRwIiSDCn+MdC2z6
         6/ooKQzhphFaVop+znS6B5BqO0gHr4D3H4g3Kq7ltzEfwFeFTOPo/aXepqaGFbY6BI0C
         F1uwSSWbZaUlMxdVhsNeY92zogsz2PoCJPMSSe5TjagRVEsrVv5NHgJJfxrZ0G3iuQcq
         2dm79ug+pkITfYKmg1PFIN+bUa+r/pGDbUWsxUE7/Q1O3L71YmY2qKD/Lhv+04Hr+fEw
         mlpepFKWHFDgpt3BdK1qXsRiNvP474k5KyJ3N1pF9RHCpelUg9ucQaHvvs3diheW3PyE
         wMWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280444; x=1797885244;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vkiSYwPy5OoYONC4reBtptVxEGkmHVmLW4icv/vr6E=;
        b=VI9jPAnguFFBAGgFnWFU5/Ie7G6H9s4BFYirGsNw4yc0K860VG53SpoJq8MAEapKL4
         ecFpTK0FbQnyVb0sHtrLWQ3BXAoEt/d58YGuhUjEm5sOMbk1CnmKBo4S0DWjE9MPX7Sz
         qpDbUuQboBZDlLlNdg6R8NOu98eAJyNr0K2HGWlZJGjnRu/OvDneGeZOsD0O0K7yIISo
         dnZMECpQAeR+GV45WYIV4ecNYGg6FBw35O8ij8sxT1yJl8oxtFz1G1DrqpWfHgWGAZy2
         lSOeJKvzhuUjSuY/K9kVdo2LqSC44MrybNtH67IDaTaFmKzsPEf26cHbcSNBv3AGoxxP
         ph+g==
X-Gm-Message-State: APuU4Z+HkSwobswyHl51tf+TwNmYHifv4yElU95a/gTpKV9AeaAFusd2
	d2FRMfJpUDmJp06hUX2Jq7v/g8hcSB2Re6V3c+JBze2uI8GhffxULwgGcy//T7fJrIDx4D2Hdcn
	GcEfoDVszHcvTxACnHPuIwlQFGEWeODu3VPW7BS5dPqicT9/eDSGOdDfemk6OCl28/eMeq2lnAr
	OdogaJrBhj4GzUG1achTTb70z3uqYOlbIJfrhvRGQ3hYAkrI5cysST8tzzJn4mLgY=
X-Gm-Gg: AZFdTZfGjVWyoYJyfLuiuk/4Xd8KVkMND3h4hPIqZV68Pgs7kXNRD6FGSK83cEtLfu9
	bRnr+t5aMTgM0lyQadWRwBpGpgF2IweGtmUa4LyyPix++YGQjCpNnGZLX+yah0tv84LvWQQyKeL
	ESy92WDCKNJNRAKUoLtZW+jv86bcgIuw0SCmaGVIaKaxknkpvHDEehz8qepRvZDmesDXb9JEB7U
	waKAtdtwJlK52efarA2iUxD5wmosNCqCFzHQxkL6ny15V5z+E7jmyk16mgaXnovlm8Rts3FD/iy
	mZl9MOmckYw721Ry4xl7QwAlmrXECN9JA4CFBUh1uXZvgk4gvGK36Rgj6Gfy+HbZWPiBS+5fCVk
	sFVqqDxpMvZZxWVhGkcnvtV4+5iUjijJhyHf+EYt6y0CkrFlAP022xGy3q9UI59UdKccATlcoCp
	emeJdypb691MTgUTNW66+jnq9fF0go1g23N5C83fVHUEqBIhnTtTAFKkzVaIgl6KTHfz1GCiByN
	FZJOABvJqDan2c1/JUlrGBdGQon5F4Zgl5mbDSvPkQGBRFN8CDfFjRhQMbXM+ZX6CvPdcE2vcUk
	vYdin2x1GoY/Z5HwQ/VpKg7zlM/B6Yg/HtVlamIjSI/rmZxsFr+NGZfFkjwsDQ9dw/IyDAzn4tp
	stLd88ILyi7pFKwENhJ2FDfyWuRQDqmdD9bWBNfdJGs0Cv6/PZPs1W7ipwNJwYYqetZCg9QPwdC
	z75vTdTi+o0qc1/r9koUpU28sYfRHlAogh/ouhyVuDAWwyq8EJmmpwwxO/hizzC1+2bdu7S68LO
	txfU4NKDPHnsjd2qaJYcT6wSF8Z2yXzBQ==
X-Received: by 2002:a05:620a:4413:b0:949:744e:12f2 with SMTP id af79cd13be357-94b002d3314mr1579236885a.22.1797280443652;
        Mon, 14 Dec 2026 12:34:03 -0800 (PST)
Received: from arom1a-on-arch-zenbook.tail98c2d.ts.net ([192.52.240.205])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad75cdd3sm9327185a.29.2026.12.14.12.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:34:03 -0800 (PST)
From: Zhongzhe Fan <markfan@andrew.cmu.edu>
To: platform-driver-x86@vger.kernel.org
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Ahmed Yaseen <yaseen@ghoul.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Zhongzhe Fan <markfan@andrew.cmu.edu>
Subject: [PATCH] platform/asus: asus-wmi: handle buffer returned by RSOC DSTS
Date: Mon, 14 Dec 2026 15:34:00 -0500
Message-ID: <20261214203400.152404-1-markfan@andrew.cmu.edu>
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

On the ASUS Zenbook 14 UM3405GA, setting the
battery charge limit is not supported due to unexposed
/sys/class/power_supply/BAT0/charge_control_end_threshold. The RSOC
device (0x00120057) returns the DSTS result as an 8-byte ACPI buffer
instead of an ACPI_TYPE_INTEGER, so it is silently dropped because
asus_wmi_evaluate_method3() only handles the ACPI_TYPE_INTEGER result. Thus
the presence bit is treated as a 0, and asus_wmi_battery_init() does
not register the battery hook.

Inside the returned buffer, the first dword stores the usual presence bit,
so we can just copy the lower 32 bits into the tmp variable. I checked
the output from the device using acpi_call:

    $ HEX=570012000000000000000000000000000000000000000000
    $ sudo sh -c \
        "echo '\_SB_.ATKD.WMNB 0x0 0x53545344 b$HEX' > /proc/acpi/call"
    $ sudo cat /proc/acpi/call
    {0x00, 0x00, 0x89, 0x01, 0x05, 0x00, 0x00, 0x00}.

This patch adds a separate handler for the case when the device state
query is DSTS and targeting RSOC, and copies the first dword of the
buffer to the tmp u32, discarding the rest. Then the existing presence
check and sysfs attribute would work.

A related patch by Lee Kindness targeting the ASUS Zenbook S14 UX5406AA
accepts all buffer-returning values. This patch has a stricter case guard
and only handles the RSOC DSTS case. It should work on both UX5406AA
and UM3405GA.

Verified on a Zenbook 14 UM3405GA:
- checkpatch.pl --strict passed with 0 errors, 0 warnings, 0 checks
- make W=1 drivers/platform/asus/asus-wmi.o builds cleanly
- by loading the patched module with modprobe,
  charge_control_end_threshold shows up, and setting the charge limit does
  take effect

Diagnosis and an initial version of this patch were developed with
the help of an AI coding assistant. I performed hardware testing and
carefully reviewed the code. This writeup is entirely human written by me.

Link: https://lore.kernel.org/all/20261129174213.26021-1-lee@leekindness.com/
Signed-off-by: Zhongzhe Fan <markfan@andrew.cmu.edu>
---
 drivers/platform/asus/asus-wmi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 4474a00fa..da5258af9 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -395,6 +395,12 @@ static int asus_wmi_evaluate_method3(u32 method_id,
 	obj = (union acpi_object *)output.pointer;
 	if (obj && obj->type == ACPI_TYPE_INTEGER)
 		tmp = (u32) obj->integer.value;
+	else if (method_id == ASUS_WMI_METHODID_DSTS &&
+		 arg0 == ASUS_WMI_DEVID_RSOC &&
+		 obj && obj->type == ACPI_TYPE_BUFFER) {
+		if (obj->buffer.length >= sizeof(tmp))
+			memcpy(&tmp, obj->buffer.pointer, sizeof(tmp));
+	}
 
 	pr_debug("Result: 0x%08x\n", tmp);
 	if (retval)

base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34
-- 
2.56.1

