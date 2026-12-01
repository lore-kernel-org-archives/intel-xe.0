Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2312606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 17:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i9sWgWkB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3E3A10FB4E;
	Tue,  1 Dec 2026 17:32:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2018810EA07
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 17:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796146317; x=1827682317;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=pXQ4rvyM0BqzEqzx77UaVr14I/2Ld5z8avRT+cUKrOo=;
 b=i9sWgWkBDR1l3dMQdZoWNZpeXytSfomJTD4pltqyPm57XSMc4nffSRvj
 aiX1DrCXE7fwG5Rf4LdI24yU5s2MU9vMId+EjGFj5AGP83BBmoxfSP3de
 mjwU45lkO5atusopXDFVQKfXgTGta0cOb27rmE4pvleOKDtdI6/UbKhqu
 lNGA+tame8bCVA3Vn45SV5hDZCO/cQRGdu0K6aYax1CkIErMvyBQP2E3Z
 RYLndBndc2sFC4i1cWelOnFVTTXutPkFWlo196FwYaFHO7OW7YVFUaGO8
 q1L0fAVyjIx8TSHB3bKij6NMfTeIqHmgdVSY0SeSIuH8UGXuq+yPp7c3L A==;
X-CSE-ConnectionGUID: hGQjoMkcRkmQiOP4auS5BA==
X-CSE-MsgGUID: elpPq8rhRmWGY6qdNnZUNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4944166"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4944166"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:31:57 -0800
X-CSE-ConnectionGUID: X+rbRfRTRpCxSNroEZHPHg==
X-CSE-MsgGUID: E5bRlmcUT5+7zFuHymWoVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13599198"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:31:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:31:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 09:31:56 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.15) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:31:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zKtCXUfUnbBQW+xcunn19lERFE4josl0ko2Fv6TdRqPnlvOdfJlF9GH8MyUCpVb0Wmvv0C5hTG92NiWntSyW0XseqXXTXnPo9A8iRG4w+geuY8DtwPWReww4YBxxiKu1Fb2kiTM8yTcxOnfuNW9MY1ogAsVFYoCM1yeMGHY46wcpizy4IQcf/4Rm7iGwRKAW5B/j5fSox9AbVnsAmygBLLejnOPiRpmpmm1gA6kza93I0+WbEMv/9N7n5Xs9pbOnlThGORUj6ee3RWUvEHE52IoZGvXg/DeGNz65UYwD0q4IhphF5DogeIUH+Jmn7s7qC3zy8mv/xVew00L4smkzcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pXQ4rvyM0BqzEqzx77UaVr14I/2Ld5z8avRT+cUKrOo=;
 b=Sfl9atyDNaj74NvokUB2NZ89Ga9anNM+nhyutMXmjOawoZ1DwyuCIwYWted6mSi9EtepAc2zG38WQ+kOf+95pt259Duo4PjaSbaeqiJi+SerbX0y6xKok5abSZNhEMQSQ51IGzEDe6E0BVIcMBXX2Fle17BZ9EMZgW2iYEVNGN2YM8w7BIAKoFdinL6JYIHmvrcDenD50tR3Zbgi4A4lxXf82wmg1mQ416BI4IhAdUPnNjn9cAA+u7ZVlc0G4rinbVhvZbVWATWPwrrarZoylPbyn/Kc1IUNtcgkVmdqDbJaB0Nbq2IcwZlzpPmBS9fmMkIquEiftKMH23qxf5X89w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CYYPR11MB8406.namprd11.prod.outlook.com
 (2603:10b6:930:ba::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:31:53 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:31:53 +0000
Message-ID: <23e203ff-85e3-47af-be6b-ea35fd1b7f2b@intel.com>
Date: Tue, 1 Dec 2026 23:01:44 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 09/10] drm/xe: Expose tjmax_fan_control_enable device
 sysfs
To: "Purkait, Soham" <soham.purkait@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-10-karthik.poosa@intel.com>
 <ca95ab3b-c945-4379-b603-133b822bc68e@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <ca95ab3b-c945-4379-b603-133b822bc68e@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0278.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::9) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CYYPR11MB8406:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bb87625-8fab-4152-2098-08df4fd0fd03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|4143699003|6133799003|22082099003|261009223027099003|18002099003|3023799007|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 07MmtTD3ZySRosYBz16jFoYTBd6nyAwxVPriMrwNYc5bGL2n+vuI0XdbjvaqB4ame37L0piF0QOu/g7EQ5cuIk6eI5Z3iePaehUDQ3gbBoMB/GVVcWQfxwCaGKixxFhD67cSbjTL/eXLft6o+eByqxHdvJZZfJ/ZtIm2Yt74prgh24U3sj7vX8Jz1QVzo+PuCN0pPkQ1R3ycRyuU2fQ10vgyQo8QQbVM8UF3pS7GGbsI0YDeB77SFLSkGfqYCIlVFpGIh14E9ewTnPRTkVptexArs66tDCEaIaijD2eSAoytqWAQyAhSkVZMr4N1SexiXiCYRotF2hqKNtghPTkhCAmR/hpqvryDSu/86sSILWHl04IlX57pEFdwhmovqdxgGBd6lemtrjthWglQL4BikmniEC9KDyz/LhDD+hJhbqWY+JavA9/5CwoArckoGF/NH7w4kzx/+5R9XVtn3306a4Imjm3jO0lvR994Q1Ehn8RMqlnxq4A34yeW7RyK0Dj/lCcV23mojkR/SdKhGUCHZ3jtxHumWHOJb1VA7AVUWFT4YCCgZ5VGgzSzgxOuwLTITns5mQAG84Gi/IvUA8vRC8P8uSQ73BXICxIlD4tAHCmRPuZwoopqeuD6ZwHTMfWHkzAlaFmvQ5n+gsJIxFrlb2plSE+QtknkfF/F7wzyBbU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(261009223027099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R1B3eFRnRGJScHEzdzFQUitZNFNBWHFuSzFtbWxXb3pvOERTZWkvVExIa2hH?=
 =?utf-8?B?cHZtVVJuYzhCMFpnTWwrQjNuOU40bTZPTHhNUkdZN1NheUYvV2svdkp4OUQ3?=
 =?utf-8?B?eDVsMlpUR0xjaDFESXA5Q25qM3IvVTFXNHE3TENWYkQrTFRiZ1F3eW1oempB?=
 =?utf-8?B?K1R0Ni81cWR4R3BzVmpVY2t2citsYmRMUGtjSGxnS1F2eGdYczR5bWJ4NGd4?=
 =?utf-8?B?NkpFc3BCMFZFM1VqMjZjYjJ1WDVQT2twZFhMOTlsR3MrVnRqVWplRzJGcDZ1?=
 =?utf-8?B?OUxITFBTZHB3RkRkK0RRZ0M2MVljenU4dEtJZXlaZHJRaWZKMEVpYlQvZXgy?=
 =?utf-8?B?NWV6NW9CV1Z0UENpR0JSajBBYWl1eXNwRUs0ZU9QaThHTlYzc2lYMFhDM0Fi?=
 =?utf-8?B?N3J4Qk9WYUY1OFFNaHo3MEJvaXV2aktMUXY0N051QTdZVTV1SjVnN1YrWUVL?=
 =?utf-8?B?MW5VNTdiak5aNEpUai9tR2p1dlllcEp2cTVvOHFGSDhzV0tya1ZVR00zZUJM?=
 =?utf-8?B?MEFHN3h5TWFWUWRaSUdlWDB3c3h6NDF0RTZ5a1l2NWJzdjhick9WQkRMOHkr?=
 =?utf-8?B?QW5ZTGpkR3Q5aEZtM1VaWWtiL3VKelpxQXJZNmpSdk52VWNvTFBhek1rNFVp?=
 =?utf-8?B?VkV5TWNad0xpaG1WdFdHYnBnbDN6NXNkTHQzck85MkdVQnR3UUpINWxzTXRM?=
 =?utf-8?B?VjZzeFVQQWJyUnk2RXhHTFRMcUkrV01OWHcrTTV6ZjBvd282RnR1c0VzVURQ?=
 =?utf-8?B?NjJDV3BUaTBuMURNcktPbHJ0RzRyZGhFcDliTzhGZDVRNWx1V2t6L3ZYNkNF?=
 =?utf-8?B?Rk02SW1McGxzbEVQRFQrVEVlWThFYmlmbTNZQUdab1BPditmZlA2WjM1dUoz?=
 =?utf-8?B?U3paMUlBMm1XYm84T1daajFIL2ZOYmNMcytFdmppYVYrdytVZGV2azQvOUd0?=
 =?utf-8?B?T3FNZm9ONEY0dTA1emVnSmd1TFFXckFoKy9naTJLVnFMTThNcHR4amJLbTlD?=
 =?utf-8?B?cFB6ajMxZllxakJORzg4VHE5akxpMWZ2Ri9MaTZUV3N1YnNjVSs4S09CYmkv?=
 =?utf-8?B?d3ZHS2Z6UTlHVithbE9KeXcxYWYzRUJtVWRJWjlEZlhCUU9YYXpDak9JVkNw?=
 =?utf-8?B?emFpSzEvTzhmbVNlVEIrUkdyRU9rQUZROURRU2lORlZxSDRwNjFaMzNoRGdn?=
 =?utf-8?B?cStoM1d3Yit1b09ueEI4YTJaNDd6V0Zvc2ZUNmxhNEVCTS9vWnFudEF0dTJB?=
 =?utf-8?B?Rkd0QkpxZjFZbVhRTG5JUkZiTE54UHJVQWhVbjdzdFFxM2U1VG0xYlQzUVRo?=
 =?utf-8?B?Uk5IQmVQQThsWmZyeVUyMFBqOG1OcnY1TGJhNWk5MWY4WmZ2RWQzMGdzVkk4?=
 =?utf-8?B?WS9rL0dwWWFZRVNrNVhYZTRtdml3REcrWFM1VENBUEIvYk1IQzBnNWQ5ZFRL?=
 =?utf-8?B?VlgrR05qR2Q2QVFyK0JZY3RrMnpEZzhJcHVNVG9HY3crd0lPd1g2RUlBZzVH?=
 =?utf-8?B?Q3dqa0VCSDM1TXpVdTRhdjNmbWFJM2NTSk1GMmk2NjBwZ3lvY2pUK2w2MC9F?=
 =?utf-8?B?TjRCTTRUSi9zM2FEUnZOTE5RZHBxMDNEbWNqQzI2WkV0S3BBR1NDWG0rK2dS?=
 =?utf-8?B?T1d5T0ExcVVITTgxV01GR1hRRHVMUTdlL2lKZG1KcWZ2VExSblJ1SzY5TEhW?=
 =?utf-8?B?RG9IaWhhZElhd3kxZkdWSjhHRHpISEYzUVpXOVRZUXVxZ2dnY2Fqam1pNDZt?=
 =?utf-8?B?MEV6QnI2ZXdaVUxkeG5QTlZDODltVTBYM0JtNzZBZzJiZ21KVlJrYkVXd0VJ?=
 =?utf-8?B?TmlvQ1lEZHJPNGRtQjlqeUhscWJQQlB3eUtFQUdKVlcvakFvRGVLM0IyYWRy?=
 =?utf-8?B?L2hqQTVHSzBHR3pxSzdpRm1uUU1xdGdiRUFwQy9wcVZWaW1CTnMwRGtiYkUy?=
 =?utf-8?B?V2hjbjFOdnYrY1ZxK1RvVWZqcUhBczVnL1R3Slo5cURqMjFJZjNQclJ0cm1Z?=
 =?utf-8?B?M3lNUmkxSVREY3JOT3dLaTNjNElnNFlJMlBheUk5cmZjK0oxblNYenRwOWlY?=
 =?utf-8?B?S3orWEx2ZkNCTUR3TmxkM1I5dnMvWVZoeXhDUFkzRFhidmxRQ3pQLzlCZ3JE?=
 =?utf-8?B?WlJsMXBCQm1ldFQ0MDMvdE16c0dKTmo1b3lTNUFjdTdKT0lDMWUvcGFZS1lL?=
 =?utf-8?B?cjhFYjV1dUYrWndldnR6KysrbDN2U3laYWFoTDA3RGg2V3cyNjdOQU9Ma0p5?=
 =?utf-8?B?QWFiNm1qZFZVWngrdzlXUzB1RmgwMjFWS1orQVNVaFlqZjBkakwwSkNiV2Fv?=
 =?utf-8?B?ZXA0M1BUMVJhL24ydEJJeGtTWUF4S3FFbUxLT0xRaWJCeThwSkNFdz09?=
X-Exchange-RoutingPolicyChecked: XaGPCQ3uLyIF526Za8PiAMk1N1VJel6OPPZRbV1OCqsfvwFD5we9sckdBGQNYJnoAt1sQKaTiCfKazDKZsymf7dyiES3oNYPI51Fu13V6i2ULwCW/1/b9KR+FXFWb+TCUqtAIKyXA1A/ZuQBa8yuOjnvq89oIjzj9EvKr1A+mLeOmmTa8xelbVZ+X5E9WGTg7qeJLeZeufJcdrQJgfWoZ7V2oviyGTIjvLBqK6dpZ3XRxD52lZHFq9zmjTsBmIU89xm/HhO9O1pM4tXi3E4RHrKz4LVB9eGsj/etprZVoV+vAZ3VKwgH0f4fDGxl892G0Y8wl9NkXK6CvUWXWQw3PA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb87625-8fab-4152-2098-08df4fd0fd03
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:31:53.0149 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mPlRvxmOuzaMtLnr4gb1PvSkGX9W3NhC47sy7sP5rDzYUzbapW+rM06S+SPm2TZ+1FCSw5v7HaBdcBX/9NfkLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8406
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


On 01-12-2026 21:44, Purkait, Soham wrote:
>
> On 01-12-2026 00:20, Karthik Poosa wrote:
>> Add a device attribute to read and configure firmware TjMax fan control,
>> which forces maximum fan PWM as SoC temperature approaches TjMax or
>> GDDR/VR temperature approaches its thermal maximum.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>
>> v2:
>>   - Use one wording for TjMax fan control in the commit message, ABI and
>>     DOC comment. (Soham)
>>   - Report only the enable bit. (Soham)
>>   - Do not expose the attribute on SR-IOV VFs, where pcode access is
>>     skipped. (sashiko)
>>   - Drop the probe-time read used for visibility; the command may only
>>     be supported after fan-control late binding. This also removes the
>>     uninitialized value passed to xe_pcode_read(). (sashiko)
>>
>>   .../ABI/testing/sysfs-driver-intel-xe-gpu     | 20 ++++++
>>   drivers/gpu/drm/xe/xe_device_sysfs.c          | 62 +++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_pcode_api.h             |  3 +
>>   3 files changed, 85 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu 
>> b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
>> index b563b7e8a9d9..85091d44df9b 100644
>> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
>> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
>> @@ -21,6 +21,26 @@ Description:
>>           This sysfs file is present only on Crescent Island devices.
>>           It is readable by all users.
>>   +What: /sys/bus/pci/drivers/xe/.../tjmax_fan_control_enable
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    intel-xe@lists.freedesktop.org
>> +Description:
>> +        RW. Firmware TjMax fan control.
>> +
>> +        Write 1 to enable or 0 to disable firmware TjMax fan control,
>> +        which forces maximum fan PWM as SoC temperature approaches
>> +        TjMax or GDDR/VR temperature approaches its thermal maximum.
>> +        Reads return 1 if enabled and 0 otherwise.
>> +
>> +        This mode is applied by firmware on top of the hwmon
>> +        pwm[1-3]_enable selection; hwmon pwm[1-3] and
>> +        pwm[1-3]_enable do not reflect the override.
>> +
>> +        This sysfs file is present only on devices with fan control
>> +        support, except SR-IOV VFs. Accesses fail with the firmware
>> +        error if the command is not supported.
>> +
>>   What: /sys/bus/pci/drivers/xe/.../tile<N>/memory/max_freq
>>   Date:        October 2026
>>   KernelVersion:    7.5
>> diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c 
>> b/drivers/gpu/drm/xe/xe_device_sysfs.c
>> index 9b734aeefd33..87ee91f51977 100644
>> --- a/drivers/gpu/drm/xe/xe_device_sysfs.c
>> +++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
>> @@ -35,6 +35,11 @@
>>    * lb_voltage_regulator_version - Voltage regulator version 
>> provisioned by late
>>    * binding. Exposed only if supported by the device.
>>    *
>> + * tjmax_fan_control_enable - Report/change firmware TjMax fan 
>> control, which
>> + * forces maximum fan PWM as SoC temperature approaches TjMax or 
>> GDDR/VR
>> + * temperature approaches its thermal maximum. Exposed on devices 
>> with fan
>> + * control support, except SR-IOV VFs.
>> + *
>>    * shrinker_non_purgeable_seeks - Report/change the cost, relative to
>>    * purgeable buffer objects, of recreating non-purgeable buffer 
>> objects
>>    * reclaimed by the shrinker. Higher values reduce reclaim pressure on
>> @@ -209,6 +214,57 @@ static const struct attribute_group 
>> late_bind_attr_group = {
>>       .is_visible = late_bind_attr_is_visible,
>>   };
>>   +static ssize_t
>> +tjmax_fan_control_enable_show(struct device *dev, struct 
>> device_attribute *attr, char *buf)
>> +{
>> +    struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
>> +    u32 val = 0;
>> +    int ret;
>> +
>> +    guard(xe_pm_runtime)(xe);
>> +    ret = xe_pcode_read(xe_device_get_root_tile(xe),
>> +                PCODE_MBOX(FAN_SPEED_CONTROL, 
>> FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
>> +                &val, NULL);
>> +    drm_dbg(&xe->drm, "pcode READ_TJMAX_FAN_CONTROL_MODE: val %#x, 
>> ret %d\n",
>> +        ret ? 0 : val, ret);
>> +
>> +    return ret ?: sysfs_emit(buf, "%u\n", !!(val & 
>> TJMAX_FAN_CONTROL_ENABLE));
>> +}
>> +
>> +static ssize_t
>> +tjmax_fan_control_enable_store(struct device *dev, struct 
>> device_attribute *attr,
>> +                   const char *buf, size_t count)
>> +{
>> +    struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
>> +    u32 val;
>> +    int ret;
>> +
>> +    ret = kstrtou32(buf, 0, &val);
>> +    if (ret)
>> +        return ret;
>> +    if (val > 1)
>> +        return -EINVAL;
>> +
>> +    guard(xe_pm_runtime)(xe);
>> +    ret = xe_pcode_write(xe_device_get_root_tile(xe),
>> +                 PCODE_MBOX(FAN_SPEED_CONTROL, 
>> FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
>> +                 val);
> Is the TjMax fan control mode retained by firmware across D3cold and 
> reset? If not, should the setting be cached and restored on resume,
> as is done for the user fan table?
>
> Regards,
> Soham
It is lost on reset,
yes we shall save and restore it across suspend,resume.
>> +    drm_dbg(&xe->drm, "pcode WRITE_TJMAX_FAN_CONTROL_MODE: val %u, 
>> ret %d\n", val, ret);
>> +
>> +    return ret ?: count;
>> +}
>> +static DEVICE_ATTR_RW(tjmax_fan_control_enable);
>> +
>> +static struct attribute *fan_control_attrs[] = {
>> +    &dev_attr_tjmax_fan_control_enable.attr,
>> +    NULL
>> +};
>> +
>> +/* Not probed: the command may only be supported after fan-control 
>> late binding. */
>> +static const struct attribute_group fan_control_attr_group = {
>> +    .attrs = fan_control_attrs,
>> +};
>> +
>>   /**
>>    * DOC: PCIe Gen5 Limitations
>>    *
>> @@ -463,5 +519,11 @@ int xe_device_sysfs_init(struct xe_device *xe)
>>               return ret;
>>       }
>>   +    if (xe->info.has_fan_control && !IS_SRIOV_VF(xe)) {
>> +        ret = devm_device_add_group(dev, &fan_control_attr_group);
>> +        if (ret)
>> +            return ret;
>> +    }
>> +
>>       return 0;
>>   }
>> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h 
>> b/drivers/gpu/drm/xe/xe_pcode_api.h
>> index bf321ed19251..a217256f9e9d 100644
>> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
>> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
>> @@ -95,6 +95,9 @@
>>   #define     FSC_READ_FAN_TABLE            0x7
>>   #define     FAN_CONTROL_POINT_TEMP_MASK        REG_GENMASK(7, 0)
>>   #define     FAN_CONTROL_POINT_SPEED_MASK    REG_GENMASK(15, 8)
>> +#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE    0x8
>> +#define     FSC_READ_TJMAX_FAN_CONTROL_MODE    0x9
>> +#define       TJMAX_FAN_CONTROL_ENABLE        REG_BIT(0)
>>     #define PCODE_SCRATCH(x)        XE_REG(0x138320 + ((x) * 4))
>>   /* PCODE_SCRATCH0 */
