Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454694;
	b=mtogAzuIr2tHcDI1NrYed4N3P/BnJ93t4pllrL7FDFBkT/iLbI5DWGc3maP8bh8Kih2J
	 BnirupZsSDeAv5yAbyaXS6Q8RuFO63nGngmjeN3k3jF57VozdgBsyZHr+mrAIqEES8tJV
	 GyJrOstGBQspTeZlF2AaPKk1x9hhE+KqttNvF5W8nzzjDegIy9Goo5jXLgqLxibR3z+FJ
	 PCTJ7N2qh5BIuK+omu/31tqtK4McLeXcqNmlMrlgSMwWkLI0DyXZGjZRfkj7xmEBuJPEC
	 LUKw1g440cZ+Q+vsYeiOdaSiGBQJsUBhVpoWhU/U1UhQfEJJLh+h4m/6HjU+eCEIqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P0LzvMvsVnTlHvOTR51upIiAb4GIpHImyg6aPbrPTHQ=;
	b=no/Sox6cdvWl8dMeQUk9p9x6C4YSetT6wIHZRpeAYcc6TnmOsT5Ocky/X8FZ0wmk8uev
	 LbiX+gp2ZiuBXMb/sKY1mdT/RKy8QpHaXdKNM8D76BfkN79JciH1maJJzYNNeIvKMghpn
	 Yeicy1nxvcuApDUw6BM7Y9XrZiyxqK+oyyxl+S/gV1zQ9q9N2ckMzwiQUOXVHI/9ZXAqj
	 Xyou7FkjkXPcV3QGWmvdHxU1G0vfHMFvRtch45UJtnAKtVBzuicBj4hCWHF9deKHio4LM
	 M0b8A8KhDlwmnKEDo6nE1aprZO1L+nAPPLDRjKwKeo1jNrPaKfC96Bz3SOvgMkboMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=iTH19iU3;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB24606A31D;
	Wed, 16 Dec 2026 20:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=iTH19iU3
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKVtaA1525083;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=P0LzvMvsVnTlH
	vOTR51upIiAb4GIpHImyg6aPbrPTHQ=; b=iTH19iU3C76W/N8OlkmzYQXwOp2vC
	5643SloT01QjlDiDISG2bsead8swfqZHnQb/54W7SvWiTK5Bn3bLiXboqg0wf/UP
	KwPy87rmVwkZdldpag+OzARQ8sp46vpsYxdAQzyDt9m74BgHVSjBXq+XVTnY99Zr
	Qmrafo8YARypyuKwsGDglo4k2YzM+sSoXAEqOQUkVKxubuE0ZeUXzSiZRagvbqnQ
	H2WIaPYJ/XV8TmAoX67+dxImsVVcFf2hVmD0C0akj8Wq/Od4wSni+jT94zqTw3mK
	T3wKm1Ag9TaPfyo6aFYoiRNpTdVGIcBl+k44X4MX7m8p+NmCgroDo1hIw==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwtxuphy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 248E6800465;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id C240D801632;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 285A927C066; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 12/21] x86/platform/uv: Remove the unused online-cpu count and uv_cpu_init()
Date: Wed, 16 Dec 2026 14:55:32 -0600
Message-ID: <20261216205541.11290-13-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: C7TiAp04zKVQcSpPO3jAZF0Tm9G8ol-r
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=MvuuwTCpAAAA:8 a=Sjalxch6h730UkZcmQYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXz6rFk+NaE4on
 7xkMBYrcRgj36AKUciBgXmHWgAN4+vEy1jr114w3kzUxft/bV1A66BQJg1PTHud2Jl9BfZFNPW7
 vSh7ZmPd5+wDEy4xmM2KK1FW3lhJMS7IrMAYNGYFZdR7KdZrJOaSuAjRDynu7jEnyCXXn1/F5F6
 3+nP04sKWS4HgCP8JdHg0F5V5se6P7c4rtiPfrrLXcgIO6koFz3FJMZ5esQHVwyledSm7RC4MSs
 gDzlodpgmwxJMoAhyriRWSlKevif33qy4euGwFGpQpuo8QWdTjApkAqkfWm0UvZ5823G8Pkcnry
 6t0FR9cECn8QKHFeDX9RzeSKxXIyCtp8ESPA/4gAyPKeboeOBHhQeL3C6BlR6EkN39ELZyP6k8f
 PSn+GA/TetPM+mQjvXgtVfxzPjxO1c1C7LvJQ2CaKYbxOUHgBpayYGTvV8I0OhqhIpWepkQn6E9
 k+sNzxqlaJrK2kKxrgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX6ecpe8iHlKpe
 LLIAUh2IFGM1mAUdV7YWHrTkP6+YQWuG+kuPFyTGisXWUsj1YCyuX8HRjpE9VH52i7T86VJXmLB
 9W+WC/5S6NNz1siUdjiwO2TzYm2acpE=
X-Proofpoint-GUID: C7TiAp04zKVQcSpPO3jAZF0Tm9G8ol-r
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 bulkscore=0 spamscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

uv_hub_info->nr_online_cpus was there so that a driver could ask how many
cpus on a blade were up, via uv_blade_nr_online_cpus().  Nothing has called
that since the SGI XP and GRU drivers were removed:

  commit dbf69afe320e ("misc: sgi-xp: Remove SGI XP drivers")
  commit 85de4712bccf ("misc: sgi-gru: Remove SGI GRU driver")

Maintaining the counter was the only thing uv_cpu_init() did, so it becomes
an empty function.  Drop it too, which removes the last UV-specific hook
from cpu_init() and the <asm/uv/uv.h> include from
arch/x86/kernel/cpu/common.c.

Note that the counter was never accurate anyway: it was only bumped on the
way up and never decremented on cpu offline, as the "hotplug not supported
yet" comment on uv_cpu_init() admitted.

The number of *possible* cpus per blade, nr_possible_cpus, is still
computed and used and is unaffected.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv.h       |  2 --
 arch/x86/include/asm/uv/uv_hub.h   |  7 -------
 arch/x86/kernel/apic/x2apic_uv_x.c | 15 ---------------
 arch/x86/kernel/cpu/common.c       |  4 ----
 4 files changed, 28 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv.h b/arch/x86/include/asm/uv/uv.h
index 648eb23fe7f0..b53c779d1cb0 100644
--- a/arch/x86/include/asm/uv/uv.h
+++ b/arch/x86/include/asm/uv/uv.h
@@ -26,7 +26,6 @@ static inline bool is_early_uv_system(void)
 }
 extern int is_uv_system(void);
 extern int is_uv_hubbed(int uvtype);
-extern void uv_cpu_init(void);
 extern void uv_nmi_init(void);
 extern void uv_system_init(void);
 
@@ -36,7 +35,6 @@ static inline enum uv_system_type get_uv_system_type(void) { return UV_NONE; }
 static inline bool is_early_uv_system(void)	{ return 0; }
 static inline int is_uv_system(void)	{ return 0; }
 static inline int is_uv_hubbed(int uv)	{ return 0; }
-static inline void uv_cpu_init(void)	{ }
 static inline void uv_system_init(void)	{ }
 
 #endif	/* X86_UV */
diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 801a507d6edf..422e6ad01ffb 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -173,7 +173,6 @@ struct uv_hub_info_s {
 	unsigned short		coherency_domain_number;
 	unsigned short		numa_blade_id;
 	unsigned short		nr_possible_cpus;
-	unsigned short		nr_online_cpus;
 	short			memory_nid;
 	unsigned short		*node_to_socket;
 };
@@ -572,12 +571,6 @@ static inline int uv_blade_nr_possible_cpus(int bid)
 	return uv_hub_info_list(uv_blade_to_node(bid))->nr_possible_cpus;
 }
 
-/* Determine the number of online cpus on a blade */
-static inline int uv_blade_nr_online_cpus(int bid)
-{
-	return uv_hub_info_list(uv_blade_to_node(bid))->nr_online_cpus;
-}
-
 /* Convert a cpu id to the PNODE of the blade containing the cpu */
 static inline int uv_cpu_to_pnode(int cpu)
 {
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index 22dc31b29dc6..2d7a05683ef7 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -1093,19 +1093,6 @@ static int uv_set_vga_state(struct pci_dev *pdev, bool decode, unsigned int comm
 	return rc;
 }
 
-/*
- * Called on each CPU to initialize the per_cpu UV data area.
- * FIXME: hotplug not supported yet
- */
-void uv_cpu_init(void)
-{
-	/* CPU 0 initialization will be done via uv_system_init. */
-	if (smp_processor_id() == 0)
-		return;
-
-	uv_hub_info->nr_online_cpus++;
-}
-
 struct mn {
 	unsigned char	m_val;
 	unsigned char	n_val;
@@ -1687,7 +1674,6 @@ static void __init uv_system_init_hub(void)
 		new_hub->numa_blade_id = bid;
 		new_hub->memory_nid = NUMA_NO_NODE;
 		new_hub->nr_possible_cpus = 0;
-		new_hub->nr_online_cpus = 0;
 	}
 
 	/*
@@ -1749,7 +1735,6 @@ static void __init uv_system_init_hub(void)
 	uv_hub_info_list_blade = NULL;
 
 	uv_nmi_setup();
-	uv_cpu_init();
 	uv_setup_proc_files(0);
 
 	/* Register Legacy VGA I/O redirection handler: */
diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index 7e4eb704fe70..de1db1702959 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -65,7 +65,6 @@
 #include <asm/intel-family.h>
 #include <asm/cpu_device_id.h>
 #include <asm/fred.h>
-#include <asm/uv/uv.h>
 #include <asm/ia32.h>
 #include <asm/set_memory.h>
 #include <asm/traps.h>
@@ -2516,9 +2515,6 @@ void cpu_init(void)
 
 	doublefault_init_cpu_tss();
 
-	if (is_uv_system())
-		uv_cpu_init();
-
 	load_fixmap_gdt(cpu);
 }
 
-- 
2.43.0

