Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55232606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f/9HmtZS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1770210E97A;
	Wed, 16 Dec 2026 14:38:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D1FB10E97A
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 14:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797431912; x=1828967912;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=UKCgnFipz0TF4+ATBfaD/NjxvdYGKnR2v0JqkVZ8b6s=;
 b=f/9HmtZSd8GQYcPOexS0p4yOxMo9YLy4KqQHwhuUm21YK+2aBTmlwr/j
 M/K9Faojw3UuXgnrmcOtIHMUssor3a8uOXp6sg/tNTp+ivO97S3rIO7Rg
 UZYghuqpxSKgCraNY8R5SqCaywNAoyCi/L9o6i9SkHOK0dEUpGZ45e+sj
 JpAbPAO2sQthPEm3w5jvG49LvuTVP03VvbICS/m1ceFYYrMBwfpxyY0w8
 0+IY7SqGZxcpcX1XqK0AQSOhTZL2DtnGrfLxp7VrNtAEo2WsFnvkAb2Y1
 s3Az77G3Ag7fIo7wDOfw5sYP4x/EpplEizJ6MrXX/lb30vz4NpeTasWjN Q==;
X-CSE-ConnectionGUID: bRvDMw8DQHKbE+3K32cHjQ==
X-CSE-MsgGUID: V5AWTmwKSh2L3K3QWdMkFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6425995"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6425995"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:38:32 -0800
X-CSE-ConnectionGUID: IIctgKXNTG6sT0YlDaEZmQ==
X-CSE-MsgGUID: TA1CHaOtRNSo1r5jWvcKgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17153975"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:38:32 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:38:31 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:38:31 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:38:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XT1Fz0Z97UxjTM0m0JPgMSDcsOfhKkeZlR2fiEeVVOL/S++3I2IYzHdohkP724PtVMCWE2+sILqVxkeBz6Uy0aZL4Tgr19MJSVxoXcOqL1kVh372a/lym1kYXIAbw8uE7ukk0xs8LUUCiAI7AU5Wg5LM95dBhQgnQioRwyQkQNt/N1WWUritbAxOMdAHgC2BlI5gDmOMlf/eNN7eOi7dNdkOz1aT1b7AdqN64bFKlqikCxGnTIvmozniG8tTts56epJZS4p0zPZYnvbPfK+an8QLnLGc2mwtkOYONcvs513aCTnJ0zoy9LAfovs7yTrCCPujQ0wjQrVnAboFn6EHcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UKCgnFipz0TF4+ATBfaD/NjxvdYGKnR2v0JqkVZ8b6s=;
 b=jB3NPijBYkXw34II3TmnxImB5Yr5sK96LxdjgYBmo6Ub4iW5CYq1k87YQ+94mZpEaUuUryEw++MJh4cnrnhSp1UCcpk/Sf8DaTT49GxXzRz5pgU0kcLiFmtanOuDTDoX+M/89am+IJu0g8aldqz77EN2345qzOo1mFeHEkca6tlllOibP8TnJufBZaUQ21KntxX4683D0d5Ki0yVJTjDBnUgyNgS2YWF5846QmvPoLFMCggiTUFDTYXROzpkHeNlLGV75aLlZR7A2cLnjqZpWkOgdMz+moXG43hpxFHR/hFOR5oFinu+GFJStYgO/XE8+r4rm2OfJdEX0LZmnIyTRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ5PPFF330187AB.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::860)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 14:38:27 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:38:26 +0000
Date: Wed, 16 Dec 2026 09:38:22 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <ayaz.siddiqui@intel.com>, <matthew.d.roper@intel.com>
Subject: Re: [PATCH v2] drm/xe: Allow overriding Ocode firmware file
Message-ID: <ayKiXoO7_8gVYbGz@intel.com>
References: <20261216120817.2585856-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216120817.2585856-2-mallesh.koujalagi@intel.com>
X-ClientProxiedBy: SJ0P220CA0018.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ5PPFF330187AB:EE_
X-MS-Office365-Filtering-Correlation-Id: a65b9d4d-52e4-48fa-c396-08df5b823e9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261022115727099003|261022113327099003|261021121427099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003|56012099006|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: YGW/9stjknAP/QexPFZhx/ktkKlZioFjWMChncNYu4ZQmhU3zk7wVgiH8uR2MsuQhcScq+Of2GUzDd+QUEbjbSerXjmo/BTRu4+ka/m83vf4FHv6EZ+/vuGLK6OfmK7o+oilxz4xMFxG7w09o6/eBRXNxBRGULQKkQ7vNXO8Ek6SUklucT8QWprRpM/WgJMjYYCzbTQFnpsYNVhCg/g2ifhj5dKFfmcUlQ6L81l5XECgrBVc/q8WQPhWPSo7q2d4Wmr7mS0kOCHDdXMLdOOkXYrXJlAIjBduxK6NcFXwe41+zOf9wC0H4VE9shHXIMLWceoWBOvlzXNd1Dj5aiQWaBzNSgQnxsrd6MF2DeRcGxmXupHeBXXfCEdmqvB8SB8S76fY6vwMv3zilnMNspraG3yDuOgjQIgtz9c2qNJee+brpu943IFKHN0K4Eii7rT9vaxevAPe5OCJeomRiMGT/Xx7gKD0a/r3RIVINCHqZ9MToGLw4eTwz52JYImRDqf3gEd/QV3CUprtZspqTqd35sErbb3pKQrKk6UvuU968TIuel3Re/LhDedLvdLj/HusR1LTD+7XRkpVuQv8qfi+EWdl9E8OVCCDqHUJZqljp69jWUZgfvFDPlkynbTqhS2SOaqWJMM+b4l8fzlkumL8DcnTtA2He/V5RSfI5m1N48k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022113327099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(56012099006)(11063799006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5TB++S9i9rtwPhoOCb74wLgBtj9qgt5pImv4tV933vW4Nn+/3v6p00xp7x72?=
 =?us-ascii?Q?BUZ/17RxK71LP7X31XrkE2dXNKMKEkmKdRd5SBhdaM5+6b86SR618Y8VC3Ic?=
 =?us-ascii?Q?1BcBYjnEmjUtI++IfT8w9NeVa324FMsVcM6pE7WTOx9hqlnhFi+Mqbxyj4dN?=
 =?us-ascii?Q?Pom4zP0hc0mGDMoOHUd1FEvSwYqa+mA+grE2al9IT16lURow2JrCx9Bw/xGv?=
 =?us-ascii?Q?pG2LPQJrzu/6qozXyhJajXkmVIv1fLqLNX4D8Pr7DjoN28t0E0P7Wf6jFXhw?=
 =?us-ascii?Q?Tuajn6E+fV9dhVoGKjhLn8OIHe6HSTErqt9vc1qzE9h+zSc1p8fTieeHZX+l?=
 =?us-ascii?Q?GwbOBAqyTCVjGkC/VpxO2Xn8/n3ioDgCdBXbqXb5HL6Omo+urOqg1YKW57vM?=
 =?us-ascii?Q?D0qop0S8w4uXRGiu7wuGJmv3rO9SWCKtoe3e3Ak9tO4w7bXo5xH85s/OsQZr?=
 =?us-ascii?Q?9yG79VzpyouA7ySSBteMePy1AlSk2Me7323rg0GtFFBV6XzBcidKbwYMJLB/?=
 =?us-ascii?Q?mToDF5R7zFT0u7ASn71Dvr6CQrp1wZKQz5A4J4dylabSxURAaMm6poo032oM?=
 =?us-ascii?Q?GLHtnPqrFPQ9g/OuCn1zTW2sOx79bRVsTiFSpRG0wFtAMOdAB4RICa8xaWMG?=
 =?us-ascii?Q?LXkacnZnzziit4I8iONAsoH/hDBNQPZoPbAaSUjfWKUZbxf80Ag2nm1IMtX2?=
 =?us-ascii?Q?DFBCaqhel9iunR+aJ9ad2FVqX90C7Rx0Fta6VCr7XtHfx4ghAbMf7MzwrdA7?=
 =?us-ascii?Q?CbTS/wMal3aSsQaBuDTT0g4OIWL6vBjDhElpOyy/M8j31Qeg5g011tSytj7X?=
 =?us-ascii?Q?i172jcbf4lBidrS2iXJ4VUZaQrtuJBRaozRtCb1AWXRsmIdWesIjsi9wVIzO?=
 =?us-ascii?Q?2ClULcSEpDS+13J3cTF8vPerj5tikK9YwKNoyfi/ODfn0QNdS2glv/HI5ml/?=
 =?us-ascii?Q?tHvJIhoMMSvgl7V1B1pQAtH80oN/JEOy6N722ogL7KAx7W6w1RNN6ygecpPe?=
 =?us-ascii?Q?6+0cwWLcjt8skc/9aLIgyRMYBwSr2j9McuwyG03FJn9ZJ1R75+Q0pI1DPKHE?=
 =?us-ascii?Q?koPYgunfWfR1j/PJKXwzebQx9F7qXZirkYJKrsSwJdgKmz821ZV2fGCT9kwX?=
 =?us-ascii?Q?lvF3GakpqR5EMLPsx+5mPXAfuFrRZUx2HjBcJTuov+lhttO8QkP8sd9n3slZ?=
 =?us-ascii?Q?d1/EIeSOGU2GCWKGxrTw7tMPxdwoDnHLET2sm4ZILOboAnD1mne6p1BAv7QG?=
 =?us-ascii?Q?j4x4UGgQZvjiqTWAzXoF8gyiUY5xSIARaAe8DWt2e4KaFTp7r0gowF5EPbk6?=
 =?us-ascii?Q?VjMygRPMsFyKJNU+vZkoCHQo2IMSec/GMs7+WvEZAJLTafp73TpyXBlx4ihS?=
 =?us-ascii?Q?zCsdSmsQoLUy5yd8Oqri+myQWLwbr8iTLU6+T3rE2UvToGXC0A5sII+q40K+?=
 =?us-ascii?Q?IkyleD8g4pslH8wYNcQmWZUbKegmZ8J2fuHSCqBfAIJQ6ew5Y+rS8CCjYPKi?=
 =?us-ascii?Q?onFgo+WIhUQKLdsKR5oPK1TiyE5eSO28YrzlA1XNhqYbUMmIP+0GzOTNQssQ?=
 =?us-ascii?Q?xPfjwB7x04S6s7qasUNvVYKtwOwzUmwL82OXWlIt9WseF8oZb904+guOxm4D?=
 =?us-ascii?Q?Sb2So4mtsjUPah7WYBWE5/0dfAzVlJzS64ENaXXS5Z38N+DKRkL9M+eJAO2k?=
 =?us-ascii?Q?8y75wVf/Da8Y+BQxngjTWQfhKzcZpLTs3ff9GhPCuAKclxWw9HB6rwNMzYPM?=
 =?us-ascii?Q?mfcMSdtEog=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZhZhPp/nu3vLsjazj2v4ICjuyFk70xyx8E53wMTZZMqRGgK3/61kp3AZjq3Wuvhwopwzk92CQu49RA9k9DoDJIlyOsFyBIXIOvT6b3PoygtkCvy3U6REl0eyH+QB/1n48WzmlZUdzxD3uvQb3QDEW5M1qn3ceodDrSct3DFsSTRK6e9OV7HDJARaDuLcNLmWNPAzBYhHZy4kO6UqGCRrF70SsHbwdnNuP0KRbYg18arKuMdT54Lw0pVb9xbJWCRx0Aghjwp5e6brO528SM3AIdYB7Xf+GkVQ61h60uoJFoqSEX4VkwM4wPchBAKNYm6A/qXHyfuyBhHZHgYHCCwVPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a65b9d4d-52e4-48fa-c396-08df5b823e9d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:38:26.7047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j5+a84krpJkNjNH9rvO8qMLaC4MyqANV8t/0fQ3i0b5S2ZXIHrJola0PWyKx8T3ldjbue9Cgah4d5RC3FqtTGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFF330187AB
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:38:18PM +0530, Mallesh Koujalagi wrote:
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
> ---
> v2:
> - Print skipped message when Ocode was already running. (Rodrigo)
> ---
>  drivers/gpu/drm/xe/xe_late_bind_fw.c | 29 ++++++++++++++++++++++------
>  drivers/gpu/drm/xe/xe_module.c       |  5 +++++
>  drivers/gpu/drm/xe/xe_module.h       |  1 +
>  3 files changed, 29 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> index 13516b3a1be3..7ff89c88ab36 100644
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
> +			drm_dbg(&xe->drm, "Ocode firmware override %s skipped: Ocode already running\n",

This one needs to be drm_notice(), as Sashiko said. dmesg already shows
"Using Ocode firmware from <override>" at info level, and with drm_dbg
nobody sees that it was skipped.

With that:
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> +				lbfw->blob_path);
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
