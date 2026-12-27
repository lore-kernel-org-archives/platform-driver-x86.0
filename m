Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409045;
	b=s918MMvtzEPw+ECsS3ssIz+49MEoFOEfaDbhfwt9sYwBXrPfVdoUcBjU3n/6BILz3gPy
	 o5xBPIFypZfYSeIg1tEaA9H9ZU2uXf+M2rMzR2YSzXTkBHt5W/7zD4MpXI2iztdKeERmm
	 BOg7R42gquifWyduU3tzrtJ7vE+lGijGfn5QthuNcLsWteXfYsnL49YlapqIQm2PGKjrn
	 jg+6kUhGnGjpV3MDPR/bDnpkuCyFUljEbl/zi5vXTl8K2ZHfZaBrDGNmYiH0/VNQGQGHw
	 SkSwTKFP2F44K9xFmtzCbYTiq81QOWAwf112qBIjCu+szi/Z8uB3quvT7zN4UbWFn0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409045;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m9pRZvl0Qq+SuST0TZhlmtsdI2v1jfPLGbsVn1r8DIs=;
	b=fhr1oW8XT/QF29Ff8uaNuD5Q9YGoZGJxPz3w54slH9QvqsUZKwrBGb/DnErvLCmSs3XV
	 At6pkOjP7pL73h6lYrlo3CivMcW52hjHnNasIdjMAOggVf+Kaj0ZqnPNAv6WnvAqPgUKq
	 CrWkDZ4gpwUAW4LdPekem/t9eO7W7UlRrOX/q6YYoiqHCn8WWKsBuiet0YrYOSvWdNgmi
	 ojqfTmnqi4bvTfi71QZ+8ay11OgjgCz7ewM8oiYKcRAca1wAI/AWovl98llZd3OvdKsGj
	 8S+EhYDQDgr/03tBJDDKAgxuDpv721UWAXWHv8UV/CkgseGfRNB68Awfop6f4U4gCBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS0qsUsc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92615606A333
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 22:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS0qsUsc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798409045;
	b=lRK1nCXi7s1tFGsjuCM8HcgOsAOisTpRYh+UAkYoPDvgzpFIpU8IYZzFHU21+gryZ/FU
	 jrkoVWu9KPVMCtTi9p/lGrovgYxsqCWjRm7AGh72LgiFdASe+CKl3PxkBcqwvdhbCcUDd
	 3OKiJigzSIfB2uDtqJYeNiR3U3IRVvsPv31NOWWu/z86iEu1N7FfTR209UMyUx43vpe2t
	 FI+M/p60gkDzsTKiCOd5CabnTgAn5uTBs7rQOjFFNM5Hav8ARI4lbLGlBUgyaEHchOJNN
	 MIiyGbZO67uC9qixK7+7qsG7NPk1uI0d4Z4yVeqvXJ+oetqzC3azp+A0H8IPnObNEGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798409045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m9pRZvl0Qq+SuST0TZhlmtsdI2v1jfPLGbsVn1r8DIs=;
	b=wWWmK/vyvQwidMBh7dQ3O3W8oVHLeGUGBC51b7/iZ9yGRVbGvTjDKsz8nGBFYytJ8y0v
	 yFrMy2xHktetopgi/bdsGZjXv2sF5AXyFeYGWWqwkpdAuBXNNWU4Tto79BGxW3VsCHiRX
	 tARdxFwyMCpFZcfal99JRQAl1KFL3ibTCq6vY2M04254Zm8wRK8D3fY57WFfIAb0q6cWd
	 e31Ui4HsoGeWiwtrKMIeJOQ9cl2kTjwBAxTJpxnKErP0mRHucmqdnMEoqjS3l748eEB9a
	 jwrNpqq+LrJfh6yR6SF6xwwtn4ZL0uEWLNj/SvavPMM8LfgNyMDg42fvk8VY1709X/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF5BE1F000DD;
	Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409045;
	bh=m9pRZvl0Qq+SuST0TZhlmtsdI2v1jfPLGbsVn1r8DIs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JS0qsUscHwYTHD+3rLU0QlZ7W+84MdG8S1bucz/F6bZ4lu01KJ6KtfPXyqXKjmOcd
	 vHM+MjvnvQAlaSDbXAwg/nXmCjW2/5ktiYsrRLJkfFRB/BOOO4OvkXVZFDGbNULoMv
	 oLkybnToQ047bqwet6PSPPQewDTz49tzje2IbaubAmyKTxzCpq1nLGPZY+ca+uNsSy
	 OrlRSrMPIQTnH4B6/P+cSG1Yi1f3kgwDg0OfARABYrtgCuKCyDEA710tbKlB6NtvY8
	 h97Xtihlf9JBw8sE8Axo/YOd6A8ghEB9TnviubPJhJ7w07+8lcObxJcFgwfdXu+Io1
	 8TefXnZWjSLUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C67C581F2;
	Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 27 Dec 2026 22:04:05 +0000
Subject: [PATCH 3/4] platform/asus: asus-armoury: Support custom show for
 read-only groups
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-asus-wmi-egpu-notify-v1-3-9ff6ad3a6f91@hsal.es>
References: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
In-Reply-To: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2487; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=KsRh4Fv2PJ9CMkmcL8z6ZR+tqS5TacmBq7fUJ6KwnRY=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsg27g9Mj8s+5el5Yev3N/c6sDceehDTwM08quB1w/
 UyLVLpA6peOUhYGMS4GWTFFFt0bngwsEyfPzCl6vgRmDisTyBAGLk4BmIiCOyNDQ+nhVa1uFb43
 OnJV9txjUf0ql3CcfdqTVTM7PR/FXjldwPBXOuYKvyhbR0J62Vm11uvczprsXxe+4TbKl2jRazB
 iWcIBAFALR0Q=
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

The macros for read-only groups always generate the show function for
current_value, but egpu_connected needs its own to notify userspace when
the state changes. Move everything except the show function to
__ATTR_RO_GROUP_ENUM(), and add ASUS_ATTR_GROUP_BOOL_RO_CUSTOM_SHOW() on
top of it

No functional change

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/platform/asus/asus-armoury.h | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/asus-armoury.h
index 723cbec85915a..10907aa60f06f 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -138,8 +138,8 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
 	}								\
 	DEFINE_SIMPLE_SYSFS_GROUP_VISIBLE(_attrname)
 
-#define __ATTR_RO_INT_GROUP_ENUM(_attrname, _wmi, _fsname, _possible, _dispname)\
-	ASUS_WMI_SHOW_INT(_attrname##_current_value, _wmi);		\
+/* Requires <_attrname>_current_value_show() */
+#define __ATTR_RO_GROUP_ENUM(_attrname, _wmi, _fsname, _possible, _dispname)	\
 	static struct kobj_attribute attr_##_attrname##_current_value =		\
 		__ASUS_ATTR_RO(_attrname, current_value);			\
 	__ATTR_SHOW_FMT(display_name, _attrname, "%s\n", _dispname);		\
@@ -160,6 +160,10 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
 		.attrs = _attrname##_attrs					\
 	}
 
+#define __ATTR_RO_INT_GROUP_ENUM(_attrname, _wmi, _fsname, _possible, _dispname)\
+	ASUS_WMI_SHOW_INT(_attrname##_current_value, _wmi);			\
+	__ATTR_RO_GROUP_ENUM(_attrname, _wmi, _fsname, _possible, _dispname)
+
 #define __ATTR_RW_INT_GROUP_ENUM(_attrname, _minv, _maxv, _wmi, _fsname,\
 				 _possible, _dispname)			\
 	__WMI_STORE_INT(_attrname##_current_value, _minv, _maxv, _wmi,	\
@@ -205,6 +209,9 @@ ssize_t armoury_attr_uint_show(struct kobject *kobj, struct kobj_attribute *attr
 #define ASUS_ATTR_GROUP_BOOL_RO(_attrname, _fsname, _wmi, _dispname)	\
 	__ATTR_RO_INT_GROUP_ENUM(_attrname, _wmi, _fsname, "0;1", _dispname)
 
+/* Requires <_attrname>_current_value_show() */
+#define ASUS_ATTR_GROUP_BOOL_RO_CUSTOM_SHOW(_attrname, _fsname, _wmi, _dispname)\
+	__ATTR_RO_GROUP_ENUM(_attrname, _wmi, _fsname, "0;1", _dispname)
 
 #define ASUS_ATTR_GROUP_BOOL_RW(_attrname, _fsname, _wmi, _dispname)	\
 	__ATTR_RW_INT_GROUP_ENUM(_attrname, 0, 1, _wmi, _fsname, "0;1", _dispname)

-- 
2.56.1


