Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F6A606A33E
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N765JyKJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA6F810E09F;
	Thu,  3 Dec 2026 07:38:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B073610E09F
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796283507; x=1827819507;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=df9N5ZCXLf+wZdjcIp4nwCmGUuBlGTjTN4GiEJNu/X8=;
 b=N765JyKJC993CEc9W6VsDTBGI361qezP3uAnK6f2y8xRmsxV/ZyDeSWP
 T/3VPP7nbfVrjHebeeFrSP1s0FqkzviTD7iiZ0mcbpGYRu6usQGsfFBKN
 5ple+iqqmNkRjhr7znUZp8STzSZd3mysyZPx16auGjTBJ3nWeznqiX9ZT
 ntMgcGROC9fDkgtQxsbxN6iVHkMMrirDODBAygGJHpUk1nW8qDmh+3wwS
 +TrDNhlOsE0Hqqnax88ysecZGVsozgLrQZeUGXfQ98xcuZbHcaZS8rBjK
 Z3+PT9yaup8iunDdaanNz9IkCojbcRHXSn8rzBgr+pU1ZVBvyMP9HR8Xw g==;
X-CSE-ConnectionGUID: HhxPf4nHR1Ku9B9i9elV4g==
X-CSE-MsgGUID: 9eSdm8eaQZCIjKxZHHCRmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5144460"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5144460"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:38:26 -0800
X-CSE-ConnectionGUID: /PyNeiMbQvq59qKKRAL6/A==
X-CSE-MsgGUID: 9S/IdEWiSP+bMzHu3s45Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13558233"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:38:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:38:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:38:25 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:38:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p5F1hwt1FUHs5px3wL02KQQMKF1V3FhFBqcuOFI13ykCzbTMTr9eoljmlv2lYWV5qBW55712S7Oex/HtYbYtmjuj8SWgLOR0C5N6BEe9cXK/+qxUm6gcuS9KrBoC+Lj8HUGNO7tAcZto/J+tMsytB3iFMckMwkjAKahty5G7Ftsyg39Wh4i6lxu3Khx8hCkivRN4h6vssZdoBhnm67m8HyJgaQNwMjd6uOBtMfsQCDBjkIHI3GRAs7bphtQqPvWYEBnv+UJ2181yEmFsGuELT9NzwPAaJP0GrI0l6XNI+QMcewdMIJWC83if7vUsPBNKV4PbsydoU89U5ENss490Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=df9N5ZCXLf+wZdjcIp4nwCmGUuBlGTjTN4GiEJNu/X8=;
 b=pIwP0ih8+tnPxFk4M3RFC29lqzZpc13ANsvPtbaWujyHAK5H5Yp6FL2jKfO64vQl1qCtKLvE+rfsU60JucxkHk1NEr341CW89DA4pKMXb00ECN2+6AAj+d94OKawt5o8ssouC95U7hu9viEdeeuyTXhgIgwLnywnSHaysHYq8o5q73sgXlEO/DoVQa3B2mtKRwPIHQN7fTnP+cJJ4b0P2t6arKa8BWfNLadvQoRROmoQQHLag6G7nu4t7g6jg+6DKUdUtUG2ZrWVkhjS6KealC6WMlL0f9tMY96x7DplFGTvHgOOvzsKJLQTQVvbvo720sUzRC5wAgnxghbMLluI7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SA2PR11MB5178.namprd11.prod.outlook.com (2603:10b6:806:fa::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Thu, 3 Dec 2026 07:38:22 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 07:38:22 +0000
Message-ID: <37f0bf3a-8d7e-47f9-8fb2-ea02601ecdcc@intel.com>
Date: Thu, 3 Dec 2026 13:08:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-9-mallesh.koujalagi@intel.com>
 <dd8c3ac9-bcde-44cb-9888-3d5a44e4de75@intel.com>
 <4fe55e09-bd85-4a95-a1c3-0bd94d4434c7@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <4fe55e09-bd85-4a95-a1c3-0bd94d4434c7@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0308.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::17) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SA2PR11MB5178:EE_
X-MS-Office365-Filtering-Correlation-Id: 01e9e7c6-77f4-4091-8a89-08df51106815
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: VWMhFWDFuazXfYH+eZq/7iFLTZz/MeB3CNM1LrvcnxknuV6ZcQdIDLYE5vA+9eL6L2aMjhRgb9SYESvgDuWzG3c65PEj+Bv4cOkSxa9ncSx2Dw/wK9f5mewKuRuS5KlCoVbGptz4OvG4/nCi2IsGdJ6NAa3p95zyD5yQSNk6oBDz3pbUd0V0GF5l7EmtMzhOhklKO8HRpdrq+EW7DHmxpB3yCpDIc+Y+d0Ke78pG4hOvYHIaWi7KNlWf0meoGPMSdWKVM5eUkKQ5wUUlnuOEDzZxY62RY6FkCGTPJx7/hG1VmYYrsHu6ydIu7O95trtTSoaYqTP4XRqkQBYJpt7msI6m6xJQCUrjdwui8UOZmfChUAderuwb5h+MnpXNBLneDzuWiBpBH7dLo4j0YFXDTz2Sm4vNbjDuNri1nx0JtSqasyE9Kd07eWLStAJd3QjtgBEXouiopjF8WNOU7jXlvl9Nyg7cL9nPdkSYWfhperjTjrxrsgJel7oNJ1PsGR/P4M+gdtNIKBsA0uD/Ll6WTdup4IzFPgpDTapqXOH+t95fEzTb6nfhFL3mQHaJwDawW5RXprgjFpsyYeUMV2Zwhu0FOcRMdqBy5BsepHftAkvAAPDzmPu1LtDWxf39wlNz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1d5Y2xUSFYwWW02aGRzN2EwaVk2SGEyQndHUE1GSFJZRWFFSkpoN3MyWEF1?=
 =?utf-8?B?QVFFdzkydmhhS00wV0h5aHRJS2s2WkZGTVp4TmlVSFhTbE15SmNxaU5YVk1V?=
 =?utf-8?B?U1JGUUIrT3RybkdPU09YWUVIRWRxdFNkc2wzSWRVV2NhVEs4bVErVjFsS1Iz?=
 =?utf-8?B?bzNqUUQydFV6VWYrOWJPWEx6Vk5VdHc1dGVCOElqeGV2ZjVOcGZUdFhDejkx?=
 =?utf-8?B?ZG1kYm00SHhhZzNWVGZ4ZjM3WERnS2huU2I5QVRnUmwyckRUNXdwMXhaVWtt?=
 =?utf-8?B?N1p0L1k2NFFuWFVnK3REZlRCZG5kdDhwL0lma1Rhd1B2WG9aazJlMDBSdEt3?=
 =?utf-8?B?VnNBTkUvR0tPMkhYTzVxSUNlS0I3TGVHN0plQmhZZzJzaXl1TzUzdlJRSzJm?=
 =?utf-8?B?Q3hXeURXZVl0REUvT29EOUJQK1ZwT1FIbEVDR3FET09oSUhJbi9sNnM5elVl?=
 =?utf-8?B?cldVZm51a2N6bkxteGZxallUakdnV1hVSUk1RTRYNjNiQzhLZmhETkFDNXNO?=
 =?utf-8?B?dUxHbExhcklxbGllS1R3SnRuaTVSWERDQlBtY2xEVzE3NFV3YmY0bHQzVGVr?=
 =?utf-8?B?T2FXWk9nRDBSbzV0eFVVUGI0TWk5Mk1ZWHhiWVVPMlJLOHRJY0pjSmFpRUU5?=
 =?utf-8?B?aHY1S0lRQ1h0dytkVmRiOVJMWURCbDZVM2t2TmUvaXlGZ2hlWlBrenFlWDJQ?=
 =?utf-8?B?ZzlYZnpIdU5tYzZsaXJwNHVrU2s4cUtoS1ZBMCt0U1VQVVlCUG10czBlSUt5?=
 =?utf-8?B?ZElsNVVGTWV2b2RyTmd6UmYzUmpRYWRWZzNOZERMcXIwMExhTy95dFlHYmpN?=
 =?utf-8?B?Q2FPU2pWV0szcURSYVo3TWNDMElEd0tFY08yUWtoSDdqaHdkMnJwazFqNE4z?=
 =?utf-8?B?dkxhTlZJcXVwbHNLZllVbDhIT28zM1JSamRaamRxWCtKVmY4U0l4bHhyNUVR?=
 =?utf-8?B?TEViWWk1YVVZMWJVblZLM2hIOUJ6ZkliTDBjYWlyb3R4VTB6cjRXTzE5OGdt?=
 =?utf-8?B?bG9IOW9JZzZNdWtEdDgvekhmenFVMXJWa2xzcVQ4WVNkNy9yMEgydmFuNDhE?=
 =?utf-8?B?R1FITC9JdlVWUWhheTBhcVRsU3dSWWpYNkc2NlBNcWliMnRiTFdnT1dvcjZo?=
 =?utf-8?B?bEt2U1EySVg0b3E4NFVJVlE0eUd3UW82OXlvcHN2SHkzam5nZnB2MFJEOUtF?=
 =?utf-8?B?REFHWlVWb2hadmdkeFJoYnJJRXVia05mcjZjYkpMeWZXNnpoSXo4VUExdS9t?=
 =?utf-8?B?QUFkYm1DNFlHcW1Lekd2cWQ1QUpIaUlxQ2ZXa01KdE9JcG5LV0liZXpQcXVw?=
 =?utf-8?B?MzRKbkg2RFBlV1NvVFRNbmJTQmx4NGdpbzFtdThwTXdHRnBZTTFOSGZ6bm9z?=
 =?utf-8?B?ZmNuQThmeStVSnloWk5sZktKc0plYmxsbVNqMCtwREM1RjgyUWg5MEZFWHFa?=
 =?utf-8?B?M0toa1ptS1VvbEE5ODkxbVNYZHNHek1PbHZKTmdIU2N4aTBybVFaLzVmNWE5?=
 =?utf-8?B?WkNhYjBpbElNcm5Fd3l5TWR4YVFhSUJIVmpGYVpuS0dSV1FOTjFNN1duZDVG?=
 =?utf-8?B?SjM0b1VMUy9WSjFMdWZnbmRWMmdBR2F6NUVYL0w4dmpGUUlIQStuV2hnWExF?=
 =?utf-8?B?RXVGL2lRUWZyVEwwRk80aFJlZ3FBRnk0Yk1PWXZGTXV3YjBrTm9XVzdQSmNX?=
 =?utf-8?B?LzJhb1VpaGpvYm5pK3Q4MjBoc1gxRThXTXU3TlF2TnlRNGswYUVoSEpnZkR5?=
 =?utf-8?B?azdRaHoyeGxwaHByUkNDdWtnZzFSVzkxSndraXBBbnRraGRadjJ4VnltdkV6?=
 =?utf-8?B?SnBTSlpiZytoZ1k1aDZubTJiN0wxSi8zRUx2Q2hVQ2U2NElFSE5tT3pWRlJQ?=
 =?utf-8?B?TTVCOWRTZEFVc2xnelNnWFBXRmpmUFZlN2djZGxIZGc3STNxK3hiV3FRZnA4?=
 =?utf-8?B?dmZsbisybzZhZHNkVG9HZ1VMMzNOQkFWWFl1QjFoMW9kUDU5QlFqNUowVldG?=
 =?utf-8?B?Y0hheWVvK1BtODdFTTBQaUJ4Y2U3L1JJbktJUWlmUjd3YjJ3bDhJVlh2Z29l?=
 =?utf-8?B?a3UycCtvYk5iMENnUzRaVUlHcEFMMHlCenppOVFJMzlXdmxSVkNSTy8vMjNV?=
 =?utf-8?B?SEJXQXRqWlg4dW94cjJqaklVR3NqaHFzQ05JdlZlYVBZY2U2WFZqMGVmSUEx?=
 =?utf-8?B?YkgzSjFhRUNuTU1nakpZQjdHaVhUMDZRWDNGYlhPNFdUZXRLNXo0MnVZSDQ2?=
 =?utf-8?B?NzdJMnQ4d3dHUktWcWV1R1ZJVGtmQTlveXc4ei9hYnlUbXYvajdIZG9pNTRV?=
 =?utf-8?B?bE14Szh3Y0tXT1c5SFVmL3lqYTJNbm9ONFpNVGt5ODFtOHRGemhTdz09?=
X-Exchange-RoutingPolicyChecked: TErmxWf/vL9o4QtZKHDucR/GmGY8ho4/coFQIus3m9A/TZP+04tYNhIjg9qsVCgH6dJNZggc7HsEgiK4BeLLshOBuUtI/hg+YzNSyp9UPRFQypA9UUXvPS7roScYAHJJr9YjjSmZyA8ogiAITsMm7iSddFe9WO7Ap1TGa2bcCRqL8Gtg4Aj5m3cOEpJtIb52O/Dwor3lpE27ie+yLv7tofByWchPlMOEiBXFq37vpcDohCJp0AHr5pRdgiZoCw1iA7AYSOW7czAjTcj9uWI1Fv08Cn8LFc4ahXQikkzkvEq3pmCcBLb4xGGt1DP7IGCtzhmxdIHS1ygqK4TDJfmHhQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 01e9e7c6-77f4-4091-8a89-08df51106815
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:38:22.1944 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y84IotxFBxsWb/c0bOoTrkdB8Co2R9OF89f97se3WLFLOEObX869l7CNmOGzIPT3LZtpUyGGSd+vJw+cte4GyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5178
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


On 03-12-2026 12:34, Mallesh, Koujalagi wrote:
>
> On 03-12-2026 10:58 am, Tauro, Riana wrote:
>>
>> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>>> DB-ECC errors may be reported repeatedly for pages that firmware has
>>> already hard-offlined. These repeated reports are not actionable but
>>> still generate log messages and error events.
>>>
>>> Suppress reporting for such pages to reduce noise. Keep reporting when
>>> VRAM page offlining is disabled, as the page remains in use.
>>>
>>> Cc: Raag Jadav <raag.jadav@intel.com>
>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>> ---
>>>   drivers/gpu/drm/xe/xe_ras.c | 30 ++++++++++++++++++++++++------
>>>   1 file changed, 24 insertions(+), 6 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>> index fa23325fb691..b92295539499 100644
>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>> @@ -398,6 +398,22 @@ static bool ras_counter_is_valid(struct 
>>> xe_device *xe, struct xe_ras_error_class
>>>       return true;
>>>   }
>>>   +/* Check for a repeated DB-ECC error on an already hard-offlined 
>>> page */
>>> +static bool is_recurrent_db_ecc(struct xe_device *xe, struct 
>>> xe_ras_error_array *arr)
>>> +{
>>> +    struct xe_ras_memory_error *info = (void *)arr->details;
>>> +
>>> +    if (arr->counter.common.component != XE_RAS_COMP_DEVICE_MEMORY ||
>>> +        info->category != XE_RAS_MEMORY_DB_ECC)
>>> +        return false;
>>> +
>>> +    /* Report all errors when page offlining is disabled */
>>> +    if (!xe_ras_get_enable_vram_page_offline(xe))
>>> +        return false;
>>> +
>>> +    return page_is_hard_offlined(xe, info->sw_address);
>>> +}
>>> +
>>>   /*
>>>    * Fetch and process offline list and queue from firmware via 
>>> mailbox. @notify_fw controls
>>>    * whether firmware is notified of the offline/remove action.
>>> @@ -880,13 +896,15 @@ enum xe_ras_recovery_action 
>>> xe_ras_process_errors(struct xe_device *xe)
>>>               if (!ras_counter_is_valid(xe, &arr->counter))
>>>                   continue;
>>>   -            xe_info(xe, "[RAS]: %s %s detected\n", 
>>> comp_to_str(component),
>>> -                sev_to_str(severity));
>>> +            if (!is_recurrent_db_ecc(xe, arr)) {
>>> +                xe_info(xe, "[RAS]: %s %s detected\n", 
>>> comp_to_str(component),
>>> +                    sev_to_str(severity));
>>
>> All error components have their own logging. Downgrade the log to 
>> xe_dbg instead of another check
>
> In next revision, I'll make hard-offline scenario to xe_dbg with 
> check. As you mentioned in 
> https://patchwork.freedesktop.org/patch/775458/?series=180294&rev=1 , 
> we need log info to debug issue so I would not change that part.


Sorry i don't understand. In next revision will you be downgrading this 
to dbg?

Riana

>
>
> Thanks,
>
> -/Mallesh
>
>>
>> Thanks
>> Riana
>>
>>>   -            /* Send event once per component */
>>> -            if (!(sent & BIT(component))) {
>>> -                sent |= BIT(component);
>>> -                ras_send_error_event(xe, severity, component);
>>> +                /* Send event once per component */
>>> +                if (!(sent & BIT(component))) {
>>> +                    sent |= BIT(component);
>>> +                    ras_send_error_event(xe, severity, component);
>>> +                }
>>>               }
>>>                 switch (component) {
