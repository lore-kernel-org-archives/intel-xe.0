Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAC7606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 02:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNDEGlIe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBD7910E439;
	Tue, 22 Dec 2026 02:18:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F43310E439
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 02:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797905916; x=1829441916;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=usJo1p3T/8om/AKG8HynYMCS/8xSpMiyThDkwsWqBTs=;
 b=KNDEGlIe8zTLwzApNeAEyHWpgcHyOhN/1OkbYA5ebBZaW0C78pDdgTZw
 hy1mvFI8feGjXOCCBFLARC1yChXLEydwarRVkifJ7xQ7zEbHUraH+gN6a
 AvYDpbAxw1JPPVy5rN+UatboEe+3Z6liX8lvYb0Uo1W+HFSLISLpaIw3V
 PKO8BB0+J8BkopDKD4mEPpGZ8ML5hKw7BRxLqrZuhvGoeBmD0Uqs252lN
 29MFC+E7AxcI104+Fy+YWTuL1RFO/eO6wQGwf3oEbq+YUHAKML2f1x4K/
 DPgsm06EY/zpX9nykIxiFbMcNf6clF9NWbUIG3eiXzMHJi37q1k0X8N50 Q==;
X-CSE-ConnectionGUID: DVUKUqkdQ2CgdzYTbKC4Mg==
X-CSE-MsgGUID: 2aXmta2mSXGScTnHPKMpww==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6920863"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6920863"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 18:18:36 -0800
X-CSE-ConnectionGUID: YIFINONSSHG3quD9C8urSw==
X-CSE-MsgGUID: duGBNnioT+2yZk/EgQfLuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18846147"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 18:18:35 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:18:34 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 18:18:34 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.71)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:18:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBoA1tiJzmTH0xgQdf0LCcd1rol/SA+alS44woqGIrJn+3KBF5G7fKY2nAlrSoUYpJUKtW246i97R5TbzVfjsSGBlI0DSyB6GSH4QBV1WtitNFmjroBw4vbLtogp93WJY+wAwdWUav9IpCaug/0xiCU63CQZsZDfCmtWOo/iX865Vky8TRdw7t0RY0XZaS95w9SrXauyj5sadFOI0lL5KN6uDS9QMYJS/w7cB0CxCjVI4vnuF39LyPVgwjHJ1yiBGFoLwuV/Wkr7H/GzQnNnKHea8+MSTBZYT5qFajCUK25tLrbYTL48BcTzWkoE2frf55Hzue7ToznlH27JMT8pmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=usJo1p3T/8om/AKG8HynYMCS/8xSpMiyThDkwsWqBTs=;
 b=cXX2AhgSipBZh67mInEpyU4DBSxSgNTvz7D0Cxv9hsyMVhx1C5sg3PZx4eXqlge8RAHFp0PI2qKSnEii+CyhNV/JI65O4RIugbl//YY/GoUj08kyV7xvIAykx2fKt4N6l0zKY50cjo8BXyLhoJYjJaA281smtBaw/kG+RVNfHeaZcRAIb00y41O3Fux1H6PPf4LcUIcovC6dqwo0Be5jauPcZkVk7h8bOaZ+kU7ME+9dM9xBLdwjMw5dO6G28ZHN838CWbocjvBC9MYBXGS5ndE2Pw/0LPS+s1BYOQIdeEtLMJeG5ZdbD1ZykM2WOrXpuL5gh6N41KBzKJOFrJB/vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB4847.namprd11.prod.outlook.com (2603:10b6:a03:2d9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 02:18:31 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:18:31 +0000
Date: Mon, 21 Dec 2026 18:18:29 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 2/2] drm/xe/svm: Record pagefault error on get_pages
 failure
Message-ID: <aynd9UoKc+0rXgrA@gsse-cloud1.jf.intel.com>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
 <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: BY1P220CA0021.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::16) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB4847:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a5b33e8-3e98-4dcf-d278-08df5fd1dfbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qPqlV9MXTOGQ1xX/xPq2pMTdAMDVkBHBjnby9h5GsERs/Q1dPeAQlP4tU973DvoWxPyYYV8BmgjQ9jiqZRuzucubhT2I7sFajm6oaqq+kM/HQgLde/jKg66TsY4MFyFNZDydvBdL8my+8i0yhhzkCVlKd9BzUrbfdQeE26EZvkzIesNCwW9v+N0BKV5xeEmSjDAWEgs1ac0mhq+mtwIHrM3qkN3nQTCf3SU7h6iSk95RD1xz/2oNDqePgivOUzqRyEVFxIX6nHNqswvKfOS1msQ/kK3pZjaEGqrU2fsb/GHT+IvmsRcFxhjkYsbg1BnaYbSXjM19bg/+CopYXlkqT/nO8ffcz34EZzWxzMxs0AEN7XLlUEM0Ch4wcH8WMZnNzM4YTkH+aO/faYCBVu18SbK8fsyqOi4ESYbiF4LIC1cXf+PYaiVvjNPM78TGC/bcbant7feAifP6HQQYTITZ2LYMniXxj72AommFtYLMaRAH6IHchCej4MZFC4aOjsR/5jnfJmnIZB3T18lAZ6ANppPa8I5e8xpovVyoZn+5FJklqkBJR1sR7uL5rKdbi/Efiu0cll81Rn+yuM8UXQJfB+j0iUL6e3EsOZab/A38UUBkae03Rv4hwRISmJDWKezqfL7YDhpf7nmF+xYrnN3braiAFpeEqO8hHVwn72/wX4E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kheVWUPtRhmjn4mFaxPekhbOcZBgv93v/KesP7CcrjLhX6IsSKJ9g+7vzAXD?=
 =?us-ascii?Q?6pqnRBGXI4BdWXxnCkQhnk1e29DOwkUeaJ1cnjquwGAVubw4g4cTev3qWgg1?=
 =?us-ascii?Q?4x1Ccpiry8g7XrCzQHCAJGrQoVF/hrZNQI226v4Arsd9yhMg6MDqLolKAPGQ?=
 =?us-ascii?Q?IoQ1houtpSk890MSkSHSDqf7gHDrJAlrbtrXuzT560EBX6k66ZEFr5i867sm?=
 =?us-ascii?Q?gkBcPeo+WhmV5mB6vIE4kQjnGco+qO4NJa+u3hJiBLHDsidYaYUzwF4FKAgE?=
 =?us-ascii?Q?OpsEQNy1xdrYJN/tIsxHozBANyVLL0mfVVaqrOC1T7JIl8/vvINL4owwfTaU?=
 =?us-ascii?Q?7sQ/63RAzDdadnZGBhteKxPi7q2qoE/Wc6StRZdsIYBFFTh20A+gpoqaJq8F?=
 =?us-ascii?Q?Ptbjvy8cjOLOc6j+oahQRgJw1shOenE4G5L/7dlCEsSzB/+hDMtJpLLUU8bF?=
 =?us-ascii?Q?8bjoJVK/KtEhFz1WHf956jktwIwNG3i2lipATjNealyXD7l/jGVWsToAp274?=
 =?us-ascii?Q?0Uy2o39/vT3jWS87xj7Qq50tlyMqobhM6bwWl8HyQ1I9QC3EReTBa27akjzJ?=
 =?us-ascii?Q?BpMa1mBA8wUREkrarqioLtCrhuL7/eE+RD8Qliq3aIyZ+rva7CoTclQhLVuU?=
 =?us-ascii?Q?kCA8ohCHMJl6DY90bJnf0muxnfZEXZ+ZH6Uxeq+VFzzTKQDfLYFypiBXCHfL?=
 =?us-ascii?Q?/KEPLL4TwzGBArZMITsXrq1uFJ+4yQb30M4hfpxdx7bzjoa/A+mgvUw6Kh30?=
 =?us-ascii?Q?7h3P+uLMVR0HKbdEa1sEKYNdrOQF++sPRfOPM5PELBHrR131IGe5gGu80kMC?=
 =?us-ascii?Q?an4HlMisUMuw+FCt7uMjdoT4sLdDA5V5iDQDzjxX1nuviW1bFU6DXdnONsIq?=
 =?us-ascii?Q?CQynXL/Q+Qu9NNkEiObTWWHvQbLcn0oJEi94aUoTqIjJpE5jy7IPcpi8n73m?=
 =?us-ascii?Q?93pzJLeiTSUzlsYEMYxOzIXHL0FjMDOB9BZaRLZV1xYv0gXTPwUCjT5Z34f/?=
 =?us-ascii?Q?m/Z8GZUDIqXTaFFeKOza+QNkCnnOTvWJYrkpqqba2GV0u8rEtu7zhrebCzEr?=
 =?us-ascii?Q?q3fk26aVC9KJABzzv4+56uTPQ8g18w+XMxXbfJzzCsGyRDtOO2xXRJtggh88?=
 =?us-ascii?Q?VqjvCoTFVXGvE24GNptvfrtDXn/DAAHissgQD4rM6Ra00Ezh7Jy4WyYoVYFw?=
 =?us-ascii?Q?FmStgdKG7+SagAUSJLrkIs/2a3yJodowumC6Rz7iz9FhqDLSolVSSW4BFOJ5?=
 =?us-ascii?Q?fdo0Q9tYudZaBOEQG6chCKXyaijv4he+LZmxVzuUYBVRq1a4vvT2HcEQQw4P?=
 =?us-ascii?Q?P80uGrJGeCd6WIun/FgWtJsxAvFASuaxhC0f0BE9/PFcli3ueh+/Y2KyB7fx?=
 =?us-ascii?Q?CuAM3HiiAbczElVXSTrS9uExH/Q97JyO2ihbxpqvzy/k2b6U5yCwMIp1IU+h?=
 =?us-ascii?Q?aYsv8KLLfoJg+F3cYg7rYYk/ma30N4M8G7q6NMAKcHUpgFcCAB/EhzNT+lmG?=
 =?us-ascii?Q?UefK5KElZwV5ifm6AWSqE86lgAZpfe7NDVDNrWvKEXqgU0MCeQYzbXIKe063?=
 =?us-ascii?Q?wb0M42x8wcsjNyr82Bws9t3dkQSCdb7/qBSA1k0VbssgkGBaHVv4BDkpDWI9?=
 =?us-ascii?Q?TP4CgC1Bo26qUHd8IJ6G7sZgGMRPHErgEy6HXaEMCe++x58sDKg7J4N7BZ/m?=
 =?us-ascii?Q?w/uGW9O5kI1RrBF49BVUuFlVk5K+3mY8koTea2SO08DTQHi89Sh6qftkkJsc?=
 =?us-ascii?Q?N9NZGoUg1exFtmNpn7G/MP59cyBPlUs=3D?=
X-Exchange-RoutingPolicyChecked: OIGY3D0E0xECqpcMBLuHhDlqRWI+qQBI7IGey/xP3wLWNkNGHp+AAnWwZmv2Fwea9cFcXmal0WGaFvTJQz9o1BZTlreZ804tGXcjzAn2+8aCDr7WjJwPdH6XAfRoPSI3kdwHbYt/tXmbd/RxDuGTR6FR74yD17/M89oHBYIxzG24jE0grEti1vK0Ltb99ZEEHHZo8zO0/F0ETPU4hXmNve3lV6irNdnOPlQG+Wxk3NfxOn4GN6LfxerlDuk1xQIMpn8nbExO4L+9ZiqvB+1Ag2uNh0kjL/OUKhnpjQMpXKRRr70a1WND4yXO7SvLpq4zqe2jeHR6T5ZCxQXodcQ20w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a5b33e8-3e98-4dcf-d278-08df5fd1dfbc
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 02:18:31.7825 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c2xhXJ2dpRFfC6s8bJT2X5E6gzi9AvtKjPi2Ij6rbm6G98Blu46lOm/D8FP/BpSDP8Jg7Y9QY/QOQs9E0Yc3lQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4847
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:45:53PM +0530, Himal Prasad Ghimiray wrote:
> get_pages failures in the SVM fault handler only report the generic
> SVM_SERVICE_FAILED. Add XE_PAGEFAULT_ERROR_SVM_GET_PAGES so the failure

Can we get two codes - one for retry exhaustion and one for early error?

Matt

> point is identifiable in the fault print.
> 
> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pagefault.c       | 2 ++
>  drivers/gpu/drm/xe/xe_pagefault_types.h | 5 +++++
>  drivers/gpu/drm/xe/xe_svm.c             | 1 +
>  3 files changed, 8 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index fdc20ddfac27..4e93a49a3621 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -616,6 +616,8 @@ static const char *xe_pagefault_error_to_str(enum xe_pagefault_error error)
>  		return "SVM_GARBAGE_COLLECTOR";
>  	case XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND:
>  		return "SVM_RANGE_NOT_FOUND";
> +	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES:
> +		return "SVM_GET_PAGES";
>  	case XE_PAGEFAULT_ERROR_SVM_REBIND:
>  		return "SVM_REBIND";
>  	case XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK:
> diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
> index 56defc05922e..dae85afa0a05 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault_types.h
> +++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
> @@ -94,6 +94,11 @@ enum xe_pagefault_error {
>  	 * an SVM range covering the faulted address
>  	 */
>  	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
> +	/**
> +	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
> +	 * SVM range
> +	 */
> +	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
>  	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
>  	XE_PAGEFAULT_ERROR_SVM_REBIND,
>  	/**
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index e7ba7b4fc9bc..403e6b539e7b 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1401,6 +1401,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  	}
>  	if (err) {
>  		range_debug(range, "PAGE FAULT - FAIL PAGE COLLECT");
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GET_PAGES);
>  		goto err_out;
>  	} else if (IS_ENABLED(CONFIG_DRM_XE_DEBUG_VM)) {
>  		drm_dbg(&vm->xe->drm, "After page collect data location is %sin \"%s\".\n",
> -- 
> 2.43.0
> 
