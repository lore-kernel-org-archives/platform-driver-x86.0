Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798729816;
	b=pKGb3OOLbnICfnFLKIez0BUgEoQZ1gc6GGxbjaZYGtmoq2dzytKdXn+2CGsX+qDYlvBR
	 BudiKLbdKoZDc3cYNxdDGdXG9a7Ubp+R0t6tOquXOVZXccnS+DzIHPJo8slucd7ITZ3NI
	 /DVU77wNQT4rD/XKKrW2kVDS7uNxtVt29nnpNFMQuJmiSqsNyoTao5wnumOsap/xIyjXE
	 fRWP1Ni2fN0DBGOj2P46wOr9Ykcb5K+ukUQ2mcF2L4gaMKSI6t8+oLFpVHOyrkSLXrnVB
	 9qlJFLLAJDFue/dYuqU1zqojsw97MJAr6GXn3kW8yPZGAzGoNjpjvYtB2Y4hRiw+l2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cporo8qAUhyVH3FL1xJCu1v3+NtDlc07Q4le8Ww2rVQ=;
	b=gcCijor6m/nq8h0VBqYE88jxu/zXmmok+Iv/ll0BZpVfHZxae/SoJqb7xqmHcEnCo11r
	 /4T8IcmUpenfTf+9XvOxLBfmKA7DozydDjxadVMChesWR+1DsgZAf6Dk8Pk10vPPFloyz
	 TdsgpHfMGW2lJk7kyA0rTElWgOf0+JHVUTE1i6RCWgPuTMiamL1jMpXNfn8FmV6yTgLi/
	 7Wm1TWKAICPIrCoharxLKemiOumCCYWNnwkm0YhSbFHPFoBCyqVlxeVeRVQDhw5nnl33z
	 npPl+QS00f1nmOW3qWcEjChDTYbK+29MpPuw9a5zid9TSW01ePEv/kdkcot6PJvGRWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foofa4Ax;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9F3606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 15:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foofa4Ax
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-58420540a1cso4773535b6e.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 07:10:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798729815; cv=none;
        d=google.com; s=arc-20260327;
        b=Rum2/uFCno04mL3FXlP9OKy3UqHR6v5XPkN1ug5v68mrIoTEJ+RTwiN/4ztFu565xU
         ZNwadG2m7+aYxX7CzXLCOqxYKR25zN0lrfVxfokpFNyMtE6P5q/N0U0xFKVOYm0hP04I
         9SSNXJH6cjHBl3I6tRRma+I5f3sAaMdkePdkhMXGLx08s7dZqhKwPBWuA7owV9sW424P
         EfgH9wTM7lFmnn1ZWdHEDy6CSbQT5rbL1YQe2cmNSW6U2wIz1ccnjH2yzYa5vd7GhFPV
         kUZQs1ONA6MjaneABqS/kjXxeQoNpE8rhbZ6W2vOtVB2YVWbKtHLuTy4HBhbf42qfy2Q
         UTNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=Cporo8qAUhyVH3FL1xJCu1v3+NtDlc07Q4le8Ww2rVQ=;
        fh=zuC40KGK2KrsAUAgbmL696xXtokfTzi5pdCFvWWSiwE=;
        b=i94RZ8lsie4Wwi9/pcb+qMmoB7dMiIuKOGWsz/zh0ND5IAHg3RTIgqYxOdRf8KGIjq
         KVRWxDVgChzdrloX0iwalYJ94CWJQpHPMNezKsAyMMEoVh3jcfCPs0g5625CZxp90D9Q
         jIfORSIMtNrEk79xpNZ43RL5YDGyVdm2mqN+eENeGwrlzJg7Cd3mGm6goUs3IppumQIg
         sbHgT3YVb9H3EU+e6vgHAjvlNOdL58XOQAeJE7PmwrR+fdc/FZC+LDM0Y4TPY9lgr4Yp
         xXVI4Xo/lMBXLO9yQpTgACUIOTNV0vP6Dkdxg8urRp5lutvlSKTubepw3cKPG3MdKX5A
         qaXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729815; x=1799334615; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cporo8qAUhyVH3FL1xJCu1v3+NtDlc07Q4le8Ww2rVQ=;
        b=foofa4Ax4JYZHa+jjfn/8nF+yo3MfCAZ04a4+f84KR620bNW21kG6s+OOhOLovYrYb
         sD7RHzEw8cprqAjm2y4g6uX+Kuw6901OU7G67brpHYD2b2JTjSt2KY3RDk27mkr4cz+j
         13B6jdzHjCS7XORE9UWCNOGFU5+hKNS8g12QxMsdj+MiI54sixN7V55rK7IPXY0S7DFJ
         aos3KTF4+PqGZajxevN3If4s7fd66BMKEG9GEe0GNizd/FaEedJUKUG0ibB609M27MDU
         P4H1I464Qi/zufsJ+xv0C8giPGwOFk7tUwvxrOzXOIGEhoUAtoGQmuCiaYfP4AcofO+E
         AezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729815; x=1799334615;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cporo8qAUhyVH3FL1xJCu1v3+NtDlc07Q4le8Ww2rVQ=;
        b=C01zSxdM84eUvt3fVmlFl/arMpFSz7/nUw6Y2Ky0eH0KcshHRTOSDO8T76ZIWVBQEU
         b2TBfc7NPUpwCKjIbkIAILHc1C52ksoRwO1nffGibTam6EMoze5yqceLN7PsT1NvPCYq
         28rLMW+afR4/eNW4ODRPugIDNwjYV1KYTgdmiwFQufNRje73YEaga6hhlcSx6+COAnEY
         IGanfQ9yd2Dn20ECEUd3MmNemBv76Cpw0jSrTBw7cNuSSmK+jApA2cjog0jsApAETNZq
         hJif5z4e4zV7NXKzlvlPruACMC31VyxjIFnmJCv6uvuflLZ6iZjr0BIFBRcSHWZ8TwG+
         a0MQ==
X-Forwarded-Encrypted: i=1; AL+hErGV6/SyvNUrM03up549jt78plS7UKzkyFi8S2f3o1iPbLV8eW8CGWZDoKpKOgTo9oR8QsLEULZ41MdGK5WoZckYA8C3@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Jflt/jIrjEP6P0k8kKKaOt4e0nnbRJnT4/SKcTj9MIUwojHQ
	hWVy1A5jaNJ+BgiSfWVWAOz7TaFHGWOFg3Pfzig57Zj/hpgbeZS5AmNVTjtx/bFFLr9n+5Sjpmr
	TiwilirkE54vAwiwRpx72FQBdvrh3CRE=
X-Gm-Gg: AZFdTZfeJW40JrH+HybstoW4u/F25TIVuLHPm6/uy3tDvQZ9iZx4CkoVNWoSaCZSgyQ
	SEVefso14/5XFCN2NjcP0rrxeXekKdgy+cfKGRwAEXwAR9G2J6c2tWy4SeSPV0GsFj/DiIpBu1v
	YmB8weLyg7r/D+PeKvlrs9Igqmav+511HYgvzcGz0Z7N8vAy1EMj1WFa5ZUglRy0mraB6zXQExo
	pK0oZh1dMRvSxcX9AkVR+4Kuzw6Y+NsO6uR0cAKJzu0FxFuryUoJBWagP3IrJLuOQ2+0wJxm17M
	yeZWlWOUl+fiEuHVTBPnPMetYFgSN6gTUp+hnEDjYIXcoi4Y6X5gl7jV/FgIfuf6jPTqltdGU6k
	hDaL2BS+Eltbu/EVH56hv38nua1XmaMmOAa+zLT5Yy3Grt4fkybgN7EIvOA==
X-Received: by 2002:a05:6808:1244:b0:595:46da:5a3e with SMTP id
 5614622812f47-59546da5b7amr9726241b6e.56.1798729814218; Thu, 31 Dec 2026
 07:10:14 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 07:10:13 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 07:09:52 -0800
In-Reply-To: <CABSrMeiweC7cX2zBoQTMnchR1yZvOKByoin8+s_fvLtRwGND2A@mail.gmail.com>
References: <CABSrMeiweC7cX2zBoQTMnchR1yZvOKByoin8+s_fvLtRwGND2A@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiatao Shen <qq2524715857@gmail.com>
Date: Thu, 31 Dec 2026 07:10:13 -0800
X-Gm-Features: Aa3M54p1zL-0x5pX_aHpSBueHewZPmF2peRKqR7weEREFJaKbuIf7OSgXcH82Qg
Message-ID: <CABSrMej9=VSp_USwqzLSPTHJdaKoBK6k_cnkB60Fkhd1NttTBw@mail.gmail.com>
Subject: [RFC PATCH 2/2] platform/x86: bitland-mifs-wmi: use EC/ACPI thermal
 profile backend on TM2107
To: qby140326@gmail.com, ilya.gladyshev@linux.dev, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com
Cc: matias.civadda2342001@gmail.com, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit da028623c2a7 ("platform/x86: bitland-mifs-wmi: Fix TM2107 profile
handling") fixed MIFS return_code_at_end parsing on the TIMI Redmi Book
Pro 14 2022 (TM2107), allowing WMI function 0x0800
(WMI_FN_SYSTEM_PER_MODE) to return 0x8000 instead of -EIO.

However, live power measurements and inspection of the official
RMARB4B0P1111 BIOS SMM modules and ACPI tables show that WMI 0x0800 does
not actually control runtime thermal/power limits on this firmware:
- In OemWMISmmCallback.efi, 0xFB00/0x0800 writes 0/1/2 to offset 0x24F
  of the UEFI Setup NVRAM variable (causing unnecessary SPI flash writes
  on every toggle), calls OemOdmSmmService[+0x60], ignores its return
  status, and unconditionally returns 0x8000.
- In OemODMSmmServiceDriver.efi (protocol GUID
  d6ca51d1-6e56-4359-9aca-663a247d39cd), +0x60 (and +0x68..+0x88) are
  stubbed to return EFI_UNSUPPORTED.
- Consequently, changing profiles via WMI leaves the real APU wattage
  unchanged and out of sync with Fn+K.

In DSDT and SSDT7 (XMCC2107), runtime thermal profiles are implemented
via EC RAM offset 0x7E (ERAM.STNM) and ACPI \_SB.PCI0.LPC0.EC0.HPTC():
- 2 = low-power   (HAC1 -> SDTP: STPL 15W, SPPT 20W, FPPT 35W)
- 1 = balanced    (HAC1 -> SDTP: STPL 35W, SPPT 50W, FPPT 60W)
- 3 = performance (HAC1 -> SDTP: STPL 48W, SPPT 54W, FPPT 65W)
Pressing Fn+K (_Q24 -> EV20(0x16)) reads \_SB.PCI0.LPC0.EC0.FUNR(0x16)
(STNM), cycles STNM (3 -> 2 -> 1 -> 3), writes STNM, calls HPTC(), and
emits WMI event 0x16 (WMI_EVENT_PERFORMANCE_PLAN_ALT).

Add a dedicated DMI entry for AMD Ryzen TM2107 variants above the
existing TM2107 entry (preserving existing behavior for non-RMARB4B0P
variants such as Intel RMAAD4B0P*), guarded by:
1. Exact DMI vendor/product/board match plus BIOS version prefix
   "RMARB4B0P";
2. acpi_has_method() checks for both FUNR and HPTC;
3. Probe-time consistency check verifying FUNR(0x16) == ec_read(0x7e) <= 3.
If the safety check fails, skip registering platform_profile rather than
writing to an unverified EC offset or wearing Setup NVRAM via WMI 0x0800.

Tested on TIMI Redmi Book Pro 14 2022 (Ryzen 7 6800H, TM2107, BIOS
RMARB4B0P1111):
- power-saver (STNM=2): ~11W APU, ~1.15 GHz CPU, 1209 MHz iGPU
- balanced    (STNM=1): 35W STPL / 60W boost, 2200 MHz iGPU
- performance (STNM=3): 44-53W APU, ~3.0 GHz CPU, 2200 MHz iGPU
- Fn+K cycles STNM and immediately synchronizes platform_profile,
  power-profiles-daemon, amd-pstate-epp, and KDE PowerDevil.

Fixes: da028623c2a7 ("platform/x86: bitland-mifs-wmi: Fix TM2107
profile handling")
Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 135 +++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c
b/drivers/platform/x86/bitland-mifs-wmi.c
index b6a66f3..cabf178 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -45,6 +45,10 @@
 #define BITLAND_MIFS_GUID	"B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B"
 #define BITLAND_EVENT_GUID	"46C93E13-EE9B-4262-8488-563BCA757FEF"

+#define TM2107_EC_STNM_REG	0x7e
+#define TM2107_ACPI_FUNR	"\\_SB.PCI0.LPC0.EC0.FUNR"
+#define TM2107_ACPI_HPTC	"\\_SB.PCI0.LPC0.EC0.HPTC"
+
 enum bitland_mifs_operation {
 	WMI_METHOD_GET	= 0xFA00,
 	WMI_METHOD_SET	= 0xFB00,
@@ -100,6 +104,7 @@ struct bitland_mifs_quirks {

 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool ec_acpi_profile;
 };

 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -127,6 +132,21 @@ static const struct bitland_mifs_quirks tm2107_quirks = {
 	.skip_ac_type_check = true,
 };

+static const struct bitland_profile_entry tm2107_amd_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   2 },
+	{ PLATFORM_PROFILE_BALANCED,    1 },
+	{ PLATFORM_PROFILE_BALANCED,    0, .no_set = true },
+	{ PLATFORM_PROFILE_PERFORMANCE, 3 },
+};
+
+static const struct bitland_mifs_quirks tm2107_amd_quirks = {
+	.profile_entries = tm2107_amd_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(tm2107_amd_profile_entries),
+	.return_code_at_end = true,
+	.skip_ac_type_check = true,
+	.ec_acpi_profile = true,
+};
+
 static const struct bitland_profile_entry tm2135_profile_entries[] = {
 	{ PLATFORM_PROFILE_LOW_POWER,		0x02 },
 	{ PLATFORM_PROFILE_BALANCED,		0x01 },
@@ -170,6 +190,15 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 };

 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TIMI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 14 2022"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "TM2107"),
+			DMI_MATCH(DMI_BIOS_VERSION, "RMARB4B0P"),
+		},
+		.driver_data = (void *)&tm2107_amd_quirks,
+	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TIMI"),
@@ -309,6 +338,7 @@ struct bitland_mifs_wmi_data {
 	bool has_gpu_mode;
 	bool has_kb_mode;
 	bool has_fan_boost;
+	bool use_ec_profile;
 };

 static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
@@ -378,6 +408,81 @@ static bool bitland_mifs_fn_supported(struct
bitland_mifs_wmi_data *data,
 	return bitland_mifs_wmi_call(data, &input, NULL) == 0;
 }

+static int tm2107_ec_funr_get(u8 *val)
+{
+	union acpi_object arg = {
+		.integer = {
+			.type = ACPI_TYPE_INTEGER,
+			.value = 0x16,
+		},
+	};
+	struct acpi_object_list args = {
+		.count = 1,
+		.pointer = &arg,
+	};
+	unsigned long long res;
+	acpi_status status;
+
+	status = acpi_evaluate_integer(NULL, TM2107_ACPI_FUNR, &args, &res);
+	if (ACPI_FAILURE(status) || res > U8_MAX)
+		return -EIO;
+
+	*val = (u8)res;
+	return 0;
+}
+
+static bool tm2107_ec_profile_supported(void)
+{
+	u8 funr_val, ec_val;
+
+	if (!acpi_has_method(NULL, TM2107_ACPI_FUNR) ||
+	    !acpi_has_method(NULL, TM2107_ACPI_HPTC))
+		return false;
+
+	if (tm2107_ec_funr_get(&funr_val))
+		return false;
+
+	if (ec_read(TM2107_EC_STNM_REG, &ec_val))
+		return false;
+
+	return funr_val == ec_val && ec_val <= 3;
+}
+
+static int tm2107_ec_profile_get(struct bitland_mifs_wmi_data *data, u8 *val)
+{
+	guard(mutex)(&data->lock);
+
+	return tm2107_ec_funr_get(val);
+}
+
+static int tm2107_ec_profile_set(struct bitland_mifs_wmi_data *data, u8 val)
+{
+	union acpi_object arg = {
+		.integer = {
+			.type = ACPI_TYPE_INTEGER,
+			.value = val,
+		},
+	};
+	struct acpi_object_list args = {
+		.count = 1,
+		.pointer = &arg,
+	};
+	acpi_status status;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = ec_write(TM2107_EC_STNM_REG, val);
+	if (ret)
+		return ret;
+
+	status = acpi_evaluate_object(NULL, TM2107_ACPI_HPTC, &args, NULL);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	return 0;
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -388,15 +493,23 @@ static int laptop_profile_get(struct device *dev,
 		.function = cpu_to_le16(WMI_FN_SYSTEM_PER_MODE),
 	};
 	struct bitland_mifs_output_head_rc result;
+	u8 mode_val;
 	size_t i;
 	int ret;

-	ret = bitland_mifs_wmi_call(data, &input, &result);
-	if (ret)
-		return ret;
+	if (data->use_ec_profile) {
+		ret = tm2107_ec_profile_get(data, &mode_val);
+		if (ret)
+			return ret;
+	} else {
+		ret = bitland_mifs_wmi_call(data, &input, &result);
+		if (ret)
+			return ret;
+		mode_val = result.data[0];
+	}

 	for (i = 0; i < quirks->num_profile_entries; i++) {
-		if (quirks->profile_entries[i].wmi_val == result.data[0]) {
+		if (quirks->profile_entries[i].wmi_val == mode_val) {
 			*profile = quirks->profile_entries[i].profile;
 			return 0;
 		}
@@ -473,6 +586,9 @@ static int bitland_profile_set(struct
bitland_mifs_wmi_data *data,
 	if (!entry)
 		return -EOPNOTSUPP;

+	if (data->use_ec_profile)
+		return tm2107_ec_profile_set(data, entry->wmi_val);
+
 	if (!entry->battery &&
 	    (profile == PLATFORM_PROFILE_PERFORMANCE ||
 	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE)) {
@@ -1065,8 +1181,17 @@ static int bitland_mifs_wmi_probe(struct
wmi_device *wdev, const void *context)
 	drv_data->has_fan_boost = drv_data->has_fan_speeds ||
 				  bitland_mifs_fn_supported(drv_data, WMI_FN_MAX_FAN_SWITCH);

+	if (drv_data->quirks->ec_acpi_profile) {
+		drv_data->use_ec_profile = tm2107_ec_profile_supported();
+		if (!drv_data->use_ec_profile)
+			dev_warn(&wdev->dev,
+				 "TM2107 EC/ACPI profile check failed, skipping\n");
+	}
+
 	/* Register platform profile only when supported by firmware */
-	if (bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE)) {
+	if (drv_data->use_ec_profile ||
+	    (!drv_data->quirks->ec_acpi_profile &&
+	     bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE))) {
 		drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME,
 								  drv_data,
 								  &laptop_profile_ops);
-- 
2.56.1.windows.1
