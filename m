Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653267;
	b=Xviju2HPgH+ANaaLb59xOsBLuoiJh1aeWtcjqbThWBrC3Ptt9gbA4Uijz6JlJNnTKzjm
	 PVfZwNJsdZtUHvGSc6l2ujPrsp9XRuvKk0Bo2od3Xeg/NDFzazH4M+fMrwX+Z2KfG5vlC
	 9E0tPkE6+kOiMjbLF4eGCUTswrYfGqKgEvKAm81EA5tlUWpuDXl9Ij3yq7jURAWjGSCFx
	 AsZWmrVBpSMNZLGHpIAIHG6kF6dZFKw+hh5pEw0Cyp18qXWJrwC2+RgbnUAv/Tzm1bhIV
	 hI7eUl/ZmFTh3JXSrveXbA9BbLwQFVfXQdJemjnm85QqUV6z+a/Io1Uagq4shqu49jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653267;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=R7fbFVPfNUoG4NYYfXWZFrMpUt4K+ZEHBEc6rE3sAPg=;
	b=UZDhi6Qy2ROswLbCfejlqzkbTzzkabBxfMS980nwHbRir03yFUueeH4aiV3tZ0WaRyyj
	 92R+BRM19HHcTb9iitFdsN3/TG9YkOI1KRkf/cnwomR74ffSHKd1WavBQUiAWG1RwADnx
	 hTrlbCvnE6zj0kW8x0xns1OZDoYrfLl1+TFsfFLgO2R4TUvXJlr2kuCtWJ/Mtc97SWl32
	 KIa10QxkKQLbXG2MzdX1KMmtVtc9ptZ0NPLT/jQ6DlMF2ue0yY5ois2qqnGBfrvA3xiKZ
	 TIYSrfbjX8EhssQLymB+T3OUBXvQCaD+Pbdwft9ntx3QShGQ7T5yDZsqTfOC9VPftsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Wzngxaim;
	arc=none smtp.remote-ip=57.103.89.150
Received: from outbound.ci.icloud.com (ci-2005b-snip4-10.eps.apple.com [57.103.89.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D60606A696
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D60606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Wzngxaim
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id 44897180074D;
	Wed, 30 Dec 2026 17:54:24 +0000 (UTC)
X-ICL-RepId: 01a2c816-c148-7561-b430-60758a799692
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653266; x=1830189266; bh=R7fbFVPfNUoG4NYYfXWZFrMpUt4K+ZEHBEc6rE3sAPg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Wzngxaim+s+ccSpACX7vIy8irOlB6J/LAx/5BgDZEEGSAUTCWsOYFtrr8qLeCgxXcX85GfR4hf4DfWj1rHFAjFGUub0uar/7HxJ9QzEXYZmnwwu/bKQoStXoRQcQ3TR3QRLZPU3wONhnSqRpXd8o/hBTdA0SvXSmXYv/blFOSj7X3DepWSwJz0VLxNRmVdNQkozdoPQbJZU77pGzGCDBzurpuRLAf5YVzopVOIkNRaJ+dLsgj1KcDKzHjaG7HMFNS21S4u9pb8T86sGaKM0yJHTVLdgaecFGvX3rw6j8+oVHxswSjT4IlRoNBR0Zyk0DavLg3eC3/WQSb8osSlFEXA==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id 3971F1800773;
	Wed, 30 Dec 2026 17:54:20 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 7/7] platform/x86: hp-bioscfg: Propagate package attribute parsing errors
Date: Wed, 30 Dec 2026 23:23:47 +0530
Message-ID: <20261230175347.19935-8-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230175347.19935-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX6BgTPKfxMli7
 RgRvpCP3d7mdbBIAHDU56WVv0v5StALqnZ5MnyqWtdQjnmuZmYkJHltPDDYpCw1+xZPPfHe3cU2
 PfftLEjwskrd2SJuVYLXzabDOmgDqhWE7h/dL9g7CvdPI8TzwehGXhV+TVV4Y3uOOFXDthBK/7w
 PxeWXbJPP6iQ0c5fgRAxkvGO+PBTjuFVh9t0ISYTkLe+V7kmgKH+r4T9Jv9lxEXnqKkz00OWpSo
 qBQhHGkUzGCXTpTaUJaX8BOijoCLaV/0pWH+khhSlgUpbkOtzLPHDQK2Yz0QtGUsPBENOichsGP
 TB9lYaY4dYfBca9hSiBooC0KuubJoyTHebnrudcLq08vvO7aYwI+fHuTX6opWw=
X-Proofpoint-ORIG-GUID: 9KhpTBGE7ctGcjo6iV3uikMagnMQVg-2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX0gUDR2NdfEev
 fOsA71ZRSmLLoMhn2XZDhr+CLHpWKZMNUAeY1Pt46QtVt6HztXejIIYsY4oG8y/OTVM7VaGVJNu
 fszx4mI2K6uavUnlftcNNHBReBbpae0=
X-Proofpoint-GUID: 9KhpTBGE7ctGcjo6iV3uikMagnMQVg-2
X-Authority-Info-Out: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b354550
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=LARLWQ_3gZdgqLtsqUzo:22 a=SUtkaYZUAAAA:8 a=DUPfwwQL60fT5dTBnLEA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABUyyqOc6jgAhGDSzm0OVYzmHvggRdgfcx4bLVLTyMnlE9pkkjvw5zyfscNT76jy
 xTWyIGO+Iq53Iuq2LIcy9zrssuenAC4tD4AA3GewiGBoZufXK4mq9ye+ckhnDPYSQojaUX
 XF4Jela9lwRabcpINrWvyB1hks8hg5/0H2jU4ZDIhAc45M3zzDTaheBKTbwSMnBrIGmn8y
 Z0AY03x85fQn4DTiZbkU9HUafdUbcpFXviZWqyQNBif2OydiK+NZoOUnWloHGXiWjxUoB4
 iCDqdo79DCy/RCQdJ8+ymk/H7oK0YAeY5Dn+hsp5k5yj1db5NlLMyxP78Rhbp44n/mBKT5
 0XIdrprlaIKGr/R3EKcOobeyD7CoR3rR5Bpon68end1ita7u4NkFVRdHELU7vv/zhV5zxI
 ZKbwcq8cXlQOFuXSCQ9gJSODyLAU5fjtBS6kC8qEFPY2Nw0T9nbqycngfl31CL360GDgNI
 Xox1fkN6/yeO8uxe0C0HOntz9MFR6NzU3JSZJRCTEfdqIvxW4I44r1YpzaBnotrNwAvfGZ
 TYEVUdvoUkcEf+Ft5d/MLONiUVf4zwFhGZ5lloyrprCQiZFD62O9CsES6zsMUdP1moeWS4
 nu4tgZ6SF/FsOM4Vsm3zEH/rhnvmy/svzso2re+0BBWTaL1Z4gra/OmRoOtV0cavDM//TT
 M2pnipp96SvdublVM5bwRR4YhPpq2KmE0Z0xx/ZmCf2KUYQ7LZrkHxTspeYSxsggtMZirQ
 aDXphUEgKMXvq0i2dSCbNOEpGw7deJ12VTwwFHdzahKhrPH6cmdrs7rAq17JABqasGjuQa
 x3MhU5jSQw==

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
 .../x86/hp/hp-bioscfg/order-list-attributes.c | 20 ++++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 13 ++--
 .../x86/hp/hp-bioscfg/string-attributes.c     | 13 ++--
 6 files changed, 111 insertions(+), 22 deletions(-)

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
index f855f2f..2038ef4 100644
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
@@ -154,7 +154,11 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 				str_value = hp_convert_acpi_string(order_obj[elem].string.pointer,
 								   order_obj[elem].string.length);
 				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
+					if (ret == -ENOMEM)
+						return ret;
+					ret = 0;
 					continue;
 				}
 			}
@@ -222,8 +226,11 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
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
@@ -256,7 +263,7 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 exit_list:
 	kfree(tmpstr);
 	kfree(str_value);
-	return 0;
+	return ret;
 }
 
 /**
@@ -273,12 +280,15 @@ int hp_populate_ordered_list_package_data(union acpi_object *order_obj, int orde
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
index 167f16a..5b5ebfd 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -256,7 +256,10 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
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
@@ -409,12 +412,14 @@ int hp_populate_password_package_data(union acpi_object *password_obj, int passw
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

