Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652020;
	b=GG2R79euwLQNgLMabw/W0jRaF05SnRYyfcTBFsJtN0/yfPdBbqyMH6K663aHgE/iUfFX
	 tVFPC02g9kX7piWiMvezvN6/jZMmEG0Nm3exU6hwdR3Nj4AkV9EAkGYeNzKyGwYFxUbNu
	 zCrnbHRtqXEbcsLpcINPZHbadF9hRteFaHT1lFa21v5EHoeONm/ISBAIKjroP4FyEKoYk
	 HSgL0jF+8+gRSGoEgdjCCjq14GN6gv7yaQE8+0PysRT9wvkHncF4aYcuiIPq9eFtGITNX
	 OQxqHFy22JHpKKHbxT06TKKaOtkn1wQkyove8Skfa2r6eJQ6bPjnvkgJHAHN+rT6t8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652020;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=CT16bS9tTWtox+wElW48TEGdvSkOno9Ph5rO0vVnQxk=;
	b=Lotbva6qFs4uDW7NCMENMIulE3TJc1hvDU7kwz0Fkx8LdyhGi2kpgf3PW1WBBBFABFNp
	 5rIIqATsxpmzsSXupcAqMvMN/JBMP+zF0d+7Ny6jckXZJcz4+pAr7PS6JY5et4eQSkB6t
	 xmijpnbPl5ijxmCi4LAs8Y8keTIEtOEcKExgwVdVL8JVwEVDpQGEiH8RYP44bb3yJP9aN
	 dOrztexKIHRg/GS+JYZWzVPWh4azLEVQMVZowJnbwxB70grCwrkeRW9TMUQ+MDvvPZ4EQ
	 44aZKX44Bzj827mI2KaYrQO2bqK046fxz7jK2YunyohMWqQqFNUjFo0729VhJ/5CVLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=S+5DovcF;
	arc=none smtp.remote-ip=57.103.91.4
Received: from outbound.ci.icloud.com (ci-2001a-snip4-1.eps.apple.com [57.103.91.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B49606A688
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B49606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=S+5DovcF
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 3840918002B5;
	Wed, 30 Dec 2026 17:33:37 +0000 (UTC)
X-ICL-RepId: 01a2c803-ba1c-75cd-9823-e972f7fb957c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798652018; x=1830188018; bh=CT16bS9tTWtox+wElW48TEGdvSkOno9Ph5rO0vVnQxk=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=S+5DovcFPsiCijdpfC7Bbdzk7Da/59rehomdfvxb3cygHn9wubvnrR5C2IbwupMdCsX2SaHkdjf13RIvbggKjLvW0aRFSSNLwd1rNk4XHT/lVo7x1BzgeHfhRBSR3fYhYF57r76ArteQ5RTERiZsOipekgXU71xOauH43/xNn9mYr7nhlJTTl/fywUgrOblzFbBoZkNonA6ICqpRifNLEb0zsD9cGEo6B85ZTCC03orimY/TQOLjcxFMrYQ1tzODIVYkJDC88mGTtpfMbZTYvJooFtDuMP/4iKB2W/k2WyJRd5j3OJsYxkUf7+P2AMdIMZSOMH5dRRY079tIb5lf4g==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 603981802EBF;
	Wed, 30 Dec 2026 17:33:34 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 7/7] platform/x86: hp-bioscfg: Propagate package attribute parsing errors
Date: Wed, 30 Dec 2026 23:03:01 +0530
Message-ID: <20261230173301.16686-8-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230173301.16686-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230173301.16686-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX1uN7LmZldwFH
 POz6gN7RUsxlouxVwTkFyaTgUclM18Z5KQIkie79ATVYnuMp6CHTyEE4u1Xz7Vo3yO/aXyqV5N/
 vSKLhsnOSXDAkREW/m1sSJqWnN5Z25SH7DY+bpoLaP23lBba6gKJjhS7Oe/ITgkVAKnmJYyKEqM
 vpYO5vyjzcc6A87NWaY5YFrXioA6k5whqtVqprjXWLz1DKQEj1frZZvHym094oOKaFRROETr56U
 vRKrdy2anLoZFUvUk8bl3xBElkcQZbgh7H3hU8ll1IL7hMc+LN1hyRuSJ2wyf4ldD1fKBZoTTDm
 WTOms/EEoCMOcvXuRJRKqHJQ230y/vqQJLjfxLdFyTRMj9PQ+0I+Zmnx6llgaE=
X-Proofpoint-ORIG-GUID: STm1unk8jWCFOAZTz3eKSlqn2hk39MyD
X-Proofpoint-GUID: STm1unk8jWCFOAZTz3eKSlqn2hk39MyD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX3dHU/23NP2cg
 Uc2LPU25mrwda76Dir4S/Pbz1QHEd6VIkak5YwPFTvNPR/hWGdFxNKLl/9Nf13aqxApr+Dh6vB1
 dyIGJsForlTte50cfeh1/35f4L+TetQ=
X-Authority-Info-Out: v=2.4 cv=B8osQ+tM c=1 sm=1 tr=0 ts=6b354071
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=eMOhbpYSLeWYnl47yvuz:22 a=SUtkaYZUAAAA:8 a=LEBIowgMyD0mlQSkG3cA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABg5ijasCFM9XL75lQ7ebiku81O4tHpFtFZJIQM0RE2FVhpd++Oe3QhTyC5kWzoZ
 uO8KXUuRIk4H6LcQdUKKOEa+egciXjJbIaCUQMuxF7t+jtOuKzisRE/wwUiqwtws+d/01h
 z7agLjAGPAvIEk+pS/xwoyE6l0nN8HY9SG662hBeg+PrEK/xN+begKhTcuQusBNC7vfC+F
 qrAoJ0FpLQCuy1DkuiSGi80rsyLr26F71v0uHFwPlzPVhpdbU7fhActOTA4pCH7fEoem6t
 4v3KkzH3u2ekvdxBOz0nSiS7LeNdiRMg2t1EvyIY+jh9oFHtnWV+SYoR/WrFL6kN1Iyvc8
 a2oiO5wljsScaqqcJzJFl728CrO75TBZQjhVTz4a2DxwddBAiV5eNed9/vT6PO7odBjvb+
 jkNnmoQTSanSuQcPDjyw1h6yS63mvuIjfAmLqoLWm2UHoGWhXIRrGBVZymtUWzqyhFLQ8b
 COs4Ai56pzMq0ThT1nn4/xX/FUrljZvgtGSaIw4rEUeZdThAPM3T0b8Kgdy3aVeFs3Yv22
 duVwCHv3xCmmeLdaqEE8N4fSLMmo/qJqRz97d8CZoDqn/lh8ASWZqJ5lVrwA719KIFwm5e
 Uz4l0r5VjW455AnUhrLsSi2nlzcY2ujacx0MyZTQFlg6q0Ld2pD/XyaMyj1WKYfmbyksLR
 YYp0vOS5IiHJXMJOmrYTTEINYp2wmpzFd8aB8XgZcwSPIW7VAtBq1BZ6pGXeC9e4K9b8H2
 cQ79vogDqOMzAk7ok3aYVuvvGuR/m+dlR2l5k0N7yuBn2MDh6DS9bHwXvtK3R7UYIYIp04
 /mT4+JWlMWCNSs5R

All five package data helpers discard the return value of their element
parsers. Parser failures (-EINVAL on truncated packages, -EIO on
unexpected element types, and the -ENOMEM returns added for string
conversion in enumeration and password parsing) were dropped and
partially parsed attributes were still registered in sysfs.

Check the parser return values in every package data helper. When
attribute population fails after kobject_init_and_add(), remove the
attribute kobject and clear its instance data so no partially populated
attribute stays in sysfs and the next attribute can reuse the instance
slot. Apply the same cleanup to the buffer attribute path, which already
propagated parser errors but left the kobject behind.

Propagate -ENOMEM from the remaining hp_convert_acpi_string() callers
in integer, string, ordered-list, password and prerequisite parsing
instead of treating allocation failures as malformed strings.

Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Fixes: e6c7b3e15559 ("platform/x86: hp-bioscfg: string-attributes")
Fixes: 4b2672ec71a3 ("platform/x86: hp-bioscfg: order-list-attributes")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 65 ++++++++++++++++++-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  9 ++-
 .../x86/hp/hp-bioscfg/int-attributes.c        | 13 +++-
 .../x86/hp/hp-bioscfg/order-list-attributes.c | 19 ++++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 13 ++--
 .../x86/hp/hp-bioscfg/string-attributes.c     | 13 ++--
 6 files changed, 110 insertions(+), 22 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index 3497ce1..a7dec46 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -563,8 +563,8 @@ char *hp_convert_acpi_string(const char *input, u32 input_len)
  * attribute package uses the same layout for these elements (see
  * struct common_data).
  *
- * Return: 0 on success, or -EINVAL if @obj is too small for the
- * declared PREREQUISITES_SIZE.
+ * Return: 0 on success, -EINVAL if @obj is too small for the declared
+ * PREREQUISITES_SIZE, or -ENOMEM if prerequisite conversion fails.
  */
 int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				    int *elem, int *eloc, u32 int_value,
@@ -621,8 +621,11 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 
 			prereq = hp_convert_acpi_string(obj[*elem + reqs].string.pointer,
 							obj[*elem + reqs].string.length);
-			if (IS_ERR(prereq))
+			if (IS_ERR(prereq)) {
+				if (PTR_ERR(prereq) == -ENOMEM)
+					return -ENOMEM;
 				continue;
+			}
 
 			strscpy(common->prerequisites[reqs], prereq);
 			kfree(prereq);
@@ -803,6 +806,54 @@ unlock_drv_mutex:
 	return ret;
 }
 
+static void hp_cleanup_attribute_kobj(enum hp_wmi_data_type attr_type,
+				      int instance_id,
+				      struct kobject *attr_name_kobj)
+{
+	switch (attr_type) {
+	case HPWMI_STRING_TYPE:
+		if (bioscfg_drv.string_data[instance_id].attr_name_kobj !=
+		    attr_name_kobj)
+			break;
+		memset(&bioscfg_drv.string_data[instance_id], 0,
+		       sizeof(bioscfg_drv.string_data[instance_id]));
+		break;
+	case HPWMI_INTEGER_TYPE:
+		if (bioscfg_drv.integer_data[instance_id].attr_name_kobj !=
+		    attr_name_kobj)
+			break;
+		memset(&bioscfg_drv.integer_data[instance_id], 0,
+		       sizeof(bioscfg_drv.integer_data[instance_id]));
+		break;
+	case HPWMI_ENUMERATION_TYPE:
+		if (bioscfg_drv.enumeration_data[instance_id].attr_name_kobj !=
+		    attr_name_kobj)
+			break;
+		memset(&bioscfg_drv.enumeration_data[instance_id], 0,
+		       sizeof(bioscfg_drv.enumeration_data[instance_id]));
+		break;
+	case HPWMI_ORDERED_LIST_TYPE:
+		if (bioscfg_drv.ordered_list_data[instance_id].attr_name_kobj !=
+		    attr_name_kobj)
+			break;
+		memset(&bioscfg_drv.ordered_list_data[instance_id], 0,
+		       sizeof(bioscfg_drv.ordered_list_data[instance_id]));
+		break;
+	case HPWMI_PASSWORD_TYPE:
+		if (bioscfg_drv.password_data[instance_id].attr_name_kobj !=
+		    attr_name_kobj)
+			break;
+		memset(&bioscfg_drv.password_data[instance_id], 0,
+		       sizeof(bioscfg_drv.password_data[instance_id]));
+		break;
+	default:
+		break;
+	}
+
+	kobject_del(attr_name_kobj);
+	kobject_put(attr_name_kobj);
+}
+
 static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 					  union acpi_object *obj,
 					  const char *guid, int min_elements,
@@ -923,6 +974,10 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 		break;
 	}
 
+	if (ret)
+		hp_cleanup_attribute_kobj(attr_type, instance_id,
+					  attr_name_kobj);
+
 pack_attr_exit:
 	kfree(str_value);
 	return ret;
@@ -1030,6 +1085,10 @@ static int hp_init_bios_buffer_attribute(enum hp_wmi_data_type attr_type,
 		break;
 	}
 
+	if (ret)
+		hp_cleanup_attribute_kobj(attr_type, instance_id,
+					  attr_name_kobj);
+
 buff_attr_exit:
 	kfree(str_value);
 	return ret;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index 5020af3..720a68d 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -285,12 +285,15 @@ int hp_populate_enumeration_package_data(union acpi_object *enum_obj,
 					 struct kobject *attr_name_kobj)
 {
 	struct enumeration_data *enum_data = &bioscfg_drv.enumeration_data[instance_id];
+	int ret;
 
 	enum_data->attr_name_kobj = attr_name_kobj;
+	ret = hp_populate_enumeration_elements_from_package(enum_obj,
+							    enum_obj_count,
+							    instance_id);
+	if (ret)
+		return ret;
 
-	hp_populate_enumeration_elements_from_package(enum_obj,
-						      enum_obj_count,
-						      instance_id);
 	hp_update_attribute_permissions(enum_data->common.is_readonly,
 					&enumeration_current_val);
 	/*
diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index b95376a..a96cffb 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
@@ -161,7 +161,10 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 				str_value = hp_convert_acpi_string(integer_obj[elem].string.pointer,
 								   integer_obj[elem].string.length);
 				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
+					if (ret == -ENOMEM)
+						return ret;
 					continue;
 				}
 			}
@@ -240,11 +243,15 @@ int hp_populate_integer_package_data(union acpi_object *integer_obj,
 				     struct kobject *attr_name_kobj)
 {
 	struct integer_data *integer_data = &bioscfg_drv.integer_data[instance_id];
+	int ret;
 
 	integer_data->attr_name_kobj = attr_name_kobj;
-	hp_populate_integer_elements_from_package(integer_obj,
-						  integer_obj_count,
-						  instance_id);
+	ret = hp_populate_integer_elements_from_package(integer_obj,
+							integer_obj_count,
+							instance_id);
+	if (ret)
+		return ret;
+
 	hp_update_attribute_permissions(integer_data->common.is_readonly,
 					&integer_current_val);
 	hp_friendly_user_name_update(integer_data->common.path,
diff --git a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
index f855f2f..f8d46a2 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
@@ -133,7 +133,7 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 							  int instance_id)
 {
 	char *str_value = NULL;
-	int ret;
+	int ret = 0;
 	u32 int_value = 0;
 	int elem;
 	int olist_elem;
@@ -154,7 +154,10 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 				str_value = hp_convert_acpi_string(order_obj[elem].string.pointer,
 								   order_obj[elem].string.length);
 				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
+					if (ret == -ENOMEM)
+						return ret;
 					continue;
 				}
 			}
@@ -222,8 +225,11 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 			tmpstr = hp_convert_acpi_string(order_obj[elem].string.pointer,
 							order_obj[elem].string.length);
 			if (IS_ERR(tmpstr)) {
+				ret = PTR_ERR(tmpstr);
 				tmpstr = NULL;
 				ordered_list_data->elements_size = 0;
+				if (ret != -ENOMEM)
+					ret = 0;
 				goto exit_list;
 			}
 			if (!tmpstr[0]) {
@@ -256,7 +262,7 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 exit_list:
 	kfree(tmpstr);
 	kfree(str_value);
-	return 0;
+	return ret;
 }
 
 /**
@@ -273,12 +279,15 @@ int hp_populate_ordered_list_package_data(union acpi_object *order_obj, int orde
 					  struct kobject *attr_name_kobj)
 {
 	struct ordered_list_data *ordered_list_data = &bioscfg_drv.ordered_list_data[instance_id];
+	int ret;
 
 	ordered_list_data->attr_name_kobj = attr_name_kobj;
+	ret = hp_populate_ordered_list_elements_from_package(order_obj,
+							     order_obj_count,
+							     instance_id);
+	if (ret)
+		return ret;
 
-	hp_populate_ordered_list_elements_from_package(order_obj,
-						       order_obj_count,
-						       instance_id);
 	hp_update_attribute_permissions(ordered_list_data->common.is_readonly,
 					&ordered_list_current_val);
 	hp_friendly_user_name_update(ordered_list_data->common.path,
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 89c7ac3..4ae6578 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -250,7 +250,10 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 				str_value = hp_convert_acpi_string(str_obj->string.pointer,
 								   str_obj->string.length);
 				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
+					if (ret == -ENOMEM)
+						return ret;
 					continue;
 				}
 			}
@@ -403,12 +406,14 @@ int hp_populate_password_package_data(union acpi_object *password_obj, int passw
 				      struct kobject *attr_name_kobj)
 {
 	struct password_data *password_data = &bioscfg_drv.password_data[instance_id];
+	int ret;
 
 	password_data->attr_name_kobj = attr_name_kobj;
-
-	hp_populate_password_elements_from_package(password_obj,
-						   password_obj_count,
-						   instance_id);
+	ret = hp_populate_password_elements_from_package(password_obj,
+							 password_obj_count,
+							 instance_id);
+	if (ret)
+		return ret;
 
 	hp_friendly_user_name_update(password_data->common.path,
 				     attr_name_kobj->name,
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index 346d711..5e3dbcc 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
@@ -156,7 +156,10 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 				str_value = hp_convert_acpi_string(string_obj[elem].string.pointer,
 								   string_obj[elem].string.length);
 				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
+					if (ret == -ENOMEM)
+						return ret;
 					continue;
 				}
 			}
@@ -231,12 +234,14 @@ int hp_populate_string_package_data(union acpi_object *string_obj,
 				    struct kobject *attr_name_kobj)
 {
 	struct string_data *string_data = &bioscfg_drv.string_data[instance_id];
+	int ret;
 
 	string_data->attr_name_kobj = attr_name_kobj;
-
-	hp_populate_string_elements_from_package(string_obj,
-						 string_obj_count,
-						 instance_id);
+	ret = hp_populate_string_elements_from_package(string_obj,
+						       string_obj_count,
+						       instance_id);
+	if (ret)
+		return ret;
 
 	hp_update_attribute_permissions(string_data->common.is_readonly,
 					&string_current_val);
-- 
2.56.1

