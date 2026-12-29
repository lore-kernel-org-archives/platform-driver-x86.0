Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.254.4.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575193;
	b=j9ibLiDvdtupl654dsaAFe77o/DRx+3DtMklgkky3/mI5gFY1D5hyCL0rR9tsPbsPyR6
	 j+q6mRVqFTwQmm+jA3TDX0wQpCTsKZ8sRx8XKrQrEueQzS5pwaB8qlTvClICmKLhTERUT
	 KZiqhmlhxg3UP/x8RAjUozcRR/V+keTd0Y9WTDSmsIsGtJb9WzynB0KMAFfTWXtnJOeTc
	 TWYXCD+vwrfpP5I8zk0Yev1rW8nhoZtmHVQcTdjKJBvLNk3BvqMh0drO2HHmVa6WlI85D
	 pV1N6ZXhJL3mA65h0uX95XazLTaDnVI0nyzPHGtY6chs7EP2j+TPuHaQMJJrRnZxKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575193;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:Subject:Content-Language:From:Content-Type:
	 Content-Transfer-Encoding:X-Con-Id:X-Con-U:X-Originating-IP;
	bh=bfVXJDRB+y/VRfOjpmMfUOCGSvph8edW4JubgHERis4=;
	b=seqFLRAD0tPxUsf4MZVZSa50duIjSKAeF5DqLwowWKKOhSEJ7JcwsK4rULwh8zKLf/2r
	 7wqqTihrOLcyua+SfMcDxBFVRk7zeKA83VhWiau4J8Wa4FumZSr5O2yBKpW/gceY+H1Vk
	 gRlFcyzKorYD3BkfJZqrhfGT7PvfvB6yw9tSVc0wEiNZ3T1jF3OFH553ENpXrYrvUi6dl
	 ls6y/5PTJoebweXK/VDLc59hCFEepBkYDJX0vw4HKhzK9y1SxI9pxK40TlVRvTM0PkCG3
	 kWsFUQEI4hqjYa24J5tGxwoH4qgpcE5KEhOuZOJikVkr3Y1rjdi9p6rtwIM9Uy14hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thunderberry.de;
	spf=pass smtp.mailfrom=thunderberry.de;
	dkim=pass header.d=thunderberry.de header.i=@thunderberry.de header.a=rsa-sha256 header.s=blu0621590 header.b=nw8i07Cs;
	arc=none smtp.remote-ip=178.254.4.101
Received: from ms-10.1blu.de (ms-10.1blu.de [178.254.4.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B245606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B245606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thunderberry.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thunderberry.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thunderberry.de header.i=@thunderberry.de header.a=rsa-sha256 header.s=blu0621590 header.b=nw8i07Cs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=thunderberry.de; s=blu0621590; h=Content-Transfer-Encoding:Content-Type:
	From:Subject:Cc:To:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=bfVXJDRB+y/VRfOjpmMfUOCGSvph8edW4JubgHERis4=; b=nw8i07CsuQcdJ2b3br8nyq4u5k
	rSgBj9UIGQTeN3ADEYZ7FhhbEk36JrObNGJar40nSryXn5ED5ZUpdk8XVIL6s9evFKm+dwLxpYI0P
	aPgT4EnnG+iQGvk3nn0/M48zRuC87/cdbGBrs6kHHm/BdyY5aO1Qo+6oAxD21pzMFAFS0snyhWZcR
	RwkZnTV4Aqet3peJFV2uF6SwQd3C2IOc2l9gEGhqztxmxpDid59XidJmOb113RG7ptOCMpvdP+4+p
	VQzcXk8m9eRBULSep8sH/d3R+GM0dNdS0rkGy1puEhkd0GKkDvVvm29movd067r3ErNNxWA+BBeFG
	QpMGNorw==;
Received: from [89.183.127.51] (helo=[192.168.178.72])
	by ms-10.1blu.de with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jan@thunderberry.de>)
	id 1xidZ9-00BNRG-HY;
	Tue, 29 Dec 2026 21:13:03 +0100
Message-ID: <0a6d99c5-282c-491b-b8d3-d58c3039bdce@thunderberry.de>
Date: Tue, 29 Dec 2026 21:13:02 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shyam-sundar.S-k@amd.com
Cc: platform-driver-x86@vger.kernel.org
Subject: platform/x86/amd/pmc: Lenovo Yoga Slim 7 14ARE05 (82A2) needs s2idle
 NVMe SMI quirk (11 s resume delay)
Content-Language: en-US
From: Jan Hartwig <jan@thunderberry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Con-Id: 250147
X-Con-U: 0-jh

Hi,

the Lenovo Yoga Slim 7 14ARE05 (82A2, Renoir) takes about 11 seconds to
resume from s2idle. The time is spent in the ACPI _ON method of the NVMe
power resource. This looks like the firmware problem that
amd_pmc_skip_nvme_smi_handler() already works around on other Lenovo
machines, but 82A2 is not in fwbug_list.

System
------
   DMI board vendor:    LENOVO
   DMI product name:    82A2
   DMI product version: Yoga Slim 7 14ARE05
   BIOS:                DMCN44WW, 03/17/2023 (EC 1.29)
   CPU:                 AMD Ryzen 7 4700U (family 23, model 96)
   NVMe:                Samsung MZVLB1T0HBLR-000L2 [144d:a808], fw 3L1QEXF7
   mem_sleep:           [s2idle] (the only mode offered)

Resume times
------------
Time between "ACPI: EC: interrupt unblocked" and the first amdgpu resume
message, from the kernel log:

   kernel             IOMMU default domain   resumes   delay
   7.3.9-1-cachyos    translated             4         10.92 - 11.02 s
   7.4.0-3-cachyos    translated             24        10.81 - 11.07 s
   7.4.0-6-cachyos    passthrough            1         0.03 s

The last row was booted with iommu=pt. The kernel package was updated in
the same reboot, so I have not isolated the two changes from each other,
and there is only one resume measured with iommu=pt so far.
These are distribution kernels; I have not tested a mainline build.

Trace
-----
7.4.0-3-cachyos, translated IOMMU domain, kprobes on
acpi_ps_execute_method(), shortened:

   10207.571431: suspend_resume: dpm_resume_noirq[16] begin
   10207.583214: method:     \_SB.PCI0.GPP5.P5NV._ON
   10218.491192: method_end: ret=0x4001
   10218.491205: method:     \_SB.PCI0.GPP5.NVME._PS0
   10218.493410: suspend_resume: dpm_resume_noirq[16] end

So P5NV._ON alone takes 10.9 s. A probe on acpi_os_sleep() did not fire
while it was running.

Firmware
--------
 From the DSDT:

   OperationRegion (PM80, SystemMemory, 0xFED80380, 0x10)
   Field (PM80, AnyAcc, NoLock, Preserve)
   {
       SI3R,   1
   }

   Method (_ON, 0, NotSerialized)  // _ON_: Power On
   {
       TPST (0x65D0)
       If (SI3R)
       {
           TPST (0x65E0)
           M020 (NBR5, Zero, Zero, 0x04, (NCM5 | 0x06))
           M020 (NBR5, Zero, Zero, 0x10, NBA5)
           If ((NBR6 != Zero))
           {
               M020 (NBR6, Zero, Zero, 0x04, (NCM6 | 0x06))
               M020 (NBR6, Zero, Zero, 0x10, NBA6)
           }

           APMC = 0xE3
           SI3R = Zero
           TPST (0x65E1)
       }

       D5NV = One
   }

APMC is I/O port 0xB0. My reading is that the write to it triggers the
SMI, and that clearing SI3R (bit 0 at 0xFED80380) beforehand would skip
it, which is what the existing quirk does. I inferred this from the
DSDT and the timing; I did not trace the SMI itself.

Suggested entry (not compiled or tested)
----------------------------------------
	{
		.ident = "Lenovo Yoga Slim 7 14ARE05",
		.driver_data = &quirk_s2idle_spurious_8042,
		.matches = {
			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
			DMI_MATCH(DMI_PRODUCT_NAME, "82A2"),
		}
	},

I suggest quirk_s2idle_spurious_8042 rather than quirk_s2idle_bug
because this machine currently gets the IRQ1 wakeup workaround through
its CPU ID ("atkbd serio0: Disabling IRQ1 wakeup source to avoid
platform firmware bug"). As far as I can see, amd_pmc_quirks_init()
overwrites disable_8042_wakeup with the value from the matching quirk,
so quirk_s2idle_bug would turn that workaround off.

A similar delay on the same model and BIOS version was reported in 2023,
without a cause being found:
https://discussion.fedoraproject.org/t/lenovo-yoga-slim-7-gpu-error-amd-renoir-waking-up-from-supend-delay-up-to-30sec/82654

I can provide the full trace and the ACPI tables, and I am happy to test
a patch.

The measurements were taken on my own machine. An AI assistant (Claude)
helped with the analysis and with writing this report.

Thanks,
Jan
