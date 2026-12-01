Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136024;
	b=Pa6iYveMf9m4vZ/7lYpq7r1YuuMqMxAiUnjx3or0eDzTkHwn4ykFYTzQPWwrH7ux9G3G
	 GTbPHDf8J3d4MbJVyDQlyelJkSL7Lhs19inLnfkIjyCA43RllakA9LPZO+GkZiee56MeB
	 8iLLCmChFtTMdmMtSSxkfe0s1WH/eje3ZzPWUVDI4NngcsOrkPEzEE2J74H2kvuuP/cyO
	 mMmPqTcpAwFIfPRpXo5Vnww1wyrl4Uu15ZhuCph+GFE4XZazSSTUixnzy1q5aLthkWMTN
	 FAsaK2NtghbD1D52Z5hXVUHy9KWMuW17ZKPsVBixN7V7agclpXN0bqaWr2FzvTFmepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136024;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yrQTNikDYxg+wCJr77VsrL2iNRoMX5w7kbrd9xk+KLw=;
	b=16FfSflCAEE9TVXqQIWNcfBW1Ujn4Dbm3RQ9sBkgFqYErtGk93LHwC7CvEAh8Z4ER6Fr
	 tds5/HWLWgisPdQ8n62+wfpHCPYET669MDh7nXdsnxpOgzkvm9+DpbjdVGg0zTjB8su87
	 JJb75OAYGB/bGmqQhHzrh3DaaGEsJN3KYkXm72kpy+1JeMpc5oE34FbRMUXyTQFhcjA9f
	 oiWfy7tKqn6fRYiIobsnbpY2UR4Bc2ocfaQene+SNODrV+AU+nThl8HrG+VXpyojPeYnJ
	 MJ7sSz+YjAy/ilNt8Jup+VT1D2NOgYoyP18CYZe/QUNzjfxmwpTlg3+qFtZ2pDbvvOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFkMP+Lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D090C606A31A;
	Tue,  1 Dec 2026 14:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFkMP+Lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC671F000C1;
	Tue,  1 Dec 2026 14:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136023;
	bh=yrQTNikDYxg+wCJr77VsrL2iNRoMX5w7kbrd9xk+KLw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BFkMP+Lchx2JWYyYEVq3q3QIGf13OjZy4La9iS6k7Ok2VugX5MA/tlvntW03byqYK
	 cVuEtjrJ3ICqBu/pzQCGzr4V19u6NY2i55uYmt9ld06PSq9Y7EWMJgUsFS0TVu6gMq
	 cvzlWWB65ZrSCsDcb/beZSGDYHJN0MrW3krrZq0ID47rJP+4TsZaNRuY0h+sacgqKh
	 jOOImOmJ/ksglxhhVSMa+317FYZHop1SmMmzZhJg0sOL/3UkyKK8+OUyqTCZcrDlg4
	 HRq1NxRzUxY0rgN4yXOdjYca+vEbkQxErPSb7PzJdWIRUr4P+EcXUAgJ04x1TH9og6
	 bINQCY3u1JeBA==
Message-ID: <9ae46fbe-ebe0-46fd-8f19-56af2a329e61@kernel.org>
Date: Tue, 1 Dec 2026 08:40:21 -0600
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
Subject: Re: [PATCH v3 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox
 status via smu_response
Content-Language: en-US
To: Muralidhara M K <muralidhara.mk@amd.com>, ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201103102.601993-1-muralidhara.mk@amd.com>
 <20261201103102.601993-3-muralidhara.mk@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261201103102.601993-3-muralidhara.mk@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> HSMP_IOCTL_GET_TELEMETRY_DATA is now _IOWR, since the kernel writes
> smu_response back into the request struct.

Isn't this going to break userspace?


