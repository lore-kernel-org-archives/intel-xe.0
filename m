Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A6F606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 16:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoqVlTEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF5DB11351E;
	Fri, 11 Dec 2026 16:17:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A456411352A
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 16:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797005837; x=1828541837;
 h=from:to:in-reply-to:references:subject:message-id:date:
 mime-version:content-transfer-encoding;
 bh=vc0+WOsELofyGwkNFm1kWz3d9cB/jc09RpcOJndS6Dc=;
 b=EoqVlTEFJ6AYmvcGwIoMCJnL67HSwOBKXakOUlYuOzv4h4hF2rKZhI7T
 wlI/x68maodGVeJzvEhvr9Ee/vGwvqO+WERXRL9vkfO1wYtqVbR9EZ5He
 91slDvQSq8kjkM9TWxewlBXHjqrQT58LNbP5dyxFztUGOZKYmEiVDGKSQ
 Dws9NniY7lBeFMGx1wc7ZjtYnKr+AH8BA6iyo1nhJDh4uOq6kS3SCGlrm
 Q1U337hnFL+obNdG3cJ8huODHc8QUmBjFTg7QHpG1FRYaWAifhuf3klSz
 iW/GOszr7sOks5BY1EQtitjE7SDqP09VWE2qKwpadbQ5OxLqnbwC9E8Ny g==;
X-CSE-ConnectionGUID: V/8OIJvkRna7il5cg3F/VA==
X-CSE-MsgGUID: iBibAqCnS+OMV0f7TcRRyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5908882"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5908882"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 08:17:16 -0800
X-CSE-ConnectionGUID: NgJvh+GXSyu+kmlVctnQOQ==
X-CSE-MsgGUID: AQTowKMYRQiT5R4C6svIFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17601983"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.215])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 08:17:13 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 rodrigo.vivi@intel.com, michael.j.ruhl@intel.com, ayaz.siddiqui@intel.com, 
 syed.abdul.muqthyar.ahmed@intel.com, intel-xe@lists.freedesktop.org, 
 hansg@kernel.org, "David E. Box" <david.e.box@linux.intel.com>
In-Reply-To: <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
References: <3caea6f79f46dad364f6c4c1d91298e3a0f9d97e.1796164100.git.david.e.box@linux.intel.com>
Subject: Re: [PATCH v4 1/1] platform/x86/intel/pmt: Notify userspace when
 crashlogs complete
Message-Id: <179700582746.4007.17665405859226652965.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:17:07 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:03:49 -0800, David E. Box wrote:

> A crashlog may already be complete when the driver binds, or it may
> complete asynchronously after a manual trigger. Userspace currently has to
> poll the status attributes to find out when data is ready.
> 
> Emit a KOBJ_CHANGE uevent on the crashlog<x> device carrying
> INTEL_PMT_CRASHLOG_COMPLETE:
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
[1/1] platform/x86/intel/pmt: Notify userspace when crashlogs complete
      commit: 9fad29f35b5362213345bf0deadd0dce8ecd3318

--
 i.

