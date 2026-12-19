Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665453;
	b=qNLPkQk67rtSjXu5XN8pNbrDZLp2J73umpVjS3NKnmOZiFtROZ1qfsR3OItEI3l7Of0V
	 xBE1dZ5CHD0EkXktGNTnbdniB09V6oG1ni3IW6zTUfFRvsg17VioF0ypodpUq/JW7iLML
	 oXMZ9XDbx+iso8eRNsDbeq7d0YP0biiQGNarN+N04mV4k4tvxxHv/x9kYjt4UJN6J4m6G
	 nLxfh5qcYS75jV7RJpKgmYN0JC4fyh/nb3OFLhVPB9whav9UEczvrom4j2qFsMiTteQGP
	 VmUfSnJtlMhNBC9JBPAPgjiHqgc4QWgNng+kHRrvNPBVCmLhHF+OF7Y1fkf/J0ybyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2OaGuFtVidB0gtl9UJDHQrQ42Q+sVmt72gbH2TflmSI=;
	b=DWLbzVCegHRye2zxo+1Ux4iAwhZPXYXClHQBqLQc3rkjfZaDneyU1O1U1v/P1b9wJFHV
	 NJrryuHEPAt0iK3DvYKcnjToBe3mNxoAS8rlS9IJezfYFxAGqxFmFKzzgF6GH0H1m3L5L
	 rVlfo/xMPsXD+5Up721fVAgKdYmxytzPWAfVtUm6doXYl2Liv5pWew+ox7llHTvNsy/dp
	 N2k9poA+2ShMi7syoI15CJxXPKutiqLnJUGSQcJmoGRnPyw0blvoWg7yYjf+4j5QBvVwX
	 FVzJNxbIPwpvQecONFGhW2Lb7BSa0OLgqp576XehGQIpgwOhclI2vwdKVs2pXhr1VPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeUJAKzc;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F8F606A331
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 07:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F8F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeUJAKzc
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53bb01f69so15508555ad.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 23:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665453; x=1798270253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OaGuFtVidB0gtl9UJDHQrQ42Q+sVmt72gbH2TflmSI=;
        b=jeUJAKzcxl+5T2mJelUEGIGKZWZVSk0lMiuMJubjvlhNe6vqd2jdWYnBuoxXo4X7s8
         YmiL9Oto3tyF0GIlP2P1m7VCPcSJT195oXinu38v2uQmbFqBycF0LpJQ4If/lGfzhtZN
         1OJ/PnY5PZ3TPnOYPPwDKkj602raggwRYIsbJQyXq91r7JeJP6xr0+IcbmvC0nna1zH7
         LHlO8+3f9ykLH6ePzBtspF2TWBwbdXwy0ixhk66u5WBaU0BqzPOy/tFK7zMYoxlgWAUR
         DsI+fQ1iplcNY4HtjYEF0SXe6ESLwGnbf0I0tZt2+PLDHlHDgm3mRxcnVO7+ToaiJg7u
         XErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665453; x=1798270253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OaGuFtVidB0gtl9UJDHQrQ42Q+sVmt72gbH2TflmSI=;
        b=YFVuCsko9dDn21Ha4BxthLkn6YscSVhfDUxzV2j0Nsy3rsV+F9GOFLRHjZvq5ndv5l
         HijIiS1AIRmgpXsZfPPEgv7wkKQZ08GIe8mNEV50BXZepPmcnE85hrONmhg1rZgOcsK5
         SIeQpym44TFWLetw45Y0+jccjN6nNIIjqBUbD8uUNyKsOc5CiZFK7ZC+ewWRpupFMHXa
         OBs+41sRYbyL9YmHlEppHDJBkprdOKjvl/7d0HZ5TMRxQW4RvGH7wk76TPv0sQKQ51ae
         ktsDrOpCy1HMKi0EDGt+zVcy7vyOQqMiHJL1bb2Xncz2crPmXIqK/Ylj4rP6lqH89dcm
         AQmQ==
X-Forwarded-Encrypted: i=1; AL+hErEc7c9VTAtdsuM5+wRKKfWEIYLVCgx3kzmCOtpLQVLnr9iDeJiIucKqKG2mUTILJbMMn3pebKIq+tfUZq+VCVflTD/Y@vger.kernel.org
X-Gm-Message-State: AB4q+uGXOHCv6x2+ZWS0MmMaySGuEwtTdqeQMq0I7UIDh4aJbZ+NRrJG
	w65Xq62u2S3D8ni+cuCljtbT5uUkn613TzJf9XvmVYM+FUhht4Tr2ZNhzslTojT9
X-Gm-Gg: AZFdTZfKZmJgKwUSaKiI349LOFLcpfYeBPPFhdvYc09+XWx2QgblA1QDVG6nrDj1y57
	W04TIxQ4l/ZcETGqDe0k6zdnj9FYv+CvxHXAuX9dRXgx1AnV4RUvwhUwut9Age4zw2F7dZTN6QR
	WOX+COUbUSeYNnrRqErgNogtrW7yO+aJAeHM6sU5U2XFWQZjYx0RtR8YgCev5rDRdDE59J8eaCG
	1m1AX0h3AcQaIrqokQv0x5wxGfJ6XLJUPLMq4WRHrO//ep9wFtdkSqo4yCOLbgZHnn+eddC2thI
	L03VvIg1bSnbRjype5cwbZZa/4ctTYrXm0tWkEGtzuxieUPLvYBffIGIOMA+VYjxBPNjqSCl3q2
	GKR21eAp9lJ5kbhieYkP7fYBzUN6cvnvdKHUS9noBox1L3wF5sljLn/THSVskHl3xRAEvVEJ9OZ
	dfoO/TagWomiB7ijyVOYuQuJEALG0TAx1FTe2UXkxpYy75KVECnmgsA48XsLHDOK9OWaWsHbrmF
	OHx4lSJjLUc/HYCSD66m5skpBi6G83y7Bmv0X5fRg5XmTemsV6yPMEIMeeWItC+9lNE9eFwpEBi
	pozrJyeHDa0AwAMCc4f7WHVoRclljyi9agnGBCyB+AmkUTk4Fcwzwdqy1n0jHdqN4ehTEqUA2QS
	RaC+a
X-Received: by 2002:a17:902:d505:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f591074057mr7130895ad.60.1797665452655;
        Fri, 18 Dec 2026 23:30:52 -0800 (PST)
Received: from Arvin-HPi.lan ([2001:56a:7f05:d500:1ff7:8f3b:ff4b:969d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm627943b3a.32.2026.12.18.23.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:30:52 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: alirezaahani1386@gmail.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	krishna.chomal108@gmail.com,
	Arvin Sonuhi <arvin.sonuhi@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Ignore status bits in thermal profile query
Date: Sat, 19 Dec 2026 01:30:40 -0600
Message-ID: <20261219073040.97513-1-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261021223430.26229-1-alirezaahani1386@gmail.com>
References: <20261021223430.26229-1-alirezaahani1386@gmail.com>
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

I tested a backport of this patch on an HP Pavilion Plus 14-ew1xxx
(board 8C31, BIOS F.16) running Arch Linux 7.3.9-zen1-1-zen.

Before the patch, reading /sys/firmware/acpi/platform_profile failed
with EINVAL. Tracing hp_wmi_perform_query() with bpftrace showed
that query 0x4c succeeded and returned 0x00001001.

With the patch, the same sysfs attribute reported balanced. I also
verified switching to performance, then quiet, then back to balanced,
reading the profile back after each change.

Tested-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
