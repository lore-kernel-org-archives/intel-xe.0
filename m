Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CFC606A687
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNx1b5lz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A875113420;
	Thu, 17 Dec 2026 22:06:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C7C0113428
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797545164; x=1829081164;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=0IwVaKkCkNcJfEqgAHizpuhehkS6Sdbuvacf/SrI8KE=;
 b=NNx1b5lzztjOXzLxQaLcWKKXuqGyYxE25kVOvUJwcGORMe6ndCD3fxnH
 hznQHXQjWkJuj6yOSWl44hXlhFTV2YVai+sleUcWao0xQ+CUqjk66CxQz
 uzWB3emLBegmOPDAOYATqwJg8Jjzg/T/lze40PHhrGPNvCIkoZnR0OPYG
 u/HiPncQkiTRC+F5DTZCRIquQ1y24HJqenW1aYHGyDllOI4jUnIgANP6s
 PAtsqgstiXYzN6pVblHk75XnsA5PvZ9HP8Od1IFaF/ftrnQyqfMbyHd1R
 2ohuIvdx2vQ5nGJWxvYLfiykUjO7Igb1TGX3vgqwBnEeRee0iH9VCczkU Q==;
X-CSE-ConnectionGUID: 5YwOXE/yTlmnvbTt+gnuyA==
X-CSE-MsgGUID: hkX1zV/BTL2CfI/myvs74A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6716310"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6716310"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:06:03 -0800
X-CSE-ConnectionGUID: c4mbu5odSIKgpBo6af4Zgw==
X-CSE-MsgGUID: 3srtQHWIQ8yG4cnGQuRHCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17689648"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:06:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:06:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:06:03 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:06:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DpLYAn6/tyn36mGyf7aalPfR2Vmg0fnczkyH2YpzL7z9Ao48OCXbucws9JG9uujhJL++lCCSuNI0/lPv+RXfTu4/ODDPR4ncDIO51llMMdw2VmWT5bhsNwfE9hjEm0kPLx0xZaR/O6FzIRdL/9LfHayfJC8UeCNUs5ef5S/Ccw6OyfOXZw6u1FTMkDHw4st3SAYpwjCscNqK5QLD1mhU7T3nnQR19ohM3948hmXmiaOaPoPalU19jprRdBtX8JuvAvlv4H5GzPnHGyCIdLetl+kTi7DDsOQxAcEwMITFBdgcWrxYXR6UehXe46MtT2/5iNS2Qsu9ZzB6tYrPb0hmmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0IwVaKkCkNcJfEqgAHizpuhehkS6Sdbuvacf/SrI8KE=;
 b=rxgJAH19ZTb69l1LbF52H9oZR24ctRluWlUy4I9W6mBpsUZEit5NVU1A0Bb92nOHRcat1dtcnXJVdCn8RC5h1cmWv7G4q4LdNaEyLy2hmw+o4THu3UhYP1B4omcQ/nme85zDiGRcWu6BlDQFNsz9RWKC/6kJti/3RXAVteYGvH2pOaLdFfcvLCY+aR0wMuK9f+fhFoF7/ddOugDkiv/zSbkXM5KWKuNjTx2Ak3kPkJGPkfg9Ji9uNO38kV/2GH8OJARz/O3XCoz+3TrtL1n3/tpJ+JoK7cAOPdq7tqHH2ZqsTOSsGSoYUP++AnVYktGLmA4YMIT/wHL+Ac1QrBBsUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM3PPFC3F0DB79B.namprd11.prod.outlook.com (2603:10b6:f:fc00::f4a)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 22:06:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:06:01 +0000
Date: Thu, 17 Dec 2026 17:05:57 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <ayaz.siddiqui@intel.com>, <matthew.d.roper@intel.com>
Subject: Re: [PATCH v3] drm/xe: Allow overriding Ocode firmware file
Message-ID: <ayRcxX-It15tWXN5@intel.com>
References: <20261217005858.2589090-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217005858.2589090-2-mallesh.koujalagi@intel.com>
X-ClientProxiedBy: BYAPR06CA0037.namprd06.prod.outlook.com
 (2603:10b6:a03:d4::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM3PPFC3F0DB79B:EE_
X-MS-Office365-Filtering-Correlation-Id: b64f02b4-0d03-454f-7dc9-08df5c89efa3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|3023799007|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RBqSefECAS8fJfq1Oj+kaQnMk54X2PYTLR0tF1OzethILMcqloiyshuc7J4t1UTQozAMtBci8fx/3eHRG/ZewbA98fKV1BR3WHjPBu91BBnVAcnlFu7wHN0nHQuF+rsYJrpMdZ1THxz/8n8nOOH8FqIEjnZjVcoyeNjK+rbLkB7nSbj2DMugFnnGjbOGxnN3Un2n5waXlLUiaorjERYKQjfW1yRh3o/srNXs50gWNNV3TU3k0wxmZ187q2p7wRQH9Yg6KT5GYxN+rtPGO7JRcBD8Gue+KNUPRmE1GpPMwzUmtK52UgC0rJuoIEzDXs5bCudMolePPQvHk+AxwNMxsBxDy2VQPKccwiiFGzyERvBTPAdlX3l6OkEG7eWmwJQa5S8ijQiBAdtcDmU1aUcLpqoQpzwzRx1GWyxz6jez2ELYHlAP5/H25bxeeh+maNw81z0ReEar0P8XlfxUXifsBxUSt4Wy8JqJt6d2jFI3+ghFuhwGNq/vjiT/T0ERhd90tU/vx1E7SJFFZqD2T8PJwBW1YjCttqhU15l++S7m2aqYoMJ2cbmVp5OklHjTBg+DGEY5+iNMflZegWwdbyYKrbqYERSMhc0GilHSSOd5LhM8mkRvhoXLtbjBE7v2p5KWG6vfL5MA6uJqV8R1enUVVViZMYba7zueYVw1wFIgxJY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(3023799007)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CeaN0TtuJ8rYaNOkA3pH94XVXyEhLfZ/U5LFnYrtClXD6vfAj5bS7thpEiqt?=
 =?us-ascii?Q?Hc50ASc/537EitvL749tlfDy4wBMkBkKKmVGBCBLI+RHerSKoLCe+A+oFcu+?=
 =?us-ascii?Q?Y0yc2V7EcIZdxlQ+dmf3L84mqdAn8ciEaLsTjT41bIq31MXg6/psCoCIfL/B?=
 =?us-ascii?Q?vosyim3OImgs8DRtPsuS6h5M3bX1WB0iigzQVmwD7bQ1nKT6jCafTWBO6EdM?=
 =?us-ascii?Q?Ig2Il9HiekutsLSfIaT3Oza3UjTCsC934iQPi3s1aj4ABzqdpr5vqFw3KEg1?=
 =?us-ascii?Q?kuxguqx00s6HKSK38VU8AeuoJF5QiJVlkTVtZFM4gg6LMW4nzFxRJqV/sdj0?=
 =?us-ascii?Q?mBcoYoPh79/rcAQQGY/Jz7yCqFIC4kUiDEB6UhBRY5wwV4J6RbIXmvGjRYRM?=
 =?us-ascii?Q?m3ZWZJJSigqNfrfapqju7FiI143MWVPEQdtcP8UecE6DTgEwHvgN/B+Wpru9?=
 =?us-ascii?Q?U5taBOvMuKheWGdUXSSua9Tb+HzLdwogwshQhkfTC1mThEk8dCPUEXBwb3od?=
 =?us-ascii?Q?+n6HY5GvR77WbaNboE7Y3mmlKN0TfmUWN8p1eIA1WLZx1LG5zW1zFAXjcjaU?=
 =?us-ascii?Q?x20F0Ebvkqm0FgG/PGuRJn0JycIG8uPaHvySELSKneyEi/hh8ozh3c6UdXVZ?=
 =?us-ascii?Q?Tfpu2DfWNXLofOWp7+RRIHhbcH+4eUI26t6uqTvjGClNcpO9EOlOdynOjQQb?=
 =?us-ascii?Q?ZaKWew0gFfliuzhrKHhWSOKIBS9Z11E1iqWd7Jx5vQ88ZNIh0bxUaxHfOODJ?=
 =?us-ascii?Q?wK0yNNymm2mllkSDO1RDhIH6hr/FddzgqvfHBbpegUybYoLOMsh6SktJ85IQ?=
 =?us-ascii?Q?lksaq4Ao3v5P7ep7xkyvtYd/HuKOO8wLfTJOSsZU1NljgSiix5K4CpSYyRPX?=
 =?us-ascii?Q?EJUtapwvwqcw+JYdHfieVtV9LdawqvTsy3aTkvQm54HjvXFUbqj/xWWvO2cz?=
 =?us-ascii?Q?3iIUv1dbhga+cFzJXrvrIovu/Lqv18y4TCN/pyPPjL0/webjNDSfXdnrnI/U?=
 =?us-ascii?Q?0U8rab1kEbd1riO7QeRtM5gnKZwb11zGqpTRA/4ygw2eoErKzo1gb4d3ggH+?=
 =?us-ascii?Q?5KkaIr+3PAGf2kZqWdSgQUEP9NaEtanJCJtpcJ6FPhlhuPmDFaUvVvHcFUga?=
 =?us-ascii?Q?Q1WfHh9mZpSw++89ODaM6+/4Rdks7YMDy0Etx7Oh8Bhx61F9d6Fx32T6HUjO?=
 =?us-ascii?Q?eKH08+vi78eLT30wvPjyMz9eLhoSZdRxFY2gTRmBDb7sFUxhWmEv+TrvQy65?=
 =?us-ascii?Q?P6vIy8QJtenwDPthWKSrnj00e9B5wT7dzC2pwZmnBMIcIAkNa79YTTl11Z1h?=
 =?us-ascii?Q?huA3gF1wTjA6+P2vzC7ktJIaREgiICm5P3LvwuYwiAjQCnwFWWvSsXt2+wXg?=
 =?us-ascii?Q?0QRwjziZstsvPip0haxOKYqqQTyk5V5PeV+xJOTw0LffxQMnWg2Oac7gq47m?=
 =?us-ascii?Q?JalYtPSMWOdZ1lxKGB3Dc72qvKO4DqR6znXbZNJhEXiOZiwYPL2zwsbj3dDI?=
 =?us-ascii?Q?FftCB4UQYU4CFG14rmRTBiIx+yGSyl3BUJCzeEbiQydmcUsABtCJrvH6uXfV?=
 =?us-ascii?Q?oIjoHdj22/RxKgo8p7rv0cOpCc7OPj+/CJSddmDWRf71TRLoLuzPlDlvxsvG?=
 =?us-ascii?Q?yMxN2mXmtGeQARS5SMjZKhKObkCCUE3yZqqxxYC98Xvf3Wohx+pFkm4yoOJg?=
 =?us-ascii?Q?71DMt1n/icBvLtCxBUstA5Vg2iiomc2diqd7KqpDJkAW2I9LCqixAjQeqxD/?=
 =?us-ascii?Q?D/3Pe3PQzQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: NgwqJPQTK+AZxAopUo0zh9sv85XzUYQNwMzytJywc04swHG+WlI0comxEWGni3jO+ai35VOdAUH5sa18b5qwAEEaQkHBXH1ybTlS57h9tKLgtzPqEpSCjpF9N61r+DQjL5qGxbd/LV7MRUvHKCqjrikg59l3yYw1BWsoetqK9oeqYnbO/b8btoUvVYYxB7JtC6yS3ANXtaZpWK57H3ZqJUrAxxIMAcx6xQ0D1ipTfrap61usJjfQPy8m9QP0xW2W8NwvGKUf4RXV2rxZ/Ka+w1bx0w1h+kZweizVaavUpkgaQSqZ9G/EADMEXLJey6G6z0SPU3QkU968FjsA1zdKLA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b64f02b4-0d03-454f-7dc9-08df5c89efa3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:06:01.3436 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P1lKJGaOxAUKkG2BK6c2PcE31iGPRcOZSAJpWfgt6dLQ0GgIAAFlawgY55t/lgA2fSUSOKLSHlZriynE8wVNNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFC3F0DB79B
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 06:28:58AM +0530, Mallesh Koujalagi wrote:
> From: Badal Nilawar <badal.nilawar@intel.com>
> 
> Add an ocode_firmware_path module parameter to select an alternate
> Ocode firmware file.
> 
> Keep the existing default firmware path when no override is provided
> and report failures when the requested override cannot be loaded.
> 
> This allows testing custom Ocode firmware without replacing the
> default image.
> 
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Matt Roper <matthew.d.roper@intel.com>
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> Acked-by: Matt Roper <matthew.d.roper@intel.com>
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
> v2:
> - Print skipped message when Ocode was already running. (Rodrigo)
> 
> v3:
> - Use drm_notice instead of drm_dbg. (Sashiko, Rodrigo)

pushed, thanks

> ---
>  drivers/gpu/drm/xe/xe_late_bind_fw.c | 29 ++++++++++++++++++++++------
>  drivers/gpu/drm/xe/xe_module.c       |  5 +++++
>  drivers/gpu/drm/xe/xe_module.h       |  1 +
>  3 files changed, 29 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> index 13516b3a1be3..9be3f4ed2225 100644
> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> @@ -15,6 +15,7 @@
>  #include "xe_configfs.h"
>  #include "xe_device.h"
>  #include "xe_late_bind_fw.h"
> +#include "xe_module.h"
>  #include "xe_pcode.h"
>  #include "xe_pcode_api.h"
>  #include "xe_pm.h"
> @@ -270,8 +271,12 @@ static void xe_late_bind_work(struct work_struct *work)
>  	/* TODO: Compare the running OCODE version at probe when available. */
>  	if (lbfw->type == INTEL_LB_TYPE_OCODE && !late_bind->force_ocode_load &&
>  	    xe_sysctrl_is_oobmsm_fw_ready(xe)) {
> -		drm_dbg(&xe->drm, "%s firmware already loaded, skipping\n",
> -			fw_id_to_name[lbfw->id]);
> +		if (xe_modparam.ocode_firmware_path && *xe_modparam.ocode_firmware_path)
> +			drm_notice(&xe->drm, "Ocode firmware override %s skipped: Ocode already running\n",
> +				   lbfw->blob_path);
> +		else
> +			drm_dbg(&xe->drm, "%s firmware already loaded, skipping\n",
> +				fw_id_to_name[lbfw->id]);
>  		goto out;
>  	}
>  
> @@ -344,6 +349,7 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>  	struct xe_late_bind_fw *lb_fw;
>  	const struct firmware *fw;
> +	const char *ocode_path = xe_modparam.ocode_firmware_path;
>  	u32 num_fans;
>  	u16 sdk_ver = 0;
>  	int ret;
> @@ -377,8 +383,15 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>  			return 0;
>  		}
>  
> -		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> -			 "xe/cri_ocode_%u.bin", sdk_ver);
> +		if (ocode_path && *ocode_path) {
> +			ret = strscpy(lb_fw->blob_path, ocode_path,
> +				      sizeof(lb_fw->blob_path));
> +			if (ret < 0)
> +				return -ENAMETOOLONG;
> +		} else {
> +			snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> +				 "xe/cri_ocode_%u.bin", sdk_ver);
> +		}
>  	} else {
>  		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
>  			 "xe/%s_8086_%04x_%04x_%04x.bin",
> @@ -389,8 +402,12 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>  	drm_dbg(&xe->drm, "Request late binding firmware %s\n", lb_fw->blob_path);
>  	ret = firmware_request_nowarn(&fw, lb_fw->blob_path, xe->drm.dev);
>  	if (ret) {
> -		drm_dbg(&xe->drm, "%s late binding fw not available for current device",
> -			fw_id_to_name[lb_fw->id]);
> +		if (lb_fw->type == INTEL_LB_TYPE_OCODE && ocode_path && *ocode_path)
> +			drm_err(&xe->drm, "Failed to load Ocode firmware override %s: %pe\n",
> +				lb_fw->blob_path, ERR_PTR(ret));
> +		else
> +			drm_dbg(&xe->drm, "%s late binding fw not available for current device",
> +				fw_id_to_name[lb_fw->id]);
>  		return 0;
>  	}
>  
> diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
> index 897724cb5cfb..3ee5c9b52275 100644
> --- a/drivers/gpu/drm/xe/xe_module.c
> +++ b/drivers/gpu/drm/xe/xe_module.c
> @@ -64,6 +64,11 @@ module_param_named_unsafe(gsc_firmware_path, xe_modparam.gsc_firmware_path, char
>  MODULE_PARM_DESC(gsc_firmware_path,
>  		 "GSC firmware path to use instead of the default one - empty string disables");
>  
> +module_param_named_unsafe(ocode_firmware_path,
> +			  xe_modparam.ocode_firmware_path, charp, 0400);
> +MODULE_PARM_DESC(ocode_firmware_path,
> +		 "Ocode firmware file relative to the firmware search path to use instead of the default one");
> +
>  module_param_named_unsafe(force_probe, xe_modparam.force_probe, charp, 0400);
>  MODULE_PARM_DESC(force_probe,
>  		 "Force probe options for specified devices. See CONFIG_DRM_XE_FORCE_PROBE for details "
> diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
> index 6272d9e41207..51762472440f 100644
> --- a/drivers/gpu/drm/xe/xe_module.h
> +++ b/drivers/gpu/drm/xe/xe_module.h
> @@ -18,6 +18,7 @@ struct xe_modparam {
>  	char *guc_firmware_path;
>  	char *huc_firmware_path;
>  	char *gsc_firmware_path;
> +	char *ocode_firmware_path;
>  	char *force_probe;
>  #ifdef CONFIG_PCI_IOV
>  	unsigned int max_vfs;
> -- 
> 2.48.1
> 
