Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454604;
	b=bgzWNDMuqN7ehRX01CmesqGx7cWdmpJGlsCp4yHC8ufmiCQe7NJUbp1JoPhtn9W7cfMu
	 4r+VPmefVpjkkUnLeCDtMlpHgHJF9qJLeCnkdyHR+7hbfNiBKaoSxofyZTTwo1YhbuXfm
	 0wnQuULeT1fDVylEZAaqsqXxzdSXMjDsahGBwepGu5HgBw0SuzYdPLCQkolIVY3jmlnfI
	 MSQVV2JUeARnNG8nzhUCk4AICWSTkkKwAa9/eE8oMyb3GCQTQ+6ZXn3mGWA1oF4kNHDDu
	 rCEIIMjdLzgbUHv5fBna5yRhf1mUtUng8WdbyzfElJdkO2KD6NQGgFNxa+Nj9QM91Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cDT6IA9thF3su/69sxYwYoF3xek46eJecDKXWz8iVxE=;
	b=o8+aP5vRBlBeCd/Qp5HCfDawMNpcZvHMywCVhQGLg5r/tb2qKjX4qf5pW4fVGdPWdN4W
	 vOoPMWmzxe2Vts478ySYAMiLBQbmM6qV3cXfrNais71674xkHsnOZWbG3/oac9kmIzD9o
	 XkVrUi3uVZHPke8ZvS6//ih4nTBChInGKbe5XFnFulxqBHSuJsM9dtuRO/mXelTtYd8Or
	 4QgYFTf5kSNTfCahyLHo4cHzii56+OrL4zCDKB5d2vhd47OjyHtSeoEloQfkfFtrIJPw0
	 yTVspjAkooOsZkCr/w8663nbG56YMlhn2I2VwLZT2ALCLsP3gCtwntAk00ePs/fp7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=SBiDtURp;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3BC606A336;
	Wed, 16 Dec 2026 20:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3BC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=SBiDtURp
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKCdkg2877120;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=cDT6IA9thF3su
	/69sxYwYoF3xek46eJecDKXWz8iVxE=; b=SBiDtURpjfUbZbWn1TJUNTj7jSMeU
	s9MoFShPjMgQJ4O5kjdJqckUgWG6KRWGjMAr8c8XaJQC9WAEYlTzH7rWjVXdR02s
	EVD7aL+a+TjrSaUZd2pQXXOo3ZL6RA416GuezOdEZ6TJn0/+4+xmu5JeNPXEvQx3
	vQlG4Bavemz8cnx2h92joe2BuLs0ujWWcDJZdExzwj0MX98jWxR096HIO5f/AsL4
	oFxLKY5WeVImjAmR1Jg51lfAM9hj11bhyILVQJfz15WfB2YC+7HyPunqZWaFgVvo
	01mfBX6LXTtlFF8SMC3UAKSicQONNiG1gnyUf/F/rw0VtR1mVeTEKkAKg==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jm1fs8gga-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:44 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 5FA5680046C;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id 7E878801627;
	Wed, 16 Dec 2026 20:55:42 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id A8A9727C05E; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
From: Steve Wahl <steve.wahl@hpe.com>
To: Steve Wahl <steve.wahl@hpe.com>, Dave Hansen <dave.hansen@intel.com>,
        Justin Ernst <justin.ernst@hpe.com>, Kyle Meyer <kyle.meyer@hpe.com>,
        Dimitri Sivanich <dimitri.sivanich@hpe.com>,
        Russ Anderson <russ.anderson@hpe.com>,
        Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>, x86@kernel.org,
        "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
        Hans de Goede <hansg@kernel.org>,
        =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Radu Rendec <radu@rendec.net>, Sohil Mehta <sohil.mehta@intel.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        "Ahmed S. Darwish" <darwi@linutronix.de>,
        Peter Zijlstra <peterz@infradead.org>,
        Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
        platform-driver-x86@vger.kernel.org
Subject: [PATCH 04/21] x86/platform/uv: Add dashboard access to the uv_sysfs driver
Date: Wed, 16 Dec 2026 14:55:24 -0600
Message-ID: <20261216205541.11290-5-steve.wahl@hpe.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216205541.11290-1-steve.wahl@hpe.com>
References: <20261216205541.11290-1-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: Nv43G4cqBJEQEimMtbzaL8fquahkE0Vu
X-Authority-Analysis: v=2.4 cv=JdkpPkKV c=1 sm=1 tr=0 ts=6b22fad0 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ModqzXLkJJ0tFyq98apW:22 a=MvuuwTCpAAAA:8 a=9w1ziaNzqeMeS-VRniIA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX8FIxgYU/zXCl
 My+0CeAW0hij45QU+l9KVWBCBilNQ5LsHdIwng6BsnAzqtIjplZNd8O71MO9Du/o/nXwuEW7Fe6
 Z3im2RD8N+VKSrhUbXN2OqfQ7UHncIk=
X-Proofpoint-GUID: Nv43G4cqBJEQEimMtbzaL8fquahkE0Vu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXwgffJheEX+2f
 ml+/DIT0+w8JEY/KsJbV53ewsJLUU6ieFyR8IOLhxGmim5bk9X8hR01xXZplZSmzHX1rk/c++DI
 1RA6zpwWKeckbtkVg5WA6t94YzKfxTpqc6aeM4apVfEHQsliwBdg5v2CfelI8ODOKSvFvVtNbwq
 +q6jVAUK1BJnTDcb4N3MGm7uvkaoV2v6/kAh/3Kvp4DBz2FP10z9EexbqXnJN5+XNSOxBmM0FZM
 mjRohf/IG6S7CHKETDFVV9K7QRfeVMUqxAhHWoGE0dUcQz8oqAgq4+CQsDYLJ0d1paMDjVr9cgh
 X8SI1sWYzytPYlsXNMN588S4YcictV/FtFM2lpm1eClKViQKtsTdu3GeoHZJTvDEeKYhAVAXtLF
 o7UI6Ka3zRDWGaWtPOpmrkUSMaYKYM76B5lPwov2UjUuGGkjvDLiAGLMQX390IZLOy65PtFawJS
 CWhNyaBq7jdJrytUhCA==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 clxscore=1011 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

The UV dashboards are performance counters in the UV hub hardware.
Previously, they were accessed using an out-of-tree driver.  Meld
that out-of-tree code into the uv_sysfs driver.

Add the directory /sys/firmware/sgi_uv/dashboards, and in there create
dashboard files for each nasid (0/dashboard, 1/dashboard, etc.).
Userland tools access the counters by reading these files.

Also create /sys/firmware/sgi_uv/db_latency_stats and
db_min_latency_stats, to manipulate bits that get set in the dashboard
control register to alter dashboard statistics collection.

Document the new sysfs attributes in sysfs-firmware-sgi_uv.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 .../ABI/testing/sysfs-firmware-sgi_uv         |  41 ++
 drivers/platform/x86/uv_sysfs.c               | 408 ++++++++++++++++++
 2 files changed, 449 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-firmware-sgi_uv b/Documentation/ABI/testing/sysfs-firmware-sgi_uv
index 7fe9244b87bb..93f368aeb791 100644
--- a/Documentation/ABI/testing/sysfs-firmware-sgi_uv
+++ b/Documentation/ABI/testing/sysfs-firmware-sgi_uv
@@ -157,3 +157,44 @@ Description:
 
 		The iio_stack entry contains a value describing the IIO stack
 		number that the corresponding PCI bus object is connected to.
+
+What:		/sys/firmware/sgi_uv/
+Date:		December 2026
+Contact:	Steve Wahl <steve.wahl@hpe.com>
+Description:
+		Additions to the sgi_uv sysfs attributes to provide
+		access to UV hardware dashboard statistics counters.
+
+		In the /sys/firmware/sgi_uv directory, two read-write
+		attributes are added:
+
+			db_latency_stats
+			db_min_latency_stats
+
+		These attributes control flags passed to the dashboard
+		counters hardware that change the counters'
+		behavior. They can be disabled by writing "0". They
+		can be enabled by writing a "1", but only on versions
+		of the hardware that have support for the given flag.
+
+		db_latency_stats is supported on UV2 through
+		UV4a. When enabled it replaces the uppermost portion
+		of the event counters with latency statistics.
+
+		db_min_latency_stats is supported on UV3 through
+		UV4a. When enabled, the dashboard latency statistics
+		will also include a minimum latency sample value along
+		with the maximum latency sample value.
+
+		The directory /sys/firmware/sgi_uv/dashboards is added.
+
+		This dashboards directory contains a number of
+		objects, one for each NASID for which dashboard
+		information is available.  Each object is named by the
+		NASID number.
+
+		Each NASID object directory contains a single,
+		read-only file 'dashboard', which contains binary blob
+		of counter information as read directly from the
+		hardware.  This blob can be interpreted by the program
+		"hubstats" from HPE's "sdstats" package.
diff --git a/drivers/platform/x86/uv_sysfs.c b/drivers/platform/x86/uv_sysfs.c
index cae71f6c4964..180daaf5b751 100644
--- a/drivers/platform/x86/uv_sysfs.c
+++ b/drivers/platform/x86/uv_sysfs.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/module.h>
+#include <linux/delay.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
 #include <linux/slab.h>
@@ -16,6 +17,7 @@
 #include <asm/uv/uv.h>
 #include <asm/uv/uv_hub.h>
 #include <asm/uv/uv_geo.h>
+#include <asm/uv/uv_mmrs.h>
 
 #define INVALID_CNODE -1
 #define	SOCK_EMPTY	((unsigned short)~0)
@@ -23,9 +25,11 @@
 struct kobject *sgi_uv_kobj;
 static struct kset *uv_pcibus_kset;
 static struct kset *uv_hubs_kset;
+static struct kset *uv_dashboards_kset;
 static struct uv_bios_hub_info *hub_buf;
 static struct uv_bios_port_info **port_buf;
 static struct uv_hub **uv_hubs;
+static struct uv_dashboard **uv_dashboards;
 static struct uv_pci_top_obj **uv_pci_objs;
 static int num_pci_lines;
 static int num_cnodes;
@@ -34,6 +38,10 @@ static int uv_bios_obj_cnt;
 static signed short uv_master_nasid = -1;
 static void *uv_biosheap;
 
+/* Dashboard stats collection controls */
+static int latency_stats_enabled;
+static int min_latency_stats_enabled;
+
 static const char *uv_type_string(void)
 {
 	if (is_uv5_hub())
@@ -456,6 +464,340 @@ static void uv_ports_exit(void)
 	kfree(port_buf);
 }
 
+struct uv_dashboard {
+	struct kobject kobj;
+	int nasid;
+	void *data;
+	struct mutex mutex;
+	bool warn_unresponsive;
+};
+#define to_uv_dashboard(kobj_ptr) container_of(kobj_ptr, struct uv_dashboard, kobj)
+
+#define DASHBOARD_SIZE (	\
+	is_uv2_hub() ? 0x1800 : \
+	is_uv3_hub() ? 0x1800 : \
+	is_uv4_hub() ? 0x1800 : \
+	/*is_uv5_hub()*/ 0x3AA0)
+
+static inline int get_pnode_of_db(struct uv_dashboard *db)
+{
+	return UV_NASID_TO_PNODE(db->nasid);
+}
+
+/*
+ * Sets the dashboard target memory buffer address.
+ */
+static void set_dashboard_target(struct uv_dashboard *db)
+{
+	unsigned long mmr_offset;
+	unsigned long mmr_value;
+
+	if (db->nasid < 0)
+		return;
+	/*
+	 * Sets the MMR value to the combination of the node id and offset.
+	 * Newer UV revisions take the socket physical address relative to
+	 * the partition base address rather than the node offset.
+	 */
+	mmr_offset = UVH_LB_BAU_DASHBOARD_TARGET;
+	mmr_value   = uv_gpa_to_gnode(uv_gpa(db->data));
+	mmr_value <<= UVH_LB_BAU_DASHBOARD_TARGET_NODE_ID_SHFT;
+	if (is_uv3_hub() || is_uv2_hub()) {
+		mmr_value |= (uv_gpa_to_offset(uv_gpa(db->data)) &
+				UVH_LB_BAU_DASHBOARD_TARGET_OFFSET_MASK);
+	} else  {
+		mmr_value |= (uv_gpa_to_soc_phys_ram(uv_gpa(db->data)) &
+				UVH_LB_BAU_DASHBOARD_TARGET_OFFSET_MASK);
+	}
+	uv_write_global_mmr64(get_pnode_of_db(db), mmr_offset, mmr_value);
+}
+
+/*
+ * The two functions set_dump_in_progress and is_dump_in_progress are used to
+ * determine when a dump of the dashboard is complete. We use the last byte
+ * of the dashboard since it is not actually used -- its value will be zero
+ * every dump. Therefore, we set it to a nonzero value and expect it to be
+ * zero when the dump completes.
+ */
+static void set_dump_in_progress(struct uv_dashboard *db)
+{
+	unsigned char *status;
+
+	status = db->data + DASHBOARD_SIZE - sizeof(unsigned char);
+	*status = 0xff;
+}
+
+static int is_dump_in_progress(struct uv_dashboard *db)
+{
+	unsigned char *status;
+
+	status = db->data + DASHBOARD_SIZE - sizeof(unsigned char);
+	return (*status == 0xff);
+}
+
+static int dump_dashboard(struct uv_dashboard *db)
+{
+	unsigned long mmr_offset;
+	unsigned long mmr_value;
+	int i = 0;
+	int ret = 0;
+
+	if (db->nasid < 0)
+		return -ENXIO;
+	set_dashboard_target(db);
+	set_dump_in_progress(db);
+
+	/* Force a dump for each dashboard unit, including latency stats */
+	mmr_offset = UVH_LB_BAU_DASHBOARD_INTERVAL;
+
+	/* Enable Dashboard */
+	if (is_uv(UVX)) {
+		mmr_value =
+			UVXH_LB_BAU_DASHBOARD_INTERVAL_UNIT_1_ENABLE_MASK |
+			UVXH_LB_BAU_DASHBOARD_INTERVAL_UNIT_2_ENABLE_MASK |
+			UVXH_LB_BAU_DASHBOARD_INTERVAL_UNIT_3_ENABLE_MASK;
+		if (latency_stats_enabled)
+			mmr_value |= UVXH_LB_BAU_DASHBOARD_INTERVAL_LATENCY_STATISTICS_ENABLE_MASK;
+		if (min_latency_stats_enabled)
+			mmr_value |= UVXH_LB_BAU_DASHBOARD_INTERVAL_MIN_LATENCY_ENABLE_MASK;
+	} else {
+		mmr_value = UVYH_LB_BAU_DASHBOARD_INTERVAL_ENABLE_DASHBOARD_MASK;
+	}
+	uv_write_global_mmr64(get_pnode_of_db(db), mmr_offset, mmr_value);
+
+	/* Trigger dump */
+	uv_write_global_mmr64(get_pnode_of_db(db), mmr_offset, mmr_value
+		| UVH_LB_BAU_DASHBOARD_INTERVAL_FORCE_DUMP_TO_MEMORY_MASK);
+
+	/* Wait until the dump is complete */
+	do {
+		udelay(10);
+		i += 10;
+		if (i >= (1 * 1000000)) {
+			if (db->warn_unresponsive) {
+				pr_crit("uv_sysfs: WARNING: NASID %d dashboard is unresponsive.\n",
+					db->nasid);
+				db->warn_unresponsive = false;
+			}
+			ret = -EIO;
+			break;
+		}
+	} while (is_dump_in_progress(db));
+
+	/*
+	 * Disable and re-enable the Dashboard to reset the interval timer
+	 */
+	if (is_uv4_hub()) {
+		uv_write_global_mmr64(get_pnode_of_db(db), mmr_offset, 0);
+		uv_write_global_mmr64(get_pnode_of_db(db), mmr_offset, mmr_value);
+	}
+	return ret;
+}
+
+static size_t uv_dashboard_bin_attr_size(struct kobject *kobj,
+				   const struct bin_attribute *attr,
+				   int i)
+{
+	struct uv_dashboard *db = to_uv_dashboard(kobj);
+
+	if (db->nasid < 0)
+		return 0;
+	return DASHBOARD_SIZE;
+}
+
+static ssize_t dashboard_read(struct file *filep, struct kobject *kobj,
+		       const struct bin_attribute *bin_attr,
+		       char *buf, loff_t off, size_t count)
+{
+	struct uv_dashboard *db = to_uv_dashboard(kobj);
+	ssize_t ret;
+
+	if (db->nasid < 0)
+		return -EIO;
+
+	ret = 0;
+	mutex_lock(&db->mutex);
+
+	if (off == 0)
+		ret = dump_dashboard(db);
+
+	if (ret == 0)
+		ret =  memory_read_from_buffer(buf, count, &off,
+					       db->data, DASHBOARD_SIZE);
+
+	mutex_unlock(&db->mutex);
+
+	return ret;
+}
+
+struct dashboard_sysfs_entry {
+	struct attribute attr;
+	ssize_t (*show)(struct uv_dashboard *db, char *buf);
+	ssize_t (*store)(struct uv_dashboard *db, const char *buf, size_t sz);
+};
+
+static const struct bin_attribute bin_attr_dashboard =
+	__BIN_ATTR(dashboard, 0444, dashboard_read, NULL, 0);
+
+static const struct bin_attribute *const uv_dashboard_bin_attrs[] = {
+	&bin_attr_dashboard,
+	NULL,
+};
+
+static const struct attribute_group uv_dashboard_group = {
+	.bin_attrs = uv_dashboard_bin_attrs,
+	.bin_size = uv_dashboard_bin_attr_size,
+};
+
+static const struct attribute_group *uv_dashboard_groups[] = {
+	&uv_dashboard_group,
+	NULL,
+};
+
+static void dashboard_release(struct kobject *kobj)
+{
+	struct uv_dashboard *db = to_uv_dashboard(kobj);
+
+	/* Disable  dashboard. */
+	if (db->nasid >= 0)
+		uv_write_global_mmr64(get_pnode_of_db(db),
+				      UVH_LB_BAU_DASHBOARD_INTERVAL, 0);
+	kfree(db->data);
+
+	kfree(db);
+}
+
+static ssize_t dashboard_type_show(struct kobject *kobj, struct attribute *attr,
+			       char *buf)
+{
+	struct uv_dashboard *db = to_uv_dashboard(kobj);
+	struct dashboard_sysfs_entry *entry;
+
+	entry = container_of(attr, struct dashboard_sysfs_entry, attr);
+
+	if (!entry->show)
+		return -EIO;
+
+	return entry->show(db, buf);
+}
+
+static const struct sysfs_ops dashboard_sysfs_ops = {
+	.show = dashboard_type_show,
+};
+
+static const struct kobj_type dashboard_attr_type = {
+	.release	= dashboard_release,
+	.sysfs_ops	= &dashboard_sysfs_ops,
+	.default_groups	= uv_dashboard_groups,
+};
+
+static struct uv_dashboard *create_dashboard(int nasid)
+{
+	struct uv_dashboard *db;
+
+	db = kzalloc_obj(*db);
+	if (db == NULL)
+		return NULL;
+
+	db->nasid = nasid;
+	mutex_init(&db->mutex);
+	db->warn_unresponsive = true;
+
+	db->data = kzalloc(DASHBOARD_SIZE, GFP_KERNEL);
+	if (db->data == NULL) {
+		kfree(db);
+		return NULL;
+	}
+
+	/* Disable interrupts on current pnode */
+	uv_write_global_mmr64(get_pnode_of_db(db),
+			      UVH_BAU_DASHBOARD_INT_CONFIG,
+			      UVH_BAU_DASHBOARD_INT_CONFIG_M_MASK);
+
+	/* Set interval register to known-valid state. */
+	uv_write_global_mmr64(get_pnode_of_db(db),
+			      UVH_LB_BAU_DASHBOARD_INTERVAL, 0);
+
+	/* UV5 dashboards require a "throwaway" dump after each reboot */
+	if (is_uv5_hub()) {
+		set_dashboard_target(db);
+		uv_write_global_mmr64(get_pnode_of_db(db), UVH_LB_BAU_DASHBOARD_INTERVAL,
+				      UVYH_LB_BAU_DASHBOARD_INTERVAL_ENABLE_DASHBOARD_MASK);
+		uv_write_global_mmr64(get_pnode_of_db(db), UVH_LB_BAU_DASHBOARD_INTERVAL,
+				      UVYH_LB_BAU_DASHBOARD_INTERVAL_ENABLE_DASHBOARD_MASK
+				      | UVH_LB_BAU_DASHBOARD_INTERVAL_FORCE_DUMP_TO_MEMORY_MASK);
+		uv_write_global_mmr64(get_pnode_of_db(db), UVH_LB_BAU_DASHBOARD_INTERVAL,
+				      0);
+	}
+	return db;
+}
+
+static int uv_dashboards_init(void)
+{
+	int ret = 0;
+	int i;
+
+	if (is_uv(UVX)) {
+		latency_stats_enabled = 1;
+		if (is_uv4_hub())
+			min_latency_stats_enabled = 1;
+	}
+
+	uv_dashboards_kset = kset_create_and_add("dashboards", NULL, sgi_uv_kobj);
+	if (!uv_dashboards_kset)
+		return -ENOMEM;
+
+	uv_dashboards = kzalloc_objs(*uv_dashboards, uv_bios_obj_cnt);
+	if (!uv_dashboards) {
+		ret = -ENOMEM;
+		goto err_dashboards_array;
+	}
+
+	for (i = 0; i < uv_bios_obj_cnt; i++) {
+		int cnode = get_obj_to_cnode(uv_hubs[i]->hub_info->id);
+		int nasid = ordinal_to_nasid(cnode);
+
+		if (nasid >= 0) {
+			uv_dashboards[i] = create_dashboard(nasid);
+			if (!uv_dashboards[i]) {
+				i--;
+				ret = -ENOMEM;
+				goto err_dashboard;
+			}
+
+			uv_dashboards[i]->kobj.kset = uv_dashboards_kset;
+
+			ret = kobject_init_and_add(&uv_dashboards[i]->kobj, &dashboard_attr_type,
+						   NULL, "%u", nasid);
+			if (ret)
+				goto err_dashboard;
+			kobject_uevent(&uv_dashboards[i]->kobj, KOBJ_ADD);
+		}
+	}
+	return 0;
+
+err_dashboard:
+	for (; i >= 0; i--)
+		if (uv_dashboards[i])
+			kobject_put(&uv_dashboards[i]->kobj);
+	kfree(uv_dashboards);
+err_dashboards_array:
+	kset_unregister(uv_dashboards_kset);
+	return ret;
+}
+
+static void uv_dashboards_exit(void)
+{
+	int i;
+
+	for (i = 0; i < uv_bios_obj_cnt; i++)
+		if (uv_dashboards[i])
+			kobject_put(&uv_dashboards[i]->kobj);
+	kfree(uv_dashboards);
+	kset_unregister(uv_dashboards_kset);
+}
+
+
 struct uv_pci_top_obj {
 	struct kobject kobj;
 	char *type;
@@ -766,6 +1108,58 @@ static ssize_t uv_hubless_show(struct kobject *kobj,
 	return sysfs_emit(buf, "0x%x\n", uv_get_hubless_system());
 }
 
+static ssize_t uv_db_latency_stats_show(struct kobject *kobj,
+			struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%d\n", latency_stats_enabled);
+}
+
+static ssize_t uv_db_latency_stats_store(struct kobject *kobj,
+			struct kobj_attribute *attr, const char *buf, size_t count)
+{
+	int ret, val;
+
+	ret = kstrtoint(buf, 10, &val);
+	if (ret < 0)
+		return ret;
+	if (val == 0) {
+		latency_stats_enabled = val;
+		return count;
+	}
+	// can only be enabled on UVX
+	if ((val == 1) && (is_uv(UVX))) {
+		latency_stats_enabled = val;
+		return count;
+	}
+	return -EINVAL;
+}
+
+static ssize_t uv_db_min_latency_stats_show(struct kobject *kobj,
+			struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%d\n", min_latency_stats_enabled);
+}
+
+static ssize_t uv_db_min_latency_stats_store(struct kobject *kobj,
+			struct kobj_attribute *attr, const char *buf, size_t count)
+{
+	int ret, val;
+
+	ret = kstrtoint(buf, 10, &val);
+	if (ret < 0)
+		return ret;
+	if (val == 0) {
+		min_latency_stats_enabled = val;
+		return count;
+	}
+	// can only be enabled on UVX > uv2
+	if ((val == 1) && (is_uv(UVX)) && (!is_uv(UV2))) {
+		min_latency_stats_enabled = val;
+		return count;
+	}
+	return -EINVAL;
+}
+
 static struct kobj_attribute partition_id_attr =
 	__ATTR(partition_id, 0444, partition_id_show, NULL);
 static struct kobj_attribute coherence_id_attr =
@@ -778,6 +1172,11 @@ static struct kobj_attribute uv_hub_type_attr =
 	__ATTR(hub_type, 0444, uv_hub_type_show, NULL);
 static struct kobj_attribute uv_hubless_attr =
 	__ATTR(hubless, 0444, uv_hubless_show, NULL);
+static struct kobj_attribute uv_db_latency_stats_attr =
+	__ATTR(db_latency_stats, 0644, uv_db_latency_stats_show, uv_db_latency_stats_store);
+static struct kobj_attribute uv_db_min_latency_stats_attr =
+	__ATTR(db_min_latency_stats, 0644, uv_db_min_latency_stats_show,
+	       uv_db_min_latency_stats_store);
 
 static struct attribute *base_attrs[] = {
 	&partition_id_attr.attr,
@@ -785,6 +1184,8 @@ static struct attribute *base_attrs[] = {
 	&uv_type_attr.attr,
 	&uv_archtype_attr.attr,
 	&uv_hub_type_attr.attr,
+	&uv_db_latency_stats_attr.attr,
+	&uv_db_min_latency_stats_attr.attr,
 	NULL,
 };
 
@@ -891,8 +1292,14 @@ static int __init uv_sysfs_init(void)
 	if (ret)
 		goto err_pci_init;
 
+	ret = uv_dashboards_init();
+	if (ret)
+		goto err_dashboards_init;
+
 	return 0;
 
+err_dashboards_init:
+	pci_topology_exit();
 err_pci_init:
 	uv_ports_exit();
 err_ports_init:
@@ -920,6 +1327,7 @@ static void __exit uv_sysfs_exit(void)
 		return;
 	}
 
+	uv_dashboards_exit();
 	pci_topology_exit();
 	uv_ports_exit();
 	uv_hubs_exit();
-- 
2.43.0

