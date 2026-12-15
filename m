Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECED4606A326
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 13:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eVBUBbiF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9994210E35A;
	Tue, 15 Dec 2026 13:30:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF4F010E35A;
 Tue, 15 Dec 2026 13:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797341404; x=1828877404;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=eC6ZhwzCUtzCv6wCApQt/NStlI4wz7NntAORaV4d6Oo=;
 b=eVBUBbiF4U/xdZligng4PFcSVdUflcUmIw/KHMRb3VNL/uBxDiUwCi/L
 1X/jjz7EJ2jd93NpTwqxbjFX6hPiQt8QO57YwSGYxZjAiBCMe7f/2wfSW
 E4EMFC4YQBS+Vs5bk1HHHvR+GGyI8Mk6eL2yxhIWURX9Te4PhYPai5+cm
 cydQg8zQ3mxRFKtHnAkgRpleZRs4QzYyIrZdvSJp8gHE+QWALm/DCD6DT
 DZ1/g4XzArd9uzA/hdGxUloBTelkki4CPPbAFKnSygq7pTyFmq2HpCuGe
 WdPdS3EylzpgBK1FtxjjkZeVQMuhDEsOriKWCcGRKmD0p+hjVKANnv89B A==;
X-CSE-ConnectionGUID: BJkPscuPQ/eCRL1su8RR1A==
X-CSE-MsgGUID: iRI4ns6uRhC3QpUOR9p2dA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6315708"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6315708"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 05:30:02 -0800
X-CSE-ConnectionGUID: C1YAdHsmT5Kgg1uu5/befQ==
X-CSE-MsgGUID: kvgYFDmbTYek77yjK27zsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18999620"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 05:30:02 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:30:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 05:30:00 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:30:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=inj/whIeiMTObn0q21K/BBUDPniJWuVv6TGeUEgSqr4en5XTW2TQVM/oG858bcicTU3mLUijj5C1yzpUkmMUSJxLeeAICexWzEsiGixX6ayNnbA1L0p2xcYBdRg7e63ce0zZK9nwbqE3XXLKcr5/uGi+j4rkLbGZo/6xKvr3CbNDrO1IaTbEp8pQlEfZ/wtB+PoEVWPmxr9nrHzDn16kT20FgDHOsQBUWv//j5vR7tceD5BVDhPf5xH/InM98aS2GDSH0f0XSVy5d23oAQAYPI1neBY1aZ6fyUqhs6deeZP2TpdwY7h9QSr9DkMzBEInRttkPIJGPwoAIOstyVglKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eC6ZhwzCUtzCv6wCApQt/NStlI4wz7NntAORaV4d6Oo=;
 b=i+M25titbpTl0+FYXiVEnVRP9evTguSZZ7pkNDCilWs7cLlY3YVo0OyFrn+OxpsTsuox4Ah5RBoBWn+bcg9bPGTdZfMZUZohA4UejXHIlXdzkp17Wi7sEoieTyZC4t1zFqnvLwm8wtR7GoqJtodQdBIVnVipzaOsuBYSkZ1HJktpuLteODa1iH+LGczgYriXZEHmhUpjK9CIW7a8F/S+z7bqzD20x5mdDfJNooJH8gNuOlaeWaMcA/yAF0NaTftB2g5svXvd8DsUtlK6/8d4yAlIFk6TTmy8zN68HpU7gX0h9cINjUu4q1ZiijXdmSGfC3CfpkGDaQf10XHrZL6koA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH8PR11MB6658.namprd11.prod.outlook.com
 (2603:10b6:510:1c1::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 13:29:57 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 13:29:56 +0000
Message-ID: <c8ce151a-1b61-4e78-8683-a30b34701fb1@intel.com>
Date: Tue, 15 Dec 2026 18:59:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 13/18] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-14-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261215032321.1614255-14-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0193.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1aa::7) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH8PR11MB6658:EE_
X-MS-Office365-Filtering-Correlation-Id: 6238be11-a34b-4f88-0bf6-08df5aaf8248
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|10067099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261022113327099003|261009221227099003|261009223027099003|261028144727099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: urb8gYpDqIbA/aTetbKSRTLen1cvaoLzi9xmoMp0sAKai9DWS7XYAGAogFSX5vfpzl+oIuCcJV3Fi1XVnT2xWECI+eNz1wrfex1lxUQOqKohJ2yPC2Z+xLNtDOJi6Ajz0OWk8y45m4Ayh9myBlk3VvhiKNcQVzA2w7YMpDVK2mO4VLVqGJC8SLeyHFQSttU+oNcZ+hgrrLUasRb4YDc9MwpdlgLKsglw03isIVLHf+ItS+tJeQ6gm6z8godqs57qri1hmvmX+PsWEF4NzZbwWcPnWtW8AjBTIvURjRRuukYDtlgy76GPX9xKAOApaHx0HI/F1xBr0SclbjlzOCTp8BDRYuMsyhXReNMO4GYSkbzIv769dICPnfx0/7CfxJ4L2mYY2a3B+iRlMd3lJPoI3fgieDp0174AVZv0PvlbQKVDX9NuxQmJzR4TbInecOzetx1I8ItcaHV2wuC4QwdCUR+Lgk+rW+IPCwHJc6+BKkm9bOXEzjLCrroGR7YEukN3Ra5EeBrVWg1wTxLveg+1RokzqYlOK2I7N7dyJ7cpdi+J6myheoLEopxDDM05D5fN2kLeDr9jE1zWpESBZRUIohtzSom49xJ3ipA2JX9TjeIsQiDg6Q2sNC+k/099/sS9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022113327099003)(261009221227099003)(261009223027099003)(261028144727099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dG10dWJBZnVTNE56VUNhMVl0aW5Ma2gya0MwdENBN1FRYi9mVE9KTWxEc280?=
 =?utf-8?B?Um03dE90YkQrMUU3djlOZTVDelJ1a21oUVR4cVR4bDJ4MDBvRkU2eGdrZWRq?=
 =?utf-8?B?SU96Umx5Yk8wcXM2R0plUmRxTHZoN0hsRUllMFlmZkdZRllrc1d4ZDhERVda?=
 =?utf-8?B?dDhweEp1UHhQOVhoZTlFUytWd2lZZ2tYRW1LUi9BZkhLd25mUjBzUmwyNWRH?=
 =?utf-8?B?N2lVN0JQdk5qVTU0RUZYUU13WFJBYXY2WnJVTGpmWm1IL0RkaExyLytxUjQz?=
 =?utf-8?B?cStYVC83MzVRZzFaY0JWWUFsS3JjWlZLZkJVUTJTSFFDaGFlTDlOWmhxRENu?=
 =?utf-8?B?cXV4VDk5dXBOR3pFNjQ4MktGQzQ1RlhRTE9VV1B1Q2hQcFU5VjBPV0RsYXZP?=
 =?utf-8?B?VWRENEFpK0t4ZjdxcVdsWnZsaDBMSWhkQ1lCeXlDbUtWSlVzNXdvV1ZzMTE1?=
 =?utf-8?B?UXFNTERLMDJYRGNzT1dNWVBDSWNYMUx4N2FDSDIrcDBpdTZ3TnN2c3NGdktt?=
 =?utf-8?B?blRGS1kvdWNrR2tuRm43Sks1TlNMYlI3cVJ2NkNQd1M3ODdHcXJaeTd2Z2lm?=
 =?utf-8?B?Q0VrWnk0ZzRNNW9HRWpSMmdsSmx3SGtaNlpwWFYzTFlSWUp3NisrdFovT1VC?=
 =?utf-8?B?WWhNTmh3UStidWR6RjBhTzBuQW9LWW1icnliajhhNUlLVElsUmpGOWdhcFF3?=
 =?utf-8?B?b1AvenJqNmVmNnorNEJreWNYVE4yTWQzU3REamxWSGpsQTYvYkZzdzBWdHZi?=
 =?utf-8?B?L3RxWjRTNDVnRzZzNS9DSGpEbHI0VHFFaTZ0TC9Vc2xmOXFoMnk4cW1VamVX?=
 =?utf-8?B?M3ZIa1JRTFJ4Wm5mTTlQMmNXbzU1RGgwcG5paUpFVkt1S2FUZm1mVXRDaUZs?=
 =?utf-8?B?N2UvNXN5MHVKLzdLWTVDWUQ4aXdFbW91OWtubDM4bCtmeUFrcGduN3owVmJB?=
 =?utf-8?B?OFZDcDgreUJsN281dUZrQWJLKzJRUjB0M0VubkJWcGVna1A4RUlJeGpNajBV?=
 =?utf-8?B?V0FtSUY3eHB3cHZlaG5HSzJtZE5MVUQxZjlwNEVDMFJBSTJ6V0dsL25FZncw?=
 =?utf-8?B?bExJSFpFR3FNUHdIOUhHRUFOZ29DTEl3VnNJVHFqYUtmOC9mYlBmOSt1NUsw?=
 =?utf-8?B?SnVERkFlN0tydUw2N3ZkMGlTK2ZkUXc4eWVxSUlibnRvMCtzWkhsSlAyTzZu?=
 =?utf-8?B?bURCa2k0TXBaUFdWTEh5dkl5S1NLemkxZHdpdnp6UndMZ1M4d0ZtVlJXVStI?=
 =?utf-8?B?cnF3azhDNEoraS9uZzAvYlh4T1VDdGhxZGZaQWg2ZEJPMWx1eXdKZVM2K0xG?=
 =?utf-8?B?cHpwenFGN1pNTHVOTERzODRoTXpTUG1PMTEvMk5Bd3RQazN6QTcvSGw0STl0?=
 =?utf-8?B?Qmw2R0M2TlBXdWFUYU40VDZTbFZsTkRjMVpDU2Y2Z2NxajNjT2dUcjB1bk05?=
 =?utf-8?B?ZlhiUXFiRmVHazQ4eVR1M09BT1dkTE9OVVNkYnRVQVVja29nR1B2RFdGWU5i?=
 =?utf-8?B?TGNiOHZpM0xoMXF3dzlYUGI0dHlvK05SNThDaXhwNy9jdFZrOHU1NEhzUnlw?=
 =?utf-8?B?ZHhrZVpBdE9ya2RpdkNRTXFJdEJLTkZpUjlZSTQvdXFHUDBmQWVxZ0tFWjhI?=
 =?utf-8?B?Q2hLMFRjTCs5SytPTHVkNU9SWEFxQVBWZWQ3WmJtbkRSMC9jRUViczh0aENB?=
 =?utf-8?B?OUd0ZVF6RWVmREdDVGhZNjZhTDc1bnNDODcvZmxUNlNpQmpUaWxkaTVkS21V?=
 =?utf-8?B?LzdWRlFPcW9WTmw5WUxrejI2bmM1VWc1OTJyZklHemRacmltQ3g3ajdoL1BT?=
 =?utf-8?B?SUlTM0dWVnM2a2MyRGpBZlNwRW1COTFGUFlxcmJwWlRwZUxKK0k1bE00cnlq?=
 =?utf-8?B?UGoyc3Zmc2g5dzA3UFJXN3pRT2RPVTNLeXRzdGZGVG9xNlpka2F1SmJNejIv?=
 =?utf-8?B?cWhoVGQ4bjd4RS9jNFpyVFJqa3h2M1dhcXFPMUx4Sm9mVWhTZUhMeGxwaXpq?=
 =?utf-8?B?REFwNEtRZGs0N2wzbXBUbXJoUnk5QzJYSU42amlnN0Q3SUoyRGhjZjJVR0Rr?=
 =?utf-8?B?b2NNTExZYW11b0tjbnFhSTlVSWZoKzF6YWNhelYwK0RSdWxScmNua1lpVmJC?=
 =?utf-8?B?ZjR5YnJkb0R1dUR2L3NLeVBwcnVYaTJ0VGRnUHUzUnpIb3M4b29qcmpJMWpt?=
 =?utf-8?B?bzh4WVY3YjF1ZUpYYWZHV0ZjL3pYMU91NUZjc3R6ajMvN2pZdDk0cFJJbzdI?=
 =?utf-8?B?em51NERrYTdOdkFJemNUUTBWaitjelEvSUFMY3ROTUZKYTZwUldTWTVicmY0?=
 =?utf-8?B?MEpzRjNaZHIzZFl5T08rOTFwaGhNaXdhWFl5OENRZmIySUVoWkdPQ011clpm?=
 =?utf-8?Q?bJsyrPT3tLMkNqAg=3D?=
X-Exchange-RoutingPolicyChecked: Vlw1s5lL+vBhrLVVGkLLZamBmjkkSPqU9Usgz92qGpdcWAFX0/vl3VG7ylHPa2yc4jBdaNVAN9SDQA2UW48YCu29fnntzvVSdAdDco3Jkxq5jnTQQYOAPfG0UNYkoHfoeecGt9aEMoJdqsZHCKXdWRT9zZYOQ6vdAnodSex6vGFvJ3Ng4TCZHOrejCv+WdrkjmAUzLoEFEyLSwHTNPD+MfaE09E0giqgqbV5K5WfYT4cX/4WE3IWX6VfG9WaZx8CH0N4pP8CnriuU71fDD0Zx27bLfLVrHLCkavAE8n+qu8KUUUtP1rAyBsVk2BgVFqESiHvH2kmmYHTcnPlzUdjwQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6238be11-a34b-4f88-0bf6-08df5aaf8248
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:29:56.2185 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CzRTebwKgsxh0e7l8O7mLglKfrfjBSNyt62MSh8SjgcTO49oqSQDTPekl8bH4+Nw7ODAi6OoxBJTbT3Qg5XoaaTjFTuOvbsDthncvLGX5hE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6658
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/15/2026 8:53 AM, Suraj Kandpal wrote:
> Port sync has been off on NVL since it was defeatured, so the tiles of
> a tiled DP display run unsynchronized there. Use pipelock to sync them
> instead.
> On top of the port sync checks, pipelock needs the tiles to have the
> same PLL, bpp, set context latency, VRR timings and guardband, and the
> same SDPs. DSC is enabled per tile based on its own link bandwidth, so
> also require the same DSC state, leaving a TODO to enable DSC on all the
> tiles instead. DP to HDMI protocol converters can't be locked, as they
> retime the signal. The timing generator start delay is computed from the
> link M/N ratio, plus the MTP slots left unused for 128b/132b. If the
> delay doesn't fit in a line, fall back to syncing just once, which is
> only allowed without VRR.
> Leave Type-C ports out for now. Whether a tile on one runs off the TBT
> PLL depends on its Type-C mode, which a follow-up commit takes care of.
> Also make sure a CRTC only computes a sync group it's part of, so that
> a tile that can't be locked doesn't end up as a secondary.
> Compute the group before the DP late config, so that PSR, panel replay
> and LOBF get turned off on the CRTCs in a pipelock group. The VSC SDP
> is left out of the group SDP check, as it doesn't move any SDP
> transmission line.
> Block seamless refresh rate changes on the CRTCs of a pipelock group,
> as they update the tiles one after the other, which could leave them
> out of sync.
>
> Bspec: 68938, 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> ---
> v9 -> v10:
> - Block seamless refresh rate changes on the CRTCs of a pipelock group (Ankit)
>
> v8 -> v9:
> - Split turning PSR, panel replay and LOBF off and the Type-C support out into their own patches (Ankit)
>
> v6 -> v7:
> - Read the TC mode for the tile's lane count, and use the target mode if a link is held (Sashiko)
> - Compare the port PLL state the tile runs off, not the provisional active one (Sashiko)
> - Require the same DSC state on all tiles, with a TODO to enable DSC on all of them instead (Sashiko)
>
> v5 -> v6:
> - Require the same TBT alt mode on all tiles again, read under the TC port lock and stored per tile (Sashiko)
>
> v4 -> v5:
> - Drop the TBT alt mode check, add a TODO for the limitation (Sashiko)
> - Keep panel replay disabled in the sink of a pipelocked tile (Sashiko)
> - Recompute the VSC SDP once panel replay is off and leave it out of the SDP check (Sashiko)
>
> v3 -> v4:
> - Require the same TBT alt mode on all tiles (Sashiko)
>
> v2 -> v3:
> - Check vrr.enable instead of vrr.in_range and intel_vrr_is_fixed_rr() (Ankit)
> - Turn off PSR, panel replay and LOBF for CRTCs in a pipelock group (Ankit)
> - Compute the group before the DP late config (Ankit)
> - Set pipelock.enable on secondaries (Ankit)
>
> v1 -> v2:
> - Add HAS_PORT_SYNC() in a new patch and use it here (Jani)
> - Rename transcoders to transcoder_mask in a new patch (Jani)
>
>   drivers/gpu/drm/i915/display/intel_ddi.c      |  25 ++--
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 117 ++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h |   5 +
>   3 files changed, 139 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 393a3ed79160..ef543b481be8 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -79,6 +79,7 @@
>   #include "intel_modeset_lock.h"
>   #include "intel_panel.h"
>   #include "intel_pfit.h"
> +#include "intel_pipelock.h"
>   #include "intel_pps.h"
>   #include "intel_psr.h"
>   #include "intel_quirks.h"
> @@ -4677,7 +4678,7 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>   	 * From, xe3lpd onwards we have defeatured this with reference to
>   	 * Wa_16024710867
>   	 */
> -	if (!HAS_PORT_SYNC(display))
> +	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
>   		return 0;
>   
>   	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
> @@ -4699,9 +4700,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>   		if (!crtcs_port_sync_compatible(ref_crtc_state,
>   						crtc_state))
>   			continue;
> +
> +		if (HAS_PIPELOCK(display) &&
> +		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector)) ||
> +		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
> +			continue;
> +
>   		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>   	}
>   
> +	if (!(transcoder_mask & BIT(ref_crtc_state->cpu_transcoder)))
> +		return 0;
> +
>   	return transcoder_mask;
>   }
>   
> @@ -4713,13 +4723,6 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   	struct intel_display *display = to_intel_display(encoder);
>   	struct drm_connector *connector = conn_state->connector;
>   	u16 port_sync_transcoder_mask = 0;
> -	int ret = 0;
> -
> -	if (intel_crtc_has_dp_encoder(crtc_state))
> -		ret = intel_dp_compute_config_late(encoder, crtc_state, conn_state);
> -
> -	if (ret)
> -		return ret;
>   
>   	drm_dbg_kms(display->drm, "[ENCODER:%d:%s] [CRTC:%d:%s]\n",
>   		    encoder->base.base.id, encoder->base.name,
> @@ -4745,6 +4748,12 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   			~REG_BIT(crtc_state->cpu_transcoder);
>   	}
>   
> +	if (HAS_PIPELOCK(display))
> +		intel_pipelock_compute_config(crtc_state);
> +
> +	if (intel_crtc_has_dp_encoder(crtc_state))
> +		return intel_dp_compute_config_late(encoder, crtc_state, conn_state);
> +
>   	return 0;
>   }
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 4f8facffc060..3f09a15436b7 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -3,9 +3,17 @@
>    * Copyright © 2026 Intel Corporation
>    */
>   
> +#include <linux/math64.h>
> +
> +#include <drm/display/drm_dp_helper.h>
> +#include <drm/drm_print.h>
> +
>   #include "intel_display.h"
>   #include "intel_display_core.h"
>   #include "intel_display_types.h"
> +#include "intel_dp.h"
> +#include "intel_dpll_mgr.h"
> +#include "intel_hdmi.h"
>   #include "intel_pipelock.h"
>   
>   /**
> @@ -60,6 +68,9 @@
>    * configuration.
>    */
>   
> +#define PIPELOCK_CLOCK_CROSSING_DELAY	8
> +#define MTP_TIME_SLOTS			64
> +
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   {
>   	struct intel_display *display = to_intel_display(connector);
> @@ -69,9 +80,115 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   		!connector->mst.dp;
>   }
>   
> +static int pipelock_tg_start_delay(const struct intel_crtc_state *crtc_state)
> +{
> +	const struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
> +	int delay = PIPELOCK_CLOCK_CROSSING_DELAY;
> +
> +	delay += DIV_ROUND_UP(m_n->link_n, m_n->link_m);
> +
> +	if (intel_dp_is_uhbr(crtc_state))
> +		delay += MTP_TIME_SLOTS - m_n->tu;
> +
> +	return delay;
> +}
> +
> +static int pipelock_line_time(const struct intel_crtc_state *crtc_state)
> +{
> +	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	int symbol_clock = intel_dp_link_symbol_clock(crtc_state->port_clock);
> +
> +	return div_u64(mul_u32_u32(adjusted_mode->crtc_htotal, symbol_clock),
> +		       adjusted_mode->crtc_clock);
> +}
> +
> +static bool pipelock_per_frame_sync(const struct intel_crtc_state *crtc_state)
> +{
> +	return pipelock_tg_start_delay(crtc_state) < pipelock_line_time(crtc_state);
> +}
> +
> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +
> +	if (!intel_pipelock_connector_possible(connector))
> +		return false;
> +
> +	if (intel_encoder_is_tc(&dp_to_dig_port(intel_dp)->base)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock on a Type-C port\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp)) {

Nit: Perhaps as suggested by Sashiko we only enable for DP downstream ports:

if (drm_dp_is_branch(intel_dp->dpcd) &&
     !drm_dp_downstream_is_type(intel_dp->dpcd, intel_dp->downstream_ports, 
DP_DS_PORT_TYPE_DP))

Then the debug message below and the commit message need to be updated.

I am not sure how real the cases of Tiled Display behind VGA/DVI ports 
would be.

That said, the suggested change doesn't harm.

Other comments from Sashiko are already addressed in v9 or earlier 
replies or by the WIP fix : [1]

Patch LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

[1] https://patchwork.freedesktop.org/patch/780007/?series=181589&rev=1


Regards,

Ankit

> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	if (crtc_state->vrr.enable && !pipelock_per_frame_sync(crtc_state)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock, start delay too long for VRR\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state1);
> +	/* The VSC SDP doesn't move any SDP transmission line. */
> +	u32 infoframes_mask = ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
> +
> +	/*
> +	 * TODO: DSC is enabled per tile, based on the bandwidth of its own
> +	 * link. Enable it on all the tiles if one of them needs it, instead
> +	 * of not locking tiles that differ.
> +	 */
> +	return crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
> +		crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
> +		crtc_state1->set_context_latency == crtc_state2->set_context_latency &&
> +		crtc_state1->vrr.enable == crtc_state2->vrr.enable &&
> +		crtc_state1->vrr.vmin == crtc_state2->vrr.vmin &&
> +		crtc_state1->vrr.vmax == crtc_state2->vrr.vmax &&
> +		crtc_state1->vrr.flipline == crtc_state2->vrr.flipline &&
> +		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
> +		(crtc_state1->infoframes.enable & infoframes_mask) ==
> +		(crtc_state2->infoframes.enable & infoframes_mask) &&
> +		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> +					    &crtc_state2->dpll_hw_state);
> +}
> +
>   bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
>   
>   	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
>   }
> +
> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +{
> +	if (!intel_crtc_in_sync_group(crtc_state))
> +		return;
> +
> +	/*
> +	 * TODO: A seamless refresh rate change updates the tiles one after the
> +	 * other, so they could end up out of sync. Block it for now, it could
> +	 * be allowed with per frame sync once that's validated.
> +	 */
> +	crtc_state->update_lrr = false;
> +
> +	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
> +		return;
> +
> +	crtc_state->pipelock.enable = true;
> +	crtc_state->pipelock.tg_start_delay = pipelock_tg_start_delay(crtc_state);
> +	crtc_state->pipelock.per_frame_sync = pipelock_per_frame_sync(crtc_state);
> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> index ac930dac1bde..03ab979dc157 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.h
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -12,6 +12,11 @@ struct intel_connector;
>   struct intel_crtc_state;
>   
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector);
> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
> +			       const struct intel_crtc_state *crtc_state2);
>   bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
>   
>   #endif /* __INTEL_PIPELOCK_H__ */
