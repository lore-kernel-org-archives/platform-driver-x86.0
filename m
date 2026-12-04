Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405619;
	b=boWpLY/rLrx+bqwR1waA+zbIKffETTZFRWARZm9zoRlKrGxQjDs9RTWz2onoshxBfyV7
	 lV8LBfB1Epys+Zh4st/HmgR0P4pOg5RZ+p6pcdCyHjfGTfHzlsLQT1aNba5uhg2d37FoS
	 6B7m6tPEafuAJKIB+30lzr3mGzAc9w59EaI5IlqeuH1DSY8SgFAWl4aAUphtjRCl1dYTP
	 nZSAg50LxhOWsZdK1dIMxSssH2A7IgHPLeLj8t2agUE+dY3fv2JfVQuxJh5hyg/O3EUTE
	 aBSneJZ+2ujWobWCoGlrgiAxQ+LVo0UHQc+V3QkFZ+de5DL/rt9QWdtlCuLBkcxMuww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405619;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=9wj704aAaJLzDWLIDt5HzMfX63L/QFOy3ZrssxYUYbA=;
	b=2XRzD0xmliiEndch6QQOT72aD394ukSjDailfAu2jmHcgCozYMd25++3r+APS3JnseeN
	 Cw0Szm2Qkw22LVxqFajG6I9rNobqcOyeOtYgZmCkdtTFAq0Ix2E36z9KuDkuBv1pCGQKm
	 5ZBv9xZFFc2Ny1GQmSrKwztzgiKDga314eS5wOCPpvUd+0CPVM7GnTzkoF1jJreWBO4XJ
	 U/u5q0TRkrVK34ZDXMWeL23uJyMGOdTtntEn8lZdK26GmD5q1c9a/CrMqgTbaIDmlPSLX
	 M1llxipQe18UXa0H1hNLO8/Ep3TWa0IeBS9QvUBf0OXjAo7my1ZEjvVehZIfo8ieBlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akmdwk9p;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113F5606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 17:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akmdwk9p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405619; x=1827941619;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=9wj704aAaJLzDWLIDt5HzMfX63L/QFOy3ZrssxYUYbA=;
  b=akmdwk9p0a7UIqs6Cr9irU0PId/X+uALHl5y9nmmhWs/Vl+zMrfXcOfB
   RR1rwjMMwjD1NJosot1UHnrDS2hHlx3V85OceBNifiblv6Bzp4ca1R68Q
   wnbGLKyrUrXkdhKR4+zhB6NsGeUhFK/BW020nNiaFdDYLY1z7D9Ro2J4j
   uybIXzvPlu9JGzkk0mJdxZZ6eV3bVvKXNU2Z1JVQodiSlaNIOdtw0iY9A
   ods9FJ/GtfanxKGvUtgJb/AP6py2fJU8ruxnLmxVAIuVmZubwGjCmGDtx
   DcC07lHJ7itJovptate+u8r4QIyLXmygRlUOl5H2NYcPRApT5Q/e6DGrA
   A==;
X-CSE-ConnectionGUID: LzhQ18EBRoCHnfAozg8uow==
X-CSE-MsgGUID: quHRUWyKQGuGmxB04CtNww==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5368477"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5368477"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:33:38 -0800
X-CSE-ConnectionGUID: dpC3Km2jQCKvb2Wh/IFksA==
X-CSE-MsgGUID: BqhIST57R1+PL377QIfTxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13928179"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:33:37 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 4 Dec 2026 19:33:33 +0200 (EET)
To: zhangchujun <zhangchujun@cmss.chinamobile.com>
cc: platform-driver-x86@vger.kernel.org, Dell.Client.Kernel@dell.com
Subject: Re: [PATCH] tools: wmi: fix free of uninitialized buffer
In-Reply-To: <20261104080403.2100-1-zhangchujun@cmss.chinamobile.com>
Message-ID: <a0002783-490a-b240-ff47-78755566f4c8@linux.intel.com>
References: <20261104080403.2100-1-zhangchujun@cmss.chinamobile.com>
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

On Wed, 4 Nov 2026, zhangchujun wrote:

> main() declares the buffer pointer without initializing it. When
> query_buffer_size() fails (e.g. the ioctl device node does not
> exist) or reports a size of zero, the code jumps to the out
> label and calls free() on the uninitialized pointer, which is
> undefined behaviour.
> 
> Initialize buffer to NULL so that the error path is a harmless
> free(NULL).
> 
> Signed-off-by: zhangchujun <zhangchujun@cmss.chinamobile.com>
> 
> diff --git a/tools/wmi/dell-smbios-example.c b/tools/wmi/dell-smbios-example.c
> index 1f3e7ab14b68..57a873d94fa9 100644
> --- a/tools/wmi/dell-smbios-example.c
> +++ b/tools/wmi/dell-smbios-example.c
> @@ -154,7 +154,7 @@ static int query_buffer_size(__u64 *buffer_size)
>  
>  int main(void)
>  {
> -	struct dell_wmi_smbios_buffer *buffer;
> +	struct dell_wmi_smbios_buffer *buffer = NULL;

Fix the goto instead to avoid the free() call like rollback paths normally 
work.

-- 
 i.

