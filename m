Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE65606A683
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MmHmbAFL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4291410E0CA;
	Mon, 21 Dec 2026 10:09:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183E910E0CA
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847789; x=1829383789;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=pTQq34TFBpPSCZ0JhfE3UClUgfBzTORP+b8i1qMEyJM=;
 b=MmHmbAFLmgzb0dbIY4DiexhnoelfsNMarD9aHmDcsrCvtmd66bVDWUPi
 CpzSWNjqqv38hUFEEb9BKdDwmpZARdNOAGH/9dMpyMbP/+JBteUf2VxhO
 5nnusk13VZTbleDTpkQTWLfiDp+8kYv8sUeahVtGRHsdd8AtodPu/6mWy
 f659RFbHV4yVs9Wl1KsHVluEhyGSXMHh6br5pTIJ9bY5nRfR/rGHDBVYL
 4lEzeXuBiW8Yw+kHgSJmfErBIIGdPpesul7bE7SwF2FiJRevlceNgmxQf
 shFcIXdphWnnOe+BYYWYxENHWSPcMG368Ps/qNh0iDLVBbJ7VwIgWykid w==;
X-CSE-ConnectionGUID: hJrbLupiTgODuZG0Ut2zFQ==
X-CSE-MsgGUID: aTYO+xsLSkiMd5D7CB6pNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6894570"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208,217";a="6894570"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:09:48 -0800
X-CSE-ConnectionGUID: 0fLtiRjhTN2T8ZXLVSXR4Q==
X-CSE-MsgGUID: aSxWuehuSHKZoURoAECMfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208,217";a="18949096"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:09:47 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:09:46 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 02:09:46 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.49) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:09:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iF/Xl52nVqU4Niqc4XzSV6q8jllbtZEqZIKaKcSBVTKzz0eduy+jL+iVwOshzH3Td9i+XhVM2Nez+PNmGvjgsmbYcNgmSoqvdaULUPgqrJK1oScp9SLq3BjaFxlTbvbDh0Beo5GOhxIPSIMUGnQXzhF8++W/d7SsshB3a8W565tPyVmK4ymb56LnvMugqGhBMlDdW1BSSxkxwh5A+PtAOaOHhWRP/nqvWHTSAnKJQpixs34zupwXsx1hIeo77fz2QF0Ejt/p0/vSV1FwqMXiv683okT38HJrgxX0Tp/lftMgrpWtH90CGKXjqu3QERcDoYrAIhDLr3KaEe9J+r49gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pTQq34TFBpPSCZ0JhfE3UClUgfBzTORP+b8i1qMEyJM=;
 b=Nmhjsls0f13zDkMDBsVO6gz/JNuF1fPVd7kbjzGZUQNWYoRhSoJyEChncoOS65nEFTm/3Vga5r7Ls4hiAHm/QEdnClRggXT8XxMV6Bpxw9618KC032Oj9BG3J6QoY8OZ/6Q2Par5vH4pMLlO0hFQd8G/BmMk2zrHbsEr3EudOacjjXJw3XUlRNCwGtUaiocjX9vx2zpKlaVFleDkS8lcZ2/s+6qmlI8w7nbLw2cFPU+0JS8klrMSGNW/75KGoIc1fB+u4j+Rhum73PvuQAFV3lxlhVrbaq48S8Barx6jmESyh4L2KbZWky+c2bCo5UozdHyc604OsSoiq0nIcsnrKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SJ0PR11MB5005.namprd11.prod.outlook.com (2603:10b6:a03:2d3::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:09:44 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:09:43 +0000
Content-Type: multipart/alternative;
 boundary="------------jRoJNhkVdqk74kJ7Lz7FjikO"
Message-ID: <d2aaa269-f471-4d5d-b766-192deb3a095e@intel.com>
Date: Mon, 21 Dec 2026 15:39:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Drop duplicate retired pages registration
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261217103158.2591360-2-mallesh.koujalagi@intel.com>
 <6f84ddcd-ea07-4abc-a629-92a94a4cde22@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <6f84ddcd-ea07-4abc-a629-92a94a4cde22@intel.com>
X-ClientProxiedBy: MA5P287CA0245.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::7) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SJ0PR11MB5005:EE_
X-MS-Office365-Filtering-Correlation-Id: 52e96dac-9c6b-4ce8-3768-08df5f4a88a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003|13003099007|8096899003;
X-Microsoft-Antispam-Message-Info: +DBxT9d1bwoFppL/yXpfqATFsF0NMGUAeMyOyCsUlhkAPIa6eudWU1Qels8hprjsaRDqEtQ22ZfSvTX7R5orYJ0fblJ5u0ewcgUYA0Awh5QnFpzf3/BFyRxKik6S36yOjQLxZ5hIlnt4o2VJ3zvP8+vce+eBqzlXP4+IIQi7kWWn+fgZ+xwsdoTF8dqutM4x93H+6cZL/UVV8xn79dhukVVbyZA0kYDB0COJHSzsOxuLNEn6GkKZ84dC2/FQrEq9nY8C7IJzNnLc9HGJN3K4la7A6eTsR1Buw4w/OOylAqNZZ5ThQ+uL6Vq4CsWKcD/H+Vx1A66I04Km1KAxpXxI82BgmlIFfuIiHMSH08qC9syGmROfTUqOzIJnz7fEdiTfdSt0vCDqCcBIBgWcc9eLMQGIl9V1xyh/KohOS+vWPYfqjT+/WfQ5KUjuEmUaX+fY1oyFKKi0rZhl0zo/VJO1uqHpd9ikysupR/4nbCiIQXDObhwongdb0M1uuK/pakbw2esLMBP2QTngfFh8Zjsi0hckFr+idQWP8Ou26Hsu8IohQSp17CP9icCVbVTB/f7iHi8K9GDrXGNMCYrXwNswLUgJ1TkgaGjJzmlGHvrjPlxGWNEXhUDgv3iTV1+9hW43
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFQxUUFpeXJEQXFVL0tyZnhUK2Nwa1FTSUlrdGc2VE1EVDJoU1FGU2FMRm1B?=
 =?utf-8?B?OE1ndURaQ2VBZUxvaFlSa1F3b1FMYVR6NlIxaStpcUVCRXIxYkxqY2R4SWwr?=
 =?utf-8?B?ZTJUQU1ZRWlBaHkxSUI0T2pFWk9pSCtRaXNDOEJ0VEdYQWloS3l5L0JiSXFL?=
 =?utf-8?B?WGc3YlNwOTZMdG5Cc3RuMStTckJQaTVtL1BzUWVmK2tMb1BEcVdPWEp4cDdn?=
 =?utf-8?B?V3ZMTkxaSGlyVUhHTEZRMTlTcDdhbGFlQVlma0REb2NJVzcyOUJLanIzUVF6?=
 =?utf-8?B?YzFSV0h5SDFoRWN3VnhxVGJDL09md1k3RFR2ZFNWRVorU3BQUG5ObFdUM2VV?=
 =?utf-8?B?di8wR1d1YU5zMlNmYVhYR0swOEZOWFl6Ty95Q2hkdU45TnVVbThmU29Ickcx?=
 =?utf-8?B?R0J2d1JzTFRWeXdCMWV2WVYzWjlNTEVPRmI4SkRKaDByRTJHSGI1bDNsakxS?=
 =?utf-8?B?aUMvQ3hkSXNQdW4yK2RzMlNsMlhuZTRwaWlESCt0NnkvNmpZdStUYVcraVpr?=
 =?utf-8?B?Z0ZNL3ZnazYyN01wdG5PTm55ak43RFZFQXE2SVNpWFpKNlFkeFZKVWRPSE5K?=
 =?utf-8?B?NXVVZDB0U0xNNHdHZC9MNjRYdm90VTlWWXVRTzdyaFN5UXdabHZaNnNpOGJQ?=
 =?utf-8?B?elY4VFc5aVVBc2I4THBRZkI5TktnL0FiUythcUQ2V0YrOTNyY1E0OXIyblBM?=
 =?utf-8?B?K3c3N2JvZ1VuSnRmeXY0aGhVSlZqZ1c5L1R1ZWNjdW1ERU9saERCY0JYeG95?=
 =?utf-8?B?ZXlZM0cyOFNOY3Z1Y0hrQi9jU2Qyb1lLMjF6SGlCa2tUbWJvblo5eW02c1oz?=
 =?utf-8?B?bVNGbDVyNXhESy9XM1FvMHlxUmxqamFKd094aWU2NEZRaUVGTFB5WDlhNHZO?=
 =?utf-8?B?N01lSnU3MHpqK000NnVwd1B0Z0xUam83ci9zTVhUTnFUTUUxeHUxY0d5Tm9j?=
 =?utf-8?B?OGtzZktZeVJ5ckRQUEVLemNFK2trR2NmT2M0MnI3QlNWbzRUbjFaYmRLY1NP?=
 =?utf-8?B?TkRLWWdUSk5vbkxpOTNZVWxVM2NWaG5tL1FkWlFmNVpnWXVXdWZjTUZCWGhX?=
 =?utf-8?B?SFU3T3dpL2NmdDJ4M2Nza2hBNHBjRHdhdzkzbjBuMUVBNTV3RUNraU51VzVh?=
 =?utf-8?B?bHRLVlhJNmIvbnpPRlc5dHVuQ1J1Z0Zwcm1ESmprTzByRjVTWHo4dzFhRFZ6?=
 =?utf-8?B?MDJrYVdvYVp4WUN2Y2hTckovb1hrWjNYdG9xdllNckwzZUNvTVNxeis2TFNm?=
 =?utf-8?B?S3FNR3R4YjFOdlZxV25pZHplWjFIZFNYNDlIcFZTRVV5NFd3NEppYU1kbnVh?=
 =?utf-8?B?ZlUyNmduVEM1ekE4cUNkVFBZVjdQODUxc3B0TkpibVFMVHFEVFNsazBpU2xr?=
 =?utf-8?B?OFlvM0NEemc5WDVXYW9BcW41QlhzTWIrYWlhcnE2MlBPTGtKT09TOGlyN3ZT?=
 =?utf-8?B?YWRPc1U1YjhhREtzSzdPMzJSRTl5cXNkdit5THRXU0M3Q3Z1VDY2cGlrVTNm?=
 =?utf-8?B?MDBtbWZuaTdDdXVaeDYxdmhMVUo0R285MGIvZ3JHVHNXVEF5SUVxZU45cmZS?=
 =?utf-8?B?QTVDS0c4WmZGQzEzVzJNeEdJZ2pJT1BBN1BpUFl2dkxzK3pnM2VlL24vTVFo?=
 =?utf-8?B?OHhDMElXVTI2dEtER2c2SHA0S2FHcFpJUXczaUUvSXhqYlk5SnVBb2ZkU0N5?=
 =?utf-8?B?SUovQnF5aG9STnFWOUhoeXlTdy81RmY4b2xWaGtKUlVwanRoK0c2OFN1LzJO?=
 =?utf-8?B?cFlDd1JxMS9jU0RMV1dEa1pvenFRYWM5OEFtVUVObDQyTlVWVkg5N3JaVVk2?=
 =?utf-8?B?MUE2b2ZpSzRHZVdSSkZuTzdVRW1hd2k4UUFacE0rbklYQXBFZ2s0MWFKeVVO?=
 =?utf-8?B?REV5dGQ2b0phZmU5TFB2MWltYktUWm9TOFdsd0V4Rkh4TUsvZVNiV29iLzFl?=
 =?utf-8?B?V1V5TGxna3pzOTV0c1QwYmxkU1g0TENnenVwdWN6RmMyaWNwTU1zSkNWUWxl?=
 =?utf-8?B?UW45MUZkeDZHU0dXcUlmb1pvZmo2R1E5b0hUdGJDY1FKdGFZZGgzRzNoNVI0?=
 =?utf-8?B?WlZ3QWdhS25aWElnZld5eVhtWldOV2pSc2dlZVlyeDFScXZhZEJmV2loOWV2?=
 =?utf-8?B?VjNRd1VLMWUvblppbldHcFlYdFZYNFl4Wm5TL0xRWUM4ajVUN1Z5Y3ZUaWxm?=
 =?utf-8?B?ckxtQk9LUHd2UlJhaXk4VTdlckxwRWtxOVpKTGtsMlhIdUErRFliZyt6ektL?=
 =?utf-8?B?VThYSjF4Z3cyc0tCTnRzZlFDcGdkWHZsQUUwTXZkdWpsRSttN21tcy9aUDgz?=
 =?utf-8?B?bEdBNHB6T0RFVUhHdmJqVnZYVEdFN3ZVRjBWSEtWWlVCbVpqT2JiaDNMeTZJ?=
 =?utf-8?Q?xIwlVchvxbgOwJxI=3D?=
X-Exchange-RoutingPolicyChecked: VCqw5l6mE3VLwRlojPsrByevivEv8z0WnYm2xSPeIVH3o/N6UEEJxihYIY3YhewLz99aBrjHfaaT6MxTVpkPFZtdv0wsBf+L5XUHTd75mOLaZA+syYNegUmDCglv88traoRKJav14HoyrPk8XlU6splyZnXG04MUrklVMO8V1gp78YR8jcTo5ZcS+e+Ic2RFK1Z63arNip7qf2eF6H0G8cG6WorFb/yrlc6TA9STnf51Us1Qv8rqt8po2wTF2ISqGiRScOfQvgah+agpJyIXoIxNjJmvkAmcDu46fnku4L484xmxk2uqEHFK0KOLd5QLyLzIRAD/PnFoBrxX/NGyHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 52e96dac-9c6b-4ce8-3768-08df5f4a88a9
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:09:43.8167 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: goSk1M63kL5LLvCOtt1e6+WSlNxhqRelSkbxGo5NPnM5cTfANBAwT/f1XSeDcKg2GnMo4Ocebc0bUud8jJNat6X+wnPp9xrDbMLxzIsbfNw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5005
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------jRoJNhkVdqk74kJ7Lz7FjikO
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 18-12-2026 11:19 am, Tauro, Riana wrote:
>
> On 17-12-2026 16:01, Mallesh Koujalagi wrote:
>> xe_ras_init() calls xe_drm_ras_register_retired_pages() twice in a row.
>> The second call is redundant, so remove it.
>>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 2 --
>>   1 file changed, 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index bfbe351bd8dc..b759fb11de6d 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -1604,8 +1604,6 @@ int xe_ras_init(struct xe_device *xe)
>>         xe_drm_ras_register_retired_pages(xe);
>>   -    xe_drm_ras_register_retired_pages(xe);
>
> Hmm, I see it only once
> drivers/gpu/drm/xe/xe_ras.c · drm-xe-next · drm / xe / xe kernel 
> driver · GitLab
> <https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c>drivers/gpu/drm/xe/xe_ras.c 
> · drm-tip · drm / tip · GitLab
> <https://gitlab.freedesktop.org/drm/tip/-/blob/drm-tip/drivers/gpu/drm/xe/xe_ras.c> 
>
> Riana 

Hmm, two SHA1 add duplicate xe_drm_ras_register_retired_pages(xe) 
function as below:

1. git show f2fe19ac95bce

2. git show 8eec608fd1f04

*f2fe19ac95bce *(Aravind Iddamsetty       2026-12-07 19:48:21 -0500 
1605)  xe_drm_ras_register_retired_pages(xe);
6d8ad0217f9d5 (Riana Tauro              2026-10-13 11:30:02 +0530 1606)
*8eec608fd1f04* (Aravind Iddamsetty       2026-12-07 19:48:21 -0500 
1607)         xe_drm_ras_register_retired_pages(xe);
8eec608fd1f04 (Aravind Iddamsetty       2026-12-07 19:48:21 -0500 1608)

in the local pull request. may be merge issue.


Thanks,

-/Mallesh

>
> <https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c> 
>
>> -
>>       /*
>>        * During probe, process and log any errors detected by 
>> firmware while the driver was not
>>        * loaded. Critical errors such as Punit and CSC are reported 
>> through Pcode init failure,
--------------jRoJNhkVdqk74kJ7Lz7FjikO
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 18-12-2026 11:19 am, Tauro, Riana
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:6f84ddcd-ea07-4abc-a629-92a94a4cde22@intel.com">
      <br>
      On 17-12-2026 16:01, Mallesh Koujalagi wrote:
      <br>
      <blockquote type="cite">xe_ras_init() calls
        xe_drm_ras_register_retired_pages() twice in a row.
        <br>
        The second call is redundant, so remove it.
        <br>
        <br>
        Signed-off-by: Mallesh Koujalagi
        <a class="moz-txt-link-rfc2396E" href="mailto:mallesh.koujalagi@intel.com">&lt;mallesh.koujalagi@intel.com&gt;</a>
        <br>
        ---
        <br>
        &nbsp; drivers/gpu/drm/xe/xe_ras.c | 2 --
        <br>
        &nbsp; 1 file changed, 2 deletions(-)
        <br>
        <br>
        diff --git a/drivers/gpu/drm/xe/xe_ras.c
        b/drivers/gpu/drm/xe/xe_ras.c
        <br>
        index bfbe351bd8dc..b759fb11de6d 100644
        <br>
        --- a/drivers/gpu/drm/xe/xe_ras.c
        <br>
        +++ b/drivers/gpu/drm/xe/xe_ras.c
        <br>
        @@ -1604,8 +1604,6 @@ int xe_ras_init(struct xe_device *xe)
        <br>
        &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; xe_drm_ras_register_retired_pages(xe);
        <br>
        &nbsp; -&nbsp;&nbsp;&nbsp; xe_drm_ras_register_retired_pages(xe);
        <br>
      </blockquote>
      <br>
      Hmm, I see it only once
      <br>
      drivers/gpu/drm/xe/xe_ras.c · drm-xe-next · drm / xe / xe kernel
      driver · GitLab
      <br>
<a class="moz-txt-link-rfc2396E" href="https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c">&lt;https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c&gt;</a>drivers/gpu/drm/xe/xe_ras.c
      · drm-tip · drm / tip · GitLab
      <br>
<a class="moz-txt-link-rfc2396E" href="https://gitlab.freedesktop.org/drm/tip/-/blob/drm-tip/drivers/gpu/drm/xe/xe_ras.c">&lt;https://gitlab.freedesktop.org/drm/tip/-/blob/drm-tip/drivers/gpu/drm/xe/xe_ras.c&gt;</a>
      <br>
      Riana
    </blockquote>
    <p>Hmm, two SHA1 add duplicate xe_drm_ras_register_retired_pages(xe)
      function as below:</p>
    <p>1. git show f2fe19ac95bce</p>
    <p>2. git show 8eec608fd1f04</p>
    <p><b>f2fe19ac95bce </b>(Aravind Iddamsetty&nbsp; &nbsp; &nbsp; &nbsp;2026-12-07
      19:48:21 -0500 1605)&nbsp; &nbsp; &nbsp; &nbsp;
      &nbsp;xe_drm_ras_register_retired_pages(xe);<br>
      6d8ad0217f9d5 (Riana Tauro&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; 2026-10-13 11:30:02 +0530
      1606)<br>
      <b>8eec608fd1f04</b> (Aravind Iddamsetty&nbsp; &nbsp; &nbsp; &nbsp;2026-12-07 19:48:21
      -0500 1607)&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;xe_drm_ras_register_retired_pages(xe);<br>
      8eec608fd1f04 (Aravind Iddamsetty&nbsp; &nbsp; &nbsp; &nbsp;2026-12-07 19:48:21 -0500
      1608)</p>
    <p>in the local pull request. may be merge issue.</p>
    <p><br>
    </p>
    <p>Thanks,</p>
    <p>-/Mallesh</p>
    <blockquote type="cite" cite="mid:6f84ddcd-ea07-4abc-a629-92a94a4cde22@intel.com"><br>
<a class="moz-txt-link-rfc2396E" href="https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c">&lt;https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c&gt;</a>
      <br>
      <blockquote type="cite">-
        <br>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /*
        <br>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * During probe, process and log any errors detected by
        firmware while the driver was not
        <br>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * loaded. Critical errors such as Punit and CSC are
        reported through Pcode init failure,
        <br>
      </blockquote>
    </blockquote>
  </body>
</html>

--------------jRoJNhkVdqk74kJ7Lz7FjikO--
