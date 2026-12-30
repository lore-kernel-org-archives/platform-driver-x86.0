Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633759;
	b=1wD9mTtdktJMkWF8SROVe6OSGnuoELsmeSa568Gs8+Wa72EOjvRZEPwXmvAX7cmZyrCg
	 y9SC/QXXg9qVG+Yfk/x5Veb7cxFGiXddd0hT8KDlV6K/3guiXOxT5uMozJ6XGFH0AEqji
	 sZw8B9Izc0QQ5PxCUN4OKyG8jQhjaLFPXagA1RrGE5rerK7qNdDZ/wMFUUW8kvmL1svyK
	 NXZYupm41eeXLqqyZbnrGp800+Aoz3Xy8Fa6FXPUJuDXDGUgdZkaCgRw54U8LZoohHbJy
	 qwbnbFA6jsbZ9M0OSHipOX3/8ifGjzX5bVbOO9MdUY3VR2OtooxyYcXVYjQ0OBNneSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=nDK1/vCZXk6cAwBF7hilhUUqcfGAalGGWGQQUgLHcEg=;
	b=WQ/sgNyeVLdTbCqJhEMo1kAa0A2HhUyDcp4DlMw08mjHg6JyoWQi0Go4G+tSngjNMX3d
	 PBkX9Z6NN9zkHIe7m/yQ2+AjgmyO7hFSpRgJ0en/1+9YtdxJrfk36AHROm1MKeuGk/tqA
	 q394ZtHd0MSAYkbZR2laJxCDDEXv+ETdyV1gH8RZy+khne/rjvxBzpcfPIesXuGxSykgH
	 Um/ix0P9OaskKYQ0zeZNnuqLsPmOJ46RLc9PmHtHpRRpAQ3Xd4qqBzHNomeWW60+FcZkw
	 Qu+g52kLRtTcKIc8bpmxzAyj2VHRacLoETwrZpKmZ7/pktfpjokdwJ40gYIIKbufSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QBaWjqs+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE6D606A31F;
	Wed, 30 Dec 2026 12:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QBaWjqs+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798633759; x=1830169759;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=nDK1/vCZXk6cAwBF7hilhUUqcfGAalGGWGQQUgLHcEg=;
  b=QBaWjqs+uizNHPx9rmuI49S7PPBCyHXjOJOCoX9CAxaUP+aSaDnmWlgq
   J4d/5BOdRDnASAnJdLdMlczD6FeMb8bv3VF9V8rMkR5FJ+kk5eTLYaI+2
   q/EiJUiOZKxnTuHfr1/F89BCQYSdCZz2RfiscK8sML6xZfGTg/dB3H0tV
   +1MGxHs49NZZVze+rwmMsmyRVFq3V1yjCRYeuYMCMLpCpA440cYV6+kAa
   AdIGcLw88v3EIfgi2uaXbhh85ZmyfhM114/V99BA6vEGCmi2sHt+QvRVw
   4a2GfuJ6WeZHoARdqC5MghmTqcCYkyyWtj0nUeqeS4cpeap0M/bGijTol
   w==;
X-CSE-ConnectionGUID: DyhdXG/fT1mNjEMNyPo1Ng==
X-CSE-MsgGUID: R3XFCAx6SaGojcc1IiYdPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7494815"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7494815"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:29:18 -0800
X-CSE-ConnectionGUID: uT7WJLzBQF6DBNmN+VuIzA==
X-CSE-MsgGUID: FjU5Y6uMSKe2fZNrljHsow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17343380"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:29:15 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 30 Dec 2026 14:29:11 +0200 (EET)
To: Nitya Naman <me@ciderboi.xyz>
cc: Jorge Lopez <jorge.lopez2@hp.com>, Muhammad Bilal <meatuni001@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] platform/x86: hp-bioscfg: Accept plain ACPI strings in
 BIOS packages
In-Reply-To: <20261230121654.3753-1-me@ciderboi.xyz>
Message-ID: <b32ccb65-28a4-d497-f07a-a8bbfc00cd75@linux.intel.com>
References: <20261230121654.3753-1-me@ciderboi.xyz>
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

On Wed, 30 Dec 2026, Nitya Naman wrote:

> The HP BIOS WMI packages on the OmniBook X Flip 14-fm0 (8D9F, BIOS F.30)
> contain some plain ACPI strings where the driver expects space-separated
> "0xNN" hex tokens:
> 
>   - enum packages return the path as "System Configuration" and the
>     prerequisites entry as " ";
>   - the password package returns "Setup Password" as the attribute name.
> 
> hp_convert_hexstr_to_str() fails with -EFAULT on these strings, so the
> generic attribute init skips the password object (breaking writes) and
> the enum parser aborts before current_value/possible_values.
> 
> Decode hex-token data when present, otherwise copy the plain string
> unchanged, and accept zero-length strings (used for unused enum possible
> value slots once ACPICA supports zero-length CreateField). Make the enum
> and password parsers skip unparseable or mismatched elements instead of
> aborting the whole package, matching the other attribute parsers.
> 
> Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30) with the
> zero-length CreateField workaround applied: all 32 enum attributes and
> 20 string attributes enumerate, Battery Health Manager reads and
> writes, and the Setup Password authentication object is created.
> 
> Signed-off-by: Nitya Naman <me@ciderboi.xyz>
> ---
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 42 ++++++++++++++++++-
>  .../x86/hp/hp-bioscfg/enum-attributes.c       | 14 +++++--
>  .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  7 ++--
>  3 files changed, 54 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> index b945e14..01c1ea3 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> @@ -15,6 +15,7 @@
>  #include <linux/string_helpers.h>
>  #include <linux/wmi.h>
>  #include "bioscfg.h"
> +#include <linux/ctype.h>
>  #include <linux/nls.h>
>  #include <linux/errno.h>
>  
> @@ -399,6 +400,20 @@ static int hp_alloc_attributes_data(int attr_type)
>  	}
>  }
>  
> +/**
> + * hp_convert_hexstr_to_str() - Convert an ACPI package string to plain text
> + *
> + * @input: ACPI string contents
> + * @input_len: Length of @input
> + * @str: Allocated plain-text result
> + * @len: Length of @str
> + *
> + * HP BIOS packages commonly encode binary data as space-separated "0xNN"
> + * tokens (the ACPI ToString() format), but some elements (such as paths,
> + * prerequisites, and password names) are plain ACPI strings. Unused
> + * enumeration slots may also be empty strings. Decode the hex-token form
> + * when present and otherwise copy the string as-is.
> + */
>  int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
>  {
>  	int ret = 0;
> @@ -408,12 +423,17 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
>  	long  ch;
>  	int i;
>  
> -	if (input_len <= 0 || !input || !str || !len)
> +	if (!input || !str || !len)
>  		return -EINVAL;
>  
>  	*len = 0;
>  	*str = NULL;
>  
> +	if (!input_len) {
> +		*str = kstrdup("", GFP_KERNEL);
> +		return *str ? 0 : -ENOMEM;
> +	}
> +
>  	new_str = kzalloc(2 * DIV_ROUND_UP(input_len, 5) + 1, GFP_KERNEL);
>  	if (!new_str)
>  		return -ENOMEM;
> @@ -448,7 +468,25 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
>  		else
>  			ret = -ENOMEM;
>  	} else {
> -		ret = -EFAULT;
> +		kfree(new_str);
> +		new_str = NULL;
> +
> +		/*
> +		 * A string that starts with a hex token but fails to decode is
> +		 * malformed hex-token data; anything else is a plain ACPI
> +		 * string.
> +		 */
> +		if (input_len >= 4 && input[0] == '0' &&
> +		    (input[1] == 'x' || input[1] == 'X') &&
> +		    isxdigit(input[2]) && isxdigit(input[3])) {
> +			ret = -EFAULT;

This is again heading to direction of intractable code so I think you 
need to find another way.

> +		} else {
> +			*str = kmemdup_nul(input, input_len, GFP_KERNEL);
> +			if (*str)
> +				*len = input_len;
> +			else
> +				ret = -ENOMEM;
> +		}
>  	}
>  
>  	if (ret)
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
> index cc18cd7..ac944c1 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
> @@ -148,8 +148,11 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
>  				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
>  							       enum_obj[elem].string.length,
>  							       &str_value, &value_len);
> -				if (ret)
> -					return -EINVAL;
> +				if (ret) {
> +					kfree(str_value);
> +					str_value = NULL;
> +					continue;
> +				}
>  			}
>  			break;
>  		case ACPI_TYPE_INTEGER:
> @@ -223,8 +226,11 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
>  							       enum_obj[elem + pos_values].string.length,
>  							       &str_value, &value_len);
>  
> -				if (ret)
> -					return -EINVAL;
> +				if (ret) {
> +					kfree(str_value);
> +					str_value = NULL;
> +					continue;
> +				}
>  
>  				/*
>  				 * ignore strings when possible values size
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
> index 42fc1a8..7110c8b 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
> @@ -262,10 +262,11 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
>  
>  		/* Check that both expected and read object type match */
>  		if (expected_password_types[eloc] != password_obj[elem].type) {
> -			pr_err("Error expected type %d for elem %d, but got type %d instead\n",
> -			       expected_password_types[eloc], elem, password_obj[elem].type);
> +			pr_warn("Unexpected element type at elem %d: expected %d, got %d, skipping\n",
> +				elem, expected_password_types[eloc], password_obj[elem].type);
>  			kfree(str_value);
> -			return -EIO;
> +			str_value = NULL;
> +			continue;
>  		}
>  
>  		/* Assign appropriate element value to corresponding field*/
> 

Are these return -> continue changes logically separate from the hex 
format change? Do not mix unrelated changes but do a series, each with 
proper explanation.

-- 
 i.

