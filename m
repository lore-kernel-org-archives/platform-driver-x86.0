Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179560;
	b=J5xRnbtSEwcKSbETNeswWQSGDiqLf6fNlKTuzXpBP4EvvzQAPEA0XA80HJbhtAS3GAlZ
	 1VddQ1ynILKKUEd7d84otB1wTv4zd5j8dFwnZ2kJ59PH6m9Z6uwS3Vyltwg6yNq5t4Hke
	 8OQiLuvRsDenOPFyp1hO4U9WQ1itGE2pq5Y40aUdgBwU1QwpCA1aH9x5YRiE+NfEC+mXN
	 vw3SmgcKL4zIABg2mipXUjLi6ynn+FbYLIyciQNMz8/Fr7aStLAPj0c+nL2Du9k1aKkAZ
	 XcZ1OE4Fb+w8Bk0AyAsIKuvrIX0n6b950Rip0BwKGucz2b+/bqS3MjvSPKbiPDFJHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179560;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Aqt1phuEJeG0Hec47qtK0AzKNDyobjXELKoBNEMGIC4=;
	b=mIERJQhVUi5hBe7CDbAJaM7e6FRhQDZFdlT9xBZDoWvMB86ZlqJQd1C/35mL0/OdbMV2
	 5P0LFb+zvuqdRMd8pklpwLTKB6CYX+4cE1gdS+2i18KMfrLl6W1nJsmXvX2MnRbBiuzTe
	 5BB4QK36vOcf/T4JAAJ9Mydtn8hiXkLTPYXbgmRIYrvsyzIzvwesblPFSUbsfx/3BgvCy
	 NSurHOIy2susCCFRoh5p5WrkB8z9+ZSq7e8/f3F8/2i0IEKZhNE3x8qwdvHLIf88crgdF
	 kW+ZRRvtQkz/MXhwIX58JGaQp00pMu59/u5IC6pHGKnvNgGzO4c00HWu3kizjtApgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KsOt0i0O;
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE73C606A322
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 02:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE73C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KsOt0i0O
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E2vX34cmQ/jyHzz+r+iyIjnFR+GybBiYkOwfqxjPAo8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796179557; v=1; x=1796784357;
 b=KsOt0i0O7DU6j/2+ACcASCupXVbOTrZ2M+sBBZ1BGTMp1i4KjOD2g5WXH8OdNfc6qlWBRaOm
 2mlW/vl4L1duupVPRvpWr/QUyf8As/ehn5CeCmcBu4ItZLwNS31VFLdQakep58SRZqXTSgKE8o4
 K75gL+PLdvpGlWZzwsTM/IqU=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e0897e367666039a;
	Wed, 02 Dec 2026 02:45:57 +0000
X-Mizu-Trace-ID: e0897e367666039a
X-Migadu-Flow: FLOW_OUT
Message-ID: <e15170ea-7eaa-4389-b2c2-f7d47af13999@linux.dev>
Date: Wed, 2 Dec 2026 03:45:56 +0100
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
Subject: Re: [PATCH 2/3] platform/asus: asus-wmi: Use __free(kfree) in
 asus_wmi_evaluate_method_buf()
To: Bartu Alev <bartualev@gmail.com>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
 <20261202-asus-wmi-eval-buf-v1-2-640c12d437dc@gmail.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261202-asus-wmi-eval-buf-v1-2-640c12d437dc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/2/26 00:31, Bartu Alev wrote:
> Replace the manual kfree(obj) and the out_free: goto with a __free(kfree)
> cleanup attribute, as include/linux/cleanup.h asks not to mix goto with
> scope-based cleanup in the same routine.
>
> Declare the buffer right after the evaluation and before the
> ACPI_FAILURE(status) check, so that ownership is taken on every path.
> This also covers a leak inside ACPICA: acpi_evaluate_object() in
> nsxfeval.c allocates return_buffer->pointer through
> acpi_ut_initialize_buffer() and, if acpi_ut_copy_iobject_to_eobject()
> then fails with AE_TYPE or AE_SUPPORT (utcopy.c), returns without
> freeing it. The ACPI_FAILURE path now releases that buffer as well.
>
> Signed-off-by: Bartu Alev <bartualev@gmail.com>
> ---
>  drivers/platform/asus/asus-wmi.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 4f74fdfd7a0c2..015e207e840e6 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -477,11 +477,15 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
>  	struct acpi_buffer input = { (acpi_size) sizeof(args), &args };
>  	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
>  	acpi_status status;
> -	union acpi_object *obj;
>  	u32 retval;
>  	int err = 0;
>  
>  	status = asus_wmi_evaluate_method_locked(method_id, &input, &output);
> +	/*
> +	 * Take ownership of the reply buffer right away: ACPICA may leave it
> +	 * allocated even when reporting a failure.
> +	 */
> +	union acpi_object *obj __free(kfree) = output.pointer;
>  
>  	pr_debug("%s called (0x%08x) with args: 0x%08x, 0x%08x\n",
>  		__func__, method_id, arg0, arg1);
> @@ -491,15 +495,14 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
>  		return -EIO;
>  	}
>  
> -	obj = (union acpi_object *)output.pointer;
> -

obj was assigned here, you moved it up but I can't see any reason for that,
in fact moving it up only increase the possibility of an allocation immediately
freed due to an error (like the return -EIO).

Move the obj __free line here.

>  	/*
>  	 * acpi_evaluate_object() reports AE_OK with a NULL buffer when the
>  	 * method returned no object at all.
>  	 */
>  	if (!obj) {
> -		err = -ENODATA;
> -		goto out_free;
> +		pr_debug("%s, (0x%08x), arg 0x%08x failed: %d\n",
> +			 __func__, method_id, arg0, -ENODATA);
> +		return -ENODATA;
>  	}
>  
>  	switch (obj->type) {
> @@ -533,9 +536,6 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
>  		break;
>  	}
>  
> -out_free:
> -	kfree(obj);
> -

Yeah... I think that this should be patch 1, but Ilpo might have
a different opinion... At the same time 8 lines changes in two
patches where half of the first patch gets dropped on the second
looks like a bit of an overkill to me.

>  	if (err) {
>  		pr_debug("%s, (0x%08x), arg 0x%08x failed: %d\n",
>  			__func__, method_id, arg0, err);
>
