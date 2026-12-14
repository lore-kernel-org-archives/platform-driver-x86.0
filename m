Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253840;
	b=A6bcwqsuMYuD4M1bwvuuj15O1zMMu2JCAVMq4pDWC/Z1fQz0Ndgj1R+cV4XcwAmAiYaS
	 aRT6iQd0jLwJ2PYke0xQR+vbobmEzFrmTiHkiXIvh4vxC4Gfk07dI5VbLZ8aTCq+0N1Fp
	 qPcXsfjYTbfqs2O1yL0R8Cn4GOj7PZP7AeudomhA0EXTBtwG4Ui6F70JBboU8/RQ67Epc
	 +VP2VYUZggS9o6N4HqLsksDmSObz2dEd23UQI04EnNRHV1GYxBzu+rH/lVmSpEyC8oLYp
	 ddnfluj6AmipsHDcKy2v7m5+cW3hPwLVkqIgOU50coU8rtJeYvN9oAYcJUC6fOHHf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253840;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=RZY83YWEsR00sPwwWGIRnDqSnCvmz6Zqbi6khJg+m/g=;
	b=DyNlfi7IrrTXqTkj5s2oaMC7F7NU0E8b9jVgP/tEGbZo6MZfIqPaUC/zuRudrU13NCrb
	 JTyc/jdroA+zzuqzDYUiVqYPvEHSNHbJ8o58A03w5GVQLQFJYFJH6n93HvHCEo/mX7zk6
	 p3j8/tz/vtr7Dc33D8KE2IPEJhaL1HdqbzwlyhmQsu7lJmUUdhhyodNmVvbs7+KO55KTB
	 KKxrW7uO3AR1nP55smDMyQ/hm+0Jacw9LPUhEgFVukZRDAzr7dHLxRxisJPiWKCcB23RD
	 lya87gutFN7sJ4zSnqU5mlmNkPmtTcPn72AfPgFHLnEypiTLMX8EneqviOwvPOsw1Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GC4evWDb;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03711606A329;
	Mon, 14 Dec 2026 13:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03711606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GC4evWDb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253840; x=1828789840;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=RZY83YWEsR00sPwwWGIRnDqSnCvmz6Zqbi6khJg+m/g=;
  b=GC4evWDbfGmqfxInKb27p2rThrCfBEs5ChPFuPcNYYQuEmB6IYZLv2Cq
   o5CL1FM+mXHpQz9W5WLuMmEnkdjCbcbV8pj6JOKdBYn/DtE3Mqrd9mxCE
   wKfEjDrScBu8ok/yQ2Sfppn2NLZ7UFsB0xnIrldjdu2npgqoMRoPszJ+4
   O3jb3P7zUqDDt3Io5srHtBEyBMSTkKkmlmm6tSjJYe1tGTVLxsq55vGGl
   C2Bc86jWJ/72WIsXSPjljxMYYr3iU1gt73+BZVsYlkemTx2nlfiSGP77U
   gve2+//FTYLba9PyiLF3GSFGgnf/lQk0sCIWFel6AaqfqprOeNinmCUwV
   w==;
X-CSE-ConnectionGUID: 9cjyo+R1RqOF1pPyLn7kvA==
X-CSE-MsgGUID: pIeYJwi8SXGKkmuLSwtUnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6289990"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6289990"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:10:40 -0800
X-CSE-ConnectionGUID: HJLDx2lDQ56QJzARKxZp6g==
X-CSE-MsgGUID: 64vVFvb5SUezwDXCJfk7fQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16395966"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:10:37 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 15:10:32 +0200 (EET)
To: Ahmed Yaseen <yaseen@ghoul.dev>
cc: Hans de Goede <hansg@kernel.org>, 
    Corentin Chary <corentin.chary@gmail.com>, 
    "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
    Mario Limonciello <mario.limonciello@amd.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] platform/x86: asus-armoury: fix sysfs_notify() of
 grouped attributes
In-Reply-To: <20260828111232.74443-2-yaseen@ghoul.dev>
Message-ID: <46194f51-6252-f20b-ad5e-b4aafab4d6b8@linux.intel.com>
References: <20260828111232.74443-1-yaseen@ghoul.dev> <20260828111232.74443-2-yaseen@ghoul.dev>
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

On Fri, 28 Aug 2026, Ahmed Yaseen wrote:

> The store handlers call sysfs_notify(kobj, NULL, attr->attr.name), but
> kobj is the "attributes" directory and the name is always
> "current_value". Named groups get no kobject of their own, so the
> lookup finds nothing and the notify quietly does nothing: a poll() on
> <attribute>/current_value never wakes up.
> 
> Pass the group name down so the notify resolves
> attributes/<group>/current_value. armoury_attr_uint_store() takes a new
> fsname argument, threaded through __WMI_STORE_INT() and
> __ROG_TUNABLE_RW(); the hand-written stores pass their own group names.
> 
> Fixes: f99eb098090e ("platform/x86: asus-armoury: move existing tunings to asus-armoury module")
> Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>

Can you rebase this series.

--
 i.

> ---
>  drivers/platform/x86/asus-armoury.c | 15 ++++++++-------
>  drivers/platform/x86/asus-armoury.h | 16 +++++++++-------
>  2 files changed, 17 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/platform/x86/asus-armoury.c b/drivers/platform/x86/asus-armoury.c
> index 93d9665717af..8e85fb08bd59 100644
> --- a/drivers/platform/x86/asus-armoury.c
> +++ b/drivers/platform/x86/asus-armoury.c
> @@ -295,7 +295,7 @@ static int armoury_attr_enum_list(char *buf, size_t enum_values)
>  
>  ssize_t armoury_attr_uint_store(struct kobject *kobj, struct kobj_attribute *attr,
>  				const char *buf, size_t count, u32 min, u32 max,
> -				u32 *store_value, u32 wmi_dev)
> +				u32 *store_value, u32 wmi_dev, const char *fsname)
>  {
>  	u32 value;
>  	int err;
> @@ -313,7 +313,7 @@ ssize_t armoury_attr_uint_store(struct kobject *kobj, struct kobj_attribute *att
>  
>  	if (store_value != NULL)
>  		*store_value = value;
> -	sysfs_notify(kobj, NULL, attr->attr.name);
> +	sysfs_notify(kobj, fsname, attr->attr.name);
>  
>  	if (asus_bios_requires_reboot(attr))
>  		asus_set_reboot_and_signal_event();
> @@ -443,7 +443,8 @@ static ssize_t mini_led_mode_current_value_store(struct kobject *kobj,
>  
>  	return armoury_attr_uint_store(kobj, attr, mapped_value, count, 0,
>  				       mini_led_mode_map[mode], NULL,
> -				       asus_armoury.mini_led_dev_id);
> +				       asus_armoury.mini_led_dev_id,
> +				       "mini_led_mode");
>  }
>  
>  static ssize_t mini_led_mode_possible_values_show(struct kobject *kobj,
> @@ -496,7 +497,7 @@ static ssize_t gpu_mux_mode_current_value_store(struct kobject *kobj,
>  	if (err)
>  		return err;
>  
> -	sysfs_notify(kobj, NULL, attr->attr.name);
> +	sysfs_notify(kobj, "gpu_mux_mode", attr->attr.name);
>  	asus_set_reboot_and_signal_event();
>  
>  	return count;
> @@ -531,7 +532,7 @@ static ssize_t dgpu_disable_current_value_store(struct kobject *kobj,
>  			return err;
>  	}
>  
> -	sysfs_notify(kobj, NULL, attr->attr.name);
> +	sysfs_notify(kobj, "dgpu_disable", attr->attr.name);
>  
>  	return count;
>  }
> @@ -653,7 +654,7 @@ static ssize_t egpu_enable_current_value_store(struct kobject *kobj, struct kobj
>  	 */
>  	armoury_pci_rescan();
>  
> -	sysfs_notify(kobj, NULL, attr->attr.name);
> +	sysfs_notify(kobj, "egpu_enable", attr->attr.name);
>  
>  	return count;
>  }
> @@ -747,7 +748,7 @@ static ssize_t apu_mem_current_value_store(struct kobject *kobj, struct kobj_att
>  	}
>  
>  	pr_info("APU memory changed to %uGB, reboot required\n", requested + 1);
> -	sysfs_notify(kobj, NULL, attr->attr.name);
> +	sysfs_notify(kobj, "apu_mem", attr->attr.name);
>  
>  	asus_set_reboot_and_signal_event();
>  
> diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
> index afcb517dc5bf..f55dc2a5ccc0 100644
> --- a/drivers/platform/x86/asus-armoury.h
> +++ b/drivers/platform/x86/asus-armoury.h
> @@ -25,6 +25,7 @@
>   * @max: Maximum accepted value. Above this returns -EINVAL.
>   * @store_value: Pointer to where the parsed value should be stored.
>   * @wmi_dev: The WMI function ID to use.
> + * @fsname: The name of the attribute's group directory, for sysfs_notify().
>   *
>   * This function is intended to be generic so it can be called from any "_store"
>   * attribute which works only with integers.
> @@ -40,7 +41,7 @@
>   */
>  ssize_t armoury_attr_uint_store(struct kobject *kobj, struct kobj_attribute *attr,
>  				const char *buf, size_t count, u32 min, u32 max,
> -				u32 *store_value, u32 wmi_dev);
> +				u32 *store_value, u32 wmi_dev, const char *fsname);
>  
>  /**
>   * armoury_attr_uint_show() - Receive an uint from a WMI method.
> @@ -72,13 +73,13 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
>  #define __ASUS_ATTR_RW(_func, _name) \
>  	__ATTR(_name, 0644, _func##_##_name##_show, _func##_##_name##_store)
>  
> -#define __WMI_STORE_INT(_attr, _min, _max, _wmi)				\
> +#define __WMI_STORE_INT(_attr, _min, _max, _wmi, _fsname)			\
>  	static ssize_t _attr##_store(struct kobject *kobj,			\
>  				     struct kobj_attribute *attr,		\
>  				     const char *buf, size_t count)		\
>  	{									\
>  		return armoury_attr_uint_store(kobj, attr, buf, count, _min,	\
> -					_max, NULL, _wmi);			\
> +					_max, NULL, _wmi, _fsname);		\
>  	}
>  
>  #define ASUS_WMI_SHOW_INT(_attr, _wmi)						\
> @@ -121,7 +122,8 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
>  
>  #define __ATTR_RW_INT_GROUP_ENUM(_attrname, _minv, _maxv, _wmi, _fsname,\
>  				 _possible, _dispname)			\
> -	__WMI_STORE_INT(_attrname##_current_value, _minv, _maxv, _wmi);	\
> +	__WMI_STORE_INT(_attrname##_current_value, _minv, _maxv, _wmi,	\
> +			_fsname);					\
>  	ASUS_WMI_SHOW_INT(_attrname##_current_value, _wmi);	\
>  	static struct kobj_attribute attr_##_attrname##_current_value =	\
>  		__ASUS_ATTR_RW(_attrname, current_value);		\
> @@ -251,7 +253,7 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
>  	static struct kobj_attribute attr_##_attrname##_default_value =		\
>  		__ASUS_ATTR_RO(_attrname, default_value)
>  
> -#define __ROG_TUNABLE_RW(_attr, _wmi)						\
> +#define __ROG_TUNABLE_RW(_attr, _wmi, _fsname)					\
>  	static ssize_t _attr##_current_value_store(				\
>  		struct kobject *kobj, struct kobj_attribute *attr,		\
>  		const char *buf, size_t count)					\
> @@ -268,7 +270,7 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
>  		return armoury_attr_uint_store(kobj, attr, buf, count,		\
>  				       tunables->power_limits->_attr##_min,	\
>  				       tunables->power_limits->_attr##_max,	\
> -				       &tunables->_attr, _wmi);			\
> +				       &tunables->_attr, _wmi, _fsname);	\
>  	}									\
>  	static ssize_t _attr##_current_value_show(				\
>  		struct kobject *kobj, struct kobj_attribute *attr, char *buf)	\
> @@ -284,7 +286,7 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
>  		__ASUS_ATTR_RW(_attr, current_value)
>  
>  #define ASUS_ATTR_GROUP_ROG_TUNABLE(_attrname, _fsname, _wmi, _dispname)	\
> -	__ROG_TUNABLE_RW(_attrname, _wmi);				\
> +	__ROG_TUNABLE_RW(_attrname, _wmi, _fsname);			\
>  	__ROG_TUNABLE_SHOW_DEFAULT(_attrname);				\
>  	__ROG_TUNABLE_SHOW(min_value, _attrname, _attrname##_min);	\
>  	__ROG_TUNABLE_SHOW(max_value, _attrname, _attrname##_max);	\
> 
