Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554212;
	b=cg+ZUGFw9N6onK4r2FuH+uRWMJzcX29euka7rfDyC3/LSL3AU/OYcT0qjOngde19PxbP
	 NSE5OyQ43nENCMZIlGuqjGqu2Ul7OB9HdZGo1lrWoP8sj4oLSDrjOh7J7en53uG9myIQH
	 qcpCWJKMaP02X0xQXNqmXElu8Cv0XHSgy14aX+Bfm+xQjdcD1aK6sJB/FK8G7oTbwFi+N
	 h/AxTduPQ0Pxp9J8XopdwUacXpz+bPQMiHcdZtRrF/zXCCKfhBorWrvYRBz+IVw0xE6GT
	 VQsiyF+DwC8PCAv9nBxcI2ehxMiQGbwqwQGdkCy+Ub2K1LbnguvBoV2UiQ2zFYBUc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d46fqvTOmxeUNySO50jaaAgG9YCqrQSaK+EqPvCL46U=;
	b=VAANQPmFuwHdfHG+uyCarNYwN0aKcUDkCgg/nxOlQmqmjnm23dCA7ydQWn/IFqQ8ZGjc
	 0GUAvQRg8dvLqff8pBH5/oG7R2nIPIdOH5k7g+FCHUe+l+WaxA25fI7U+N2RurAeyFuP0
	 OltdDgsA40nZh/C+WaFeRigkH0lku+sXyQRrSPJN4LU/X9nsZNpNdb23OT00/OX0jxbDW
	 I/q+k672zE5htH2EHt/VjroZP0Ik0BbRxABwN4lSXaI2QVZV2mRKgfK3oJX4vxOPtSGq3
	 g+ywQ6e76gGKbzPA0U6a551wLQUVI2izTKSUlgSKoRm0pmvCyX3F/yitXY1ZvnrI3tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastien-wald.fr;
	spf=pass smtp.mailfrom=sebastien-wald.fr;
	dkim=pass header.d=sebastien-wald-fr.20260707.gappssmtp.com header.i=@sebastien-wald-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qp+CazsB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8F8606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sebastien-wald.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastien-wald.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastien-wald-fr.20260707.gappssmtp.com header.i=@sebastien-wald-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qp+CazsB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso2127827f8f.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastien-wald-fr.20260707.gappssmtp.com; s=20260707; t=1798554210; x=1799159010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d46fqvTOmxeUNySO50jaaAgG9YCqrQSaK+EqPvCL46U=;
        b=qp+CazsBq4/b2/7GcCgupQYyRKswbLblcf9EIU9uHLkAIE7w84OTuP+WgCqNPVyDwG
         2fCoRaYfnDOqpex5Pgol/2XLHMa5z5gkltp/GgmcKqrSnJxlRokCCASAvVc6pP01s9Oe
         r8FvvdLKIBj7xGEvoIalcYR4Lo70O+H6SVxGOdf5WcFtuZvmYnp4Ck7FM3MNjg02Dszf
         WxoqYvLFNt/kGsvJUxYpYB8NPveNlq1iGmg64GkMj69GD9YZV+4TDeQmiyy32gp/WtmP
         GXUHxQWNBCua9zTUQcEwEvCc0Iywk+U5uN1MRQveE7kGZKjW4Gw83oNc7e7t6yfZF0Gu
         pLKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554210; x=1799159010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d46fqvTOmxeUNySO50jaaAgG9YCqrQSaK+EqPvCL46U=;
        b=jI3O5GMkYVCiBL9dw3ZaI6K2paPvbu2gH9HSjiO4tnV1GGbATEedKGzCOk3stxujnv
         iehE/oBy/WBOJyDVs0yLg3v1xm54fKbwUjuobdS/qkl9aBTor0okuYvb8FBKrVcxn5DK
         1WBapW8mE7CfU//0lJx63U1lFnBwur1jM+Rt4y9x4cwaKexAMpIeI2zrkzzeoPBQSP/W
         3OT7VuGHOWhccy05ScVZbTCQTGx2Djp1kKjo2cO7ZYratfL6/N8223pKErbetyuvPw+Z
         YRviR5WDhHjUOYpM8lrs2rPiXDgDQ1ZNBVZAlJJxYH1Ux3SXwL7jqmFrE2jxCMtxyYln
         r1pg==
X-Forwarded-Encrypted: i=1; AL+hErFC/X7rPfZhiPaRfgf6K9IBghPTuLbr+D2hM7veWvMHe16pt/UDtaqtu3/U906d9sP4pjP010uILSRp8OwKa6UOccfa@vger.kernel.org
X-Gm-Message-State: AB4q+uG7lI8wOo9k7Q2CNKRvJQ4ebV2ToT7QpbgbEf8WXpOYHc6TlL7F
	b9G4BvxA+XowIVWp8k37om7MQEeLUrr6kt54NFHxfSOre5p+3ro5fEO+B25Turztozn/
X-Gm-Gg: AZFdTZdfhqrguF/sId6SgCvIFayEzC+ggeAPZw0HpMtzVWRWU+Xg8Baw8n5Lzgai4gc
	eZt8ZUggvaIhsZJRERg7aQT69Cr5RZ1EFx+EYmSwCFGxIc7Hca7U+L2TRzgGWdPIL6ARYwXG39z
	hI+Z+a98292iQSNzaf3TSA/WtZtzodLfaC3HnHwfNrbrSWII/TiUkIwk2eOntAOLFpdTvHDekP1
	jV1Ktyn7+YYIck+pWrAkDSWtqhEC5g1eb5kwBrX0mOadc62PTTIYEEeNYgOTFp9t8wyXXhByu0q
	SgkCMpB0FqGbZRtCLzzOAjYs+lwMbuYpx4z3/rhx0L292q+Bykiu7Ohi6B9xI+8TO0tTeMJHgjG
	HDiuhus2gb51KwWwvx6nmJkkQOprhYGJrcoCrAOGt+5Ywm22W/cAunP7UHBraZDOiJTB8yk5p+U
	CnnVLWKcWe0Qk1K+8Iqlk4DDmo+v7j0O7qFRPdJve5CNtBA6HLjEDlsJaXLz9UDuMZhchQgnDaO
	fNB5lxMS9lF02vepJozZEJH/VuQHXl08JO+rMFM0FyxfpnjpvNnzMwUzuwKLPZQ4NOr6/NNQSXd
	rHAib78hdbMiUgbGBzpsUXCQOUQ054XMhfBt2Vv4vfT4usmoys0VkRECMhYhZW4ZxaACdr+Ufky
	YvsviMjBMJ/rv8+nBBnsYL8GSa/4JbvAZLVYP1IDWd2g65Fsi5fko9TeLocEAa32ypSs+n6c2VP
	mg16YifwqbyAKfs2x3AvNRoQdN8bqN/tBCdD8rtHdll9lh/6JmQx2E
X-Received: by 2002:a05:6000:2409:b0:4f1:5075:9725 with SMTP id ffacd0b85a97d-4f1507599c4mr23074836f8f.29.1798554209885;
        Tue, 29 Dec 2026 06:23:29 -0800 (PST)
Received: from omarchy ([2001:861:39d1:56e0:72f0:5499:af72:41c5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm61524812f8f.21.2026.12.29.06.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:23:29 -0800 (PST)
From: Sebastien WALD <contact@sebastien-wald.fr>
To: Nikita Kravets <teackot@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: msi-ec: Add MSI GS76 Stealth 11UH EC firmware
Date: Tue, 29 Dec 2026 15:23:25 +0100
Message-ID: <20261229142325.96796-1-contact@sebastien-wald.fr>
X-Mailer: git-send-email 2.98.0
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

Add EC firmware version 17M1EMS1.113 (MSI GS76 Stealth 11UH) to the
list of firmwares handled by CONF14. This enables the battery charge
thresholds on this laptop.

The out-of-tree msi-ec driver already handles this firmware, in
CONF_G2_2, with the same charge control register (0xd7) and the same
shift mode, fan mode, super battery, webcam and cooler boost registers
as CONF14.

Tested on a GS76 Stealth 11UH with BIOS E17M1IMS.119, with this driver
built against 7.4 (using the battery hook function names of that
release): the module loads and reads the thresholds already set (70/80).
On AC power with the battery at 78% and not charging, writing 100 to
charge_control_end_threshold reads back 100 and charging starts.
Writing 80 reads back 80.

Assisted-by: LLM
Signed-off-by: Sebastien WALD <contact@sebastien-wald.fr>
---
 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index aad2fbdda..fea362803 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1140,6 +1140,7 @@ static const char * const ALLOWED_FW_14[] __initconst = {
 	"182LIMS1.108", // Vector A18 HX A9WHG
 	"182LIMS1.111", // MSI Raider A18 HX A9WJG / Vector A18 HX A9WHG
 	"182KIMS1.113", // Raider A18 HX A7VIG
+	"17M1EMS1.113", // MSI GS76 Stealth 11UH
 	NULL
 };
 

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0

