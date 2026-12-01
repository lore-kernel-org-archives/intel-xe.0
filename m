Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF47606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 13:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e6pWDawO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0031E10F914;
	Tue,  1 Dec 2026 13:53:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D05B110E324
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 13:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796133221; x=1827669221;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=MTiKh4lPrXZACHc9MfVDANDLYg8OrkAsroryZj5uWk8=;
 b=e6pWDawO0pmdgvKmwWN7d+Jyfh4fCYHrYfJyAJCw4JMj9Xmw5gIJBw64
 Dl9AOhgpvPVVUSHDPp8tF/jLCKMBy6ipBy7KCedeJDI1moQHkIqB/DQz6
 F5CuVfu4Sm81EToVLQV5p3IfYAQON6zeOwVE2Sh2hDC7cPdYHaIbTnTGk
 qTctBXwZf1QhvsBO82QrHuBx9K3ZycwU6eKFmXNXygfdKqDEK64mqkNBu
 TmWIcWY3HX2zX0Uy24RK5iUoDJ0lGJXm32nTmvMJT7GSXx7em45T28q2m
 X5sEfRziRqjgxM2U8MdYW4DER2AlvYZwkY9fLIyYsmmrAoW8R8xwsRP9A g==;
X-CSE-ConnectionGUID: KU+QNcJ0TAqV5QLbGnIouw==
X-CSE-MsgGUID: B8ynt1KsT0er8mB81pjgmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974574"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4974574"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:53:41 -0800
X-CSE-ConnectionGUID: jMK5atkPTT2w/lRxO49iBw==
X-CSE-MsgGUID: ysL8gWKDR8WwN1T0S5qMwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="15212721"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:53:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:53:40 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:53:40 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:53:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LI9lX26L7qUQ+hYCf0R1srUxnBSRCZ1817FofbXx4AbyetBHRqQtGgw0JM9j5R7Q3bn+UdzhEYd6cPj+9gYh4MU9Gkh4zJgbZbTP/PZgF2LUwjXZBi1/qqmzJT0Ft/+j0tMK8RiU6yJByv6/YgORF6BvwSxjlxrZvy/CiIiSNAEKTUqoqw5ZR6ZQr8bTEyW4qnhn8bCN0DJ3vQfkaeTjIhGtG4szkfq6CI6oXL6AzcC8enM3MotoJCHycjZ+1hkiUtQM+jwgDwyFTCv9pDj4yB1Y6pUAtI3ZWBwL5Mudqh3i6oObAMO++5UD61GZlS55RAcapL4aHRxqA24Ie0yIkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MTiKh4lPrXZACHc9MfVDANDLYg8OrkAsroryZj5uWk8=;
 b=Cz3BZ3h4WOfHHZ9+bs3tYbV1vd/Wmsb0pw7bJ+gXQin99oisOnAeOwuzmAs2drBHYDXyQLl2yM6fjbsWYQZsx2mFhd5Vx2bfCjju2dLL8OBraGVQH+aXDz03ndP7ajRWJSnA+ofRlJo5aq/VrnBVn98RsuDuo53Bho8pLWyN0tzzVIfm0t5H5GYPCu9AlMVpKRT7SeWHIJzIXdClVlymIadXeOmbfK7clTTHUFPAJJUwfFae2Ws/fm8ubxKNCzeaPPKMlyxDDI//gNzs5K5EYxxknL/HgeJMuiSHyYVNVPBY3ZcztVjOhS8Q8TY4juYjMhBCHtZI7/NDE3P0Qiz4Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 IA4PR11MB9036.namprd11.prod.outlook.com (2603:10b6:208:565::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:53:36 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:53:35 +0000
Message-ID: <b865aa55-a07e-46b6-adfe-d18dd0be6090@intel.com>
Date: Tue, 1 Dec 2026 19:23:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/xe_ras: Downgrade software-caused core compute
 errors to info
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <raag.jadav@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261130084522.2247884-1-ravi.kishore.koppuravuri@intel.com>
 <20261201054038.2269189-1-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261201054038.2269189-1-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0140.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::9) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|IA4PR11MB9036:EE_
X-MS-Office365-Filtering-Correlation-Id: 293e4599-9bd3-4b35-0adf-08df4fb27e55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|18002099003|22082099003|56012099006|10067099003|11063799006|261022075727099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009221227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: /9+bbTFSBZTetukupKmyUMsq3q2ZuTLWgEucDiVUsApR2CnMX3e/1beKrxXeLJCE6zw8GAMvDCaq/9N29FTOoRcqVjmq92rvdnh1QGUaz64zlIw6GlKkSzcqfRmQUOdYj4uZxsdKPMMThCCv5WH8lMDLW0uz3JFqLamMbzWq5rB320QdwfZX/eZgDOH0NHK7dpPVSgRv9CLJdNfRLud3Jj/gZ033yXHHbdFyvRxQL52hr6X/ZjbNYtR5PiJ8U2R18yjgyT3UgB9jv+7u2wJwtDrf2mEjluNYEMXd745mCN/SxTtpvQNoN8EyLQwFkH4FHZdRQE4ojYQUpEn+D0qTQOoV2HvdEZf3buZ65MIUgyO1DsIuQRxg++Ppz5NrLwNZJKRoEIpmKvD4dxfOpKPoa2Mb2ztj2jr7N0D8L1HviNIBLW+RRr79lTnJ3zi3xtkbYnB1uSVg8fwO3Q4zL+l6u/Pz9xQVgL2WfQfibBsLiv3BzoSM6kwqRgViIwlsaLtUXPQ300hIf+pkLmClw2qvx8CAZmWMLsUuy0ttuwJzQ8ejTSKbh8862P5BThpTbMzGZx22qzlyWoEuu0t2JqqoW+GxFnYj/C+h9nLQRFU9m0bm0tEJoCm2mBxLJiBbiGIs/L9/EKMLMuhbLbr2Tp5Rh+c6NJtz46TfdQ/zIDTtEqI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261022075727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009221227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dm9pd0hYb2t5TE9mNkt5MkxzaVZKWFBPbkxXbVpsMjVIa3U0TnozR2FVenNS?=
 =?utf-8?B?c2xQbzl2QTlNUGk0QUZjSGJ2OThmalhEUHc3NUNnYmVmSGcvbmNGZXVjeHdG?=
 =?utf-8?B?Znl1SWowM0RERzhNWTZBSlF5eStTT2ZMcFhnL0JNOUdkYWRwdDRNYkp3a2E5?=
 =?utf-8?B?TWxzNXg4ZHRvaUNrRjlqZEJsWEtmbzVQYjV4Z2g2MGVEd25zNFJlVTFueTRF?=
 =?utf-8?B?MDRYQnB1cTJMRUR4NXFvMHBHOFdiMUlXaWEwUkg1Uk5DWnBNVVhlcFhGcU9R?=
 =?utf-8?B?bklWblpKZUFDUDdTaHEyN3B2SDkrQkR3Sm9scHc2WU9DZ1pQMk5TZWhHbko1?=
 =?utf-8?B?STdwK1p3RWhuUGxBek02TFltRTUxbXd6dVdMSmlyQ3F1b01FMk9VUmhtYjBV?=
 =?utf-8?B?VUcvSnl0MDFmbldTUUh6Zk9XenlDekVUVnRDeitlTUtxYUF4aVR6UlpIR3l0?=
 =?utf-8?B?V1h1R3JkeDMrSHErMWYzVDhQKzNTRUhHdVhwZmZZMWhTcit6cWFLTVlLNUxy?=
 =?utf-8?B?cjVjc2R2Z2hiUmQ3NDMyUEJhZnZuSW9TRURuMHlSOEMxK3BPWFV0ZFdUdFQv?=
 =?utf-8?B?bmdadkIySXBpbEtremQ1VmlnbzYvMXNxalYxbVBsVUNCSEdhVlA3SlN1WjBB?=
 =?utf-8?B?Yk0zM01vWHdwUXBaK2VVZVFpN2szTExRS1pDVlVwMUswQ3lhYTFKNndEWmQ2?=
 =?utf-8?B?elFmcFJGZ2EydGMyaXRwSytSZnRVWHc0QjFod3FiS1VQM0tqbnNnejJBemRP?=
 =?utf-8?B?SGduQVJXRjlKQVBiWDRjUjdSTDVkcWhiQ2E2VWZKVmszZE9zQ01PNXE2OXlI?=
 =?utf-8?B?azFUU04vejBnSEF6TU5YRUFpWUV0ZTlYOUY0S2QrK3d1TFdWaFJneTNmaS9E?=
 =?utf-8?B?WHBPazE3dXk5TTkrVTdlVlEyRWNvN3diWUVNa2p6K2gyY1d4UEd0bWg3T2FC?=
 =?utf-8?B?dHIwT1B2T1ZKV2NUUVpsUk5mbkZDNWRuQ2tHSHJBZ0hqYldLM2FaOUVYV1FN?=
 =?utf-8?B?ZUEvSWp1Mlpsd1A3Kyt5TnNOalc2UzVmaUY1MmF1TG9ZR2VLMXZ2NWc3aWFW?=
 =?utf-8?B?M0pzNXZmcEFlSmNWblVjUzVWbUVkdGhvcjBRSmYxc1JrTU5mVUtyeWt0QnA3?=
 =?utf-8?B?cXN5TEIwMGNGZTVadFRlMmpRUnViU3hJTjdlOU1DcjBHaXNaSHMxT0VqNzYy?=
 =?utf-8?B?NWRhR2hzYVp2WFpUTlhhNmYzcm1RcmZHV0RXN0l0RElNb0c5bk1iMW5xanZw?=
 =?utf-8?B?NkxuZkt0aHcxaXBwTzNOZVJONzVoQWx0VHRIMlpiVCtCQ1BGKzhveis2OTQ3?=
 =?utf-8?B?RHBVbHNLZFpqWGNjLzNlQXJYTlBodTRRRkpTekxvTnZqQ213Wlk1Rm5aK1VQ?=
 =?utf-8?B?Zm5rN2JpRWFFZEorbmY0ZGM3TGNYUjNKK3lxeWZjUDNmNTBjeEgvSzViRTg0?=
 =?utf-8?B?eDlaTWZRamJUQmRZOFdXckZuODE2YkRZQkVaR0xyQ1NZbjN1UHpIVGhJWDVT?=
 =?utf-8?B?clAxaUhzSFBacjFqT0ZoWDRVUG56QlowcHZJT2dNKzBJNERtNkRNbW1uWXRp?=
 =?utf-8?B?TmFzVTBmK3ZoMnhYZklwWGlTZitoaG5Jd2ladVhoZVZmMExxU0dHMmRzeHZC?=
 =?utf-8?B?QXMvNElsRkZxeHRXMTE3bm5MYU50WnBqak5GWDVoZjlwMTVtRm5hR0V0aVJk?=
 =?utf-8?B?VXROc1p3eTVYSm5JT2V6Uy8xSEw3dWJtS2tTWUVTc2FxRDhKTWF3QUtHOURZ?=
 =?utf-8?B?MHdXM3BVa3NJZzN6WXBsaWQxZVE1S1pXdHd1bkdRNWozQmVnekdqS2tHQnBX?=
 =?utf-8?B?bTJrd0VFUVBzZmd5WWQ3eHpWOCtlU0x3SGRXeDNZUGFXbDFUbm41aEh4Q21Z?=
 =?utf-8?B?Ukk3bDNyWmR0bzZhdm0vdWNjUDM3R2tieldqeHNZK2Z2bFI2Rmd3VENSdTlj?=
 =?utf-8?B?Y2s2eFoxVWp4RXJEODVRYlJ4dHlrcmV1bHlaamt6ZC9QcW5KVmFiRGJKZERu?=
 =?utf-8?B?Ny9VSHl4SVlnVWwyR1FyNk9xYUsyQXl5eVRNR2Mzay9iZ0dHZlpFc3EvQTR2?=
 =?utf-8?B?UGRhTUlLTTNhQTl6Tm0zbzYzYzMvZEJsd01JYlJNeEVpelE2U2NOZW5FSWFN?=
 =?utf-8?B?NTRpQlBEZVcrZTV2VTl3WUZodEdCMTNFMW9hYU9vVit0bktPRnhOT2szV2Yw?=
 =?utf-8?B?RzNmSWhvd2grQWhUMjBDMlljeWVEbFp2N0s5ZkFZUGtsZkdiVzVDVktxdkpL?=
 =?utf-8?B?TTlEOFJpbVFrZjcyYnV3SVF3Rll1SVNxVXVocjR5TDIvbUhENDdVN2F0bHZF?=
 =?utf-8?B?bWxKTTZ5WUNEQU4rdW03ZUE4NnQyYUttVnhVRnJobWF4OGtmZWRmZz09?=
X-Exchange-RoutingPolicyChecked: ezPBCPVbG+8DYS5Q6aATXrMtQIFVfm1UzjkSJYdyFBZ7FPvW+DgJKqjYboZRvCH792TTl4qquu2xSqfYBxACzIoxuPF/XSC1Pa8vo6sS80Oba3KF82ee9sC7/ezeavDQ15a9PqicZif7COCYxdyshe7eFKECd2NN/4w0zeGSXNnU0xvpc1gdMRz/bl/KMMmgkGK8q1QB97DC143F7Mb+Wst4b1J2pFWVlGhw1LgjA31hYdlqbnxPdLGvg9ZBYXcrCMZ3y8DkW+jhzDzfbeEUNvIYAQDtJXyRCmtCxFYYJeRltXjDZtwttG+QP3i4poACh54BkfRtHZD15IA26mxyzw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 293e4599-9bd3-4b35-0adf-08df4fb27e55
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:53:35.3316 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UiROX558c38shYRNdxZb7lOg2cuh1ZIJvhP4epqkh+revOd66OvTWS/3Zdhuu1QLYzq5knZ0SdujiMl05tWk3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9036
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 01-12-2026 11:10, Ravi Kishore Koppuravuri wrote:
> Unhandled application page faults are reported by the hardware as local
> core compute uncorrectable errors. Users reading the resulting SIGID 203
> log treat it as a hardware failure, although it is a software error.
>
> For CORE_COMPUTE errors with fault code address range or page fault,
> which are usually caused by software, log them with CPER_SEV_INFORMATIONAL.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>

Please retain the version history for patches

> ---
>   drivers/gpu/drm/xe/xe_hw_error.c  |  2 +-
>   drivers/gpu/drm/xe/xe_ras.c       | 13 ++++++++++---
>   drivers/gpu/drm/xe/xe_ras_types.h |  4 ++++
>   3 files changed, 15 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hw_error.c b/drivers/gpu/drm/xe/xe_hw_error.c
> index 86b29f282837..713a7c7435e3 100644
> --- a/drivers/gpu/drm/xe/xe_hw_error.c
> +++ b/drivers/gpu/drm/xe/xe_hw_error.c
> @@ -460,7 +460,7 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
>   	 * system controller.
>   	 */
>   	if (xe->info.has_sysctrl) {
> -		drm_err_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
> +		drm_dbg(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
>   		schedule_work(&tile->hw_error_work);
>   		return;
>   	}
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index d14ee40d0440..2fc9ab2d308d 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -560,12 +560,19 @@ static u8 handle_core_compute_errors(struct xe_device *xe, struct xe_ras_error_a
>   {
>   	struct xe_ras_compute_error *error_info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> -	u8 uncorr_type;
> +	u8 uncorr_type, fault_code;
>   
>   	uncorr_type = FIELD_GET(CORE_COMPUTE_UNCORR_TYPE, error_info->log_header);
> +	fault_code = FIELD_GET(XE_RAS_CORE_COMPUTE_FAULT_CODE, arr->counter.product.cause.cause);
>   
> -	xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> -		    "Uncorrectable error detected, type %u\n", uncorr_type);
> +	if (fault_code == XE_RAS_CORE_COMPUTE_ADDRESS_RANGE ||
> +	    fault_code == XE_RAS_CORE_COMPUTE_PAGE_FAULT)

Sorry  missed that there is no local check here.
This should be added only for local errors. This patch would hit even 
the global errors.

Add a inline function for is_local_sw_error

Thanks
Riana

> +		xe_log_comp_info(xe, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> +				 "Uncorrectable software error detected, fault code %u\n",
> +				 fault_code);
> +	else
> +		xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> +			    "Uncorrectable error detected, type %u\n", uncorr_type);
>   
>   	/* Request a reset if error is global */
>   	if (uncorr_type == GLOBAL_UNCORR_ERROR)
> diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
> index 80f5d46d2dc2..a693b56334ea 100644
> --- a/drivers/gpu/drm/xe/xe_ras_types.h
> +++ b/drivers/gpu/drm/xe/xe_ras_types.h
> @@ -20,6 +20,10 @@
>   #define XE_RAS_MEMORY_DB_ECC			BIT(1)
>   #define XE_RAS_MEMORY_POISON			BIT(2)
>   #define XE_RAS_MEMORY_DATA_PARITY		BIT(5)
> +/* Core compute fault codes */
> +#define XE_RAS_CORE_COMPUTE_FAULT_CODE		GENMASK(11, 9)
> +#define  XE_RAS_CORE_COMPUTE_ADDRESS_RANGE	2
> +#define  XE_RAS_CORE_COMPUTE_PAGE_FAULT		3
>   
>   #define XE_RAS_INFO_QUEUE_MAX_CHUNK_SIZE	200
>   #define XE_RAS_INFO_QUEUE_MAX_TOTAL_SIZE	5120
