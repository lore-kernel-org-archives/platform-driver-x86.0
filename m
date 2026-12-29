Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533110;
	b=HRBuY5Z49TOFfy1kCZl2ksLdvdPeRvDd/6EazT5CjRiyCa6iZwSMDbvtzZkpt2+7XPCN
	 yScAjpgfyMK6+Sw+xPAzYk0kWBXjb+tcHBI2AMyBUZ5SWNoIVDGc1uNeOL0RNlKCO3YpI
	 fzJ7VaC1QxoDUynS20ZiFNZQHZa8IwxyMm4idJq+AtdoY9D4VnqgEqh2Y70zpw5ayD1Mr
	 4USWmDuymBROsiaEWj7RePCD4cMPzw1sRUMuPO1mS/LHQkG4vuoJnW8PWYivU+DpLHrvi
	 o4Xmf3z4dJSvGEkU176d/fhTmdlCO14bHYLERjyyUP6erFnihrbsC/mkI0oltCK6bNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533110;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VECtbUKe7So1JUJ0XKdjfZzbVp7mviai8ezuNoirdFI=;
	b=pL9bVgs+IuXOGVgkFEPgPwegnCgNfIcOwXIH5tMyLfaS8w8Jebz7yfViMHbhHnsngFuV
	 8YWZVqBGCc1G1ihw2LkPhBez+xA7GephPO3pZfU5NWC3OfpL311QR+TP48dhE+/MjgCQk
	 qkQM1f2gMqjUi+a8YnWgQbOkVeNUUURcTjkaopEG0n/jwZXjAWp4N+X1iGalJixWSdfD5
	 Ven6R5WbxMJPqahKbQLGyL5ldXJ+Buy/c1sZA//fhesTCcd0zsQYE/o8czEDNI4kTdmp7
	 RqjlPIcbqz3DXnWip6EMP91/DKdDCj+zEgNSayE8PdyEBXQ7MzXJbDtH6gTrU0GroEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=AaIgVTRh;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371E0606A686
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 08:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371E0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=AaIgVTRh
Received: from [10.10.11.130] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id B60562FC0049;
	Tue, 29 Dec 2026 09:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798533106;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VECtbUKe7So1JUJ0XKdjfZzbVp7mviai8ezuNoirdFI=;
	b=AaIgVTRhLVOzYaIryl+PhuZ1Vpk66oL7nieJOwtFRzW9afKWeR5peaL2abDTVnonNb8bZr
	85+DMLKLIaQTuWpEQJ1zCdubvPhr76uboeKQDK8vOihCkP8mtCT908tUqTMlDL0QDpyE+q
	sMOcaOcWgrF8HFHwpbHrtEb3naW3Uoo=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
Message-ID: <02438275-acef-4b41-83cc-bc08eb7d8e3e@tuxedocomputers.com>
Date: Tue, 29 Dec 2026 09:31:46 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] platform/x86/tuxedo: Upgrade deprecated wmi
 methods
To: Armin Wolf <W_Armin@gmx.de>, Werner Sembach <wse@tuxedocomputers.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
References: <20261228-nb04-fix-uninit-v2-0-c409c8105449@tuxedocomputers.com>
 <20261228-nb04-fix-uninit-v2-4-c409c8105449@tuxedocomputers.com>
 <96ba3681-e5ba-4cd7-b410-e716dcfbdfec@gmx.de>
Content-Language: en-US
From: Aaron Erhardt <aer@tuxedocomputers.com>
In-Reply-To: <96ba3681-e5ba-4cd7-b410-e716dcfbdfec@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am 28.12.26 um 21:58 schrieb Armin Wolf:
> Am 28.12.26 um 16:10 schrieb Aaron Erhardt:
> 
>> Use wmi_invoke_method() instead of the deprecated wmi_evaluate_method()
>> and simplify the code around it.
>>
>> Also, require the message size to be exactly what is expected and return
>> -EIO on mismatches.
>>
>> Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
>> ---
>>   drivers/platform/x86/tuxedo/nb04/wmi_util.c | 69 +++++++++--------------------
>>   1 file changed, 21 insertions(+), 48 deletions(-)
>>
>> diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.c b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
>> index 79b404eb0d24..02d196cccb55 100644
>> --- a/drivers/platform/x86/tuxedo/nb04/wmi_util.c
>> +++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
>> @@ -13,63 +13,36 @@
>>     #include "wmi_util.h"
>>   -static int __wmi_method_acpi_object_out(struct wmi_device *wdev,
>> -                    u32 wmi_method_id,
>> -                    u8 *in,
>> -                    acpi_size in_len,
>> -                    union acpi_object **out)
>> -{
>> -    struct acpi_buffer acpi_buffer_in = { in_len, in };
>> -    struct acpi_buffer acpi_buffer_out = { ACPI_ALLOCATE_BUFFER, NULL };
>> -
>> -    dev_dbg(&wdev->dev, "Evaluate WMI method: %u in:\n", wmi_method_id);
>> -    print_hex_dump_bytes("", DUMP_PREFIX_OFFSET, in, in_len);
>> -
>> -    acpi_status status = wmidev_evaluate_method(wdev, 0, wmi_method_id,
>> -                            &acpi_buffer_in,
>> -                            &acpi_buffer_out);
>> -    if (ACPI_FAILURE(status)) {
>> -        dev_err(&wdev->dev, "Failed to evaluate WMI method.\n");
>> -        return -EIO;
>> -    }
>> -    if (!acpi_buffer_out.pointer) {
>> -        dev_err(&wdev->dev, "Unexpected empty out buffer.\n");
>> -        return -ENODATA;
>> -    }
>> -
>> -    *out = acpi_buffer_out.pointer;
>> -
>> -    return 0;
>> -}
>> -
>>   static int __wmi_method_buffer_out(struct wmi_device *wdev,
>> -                   u32 wmi_method_id,
>> -                   u8 *in,
>> -                   acpi_size in_len,
>> -                   u8 *out,
>> -                   acpi_size out_len)
>> +                   u32 method_id,
>> +                   u8 *in_data,
>> +                   u32 in_size,
>> +                   u8 *ret_data,
>> +                   size_t out_len)
>>   {
>> +    struct wmi_buffer in_buf = {
>> +        .data = in_data,
>> +        .length = in_size,
>> +    };
>> +    struct wmi_buffer out_buf;
>>       int ret;
>> +    u8 *out_buf_data __free(kfree) = NULL;
>>   -    union acpi_object *acpi_object_out __free(kfree) = NULL;
>> -
>> -    ret = __wmi_method_acpi_object_out(wdev, wmi_method_id,
>> -                       in, in_len,
>> -                       &acpi_object_out);
>> -    if (ret)
>> +    ret = wmidev_invoke_method(wdev, 0, method_id, &in_buf, &out_buf, out_len);
>> +    if (ret) {
>> +        dev_err(&wdev->dev, "Failed to evaluate WMI method.\n");
>>           return ret;
>> -
>> -    if (acpi_object_out->type != ACPI_TYPE_BUFFER) {
>> -        dev_err(&wdev->dev, "Unexpected out buffer type. Expected: %u Got: %u\n",
>> -            ACPI_TYPE_BUFFER, acpi_object_out->type);
>> -        return -EIO;
>>       }
>> -    if (acpi_object_out->buffer.length < out_len) {
>> -        dev_err(&wdev->dev, "Unexpected out buffer length.\n");
>> +
>> +    out_buf_data = out_buf.data;
>> +
>> +    if (out_buf.length != out_len) {
>> +        dev_err(&wdev->dev, "Unexpected out buffer length (%zu != %zu).\n",
>> +            out_buf.length, out_len);
>>           return -EIO;
>>       }
> 
> Please keep accepting oversized WMI buffers in order to mimic the behavior of Windows.

Thanks for the review! I fixed it in v3:
https://lore.kernel.org/all/20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com

I just realized that I probably should have applied the review tag there...
Anyway, too late now.

> 
> With this being fixed:
> Reviewed-by: Armin Wolf <W_Armin@gmx.de>
> 
>>   -    memcpy(out, acpi_object_out->buffer.pointer, out_len);
>> +    memcpy(ret_data, out_buf_data, out_len);
>>         return 0;
>>   }
>>

