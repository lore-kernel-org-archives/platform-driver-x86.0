Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398385;
	b=fNDvToORB/QpI+y7Clrbpv+Ra9mtGcXpg9GKcsDXXNPv471t7wrH29m0hsmn5jubSd7A
	 DeMXjCmz/F9jgovFj4+AX/PMKbomggLP7/TBKPGroTNqd+T3K8ORMkdxZJSJr9eXZZVKq
	 RUwGAp+TmAXL+ElF7Q4cUK3qa36bqEYBlw23g/QCCoaOg5+bv1KenYO3oMeWpwlFUZyJu
	 iPEw2ZLhC7IEBNzyH/+QgDEwZsi6TZpC+CqV3cYiECFJpm+z8ZWlhsqw5OJ5CaJEX4DNP
	 Wk4xqHIPrXjAwkpKRb2UQjR4ktyss08fMpPX4MYzgqvNcnK3sceOLXFGjm3fMc365cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398385;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pJko5DEG2PJXm2bEWMVb9y4S980gmWT9icLD2Vf5NaU=;
	b=2QyrEdVdWXr7NI0I43AX3auTNiRWxltIfufgQPftfFpkQsNMp8X5pYLU7MB70DxCLPht
	 IpTYGLSJ0q6EAEMhhIiVIgsSf50QRBZBpCISZE+JjppXRnmvjUBzQwS6ACZ9KDp8TIhwU
	 IcSaXNjVw0eL7wRLMEy/4z7uPQg39XKeqVclOa+0qDZpvBRxCwLqf80xbNJCzkT3lyeH0
	 /IbLlzbM5H1GPFg6IAyPkHlvp2ROdpeSdhghfakeeqwGPfM82ymrJ2Fww0WhiLq7pRDjy
	 rBVArnDxLKE0/jb98hWtqe963gFtgZzapXvmgvRn6VfRehL5REgkTsmI55e42TiA/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=qev64+Li;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5175D606A322;
	Wed, 16 Dec 2026 05:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5175D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=qev64+Li
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797398382; x=1797657582;
	bh=pJko5DEG2PJXm2bEWMVb9y4S980gmWT9icLD2Vf5NaU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qev64+LiYEroC8zyr/4QI1ixFD8BxXex7mSPmtMLPeQ9EC/bJAZVFbzs7WrFLhkDj
	 N579lFeb1/r7nGcBw5FwmWBBwYfi3N/cYjPE4e+Fx9j8aM0128nEojHClz2ScLKqab
	 5avc9ZO3B93Ox+zQ9c3qhja4rhU8TV3Avp/kg/HQO0YQv5kPcTki18t8dBFCAOSna3
	 eeC9vg4aoaa0OqRPuYW38Z3WRuYRaYlvmUjjGl+FP0ssqhxlXJiRFKGfcFPxox4EuS
	 LTJaTC44un7r8qX4+JE2A5O4ecnVHPPerRHd5a9h6setnwQOtAyVSySjxcN6IRPT1z
	 MqFM5pUXOqZqw==
Date: Wed, 16 Dec 2026 05:19:34 +0000
To: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH v2 1/2] platform/x86: asus-armoury: fix sysfs_notify() of grouped attributes
Message-ID: <20261216-asus-armoury-grouped-notify-v2-1-ac455582615f@ghoul.dev>
In-Reply-To: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
References: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 8811b3adadac7c04f9c6f6cf0e679b2449635569
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The store handlers call sysfs_notify(kobj, NULL, attr->attr.name), but
kobj is the "attributes" directory and the name is always
"current_value". Named groups get no kobject of their own, so the
lookup finds nothing and the notify quietly does nothing: a poll() on
<attribute>/current_value never wakes up.

Pass the group name down so the notify resolves
attributes/<group>/current_value. armoury_attr_uint_store() takes a new
fsname argument, threaded through __WMI_STORE_INT() and
__ROG_TUNABLE_RW(); the hand-written stores pass their own group names.

Fixes: f99eb098090e ("platform/x86: asus-armoury: move existing tunings to =
asus-armoury module")
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.c | 15 ++++++++-------
 drivers/platform/asus/asus-armoury.h | 16 +++++++++-------
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus/a=
sus-armoury.c
index a9926c94eea4..a4a63bf70338 100644
--- a/drivers/platform/asus/asus-armoury.c
+++ b/drivers/platform/asus/asus-armoury.c
@@ -291,7 +291,7 @@ static int armoury_attr_enum_list(char *buf, size_t enu=
m_values)
=20
 ssize_t armoury_attr_uint_store(struct kobject *kobj, struct kobj_attribut=
e *attr,
 =09=09=09=09const char *buf, size_t count, u32 min, u32 max,
-=09=09=09=09u32 *store_value, u32 wmi_dev)
+=09=09=09=09u32 *store_value, u32 wmi_dev, const char *fsname)
 {
 =09u32 value;
 =09int err;
@@ -309,7 +309,7 @@ ssize_t armoury_attr_uint_store(struct kobject *kobj, s=
truct kobj_attribute *att
=20
 =09if (store_value !=3D NULL)
 =09=09*store_value =3D value;
-=09sysfs_notify(kobj, NULL, attr->attr.name);
+=09sysfs_notify(kobj, fsname, attr->attr.name);
=20
 =09if (asus_bios_requires_reboot(attr))
 =09=09asus_set_reboot_and_signal_event();
@@ -439,7 +439,8 @@ static ssize_t mini_led_mode_current_value_store(struct=
 kobject *kobj,
=20
 =09return armoury_attr_uint_store(kobj, attr, mapped_value, count, 0,
 =09=09=09=09       mini_led_mode_map[mode], NULL,
-=09=09=09=09       asus_armoury.mini_led_dev_id);
+=09=09=09=09       asus_armoury.mini_led_dev_id,
+=09=09=09=09       "mini_led_mode");
 }
=20
 static ssize_t mini_led_mode_possible_values_show(struct kobject *kobj,
@@ -498,7 +499,7 @@ static ssize_t gpu_mux_mode_current_value_store(struct =
kobject *kobj,
 =09if (err)
 =09=09return err;
=20
-=09sysfs_notify(kobj, NULL, attr->attr.name);
+=09sysfs_notify(kobj, "gpu_mux_mode", attr->attr.name);
 =09asus_set_reboot_and_signal_event();
=20
 =09return count;
@@ -552,7 +553,7 @@ static ssize_t dgpu_disable_current_value_store(struct =
kobject *kobj,
 =09=09=09return err;
 =09}
=20
-=09sysfs_notify(kobj, NULL, attr->attr.name);
+=09sysfs_notify(kobj, "dgpu_disable", attr->attr.name);
=20
 =09return count;
 }
@@ -680,7 +681,7 @@ static ssize_t egpu_enable_current_value_store(struct k=
object *kobj, struct kobj
 =09 */
 =09armoury_pci_rescan();
=20
-=09sysfs_notify(kobj, NULL, attr->attr.name);
+=09sysfs_notify(kobj, "egpu_enable", attr->attr.name);
=20
 =09return count;
 }
@@ -780,7 +781,7 @@ static ssize_t apu_mem_current_value_store(struct kobje=
ct *kobj, struct kobj_att
 =09}
=20
 =09pr_info("APU memory changed to %uGB, reboot required\n", requested + 1)=
;
-=09sysfs_notify(kobj, NULL, attr->attr.name);
+=09sysfs_notify(kobj, "apu_mem", attr->attr.name);
=20
 =09asus_set_reboot_and_signal_event();
=20
diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 8a14c1a30081..7ec1dc0aed82 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -25,6 +25,7 @@
  * @max: Maximum accepted value. Above this returns -EINVAL.
  * @store_value: Pointer to where the parsed value should be stored.
  * @wmi_dev: The WMI function ID to use.
+ * @fsname: The name of the attribute's group directory, for sysfs_notify(=
).
  *
  * This function is intended to be generic so it can be called from any "_=
store"
  * attribute which works only with integers.
@@ -40,7 +41,7 @@
  */
 ssize_t armoury_attr_uint_store(struct kobject *kobj, struct kobj_attribut=
e *attr,
 =09=09=09=09const char *buf, size_t count, u32 min, u32 max,
-=09=09=09=09u32 *store_value, u32 wmi_dev);
+=09=09=09=09u32 *store_value, u32 wmi_dev, const char *fsname);
=20
 /**
  * armoury_attr_uint_show() - Receive an uint from a WMI method.
@@ -72,13 +73,13 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, st=
ruct kobj_attribute *attr
 #define __ASUS_ATTR_RW(_func, _name) \
 =09__ATTR(_name, 0644, _func##_##_name##_show, _func##_##_name##_store)
=20
-#define __WMI_STORE_INT(_attr, _min, _max, _wmi)=09=09=09=09\
+#define __WMI_STORE_INT(_attr, _min, _max, _wmi, _fsname)=09=09=09\
 =09static ssize_t _attr##_store(struct kobject *kobj,=09=09=09\
 =09=09=09=09     struct kobj_attribute *attr,=09=09\
 =09=09=09=09     const char *buf, size_t count)=09=09\
 =09{=09=09=09=09=09=09=09=09=09\
 =09=09return armoury_attr_uint_store(kobj, attr, buf, count, _min,=09\
-=09=09=09=09=09_max, NULL, _wmi);=09=09=09\
+=09=09=09=09=09_max, NULL, _wmi, _fsname);=09=09\
 =09}
=20
 #define ASUS_WMI_SHOW_INT(_attr, _wmi)=09=09=09=09=09=09\
@@ -161,7 +162,8 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, st=
ruct kobj_attribute *attr
=20
 #define __ATTR_RW_INT_GROUP_ENUM(_attrname, _minv, _maxv, _wmi, _fsname,\
 =09=09=09=09 _possible, _dispname)=09=09=09\
-=09__WMI_STORE_INT(_attrname##_current_value, _minv, _maxv, _wmi);=09\
+=09__WMI_STORE_INT(_attrname##_current_value, _minv, _maxv, _wmi,=09\
+=09=09=09_fsname);=09=09=09=09=09\
 =09ASUS_WMI_SHOW_INT(_attrname##_current_value, _wmi);=09\
 =09static struct kobj_attribute attr_##_attrname##_current_value =3D=09\
 =09=09__ASUS_ATTR_RW(_attrname, current_value);=09=09\
@@ -322,7 +324,7 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, st=
ruct kobj_attribute *attr
 =09static struct kobj_attribute attr_##_attrname##_default_value =3D=09=09=
\
 =09=09__ASUS_ATTR_RO(_attrname, default_value)
=20
-#define __ROG_TUNABLE_RW(_attr, _wmi)=09=09=09=09=09=09\
+#define __ROG_TUNABLE_RW(_attr, _wmi, _fsname)=09=09=09=09=09\
 =09static ssize_t _attr##_current_value_store(=09=09=09=09\
 =09=09struct kobject *kobj, struct kobj_attribute *attr,=09=09\
 =09=09const char *buf, size_t count)=09=09=09=09=09\
@@ -339,7 +341,7 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, st=
ruct kobj_attribute *attr
 =09=09return armoury_attr_uint_store(kobj, attr, buf, count,=09=09\
 =09=09=09=09       tunables->power_limits->_attr##_min,=09\
 =09=09=09=09       tunables->power_limits->_attr##_max,=09\
-=09=09=09=09       &tunables->_attr, _wmi);=09=09=09\
+=09=09=09=09       &tunables->_attr, _wmi, _fsname);=09\
 =09}=09=09=09=09=09=09=09=09=09\
 =09static ssize_t _attr##_current_value_show(=09=09=09=09\
 =09=09struct kobject *kobj, struct kobj_attribute *attr, char *buf)=09\
@@ -356,7 +358,7 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, st=
ruct kobj_attribute *attr
=20
 #define ASUS_ATTR_GROUP_ROG_TUNABLE(_attrname, _fsname, _wmi, _dispname)=
=09\
 =09__ASUS_POWER_TUNABLE_GROUP_VISIBLE(_attrname, _fsname, _wmi);=09\
-=09__ROG_TUNABLE_RW(_attrname, _wmi);=09=09=09=09\
+=09__ROG_TUNABLE_RW(_attrname, _wmi, _fsname);=09=09=09\
 =09__ROG_TUNABLE_SHOW_DEFAULT(_attrname);=09=09=09=09\
 =09__ROG_TUNABLE_SHOW(min_value, _attrname, _attrname##_min);=09\
 =09__ROG_TUNABLE_SHOW(max_value, _attrname, _attrname##_max);=09\

--=20
2.56.1


