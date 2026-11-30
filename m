Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079820;
	b=tKVHOTI6BWYDmd94P4s1d/izrb03EUKe1QrceinhSjzmxkiAUgp2CbnIWN9D4jqrx+4t
	 ShvD7uomycgW+Gjs59CvQCBjcqano6xFGfyZJHRUtAlVTmzeU4opK/KS33uhMx3wg+yci
	 AuY6AKOoxO/Pnv2qimumTqBjFJacsF2Dluy8E2jYl3bvNOWP9AJA5QQXUcG5qcAx+tN60
	 BejpnP4LW17glKsGr4C5owjWEH+/MKF99b13katYTqY2mV7o14s1Yrwjto8ByQxOLSq2V
	 KkthhoMRibJldOHZNUFIplM2/Jd0zRDC1QakdawsVly1G+h5SS+TDpptpPz4TYcQuQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079820;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=K7CUvzHwWbeX1a4Z8Ykg0fsefcXLWRI6fEcEg6V8Nbk=;
	b=R9D3naDwv3xn10m7sLI7bid8rH5ET/apVbq9pMPZCv+WvjQnYdEkBnnFQwmTzO1XTkN6
	 C+y91r1rs4dPw2Nv/FNfcSMpqG3GPleJKm4AqEhymOSvKG+CZheSBJ0VD+HLZfM68Wyje
	 IO3cKqZPCfhLY+pMNaf8kK8ybODVMavFqU5TfmQiGhg1ZI228Fe1gKumvFQu+sOpXR1+1
	 O/h8lVY9eQTyvIAeRVI+jF/WUyFd2R4smjP4zw+FJWBsDR0zuxs/Bsk4wdfNlHVomnCHS
	 1WQyrQsJROZurU9pJQWYRiP8Lvn3JFcxpjQZZN1NzOydOqVERKjlWAWaZ7rwuRqSTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfcodA1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D1C606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 23:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfcodA1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49DAA1F000C1;
	Mon, 30 Nov 2026 23:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079819;
	bh=K7CUvzHwWbeX1a4Z8Ykg0fsefcXLWRI6fEcEg6V8Nbk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WfcodA1DG28/87/mPhbqey1WU+6pL2mUj0Ax7v5uZQynY3ep0jWq/wwXYPgF7ZJdD
	 Zf9WO7eqfNGdxaWJZkCjlW4lNJ9ePNig0udKIXaQeW9tYGejztFu2mLno2Iyddc6HP
	 n8yKnNQIyZ516d9vMmPz/cCYj08jl3bz6y5svnDSWulGBgIJmWclHo0ik7fCjNwrh2
	 n+vXi6gACo5gG6oEJ1RgTyVgN0EpKK8/SYBWW+1NRwlALvqzDI/LG4h/+Wv6jmSnhF
	 NjaDx9h2nXe5VgAFMs8flcVlG+wusdAodQBKfiJKubpAI8gWIM2F9I5V/L2Uk2A/Qi
	 MdBNxcq6yt9rw==
Message-ID: <7e302c91-4a5e-4a1d-97c1-593c1dbe68b3@kernel.org>
Date: Mon, 30 Nov 2026 17:03:33 -0600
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
Subject: Re: [PATCH 0/2] platform/x86/amd/pmf: Fix use-after-free on unbind
Content-Language: en-US
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, Patil.Reddy@amd.com
References: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/30/26 04:19, Shyam Sundar S K wrote:
> This series fixes two use-after-free issues in the PMF driver that can be
> hit when the driver is unbound while a user is still active.
> 
> Patch 1 fixes amd_pmf_get_npu_data(), which is exported to the amdxdna
> driver and keeps using the PMF device after unbind.
> Patch 2 fixes the util layer ioctl, which uses the device pointer of an
> already open file after unbind.
> 
> Shyam Sundar S K (2):
>    platform/x86/amd/pmf: Fix use-after-free in amd_pmf_get_npu_data()
>    platform/x86/amd/pmf: Fix use-after-free in amd_pmf_set_ioctl()
> 
>   drivers/platform/x86/amd/pmf/core.c    | 3 +++
>   drivers/platform/x86/amd/pmf/metrics.c | 6 ++++++
>   drivers/platform/x86/amd/pmf/util.c    | 7 +++++--
>   3 files changed, 14 insertions(+), 2 deletions(-)
> 
> 
> base-commit: d4000e7b99e06e92f21a3c92098a0476d316e9d6

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
