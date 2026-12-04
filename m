Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389793;
	b=MIdfaIN1Km0L8cIz2yNlVIds25cS7mp1iH7+75UcBEt56D8lmtGecg73VgmqXmyOOA44
	 fa0+9c5jFKyexc68DO+hyzCHg4pNX6l75QYyzR2i+O+h/Pk/GpOfBq260G1zv8tIT4DLg
	 A/RoXzEidv4jsPph/1iy6j7lJjlM/e9ccnTRZJEalS+aB4UoKWN/GveeV/qTJoXINIQ4A
	 fjn6yQu66rBxlN9AyWEAo3vIOjwEvEM9ZVCwzjmVp9YyGTWktarCHEdNBasAD+NFN165t
	 9BCNHfZvQz61H779VABSZMvSBCyXVMJql0+kVCKl6o6Yv5FDU3xN/7YReoyqrD/Qf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389793;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=VVb1ag0HpYS/US3+QtAIdkvNxkE0dGy/qCMVYeDrl3g=;
	b=hs1K7xQgvHrWKu7E4+X5kPkmmpf43OLC+Mi2Rmt+JYIF8CNd+KB5iECX6OU5TFeijpUK
	 2HucogWPPalW56nivQImRctPBzbCpJNisrCscbqVab2R1yAoxSFWdsBRPJ+Ivcjv8F0NF
	 Ct+kSOfSqTZ2OjU7UY5s5Q5gHqTaPjAjA9SRZiJVHy9hc1Tit/WX6A/+p0wSOBQGN+F+n
	 1mO40rU5+frD+PGneX34wuEXsB/1ZgpCf41ijmsaI4CFXxlHd+Dwonw2h7StCMdBPkwXB
	 xMCNpAUjD/W24WLE4KTiBsjByQonYCHJlWIp0FA/v5vQ/g3Wjfy07+bOW77ClO5TxcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UUTk4MYX;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EB4606A322;
	Fri,  4 Dec 2026 13:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UUTk4MYX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796389793; x=1827925793;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=VVb1ag0HpYS/US3+QtAIdkvNxkE0dGy/qCMVYeDrl3g=;
  b=UUTk4MYXHZlPdw4702drqzIBC4bnL0IevVIedDifOyeCU5mhOBjrI3nr
   DagVg/a9z9n0uIKv4s2SxLMmPRZsEs01EZWF+6rwlESAclLy1D33wMhlE
   A7CkQA3BV4NJiJJcc4SjuM6sBpEo8fX6bEBzkFtib4+Q40za4t2Y2393g
   ajlAWouH69RUuo/NYsIgPU51kDFS/2Gu+uCzRXsCnN/swu2fF9f6GeUwJ
   fQe7sXhrWwltPWqtvC/8/F+UqtnNoD1wFdJEts/Yk9+oaFj+ZNXmB4aP8
   f76ujODEJySHKHYEoUn1It95BjaWehiOw0fWuYyaIFI5Epkp/M/mmOI5f
   g==;
X-CSE-ConnectionGUID: 1E/ZBnK6QPi5NhH9ppAJDg==
X-CSE-MsgGUID: Q5ecOeb/Qomo4eaH4WSNfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5381189"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5381189"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:00:32 -0800
X-CSE-ConnectionGUID: OHrmN3wWTxilsL5xyYS3jg==
X-CSE-MsgGUID: E9/OCJezTBqfbCSzHCSjyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13944374"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:00:29 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Denis Benato <denis.benato@linux.dev>, 
 "Luke D. Jones" <luke@ljones.dev>, 
 Corentin Chary <corentin.chary@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126-asus-armoury-maintainer-v2-1-2091821519e7@ghoul.dev>
References: <20261126-asus-armoury-maintainer-v2-1-2091821519e7@ghoul.dev>
Subject: Re: [PATCH v2] MAINTAINERS: Add Ahmed Yaseen as co-maintainer for
 ASUS notebooks
Message-Id: <179638922367.2205.13434418746337855651.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:00:23 +0200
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 25 Nov 2026 19:53:40 +0000, Ahmed Yaseen wrote:

> Add myself as maintainer for "ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS
> DRIVERS" as privately discussed with Denis Benato.


Thank you for your contribution, it has been applied to my local
fixes branch. Note it will show up in the public
platform-drivers-x86/fixes branch only once I've pushed my
local branch there, which might take a while.

The list of commits applied:
[1/1] MAINTAINERS: Add Ahmed Yaseen as co-maintainer for ASUS notebooks
      commit: 561661eadfca683c1d32746dbca951c60708cf75

--
 i.

