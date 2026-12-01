Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4711E606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VlEHkCxH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DAA310FA76;
	Tue,  1 Dec 2026 16:17:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00B5010FA76
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796141867; x=1827677867;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=gtHFr/grStUXkClmHGYgCnv5bG6qDCIw6LcgMAfQkww=;
 b=VlEHkCxH+QeBcKnqClNrYjonJBeMFpnORn/Ga/0Ryd4Tp9Ak+kgGTZuy
 Bned9XSMuNjoh98WVzUuPNDkT8kMBAcC+GNiidAuDaAFJ58rro/gFUgAK
 +TRFMMippkyMweORF9Ojxy00InqblIrrkgn5O796j0Jnct4QmtPBMTxKd
 LiHqMyBDWY7C0VFIIXXbPQ8JTyEy/P+C4p+23nKHdb2am7Uoz4L5hkT2b
 yLV+r9tNCMQYKb2d71Q8o0N03S8v5UWBn2ddKf1MaGJwXUS14OFbhQ+m/
 j7m9iw7gOit4LsCXgmhki5i9g/N4wsJeWOKifAnrHGVVlt20oqN2w9TgN g==;
X-CSE-ConnectionGUID: p/2JsPJdQ5WF+RXlosQQqw==
X-CSE-MsgGUID: BLHC4X7fQWyjtJd+yHnVtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4969968"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4969968"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:14:38 -0800
X-CSE-ConnectionGUID: KQNig4raR3aWqXRr1Qhs1w==
X-CSE-MsgGUID: S9DUcJqPQcuGD/KHLsswUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13253590"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:14:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:14:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:14:38 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.49) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:14:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UEX6IQJBFxBidb2bsxTOXFK+PJ8ZAG7cQfSXlpeD3HxjIS3UWSwLII53dd1KvvArUYETb8MVMsjxxrwbWLVJbjEqTHjGHxs6JrqfMptXoVBvGuxl0/k8OeTs7RpA80m33AjGphBdJAf0X7ndxVVbmysqsNSOWKcEcYPzjB006VBHMAiSnEHYrUrfJKJc0nFNBcqIw/9aSVYMdacleLqjFmE7fAQ7Tk6cix7JpuhSiZwDeGy0Bb3mCt4mm/MvpjU9ciUYWG6Zop1XkrB9lagAW614SvStPaIO14sOWurF7XVIq5YJu0hQWRuYyw0ul1Iww9dWjg8Xml0YXw/E0w1OEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gtHFr/grStUXkClmHGYgCnv5bG6qDCIw6LcgMAfQkww=;
 b=DdK0XeXPdenjyNQP1Uq7We68dVgQVyAiDgbns/kofqy/S0u9jSvBRKn7owLtev8buIlnN6b15bZtAUcz3EzvbGGKdAk0Lj7z+75YnVYE8bCvDnus42KuJsT7mGaq+aqlK/hc7gqsM4XHN616cGdjnJs2vmZx28LoyNPcn8kqLhBhr+N/R4prpf1grsuCLZESk8RHtr9jbXlxrgPHbTwhZrW5C/LRJi/TsKyojiEKNLFvIsxncIm0TF4xIqUFpajmy8ILBLnNArhfKrxftzy/rgdoQHZFxaaKxeQcdOippy7lgJEt01Qh/uOqR722S9NfEaNrJD/HH2q0XqAoePX0Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by SJ0PR11MB4816.namprd11.prod.outlook.com
 (2603:10b6:a03:2ad::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:14:35 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:14:35 +0000
Message-ID: <ca95ab3b-c945-4379-b603-133b822bc68e@intel.com>
Date: Tue, 1 Dec 2026 21:44:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 09/10] drm/xe: Expose tjmax_fan_control_enable device
 sysfs
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-10-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261130185050.36979-10-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0256.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::19) To LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|SJ0PR11MB4816:EE_
X-MS-Office365-Filtering-Correlation-Id: 976bd6df-b06b-4d38-d31c-08df4fc6310c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|6133799003|261009223027099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: uwGf4co124vcf1pJKuA3d+u9y6EB8hMmDfa/SpQGMjOqIQLkGIMWRgN5otI6xKlKx/KXz7omR60cSH0raSjJH+DtWThpxf9Ecvd5kxss98YBgTwRt/SjXsxU3i6d6O4JHVpUxPfS1tanbgiJ4dAQSruzdEKJpsNhIDj/wJXq/TlgrPaCq09Ig8bZ8wDebZFU2s9FhAYxdt0S1YLfOeAGKR3PuTaC9eUrF6a+EuDaI7rGdsC3w7bkvqGoeb63GT/cLLu3LN3xDA5g31eVmmjuice2Ts1aTq3jbz2QxyRQVXQxeo54Ot799RdNNIYlHsbG5HyHq4FFDm/VLqMuJ1qsHz6FpTqA5kWJMGOPwfjCV3iIlrvK2oaSRGwxu+sXcoJkMz09ZopfSXGpZ5tjtZeRb8xeRXg4raB1wEESuTY2BJzhFCu10OrTosLoghR1gV3Ak5pu51IeHZWCV5xDUfivEJDFcTrvwMEqmwCgY4TgQE1E6S1FZuG42VCQbATVHL1zfkTJ1h1N/72LwEvLXQKtdPTI59vL4wM9gR5ztKR3+fCrqjTz+FNDy2D4MMbCqJ0/GBfOmaB7UE+/sBPbUKelfzGHoxWWe0BH4kk+SmOxWT2nTjR0iKJ/E1KiwY69lpJ293/ucqmZHBsdk3TsAd3bolHOREWyJTLXxJ3lHrOeauQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b1FpT3M2NVZpbXFEdzIyME9Ub3VmM2ZIZlE4ZGtsa2NxU3VwY1RGM0JMeHJO?=
 =?utf-8?B?RzVQc2JhQmEwZnNLdGJuZE1pNDBOTUdrT1I5d1FKUDlUbm91TU96b3FzZy9w?=
 =?utf-8?B?NXdSamhRakdHQTFuN1VQUFF6bDBZNjlDVzVZQ2ZWdW1QVk9IOUx4UFNpckFi?=
 =?utf-8?B?ZUUxWDZTUG4xQTlWZW5lNmkzVk82N2xBWFRzdEtubmp1a0kxazF4WDRwa0E2?=
 =?utf-8?B?Q0N3VnZhL2FVRTllT25MSXJtS004cDE0NVZ6anhkOTFHRklKUkFVaHAzQjMr?=
 =?utf-8?B?WlEvUjdjUUVxdi9ZVnpTdTFYdEVoRS9PY3hrdmVteU9QQlRFSnlJTm1mVFZ1?=
 =?utf-8?B?QnlQcEozVExOWTlWQkRSWGI0NDhUc05UdkxUd1pDUDd5WlJhVGdEWDRnL2d5?=
 =?utf-8?B?aDlkY3FaVDY4MjlzNjZ6MTBuN251UEhzbTF5ZHZZaWtSenhCWGxQVlZXdity?=
 =?utf-8?B?OVI4NEtDQ1VYT2RZcGdqZTVhWmVxaHcrMjhmNlJCb3BmZTd5S1g4MmRxenYz?=
 =?utf-8?B?QnJER3luenowOEZpWGtRNVlwTmVEMW5ZTVQrNVFndXl6aWl4WnlzdXA4WC9y?=
 =?utf-8?B?Tm1PMnMxQUs0eEdDZGJNWUxscThpQThXM2dhaElNVkxGaVVoR3JPajluejND?=
 =?utf-8?B?cXQ2NVA0R2hOVlJDZHlacjVrRVh6U3kwTGp2YkJZRE1qNHFzVFREQ2JMV1dw?=
 =?utf-8?B?elZsSkM0Y0pqYTFGcGUyb2pKRENmd1ZtYWF6L1BZTlZZVWU2ME43bmtwUjho?=
 =?utf-8?B?WFQ5emE1ZHdBd2wzNFIwcU5QdGVNYVBLNEVmRDFkcHpyQkpqc2lZaEoyQWli?=
 =?utf-8?B?bWRnbElDWDdkMnV0c1RGUTNEUlNyTFlOdTJENEtBLzV2RmNUSlFxSkRieWpD?=
 =?utf-8?B?MjlHU21GYmFaYjJtM0JMcGVpSzRycnBmdEJRZDJsVWhGQXZ2UlJ4Y2VwdHQx?=
 =?utf-8?B?ZCtCaXFjQmNnaEsvaGJ2WlErQWhUSld3VU5NMW05akVxZUZJODA4UXcwM0pr?=
 =?utf-8?B?ZEhvczFpUjhvUjcyUS9yK1pMT3dxQURLdUYyRXdVU2ZKemVWT0NVWllpRXVu?=
 =?utf-8?B?REFOVTczaTk1dFI1MkJqYm1WQUc5NGpvSnNPa2xOZ0xBM3FsajRUVGNsakJT?=
 =?utf-8?B?V2VBNXk0Vlg3WmZIYjJoeHBTWE1DTjhkMUJtMDE3VG9qR0Vac3dseSs5U2Vm?=
 =?utf-8?B?NTBzeXhQUjVXR0wwZHdoT3JDem1jMEVZeUc0cUJ4NllCR01sbGJJV0M0dmJH?=
 =?utf-8?B?Tzk5S0JVcDhoTFArUEFKRE1mS1FvQ3RMNmtMQjEzeVFPVkdDOHJoSUwydDA4?=
 =?utf-8?B?b2tSRDBvUDJEYi8weHdTSVZJM29RRjRySWI5ajRFSjNKY2ZXVTI5ek1NdG16?=
 =?utf-8?B?RE5YQjltRG1uRVE4TnIyRStXdytrOUNEc2t1c2h5SllvZFFUZGUwakZMYnN5?=
 =?utf-8?B?eVp5NGRuNnV2b2hFeUhaNDRoNWZnczVZQW1mcmhhemUvWDhoUGV5SVVhczdB?=
 =?utf-8?B?MW1tZndsdjNqbHc4Qndaenk4cEkxMW16MkhEL0t6SHFlcFBqYTFIdS94YURW?=
 =?utf-8?B?U1dNeTBSWWlyNUNqZUdPd1lSUmNNZmlENzFneUpzYTQ3bUp3ZWZ0ZklQRjNK?=
 =?utf-8?B?LzNic1VjRTI1SFQxZFFqaU5qUGwxYkF2bjJrc0pPNHczbkJVWUxvYndVdXFt?=
 =?utf-8?B?MExTMExya0dJVnI1cGV4YXlESFBlb0c3Q2JrRjhSdjlIbDFaaE9EanZ5dmdu?=
 =?utf-8?B?REEvZXhBbENmVXhkRm5xc1Q3UkFEMzBSanZvWWR2aWpnWk9xTzdYcnllRmd3?=
 =?utf-8?B?RUttNFZRSm9vQ3ljTCtaNGpSdThONU1XNEk2N3JQeURoWUFsZy9JVk9oYVFn?=
 =?utf-8?B?YWJIWFlYVm14d0lpK284cGhrUHFKSkhxQmYwMGZiK2JMQVQ4THVKdzNtaW8v?=
 =?utf-8?B?Y09UUS9COTRZOHoxNUJzUUFYMUc3YWNlb1h5NUErdDZEb21yU1VqSTZXeFVD?=
 =?utf-8?B?YkFIbUQ3bmJvSEZoeDcvVGVrOGk1RGVCNFVlS210QlAyUXZ1REZlVVc3U0cy?=
 =?utf-8?B?cTBrY1ZNQ1Q5OFdOTXRrQVZvdG95TkhkckE5dFlvUWt4SkdlLzlvUmI3aFhh?=
 =?utf-8?B?clQ3RGZ1bVhHQTBicnBaRVBWZ1gwSzZGaHRMRDdQb09sRk5IUkpBYjFnTGU4?=
 =?utf-8?B?NUQyQ3d5N28zQ3djZFMyclFxYWw5N0llWjhqV3BSN3U0Q3M4Y1hoY1Q3cCtP?=
 =?utf-8?B?c0RDYkwvL0UvaXdyR1ZzRXRQQkdkZVIvazJjd2tKOUQycytvRGEyUkdrdm9i?=
 =?utf-8?B?R1Exb0VXN2dWeVVZRTQwVDJKWTEwMCs3d1pvK3VUb3JzWDd6WktSOWpFRTc2?=
 =?utf-8?Q?unPdocwp16+tkeSY=3D?=
X-Exchange-RoutingPolicyChecked: C+6OROqKkKDI1/Ok2DMobVzwctCeNY+ZEgiKkurKKAtngtGe2tDVHAhYwAUVxoeD+HqnjtR8qxMVYSuXdafwUAj4yhP77Nwy/+XX0fegDrEkkWgq7kCCuFDBls/9efWEyLU9ND6uquxzBueK/ztdGdwjSAmk17PRKAvArUUGO5eIk6KfhQJ8u87qKOfwapcRUG4jRNFXfgRnJeoMnO2ErPUPXz4zVI5D47Iqk84bpfsMTr7W/qusTC4tn56siXQiMslBP2ywDJwoNHjE1ZoTPDg+9GaTmPnVYi8/Qu55njITQ7jLOjihPej2OrM586MIvZRs5VGslGuMmGHuA9pbKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 976bd6df-b06b-4d38-d31c-08df4fc6310c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB155101.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:14:35.5906 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rLzYybv7WFQMLFm41Hz9pDj4RQq5/pEeygkP6nmRHLAlKJ3oGK2h1PliUUU29/sRX1Vuv541hbBFo4COaCOsAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4816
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


On 01-12-2026 00:20, Karthik Poosa wrote:
> Add a device attribute to read and configure firmware TjMax fan control,
> which forces maximum fan PWM as SoC temperature approaches TjMax or
> GDDR/VR temperature approaches its thermal maximum.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>
> v2:
>   - Use one wording for TjMax fan control in the commit message, ABI and
>     DOC comment. (Soham)
>   - Report only the enable bit. (Soham)
>   - Do not expose the attribute on SR-IOV VFs, where pcode access is
>     skipped. (sashiko)
>   - Drop the probe-time read used for visibility; the command may only
>     be supported after fan-control late binding. This also removes the
>     uninitialized value passed to xe_pcode_read(). (sashiko)
>
>   .../ABI/testing/sysfs-driver-intel-xe-gpu     | 20 ++++++
>   drivers/gpu/drm/xe/xe_device_sysfs.c          | 62 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_pcode_api.h             |  3 +
>   3 files changed, 85 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> index b563b7e8a9d9..85091d44df9b 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> @@ -21,6 +21,26 @@ Description:
>   		This sysfs file is present only on Crescent Island devices.
>   		It is readable by all users.
>   
> +What:		/sys/bus/pci/drivers/xe/.../tjmax_fan_control_enable
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		RW. Firmware TjMax fan control.
> +
> +		Write 1 to enable or 0 to disable firmware TjMax fan control,
> +		which forces maximum fan PWM as SoC temperature approaches
> +		TjMax or GDDR/VR temperature approaches its thermal maximum.
> +		Reads return 1 if enabled and 0 otherwise.
> +
> +		This mode is applied by firmware on top of the hwmon
> +		pwm[1-3]_enable selection; hwmon pwm[1-3] and
> +		pwm[1-3]_enable do not reflect the override.
> +
> +		This sysfs file is present only on devices with fan control
> +		support, except SR-IOV VFs. Accesses fail with the firmware
> +		error if the command is not supported.
> +
>   What:		/sys/bus/pci/drivers/xe/.../tile<N>/memory/max_freq
>   Date:		October 2026
>   KernelVersion:	7.5
> diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
> index 9b734aeefd33..87ee91f51977 100644
> --- a/drivers/gpu/drm/xe/xe_device_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
> @@ -35,6 +35,11 @@
>    * lb_voltage_regulator_version - Voltage regulator version provisioned by late
>    * binding. Exposed only if supported by the device.
>    *
> + * tjmax_fan_control_enable - Report/change firmware TjMax fan control, which
> + * forces maximum fan PWM as SoC temperature approaches TjMax or GDDR/VR
> + * temperature approaches its thermal maximum. Exposed on devices with fan
> + * control support, except SR-IOV VFs.
> + *
>    * shrinker_non_purgeable_seeks - Report/change the cost, relative to
>    * purgeable buffer objects, of recreating non-purgeable buffer objects
>    * reclaimed by the shrinker. Higher values reduce reclaim pressure on
> @@ -209,6 +214,57 @@ static const struct attribute_group late_bind_attr_group = {
>   	.is_visible = late_bind_attr_is_visible,
>   };
>   
> +static ssize_t
> +tjmax_fan_control_enable_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val = 0;
> +	int ret;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
> +			    &val, NULL);
> +	drm_dbg(&xe->drm, "pcode READ_TJMAX_FAN_CONTROL_MODE: val %#x, ret %d\n",
> +		ret ? 0 : val, ret);
> +
> +	return ret ?: sysfs_emit(buf, "%u\n", !!(val & TJMAX_FAN_CONTROL_ENABLE));
> +}
> +
> +static ssize_t
> +tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr,
> +			       const char *buf, size_t count)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val;
> +	int ret;
> +
> +	ret = kstrtou32(buf, 0, &val);
> +	if (ret)
> +		return ret;
> +	if (val > 1)
> +		return -EINVAL;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_write(xe_device_get_root_tile(xe),
> +			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
> +			     val);
Is the TjMax fan control mode retained by firmware across D3cold and 
reset? If not, should the setting be cached and restored on resume,
as is done for the user fan table?

Regards,
Soham
> +	drm_dbg(&xe->drm, "pcode WRITE_TJMAX_FAN_CONTROL_MODE: val %u, ret %d\n", val, ret);
> +
> +	return ret ?: count;
> +}
> +static DEVICE_ATTR_RW(tjmax_fan_control_enable);
> +
> +static struct attribute *fan_control_attrs[] = {
> +	&dev_attr_tjmax_fan_control_enable.attr,
> +	NULL
> +};
> +
> +/* Not probed: the command may only be supported after fan-control late binding. */
> +static const struct attribute_group fan_control_attr_group = {
> +	.attrs = fan_control_attrs,
> +};
> +
>   /**
>    * DOC: PCIe Gen5 Limitations
>    *
> @@ -463,5 +519,11 @@ int xe_device_sysfs_init(struct xe_device *xe)
>   			return ret;
>   	}
>   
> +	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe)) {
> +		ret = devm_device_add_group(dev, &fan_control_attr_group);
> +		if (ret)
> +			return ret;
> +	}
> +
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index bf321ed19251..a217256f9e9d 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -95,6 +95,9 @@
>   #define     FSC_READ_FAN_TABLE			0x7
>   #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
>   #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
> +#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> +#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
> +#define       TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
>   
>   #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
>   /* PCODE_SCRATCH0 */
