Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0B6606A323
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 01:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8ugNtpl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64A4E10FE21;
	Wed,  2 Dec 2026 01:00:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBA8510FE21
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 01:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796173235; x=1827709235;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ITGXhitgSiMmKO7oNAPHrs/TwAFKKUmCyvVflZn93VE=;
 b=I8ugNtplmPI1EGggltlxSLBOCOfhpdOf58Q3iULIOadd2aJgIW2YZoY+
 8B0hfEt7VJAy6LYQIr+jrljolA7naVraLQZnkTo3hnZLhlUhanpPcSz5R
 GoT5A3AZVFzIVstN+ej9NwJSnFCF7yw8ypf33/6rSjeyQvIsJx2b6inAV
 QhOi1KGdP/3mqAV7ibPXDrs6U5Weg2OJVuCmLPb7qRMg6X1FytyMVHUBS
 Q3yVws9lqCzUrVt4xrOObIX8sxvejPatq8hwo8UvcmnIIYc8WHuGJbrpG
 uw5k5jgoUsaeIvEqjUPPl/NGsoU8oNw6tcBMb6YV+Tee1iDesgaGC33w9 Q==;
X-CSE-ConnectionGUID: c0L//8oPTUadTF61ZggXzg==
X-CSE-MsgGUID: XaFWKJ9uQby4Is1IPrjt7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4985558"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4985558"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 17:00:33 -0800
X-CSE-ConnectionGUID: 8SysBHn4RDeJWCRII7Hn6A==
X-CSE-MsgGUID: F+EwJSzQRBSosQ6Rj5qFsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13672934"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 17:00:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 17:00:31 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 17:00:31 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 17:00:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lvVNu0/ZKJNHCK5yhj0xX1FhZ4Pa3yS3ZQC0WRRvNyAGq1HXu0E3W3tYATBSj5+roh8WJhTKJUdvECVn5ePFtM3Lb6GcimkT2rmTSzbl12UI3aJGtqNRiRnRQuZ4hONWZoaqCGWd+s91f9nf3dowuCKFTZut9ZUhNWYNXdb7WbS85Lcn8olVU/OCEBFAFbhgDNfRSTN18ByRfJOuycC1ngGKx1sBEdA82Y27LF/RICHKvHyHwp2MBiOf1ilpJs/TRvRbiOrSNZMbLgl3pcdUUVyoOLL5CqZC37+8QElav1u8Ob3+NVM/f3NdDohjCOwghJZ6kRCWoVesMH31dPxm6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ITGXhitgSiMmKO7oNAPHrs/TwAFKKUmCyvVflZn93VE=;
 b=G3J4CoTeWlLhyIm3nZVxYuyym4NEymSJK/nbjZVsk5zahDg27u9Qz285ij07+kiDQmgR4+THYuVU3bldzq68gwlXDD9cNdym0suYHPZ3g69jAjdUR5WEXoOPxK+eSTIQSIeeShOrJzHcCy07d1a4E4cGG+48fc8hNPZXyKbu25Nlv1b9nZTVhv7C2+kBLsU/xJRHAxEnmgkN9x6wflxBbwri42+r16HIuy4chcKD0iFbYVUWABKc6nC1YNZUoRsKvq7MA0fZ/LB9YzULjmf8lVdSZzJ9tfbxj1fM6vmj/kT+tR9jOKZ8RzStUXy/vaGnu+MLUGlpUY4JJBX+80BtNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by PH4PPFEA867D452.namprd11.prod.outlook.com
 (2603:10b6:518:1::e6f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:00:30 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:00:29 +0000
Message-ID: <95ebd5ae-3ed3-4bea-b464-73e1424918af@intel.com>
Date: Tue, 1 Dec 2026 17:00:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/2] drm/xe: Disallow freq changes while mert cap is
 active
To: "Anirban, Sk" <sk.anirban@intel.com>, <intel-xe@lists.freedesktop.org>
References: <20261120225325.1460380-3-vinay.belgaumkar@intel.com>
 <0fbc3156-c2e9-4900-b3a2-553f5152193a@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <0fbc3156-c2e9-4900-b3a2-553f5152193a@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0266.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::31) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|PH4PPFEA867D452:EE_
X-MS-Office365-Filtering-Correlation-Id: f58a6441-0cc2-4922-6697-08df500fa8d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|10067099003|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: dQBFMXQ5Hu5PaTseXzoKY3Je/W8pKV0rMFZjjZ8anwJ66ZLG0PVlGQSqUpix9Yhxj+m/14V6tCZxT2NpdudNpjDYRnC/FMM6riqTvVDvoXG0aeoBvHCy33r5k5ObOGqh0OBtY1ftyNQp6GN87f48f4jH1SandszA1cProKj6itKGJ5yxws4O8s6ea+d6496AwzDV+IDm6ozVHfLpk12VEf+Qk/dzzAYu0Uxt/EKtJGgsV0MrKDbyPBKHpulXo0uxyHzcBiRcjy/09V+z7bpgiOPP1uRmZcI0eewTniILqnyCBNWP2Z4N9MVcM63OLoMSq5urkUE1jBEsyNlHG6QdeD19NX2WDJYY+i8CuC4O2YITTOJf6pcHZHJtuaBpG70mELbAMGlerbUcCmkYr7rRj/mFn4VkI6N/4n3XBgpud4/arTcjV6uTS3xLKxBcFdSLyJmNQ84FcSDjWazjjDZY4AhyEfDM6rqaBvDt90xHUX06tH70y3ivKMPxH/ugq7sWFup0I+Gi3qSlFY2mQFB8e1MPO68FduTAMok3rBzVYpOjmN1WdbhtSzvNKmxOcsz/L+fBuRi7P9PDK7ats0BfGydNXM9/cT8HhIWHWxOgffkH4QKJSsmN+EMvFEuRGE5u9e+psQCuoROcE1RocwIYNi4DJptfhFxQOIc+wZo51ro=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(4143699003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkNTVU1pSTFvUDF1WHN6ejIyVElvcXBHVXZZRTJhalluMWFMbm1XTTc5K1Z4?=
 =?utf-8?B?Z1EzL1pYbmppRCtCcnZhR2xLSVptbzRaOVEvNkxqMU9JVk5kekxzVDhRckpS?=
 =?utf-8?B?bXN3eHVGeFBYdjNlZysySmF1SEVPeHFYd0VKcHpXNzFwcnFIdlJSK2d1bHRZ?=
 =?utf-8?B?bFhiYWJ3VHZOdzE4UHdoTS85ZnNub2NCci91UC9hNEFXNkhJM3V6M29zZmlr?=
 =?utf-8?B?bGRnVWI0QytIMHlOS2wwSllhaTFlWWhyUW93S0RIRVQ1Nmg0K2dKeTFTMTQ1?=
 =?utf-8?B?ZXhHdVROc3o0NytjemVCdE9FbkFZcmdaYktYSGlCbFZmYlp1L1JjZTFaV29B?=
 =?utf-8?B?V0F5Q0NxQmEzdGVua0k5MlFsdy9pMjIrRHRjOUd3UU9BdEk5bFRMNEdoZDha?=
 =?utf-8?B?Rmk5RVZPbnFwOVZrTkVkeVZySjZqbDlWWW5NMHJxaFp4cC9PVFJpTmZvTDdh?=
 =?utf-8?B?QUNxbEdqTEJmKzVESHQxdkpFWjNwQm1TQWdxdHQ3S0U4SEpGVCtDZEtlWkpv?=
 =?utf-8?B?bzVJZ0MrM0dRZTdSNENIaXlPRkFkM1VPTzFsSFJMZkVYTmpJRUtMRFNhV2Ix?=
 =?utf-8?B?Q0tYVGMzaW43eE4rdXJDZVJQNHlKdnZZQVZoR0o5aDJBWFNJMUs2YkdHYVpq?=
 =?utf-8?B?Sm1haHhVOVZaWkZUV2VZSjkycGdrSXYreTdxalI5eTR0M2FpMjVjaTNmS05F?=
 =?utf-8?B?dzRUT1Iwam1kR2VZR2JuWmhuclRiZW9xWVM5aTRvanJoK0dVQVErTGJsK3lz?=
 =?utf-8?B?V2JlYXZKd2ZUdTdZc2F1MVZ3MHk5Mit3V3drekdRTTNvZUVIN2xIZWRsQmhi?=
 =?utf-8?B?eDZmZVdPM0JPdmxDWmZaejZGMTFyVkVkTFZGNDVzWFNUWC9NYzUvak8xejNC?=
 =?utf-8?B?TDhoM3JVWmUzMDZ4bkpFY2VqVGszbTlHQ045S1JkOHBLTitZYkRaUElhZHp5?=
 =?utf-8?B?c21jRHk1ckU4cFlTRWwxTkRUQmtkcWlxaVFyMEM1ODBaSTBPTGVNSjM2cDgr?=
 =?utf-8?B?OXBzWFJNSjFqaXRGVmlvekMzcDg2WEVRSlkrZzBLNk5JRmVMTVdlUG5TTmRw?=
 =?utf-8?B?T0QwbzdZZWtjelJWYldtS2h1ZG1zTlZJWnB3Qjd0STU4c3Z2a1lTUm9vZm04?=
 =?utf-8?B?TjQ0ZEg0bHFDTWYxWC9SZ2phQ2twV2h0UkZLdW5HWUg2Z0FiQ1VjRytad3ow?=
 =?utf-8?B?L3NFbFdiTzFGSEF4K05Sa0JFNlhDSnI3bGlzTTF2ZDRPbE15ZFNZektPUmZQ?=
 =?utf-8?B?Wmt5OURzcTRvai9yOURQYTIyVVNUUDhsZ1pBK2lYQ1luODJKM3UzMTVwRzVI?=
 =?utf-8?B?S04rMEhJQW4vSDBjZFAxNWhuNmkxVnhrVUIyS2ZNMEttYlRyU1BwVFB2RVpv?=
 =?utf-8?B?MHJVVVQ3aThZejRBcEp1TE5RRnErVU5YUExTeGo2M25vQzQ2OWw3OS9tWmlj?=
 =?utf-8?B?bHFTbS9rRHlPU3NUOWdvU2JqQW9vbzJ4QlFPMGFOWm1DVjBRQUptbm5Lckh4?=
 =?utf-8?B?MW9LcjFRRXBHeStORXN6MUdFSXlPZU53VXowM2RDbTFsVlBkazgrWVJnOXZL?=
 =?utf-8?B?c3FkMEhUWWp4K2h6SmpLRnE0UDFwQU1jTWFnVFJWSjVEWE51TUtkcHlHN2N5?=
 =?utf-8?B?MUVqR1RzOGJyU2MwZElwNHhHb08xbjdxWjhEWXJpanNoUWMyMGVpQnJ1MEUy?=
 =?utf-8?B?bjBEbSt5UjZRT0VXZFp5cm5Bb256NXNUeW1VeFJuSnRkYXZSTHR6dDNsL0p5?=
 =?utf-8?B?bmkzOHJkRVRZQ1RMZjN3N3ZpTVJrUWtUbzlBOUIyVVM1c1RqVzNNbEZydHhT?=
 =?utf-8?B?N0d3VUp5c0ZKa1JGZWJDWmlscWpCRXVkNUhsMU1vV3lzWDNRZTE4dDFYd1cz?=
 =?utf-8?B?RHNHS3ljYW01TkM5SjVjTlpYcDRwY3lvNnJrZUhiR29vK3JDbW9kWTJRRElW?=
 =?utf-8?B?WVJOTlJ3RUNlRng1K0ZCVzB0ZkhHc3F0WXFuOGJIREIzT3JFNHRZcVZUbzJ6?=
 =?utf-8?B?MWJpUmMvUzlaRDg3TXArVVRlMktNZXBSWlZGRnJXSC80aHVSdXVrcUFnYWdU?=
 =?utf-8?B?TW13YnArRHJtbmMzUG5QclJ3NTI2VzVnb1lDcXUwUmVaWTlLU29qeUxpaXNm?=
 =?utf-8?B?QWNnb1Mwdy95WCt4TXg3Vlp4U3g2MVlYZEZRNWtQTUI0aVhVQ1d0VlNZTzBs?=
 =?utf-8?B?cWIwUmtod2gxSGpNOU04WDVIMmlWUjFiWS9KSmk0azkzMm9WTnB4c0xIMVRz?=
 =?utf-8?B?b0p6Y056NXlrbEN4d3ZCdzlNZHE0VUFsS1dlT2VHM3BLcGhTbVBlb2JHZHdX?=
 =?utf-8?B?QXpTU2Y2aG1EMjhHVUl5ODUrS3NKeUk0V3BTb3hBa2g1bGtBSjFzREp4ZUZL?=
 =?utf-8?Q?YgTS8FNXmyPWPfes=3D?=
X-Exchange-RoutingPolicyChecked: i4ECYGQJ34mGwuMWy9xCwYaXZWs/7YS1917NtpssrDJC39BghLbezuHDjIXS+ptJSm1yICQsVN/dSrizl5Iv3iFJ0RAgU4M8OcvoSAb/a0ixjm+tT/lMYzcvq8tUxXny0jE8Q0ToOMGJjthGWvAZ7NtUfxwC+FH+GJ7wIKIu8daS2xOWFxsm08Cf3fGVBQ6FErr57h1vhYE6EcrqGtMbycZ1i4C96u3CwE7H5aeG+eyjY4EMWJFpGaZeRW/8jezYmqXKYhUW1FmPocryjG9CrPVwxYyKriwhLGQCNxdSYTUFpWv9p4eb9KoK4qt0wAlniovrmlkdU0g1C/QbYR6B0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: f58a6441-0cc2-4922-6697-08df500fa8d5
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:00:29.8592 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LatIRWjxmmD4J9cWzemH4Dz6At9tD2tGBvpjTndS+TIRqZwuJZ/1x3tIQE9h60S7nT9G2VM2iVsL2wIZQOJ37yeA66MJXRlCtugNjy716bA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH4PPFEA867D452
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


On 11/27/2026 3:27 AM, Anirban, Sk wrote:
> Hi Vinay,
>
> On 21-11-2026 04:23, Vinay Belgaumkar wrote:
>> When Wa_22019338487 is applied, GT freq is capped until GSC load is 
>> done.
>> During this time, it is possible that users can access sysfs to set 
>> min/max
>> GT frequencies. Modifying the frequencies between save/restore could 
>> cause
>> inconsistency. Prevent this by introducing a flag which tracks if the 
>> cap
>> is active and defer user min/max requests until the cap is lifted.
>>
>> While we are here, fix the minor issue where mert cap is removed only 
>> on a
>> successful GSC load.
>>
>> v2: Restore mert cap even after GSC load fails (Sashiko)
>> v5: Return stashed value for min/max during cap (Sashiko)
>> v6: Fix bug and set mert cap to false in xe_guc_pc_stop() (Sashiko)
>>
>> Fixes: 3b1592fb7835 ("drm/xe/lnl: Apply Wa_22019338487")
>> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_gsc.c          |  6 +--
>>   drivers/gpu/drm/xe/xe_guc_pc.c       | 80 +++++++++++++++++++++-------
>>   drivers/gpu/drm/xe/xe_guc_pc_types.h |  2 +
>>   3 files changed, 65 insertions(+), 23 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
>> index 8edb8cee3cbd..d750a4c5075b 100644
>> --- a/drivers/gpu/drm/xe/xe_gsc.c
>> +++ b/drivers/gpu/drm/xe/xe_gsc.c
>> @@ -290,9 +290,6 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>>         xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
>>   -    /* GSC load is done, restore expected GT frequencies */
>> -    xe_gt_sanitize_freq(gt);
>> -
>>       xe_gt_dbg(gt, "GSC FW async load completed\n");
>>         /* HuC auth failure is not fatal */
>> @@ -376,6 +373,9 @@ static void gsc_work(struct work_struct *work)
>>               xe_uc_fw_change_status(&gsc->fw, 
>> XE_UC_FIRMWARE_LOAD_FAIL);
>>           else
>>               xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
>> +
>> +        /* Restore the mert cap now that GSC load was attempted */
> Looks like the call does the opposite: it removes the cap and restores 
> the original frequencies.
Corrected.
>> +        xe_gt_sanitize_freq(gt);
>>       }
>>         if (actions & GSC_ACTION_SW_PROXY)
>> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c 
>> b/drivers/gpu/drm/xe/xe_guc_pc.c
>> index 9558d7196a51..7cbdb7985843 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
>> @@ -344,13 +344,18 @@ static void pc_set_cur_freq(struct xe_guc_pc 
>> *pc, u32 freq)
>>       pc_set_manual_rp_ctrl(pc, false);
>>   }
>>   -static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
>> +static bool pc_freq_in_range(struct xe_guc_pc *pc, u32 freq)
>>   {
>>       /*
>>        * Let's only check for the rpn-rp0 range. If max < min,
>>        * min becomes a fixed request.
>>        */
>> -    if (freq < pc->rpn_freq || freq > pc->rp0_freq)
>> +    return freq >= pc->rpn_freq && freq <= pc->rp0_freq;
>> +}
>> +
>> +static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
>> +{
>> +    if (!pc_freq_in_range(pc, freq))
>>           return -EINVAL;
>>         /*
>> @@ -377,12 +382,8 @@ static int pc_get_max_freq(struct xe_guc_pc *pc)
>>     static int pc_set_max_freq(struct xe_guc_pc *pc, u32 freq)
>>   {
>> -    /*
>> -     * Let's only check for the rpn-rp0 range. If max < min,
>> -     * min becomes a fixed request.
>> -     * Also, overclocking is not supported.
>> -     */
>> -    if (freq < pc->rpn_freq || freq > pc->rp0_freq)
>> +    /* Overclocking is not supported. */
>> +    if (!pc_freq_in_range(pc, freq))
>>           return -EINVAL;
>>         return pc_action_set_param(pc,
>> @@ -612,6 +613,12 @@ static int xe_guc_pc_get_min_freq_locked(struct 
>> xe_guc_pc *pc, u32 *freq)
>>       if (!pc->freq_ready)
>>           return -EAGAIN;
>>   +    /* In the middle of a temporary freq cap, return stashed value */
>> +    if (XE_GT_WA(pc_to_gt(pc), 22019338487) && 
>> pc->mert_freq_cap_active) {
> Do we need the WA check here, as pc->mert_freq_cap_active is being set 
> as true at pc_set_mert_freq_cap() and
> that function returns early if WA is not applicable.
Yes, I guess it is redundant, will remove.
>> +        *freq = pc->user_requested_min ?: pc->stashed_min_freq;
>> +        return 0;
>> +    }
>> +
>>       ret = pc_action_query_task_state(pc);
>>       if (ret)
>>           return ret;
>> @@ -638,17 +645,26 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc 
>> *pc, u32 *freq)
>>     static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, 
>> u32 freq)
>>   {
>> -    int ret;
>> -
>>       lockdep_assert_held(&pc->freq_lock);
>>         /* Might be in the middle of a gt reset */
>>       if (!pc->freq_ready)
>>           return -EAGAIN;
>>   -    ret = pc_set_min_freq(pc, freq);
>> -    if (ret)
>> -        return ret;
>> +    /*
>> +     * While the Wa_22019338487 cap is active, defer applying the 
>> new min
>> +     * to GuC; xe_guc_pc_restore_stashed_freq() will apply it once the
>> +     * cap is removed.
>> +     */
>> +    if (pc->mert_freq_cap_active) {
>> +        if (!pc_freq_in_range(pc, freq))
>> +            return -EINVAL;
>> +    } else {
>> +        int ret = pc_set_min_freq(pc, freq);
>> +
>> +        if (ret)
>> +            return ret;
>> +    }
>>         pc->user_requested_min = freq;
>>   @@ -681,6 +697,12 @@ static int 
>> xe_guc_pc_get_max_freq_locked(struct xe_guc_pc *pc, u32 *freq)
>>       if (!pc->freq_ready)
>>           return -EAGAIN;
>>   +    /* In the middle of a temporary freq cap, return stashed value */
>> +    if (XE_GT_WA(pc_to_gt(pc), 22019338487) && 
>> pc->mert_freq_cap_active) {
> same as prev.
ok.
>> +        *freq = pc->user_requested_max ?: pc->stashed_max_freq;
>> +        return 0;
>> +    }
>> +
>>       ret = pc_action_query_task_state(pc);
>>       if (ret)
>>           return ret;
>> @@ -707,17 +729,26 @@ int xe_guc_pc_get_max_freq(struct xe_guc_pc 
>> *pc, u32 *freq)
>>     static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, 
>> u32 freq)
>>   {
>> -    int ret;
>> -
>>       lockdep_assert_held(&pc->freq_lock);
>>         /* Might be in the middle of a gt reset */
>>       if (!pc->freq_ready)
>>           return -EAGAIN;
>>   -    ret = pc_set_max_freq(pc, freq);
>> -    if (ret)
>> -        return ret;
>> +    /*
>> +     * While the Wa_22019338487 cap is active, defer applying the 
>> new max
>> +     * to GuC; xe_guc_pc_restore_stashed_freq() will apply it once the
>> +     * cap is lifted.
>> +     */
>> +    if (pc->mert_freq_cap_active) {
>> +        if (!pc_freq_in_range(pc, freq))
>> +            return -EINVAL;
>> +    } else {
>> +        int ret = pc_set_max_freq(pc, freq);
>> +
>> +        if (ret)
>> +            return ret;
>> +    }
>>         pc->user_requested_max = freq;
>>   @@ -1094,6 +1125,9 @@ static int pc_set_mert_freq_cap(struct 
>> xe_guc_pc *pc)
>>       if (!ret)
>>           ret = pc_set_max_freq(pc, min(pc->rp0_freq, 
>> pc_max_freq_cap(pc)));
>>   +    if (!ret)
>> +        pc->mert_freq_cap_active = true;
>> +
>>       return ret;
>>   }
>>   @@ -1112,9 +1146,13 @@ int xe_guc_pc_restore_stashed_freq(struct 
>> xe_guc_pc *pc)
>>           return 0;
>>         mutex_lock(&pc->freq_lock);
>> -    ret = pc_set_max_freq(pc, pc->stashed_max_freq);
>> +    /* Apply any user min/max request made while the cap was active, 
>> else the stash. */
>> +    ret = pc_set_max_freq(pc, pc->user_requested_max ?: 
>> pc->stashed_max_freq);
> As now user_requested_max can also be used, we need to fix the 
> function description as it still says "Set min/max back to stashed 
> values".
ok.
>> +
>> +    if (!ret)
>> +        ret = pc_set_min_freq(pc, pc->user_requested_min ?: 
>> pc->stashed_min_freq);
>>       if (!ret)
>> -        ret = pc_set_min_freq(pc, pc->stashed_min_freq);
>> +        pc->mert_freq_cap_active = false;
> In the event of a previous H2G call failure, the flag remains set 
> indefinitely, which may unnecessarily limit the frequency.
> As a result, the user could observe an elevated frequency while the 
> internal limit remains lower. In my opinion,
> it would be better to restore the flag unconditionally and log the 
> error message separately.

We will print the error through pc_action_set_param anyway. It is better 
for the state to remain consistent - if set_min to remove cap failed, 
the mert_cap should also remain true. It might be good to display the 
mert_cap value somewhere in debugfs, but if h2g calls are failing, that 
will not work either.

Thanks,

Vinay.

>
> Thanks,
> Anirban
>>       mutex_unlock(&pc->freq_lock);
>>         return ret;
>> @@ -1345,6 +1383,8 @@ void xe_guc_pc_stop(struct xe_guc_pc *pc)
>>           return;
>>         mutex_lock(&pc->freq_lock);
>> +    /* GT reset could occur while mert cap is active */
>> +    pc->mert_freq_cap_active = false;
>>       pc->freq_ready = false;
>>       mutex_unlock(&pc->freq_lock);
>>   }
>> diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h 
>> b/drivers/gpu/drm/xe/xe_guc_pc_types.h
>> index 711bbcdcb0d3..9a6ea2904e33 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
>> +++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
>> @@ -35,6 +35,8 @@ struct xe_guc_pc {
>>       bool freq_ready;
>>       /** @power_profile: Base or power_saving profile */
>>       u32 power_profile;
>> +    /** @mert_freq_cap_active: Wa_22019338487 min/max cap is 
>> currently in force */
>> +    bool mert_freq_cap_active;
>>   };
>>     #endif    /* _XE_GUC_PC_TYPES_H_ */
