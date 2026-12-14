Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CE5606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZpVesLkX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 076E310E783;
	Mon, 14 Dec 2026 14:28:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3465510E783;
 Mon, 14 Dec 2026 14:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797258482; x=1828794482;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=k22fRYoB7yTSaPrz/QG6EDpZvWQ4dR9dSGGP5XHE5eI=;
 b=ZpVesLkX3U0EZVI7gnNDXWS22hOrBQEN7YCYBCEA61kcCn7lhjIZN7Kb
 m68HMmNLhYWktosUbGELBG1uth2NYfN0AvgVzv+aNjyfSbRS62RDvPdpi
 jgj/br0RyimvUPYhV/8AjN4WQe1SGb+FxpIOWo3m8NlaORyLVe8Jl5M/h
 rR305z6PtQXYogaIDjdTuzOFfK+0FMM/dHNDUBo68LexFFZti0gs2NEdx
 6YbyN8aFIr2/xG9YAoRdcdzeKeaihoIFmS0HHgrgpeK3c6kai+HgaaANO
 fYbXtqvrrfk+Ni4jw6ShUYZdYwUUY10fyLxp0h8luzCy34FC3g6/ZbS0L g==;
X-CSE-ConnectionGUID: b4paLhwbRlq0eXuqqx3NPA==
X-CSE-MsgGUID: 7r+QUKzEQqqmCPd8H1ak1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6208049"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6208049"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:28:02 -0800
X-CSE-ConnectionGUID: 8nRr6cLWS8ecVWV9faJwAg==
X-CSE-MsgGUID: udTxXIYsRWKpoNJBLEyyAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8173711"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:28:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:28:01 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:28:01 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.54) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:28:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dFMqurpWoUDjv/3G0paSlxEHzEk8Y37tQQXoVvm3ab+yMCawPSIMuQAk2u2L+u62VtqgOdms9vm213snMsNiS1kjLrKvhoGC2hDFV6Wci0akR5cKk7ZPTmi2OXeWQ3FU6jiEuv4NrV4B+2kWwVkZBtQnY4fu8yR7pDHWDQ6KfkAggPHEWXGybbDcFGlhI/W3bHHYII9l7md1h/amoxeq5msX9kkH7kTj/p52UClLseXYfuCY7gGPHlroHK4+RX2q61hYeI+SrQYu9kNswo4+jHJbxfR4fMIwrvLYnyKr3d6xkd/TfUocA2v6ltyzXohG3JbT8xiAC8h6VBv09Xw1GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k22fRYoB7yTSaPrz/QG6EDpZvWQ4dR9dSGGP5XHE5eI=;
 b=QJFGpyI/bjj4gY240Z489aWIq8jhcsJnO5KO+kp6T1E0YUaFroF6JsCAslbSAK9UrK1s+CyW3f6Z1tn63NuiU/hZo1Mz00pXSyLjR0Wa1GJBTW/vzrBB+OVac58LQ174iQ1Q6y/egHAiXIdRR9xfNaw/85/rKOntwStzFDgdYZrhprdCFo1hb6fdkt2dTRdZgz/Fq2RuJQTtHJJaBwrVAITOmTCMbdsAFPWxyLQcDMlSwwpMWe/ndE3Ja9nmOwL8Fk32O8fqlMvUVRb7pRRtqZ2LsRvGXtxnV8xgXjbbX/AjohL5yBdPfNEsspIodDbL4mTjvHiCAZlRVFlCAn6EHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CH3PR11MB838679.namprd11.prod.outlook.com
 (2603:10b6:610:367::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:27:51 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:27:51 +0000
Message-ID: <771f7633-9433-4714-850c-7393cd5e98e5@intel.com>
Date: Mon, 14 Dec 2026 19:57:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 7/8] drm/i915/color: Mark plane color for update when
 force_black changes
To: Gil Dekel <gildekel@google.com>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>
CC: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Vidya Srinivas <vidya.srinivas@intel.com>, "Khaled
 Almahallawy" <khaled.almahallawy@intel.com>, Sasha McIntosh
 <sashamcintosh@google.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-8-chaitanya.kumar.borah@intel.com>
 <20261210204951.1272104-1-gildekel@google.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210204951.1272104-1-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0065.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::9) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CH3PR11MB838679:EE_
X-MS-Office365-Filtering-Correlation-Id: 952088ef-1617-4537-3c35-08df59ee6ef4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|261026140227099003|10067099003|261009223027099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 7pLq3SmAR/MZETTSsdegvim8NwpNgWm2sPnMiSeVsDt+aQp/A0KStlZ2S/+hm/YzuJ/5su7JYGQRlrdUmapOlF01FEqH7l/1+nRhTaX5oUDkPXN/WHQFsYaaU4zH4UBaTpne97tnkii10pwbRo8l/S5WRCA6btM8dE4UCZ2EQIcZs2SWL+nRXuwOepzGz3KaPpu7UNCHarOKeIVuWaWEZCOyoeikGlq4wfOoEAn4unIi9xfBT0HOYKkXE6fMiROK3nFc+hKZ9/lkxKJp1NyEaCYn30OHrg7gPNIhLlG8tbYUh5PQf6c/zdaDuPahxIf0N2Iksv2KqeNFVrmi/nosekcYTKwfkyNdrzaU4XudIf9WeVJLXbskusxXn4CQ8LsDFkOAywCjsaPPEyEu/NSq2sHq7kfkV+BqtU4mLCMbZ1V87Kx2fUghhgcDKefAqDuKExM/0l8mzLLWwiBYCotlVK1R/KkixgRhVmH4Wlu9An7WhQp74ocnEDohqV/LcIZKzOeeLch8oHg0hmMh92+Sb1HMdCGBkRD3e9mP1+ud/QrBrGQlPzC9YeBZ9vt+WEJhPDk/+6o+uOjRXPS8qG7SGjh5HVboO8UV4yfD/89blSX9/aeszhYgBr/DlMalNYtB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261026140227099003)(10067099003)(261009223027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dW5WWE0wbHgzZWxzdVNuWnJRSG9CdXdHVDBycjhQL3ZyMW9aU21OSEVWV0x2?=
 =?utf-8?B?OXpkMEwxVkMzUkQvdGRISGVzdERYTnZTbEluRHFKcndBOU5mRWQ5U3V4eXIv?=
 =?utf-8?B?V3hCOW0vZ0tJUjZCL0hsbUVwRVU5Z2Urb2F4V1pybCtKZGUvL3hOWGZYSjhi?=
 =?utf-8?B?engwMGtIWXBDaWNXRTlqMXBQeWt4U0ZXK2tiLzFUdERlUEZ5aTZEQzYzWEly?=
 =?utf-8?B?Z2Q0cWkybjJHcEdHS2dvVW9EME5MNUJ0ejFyekEvelh2aXNyNXJWMFd6SFBQ?=
 =?utf-8?B?eUJ2SjZPOXB2QThJeFY3TkozczZPOWM1bWFvY0JrcXJwalJOempSOTVnd09j?=
 =?utf-8?B?UzZVekdpNjJ4bTgrOXBlOGViTXFCQlJGT0FBQnBwYjAzUmVHcnM0T3JvQTFI?=
 =?utf-8?B?SE1pbkhHY3dyRGROcHBRbm5iNjcxb25TQmF1ZUxvMkZHdVM0QkkxaVU1VXdV?=
 =?utf-8?B?dys2TjE5bGlCY20zU08vN0tUdkRJZEF5dDFCQitMZ0xyWG94Y0VGVjFLTmVt?=
 =?utf-8?B?S3pyVGtwNTVSZmRnWGFPdll5alZFYmdLRTE2VFFaN2xJd1lwT0Z0SHR6U2ZL?=
 =?utf-8?B?ZXRwOWJaVFowR1FiQUJmalNKZjJMMGFpWE9rT1lJdUlKd0RpeEdCaFA3cVJ6?=
 =?utf-8?B?RzZEbmNTUnhVOUd3U0VZNjREdG15N283bkJhQXphNkhLdStFeU1IUmFWVEt2?=
 =?utf-8?B?a3FqNzRDMnJoN1pLNEltRG9LQmV1WFlkRVJMaDdZNnVGMXZmWnlYYXJUWUp6?=
 =?utf-8?B?ZGhYZExjQUpKM0RDWmxJYi9zN2E2Q3FaRVpLRXIyWHdCSFZtK0sxU0ZBb1FF?=
 =?utf-8?B?TW93NTk2Uk04dTBuaVR4SnBPZnVhSG5kM3FjcWQ5dkwzN1Q3QjB0dVFEcUMw?=
 =?utf-8?B?V294dUpJRVFHMDB3WmwybmFJVEZBMkFWWU1mVzlqSm1DZWpDQUtXc0VOUEFO?=
 =?utf-8?B?ajIwaVJnUlFjTXpFcEMrOW9LNXhVQkN2ZmRJVnMwMEJsSzNHWDExOTJFYllB?=
 =?utf-8?B?cmNmb3IyaW1WcXQvN0FEWGRwNmZLUUd0dWdWTFYrcmJRcloycG8renhRRVhz?=
 =?utf-8?B?S0pqRHZrVEdUaUJZTkwyR241YW42eFpVYXlzeFZBK1dUVkl4L0dzZHVoeldX?=
 =?utf-8?B?T0txMTB4Nmw3NENnemk1WEFZdEJFTUFWSjVaYjhtT2ZqU2ZVcittUXowY3pi?=
 =?utf-8?B?bFRlWTRqd1A4VXZ1YWorUG1ZNnhpczd0SGx6MWcvU0pVaE84Y0YvTmVlckRu?=
 =?utf-8?B?cnZ0VXltVWtRcSt6ZG54dnkrSy9hQzhQcEpnZ2hZOXdwenFSLzVIMk5jcmgy?=
 =?utf-8?B?TWo5Ri8zcHFvYUEzVCs5OWdrSFFYTXVWc0dFWTNLeUEvcmlUNnNic3hBdktx?=
 =?utf-8?B?S3NYVk85L1FoWjdkcGpjblVGVkVEWkRlTXd2Uzgrd0czVHFwVzFqclE2bExh?=
 =?utf-8?B?ZkJpR1JHYVo2VngreWp3TFlGQTFTMFgxbXJkN21PdFlxd0ZaZTVDK0JYVzhP?=
 =?utf-8?B?bmY5WGNYS2xKWndJcmlOZTBpUlo2YUNhSTN6OUp3dVpibDdwR0ZHWjdRR2Vw?=
 =?utf-8?B?MkhkdmFta21hVEhWalJmWFVwOVkwVElLSGlGWlZ6d1hCOW1uS2pkdDB4cXRt?=
 =?utf-8?B?dzNwcG5BNk45T0Z1dWxiMFRLUTJQcks0OEllcWFaSE1TVTZ6cS82WnRreDdY?=
 =?utf-8?B?ZDNWWkFsVE05OE41YThEd3JHOG9vL3Bucjl3bUNRYWlmd1h0dks0eHlpM2pU?=
 =?utf-8?B?aFlyYURXenI1ZlZGbUZRcEhpbW5zb21oUDQzSXVqQ1hwMFF2WXc2L1lZdVRJ?=
 =?utf-8?B?bitlRmxLN3Rlcm9zclJhN0Fjc3FDcXlpREhvajlYNTZlUDNVYUw4TWJpRWtR?=
 =?utf-8?B?SzQ0enZYN2JXVys0NFRZMVEyMVZDT1ovU0d1UVY1Rnd6UHorRXdjWk5UWXZ5?=
 =?utf-8?B?Rk94Y0hnN1lVWVM3MEY1Tk8yWTd4bDZnZW1lRWpCNldSQTR6TFV0MGFpcDFt?=
 =?utf-8?B?UXR3RUptSW1zTGlpN2UyRWZkSUNUdGpOdmxDcFVxWFFCQUVtV3d1cytDNnE2?=
 =?utf-8?B?bUdrZ1JjUytTZ0Mxcm9ibGUvN1RCb2tRb2oyZG5NWVE0Ynh3bFRsN1BzUnRj?=
 =?utf-8?B?WE9lRHptRGF3YjBHaVZ0Z2pHbExHemVoa3hhMFlEdXNqejRueElVbmlJNDZo?=
 =?utf-8?B?bE9WU3JGN3BKcWpSNS9xTnRTSVorNEU3S2tPL2VsTTduSmNHVUVVTk40NDN3?=
 =?utf-8?B?c0pIVVoyU3hnVXJBY2FKREZ0YjJRVmJhdmQybmxPdUl4MHREckJNMUdpWVJp?=
 =?utf-8?B?QmV4Sk5LQTFkY3lGVithcHNCaXdoV211eUtJTjRJNDlHQW9MRHdMdjB6amVL?=
 =?utf-8?Q?fjQ8Hdy/YQKSyp8k=3D?=
X-Exchange-RoutingPolicyChecked: ibEfDTkVPGmh91e6XgrrQ5PHlgkBwWDJexWBj+lMZStS6C8/LIR6T3ZKBoNb6emhN1AptwAGPR91JjEL789v2gydVQybI9qMA/0Gk9rAz1CdDDR3e3eBDAbteGRkqbHr3/zLhcRIJJ+L/kXPBwMFyy5gPGBf7OQZUl9+hTdlPusmP0P8ya9bMXJO1G7IAM0CYoMfR2R0Y9M3noCPi+aGRkHV5xbfqbsr7n8u1RMpTWYd8EWGRllxLDwOFTKirEv7Q0LX6nSRHMLDbjg7qxIQ9UVqzJOAjVi6HPFgDNwCVqaOGDugQ8vQG3I8W0LdViEkCETDXL88tTfF16Pt80PqPQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 952088ef-1617-4537-3c35-08df59ee6ef4
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:27:51.1586 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z5tP/F+VKln6VEi7/zoKy77aw3Z0ea/ZjaF65yYDtAw7swLlXh83bwwEX6la17ujv+xVvGZktrnnZmDWzBbaQbTWRlFwTC85HuXPLLTUP1g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB838679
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 2:19 AM, Gil Dekel wrote:
> Hi Chaitanya,
> 
>> @@ -839,7 +839,8 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
>>   	turn_off = was_visible && (!visible || mode_changed);
>>   	turn_on = visible && (!was_visible || mode_changed);
>>   
>> -	if (visible && !was_visible)
>> +	if ((visible && !was_visible) ||
>> +	    new_plane_state->force_black != old_plane_state->force_black)
>>   		new_plane_state->uapi.color_mgmt_changed = true;
> 
> Two small requests for v2:
> 
> 1. Only set the update flag on the true -> false transition
>     (old_plane_state->force_black && !new_plane_state->force_black).
>     icl_plane_update_noarm() already calls icl_plane_csc_load_black()
>     unconditionally whenever plane_state->force_black is true, so
>     triggering on false -> true allocates the 8192-cmd DSB and writes
>     all LUT/3D LUT/CTM registers only to overwrite the CSC with zeros
>     immediately afterward.
> 

Ack, eventually I would like icl_plane_csc_load_black() be called from 
within intel_color_plane_program_pipeline() but till then let's only 
track true -> false transition.


> 2. Reject force_black transitions in intel_async_flip_check_hw() next
>     to the decrypt check. While colorop property changes are already
>     rejected in async flips by commit f07e7628efe8 ("drm/atomic: reject
>     colorop property changes in async flips") [1], an async flip
>     transitioning between an unprotected FB and an invalid-key protected
>     FB keeps decrypt == false while toggling force_black. Because async
>     flips skip icl_plane_update_noarm() and the next sync flip clears
>     color_mgmt_changed, a true -> false transition during an async flip
>     would leave a user CTM stuck black.
> 

Ack, will add as a separate patch.

> [1] https://lore.kernel.org/all/20261124183532.1335786-1-mwen@igalia.com/
> 
> Assisted-by: Gemini, Claude

