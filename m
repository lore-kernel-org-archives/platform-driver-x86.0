Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026227;
	b=5sK1UaDfVQ65N5gNQf76EFZJE2zuuAHcVvv/pDFYHeiL3ghE3awWwLpGYmMJ0/jCgo1G
	 ru6Vb8ZqXOiFF5uoBIH0+YG5drb0IzVjpPnnptr4C91t7LiRgv6p5GaCPvQMNRDW97oQx
	 WwzXOdqUoxURUt05OJBXzpn1NSS+cCglmup0Jlk14Wqy32IPN7o7YoNuAikcleWN3vjCL
	 GDFhkupjRMG5KGpTFYe5QDL9Z0gv37yu8oGzjH5YF56RfsASno7cEIXurxvJcL/SkYstY
	 7yRjXrfUyWrPrINC7XfS29PGKnH3MA/HFiutyLDUc1UiW5oSCo/vtqURKIF1k6Vq4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XJyXaUPO53eoTTZ5e39NTExoScaWTK/g1IpbUsqX2Yg=;
	b=fIlb88kVEANNZd0w4X9UgF8pyKyeghoU/lpVY9akaOl6qdJqzp89HSEy28N6cfyncVje
	 K6HjgsYsERaA5JneOTDUU8JsikeIAdX7Tzykax/PEELHrVyIcM0cmoKHbb1+6BHjFSi+k
	 FkKCaQlEj5fjiJ6hf4DsD78dv7gV/tmQHjNrT0HsTrBKgj+g6yknx2XLDu5Z4GVPWZtu3
	 O/E9IQ4NI25bAMCdRyJBRMjeIM8A7wHCwEzHup/cctNhImWv6y6xyHFWVEoVz1hPUuxYh
	 PfGjfapE3EthEUhoH7ul3LX4kPYTwTCAt3siZD/veigZnXjtZoWPNbx8egHC9mIs1Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4vjAb5i;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A445606A31A;
	Fri, 11 Dec 2026 21:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4vjAb5i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797026226; x=1828562226;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XJyXaUPO53eoTTZ5e39NTExoScaWTK/g1IpbUsqX2Yg=;
  b=f4vjAb5ilixntxfJojOkTpfGUo+7jFvN/iyCYjgC7M11BRF0WFx6RNeZ
   ike6HWsuEYGoqa3nk/aTcv8WPvnA5kOB8SPjkGX7KXnh+bgQNHdIkixhV
   Tf9SsTQfLhTUBmCviJb92+olX9Z6RhuVi1cbAIyy5OMWXlNKskctaTXuc
   WlmYUFlPMhz6CMgLJG77kRNUReA39M+yEdjoVlMmf+BOl/A3BqRggvJra
   2h9BcDugVuuWMdOFdzWLAEYRvU4E739YfRXykBghLD3N1mh7k5FYXq46J
   T35MVHBOlcdbQQl8nSiynfWyBfZoKScjdmonPoBJC5Vk4sMNX7Kv40GwZ
   Q==;
X-CSE-ConnectionGUID: hegJ+EVpT+S68vJlrDsOzA==
X-CSE-MsgGUID: Rxg4bWLSSLCRY9thwIoiaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6062010"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6062010"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:57:06 -0800
X-CSE-ConnectionGUID: etvL2/rYTNqheS8eX9jcZQ==
X-CSE-MsgGUID: oeJWdaKzToy6/Dg/SD8Cwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15982077"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by orviesa007.jf.intel.com with ESMTP; 11 Dec 2026 13:57:06 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: lsanche@lyndeno.ca,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Subject: [PATCH] platform/x86: dell-pc: Add hidden choices for missing thermal modes
Date: Fri, 11 Dec 2026 13:56:53 -0800
Message-ID: <20261211215653.1341689-1-srinivas.pandruvada@linux.intel.com>
X-Mailer: git-send-email 2.55.0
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

The USTT firmware interface on some Dell systems supports only a subset
of thermal modes, for example only quiet and balanced. When dell-pc is
registered alongside another platform profile handler, such as the
Intel SoC power slider (low-power, balanced and performance), the legacy
platform_profile_choices only lists the choices common to all handlers.
In this example that is just "balanced", so power-profiles-daemon can't
switch to power-saver or performance.

Commit 44e94fece517 ("platform/x86/amd: pmf: Add 'quiet' to hidden
choices") solved the same problem for amd-pmf with asus-wmi by adding a
hidden choice. Do the same for dell-pc, mapping each hidden choice to
the closest supported USTT mode:

 - low-power is handled as quiet, if quiet is supported
 - balanced is handled as performance, if balanced is not supported but
   performance is
 - performance is handled as balanced, if performance is not supported
   but balanced is

Hidden choices are not listed in the dell-pc choices attribute, so the
firmware-supported modes are still the only advertised choices.

When a hidden choice is set, remember it and report it from
profile_get while the firmware remains in the mapped mode. Otherwise
the legacy platform_profile would read back "custom", because the
handlers report different profiles.

Tested on a system whose firmware supports only quiet and balanced,
with the Intel SoC power slider. With this change,
platform_profile_choices lists "low-power balanced performance" and
power-profiles-daemon can switch between all three profiles.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
 drivers/platform/x86/dell/dell-pc.c | 80 +++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/drivers/platform/x86/dell/dell-pc.c b/drivers/platform/x86/dell/dell-pc.c
index becdd9aaef29..ffa6127b2282 100644
--- a/drivers/platform/x86/dell/dell-pc.c
+++ b/drivers/platform/x86/dell/dell-pc.c
@@ -27,6 +27,13 @@
 static struct faux_device *dell_pc_fdev;
 static int supported_modes;
 
+/*
+ * Profile last requested through a hidden choice, or PLATFORM_PROFILE_LAST
+ * if the last request was for a choice the firmware supports directly.
+ * Protected by the platform_profile core's profile_lock.
+ */
+static enum platform_profile_option hidden_profile = PLATFORM_PROFILE_LAST;
+
 static const struct dmi_system_id dell_device_table[] __initconst = {
 	{
 		.ident = "Dell Inc.",
@@ -180,9 +187,58 @@ static int thermal_set_mode(enum thermal_mode_bits state)
 	return dell_send_request(&buffer, CLASS_INFO, SELECT_THERMAL_MANAGEMENT);
 }
 
+/*
+ * Map a hidden choice to the USTT mode that implements it, so that this
+ * driver can follow the other platform profile handlers (e.g. the SoC power
+ * slider) when the firmware lacks a matching mode:
+ *  - balanced is handled as performance if the firmware lacks balanced
+ *  - performance is handled as balanced if the firmware lacks performance
+ *  - low-power is handled as quiet
+ */
+static int thermal_hidden_profile_to_mode(enum platform_profile_option profile)
+{
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		return DELL_PERFORMANCE;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		return DELL_BALANCED;
+	case PLATFORM_PROFILE_LOW_POWER:
+		return DELL_QUIET;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static bool thermal_profile_is_hidden(enum platform_profile_option profile)
+{
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		return !(supported_modes & DELL_BALANCED) &&
+		       (supported_modes & DELL_PERFORMANCE);
+	case PLATFORM_PROFILE_PERFORMANCE:
+		return !(supported_modes & DELL_PERFORMANCE) &&
+		       (supported_modes & DELL_BALANCED);
+	case PLATFORM_PROFILE_LOW_POWER:
+		return supported_modes & DELL_QUIET;
+	default:
+		return false;
+	}
+}
+
 static int thermal_platform_profile_set(struct device *dev,
 					enum platform_profile_option profile)
 {
+	int ret;
+
+	if (thermal_profile_is_hidden(profile)) {
+		ret = thermal_set_mode(thermal_hidden_profile_to_mode(profile));
+		if (!ret)
+			hidden_profile = profile;
+		return ret;
+	}
+
+	hidden_profile = PLATFORM_PROFILE_LAST;
+
 	switch (profile) {
 	case PLATFORM_PROFILE_BALANCED:
 		return thermal_set_mode(DELL_BALANCED);
@@ -206,6 +262,16 @@ static int thermal_platform_profile_get(struct device *dev,
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * Report the hidden choice that was requested as long as the firmware
+	 * is still in the mode it was mapped to.
+	 */
+	if (hidden_profile != PLATFORM_PROFILE_LAST &&
+	    thermal_hidden_profile_to_mode(hidden_profile) == ret) {
+		*profile = hidden_profile;
+		return 0;
+	}
+
 	switch (ret) {
 	case DELL_BALANCED:
 		*profile = PLATFORM_PROFILE_BALANCED;
@@ -249,8 +315,22 @@ static int thermal_platform_profile_probe(void *drvdata, unsigned long *choices)
 	return 0;
 }
 
+static int thermal_platform_profile_hidden_choices(void *drvdata,
+						   unsigned long *choices)
+{
+	if (thermal_profile_is_hidden(PLATFORM_PROFILE_LOW_POWER))
+		__set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
+	if (thermal_profile_is_hidden(PLATFORM_PROFILE_BALANCED))
+		__set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	if (thermal_profile_is_hidden(PLATFORM_PROFILE_PERFORMANCE))
+		__set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
 static const struct platform_profile_ops dell_pc_platform_profile_ops = {
 	.probe = thermal_platform_profile_probe,
+	.hidden_choices = thermal_platform_profile_hidden_choices,
 	.profile_get = thermal_platform_profile_get,
 	.profile_set = thermal_platform_profile_set,
 };
-- 
2.56.0

