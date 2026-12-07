Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D47606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nTkSzM9Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5EAB10F22C;
	Mon,  7 Dec 2026 10:47:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6882C10F206
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640454; x=1828176454;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=QMkDatWbKaDFDIuK6kio5UXHod8M5SFz7sVLY/QjywQ=;
 b=nTkSzM9QTHP/VRq+W50WBrDdZC0CvFtqp+zYC9rJePP9m0OQL7QS2cQb
 i9wyT5Typxk8dg6NkXZdM/jLQWO/CNbOCQwgljycG3/Ul1oOXJN551Le7
 8qFzCB1c/wuPJaucbb5UF42Qgp5YuMRDON2j8+aRJY4xGlGzPVQkWO91U
 LqG7EmruJWtOcudzL+HVEsrO21f/1dHxrYcaJjSo0KuxBS+JQj0UUG5xL
 dmSTgXTNJlOm9SyZGLeyRNjXfklr2RfPTm/MmuRbUWOGq2wp9phLCLZoC
 5z4rrjrTqeXSsheJXT5QwnX1aZM+DNZmFsqhKlGgm5yaJa5KrM8BcFtue w==;
X-CSE-ConnectionGUID: G+uH/XIiSMC4SBAEEVNQeQ==
X-CSE-MsgGUID: iT5H8awKReKM568SB4GqYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5470598"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5470598"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:33 -0800
X-CSE-ConnectionGUID: ZZJYx3aaTvCyOpK7yBXcDg==
X-CSE-MsgGUID: SFILUJZaSQ2OCPvTS9eodA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14964458"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:33 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:32 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:32 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.26) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tVDv8LAMyyHe2/W370Gv0j1Dfge+c+PiL77p9IUDomWr69nBgweYwMajxpe51UXPbIzFVSGwO727JEmQJwVFMtfiNSGUUd5RsnrRRwDJOBeWKpi0ENoDGaq0+zmzJ073++W7jOxUWxe2J3WO9/Z19A8gztlbse3KgQAfe9QbcQyqoBEhqdGduWrXjxQG3Pgsur+DyjJ3scnuqKgiiWMYTV2El4s4ZIhffwBBZE5ogKw6vobFVBWYNK+OoFtXzY6Pxc7On8xdGAAUGqYPDBRyWONqWK8AaOKPdxJKKd4etTIh3in/I2xxcJF5XmrHdH4tDWls25GBByeufoxSOWSmjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMkDatWbKaDFDIuK6kio5UXHod8M5SFz7sVLY/QjywQ=;
 b=GyLmmYQRJDhyyHi5vM0A/Aqevuf8N6TUhfUyZDXuAwjrpJPlvtDjDshTPUpX+FGvf8CCPHZz4b2Bz6MXH7P87tmAW5F8sy+JhJJgRsYO+Q4ZELj9dBsq6c1g2LycXHS8F2Njc0LiHMVb09XQOL1WNph21qf00Yl6vqz+C/CCzTzBEqmLj2bT36syFX8Zm0FsFFbX4VFc7LM1p7N/UYBtHxYJITNW0BbWeXxr+lx06eFkk0DNlgib2O4iVfNHDn+yv6A0q9xq6xw7LsAy22TI+f+5+uKgHSwDbx9hFKs5lwzxmTlXXXnfNca6NtYqcJ2SlRm+MQDl8xoh07BZ1a3Jaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:30 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:30 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 10/12] drm/xe/pf: Import VGPU profiles using debugfs
Date: Mon,  7 Dec 2026 11:46:24 +0100
Message-Id: <20261207104626.649886-11-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b36c1e6-485d-4106-7540-08df544f7e03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 02UfpxogBb5hKhkbMD2skvEyskiMuf8G0WEg4CIlhNHpnM4xFmZZeehamqwgFmDnayAbq/cmxC/m8Q2oEtUFmCWbusr7cTwBd4Gz6pSlN3DB0UNzIOHkXCITDBnD5cB9wMrCRD8kc6mTTyJLJFoJra8o4GM62Y+zwX+kf9Dfve2PrEHXx18hUDQjVJZ5I3G16JksOWkAjRvbnL290J6+Xu7yaZmWp44GjlSFweyd9r/G+YMIjWaDJEQ6NV+kDJku+R3BiMXLXZGsiykEEaMguw3oES4+Z8A31oETh37fMAeyoqXwrgWOxBLH2Kngl3PiTn3tei3b3l9pTSr7Pul9K41O/6xLbEiychEkuNORLRAPmb120J3YDJg+6A4EbvJmIsNAwBY8+Njkct8hlPV2eA9nX8hbTObK8+FFQsUJuugWX1lijLGYwBqGcF+iih3lgP6XBipsApblXbKZ8cdseY/Q4vflw/vDRWzGg0vgJOjyRUbpx9aqFsFLJJGgvCTFKsskAg1H3+Oqp0xVkHSzNXiRN8jLxFYdfEnNTw7Sx/jnT+stoOrLatQjfBl5ygNXLKFiIj72j2XdDEnsfYg4Uyt8384bIGIQ+pfXr/QGs7HOSBVJfCRQkkIJ7So5cqpR5zdzBJ5JJ7LWzzh81/0ygDnqFpUJmiU6+2uVH/H0APs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVo0MC9JTUZ4UEJhSDBOMjZaOEhIRnpZcGp5MjU4VmFTbWtrMkZaS2hFMDZz?=
 =?utf-8?B?TDkydW1ZYkpzTkVHKzA3NFgyTDV2T1RKZUZxUlRIVml2NVdpZGhRVERQUk9s?=
 =?utf-8?B?QkZVZWQ5S2lmR2pwd2tZMGlWTkNwRThKUGRzbWNEZ25BVTRZQzdMT1FkREd6?=
 =?utf-8?B?QVg5Z1l2bWF3alRoUS9PRmFHeVFoSk5aajkxZmhZMlVaTXMxaE54QjlLazlD?=
 =?utf-8?B?OURyU2E1M3M5WTYxSTNCVW1SS3lWWkszNzNKWmRIKzJuS0pWRnNvb1ZvL2RT?=
 =?utf-8?B?TXpTenRtMFpTRFBlc0hvdWVEeWhPWGptQ0NRVUhNcXBKOFJlMXQyT0RrVTdi?=
 =?utf-8?B?Uk9nZStRUVY4aG9GZzAwM1Uya0piNmJITzFHdzFucVlIZFdNaWdWRjZna3NR?=
 =?utf-8?B?YnRiYWx5bjNDNjNZR081TXlQOXZIVGt4THhoWmRtNTlRaktCZXQ5Q1c0M2dh?=
 =?utf-8?B?TCtIQ051dWtwQmRFTi8xeVJnazVETXRzcVRSR0V0WjJ6VC9KOE1wcUVyaG1t?=
 =?utf-8?B?VmpueEU5TlVibSswUHBVK1hBVzZvWVVwQm5iOENweExvaGZBOEdoL0FFeXRq?=
 =?utf-8?B?RXF0TEE3ZkEvMDhZZVFROHBHdTRSejJxTFhZWDUxcm9GZ0JLMUlxVTFxQ08w?=
 =?utf-8?B?amh0ZFY3eEJGbXR2c05FcjRpTmFRMTNteWVnakZiWHNLU00ybzZCU2lKNGhN?=
 =?utf-8?B?anJTTWVzQXRSNHFUbGhnUmd1ZGxta2xUa0V5RElmZmt0Vmtqd0lsTEdoYWJL?=
 =?utf-8?B?eTlXWFpkMG5wYnNlTDc4dE5tUDNSeTc1ZlhwQU5nZFNoU3V6L0VFbjUxQmpQ?=
 =?utf-8?B?WmZodHhpQit0cXB0b0lVLy9pcU1qcVh1R0tRVElmNFVtQk84UlBpaTB3bURr?=
 =?utf-8?B?UWFUK0dNbkNMZTVNMkl6b21CMHlWUmZjOHI0MTJxUXVpQ3AzcWFpNU14cnBW?=
 =?utf-8?B?QTVJMVlQVkJNOGc4QlZua2xpdGJQdytZYnJxSnRMVEZEUjVlSU5TWE55RGla?=
 =?utf-8?B?YlhOSjNTbHRrdmVpYWlldWNReGxxdVN2OFJOcFd6YXpnM3pYYXRHSlVJZnUv?=
 =?utf-8?B?MGY0NWpwakVHK3NUU0ZYU2ZWTENmc1hrenBzb3ZHWlh6UXhTMXF2b3EySlBk?=
 =?utf-8?B?QkpETE1TWDcrSnMvZnV0ZmF0SUsvdFF4b1FjTUY3R3laQ0lCcEIxK0l6ZlZO?=
 =?utf-8?B?S0JLUVJSZGQyYXFZTENuK2FGbUxUVy9QTTB5ejMzSVpVWElSZ0I5UjRQOEJN?=
 =?utf-8?B?bTZ4ZjNjK1ZBaVVid1ZpdzMzemlhdGUyWHNtVUFoQStlMUIwaVFnOG91aGZE?=
 =?utf-8?B?VWVUaDAyOVNSK2w4Tzl6RnRCQ3YwbktvVVVCMVJHQVBBYk0vQmsycjBscGRC?=
 =?utf-8?B?d2M0Uk03anlUQ3Ryb3dvLzlsbWhnVjFBeHBOblZkbFFLaTVWcTJ0TjBwQnNO?=
 =?utf-8?B?QVlNRVVzdy9OWUVYNkwvVThDVXF2eXowQ3BlK3F4SlY4SHdwRFBNdkc5OHlE?=
 =?utf-8?B?UEFMbmVyaHRZb3lnSmxjTTJRYS8wQ2VMNHBOb1YzQkxXTC9haUErclBhaWxK?=
 =?utf-8?B?dkRUTi96STF4dkhOeUY0MEVmYkdUdUp0TXhLT3RiUHEyL1I2M3JHbzJIMDVt?=
 =?utf-8?B?OEpEY2IxVWdYcHVNclJhbUNIdlFWQVFmdlRZTFNIT1kwTVhUNzhIUHo5a1dH?=
 =?utf-8?B?aWwwdVpmZmNoRG9BbHRuTzQvV0xwcS9NUGZTb3Y1ZEozMDN3YU1JdWhOQnpN?=
 =?utf-8?B?K1ptSzdsL04zdnlCZ3ZKckJvU0gxYittYngrQU5TYWl2SEJHSytQWndwVk5s?=
 =?utf-8?B?YVAvdGdlV1c5VXdGa24xbDJCUC9sUUhVcnNSVkNIS3RvUU5SdmljZFZ4dS83?=
 =?utf-8?B?SlYrZTI0VUdrMzdaK1NPR2c1M1NQV0hOUE5nbmoxeU93UURCczRtZDRVNktt?=
 =?utf-8?B?UFFsM3RHczdiSVBmZER5alU5ZEFmZXlncFVvNVUyNFZzTDQ4cFkxTUdTVTNp?=
 =?utf-8?B?YVZvYWQwMld1VEs1a0xyL1I4UkhrWE95TDNsYmFzOHFNcW9LVlRjaCtMcmR0?=
 =?utf-8?B?MlpqL0E1ZzRPY2JWNjRyTlZjM2ZId0JvMVozUmJKMkJuTGFUWEN1V2RoQUUv?=
 =?utf-8?B?cXFoYy9pS1ViYk93elZFZTBIc3hydGszdkk2cFlsaTlUUW9FT0xYd0xnR3hn?=
 =?utf-8?B?bi9MYXYzRUJzZ3lVZU9YOHBJZy9GbUI5OUtJTnB4Ulp3eHRTQWtlcVo4Smlo?=
 =?utf-8?B?TW5rWE13UzUzY0VscDI2dGN0NEcyYmhCOUdQajEwd0syeGsvejliR3dJVTFQ?=
 =?utf-8?B?SlFOWmJNODdEb2J6RFg4TG9ZNDNvdXdHR0hERGJrMUhjRHRGbzVyUVBxTmVj?=
 =?utf-8?Q?wC2/5ALHcVbLwzYQ=3D?=
X-Exchange-RoutingPolicyChecked: OiF7AHniqmTuDKa0n5oCVnm8cTDc7dHFmNi/2sKL6jvp0Sa1YMQH2SgZ+gEKFmKuz2UFVNIVMlEgBwUuJZ75Gc7Ya0N05FbMG1kiXZoE+VHWMg49xnYGL5IpJ/ShYvpVeRfPcz7RJv4TRNZx6Mj0CSqI8jKI3VtUqzUKYrl4aSjf28reNbwWQVYvHIQR9cVOXJofXSY5H9r74vUw0FMcUdiITuDs2fDPkzL6GUpSovkiR6ocKM8lxvARIG8kaSCCPAFnb9xdJ352pPiRuyRpUo4U3rqSNYICeF3OGenj5I04w6JVy94c2GbQMeYpxMvzHo+tYWU/QROpPBCnWQplZw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b36c1e6-485d-4106-7540-08df544f7e03
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:30.4361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GtjbiSHu7/5y7HWgzB5YNE/hbBCJVvl8YEzYK2ehMkNy2Vbst4CPqtL6IldvX5TKkxjpg+nOPdBRQNmTkZ7HnORmW2yj8X1peq2hDfXz+f0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Expose a write-only debugfs file to allow importing new VGPU profile
definitions for the current device. The blob is collected from all
writes and imported when the last file descriptor referring to the
open file is closed, so it works with shell redirections, and the
import result is reported back to the user as that close() result.

Like tracefs files such as kprobe_events, if the file is opened with
O_TRUNC, all already available profiles are replaced, otherwise the
imported profiles are added to them. Opening the file with O_TRUNC
without writing anything, or writing just a newline, deletes all
profiles. Since errors from close() are often ignored, opening the
file with O_TRUNC fails early if the profiles are in use.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 190 +++++++++++++++++++++++
 1 file changed, 190 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
index e9a295e6e85a3..1d59b5826b0ea 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
@@ -17,6 +17,7 @@
 #include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_service.h"
+#include "xe_sriov_printk.h"
 #include "xe_tile_sriov_pf_debugfs.h"
 
 /*
@@ -143,6 +144,193 @@ static int profiles_info_show(struct seq_file *s, void *unused)
 
 DEFINE_SHOW_ATTRIBUTE(profiles_info);
 
+/*
+ *      /sys/kernel/debug/dri/BDF/
+ *      ├── sriov
+ *      :   ├── profiles_import		[write-only] binary { KLV, ... }
+ *
+ * Profiles are imported when the last file descriptor referring to the open
+ * file is closed, and the result is reported by that close(). If the file was
+ * opened with O_TRUNC, all already available profiles are replaced, otherwise
+ * imported profiles are added to them. Opening with O_TRUNC without writing
+ * anything (or writing just a newline) deletes all profiles. Profiles can't be
+ * replaced or deleted while they are in use, then open() with O_TRUNC fails.
+ * Example:
+ *
+ *	cat a.bin > profiles_import		# replace with profiles from a.bin
+ *	cat b.bin >> profiles_import		# add profiles from b.bin
+ *	cat a.bin b.bin > profiles_import	# replace with profiles from both
+ *	: > profiles_import			# delete all profiles
+ */
+
+struct profiles_import {
+	/* protects the blob from concurrent writes and flushes */
+	struct mutex lock;
+	bool replace;
+	size_t used;
+	size_t size;
+	u8 *blob;
+};
+
+static int profiles_import_open(struct inode *inode, struct file *file)
+{
+	struct xe_device *xe = extract_xe(file_dentry(file));
+	struct profiles_import *pi;
+
+	/* fail early, as errors from close() are often ignored */
+	if ((file->f_flags & O_TRUNC) && xe_sriov_pf_profiles_in_use(xe))
+		return -EBUSY;
+
+	pi = kzalloc_obj(*pi);
+	if (!pi)
+		return -ENOMEM;
+
+	pi->blob = kvzalloc(SZ_4K, GFP_KERNEL);
+	if (!pi->blob) {
+		kfree(pi);
+		return -ENOMEM;
+	}
+
+	mutex_init(&pi->lock);
+	pi->replace = file->f_flags & O_TRUNC;
+	pi->size = SZ_4K;
+	file->private_data = pi;
+	return nonseekable_open(inode, file);
+}
+
+static ssize_t pf_profiles_import_write_locked(struct profiles_import *pi, loff_t *pos,
+					       const char __user *buf, size_t count)
+{
+	ssize_t ret;
+
+	lockdep_assert_held(&pi->lock);
+
+	/* only append */
+	if (*pos != pi->used)
+		return -EINVAL;
+
+	if (*pos + count > XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE)
+		return -EFBIG;
+
+	if (pi->used + count > pi->size) {
+		size_t size = min_t(size_t, round_up(pi->used + count, SZ_4K),
+				    XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE);
+		u8 *blob;
+
+		blob = kvrealloc(pi->blob, size, GFP_KERNEL | __GFP_ZERO);
+		if (!blob)
+			return -ENOMEM;
+
+		pi->blob = blob;
+		pi->size = size;
+	}
+
+	ret = simple_write_to_buffer(pi->blob, pi->size, pos, buf, count);
+	if (ret < 0)
+		return ret;
+	pi->used += ret;
+
+	return ret;
+}
+
+static ssize_t profiles_import_write(struct file *file, const char __user *buf,
+				     size_t count, loff_t *pos)
+{
+	struct profiles_import *pi = file->private_data;
+	struct dentry *dent = file_dentry(file);
+	ssize_t ret;
+
+	guard(mutex)(&pi->lock);
+
+	/* this file is not protected by the debugfs proxy, see pf_populate_root() */
+	ret = debugfs_file_get(dent);
+	if (ret)
+		return ret;
+
+	ret = pf_profiles_import_write_locked(pi, pos, buf, count);
+
+	debugfs_file_put(dent);
+	return ret;
+}
+
+static int pf_profiles_import_locked(struct xe_device *xe, struct profiles_import *pi)
+{
+	lockdep_assert_held(&pi->lock);
+
+	/* allow to use echo to delete all profiles */
+	if (pi->used == 1 && pi->blob[0] == '\n')
+		pi->used = 0;
+
+	if (!pi->used && !pi->replace)
+		return 0;
+
+	if (pi->replace)
+		return xe_sriov_pf_profiles_replace(xe, pi->blob, pi->used);
+
+	return xe_sriov_pf_profiles_import(xe, pi->blob, pi->used);
+}
+
+static int pf_profiles_import_pending(struct file *file)
+{
+	struct profiles_import *pi = file->private_data;
+	struct dentry *dent = file_dentry(file);
+	struct xe_device *xe;
+	int ret;
+
+	guard(mutex)(&pi->lock);
+
+	/* this file is not protected by the debugfs proxy, see pf_populate_root() */
+	ret = debugfs_file_get(dent);
+	if (ret)
+		return ret;
+
+	xe = extract_xe(dent);
+	ret = pf_profiles_import_locked(xe, pi);
+	pi->used = 0;
+	pi->replace = false;
+	if (ret < 0)
+		xe_sriov_notice(xe, "Unsuccessful VGPU profiles import from %pD2 (%pe)\n",
+				file, ERR_PTR(ret));
+
+	debugfs_file_put(dent);
+	return min(ret, 0);
+}
+
+static int profiles_import_flush(struct file *file, fl_owner_t id)
+{
+	/*
+	 * Shell redirections and fork() create more file descriptors referring
+	 * to this open file, so wait until the last one is closed, which is the
+	 * only flush that sees the file count of one, as the file reference
+	 * is dropped after the flush.
+	 */
+	if (file_count(file) > 1)
+		return 0;
+
+	return pf_profiles_import_pending(file);
+}
+
+static int profiles_import_release(struct inode *inode, struct file *file)
+{
+	struct profiles_import *pi = file->private_data;
+
+	/* in case the last flush was skipped due to a transient file reference */
+	pf_profiles_import_pending(file);
+
+	mutex_destroy(&pi->lock);
+	kvfree(pi->blob);
+	kfree(pi);
+	return 0;
+}
+
+static const struct file_operations profiles_import_fops = {
+	.owner		= THIS_MODULE,
+	.open		= profiles_import_open,
+	.write		= profiles_import_write,
+	.flush		= profiles_import_flush,
+	.release	= profiles_import_release,
+};
+
 static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 {
 	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
@@ -150,6 +338,8 @@ static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 	debugfs_create_file("lockdown_vfs_enabling", 0400, dent, xe,
 			    &lockdown_vfs_enabling_fops);
 	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
+	/* the full debugfs proxy doesn't support the .flush, which does the import */
+	debugfs_create_file_unsafe("profiles_import", 0200, dent, xe, &profiles_import_fops);
 }
 
 static int simple_show(struct seq_file *m, void *data)
-- 
2.34.1

