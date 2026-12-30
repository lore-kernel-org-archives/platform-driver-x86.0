Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635326;
	b=KHrUJmLZ0B7wLK8NBYer4M5Vq8lAlPf7Ya7OsFFqRv7+YyHb6njh07KaPrBOJJSSnSSE
	 NCXCvX+X/6yrZyUxj0w0O0kAUCYbem62/RP374Xw/kH+Rg862zqoZfrrGas477HuWkyJL
	 sA/X/oAV1xsOwhlbMOTEnozz8m6XKTYJVoX7ML9wC2+ODsgHtVdZG25wNVMyfJmyG0YhU
	 Ta7u7bezi93DwdUguMJvGd/UHs1gDlvYIc1MikKCvTlbwmBB1JVmlN8TOzUU0i0INEa8o
	 xf6kY2gOKM+FamVtcPbPmtEa0/pjobmgEL/elScS/p1T2mChmqx2H2kk7Gu0UHlQasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635326;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=3htHZtI86AJrmS1vKqZlbV3uFlXzBppRZSvx0LE7qZQ=;
	b=VFukGEnWMnhECbwY+1jrCRKc85myBf5hhAoWeD5j22JMFrdMGv+nkID/99hTdQBzmBPa
	 h0ux45LXaRZc4++zNX3U1EGc7KgbKIUdPmTJEaZXvmaMdiiHJ1gI7JC47ZDXjmGqviQYE
	 3kS8G32ct7Vl0GkYpQX5rNdp8V4GFXHGb3eKh8rxAs8dVvu9paC7bbmt6EptxOVqSrSn5
	 3Ik61yCQdbwcRrTaP9ZlxdWo/uOyiJeBAfBbkb7Gc8hrS9sJQ6qw8GGjvp6txZbYus4yQ
	 BZpj0kudH63Btl4MRMtnAfGH629S6m4hoDCHNDCp/sKx9PncBEvQd80/K+dfZXkRWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K4+ENPdl;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECB6606A31F;
	Wed, 30 Dec 2026 12:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K4+ENPdl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798635326; x=1830171326;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=3htHZtI86AJrmS1vKqZlbV3uFlXzBppRZSvx0LE7qZQ=;
  b=K4+ENPdlpEu1HRJEYUujvZBrRZIo01ZURGvVd6TBqM4JFd0WCcRJPXVn
   QLpcpizkqHD0Z8cliupXJitqVNbk3dmNH4Oe83snL22h5rLoTthnezuuS
   ZEUbX2kroOLsg42WuUUv58BZl9bQRHKbdQHj2KLkSGxjnjPywomPz3hp5
   /XMz40DiS1FjVGAkhdtA+XGp/SfcLrzZxGLHY7yXjVkPzJMS/RXZW//YP
   T6s0fyOFJ/smpyK2K+DZnWGufH3XRHlsMfFFIF2cfzKnmPuCq7LwUhbma
   qTsOnfswambtJkrVavLfh6bTCt7tlpF0PjoDwyTe9dAXaF7nIJnYjeQXO
   g==;
X-CSE-ConnectionGUID: 1CiBs3GEQnyO4rUqfb9i9Q==
X-CSE-MsgGUID: qumSGDowSRiwQCRnnYztDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7477712"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7477712"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:55:25 -0800
X-CSE-ConnectionGUID: aU5irsmBRqSs/33MDUUx6A==
X-CSE-MsgGUID: wWbTO0gTSk6ncT0WLF1q6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20547569"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:55:22 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 30 Dec 2026 14:55:19 +0200 (EET)
To: Nitya Naman <me@ciderboi.xyz>
cc: Jorge Lopez <jorge.lopez2@hp.com>, Muhammad Bilal <meatuni001@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] platform/x86: hp-bioscfg: Handle plain ACPI
 strings in BIOS packages
In-Reply-To: <20261230124709.4511-3-me@ciderboi.xyz>
Message-ID: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
References: <b32ccb65-28a4-d497-f07a-a8bbfc00cd75@linux.intel.com> <20261230124709.4511-1-me@ciderboi.xyz> <20261230124709.4511-3-me@ciderboi.xyz>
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

> HP firmware packages mix two ACPI string encodings. Values produced by
> ACPI buffer-to-string conversion are space-separated "0xNN" tokens, but
> package literals and values produced by ACPI ToString() are plain ACPI
> strings:
> 
>   - enumeration paths and common prerequisites are plain strings;
>   - string attributes use ToString() for names and values;
>   - password attribute names are plain strings.
> 
> The driver unconditionally passes package strings through
> hp_convert_hexstr_to_str(), so plain strings fail to decode. For
> enumeration packages this aborts before current_value and possible_values
> are populated; for string and password packages the attribute itself is
> skipped.
> 
> Keep hp_convert_hexstr_to_str() strict for hex-token fields and add
> hp_copy_acpi_string() for plain fields. Select the parser by package
> element context instead of guessing the format from the string contents:
> string/password attribute names, string package strings, enumeration
> paths and common prerequisites use the plain-string helper; the other
> fields retain hex-token decoding.
> 
> Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): 32 enumeration
> attributes and 21 string attributes enumerate; Battery Health Manager
> reads and writes, and the Setup Password authentication object is
> created.
> 
> Signed-off-by: Nitya Naman <me@ciderboi.xyz>
> ---
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 48 ++++++++++++++++---
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  1 +
>  .../x86/hp/hp-bioscfg/enum-attributes.c       | 11 ++++-
>  .../x86/hp/hp-bioscfg/string-attributes.c     |  6 +--
>  4 files changed, 56 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> index b945e14..d53ef83 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> @@ -399,6 +399,37 @@ static int hp_alloc_attributes_data(int attr_type)
>  	}
>  }
>  
> +/**
> + * hp_copy_acpi_string() - Copy a plain ACPI string
> + *
> + * @input: ACPI string contents
> + * @input_len: Length of @input
> + * @str: Allocated copy of @input
> + * @len: Length of @str
> + *
> + * Some HP BIOS packages contain plain ACPI strings where other fields use
> + * space-separated "0xNN" tokens produced by ACPI buffer-to-string
> + * conversion. Copy such strings without interpreting their contents.
> + */
> +int hp_copy_acpi_string(const char *input, u32 input_len, char **str, int *len)
> +{
> +	char *new_str;
> +
> +	if (!input || !str || !len)
> +		return -EINVAL;
> +
> +	*str = NULL;
> +	*len = 0;
> +
> +	new_str = kmemdup_nul(input, input_len, GFP_KERNEL);
> +	if (!new_str)
> +		return -ENOMEM;
> +
> +	*str = new_str;
> +	*len = input_len;
> +	return 0;
> +}

Consider returning ERR_PTR instead.

> +
>  int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
>  {
>  	int ret = 0;
> @@ -531,9 +562,9 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
>  				return -EINVAL;
>  			}
>  
> -			if (hp_convert_hexstr_to_str(obj[*elem + reqs].string.pointer,
> -						     obj[*elem + reqs].string.length,
> -						     str_value, &value_len))
> +			if (hp_copy_acpi_string(obj[*elem + reqs].string.pointer,
> +						obj[*elem + reqs].string.length,
> +						str_value, &value_len))
>  				continue;
>  
>  			strscpy(common->prerequisites[reqs], *str_value);
> @@ -759,9 +790,14 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
>  		temp_kset = bioscfg_drv.main_dir_kset;
>  
>  	/* convert attribute name to string */
> -	ret = hp_convert_hexstr_to_str(elements[NAME].string.pointer,
> -				       elements[NAME].string.length,
> -				       &str_value, &str_len);
> +	if (attr_type == HPWMI_STRING_TYPE || attr_type == HPWMI_PASSWORD_TYPE)
> +		ret = hp_copy_acpi_string(elements[NAME].string.pointer,
> +					  elements[NAME].string.length,
> +					  &str_value, &str_len);
> +	else
> +		ret = hp_convert_hexstr_to_str(elements[NAME].string.pointer,
> +					       elements[NAME].string.length,
> +					       &str_value, &str_len);
>  
>  	if (ret) {
>  		pr_debug("Failed to populate integer package data. Error [0%0x]\n",
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> index 8a3e21c..a8ba4ff 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
> @@ -486,6 +486,7 @@ size_t hp_calculate_security_buffer(const char *authentication);
>  void *hp_ascii_to_utf16_unicode(u16 *p, const u8 *str);
>  int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integer);
>  int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_size, char *dst, u32 dst_size);
> +int hp_copy_acpi_string(const char *input, u32 input_len, char **str, int *len);
>  int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len);
>  int hp_encode_outsize_for_pvsz(int outsize);
>  int hp_enforce_single_line_input(char *buf, size_t count);
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
> index ac944c1..e78fc74 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
> @@ -144,7 +144,16 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
>  
>  		switch (enum_obj[elem].type) {
>  		case ACPI_TYPE_STRING:
> -			if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
> +			if (elem == PATH) {
> +				ret = hp_copy_acpi_string(enum_obj[elem].string.pointer,
> +							  enum_obj[elem].string.length,
> +							  &str_value, &value_len);
> +				if (ret) {
> +					kfree(str_value);
> +					str_value = NULL;
> +					continue;
> +				}
> +			} else if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
>  				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
>  							       enum_obj[elem].string.length,
>  							       &str_value, &value_len);
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
> index c433b67..053ce9f 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
> @@ -154,9 +154,9 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
>  		switch (string_obj[elem].type) {
>  		case ACPI_TYPE_STRING:
>  			if (elem != PREREQUISITES) {
> -				ret = hp_convert_hexstr_to_str(string_obj[elem].string.pointer,
> -							       string_obj[elem].string.length,
> -							       &str_value, &value_len);
> +				ret = hp_copy_acpi_string(string_obj[elem].string.pointer,
> +							  string_obj[elem].string.length,
> +							  &str_value, &value_len);
>  
>  				if (ret)
>  					continue;
> 

Okay, so this might work for your device, but do the changes break some 
other device by parsing something in wrong format? The if () logic changes 
leave me quite unsure if the changes are right for all devices.

-- 
 i.

