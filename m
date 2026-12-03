Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285371;
	b=NIvHgmuZOCuP6qbMYKskPpxymRg7nGmpm4AHJ5VVMBcXqaUft0y12/lGx+6Ycol4wLQ3
	 ZNxz44JIP493zr95q50OT19OuGgTbCx/zAwIVMsIzmUG1Rk7I0Y739MkZi/kAK3idgtEv
	 jQymsHxmlu2Milqw8uS+P/BUpALzJug93hppwbkPlweKxGqFOC+hApwR5hrR+0s3RWjJg
	 XaH9fDwdFhTYCXmBetqUl/lHR1WE0+aTElGcoEQ1zJDB3nlN/j7ZUHDf8ZFSJBFDbQ6yN
	 iyVT5vHNuH3P8ZwT3fwZtXeUEyGTMwlMR/LtZD6Nt9lHN9yrJWWsq0sztPW1uM17SiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4qOWiwAXSugL5/IU25UlH/SS/jM2Tnv8vU71JK6p+XU=;
	b=HVN3/Wreqb8moKcKWe/4KdTrIVaJXI2VvV+fM4WMj6stvL+UWU6oNr7/pvlLLS63rGDy
	 t+newTS1YJuRj+arYIkth7wrpRl+7nV39eFONeEnI/3KSGZlpCR+GK68Urgf6wVptNG7J
	 R8FZXOM5SYT5eRu6gZxqpJ7QEJuwpozS6REPfGhYioM0jvuqb34ayBhxdgkk5ZlnaoF8E
	 KbLj3rAhigLdcEAt5YojMO5Hy1TVeOw4nM6lBHMmN4x4x7yECYGV3MiSHqY+6ThoDs1+W
	 zE4pCBvgVukf6yZoDpwomu38aAEgioBLRrjtM2mHX3whp/Tp2i6k40ogqbmxfT91nIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djzb2dsy;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 61905606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 08:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61905606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djzb2dsy
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so458757b3a.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 00:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285369; x=1796890169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qOWiwAXSugL5/IU25UlH/SS/jM2Tnv8vU71JK6p+XU=;
        b=djzb2dsy2HPU21/qeC6qHW0vSou5Td449N+2pplLF9hTwMC4XgmNeV7FOVeiis7XEf
         YonO8UB+aBAtjcJiLDh9+QeenRYGGgllpxiGxyRpqepblujzCR596RCOG5/3VjKq3XVv
         eG6LUv9MO4SJHQ+viUz8sscneBm6rB7knk8Mmi4nZDNlgohoKkEvvua3lzMA8hTfQZJJ
         94O1yBaxFTuKkna1IwuKY69jIYl6U+ubpNnEY/P8K4jOVJr/Yvf3UYrCqX1EnbGb/JCm
         7RdAz9B9T8VnJcg0XBly75SSxU7BgAl6AiohMpkx3D8menMxdzuc0Oc8vNOBE7hoza0u
         9kKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285369; x=1796890169;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4qOWiwAXSugL5/IU25UlH/SS/jM2Tnv8vU71JK6p+XU=;
        b=vsVbJcFhEc+IDWXoWgdzD1CxzP9Qb7UHGs6Ukry5aMypNGrn6iyQO4DgHJ1z68YmC4
         p7On3Wu0cLhp39VoG1xaK7xMdB/1AoGV+V1OG9JXp7hA0yeQSot0Et+u9K8Na8kYf3I2
         3wXyXIqmedcqouiV+ZAqZ7+M0zm+kKQj1M7zLV8OfWQ413ISCQzjZ346/RKsEza2ycbJ
         U6wGDrqYh3clbf7dMvqO3dZmkjLywIujB1qrqHv7s3BmIbcKcRe2zBvhX1pvf0dCE58b
         4VB7rqUQyOGQvCazAnaDDUWpjJODfV72zwlYdoXOIEWqB6QnVJsojVicr62r7mMn+hDt
         d3LA==
X-Forwarded-Encrypted: i=1; AL+hErGVPnXZuZILUIHqENnB3J6RhchaExVzNltZ2K53jTARhTqmr9yBLRMRGYH15iKfrsdZu8K/Gyr+qa/h/rP3R1ce+MRz@vger.kernel.org
X-Gm-Message-State: APuU4Z+koGQtZltf8oT2w96B6rJZa6mM7i/I0GhVVMfbr2sfl/hUdbcU
	IOEy1OY1y1WGlOopJU64kckaTJZfjQpYNIsoZUvsRkEjMyOitAV7cS1K
X-Gm-Gg: AZFdTZcMKk7GEzE9p01ELw3xYuqTLHdDxagAdm7v0logqsD/vA1KpZv4FI8TFvIfPmV
	VTP04q8m5bkrOKR66IYdYQYFqdPTuoHfcpczjJzrTe+92mfT/CYHHlj+WPleiYpogF+YNud0pga
	wq6kDxZwRDLSIuUFthuc7H4X5B3pCZPKFqG+xYZxHCaP+fcb1it0B0W5VKsmQxCHqO34bE/K5Hg
	IAMDZUjPboLYCQiENUZp7LaoOaFKNxwMuOU9lUJZP1DPN76yb8yPNZXEaGORWUYFZz8tMdFM/mi
	r3I7/vKfoOv2qw/bhnxRbum3hObbi2U/YyhSQyMRGRg6JVuSvJZ+9rKbkIG4Lyx2dIxv40uWRyP
	Zqle+VkloZf1TcR1ex6dzfEGzxc0syU76p5U2okTGwWVDkmjO1OJHFaFMSsgWOhFNU5/4Fm226d
	v6lKhbHKtsvQfSDL/Y2yYr2SVE5qu7QuFsHK0iorvqiCX8Rzf2xxznfKT3l8fxToCGzToHkAA29
	5NLoTJr011s6Lw+X+iBXweDi1dtftw0/UiTExrg6yRCeDkxgkCABW7GhP/q5yuwEYm7xodj1b1j
	jqGRaRu5xI/v+Bg0pZaq1uKRtfpoRhDyaDOHfIU=
X-Received: by 2002:a05:6a00:12e4:b0:89e:9d69:c0bc with SMTP id d2e1a72fcca58-8dccc20c885mr886947b3a.27.1796285369563;
        Thu, 03 Dec 2026 00:09:29 -0800 (PST)
Received: from dell_v2_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm23430949b3a.33.2026.12.03.00.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:09:29 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Pali Rohár <pali@kernel.org>
Cc: Mario Limonciello <mario.limonciello@amd.com>, Dell.Client.Kernel@dell.com, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] tools/wmi: dell-smbios-example: fix 1-byte stack buffer overflow in find_token()
Date: Thu, 03 Dec 2026 16:09:21 +0800
Message-ID: <179628536137.12336.17075012915006817243@gmail.com>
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
Content-Transfer-Encoding: 8bit

find_token() builds sysfs paths for Dell SMBIOS token files with sprintf()
into stack buffers sized to the formatted string length but without the
NUL terminator, so sprintf() writes one byte past each buffer.  The paths
are built from the compile-time-bounded token_sysfs literal (46 chars)
and a __u16 token formatted via %04x (always four hex digits), so the
formatted strings are 57 and 60 chars plus the NUL, a 1-byte stack OOB
on every invocation, regardless of whether the sysfs file exists.

Size the buffers from the inputs rather than by magic numbers, using
sizeof(token_sysfs) + sizeof("/XXXX_value") and
sizeof(token_sysfs) + sizeof("/XXXX_location"), so the length is provably
derived from the data.  Replace sprintf() with snprintf() bounded by the
destination buffer size and check for truncation.

Fixes: 9d64fc08f6fe ("tools/wmi: add a sample for dell smbios communication over WMI")
Signed-off-by: Haoran Wang <haoranwangsec@gmail.com>
---
Changes in v2:
 - As suggested by Pali Rohár, derive the buffer sizes from the inputs
   with sizeof() instead of hard-coded magic numbers, and use snprintf()
   with a truncation check instead of sprintf().

 tools/wmi/dell-smbios-example.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/tools/wmi/dell-smbios-example.c b/tools/wmi/dell-smbios-example.c
index 1f3e7ab..ff2d400 100644
--- a/tools/wmi/dell-smbios-example.c
+++ b/tools/wmi/dell-smbios-example.c
@@ -26,7 +26,7 @@
  * application they're hardcoded
  */
 static const char *ioctl_devfs = "/dev/wmi/dell-smbios";
-static const char *token_sysfs =
+static const char token_sysfs[] =
 			"/sys/bus/platform/devices/dell-smbios.0/tokens";
 
 static void show_buffer(struct dell_wmi_smbios_buffer *buffer)
@@ -52,15 +52,16 @@ static int run_wmi_smbios_cmd(struct dell_wmi_smbios_buffer *buffer)
 
 static int find_token(__u16 token, __u16 *location, __u16 *value)
 {
-	char location_sysfs[60];
-	char value_sysfs[57];
+	char location_sysfs[sizeof(token_sysfs) + sizeof("/XXXX_location")];
+	char value_sysfs[sizeof(token_sysfs) + sizeof("/XXXX_value")];
 	char buf[4096];
 	FILE *f;
 	int ret;
 
-	ret = sprintf(value_sysfs, "%s/%04x_value", token_sysfs, token);
-	if (ret < 0) {
-		printf("sprintf value failed\n");
+	ret = snprintf(value_sysfs, sizeof(value_sysfs),
+		      "%s/%04x_value", token_sysfs, token);
+	if (ret < 0 || ret >= sizeof(value_sysfs)) {
+		printf("snprintf value failed\n");
 		return 2;
 	}
 	f = fopen(value_sysfs, "rb");
@@ -72,9 +73,10 @@ static int find_token(__u16 token, __u16 *location, __u16 *value)
 	fclose(f);
 	*value = (__u16) strtol(buf, NULL, 16);
 
-	ret = sprintf(location_sysfs, "%s/%04x_location", token_sysfs, token);
-	if (ret < 0) {
-		printf("sprintf location failed\n");
+	ret = snprintf(location_sysfs, sizeof(location_sysfs),
+		      "%s/%04x_location", token_sysfs, token);
+	if (ret < 0 || ret >= sizeof(location_sysfs)) {
+		printf("snprintf location failed\n");
 		return 1;
 	}
 	f = fopen(location_sysfs, "rb");
