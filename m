Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430676;
	b=R2tBptFRRPHPXuPj7vucOAqeOsdt7nFuY2cMP5SMVRb2lUyn/iROYg+FNbFG182ScsOI
	 yd3CEJ3GNTSqjJGUjat/+YGq+V/Nieb6bKTrimReCafAJBhlzhB3+tSPQHTzk/xN+ZMpf
	 ErTdWEj56SPO7yVKTFjECFsX3337MyiAB1iCnfrbmyEl7OvOlpEMPsdcctmVAC++j1o/+
	 yx2xRfDeXARWbexBUXmax+z5oTGnCVTP2uV+ZsSHQrILo/LRe4dNTnMAr9gqUdO5wse5f
	 y0XnZ+ZYH6mrJWGPznZ/F0TFvtDuWhx7vg00BoYGnkWnpeEGsJZlFGTpOK6l7ReFekw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=yjiuzXCyMFWIGyM7KviOBRTFx2UX+WcmJ+T3KdlGwxA=;
	b=tcfP+tYGe7EzB5E7ficgfcd3ei23G6EU2xezqafn3S+esMKYTulj3epkqX0o6d0qIpl/
	 GhChxDO9vNJ9Z4hMiO2IWN1oPfqPNHDe7cShjgzlC+VDEwJh2LusgxVr8PzRWnCkAndFr
	 BoHe7woS30aUwoD3waBMC5LpY5iuvqIgID5W537TcFZGswnJUr7Ca2p7XmzVjenjuFoJr
	 6OoxCp2aZ+80GN/QeQzmS029MuMzrQb84gHY4N3rOQm6WcCqX1n3WfkCNnHxQv6mB+PQE
	 Efz9LF4WS5o8iI7k+ESw8vY1WtwF8JX8/hsv3gSSL+F34MGjlYxauLjPoEY1ioqvPrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJH8Rh1c;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD00606A33A;
	Wed, 16 Dec 2026 14:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD00606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJH8Rh1c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430676; x=1828966676;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=yjiuzXCyMFWIGyM7KviOBRTFx2UX+WcmJ+T3KdlGwxA=;
  b=YJH8Rh1cCYTbck8fbiJSA0oD/gKhjFvNGI1JG7JFkb/pz9/eM6gOENfN
   e/dOK7UN4RBrgAPYSWm+V/qo+SBTMc/2Y+7tnI+JoncaHsjyHBSbvYpUX
   dqt+JvLRSom18qubE6Lqfuc+VfQQaAGV/pEP0qDiiPpdbRdBmKdK3LuOP
   unqkn2/dsmE+o/fBcN81/2aDFNJHuSuhHGnRST4xd5GzS2tmE1M+89icF
   uJxxWAdoduMhDkJ3hH55WwVC5QnoWObKBcpanB+yrkYHo0uSb4dzYyPtD
   4B6m8aw07U53ubHyARvHWeONtYlvxXp6Oz8H/HXhWQ/ORSy7ZHC/dgNb0
   Q==;
X-CSE-ConnectionGUID: ZfMMO4oUSBaQUzw/AZaN5Q==
X-CSE-MsgGUID: RG1LoTXlSE+ANYn2QiW4OA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6380042"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6380042"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:55 -0800
X-CSE-ConnectionGUID: kjB6BWneTuutNUKJnY28DA==
X-CSE-MsgGUID: 9uORKZrmRtW6qW1LuvaiIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17121029"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:51 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@lists.opengamingcollective.org, 
 asusctl@lists.opengamingcollective.org
In-Reply-To: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
References: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
Subject: Re: [PATCH v2 0/2] platform/x86: asus-armoury: fix notifications
 for grouped attributes
Message-Id: <179743066625.6729.6871722727356555979.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:17:46 +0200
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

On Wed, 16 Dec 2026 05:19:25 +0000, Ahmed Yaseen wrote:

> Both fixes are the same mistake: the code identifies an attribute by
> attr->attr.name, but callers always pass a current_value attribute, and
> that name is always "current_value". sysfs_notify() therefore resolves
> nothing, and asus_bios_requires_reboot() never matches.
> 
> Patch 1 threads the group name down to the notify calls; patch 2 uses
> it for the reboot check, so it needs patch 1.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/x86: asus-armoury: fix sysfs_notify() of grouped attributes
      commit: 5d20da4add8fffc18966ee1337580b648bfab728
[2/2] platform/x86: asus-armoury: fix pending_reboot for grouped attributes
      commit: 9b8d100a461c51be940bc47bd36dd7febf4731c2

--
 i.

