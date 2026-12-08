Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8283E606A338
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j/GzaCMI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AFC410FA39;
	Tue,  8 Dec 2026 12:22:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B67810E6A7;
 Tue,  8 Dec 2026 12:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796732535; x=1828268535;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=unXu6CcM7xCp8ik9M+17fb5yUxDFxc6Q2GEvxl4rYyk=;
 b=j/GzaCMIy7PzMpsdIPgohxmvpSrismY78berEdNacG+XtdNMhudWcxqt
 AyaCJqAFIdx5iVhVsZFsDaBLAmkL+8+9JPWYixYkqmZ/xSi9NoBjAOugJ
 3AxzWInD0Fuxe1rstlK7la7RSNaNlbOEyBTqHefIdJm/5KrGJnrGFU6AR
 pYgPmgpQPynpHSRGH9Ua9NlOqXcvdCb5FhNHIguPXlwq/BjdEi2CUycIx
 SO7dT2GXKm2mEFAI2hIxEd7SBLqEbWJTrYDiziXpVqMgV2CbfYBSWdAqs
 3b3VJ7LdCzpxTpH3z31zgV7VyhZ8bsBDmxxoA8LkL8ZYmTGAsAVw0IRww g==;
X-CSE-ConnectionGUID: DN6aM2AkSaeLk9lMucwqKA==
X-CSE-MsgGUID: AyI044Y8SQewm7ylESUzig==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598204"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5598204"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:22:15 -0800
X-CSE-ConnectionGUID: yoCOkLEeSdy3r5UffV83FQ==
X-CSE-MsgGUID: ZjC8Ysd8S1WIseZ0HGLRlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15101516"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:21:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:21:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:21:05 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.10) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:21:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EJERtjLiIga0e0FcWC5wvYlEuFvFgPmWhoOs6ygrW7OOrwSz06eFkdX+KVnQ9otehKNqLEpIx9C5tUn7pHycmtlH4es9PFsxLRE+dqP172wtgvmMEw09TEMF1YQpkJTXMfcY3hEfKeoco76mfKjw2PPH0yGHDzrlQMYl/elu6/IIPIffNO7rkYXbyP8NYezFEkpGh5rkzizA+/zji+64t41+FqYb59b4zw+B09J/2QhqPnFtWzo5XSBB9HtlJVvNMFRtr/8+Yv1WSG8DEw92hxnP29hVJVIzqt97gJN7W2eqQJfU58CtHTZdqvZKF4oi/uEERS5KOty3vENA6iCgWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=unXu6CcM7xCp8ik9M+17fb5yUxDFxc6Q2GEvxl4rYyk=;
 b=PargBk2xEl6WlTed3cxMzgok8NIKZRsVRYMLB3WXWkEBkxKqJIfo/H1VNiLyVQzNyYr0OtsBYN+3ONRTyNECtHZvQf+jfZg+J0kNHfad0tyB1Fcxepr2vj/F6Qzw7loOTnC2irmWOWtV4LiTL43jnrzukvDLBNR8Xdib8eAOg2vyPQ3UqSOJ1NorodE3INR6nvmxe9nSiQi0FZRiZobfeW4CgvPzmTgmtR+04vgQLezi52TIMoYcSpS2JWftBaSfskIz6m3YwEA5Z23fniGaSt29IcHO+3q0rFt5eIPv3tUxbDdH6T8SSmYPNvoQJ7Koi7y2cLi81L9cVRDf/HHK3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by MN2PR11MB4663.namprd11.prod.outlook.com
 (2603:10b6:208:26f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:21:03 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:21:03 +0000
Message-ID: <4d680095-ad36-430a-9702-f8d5b15c6e0c@intel.com>
Date: Tue, 8 Dec 2026 17:50:55 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 14/18] drm/i915/pipelock: Equalize the guardband across
 a pipelock group
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-15-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0P287CA0009.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:d9::9) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|MN2PR11MB4663:EE_
X-MS-Office365-Filtering-Correlation-Id: 650606ad-499f-42cc-6011-08df5525b9d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|56012099006|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|261009221227099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: tth5KWm4RRQTuyoZeT2JJ5c+L/OTDNh8o6dSaFWIT5gbejKagO9PuGGtLYdnAK94CYmZiK7SYQ6vngwjeUdi/+b8gNKwn6N7TdmyowxrJKctmexur0T1W2u+co8P+ZKHbja9Hn2lltwhG/QJutkNebo/ISfTAJantHeTAPJ+4KpdVEeno7sRJM1huM/qMI/mOMTGou+ttRtlXfy4QVE7LfEobELoebKeBhKcZP52X/J9p959P9gGQ1WBIYOgeOfHi5Igh3mI7zupUAwhhE+8cmXCyBTyLtgBsPSRCDWWuoipMEd2qPVfeklXZ0wbtembt8CHWyH8ARGH1Xdw7wsRi02YXNbfG0XNqZa0k7QYc5pirOWe+6Pd/TpNEzevXq2YYrzrxP+9N++VGk5vmAMd6YZZA7xTVzrwuGpOD526jpJ/0/D9yEYZDQVarDuWb6UjbygH8y3v+r7hYx75QvLByKImkKPYfF2baJsh+zpQRd++NLAycoDnI3YuVEcrDo1lfFeabGK1LZb6Zy6RDCa0NEuA5UukdigkXir7Bm+A7OQvHrcD97yBRTDFz5D+R37hUu0lSLbrzH+SLDciwC68EGRShuVyAtBklYwRPDaiVwTNIVoIT4haeYUD+VeO+4P0m85bdwtebeGBp/Mnh0kr21aIbYlQNxOZ8UPi9AcNzww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009221227099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHJiTkYycnJRalIyWWE4NnpESmpGRUJmYllLaFBPYWV3YnBQSkdlYnpabmlt?=
 =?utf-8?B?NXFySmZkYjZSS1hnUURPamkyVmk3SGR2MjdDM3FuM0YwWVM5eHNqOGsxM0pk?=
 =?utf-8?B?OVJmQkxtQTYxNzJZWkh4ZklHSHZ3SkYySENybGFCbDg1b1dDZXVrWkh1QVZk?=
 =?utf-8?B?Q0M3NmRaWDA2bkJ4emppWi85Ny9GZ0kzYnJ4b1Ntd3dIVS9OQmRLR0t1QjZX?=
 =?utf-8?B?dnRLWHB0Um1tcHE2YTBDTllyRTJ2cXFFdWppbllXVk1lamJhZEdyYWZ6Z1JU?=
 =?utf-8?B?cXNoamFFKy8xLzlBbVE0Lzd2SWFpQTdKd21WazRPYlc0QVNNZnpjTEE2MFFO?=
 =?utf-8?B?WVRzdHJIb0xValBBM243a1QzZEFGeGV2cXNqcTNiR3ZseU50VW5PSmF1cXZu?=
 =?utf-8?B?VThFRDZYYXFjN1FYazVGQXdWWVlHSDgxRHBHNy8yRG1zSDBzdHNPR0lWZ1pF?=
 =?utf-8?B?MWY2TjBWQnZDc3JGendaaS9sNkJKVGtsZUhXMjVtL0syajdwak4wOU94K2ps?=
 =?utf-8?B?VzN1MEJBL3NMR1JoNS9oanE5b3RUMU5meXRRTWhlZm9pMjF5ZFVPWU9DVU1k?=
 =?utf-8?B?a1NBRXdvcjgyMVNYRXcxMlJBSkZaZ2IrelFLTEdUUi9aTUc0dWhVYkYvb2RK?=
 =?utf-8?B?ZUgwT0lVOGhRa0ZYRXIreEdaMjRJeHcvbWJTV1Z5aGNRMThyN2ZCaXlYMEFn?=
 =?utf-8?B?WEcrSlErMXl4T3FKblI5UHUvZjl5N3BPc1pFSEVVYkpoSlZxd0M2MUwrOHgv?=
 =?utf-8?B?R2tyWUZpcTRMN3lXbDRqMTUyNFM1dUR0dFdybGRkUjN0a1FueStBU2RPak81?=
 =?utf-8?B?M2huMG8xaSs3NkorMSs0NDVIc01YUWVka0IyeFBpU2ZBM1RmRy90T1YzeWZo?=
 =?utf-8?B?M1RvVTJDN2ZvTUJhRTlMSk5yOGliR2hkQTc3WFIva1NmOGhzR1BzMlB1OWJx?=
 =?utf-8?B?aFZJcEVOcFNGbHhPcXVJNHRhMjFndW1JdnF0bkJWVXFHTklFZ25zZ253Rm83?=
 =?utf-8?B?NFAxODVmSVZQaDdVQ3o4VElDSEsvNkd2anVEd29IMWVLaGs1WDJyVEphR0VQ?=
 =?utf-8?B?WE5FdHZxVjdEcUMxYkVsdC9YTjZSS0tKN3k3SVA2OERtNGlXSnFzSGltVWlF?=
 =?utf-8?B?WlZzODJHclBjbWdTalBuREhtbUlMUm11czIwbXRPWThVeXdYTWVGN1ZKQWcz?=
 =?utf-8?B?aEhIWHprVHZVOE1sRFJseU55WVgzMXZiV0U5NHhsMUJ1elR4bFNZOWxodzJx?=
 =?utf-8?B?UEhIdHQrdXdQR3Zmb3Z2Qk1VZ240dWRDY0hvc2IwZExZaTMrQUJEZUxLNGRW?=
 =?utf-8?B?dWJuQ0tWOHczdUxSaUxQL3JzenBLOUxMbjNuUW9YU2xZTEhMUkozRWJHcWhv?=
 =?utf-8?B?ZzQyQUtDK2tNWEh6d2NodGZEZzlRUmlYZ3M3anQyUU9xOGF6RkRoUGh3QUJx?=
 =?utf-8?B?NW9nOTNBeUxsWDZFUk9jUGd1aXZuSXFFTkt3TTNxVXZjUGx6YmhaTW9neDJi?=
 =?utf-8?B?bG8vR1gxT2tIK1ZvR2ZBN0ZXcWhncWhiT01PMlNjMHZsUXd1MVYzN081cjV1?=
 =?utf-8?B?Uk9UaGV4djRiNXIrUzYwbGt6cGN3dHVTMjVjajV4S0tqSVNTL0ZZeTRPeGtE?=
 =?utf-8?B?VkJUVkk3cXNJZFJYSnJRMWxRRnIyU1RSUy9QYWNOdTQybUxkWnVlRG8zSTVp?=
 =?utf-8?B?TG1UaFFmR0FQb3VRYW1BNTlUQnRPSThkbXI2YjRtcUlaOVJKaVovUzh4TGJj?=
 =?utf-8?B?VGJDaHh0NUFrb3B2UjRkVGw4TVhIaDVlTElWdTcvb1RyWTRnSGtHd0s1RW9D?=
 =?utf-8?B?Ry93eXFLRnZZVnl3UFo2VERwZVowQmFWVjlxLzdnUWxBQUlpYVU3bDAyVGpo?=
 =?utf-8?B?dlhFcG0xdW5HQmdVamYrUWdpMHZKdms0dlpObkhINnFMdm5kb1U5NzRHaWRt?=
 =?utf-8?B?MGxPL2owR1paZ21BSGtWQisxNmhKdk5pWEd1dWlnRGczdlhYak5QWDd5L1FI?=
 =?utf-8?B?THN5dFpmbnpSSHNhakd0MkpFeFI0N1lHRXE2YWNtRnVmdXlibmpCVjdVL1Jj?=
 =?utf-8?B?MWFpRW9ISDlUengxWmQra2V3M1RhbGlUYUtzTmtUTTZKbXhmUzQ0ZEtnUEZM?=
 =?utf-8?B?c3UzbUhiMThkTzE3U1pFQktGUlpTdjhRUzJLTXFQS2RnalZzOVpNWkxPZ0k4?=
 =?utf-8?B?YWVQMFF0ZDBxUkpEVnBhbklYQ2c3ZmJSTW9OSUJHM1hzcURpNkc3RnkyK2w3?=
 =?utf-8?B?YzVVSEI1ZmI1VkNGa1VTcUJmV3hjUmJLN04rMVJvL1NWZHYvMHRDOWR3TFpz?=
 =?utf-8?B?TWFLZEhXdFJNNUpGbkV5NGJhdUZLUE5wM044UzY2ZUJiZDIrWjFXdFQwUjZE?=
 =?utf-8?Q?d9Dpoaf1b89BFglw=3D?=
X-Exchange-RoutingPolicyChecked: kmuJdGIVcMHY0ZNREVrDjrzqWgOnthaSxoncLOrrVwdolskwF+9pB9dnAT6HXokMiBF6dz0skE7AIG19XVlqQjTH5abWnnWjSaPIlKeOd+e5dw7woo7qJ4/Pc9sp53wExcica0hinvQTMFedChsetQX46fpSPg0xHppCSO82LKhl3KCUxpWriz/MNiX0dDoTjqYGg3ftX/23vXDUaeOS2z/kYQ1/vhz58zkXXCZfOTt5r3YrXLx7q3kqq7epvf43wU9MXGhHOwfM0b9O693jz8hbfS/O7FQVGcsqLmsqWpMR9n5T8MXXnXs4EiG+wBC8p8+v1aQkcakMRHasoaV4Ew==
X-MS-Exchange-CrossTenant-Network-Message-Id: 650606ad-499f-42cc-6011-08df5525b9d5
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:21:03.2881 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D+uRE+upXp9oAaj0nC0pT2MRnZAlE5+qkSTUL46+MrStQCU4d0HrqO52nwQoFG4tDtJRp5A1rCWsJ2kIwF37NPCcplNt1Rk7qi0SS8XdNmM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4663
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Pipelock needs the same VRR guardband on all the transcoders in the
> group, as the frame sync is sent at the start of the guardband. The
> optimized guardband is computed per CRTC though, and can differ
> between tiles, for instance when their pipes don't have the same
> number of scalers. That would make us give up on syncing the tiles.
>
> Instead, once the group is known, raise the guardband of each tile to
> the largest one in its group. The tiles have the same timings, so that
> guardband fits all of them. Compute the group before the DP late
> config, so that the SDP transmission lines, which are relative to the
> guardband, are computed from the final value.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
> v1 -> v2:
> - Check hw.enable before using cpu_transcoder (Sashiko)
> - Use transcoder_mask and intel_vrr_set_guardband() (Jani)
>
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 12 +++-----
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 30 +++++++++++++++++--
>   drivers/gpu/drm/i915/display/intel_pipelock.h |  5 +++-
>   3 files changed, 36 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index cbfb61737ff0..44816b701434 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4716,13 +4716,6 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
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
> @@ -4749,7 +4742,10 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   	}
>   
>   	if (HAS_PIPELOCK(display))
> -		intel_pipelock_compute_config(crtc_state);
> +		intel_pipelock_compute_config(state, crtc_state, port_sync_transcoder_mask);
> +
> +	if (intel_crtc_has_dp_encoder(crtc_state))
> +		return intel_dp_compute_config_late(encoder, crtc_state, conn_state);
>   
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 9e70683f75a6..54bd3f73bb72 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -8,6 +8,7 @@
>   #include <drm/display/drm_dp_helper.h>
>   #include <drm/drm_print.h>
>   
> +#include "intel_display.h"
>   #include "intel_display_core.h"
>   #include "intel_display_types.h"
>   #include "intel_dp.h"
> @@ -138,14 +139,39 @@ bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
>   		crtc_state1->vrr.vmin == crtc_state2->vrr.vmin &&
>   		crtc_state1->vrr.vmax == crtc_state2->vrr.vmax &&
>   		crtc_state1->vrr.flipline == crtc_state2->vrr.flipline &&
> -		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
>   		crtc_state1->infoframes.enable == crtc_state2->infoframes.enable &&
>   		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
>   					    &crtc_state2->dpll_hw_state);
>   }
>   
> -void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +static int pipelock_group_guardband(struct intel_atomic_state *state, u16 transcoder_mask)
>   {
> +	const struct intel_crtc_state *crtc_state;
> +	struct intel_crtc *crtc;
> +	int guardband = 0;
> +
> +	for_each_new_intel_crtc_in_state(state, crtc, crtc_state) {
> +		if (crtc_state->hw.enable &&
> +		    transcoder_mask & BIT(crtc_state->cpu_transcoder))
> +			guardband = max_t(int, guardband, crtc_state->vrr.guardband);
> +	}
> +
> +	return guardband;
> +}
> +
> +void intel_pipelock_compute_config(struct intel_atomic_state *state,
> +				   struct intel_crtc_state *crtc_state,
> +				   u16 transcoder_mask)
> +{
> +	int guardband;
> +
> +	if (!transcoder_mask)
> +		return;
> +
> +	guardband = pipelock_group_guardband(state, transcoder_mask);
> +	if (guardband != crtc_state->vrr.guardband)
> +		intel_vrr_set_guardband(crtc_state, guardband);
> +
>   	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
>   		return;
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> index b75efa71a831..76a435d9809b 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.h
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -8,6 +8,7 @@
>   
>   #include <linux/types.h>
>   
> +struct intel_atomic_state;
>   struct intel_connector;
>   struct intel_crtc_state;
>   
> @@ -16,6 +17,8 @@ bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
>   			     struct intel_connector *connector);
>   bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
>   			       const struct intel_crtc_state *crtc_state2);
> -void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
> +void intel_pipelock_compute_config(struct intel_atomic_state *state,
> +				   struct intel_crtc_state *crtc_state,
> +				   u16 transcoder_mask);
>   
>   #endif /* __INTEL_PIPELOCK_H__ */
