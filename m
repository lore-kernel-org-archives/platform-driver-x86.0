Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121662;
	b=ymQMxicqwKLnQLdcrj0CIphrLnQ7i3kryx40ZGCcdiBs1RbQyfc2q2i2aVSvqQozxd8S
	 bjSBcLJvQp0c4hHgSKpWSjf5bL3/o4SNqb7zb1l3yZbcxb0V9dMNf1PJxv3fdcHk972aj
	 i0OIJ1opwMVOVl8nSVN8pZAcl5uFIQxHxkrUF7io4E0WP6eE19gztVlg6FdhOimVP6YCv
	 oMVuZdV0NHx/b2epmN04Snj8TtCfuen0ik13JCbmrTdCutdz1vNiNIjSIz/0c5d9DCKFs
	 dUhwn+ka3XfbVeiEYuwI4affuampGz9WNLEHPmpkl2xXLC4XAc6c1gDDgAR9eWHlRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121662;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=GQgkzn6kQ5B3ydHKYiVxczH0LSeMp47TxgaveyKVcNw=;
	b=LxlNNbJpEymAGN4zREDwwhDL6P29uO6R/T4S/w9KcJWWoVvj41MtX1DpewF0U+It5zIv
	 /sYomK4QOhVuIbKSrCpBj9i/G6tGW1eRR4+qpdCxX1D8+a8GVXTc2wB0S8N/Rgp71l/Ht
	 z3cKfvkhrS84nYOsSqAibCA8XNKluVnEE6WRxt/YxzMPwQhBvqczOXAwg+mAVQfIbo2mq
	 sQ1Mlan7/VOeEcLKEMbtBq0YH/7CA9/l4S954+0U5UgpxCVNYWksFq0n2xMpxRJ5duWUa
	 nwxbFq1crz02ROcAUn5mJKW4UhdoIXhuvIuiE1rYg4zNGpMoL9u7tzhJ+54qhtC381g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lm5VtP0F;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9F9606A31A;
	Tue,  1 Dec 2026 10:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lm5VtP0F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796121661; x=1827657661;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=GQgkzn6kQ5B3ydHKYiVxczH0LSeMp47TxgaveyKVcNw=;
  b=Lm5VtP0FxQi+oC+SuzexAwGHw7DsuRQF7wVqiKvaGzp+flR8ytnjg8ZF
   k+z4L4ooMAyKcJij977mWQ+H04E0wP4qUvjUPIFi1JX/E1Zvqt6kMv5d/
   MbQ8ChKc40SmDvhAtofuFgX7CRgxoXlMReX0AxOAbGozm7REP2gNTK2a8
   AL6P0mYyycEp6Ki6LxRs3e8AUqua3/4iA0rS1sK7t/qSNlWlll16UuUKl
   dKGy7cXHCw99TjLvYXGEWkljLBKPYj/QqI0krBgXtCdvKfEByj7PpDDkI
   eFgFZkBujSjb9esl/sNb2x+5klNkiszBqhBYyjR846LlOvZrTx2gcV8J2
   g==;
X-CSE-ConnectionGUID: Q/0UPSLpSYKlbyqF6dSPzA==
X-CSE-MsgGUID: FMA1qbomRHerh0gxk/95CA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5059256"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5059256"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:41:01 -0800
X-CSE-ConnectionGUID: vI5GxpN9QmGkb6QQ4tgpNQ==
X-CSE-MsgGUID: djfmEjAaQYqi04b8Ywoqdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13572949"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:40:58 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 12:40:55 +0200 (EET)
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, 
    =?ISO-8859-15?Q?Eren_=D6zen?= <erenozen@protonmail.com>, 
    Zheng Shuyang <yhshzh0@gmail.com>
Subject: Re: [PATCH v4 1/5] platform/x86: huawei-wmi: scope method responses
 to each call
In-Reply-To: <DCA4A3FB5F5C7115+20261130101218.243426-2-12313607@mail.sustech.edu.cn>
Message-ID: <41ac343d-d7f2-9952-61a6-f3fcd0460d5e@linux.intel.com>
References: <20261130101218.243426-1-12313607@mail.sustech.edu.cn> <DCA4A3FB5F5C7115+20261130101218.243426-2-12313607@mail.sustech.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 30 Nov 2026, Fuwei Xie wrote:

> Keep each ACPI allocation alive while decoding its response and release
> it on every exit with __free(kfree). Give each handshake attempt a
> fresh output descriptor so retrying cannot reuse the first allocation.
> 
> Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
> ---
>  drivers/platform/x86/huawei-wmi.c | 59 ++++++++++++-------------------
>  1 file changed, 23 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
> index 96ee9a97c..559731d15 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -177,9 +177,7 @@ static int huawei_wmi_call(struct huawei_wmi *huawei,
>  static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
>  {
>  	struct huawei_wmi *huawei = huawei_wmi;
> -	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
>  	struct acpi_buffer in;
> -	union acpi_object *obj;
>  	size_t len;
>  	int err, i;
>  
> @@ -190,15 +188,17 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
>  	 * HWMI and if we get a non-zero return status we evaluate it again.
>  	 */
>  	for (i = 0; i < 2; i++) {
> +		struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
> +
>  		err = huawei_wmi_call(huawei, &in, &out);
>  		if (err)
> -			goto fail_cmd;
> +			return err;
>  
> -		obj = out.pointer;
> -		if (!obj) {
> -			err = -EIO;
> -			goto fail_cmd;
> -		}
> +		union acpi_object *allocation __free(kfree) = out.pointer;
> +		union acpi_object *obj = allocation;

It's not clear to me what having allocation achieves over plain:

		union acpi_object *obj __free(kfree) = out.pointer;

> +
> +		if (!obj)

Don't leave a blank line between the assignment and its error handling 
(analoguous to no-blank-lines between call and its error handling).

> +			return -EIO;
>  
>  		switch (obj->type) {
>  		/* Models that implement both "legacy" and HWMI tend to return a 0x104
> @@ -211,8 +211,7 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
>  				len = 0x100;
>  			} else {
>  				dev_err(huawei->dev, "Bad buffer length, got %d\n", obj->buffer.length);
> -				err = -EIO;
> -				goto fail_cmd;
> +				return -EIO;
>  			}
>  
>  			break;
> @@ -222,15 +221,13 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
>  		case ACPI_TYPE_PACKAGE:
>  			if (obj->package.count != 2) {
>  				dev_err(huawei->dev, "Bad package count, got %d\n", obj->package.count);
> -				err = -EIO;
> -				goto fail_cmd;
> +				return -EIO;
>  			}
>  
>  			obj = &obj->package.elements[1];
>  			if (obj->type != ACPI_TYPE_BUFFER) {
>  				dev_err(huawei->dev, "Bad package element type, got %d\n", obj->type);
> -				err = -EIO;
> -				goto fail_cmd;
> +				return -EIO;
>  			}
>  			len = obj->buffer.length;
>  
> @@ -238,24 +235,19 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
>  		/* Shouldn't get here! */
>  		default:
>  			dev_err(huawei->dev, "Unexpected obj type, got: %d\n", obj->type);
> -			err = -EIO;
> -			goto fail_cmd;
> +			return -EIO;
>  		}
>  


> -		if (!*obj->buffer.pointer)
> -			break;
> -	}
> +		if (*obj->buffer.pointer && !i)
> +			continue;
>  
> -	err = (*obj->buffer.pointer) ? -ENODEV : 0;
> +		if (buf)
> +			memcpy(buf, obj->buffer.pointer, min(buflen, len));
>  
> -	if (buf) {
> -		len = min(buflen, len);
> -		memcpy(buf, obj->buffer.pointer, len);
> +		return *obj->buffer.pointer ? -ENODEV : 0;

Can this refactoring be done separately. I think there's too much 
unrelated stuff going on this patch which makes it hard to review.

>  	}
>  
> -fail_cmd:
> -	kfree(out.pointer);
> -	return err;
> +	return -ENODEV;
>  }
>  
>  /* LEDs */
> @@ -753,7 +745,6 @@ static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
>  	struct huawei_wmi *huawei = m->private;
>  	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
>  	struct acpi_buffer in;
> -	union acpi_object *obj;
>  	int err;
>  
>  	in.length = sizeof(u64);
> @@ -763,17 +754,13 @@ static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
>  	if (err)
>  		return err;
>  
> -	obj = out.pointer;
> -	if (!obj) {
> -		err = -EIO;
> -		goto fail_debugfs_call;
> -	}
> +	union acpi_object *obj __free(kfree) = out.pointer;
>  
> -	huawei_wmi_debugfs_call_dump(m, huawei, obj);
> +	if (!obj)

No blank line.

> +		return -EIO;
>  
> -fail_debugfs_call:
> -	kfree(out.pointer);
> -	return err;
> +	huawei_wmi_debugfs_call_dump(m, huawei, obj);
> +	return 0;
>  }
>  
>  DEFINE_SHOW_ATTRIBUTE(huawei_wmi_debugfs_call);
> 

This is generally moving into right direction but needs a bit more 
work to make it easy to review and see everything is correctly 
transformed.

-- 
 i.

