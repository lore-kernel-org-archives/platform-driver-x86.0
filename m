Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429391;
	b=sqLlZwlF2vjYbJRBxKi+LK3rqTq3iOrp1P8nJxx8RSnwgeDa+Oa6YlwMdeDzyaMz90mn
	 jHy4oWPEvHDheS1IKmVxdOhpN2FJhp57piXPUFKa413/xkMR6Iqlt4RKy4A4ykjdNv9Ow
	 vMwVmCEBpYJXLqs07iwBuDLeVz85I5CMCjedCHJNPk5pX+306zPUEw8HNjkDwp3ljz+vv
	 l1oYzK8qGq/3CzL4BpMy7OcfIudyPE42KBzDpvSkyUFCXnw4L/YL2loNdsFqAMoMtyIQG
	 GWx2AFELH1x2pE3RqF+VCfAUCbNK/U12dgWrG+4a24t2Ztz4RuuLudRYURAaBn13KfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=0satgqFImQ+S7xYgFD6jbHM8u0g0ujHAtB0GtKpExzQ=;
	b=MmcywE95LXYDVdCygtkL7U4c71MnIQD/fvBv9uwDUyLQOKlHftCvoiZjpoZ08e5mfbeh
	 cJdSr2Vm1dZx85izdqbRq1K45qhKlNiHDx6NM00TDRL/Pyh6Urji0bTLKQq6CNd2HC0Fi
	 FBr9nc9000paE6OSMtetMvonX3Qz/vdADdzQaPc6KTV8RfytQCCTJCVEPN6s5HbeOQ1ni
	 vcOuWvqY79dGtRQnnNnt4yadpOV0Y/djsFVcRXxdyrkWIgH1UwJN1fbmMYXaodt2g7fjn
	 TdzWwc+pKj1ppWNJWTpVIpdP9VHUl1nbDqh0AIz/4guXXG8mmHM74LHT2vrVr8Lakng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fl1pF7Ey;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CCD606A327
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 13:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CCD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fl1pF7Ey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797429390; x=1828965390;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=W27/w0inEg08UIlXF5ExTZdh6tlrssGRyjq7Nv3s8og=;
  b=Fl1pF7Ey2roSLNU4DqW3+Dwe5YAuzj6HNuyi+emRbmCKKCkSXH53hkvw
   iqKx9rBbIiLxhLYf5EWgVFSg/Ilvn9NmSPhPsrwHkN2wPfGIus8ySdYd5
   anYm/NjrZZwT44M9oStIpmqEFDurhWGbNqRTwNJUhLniO/u0dwDACVS7u
   w4PXhOZ/O4bnis+IeUSV66NcOxb3Ik9+cLhtV1KMrh8fLKUqHIJZaK5kq
   Sl+sWgGCXrJ72nNdgNowbv5nY5N2FbGy0mpfET98bTt9j+WmO+A2bhMdT
   0BC7IzaI9eKKt7XD3wghiCSNYPayaAxRzL9Mua6ihCEW0cai5d2FEDBg4
   Q==;
X-CSE-ConnectionGUID: 1r/AWBKUT3m4+UkTciacdg==
X-CSE-MsgGUID: 6RAZclSJSKyQ+/2j4s3GVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="720708"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="720708"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:56:29 -0800
X-CSE-ConnectionGUID: UUcCrl4eQvagIA4yK3G0bw==
X-CSE-MsgGUID: 9JJKar9wQvuUki8v0KNkVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17143167"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:56:27 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 16 Dec 2026 15:56:23 +0200 (EET)
To: Vadim Pasternak <vadimp@nvidia.com>
cc: Hans de Goede <hansg@kernel.org>, fradensky@nvidia.com, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/mellanox: mlxreg-hotplug: Handle non-sticky
 signals
In-Reply-To: <20261215083806.1653397-1-vadimp@nvidia.com>
Message-ID: <9924ad3d-57e9-705c-8a17-e0df009c8309@linux.intel.com>
References: <20261215083806.1653397-1-vadimp@nvidia.com>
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

On Tue, 15 Dec 2026, Vadim Pasternak wrote:

> This patch prepares infrastructure for new Nvidia BMC platform drivers.
> 
> New BMC CPLDs use non-sticky signals. After the event is acknowledged,
> the status bit returns to its previous value, so comparing the status
> register with the cached value cannot detect the event. Add a
> non_sticky flag to struct mlxreg_core_item. The event register selects
> the signals that fired, and the status register holds their level until
> acknowledge. These signals are power-good and health events, not
> presence or absence. No kernel driver is bound to them. A udev rule
> starts the userspace service. ASIC health groups keep the health
> helper. Sticky signals keep the existing path. The BMC drivers
> themselves are not part of this patch.
> 
> An empty event is not acknowledged and is not a presence scan. A
> sample that read nothing must not acknowledge, because writing 0 would
> clear every latched bit. The event register is read again before the
> acknowledge. A bit that latched after the first read is still set, and
> status still holds its level, so it joins the same sample. The
> acknowledge writes 0 in each sampled bit and 1 in the other bits of
> this group's mask. A written 0 clears that event bit and a written 1
> leaves it unchanged, which is why the other acknowledges write 0 to
> the whole register. Bits outside the mask are written back as just
> read, so this write does not set them. A bit that latches after that
> read stays set for the follow-up. The next pass samples a bit that
> latched after the acknowledge, before create or destroy sleeps. An
> empty read is not acknowledged. The bits acted on are the net change
> from the cache at entry to the final level, so a bit that changes and
> changes back is left alone. A register access that fails after the
> first acknowledge does not drop that sample. A later sample that was
> not acknowledged stays latched for the follow-up.
> 
> Create or destroy of a non-sticky signal requests another pass, because
> that work can sleep while a pulse latches. A platform with no
> non-sticky item does not request it, so sticky and health aggregation
> is unchanged. A sample that does not change the level requests one
> follow-up. A bit that is still set on that follow-up does not request
> another. Follow-up passes stop after eight. That stop drops only the
> extra non-sticky visit. Sticky and health groups are still handled
> from the aggregation register, and the aggregation interrupt is then
> unmasked.
> 
> The hwmon attribute reports the cached level. The live status would
> disagree with the event that was handled. The cache store and that
> load use WRITE_ONCE() and READ_ONCE().
> 
> A later probe recreates non-sticky state from the level this driver
> saved for that parent while this module stays loaded. The record lives
> in this module and is updated in place, so remove does not allocate
> when a record of the same size already exists. A failed allocation
> drops a record whose size no longer matches, instead of leaving a stale
> probe-time snapshot. Nothing is attached to the parent device, so
> unloading this module cannot leave a callback in freed text. The
> notifier is registered on the parent's bus. This module is not loaded
> or removed on its own: the parent platform driver binds and unbinds
> it. Removing this module drops the record and leaves the level in the
> parent's item->cache, so the parent's next probe recreates the handled
> events. A parent unbind only marks that level stale. Remove clears it
> after the hotplug work has stopped, so a pulse during unbind cannot
> create another device. A failed parent probe clears the level and drops
> the record before that item memory is freed. A later probe of that
> parent starts clear.

This changelog needs some work. I suspect using LLM output directly might 
be causing the wall of text effect.

--
 i.

> No in-tree platform data sets non_sticky. The drivers that do follow
> in a later series.
> 
> Signed-off-by: Vadim Pasternak <vadimp@nvidia.com>
> Reviewed-by: Felix Radensky <fradensky@nvidia.com>
> ---
> Comments received from Sashiko, reviewed and decided not to be handled:
> 
> - [Medium] About 600 lines of saved state and bus notifiers have no
>   in-tree user. The parent drivers could keep the level themselves.
>   The level comes from this driver's event and status sample, which
>   the parent drivers do not handle. The notifier stays in this child
>   so a parent unbind needs no callback in each parent driver.
> - [Medium] mlxreg_hotplug_exit() leaves the valid bit set in
>   item->cache, so a later probe can recreate devices from that level.
>   This module is not loaded or removed on its own. The parent platform
>   driver binds and unbinds it, and this module cannot see an unbind
>   while it is unloaded.
> - [Medium] A hotplug-only remove, then a parent rebind, keeps the
>   non-sticky cache. Unbind drops the record and has no items left
>   to clear.
>   This driver is not reloaded apart from its parent. A hotplug-only
>   remove keeps that level on purpose. The cache is cleared only when
>   remove runs while the parent is already going away.
> - [Low] The changelog restates the register sequence and does not say
>   why the level outlives this binding, or where a written 1 is defined
>   to leave an event bit unchanged.
>   The sequence is the selective-acknowledge contract. Later paragraphs
>   say why the level is kept. The written-1 rule is in this message and
>   in mlxreg_hotplug_non_sticky_sample().
> - [Low] Bit 31 of item->cache is not described on the platform-data
>   field.
>   Bit 31 is private to this driver. It is described next to
>   MLXREG_HOTPLUG_CACHE_VALID, not on struct mlxreg_core_item.
> - [Medium] dying_add_locked() drops the unbind mark if the allocation
>   fails. That mark is also allocated for every device on the bus.
>   The notifier cannot fail the unbind, so the mark is best-effort.
>   An existing record is still marked parent_gone. Every device on
>   the bus is reported so this child can see the parent unbind.
> - [Low] No in-tree platform data sets non_sticky, so the new path
>   cannot be exercised at this commit.
>   This commit is only the shared infrastructure. The drivers that
>   set non_sticky follow in a later series.
> - [Medium] A first probe does not read the status register when the
>   event register is empty, so units present at probe stay absent
>   until they toggle.
>   Non-sticky signals are power-good and health events, not presence
>   or absence. No kernel driver is bound to them. A udev rule starts
>   the userspace service. An empty event is not a presence scan, so
>   probe does not read idle status.
> - [Medium] The acknowledge writes 1 in unsampled event bits. Nothing
>   else in the driver shows that a written 1 leaves the bit unchanged.
>   Other acknowledges write 0 to clear every bit. This path writes 1
>   so a bit that latched after the sample stays set. The rule is in
>   this message and in the sample helper.
> - [Medium] Reprobe recreates devices from the saved level. A change
>   while the driver is unbound is applied only if an event stayed
>   latched.
>   This module is not reloaded independently of its parent. Remove
>   does not acknowledge a non-sticky event, because that drops the
>   status level. The parent's next probe uses the last acted-on level,
>   then handles an event that stayed latched.
> - [Low, pre-existing] mlxreg_hotplug_work_helper() leaves the group
>   masked when a register access fails before the unmask write.
>   The sticky path already skips unmask on an earlier failure. A later
>   pass, including the forced not_asserted run, calls the helper again.
> - [High, pre-existing] mlxreg_hotplug_device_destroy() does not clear
>   hpdev.pdev after platform_device_unregister().
>   This was already true, and device destroy is unchanged. The default
>   action path already clears its own pointers.
> ---
>  drivers/platform/mellanox/mlxreg-hotplug.c | 965 ++++++++++++++++++++-
>  include/linux/platform_data/mlxreg.h       |   8 +
>  2 files changed, 940 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/platform/mellanox/mlxreg-hotplug.c b/drivers/platform/mellanox/mlxreg-hotplug.c
> index 79a9d38440a4..7640cf417c25 100644
> --- a/drivers/platform/mellanox/mlxreg-hotplug.c
> +++ b/drivers/platform/mellanox/mlxreg-hotplug.c
> @@ -3,6 +3,7 @@
>   * Mellanox hotplug driver
>   *
>   * Copyright (C) 2016-2020 Mellanox Technologies
> + * Copyright (C) 2026 Nvidia Technologies Ltd.
>   */
>  
>  #include <linux/bitops.h>
> @@ -11,10 +12,14 @@
>  #include <linux/hwmon-sysfs.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
> +#include <linux/list.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/platform_data/mlxreg.h>
>  #include <linux/platform_device.h>
> +#include <linux/slab.h>
>  #include <linux/spinlock.h>
> +#include <linux/string.h>
>  #include <linux/string_helpers.h>
>  #include <linux/regmap.h>
>  #include <linux/workqueue.h>
> @@ -29,6 +34,12 @@
>  
>  #define MLXREG_HOTPLUG_ATTRS_MAX	128
>  #define MLXREG_HOTPLUG_NOT_ASSERT	3
> +/* Follow-up passes while the aggregation interrupt stays masked. */
> +#define MLXREG_HOTPLUG_RERUN_MAX	8
> +/* Latched event, then one read for a bit that latched after acknowledge. */
> +#define MLXREG_HOTPLUG_SAMPLE_PASSES	2
> +/* item->cache bit 31: this driver wrote the non-sticky level. */
> +#define MLXREG_HOTPLUG_CACHE_VALID	BIT(31)
>  
>  /**
>   * struct mlxreg_hotplug_priv_data - platform private data:
> @@ -47,6 +58,13 @@
>   * @cell: location of top aggregation interrupt register;
>   * @mask: top aggregation interrupt common mask;
>   * @aggr_cache: last value of aggregation register status;
> + * @non_sticky_rerun: schedule another pass over non-sticky groups. A pulse
> + *		      can latch while create or destroy sleeps, after the
> + *		      event register was acknowledged;
> + * @non_sticky_runs: follow-up passes since the aggregation interrupt was
> + *		     last unmasked;
> + * @non_sticky_idle_acks: acknowledged samples that did not change the level.
> + *			  Only the first one requests a follow-up;
>   * @after_probe: flag indication probing completion;
>   * @not_asserted: number of entries in workqueue with no signal assertion;
>   */
> @@ -67,10 +85,57 @@ struct mlxreg_hotplug_priv_data {
>  	u32 cell;
>  	u32 mask;
>  	u32 aggr_cache;
> +	bool non_sticky_rerun;
> +	u8 non_sticky_runs;
> +	u8 non_sticky_idle_acks;
>  	bool after_probe;
>  	u8 not_asserted;
>  };
>  
> +/*
> + * Non-sticky level remembered across unbind of this driver. The record
> + * is owned by this module: the parent device does not hold a callback
> + * into it. One record per parent and hotplug device is updated in
> + * place. The notifier follows the parent's bus. A parent unbind is only
> + * marked here. Remove clears the level after the hotplug work has
> + * stopped. A failed parent probe clears the level and drops the record
> + * before that item memory is freed. Removing this module drops the
> + * record and leaves the level in the parent's item->cache, so the next
> + * probe recreates devices that are still present.
> + */
> +#define MLXREG_HOTPLUG_NAME_LEN		64
> +
> +struct mlxreg_hotplug_saved_item {
> +	u32 cache;
> +	u8 valid;
> +};
> +
> +struct mlxreg_hotplug_saved {
> +	struct list_head node;
> +	struct device *parent;
> +	struct mlxreg_core_item *items;
> +	char name[MLXREG_HOTPLUG_NAME_LEN];
> +	bool parent_gone;
> +	int count;
> +	struct mlxreg_hotplug_saved_item item[] __counted_by(count);
> +};
> +
> +struct mlxreg_hotplug_saved_watch {
> +	struct list_head node;
> +	const struct bus_type *bus;
> +	struct notifier_block nb;
> +};
> +
> +struct mlxreg_hotplug_dying {
> +	struct list_head node;
> +	struct device *parent;
> +};
> +
> +static LIST_HEAD(mlxreg_hotplug_saved_list);
> +static LIST_HEAD(mlxreg_hotplug_saved_watches);
> +static LIST_HEAD(mlxreg_hotplug_dying_list);
> +static DEFINE_MUTEX(mlxreg_hotplug_saved_lock);
> +
>  /* Environment variables array for udev. */
>  static char *mlxreg_hotplug_udev_envp[] = { NULL, NULL };
>  
> @@ -201,6 +266,70 @@ mlxreg_hotplug_device_destroy(struct mlxreg_hotplug_priv_data *priv,
>  	}
>  }
>  
> +/* Health groups keep their own helper and are not non-sticky. */
> +static bool mlxreg_hotplug_is_non_sticky(const struct mlxreg_core_item *item)
> +{
> +	return item->non_sticky && !item->health;
> +}
> +
> +/* True when any group uses the non-sticky sampler. */
> +static bool mlxreg_hotplug_has_non_sticky(struct mlxreg_hotplug_priv_data *priv)
> +{
> +	struct mlxreg_core_hotplug_platform_data *pdata;
> +	int i;
> +
> +	pdata = dev_get_platdata(&priv->pdev->dev);
> +	if (!pdata)
> +		return false;
> +
> +	for (i = 0; i < pdata->count; i++) {
> +		if (mlxreg_hotplug_is_non_sticky(&pdata->items[i]))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/* Status is one byte. Bit 31 is only a marker that this driver wrote it. */
> +static u32 mlxreg_hotplug_cache_level(const struct mlxreg_core_item *item)
> +{
> +	return READ_ONCE(item->cache) & 0xff;
> +}
> +
> +static bool mlxreg_hotplug_cache_is_valid(const struct mlxreg_core_item *item)
> +{
> +	return READ_ONCE(item->cache) & MLXREG_HOTPLUG_CACHE_VALID;
> +}
> +
> +static void mlxreg_hotplug_cache_reset(struct mlxreg_core_item *item)
> +{
> +	if (!mlxreg_hotplug_is_non_sticky(item))
> +		return;
> +
> +	if (item->inversed)
> +		WRITE_ONCE(item->cache, item->mask);
> +	else
> +		WRITE_ONCE(item->cache, 0);
> +}
> +
> +static void
> +mlxreg_hotplug_cache_reset_pdata(struct mlxreg_core_hotplug_platform_data *pdata)
> +{
> +	int i;
> +
> +	if (!pdata->items)
> +		return;
> +
> +	for (i = 0; i < pdata->count; i++)
> +		mlxreg_hotplug_cache_reset(&pdata->items[i]);
> +}
> +
> +static void mlxreg_hotplug_cache_commit(struct mlxreg_core_item *item,
> +					u32 level)
> +{
> +	WRITE_ONCE(item->cache, (level & 0xff) | MLXREG_HOTPLUG_CACHE_VALID);
> +}
> +
>  static ssize_t mlxreg_hotplug_attr_show(struct device *dev,
>  					struct device_attribute *attr,
>  					char *buf)
> @@ -218,9 +347,19 @@ static ssize_t mlxreg_hotplug_attr_show(struct device *dev,
>  	item = pdata->items + nr;
>  	data = item->data + index;
>  
> -	ret = regmap_read(priv->regmap, data->reg, &regval);
> -	if (ret)
> -		return ret;
> +	/*
> +	 * Non-sticky status returns to the previous level after the
> +	 * acknowledge, so the live register would disagree with the
> +	 * device the driver created or destroyed. Report the level
> +	 * recorded in item->cache.
> +	 */
> +	if (mlxreg_hotplug_is_non_sticky(item)) {
> +		regval = mlxreg_hotplug_cache_level(item);
> +	} else {
> +		ret = regmap_read(priv->regmap, data->reg, &regval);
> +		if (ret)
> +			return ret;
> +	}
>  
>  	if (item->health) {
>  		regval &= data->mask;
> @@ -337,6 +476,128 @@ static int mlxreg_hotplug_attr_init(struct mlxreg_hotplug_priv_data *priv)
>  	return 0;
>  }
>  
> +/*
> + * Sample a non-sticky group before create or destroy. Status returns to
> + * the previous level at acknowledge, so the event register selects the
> + * signals that fired and the status register selects create or destroy.
> + * *asserted receives the bits whose final level differs from the cache
> + * this call started with, and *regval that level.
> + */
> +static int
> +mlxreg_hotplug_non_sticky_sample(struct mlxreg_hotplug_priv_data *priv,
> +				 struct mlxreg_core_item *item,
> +				 unsigned long *asserted, u32 *regval)
> +{
> +	u32 orig, seen = 0, level = 0, event = 0, sample, again, more, ack;
> +	int ret = 0, pass;
> +
> +	orig = mlxreg_hotplug_cache_level(item);
> +
> +	/*
> +	 * The first pass is the latched event. The next is a bit that
> +	 * latched after that acknowledge. Each pass reads the event
> +	 * register again before acknowledging, while status still holds
> +	 * the new level. An empty read is not acknowledged.
> +	 *
> +	 * These signals are power-good and health events, not presence
> +	 * or absence. No kernel driver is bound to them; a udev rule
> +	 * starts the userspace service. An empty event is not a scan of
> +	 * units already present, so this pass does not read status then.
> +	 */
> +	for (pass = 0; pass < MLXREG_HOTPLUG_SAMPLE_PASSES; pass++) {
> +		ret = regmap_read(priv->regmap,
> +				  item->reg + MLXREG_HOTPLUG_EVENT_OFF,
> +				  &sample);
> +		if (ret)
> +			break;
> +
> +		event = sample & item->mask;
> +		if (!event)
> +			break;
> +
> +		ret = regmap_read(priv->regmap, item->reg, &sample);
> +		if (ret)
> +			break;
> +
> +		/* Status holds the level until acknowledge. */
> +		sample &= item->mask;
> +		ret = regmap_read(priv->regmap,
> +				  item->reg + MLXREG_HOTPLUG_EVENT_OFF,
> +				  &again);
> +		if (ret)
> +			break;
> +
> +		/*
> +		 * A bit that latched after the first event read is still
> +		 * set. Include it in this sample before the acknowledge.
> +		 */
> +		more = (again & item->mask) & ~event;
> +		if (more) {
> +			ret = regmap_read(priv->regmap, item->reg, &again);
> +			if (ret)
> +				break;
> +
> +			again &= item->mask;
> +			sample = (sample & ~more) | (again & more);
> +			event |= more;
> +		}
> +
> +		/*
> +		 * A written 0 clears that event bit. A written 1 leaves it
> +		 * unchanged, same as the sticky path clearing the whole
> +		 * register with 0. Unsampled bits in this mask are written
> +		 * as 1, so a bit that latches after the last read stays set.
> +		 * Bits outside the mask are written back as just read.
> +		 */
> +		ret = regmap_read(priv->regmap,
> +				  item->reg + MLXREG_HOTPLUG_EVENT_OFF, &ack);
> +		if (ret)
> +			break;
> +
> +		ack = (ack & ~item->mask) | (~event & item->mask);
> +		ret = regmap_write(priv->regmap,
> +				   item->reg + MLXREG_HOTPLUG_EVENT_OFF, ack);
> +		if (ret)
> +			break;
> +
> +		level = (level & ~event) | (sample & event);
> +		seen |= event;
> +	}
> +
> +	if (!seen) {
> +		*asserted = 0;
> +		*regval = 0;
> +		return ret;
> +	}
> +
> +	/*
> +	 * Act on the net change from the cache at entry, so a bit that
> +	 * changes and changes back is left alone. Record that level only
> +	 * after its acknowledge has succeeded. A later failed access keeps
> +	 * this sample: the event is already clear, and dropping the sample
> +	 * would skip create or destroy. A sample that was not acknowledged
> +	 * stays latched for the follow-up.
> +	 */
> +	*asserted = seen & (orig ^ level);
> +	*regval = (orig & ~seen) | (level & seen);
> +	mlxreg_hotplug_cache_commit(item, *regval);
> +	/*
> +	 * Create or destroy can sleep, and that path requests its own
> +	 * follow-up. A sample that does not change the level gets one
> +	 * follow-up, so a pulse after this acknowledge is not left
> +	 * latched with the aggregation interrupt masked. A bit that is
> +	 * still set on that follow-up does not request another pass.
> +	 */
> +	if (!*asserted && seen && priv->non_sticky_idle_acks < 1) {
> +		priv->non_sticky_idle_acks++;
> +		priv->non_sticky_rerun = true;
> +	}
> +	if (ret)
> +		dev_err(priv->dev,
> +			"Failed to sample non-sticky event after acknowledge\n");
> +	return 0;
> +}
> +
>  static void
>  mlxreg_hotplug_work_helper(struct mlxreg_hotplug_priv_data *priv,
>  			   struct mlxreg_core_item *item)
> @@ -352,15 +613,40 @@ mlxreg_hotplug_work_helper(struct mlxreg_hotplug_priv_data *priv,
>  	if (ret)
>  		goto out;
>  
> -	/* Read status. */
> -	ret = regmap_read(priv->regmap, item->reg, &regval);
> -	if (ret)
> -		goto out;
> +	/*
> +	 * Sticky status stays latched. Non-sticky status returns to the
> +	 * previous level at acknowledge, so the event register selects the
> +	 * signals that fired and the status register selects create or
> +	 * destroy. item->cache records that level.
> +	 */
> +	if (mlxreg_hotplug_is_non_sticky(item)) {
> +		ret = mlxreg_hotplug_non_sticky_sample(priv, item, &asserted,
> +						       &regval);
> +		if (ret)
> +			goto out;
> +	} else {
> +		ret = regmap_read(priv->regmap, item->reg, &regval);
> +		if (ret)
> +			goto out;
>  
> -	/* Set asserted bits and save last status. */
> -	regval &= item->mask;
> -	asserted = item->cache ^ regval;
> -	item->cache = regval;
> +		/* Set asserted bits and save last status. */
> +		regval &= item->mask;
> +		asserted = item->cache ^ regval;
> +		item->cache = regval;
> +	}
> +
> +	/*
> +	 * Create or destroy can sleep. A non-sticky pulse can latch
> +	 * during that sleep, and its aggregation bit can stay high, so
> +	 * ask for a pass over the non-sticky groups. An empty event
> +	 * there is not acknowledged. Sticky-only platforms do not ask:
> +	 * their reschedule still follows the aggregation register.
> +	 */
> +	if (asserted && (mlxreg_hotplug_is_non_sticky(item) ||
> +			 mlxreg_hotplug_has_non_sticky(priv))) {
> +		priv->non_sticky_idle_acks = 0;
> +		priv->non_sticky_rerun = true;
> +	}
>  	for_each_set_bit(bit, &asserted, 8) {
>  		int pos;
>  
> @@ -382,11 +668,18 @@ mlxreg_hotplug_work_helper(struct mlxreg_hotplug_priv_data *priv,
>  		}
>  	}
>  
> -	/* Acknowledge event. */
> -	ret = regmap_write(priv->regmap, item->reg + MLXREG_HOTPLUG_EVENT_OFF,
> -			   0);
> -	if (ret)
> -		goto out;
> +	/*
> +	 * Sticky status stays latched, so acknowledge after handling.
> +	 * A non-sticky group with a sampled event was acknowledged in
> +	 * mlxreg_hotplug_non_sticky_sample(). Health groups are not
> +	 * non-sticky.
> +	 */
> +	if (!mlxreg_hotplug_is_non_sticky(item)) {
> +		ret = regmap_write(priv->regmap,
> +				   item->reg + MLXREG_HOTPLUG_EVENT_OFF, 0);
> +		if (ret)
> +			goto out;
> +	}
>  
>  	/* Unmask event. */
>  	ret = regmap_write(priv->regmap, item->reg + MLXREG_HOTPLUG_MASK_OFF,
> @@ -437,6 +730,8 @@ mlxreg_hotplug_health_work_helper(struct mlxreg_hotplug_priv_data *priv,
>  				 */
>  				mlxreg_hotplug_device_create(priv, data, item->kind);
>  				data->attached = true;
> +				if (mlxreg_hotplug_has_non_sticky(priv))
> +					priv->non_sticky_rerun = true;
>  			}
>  		} else {
>  			if (data->attached) {
> @@ -447,6 +742,8 @@ mlxreg_hotplug_health_work_helper(struct mlxreg_hotplug_priv_data *priv,
>  				 */
>  				mlxreg_hotplug_device_destroy(priv, data, item->kind);
>  				data->attached = false;
> +				if (mlxreg_hotplug_has_non_sticky(priv))
> +					priv->non_sticky_rerun = true;
>  				data->health_cntr = 0;
>  			}
>  		}
> @@ -504,12 +801,35 @@ static void mlxreg_hotplug_work_handler(struct work_struct *work)
>  	struct mlxreg_core_item *item;
>  	u32 regval, aggr_asserted;
>  	unsigned long flags;
> -	int i, ret;
> +	bool rerun, followup_capped = false;
> +	int i, ret = 0;
>  
>  	priv = container_of(work, struct mlxreg_hotplug_priv_data,
>  			    dwork_irq.work);
>  	pdata = dev_get_platdata(&priv->pdev->dev);
>  	item = pdata->items;
> +	rerun = priv->non_sticky_rerun;
> +	priv->non_sticky_rerun = false;
> +	if (!rerun) {
> +		priv->non_sticky_runs = 0;
> +		priv->non_sticky_idle_acks = 0;
> +	} else if (priv->non_sticky_runs >= MLXREG_HOTPLUG_RERUN_MAX) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "Non-sticky follow-up stopped after %d passes\n",
> +				     MLXREG_HOTPLUG_RERUN_MAX);
> +		/*
> +		 * Drop only the extra non-sticky visit. Still read the
> +		 * aggregation register and handle sticky and health
> +		 * groups. A platform with no non-sticky item never asks
> +		 * for this follow-up.
> +		 */
> +		rerun = false;
> +		followup_capped = true;
> +		priv->non_sticky_runs = 0;
> +		priv->non_sticky_idle_acks = 0;
> +	} else {
> +		priv->non_sticky_runs++;
> +	}
>  
>  	/* Mask aggregation event. */
>  	ret = regmap_write(priv->regmap, pdata->cell +
> @@ -535,12 +855,19 @@ static void mlxreg_hotplug_work_handler(struct work_struct *work)
>  		priv->not_asserted = 0;
>  		aggr_asserted = pdata->mask;
>  	}
> -	if (!aggr_asserted)
> +	/*
> +	 * rerun visits non-sticky groups even when the aggregation bit
> +	 * did not change. That bit can stay high across the early
> +	 * acknowledge and the pulse that latches during create or
> +	 * destroy, so a compare against aggr_cache would skip them.
> +	 */
> +	if (!aggr_asserted && !rerun)
>  		goto unmask_event;
>  
>  	/* Handle topology and health configuration changes. */
>  	for (i = 0; i < pdata->count; i++, item++) {
> -		if (aggr_asserted & item->aggr_mask) {
> +		if ((aggr_asserted & item->aggr_mask) ||
> +		    (rerun && mlxreg_hotplug_is_non_sticky(item))) {
>  			if (item->health)
>  				mlxreg_hotplug_health_work_helper(priv, item);
>  			else
> @@ -548,6 +875,17 @@ static void mlxreg_hotplug_work_handler(struct work_struct *work)
>  		}
>  	}
>  
> +	/*
> +	 * The cap ended the extra non-sticky visits. An aggregation
> +	 * change still reschedules, as it did before that follow-up.
> +	 * The follow-up found no new non-sticky work and no aggregation
> +	 * change. Unmask instead of requeueing.
> +	 */
> +	if (followup_capped)
> +		priv->non_sticky_rerun = false;
> +	if (!aggr_asserted && !priv->non_sticky_rerun)
> +		goto unmask_event;
> +
>  	spin_lock_irqsave(&priv->lock, flags);
>  
>  	/*
> @@ -567,6 +905,8 @@ static void mlxreg_hotplug_work_handler(struct work_struct *work)
>  	return;
>  
>  unmask_event:
> +	priv->non_sticky_runs = 0;
> +	priv->non_sticky_idle_acks = 0;
>  	priv->not_asserted++;
>  	/* Unmask aggregation event (no need acknowledge). */
>  	ret = regmap_write(priv->regmap, pdata->cell +
> @@ -577,23 +917,507 @@ static void mlxreg_hotplug_work_handler(struct work_struct *work)
>  		dev_err(priv->dev, "Failed to complete workqueue.\n");
>  }
>  
> +/* Find this parent's saved record. Caller holds the saved lock. */
> +static struct mlxreg_hotplug_saved *
> +mlxreg_hotplug_saved_find_locked(struct device *parent, const char *name)
> +{
> +	struct mlxreg_hotplug_saved *saved;
> +
> +	list_for_each_entry(saved, &mlxreg_hotplug_saved_list, node) {
> +		if (saved->parent == parent && !strcmp(saved->name, name))
> +			return saved;
> +	}
> +
> +	return NULL;
> +}
> +
> +static void mlxreg_hotplug_saved_drop_locked(struct mlxreg_hotplug_saved *saved)
> +{
> +	list_del(&saved->node);
> +	kfree(saved);
> +}
> +
> +/* Copy the non-sticky level from item->cache into the record. */
> +static void
> +mlxreg_hotplug_saved_fill(struct mlxreg_hotplug_saved *saved,
> +			  struct mlxreg_core_hotplug_platform_data *pdata)
> +{
> +	struct mlxreg_core_item *item = pdata->items;
> +	int i;
> +
> +	for (i = 0; i < pdata->count; i++, item++) {
> +		if (!mlxreg_hotplug_is_non_sticky(item)) {
> +			saved->item[i].valid = 0;
> +			continue;
> +		}
> +
> +		saved->item[i].cache = mlxreg_hotplug_cache_level(item);
> +		saved->item[i].valid = 1;
> +	}
> +}
> +
> +/*
> + * Copy a saved level of the same size. NULL if there is none.
> + * ERR_PTR(-ENOMEM) if the copy cannot be allocated.
> + */
> +static struct mlxreg_hotplug_saved_item *
> +mlxreg_hotplug_saved_read(struct device *parent, const char *name, int count)
> +{
> +	struct mlxreg_hotplug_saved *saved;
> +	struct mlxreg_hotplug_saved_item *copy = NULL;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	saved = mlxreg_hotplug_saved_find_locked(parent, name);
> +	/* A parent unbind left this record only so remove can see it. */
> +	if (saved && saved->parent_gone)
> +		saved = NULL;
> +	if (saved && saved->count == count) {
> +		copy = kmemdup(saved->item, array_size(count, sizeof(*copy)),
> +			       GFP_KERNEL);
> +		if (!copy)
> +			copy = ERR_PTR(-ENOMEM);
> +	}
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +	return copy;
> +}
> +
> +/* True when this parent is unbinding. Caller holds the saved lock. */
> +static bool mlxreg_hotplug_dying_has_locked(struct device *parent)
> +{
> +	struct mlxreg_hotplug_dying *dying;
> +
> +	lockdep_assert_held(&mlxreg_hotplug_saved_lock);
> +	list_for_each_entry(dying, &mlxreg_hotplug_dying_list, node)
> +		if (dying->parent == parent)
> +			return true;
> +	return false;
> +}
> +
> +/* Remember a parent that is unbinding. Caller holds the saved lock. */
> +static void mlxreg_hotplug_dying_add_locked(struct device *parent)
> +{
> +	struct mlxreg_hotplug_dying *dying;
> +
> +	lockdep_assert_held(&mlxreg_hotplug_saved_lock);
> +	if (mlxreg_hotplug_dying_has_locked(parent))
> +		return;
> +
> +	dying = kzalloc_obj(*dying);
> +	if (!dying)
> +		return;
> +
> +	dying->parent = parent;
> +	list_add(&dying->node, &mlxreg_hotplug_dying_list);
> +}
> +
> +/* Drop this parent's unbind mark. Caller holds the saved lock. */
> +static void mlxreg_hotplug_dying_del_locked(struct device *parent)
> +{
> +	struct mlxreg_hotplug_dying *dying, *tmp;
> +
> +	lockdep_assert_held(&mlxreg_hotplug_saved_lock);
> +	list_for_each_entry_safe(dying, tmp, &mlxreg_hotplug_dying_list, node) {
> +		if (dying->parent != parent)
> +			continue;
> +
> +		list_del(&dying->node);
> +		kfree(dying);
> +	}
> +}
> +
> +/* Drop every unbind mark. Caller holds the saved lock. */
> +static void mlxreg_hotplug_dying_free_locked(void)
> +{
> +	struct mlxreg_hotplug_dying *dying, *tmp;
> +
> +	lockdep_assert_held(&mlxreg_hotplug_saved_lock);
> +	list_for_each_entry_safe(dying, tmp, &mlxreg_hotplug_dying_list, node) {
> +		list_del(&dying->node);
> +		kfree(dying);
> +	}
> +}
> +
> +/*
> + * The item array is still the one stored with this record. Reset it once
> + * and forget the pointer. A later call must not write it: a failed probe
> + * frees a devres copy after this returns.
> + */
> +static void
> +mlxreg_hotplug_saved_reset_once_locked(struct mlxreg_hotplug_saved *saved)
> +{
> +	int i;
> +
> +	if (!saved->items)
> +		return;
> +
> +	for (i = 0; i < saved->count; i++)
> +		mlxreg_hotplug_cache_reset(&saved->items[i]);
> +	saved->items = NULL;
> +}
> +
> +/* Mark the parent. Do not write item->cache while the hotplug work runs. */
> +static void mlxreg_hotplug_saved_parent_mark(struct device *parent)
> +{
> +	struct mlxreg_hotplug_saved *saved;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	mlxreg_hotplug_dying_add_locked(parent);
> +	list_for_each_entry(saved, &mlxreg_hotplug_saved_list, node) {
> +		if (saved->parent != parent)
> +			continue;
> +
> +		saved->parent_gone = true;
> +		saved->items = NULL;
> +	}
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +}
> +
> +/*
> + * Probe has returned and the hotplug child is already gone. The items are
> + * still allocated until devres runs, so clear them now and drop the record.
> + */
> +static void mlxreg_hotplug_saved_parent_fail(struct device *parent)
> +{
> +	struct mlxreg_hotplug_saved *saved, *tmp;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	list_for_each_entry_safe(saved, tmp, &mlxreg_hotplug_saved_list, node) {
> +		if (saved->parent != parent)
> +			continue;
> +
> +		mlxreg_hotplug_saved_reset_once_locked(saved);
> +		mlxreg_hotplug_saved_drop_locked(saved);
> +	}
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +}
> +
> +/* The parent device is going away. Its items must not be written. */
> +static void mlxreg_hotplug_saved_parent_drop(struct device *parent)
> +{
> +	struct mlxreg_hotplug_saved *saved, *tmp;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	mlxreg_hotplug_dying_del_locked(parent);
> +	list_for_each_entry_safe(saved, tmp, &mlxreg_hotplug_saved_list, node) {
> +		if (saved->parent == parent)
> +			mlxreg_hotplug_saved_drop_locked(saved);
> +	}
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +}
> +
> +/* Bus notifier for unbind, failed probe, and device removal. */
> +static int mlxreg_hotplug_saved_notify(struct notifier_block *nb __always_unused,
> +				       unsigned long action, void *data)
> +{
> +	/*
> +	 * UNBIND_DRIVER runs while the hotplug interrupt is still live, so
> +	 * only mark the parent. Remove clears the level after cancelling
> +	 * the work. NOT_BOUND runs after that child is gone and before
> +	 * devres frees a copied item array. UNBOUND and REMOVED can run
> +	 * after that memory is gone, so only drop the record.
> +	 */
> +	if (action == BUS_NOTIFY_UNBIND_DRIVER)
> +		mlxreg_hotplug_saved_parent_mark(data);
> +	else if (action == BUS_NOTIFY_DRIVER_NOT_BOUND)
> +		mlxreg_hotplug_saved_parent_fail(data);
> +	else if (action == BUS_NOTIFY_UNBOUND_DRIVER ||
> +		 action == BUS_NOTIFY_REMOVED_DEVICE)
> +		mlxreg_hotplug_saved_parent_drop(data);
> +
> +	return NOTIFY_OK;
> +}
> +
> +/* True if this bus already has a notifier. Caller holds the saved lock. */
> +static bool mlxreg_hotplug_saved_watched(const struct bus_type *bus)
> +{
> +	struct mlxreg_hotplug_saved_watch *watch;
> +
> +	lockdep_assert_held(&mlxreg_hotplug_saved_lock);
> +	list_for_each_entry(watch, &mlxreg_hotplug_saved_watches, node)
> +		if (watch->bus == bus)
> +			return true;
> +	return false;
> +}
> +
> +/* Follow the parent's bus so a non-platform parent is dropped too. */
> +static int mlxreg_hotplug_saved_watch(struct device *parent)
> +{
> +	struct mlxreg_hotplug_saved_watch *watch;
> +	int err;
> +
> +	if (!parent->bus)
> +		return 0;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	if (mlxreg_hotplug_saved_watched(parent->bus)) {
> +		mutex_unlock(&mlxreg_hotplug_saved_lock);
> +		return 0;
> +	}
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +
> +	watch = kzalloc_obj(*watch);
> +	if (!watch)
> +		return -ENOMEM;
> +
> +	watch->bus = parent->bus;
> +	watch->nb.notifier_call = mlxreg_hotplug_saved_notify;
> +	err = bus_register_notifier(parent->bus, &watch->nb);
> +	if (err) {
> +		kfree(watch);
> +		return err;
> +	}
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	if (mlxreg_hotplug_saved_watched(parent->bus)) {
> +		mutex_unlock(&mlxreg_hotplug_saved_lock);
> +		bus_unregister_notifier(parent->bus, &watch->nb);
> +		kfree(watch);
> +		return 0;
> +	}
> +	list_add(&watch->node, &mlxreg_hotplug_saved_watches);
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +	return 0;
> +}
> +
> +/*
> + * Record the non-sticky level. An existing record of the same size is
> + * updated in place. Allocate only when there is no such record.
> + */
> +static int
> +mlxreg_hotplug_saved_store(struct device *parent, const char *name,
> +			   struct mlxreg_core_hotplug_platform_data *pdata)
> +{
> +	struct mlxreg_hotplug_saved *saved, *fresh = NULL;
> +	struct mlxreg_core_item *item;
> +	int i, nnon = 0, ret = 0;
> +
> +	if (!parent || !name || pdata->count <= 0)
> +		return 0;
> +
> +	item = pdata->items;
> +	for (i = 0; i < pdata->count; i++, item++)
> +		if (mlxreg_hotplug_is_non_sticky(item))
> +			nnon++;
> +
> +	if (nnon) {
> +		ret = mlxreg_hotplug_saved_watch(parent);
> +		if (ret)
> +			return ret;
> +		ret = 0;
> +	}
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	saved = mlxreg_hotplug_saved_find_locked(parent, name);
> +	/*
> +	 * A parent unbind can race this store. Keep that mark and put the
> +	 * initial level back. Do not publish the level the handler just
> +	 * wrote, and do not keep a pointer at the parent's items.
> +	 */
> +	if (mlxreg_hotplug_dying_has_locked(parent) ||
> +	    (saved && saved->parent_gone)) {
> +		mlxreg_hotplug_cache_reset_pdata(pdata);
> +		if (saved) {
> +			saved->parent_gone = true;
> +			saved->items = NULL;
> +			if (saved->count == pdata->count)
> +				mlxreg_hotplug_saved_fill(saved, pdata);
> +		}
> +		goto out;
> +	}
> +	if (!nnon) {
> +		if (saved)
> +			mlxreg_hotplug_saved_drop_locked(saved);
> +		goto out;
> +	}
> +	if (saved && saved->count == pdata->count) {
> +		saved->items = pdata->items;
> +		saved->parent_gone = false;
> +		mlxreg_hotplug_saved_fill(saved, pdata);
> +		goto out;
> +	}
> +
> +	fresh = kzalloc(struct_size(fresh, item, pdata->count), GFP_KERNEL);
> +	if (!fresh) {
> +		/* A different size would restore the wrong slots. Drop it. */
> +		if (saved)
> +			mlxreg_hotplug_saved_drop_locked(saved);
> +		ret = -ENOMEM;
> +		goto out;
> +	}
> +	if (strscpy(fresh->name, name) < 0) {
> +		kfree(fresh);
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +	fresh->parent = parent;
> +	fresh->items = pdata->items;
> +	fresh->count = pdata->count;
> +	mlxreg_hotplug_saved_fill(fresh, pdata);
> +	if (saved)
> +		mlxreg_hotplug_saved_drop_locked(saved);
> +	list_add(&fresh->node, &mlxreg_hotplug_saved_list);
> +out:
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +	return ret;
> +}
> +
> +/* Drop the pointer. The saved level stays in the record's own copy. */
> +static void mlxreg_hotplug_saved_forget_items(struct device *parent,
> +					      const char *name)
> +{
> +	struct mlxreg_hotplug_saved *saved;
> +
> +	if (!parent || !name)
> +		return;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	saved = mlxreg_hotplug_saved_find_locked(parent, name);
> +	if (saved)
> +		saved->items = NULL;
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +}
> +
> +/* True if the parent is unbinding or its saved record is stale. */
> +static bool
> +mlxreg_hotplug_saved_is_gone(struct device *parent, const char *name)
> +{
> +	struct mlxreg_hotplug_saved *saved;
> +	bool gone = false;
> +
> +	if (!parent || !name)
> +		return false;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	if (mlxreg_hotplug_dying_has_locked(parent))
> +		gone = true;
> +	saved = mlxreg_hotplug_saved_find_locked(parent, name);
> +	if (saved && saved->parent_gone)
> +		gone = true;
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +	return gone;
> +}
> +
> +/* Free this parent's saved record. */
> +static void
> +mlxreg_hotplug_saved_drop_one(struct device *parent, const char *name)
> +{
> +	struct mlxreg_hotplug_saved *saved;
> +
> +	if (!parent || !name)
> +		return;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	saved = mlxreg_hotplug_saved_find_locked(parent, name);
> +	if (saved)
> +		mlxreg_hotplug_saved_drop_locked(saved);
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +}
> +
> +/* Unregister the bus notifiers installed by this module. */
> +static void mlxreg_hotplug_saved_unwatch(void)
> +{
> +	struct mlxreg_hotplug_saved_watch *watch;
> +
> +	for (;;) {
> +		mutex_lock(&mlxreg_hotplug_saved_lock);
> +		if (list_empty(&mlxreg_hotplug_saved_watches)) {
> +			mutex_unlock(&mlxreg_hotplug_saved_lock);
> +			return;
> +		}
> +		watch = list_first_entry(&mlxreg_hotplug_saved_watches,
> +					 struct mlxreg_hotplug_saved_watch,
> +					 node);
> +		list_del(&watch->node);
> +		mutex_unlock(&mlxreg_hotplug_saved_lock);
> +		bus_unregister_notifier(watch->bus, &watch->nb);
> +		kfree(watch);
> +	}
> +}
> +
> +/* Free every saved record and unbind mark. */
> +static void mlxreg_hotplug_saved_free_all(void)
> +{
> +	struct mlxreg_hotplug_saved *saved, *tmp;
> +
> +	mutex_lock(&mlxreg_hotplug_saved_lock);
> +	list_for_each_entry_safe(saved, tmp, &mlxreg_hotplug_saved_list, node)
> +		mlxreg_hotplug_saved_drop_locked(saved);
> +	mlxreg_hotplug_dying_free_locked();
> +	mutex_unlock(&mlxreg_hotplug_saved_lock);
> +}
> +
> +/*
> + * Create devices for a non-sticky level restored onto item->cache.
> + * Slots that level says are absent were already destroyed. A pending
> + * event is applied by the handler after this returns.
> + */
> +static void
> +mlxreg_hotplug_non_sticky_sync(struct mlxreg_hotplug_priv_data *priv,
> +			       struct mlxreg_core_item *item)
> +{
> +	struct mlxreg_core_data *data;
> +	unsigned long mask = item->mask;
> +	u32 bit, cache = mlxreg_hotplug_cache_level(item);
> +
> +	for_each_set_bit(bit, &mask, 8) {
> +		bool present;
> +		int pos;
> +
> +		if (item->inversed)
> +			present = !(cache & BIT(bit));
> +		else
> +			present = cache & BIT(bit);
> +		if (!present)
> +			continue;
> +
> +		pos = mlxreg_hotplug_item_label_index_get(item->mask, bit);
> +		if (pos < 0)
> +			return;
> +
> +		data = item->data + pos;
> +		mlxreg_hotplug_device_create(priv, data, item->kind);
> +	}
> +}
> +
>  static int mlxreg_hotplug_set_irq(struct mlxreg_hotplug_priv_data *priv)
>  {
>  	struct mlxreg_core_hotplug_platform_data *pdata;
>  	struct mlxreg_core_item *item;
>  	struct mlxreg_core_data *data;
> +	struct mlxreg_hotplug_saved_item *saved_items = NULL;
> +	bool non_sticky, keep;
>  	u32 regval;
> -	int i, j, ret;
> +	int i, j, ret = 0;
>  
>  	pdata = dev_get_platdata(&priv->pdev->dev);
>  	item = pdata->items;
> +	if (priv->dev && pdata->count > 0) {
> +		saved_items = mlxreg_hotplug_saved_read(priv->dev,
> +							dev_name(&priv->pdev->dev),
> +							pdata->count);
> +		if (IS_ERR(saved_items)) {
> +			dev_err(priv->dev,
> +				"Failed to allocate non-sticky state.\n");
> +			saved_items = NULL;
> +		}
> +	}
>  
>  	for (i = 0; i < pdata->count; i++, item++) {
> -		/* Clear group presense event. */
> -		ret = regmap_write(priv->regmap, item->reg +
> -				   MLXREG_HOTPLUG_EVENT_OFF, 0);
> -		if (ret)
> -			goto out;
> +		non_sticky = mlxreg_hotplug_is_non_sticky(item);
> +		keep = non_sticky && saved_items && saved_items[i].valid;
> +
> +		/*
> +		 * Non-sticky status is valid only until acknowledge, so
> +		 * leave a pending event for the initial handler. Sticky
> +		 * events are cleared here.
> +		 */
> +		if (!non_sticky) {
> +			/* Clear group presence event. */
> +			ret = regmap_write(priv->regmap, item->reg +
> +					   MLXREG_HOTPLUG_EVENT_OFF, 0);
> +			if (ret)
> +				goto out;
> +		}
>  
>  		/*
>  		 * Verify if hardware configuration requires to disable
> @@ -614,9 +1438,32 @@ static int mlxreg_hotplug_set_irq(struct mlxreg_hotplug_priv_data *priv)
>  			}
>  		}
>  
> -		/* Set group initial status as mask and unmask group event. */
> -		if (item->inversed) {
> -			item->cache = item->mask;
> +		/*
> +		 * Inversed groups start from the mask. A level saved for
> +		 * this parent, or still in its item->cache after this
> +		 * module was removed, is kept and its devices are
> +		 * recreated. A parent unbind cleared that cache.
> +		 */
> +		if (keep) {
> +			mlxreg_hotplug_cache_commit(item, saved_items[i].cache);
> +		} else if (!(non_sticky &&
> +			     mlxreg_hotplug_cache_is_valid(item))) {
> +			if (item->inversed)
> +				WRITE_ONCE(item->cache, item->mask);
> +			else if (non_sticky)
> +				WRITE_ONCE(item->cache, 0);
> +		}
> +
> +		if (keep ||
> +		    (non_sticky && mlxreg_hotplug_cache_is_valid(item)))
> +			mlxreg_hotplug_non_sticky_sync(priv, item);
> +
> +		/*
> +		 * Unmask inversed and non-sticky groups. Driver remove
> +		 * masks every group, and a non-sticky group is otherwise
> +		 * unmasked only from the helper.
> +		 */
> +		if (item->inversed || non_sticky) {
>  			ret = regmap_write(priv->regmap, item->reg +
>  					   MLXREG_HOTPLUG_MASK_OFF,
>  					   item->mask);
> @@ -643,7 +1490,13 @@ static int mlxreg_hotplug_set_irq(struct mlxreg_hotplug_priv_data *priv)
>  	/* Invoke work handler for initializing hot plug devices setting. */
>  	mlxreg_hotplug_work_handler(&priv->dwork_irq.work);
>  
> +	/* Remember the level for a later probe while this module is loaded. */
> +	if (mlxreg_hotplug_saved_store(priv->dev, dev_name(&priv->pdev->dev),
> +				       pdata))
> +		dev_err(priv->dev, "Failed to save non-sticky state.\n");
> +
>   out:
> +	kfree(saved_items);
>  	if (ret)
>  		dev_err(priv->dev, "Failed to set interrupts.\n");
>  	enable_irq(priv->irq);
> @@ -655,13 +1508,37 @@ static void mlxreg_hotplug_unset_irq(struct mlxreg_hotplug_priv_data *priv)
>  	struct mlxreg_core_hotplug_platform_data *pdata;
>  	struct mlxreg_core_item *item;
>  	struct mlxreg_core_data *data;
> -	int count, i, j;
> +	int count, i, j, ret;
>  
>  	pdata = dev_get_platdata(&priv->pdev->dev);
>  	item = pdata->items;
>  	disable_irq(priv->irq);
>  	cancel_delayed_work_sync(&priv->dwork_irq);
>  
> +	/*
> +	 * Parent unbind, or a parent that never bound, must start clear.
> +	 * The handler can have run after the unbind mark and written the
> +	 * cache again. The work is cancelled now, so put the initial
> +	 * level back and drop the record. A hotplug-only remove keeps
> +	 * the level and drops the pointer at the parent's items.
> +	 */
> +	if (mlxreg_hotplug_saved_is_gone(priv->dev,
> +					 dev_name(&priv->pdev->dev)) ||
> +	    (priv->dev && !device_is_bound(priv->dev))) {
> +		for (i = 0; i < pdata->count; i++)
> +			mlxreg_hotplug_cache_reset(&item[i]);
> +		mlxreg_hotplug_saved_drop_one(priv->dev,
> +					      dev_name(&priv->pdev->dev));
> +	} else {
> +		ret = mlxreg_hotplug_saved_store(priv->dev,
> +						 dev_name(&priv->pdev->dev),
> +						 pdata);
> +		if (ret)
> +			dev_err(priv->dev, "Failed to save non-sticky state.\n");
> +		mlxreg_hotplug_saved_forget_items(priv->dev,
> +						  dev_name(&priv->pdev->dev));
> +	}
> +
>  	/* Mask low aggregation event, if defined. */
>  	if (pdata->cell_low)
>  		regmap_write(priv->regmap, pdata->cell_low +
> @@ -677,9 +1554,13 @@ static void mlxreg_hotplug_unset_irq(struct mlxreg_hotplug_priv_data *priv)
>  		/* Mask group presense event. */
>  		regmap_write(priv->regmap, data->reg + MLXREG_HOTPLUG_MASK_OFF,
>  			     0);
> -		/* Clear group presense event. */
> -		regmap_write(priv->regmap, data->reg +
> -			     MLXREG_HOTPLUG_EVENT_OFF, 0);
> +		/*
> +		 * Leave a pending non-sticky event latched. Acknowledging
> +		 * it drops the status level. Sticky events are cleared.
> +		 */
> +		if (!mlxreg_hotplug_is_non_sticky(item))
> +			regmap_write(priv->regmap, data->reg +
> +				     MLXREG_HOTPLUG_EVENT_OFF, 0);
>  
>  		/* Remove all the attached devices in group. */
>  		count = item->count;
> @@ -785,7 +1666,25 @@ static struct platform_driver mlxreg_hotplug_driver = {
>  	.remove = mlxreg_hotplug_remove,
>  };
>  
> -module_platform_driver(mlxreg_hotplug_driver);
> +static int __init mlxreg_hotplug_init(void)
> +{
> +	return platform_driver_register(&mlxreg_hotplug_driver);
> +}
> +
> +/*
> + * The parent platform driver binds and unbinds this device. This module
> + * is not loaded or removed on its own, so a level left in the parent's
> + * item->cache is for that parent's next probe.
> + */
> +static void __exit mlxreg_hotplug_exit(void)
> +{
> +	platform_driver_unregister(&mlxreg_hotplug_driver);
> +	mlxreg_hotplug_saved_unwatch();
> +	mlxreg_hotplug_saved_free_all();
> +}
> +
> +module_init(mlxreg_hotplug_init);
> +module_exit(mlxreg_hotplug_exit);
>  
>  MODULE_AUTHOR("Vadim Pasternak <vadimp@mellanox.com>");
>  MODULE_DESCRIPTION("Mellanox regmap hotplug platform driver");
> diff --git a/include/linux/platform_data/mlxreg.h b/include/linux/platform_data/mlxreg.h
> index 50b6be57da66..9a51147294a8 100644
> --- a/include/linux/platform_data/mlxreg.h
> +++ b/include/linux/platform_data/mlxreg.h
> @@ -167,6 +167,13 @@ struct mlxreg_core_data {
>   * @ind: element's index inside the group;
>   * @inversed: if 0: 0 for signal status is OK, if 1 - 1 is OK;
>   * @health: true if device has health indication, false in other case;
> + * @non_sticky: true if the status bit returns to its previous value after ack;
> + *		the event register latches which signals fired, and the status
> + *		register holds their level until acknowledge. These are
> + *		power-good and health events, not presence or absence. No
> + *		kernel driver is bound to them; a udev rule starts the
> + *		userspace service. Not used for ASIC health groups; those
> + *		keep the health helper;
>   */
>  struct mlxreg_core_item {
>  	struct mlxreg_core_data *data;
> @@ -180,6 +187,7 @@ struct mlxreg_core_item {
>  	u8 ind;
>  	u8 inversed;
>  	u8 health;
> +	u8 non_sticky;
>  };
>  
>  /**
> 
