Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCC0606A334
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E7Ce7QPx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78946113619;
	Fri, 18 Dec 2026 12:00:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5B85113628
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 12:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797595207; x=1829131207;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=BQUM05+0s+j16DhtjohAExKP03gW16H6IZ7/0PsA57k=;
 b=E7Ce7QPxIx9bhi0JL8QFVsZ8Vlvq8j41IAufoxgzBXOv8tJCY5ctA1sJ
 sFNycNjibO6jBdkZKoyPUq170eG59GkrkIkAfIs9CI8TFPB+BxIKopSif
 UIwLJPA4mY+WWNlmYdDn9CVod2f0aN3sp+euv4hXDa3KO+60uTs92uDO9
 Np05QH/FoHBBMbWEj8Y/UmoyelDUzDbDkln0krMLwp/nDulG9NuNERuvA
 qEqIdPlBrldMZ2VM96UqRVtD+PANRmkwhR5T0Wv/3fHbnjGZ+PAVQL+vC
 3/3Jzpcva0/4WtBQSfGFvEVIsvzUwRoNqe7IigrbtxjDVH4+L8UtZEqLR Q==;
X-CSE-ConnectionGUID: dECamsy+TRKi8lGzQED0yA==
X-CSE-MsgGUID: NF6zvfHGQW6xUH/iTLEUbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1511101"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1511101"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:00:06 -0800
X-CSE-ConnectionGUID: pN7vTcOzRrGCvDtoc6uwsw==
X-CSE-MsgGUID: 3TqbmgZgQ1Kla8K+WTCG6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18154049"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:00:05 -0800
Message-ID: <0e93108e-883b-43ff-8e8d-fd7966647a80@linux.intel.com>
Date: Fri, 18 Dec 2026 13:00:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/12] drm/xe/pf: Show VGPU profiles details in debugfs
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-3-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-3-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM,

Reviewed-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

On 12/8/2026 11:07 AM, Piórkowski, Piotr wrote:
> From: Michal Wajdeczko <michal.wajdeczko@intel.com>
>
> Add debugfs file with details of all currently available VGPU
> profiles.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 19 +++++++++++++++++++
>   1 file changed, 19 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> index 81b377830d6d6..e9a295e6e85a3 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> @@ -14,6 +14,7 @@
>   #include "xe_sriov_pf_debugfs.h"
>   #include "xe_sriov_pf_helpers.h"
>   #include "xe_sriov_pf_migration.h"
> +#include "xe_sriov_pf_profiles.h"
>   #include "xe_sriov_pf_provision.h"
>   #include "xe_sriov_pf_service.h"
>   #include "xe_tile_sriov_pf_debugfs.h"
> @@ -125,12 +126,30 @@ static const struct file_operations lockdown_vfs_enabling_fops = {
>   	.release	= lockdown_vfs_enabling_release,
>   };
>   
> +/*
> + *      /sys/kernel/debug/dri/BDF/
> + *      ├── sriov
> + *      :   ├── profiles_info		[ro] text
> + */
> +
> +static int profiles_info_show(struct seq_file *s, void *unused)
> +{
> +	struct drm_printer p = drm_seq_file_printer(s);
> +	struct xe_device *xe = s->private;
> +
> +	xe_sriov_pf_profiles_print(xe, &p);
> +	return 0;
> +}
> +
> +DEFINE_SHOW_ATTRIBUTE(profiles_info);
> +
>   static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
>   {
>   	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
>   			    &restore_auto_provisioning_fops);
>   	debugfs_create_file("lockdown_vfs_enabling", 0400, dent, xe,
>   			    &lockdown_vfs_enabling_fops);
> +	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
>   }
>   
>   static int simple_show(struct seq_file *m, void *data)
