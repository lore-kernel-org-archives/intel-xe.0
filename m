Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B695A606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HEV7+uk6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AA0E10E77E;
	Mon, 21 Dec 2026 09:53:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F2A110E77E
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846801; x=1829382801;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=fXZOZX12ODqxK8kOYjeg4R7Cu3hN5uuwo52Lb9XCQZc=;
 b=HEV7+uk60faDnfZ9VW0fst2QqReScOUizretrCGF8qSXIbzSCLvEIUZE
 FdqOHJ+KiVs5Fo3Tk5zmUvZm+63qyNgUm8fiQG7hsBpA36U8OlCzwtSRE
 pVKi9lizmbxyhsJFYGiQO8gONsgmZfPJibuWvO+7nHH0zpyL6FjXcxflu
 y/nWFsbzRGtF0+3S73cbHb6GJPMwUzxKgWoBal0p9sA0Heg8Vm08mLAAq
 Z2gp5xSHsgeNujnu73vNyZVsX5BLgYAcY0carI5KTKXSGnZd9kV2jxqAb
 r/ljdHHUFYQug//DCWaZryVWc1oupU817OxfvIKXcHmYSJT5+elExSNvw g==;
X-CSE-ConnectionGUID: cFf4UtKVRRyVMXTBa78JaA==
X-CSE-MsgGUID: +DWdUfISSkeel1A3DsGu5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6850682"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6850682"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:53:21 -0800
X-CSE-ConnectionGUID: Yqr7B6wERHSiTnKZqAA4oA==
X-CSE-MsgGUID: 21B3xNNKTaivaf7ftKFogQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18828582"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:53:20 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:53:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:53:19 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.4) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:53:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tTdcy7G/ecKeuZ09OZM3k31rSaTUPba0k4wn8/FdSAAZedjH+wXY8koQqiNnodsUiOnoL6J027tMfvlB5cCXp48Z637a11dJGMKiAGhQPQI56nWP5RKa3yWUefEz5y98bxXZcpLPo7LE2aqXfyeLlL2SwWE0ZDULVlfkXBGznHbCEqvwj2NGu9nh/Uc7Tr5inaYl0YXaIVc58blq8k4NkqwYZ+4M0Qwm0n2tcwTsF5LvkldsblhEF49gW9YrEhA2sB1QS8SyEJ2iFLB5vmDJi2eooqMyFaf+3xZS+AW1HLCwbr5V2zHZtMFERm5CdwOfCRsu6pBpzS6bpEXoGkvCHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fXZOZX12ODqxK8kOYjeg4R7Cu3hN5uuwo52Lb9XCQZc=;
 b=eBxILcqJB/0z+34n7yPVRyJ+vGMmmyol33EgQKn/GzXVd+UQY+19eGwK27jO/PI72p1qCEV1qQ6ogmi4JuwH/bsgrEGjSFx5TOV/t/9NK1ZXACQg6H2EvbvndLIs0Va1PN1/PbTbVumh1XUw65HGYEwL/Q+XpB7nGDrRcwQqRDo2TaEuUIsCJTAAr/k1ZpvqEOrqKhnK7umfhUJxRGocsaH8kgVV9+ujU0I+LddPjpbyrabhAMN+k4o4L1x55g2hFbbwlYPl9qDs9rQ4GJpclrdH7XUC050E0DDTQsiPD/MIQiLreos8cAzpPNnyHFIG8mXjIQNvSrzvNMABuRbxnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DS0PPF5812CE227.namprd11.prod.outlook.com (2603:10b6:f:fc02::509)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:53:13 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:53:12 +0000
Message-ID: <61e55314-4ea3-4ead-95ba-841f5ad0ea2c@intel.com>
Date: Mon, 21 Dec 2026 15:23:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
 <ed489538-15f9-41df-8d81-a194c9423681@intel.com>
 <c86fc99d-d48d-4f63-bc63-45cd7d04eeab@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <c86fc99d-d48d-4f63-bc63-45cd7d04eeab@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0280.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::18) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DS0PPF5812CE227:EE_
X-MS-Office365-Filtering-Correlation-Id: 87e1e225-b70c-438d-26e8-08df5f483a0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261022113327099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 9StGnEvf9Oll1gTAF/kZlj8NCZbkb7/OEvmhErYQxLyhgjfki9mzDj0CWjo8rODmt51bAlhreXSMXxSdD2He7JfYHANQMxLPrthAvHVlMdJR/sZu1ua95v49HUq6QgKLU4AjvrbNpny0k/KhKlZsjLeBy5Y8Zcaa4+EtPOPKEzsW1mYtQbPyTO2z+cbM+ceNyn7tTc+auJv5lxoeZ9fPLaFiw0t9M2WjLtunfRwr3AoSTNsMIgRSWjw37UioytUGujnIcGJ3VFF+uF2ZniaO8RYr2V/xHwI2gfp+lGAhXco7gWMxeTgb4j89vFGhQffjFIHwgufqeBKF+aLDPyOa8+3sCZck66/iFGN63w7dvX3vjiTpf/KxSWmGMGvcT/CE/wsr66gMJ9K6DKywjpdD/mdZq4lee27mRdHcZkujQaIUEQtD15KcJ2IrggOx4PWjYMRCnrZXjt0uF0U4d8eG5ka6nWMDEnqViJA6mvK/0XoxEB2QEmIrh/zARsJ2X3y7ML105PERcSGV5KynFR8NlsI7o7JAx+6FNL4Q+diaXT+0xU3dRJz0Nu1syprKSd+CNN3WlSSC2sgyECy4VkcK5E+uqtOKIBdREsPyS/6I2nx2jahEAnirQq1lSOY8X2MO
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXpsdzg0NVlRUDUxRXhwRzV6cDQ1VXl5bGVHL3FtNk1hZVJ4Wkl5aFpEcExw?=
 =?utf-8?B?alpNVmM2UWJyYkY4aEJiSk8weXM1cndvd0lGYlROc2xDR29yNHhyUUFrNEdM?=
 =?utf-8?B?bXBZcC9UTFloakJhcUNzcHptOVRudWh3NVd2LzM3ZXBvN2cwc0JHeHBCaVlT?=
 =?utf-8?B?dERVYlVvYkpLcGIzcFl4ZEhacW5rNTkxYSt3L2JmR0xFbXBSQmlKa0RQWjJW?=
 =?utf-8?B?NHIyeTVSTXdEdGhHcUd6VVVCYmp1MHRLaDlMaE53SkhnWlZDZXVaUWp1L2tY?=
 =?utf-8?B?YUtDRENxcFpwclhkSHJqSzVDSitlbWYxc2Z2UXNuTlhRMnZ6Qm9KNUF5eHd0?=
 =?utf-8?B?dnUzbzc1b0ZwYi9ra2N3NmxwTHVCbC9ub1ZnTDhPQVE3aCtXV3h2ZFh6MnNW?=
 =?utf-8?B?WTFFY01pYzNXdlJIaWpqb2d5clh0bUVZQStmbDBmVnJsdGFYUHRIWU1YaEp4?=
 =?utf-8?B?a0syVWhrM0lpR0t3R3o1blVlY0pQYWJnUitLYXdoV0FMY0lZa1RMU3VKbnJi?=
 =?utf-8?B?T3ZoVGlNbTd3TDlWdms3TDR5TnFpU2Y2TU9kQWZPNXozanZTZTZpS1EyTlZR?=
 =?utf-8?B?SDVTVGl6blZPcUZ1TFM2bytyaHl5TUlSM3dxZm4zQmYyV1BZbkpJcVlVbkhT?=
 =?utf-8?B?SUJSTjBCckFSSWtBd0YyVU9VdUN0bHM5ZFlaTmhSZmRxM3ZtSXlWcXVZY2ZZ?=
 =?utf-8?B?cnBvVk91RDBNSTU0VG9VcFpXTWw1d1oxeFUxQks2aUZyMldZWk1UK1lxKzMz?=
 =?utf-8?B?cEZKQWxGRzYwRjV3bVJoUWV2VWVmeGFYaGo5T24wUk5ocXNFUkpBNUlzdXRY?=
 =?utf-8?B?TlN1UW5vUkVNYkhCbG85QVljT2hGdkZJa2ZVRWtuK2lRcjBtVE5TTjZHRXZX?=
 =?utf-8?B?REpPeWFlYUpmYkVocXlKMUk4eFlhY3BjZlVYKzFuWXNYbDJlVFptK1hqM1gx?=
 =?utf-8?B?WFpGMFRreGprN250d05wZEliVDVUQ2ZlVEtWS0N6NGkwVHl1OE9SM3VqRjhv?=
 =?utf-8?B?RGNsZzdBb1gxYkVKSXoybGNQaTA1QkRqNXVKYzFLdENIaEF2Sms0eThQalNo?=
 =?utf-8?B?N21nSmdHRkR3WnlsRDMvbk0vWDJPYU1iZjNGQlcwYVoxcnU3eFhjb0kvWlly?=
 =?utf-8?B?c3pjQnM1YlBDbFFTVDBuYmVZYXhSa2NqR3BZdk9SbVVJa05zZFB5UFFuS0Ix?=
 =?utf-8?B?SlBUdVZZQVpHMzRMU2ZEb29HMyswak14ZjIrWWN4T3k0R0JsSHVGcnpkUXJK?=
 =?utf-8?B?bXI5N3AyRHRXMlJ0MWR4dWxpSDNoc0hyTi9iK2lmMmRhUER5amw5QVhhNGdO?=
 =?utf-8?B?MWxhazhQNjk2cWZNWE1WR3Z0REdqeUhDcmxVSHVRMGFnQ2Z2UFgwQnI0WmR1?=
 =?utf-8?B?OXZxSWo2QzczMVNCdWRKY3BXSjlHeXhyM2hTTUUrQXZpTVk2RXdob3Fqanpm?=
 =?utf-8?B?STJHbzJwMEdSYnlHT2JEZ3JZMGhUcGF3UWRLaURSbW1EWjdmZ1FRWDdsQ1Mz?=
 =?utf-8?B?M05LYUFRNk5nSzdxSldsdnB4VUZ5NUxFUERFSzN4UVphaGZpMGl2SW9tcndE?=
 =?utf-8?B?S3hUYmZnUVZ5V0VoamFnQXZZL3dTV1FVckUzbk5RVnd2UzYyNDRzNjNyVlVM?=
 =?utf-8?B?ZXJ6Z1M1QnhjVmlvWkhEWTNWUU5Ja0pSN1l2V1pWQVR2bmpLQ2trNVZFQ0pj?=
 =?utf-8?B?WFU5YXBaaXNZbnBUdktoQWVmQlZiNG5yM1pRSXh6KytoaVZLODNrQWVKbmFO?=
 =?utf-8?B?UU9qaFQrbmY4djQzdkxiZGJYTTJjN2I3REdzYVoyc0FvZmZXZk5kQjRIODZY?=
 =?utf-8?B?OTdHMjg4aEJpWVEvV1ErUkhjY0VSZitUZ2RrYlZhRFJJT3dNK1V3Z2hrOWNq?=
 =?utf-8?B?dlVTckNjT3owcVJjYVJvblNuZ3JZeTFtRmRPQWlCS2l3UlgvR2xCVzVWSlJv?=
 =?utf-8?B?VkVmSlB1WTV1RmtKd0o1OU5KbXdaazVpakxNRk90YmxiNkxDS2QwOEZ5b1Vy?=
 =?utf-8?B?N1FtemlSOVhyUHJxN1c0RXBWb0J4QlVxanNkVUZNUS9JdnJrUW1RR1IrdnZC?=
 =?utf-8?B?SE5lMWVlVHZxYlR2SlBWUGtUQkVHUk90eGlZV05FeUtFcUU2Z0JyQ1h6bkEy?=
 =?utf-8?B?Q0N0bUNZMzJSSm1ZMG5TbFdUUHl1NFc4cG04TDgyTTU5dXY5UUJPdUpnM0dB?=
 =?utf-8?B?cms4dlZnVFFOL1FUKzVjeXMwQjJiT1lMbk8rdUNuRWlzOGVRdi9mOUJpMUdE?=
 =?utf-8?B?MzRWT3JDamZKNGxhNnB0NE00SDlxNXlBVm9wZ3RzWEQ1dlRPUEE0c0xKR01n?=
 =?utf-8?B?MmtYR29pWWluMHFHZ3VEUWZHeGtCcXJwV2FvZmFLVE1BQ1VkQVA1Zz09?=
X-Exchange-RoutingPolicyChecked: dPPOLAVd+s6AuXjhByOOOLGyfDGZIA9JC1o//deokrPpOe2WylodQH3aOa1MgRgPARdDnxGCwsh154t3GJdEjBUQSyEypD/nbkjqo1Kd4i+OLCuTCZeEnrNfnbb2dCo1AJT32FDhump4sCA4vQyqaDh8b3Jeqo9zxWbhEtHZyZg7+VKgHNhsrankQnZ3pC5MFj0Q48034J37MCu1iq57t3HMevu6Nbv3OHYxIwLaW+Dik+NAmt0Rsf47bGOiS9SXR1ShQ8202Kx/oIcsB1IF57S0KxDiA8mOBfc9di6YbPP5zNe4hEIIdnX0EFqcdNroGqGGgJzrWcnhL6gcDxZEfw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 87e1e225-b70c-438d-26e8-08df5f483a0d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:53:12.7677 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GmB6FQJJFscj9VaMFZO69w5/wxgq8moYh1rvjNTFclZW7aTmpORysAGI0F+BLtfxh9A8qtUFBkaYam749sGEQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF5812CE227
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 14:04, Mallesh, Koujalagi wrote:
>
> On 21-12-2026 12:26 pm, Tauro, Riana wrote:
>>
>> On 21-12-2026 11:44, Mallesh Koujalagi wrote:
>>> VRAM size and range messages describe the device configuration,
>>> not errors. Use drm_info() to avoid reporting them with a SIGID.
>>>
>>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>>> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>
>> Please add the fixes tag. It is reverting the changes done in
>> 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured 
>> xe_log API")
>>
> Fix tag is not required here, since we not fixing any VRAM failure bug.
>

 From the doc 
https://www.kernel.org/doc/html/latest/process/submitting-patches.html

"A Fixes: tag indicates that the patch fixes a bug in a previous commit. 
It is used to make it easy to
determine where an issue originated, which can help review a bug fix"

Here the usage of sigid for general info logs
was a bug introduced in 95ef64e67a23 ("drm/xe/vram: Report VRAM errors 
using structured xe_log API")


>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>> ---
>>>   drivers/gpu/drm/xe/xe_vram.c | 22 ++++++++++++----------
>>>   1 file changed, 12 insertions(+), 10 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_vram.c 
>>> b/drivers/gpu/drm/xe/xe_vram.c
>>> index 946970236208..dfaec2d15a50 100644
>>> --- a/drivers/gpu/drm/xe/xe_vram.c
>>> +++ b/drivers/gpu/drm/xe/xe_vram.c
>>> @@ -229,15 +229,17 @@ struct xe_vram_region 
>>> *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>>>     static void print_vram_region_info(struct xe_device *xe, struct 
>>> xe_vram_region *vram)
>>>   {
>>> +    struct drm_device *drm = &xe->drm;
>>> +
>>>       if (vram->io_size < vram->usable_size)
>>> -        xe_log_info(xe, VRAM, "Small BAR device\n");
>>> -
>>> -    xe_log_info(xe, VRAM,
>>> -            "[%u]: Actual physical size %pa, usable size exclude 
>>> stolen %pa, CPU accessible size %pa\n",
>>> -            vram->id, &vram->actual_physical_size, 
>>> &vram->usable_size, &vram->io_size);
>>> -    xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: 
>>> [%pa-%llx]\n",
>>> -            vram->id, &vram->dpa_base, vram->dpa_base + 
>>> (u64)vram->actual_physical_size,
>>> -            &vram->io_start, vram->io_start + (u64)vram->io_size);
>>> +        drm_info(drm, "Small BAR device\n");
>>> +
>>> +    drm_info(drm,
>>> +         "[%u]: Actual physical size %pa, usable size exclude 
>>> stolen %pa, CPU accessible size %pa\n",
>>> +         vram->id, &vram->actual_physical_size, &vram->usable_size, 
>>> &vram->io_size);
>>> +    drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: 
>>> [%pa-%llx]\n",
>>> +         vram->id, &vram->dpa_base, vram->dpa_base + 
>>> (u64)vram->actual_physical_size,
>>> +         &vram->io_start, vram->io_start + (u64)vram->io_size);
>>>   }
>>>     static int vram_region_init(struct xe_device *xe, struct 
>>> xe_vram_region *vram,
>>> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>>>       err = determine_lmem_bar_size(xe, &lmem_bar);
>>>       if (err)
>>>           return err;
>>> -    xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
>>> -            &lmem_bar.io_start, (u64)lmem_bar.io_size);
>>> +    drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
>>> +         &lmem_bar.io_start, (u64)lmem_bar.io_size);
>>
>> How about?
>>
>>               if (total_size > lmem_bar.io_size) {
>>                         xe_log_info(xe, VRAM,
>>                                     "Total size %#llx is larger than 
>> resource %#llx\n",
>>                                     total_size, (u64)lmem_bar.io_size);
>>                 }
>>
> Sure!, will change to next revision!
>
>
> Thanks,
>
> -/Mallesh
>
>> Riana
>>
>>>         remain_io_size = lmem_bar.io_size;
