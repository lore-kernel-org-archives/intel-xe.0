Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE6B606A699
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 13:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MQu9owxL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B105B10E659;
	Fri, 18 Dec 2026 13:06:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAE7510E659
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 13:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797599209; x=1829135209;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=YuMjgS47CW5ls8yGGrz8ti3QHepSrcWBZwOzizR4+KM=;
 b=MQu9owxL72bB6aJO8zLpcW6s/K2Uk7RXi0GNdSejsNyg54Ptqt3buYvv
 D//flg+DIXD2nUR1dX8lJxvgRawKzUavGAJabbV3LlwDfh40AB0PBQPVd
 N4FkaadFS3MANuoSPtNCXNK0SUWTAL2j6e3ifRAjAKgQoBqOaNPZ+3UVo
 EkcBPqeWqC0Zro2VfZvvvKkFKcXaVqkksof2VGobd+maBiAgxb7ALlEG5
 LZuXkjnldSUBid2LsszMzsUL014rscbjJmNz3B5+O3mk3eQnij0P/rgIZ
 dYWbR5lSd0uDq7Mfg12e/Kb0sYmO6BhuKIAjziTJas7wztPd1eIOEtHNA Q==;
X-CSE-ConnectionGUID: 9x2oJtWQSMy3BiLEetfEOA==
X-CSE-MsgGUID: lqec7A7jQmSG+wWgDlQu/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6675870"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6675870"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:06:49 -0800
X-CSE-ConnectionGUID: wPujr0YAS9yaHc4XA7WNGg==
X-CSE-MsgGUID: DJWjBHdwS6WcZsSQvwxb0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17736470"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:06:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:06:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 05:06:47 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:06:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DPkrSNv4y/Uj6NmIHU5EI6U4dqsd7v8fKEs7jtYz8Ly8uS65VA6ZhCRzk+ZwyCVOqUEx11kJTip/k1ao6iepOJ0cyHMXvdTrLpjvfzhJoea5fZUS/Zo8U5/Cw/s8qeQZK9DoC9lWfFZvQNehEaIZ16iNoSPKJSqSTcKH8fxuhdtlgfUceVeXIOOlRFeQxM4BTScB+FjA41OYjV925ZfKRAw4YBKjZGq1QOO9Olw1mKkzS1Zp17u7DABb3PtKNBjVS9/Yh+7MCGDpKu9gSAigU3pL4OcbG71eCwqu7J2OE5NekDKk+Bbcwoly1PLGFRsMRkw/8GdjAKcZQVlTA+/uqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YuMjgS47CW5ls8yGGrz8ti3QHepSrcWBZwOzizR4+KM=;
 b=estsmkSvU8lmWhLc3Hqhjm7dw7ecTUehXhc50YqfnGYaijcZ9ZBXMHjOIo3v4lYpKmqhT71iTj7HR78z9Vfvy2x17P2Sr+EuMZn28wPWlkDy7how3rkW2MV6dvulgA9KIDleiT7a5DLpCD33VU0oruG4dKBvh4KEqs3e9PkLqjlwW+wJWHx4h2NVwyHkBgb6BNNiu4lIHrAOb0ekKI3U68Uz2J/NfXiOpclOx1rJ7r8M/QUlH1HleeFxSomhOiCLowAlqc0BB9I5VmVTegLpMxnzMdoKoooUiH6O5vH9uyE6IwbkaFVHtdLjcjvtn3dQ/ag+RoP6ryZu/y7T0zN5vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by FT1PR11MB268872.namprd11.prod.outlook.com (2603:10b6:170:3c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 13:06:28 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:06:27 +0000
Date: Fri, 18 Dec 2026 14:06:22 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 4/9] drm/xe/vf: Query and reserve bad LMEM pages at init
Message-ID: <20261218130622.drydskkmuqixcm7i@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-5-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL2P290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::7)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|FT1PR11MB268872:EE_
X-MS-Office365-Filtering-Correlation-Id: d02f5109-bfab-48fd-f54a-08df5d07b9f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261022113327099003|261022105027099003|261009221227099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: CfYG2djSFDlEU5RXGo/y6EOe5DmQfsrHOa5NkYAzGpH/Hr3I31F/yyyJFR6moHpXl011UEOj82B/0/vIFJN7v+6y4P60ftEAsWLZ1WCLOoT5ao1uUfoeNS9QuimrGMNz3+e8eAArHhuDMGS4UzILrcbFeO6i11+zzVPIhVJLF4ZZKZI3kiqmaV+7FVvevY3a69tGXyRX+tVJMg7cbgT/Sb5TwSEI12oxG7vQTU3KpsAV6k+RDcSDhdIXz0Vrr52ua1a+SE+GmZcbHlKrle9ik/STMPJwvNEP7Ie+oORTMB2hFVocrHEOoHbadHjhbNG9IjzgM6/PUBZ8qU1l4pnKvylh+QYtF9XEu/YE+uVTCAEK69HM95mH946DArv5FFdHALSylyfJ0doKg5dBx5w5fNMe//H6K5SY0HKATr+u+ZImFCvenhklTA/M1R746s/FluBZGx8W4m/FzguUsFm+F05HF+LhBqLN2P7w1WHTV3kcHkoS7+ccT5Ft0lVknBopt8C3rA98sS892rZ5Nq//wX8YBBfD+8/DnRyH0QiLQKNIkHFxbxR1UFcmiS/GEYgy+K4LG6IiSt69s9hGYUW0L/NilzJiggiuqaBnF/ZvisxUppTD9+WeB8sUAuiPE54rQkRlf3GjSYhmwTFMRl//du7MpQFcBoGMUspAL/8CDBE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022113327099003)(261022105027099003)(261009221227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkZ2T0tnR0ZUQ0d3OTMybDlXOThNbk93U3RCU090NStia2NIa2RHMWs2ZEVQ?=
 =?utf-8?B?Nit4QjRRbU9ROFBEZWNlTXpvbnNZeWdwUW1yOXhqMGdiWUcvWlk1TEZLNmNC?=
 =?utf-8?B?M3BjQmZUT1NMWnkvMVNYbWlwWnhzdmpMcUU4T3g3Z1dpaUl1ZjhSeTRlUnZE?=
 =?utf-8?B?elE0bkZiQzI2SlAxYmc5eHFOc210ZktWRXpTWjZOays2ckl1UmVuOTFIdFRJ?=
 =?utf-8?B?ZU0yaWgxeHR6a3lSeWttbGM0TTZZU0ZIZzFQUVhBLzE0YWt1K1l2TFZUWmJK?=
 =?utf-8?B?Sy92dEk0MU1QTXFvWE55VnY4dS82QmZpaENpbjFhdHhpalhITWFtc2p1RjZ3?=
 =?utf-8?B?Z09iUlQxeDFPcHRqai9JaE05dG9TYXhEYlZzRUdRUzNkSUlhVkJvNUpNa3pp?=
 =?utf-8?B?RzV5anV5eWdrN1E0Y0Yvc1JuSVFtZ2dDTGJNYUcvMWgycFQ5ZWhLdk40b01u?=
 =?utf-8?B?eG9xS3lVS3FYeUVUdERGRCtUUjFyL3JIVnNyWm5qQlN3VE5ZMWdYNFVBc3l3?=
 =?utf-8?B?eHB1aGxTcnlQMW9keThPa3k4S2N5SjgxQlhDUkNESCsrdVJ4SjhWbTNsdk41?=
 =?utf-8?B?eDUyVXhrZzl6Sy9vdGVzNGQzRTFURDlFbWtScE5hUVozdTJPRm5ucHRPaXhv?=
 =?utf-8?B?TGNSaFM1K3ZKRUFNU3BTR3d5RWpVcjhtMkNXT0FyWW9ENGM5L3RMekJlT1BM?=
 =?utf-8?B?TS84SlhmK2hUbytqY0FUVnFHbTlQaTByUWFrMkZxUkRrTHNLS212ekFYRXVy?=
 =?utf-8?B?UVFiMlFIdGpBYkdSbWtONzQ3ZU1PQmZ3UlhxeWZKMmRxUmhtZmt0WkN0QUx5?=
 =?utf-8?B?eHg4VlI0endYcSs4bnNrU0JrME00bTZ5ZklOTkJHZjlqL1BCOGVNVTVlRWk4?=
 =?utf-8?B?M2lBdXRJY1BzZmEveVRITk42ZmVsRU1XUFhWaFdndUN1WDRrSUJTNThEZDd6?=
 =?utf-8?B?VGRpWUVDd3FlZEpoUHpVR0lZYUJTbmVxOWZCR3I4aEUzUGhuMmJOV3dZWDBu?=
 =?utf-8?B?a0pvb0ZsQzdsQi8ybUpNRWR0N2FnZmFnMVo0SXJWa0hoaUFyTisrYkM4UUg5?=
 =?utf-8?B?aXJsY1VoQ083d3NaOGN6SUJha0pvVTZyUmxqeXNXa0tSVzhLamxQNU5sUVZi?=
 =?utf-8?B?MTdDaUxIWkVPeVlySWVFdlFaN29aSmlBMGIvazRoOXhVVnRlK2xBKzREU2gx?=
 =?utf-8?B?TGVSK0VneGY5QjBMeTRtTEFjME9QZGE1MzJscEdHcS9DbTFZRFk4b2FEYTNi?=
 =?utf-8?B?MjdqalMzSGhJS2YyK2hDNEpOcHo1M3dwNEJNQWVwTU0xalBWZmxhS3pBeEpC?=
 =?utf-8?B?amhDaFMxeCtmck5CT1lZUFpzWkJPQUNLRWc5QWhiUjBzejI3eUZ6RWY5UXUx?=
 =?utf-8?B?R3BLblNqcTZwMzkzcXRlSDZraStKb21POUU2M2VJR3pwYm0yUFc2KzhlNmtr?=
 =?utf-8?B?dU9hVmZWRTZqSFVUY0dxcm5FcUFsTm5JOUVDaFRzcHZwS2hTZ09HNFdkcGtJ?=
 =?utf-8?B?Y3BvdkUvQldoMFl3VDZoZFpDNmRLb29XSXQ3UDZvTFBLTGx0Nit5Uis2WlpU?=
 =?utf-8?B?UzRRYm9sVk9QRXY2R2QwcjBSQmZJazlEbWMyZU1FVGdvOXI3RHQ5UmE3MnNs?=
 =?utf-8?B?ak9CQklvMGl3b2xYREN0Sk9uWEw2MEQ3eHRvV2dLa1plbUYvUkREVThwZ0Ra?=
 =?utf-8?B?d1FlZklyTHBxbG00alA1Y3Z6Vk80QmtKcTRVOE1EY0hTTWZCT2NubmsxRk1S?=
 =?utf-8?B?ZjA2UHZ5bW83YXFpV29lbEY0amFRRnZUaWZZMUJ4TXZ5R3RHZDhjL0NzYzcv?=
 =?utf-8?B?aFdQaVA1REx0dVphOCt5bGF0OWh4WS9JVU1ia2xBbTJtY1RPVS81SmVQemhS?=
 =?utf-8?B?d2RXZ0t4bUtZWldKL1owVHRpUGRVVDcwZGNjOHlaNW9KQmdKQVp5M055RkJJ?=
 =?utf-8?B?K0VRZXdGelBaUEVBekxHcEcwY3BIdGJxUjRpZFlUdkZKcjVKcjU1UUVyMmVk?=
 =?utf-8?B?MVBGbmtHRnRHbmM5bjFwbWYwa2hhcHlDM0pvcTFVajh0UXMyakNuSk5aajhM?=
 =?utf-8?B?S01IL0FMYTkxR1hXUnpYL2VPYWU3Z3FNSHV2TGNBS2h3bGhWbWZMNWRnWHBC?=
 =?utf-8?B?M1NRTEdGZHU4OWVPcTd4OG15OHUyRVpUOUpDSjhXVmk0dFYzdDhFMGk5TXlG?=
 =?utf-8?B?Q1IwQjlSdU9XYlBHOGVzVXFsNkxUMWlDL0ZKNmhKMldUVWJxRGxja3NtUzhP?=
 =?utf-8?B?Kyt0QWZYbnBMNnl1ZkxHV1pweTFMNWJwdkoxc1pEajYyNytpRjlURnBnS0Vs?=
 =?utf-8?B?eHRBQ2xHT3U0WjJPQWdaWXZqNGZkNjVOcHRHR3RTaFJ2TTIvaU1wTnl2M3BL?=
 =?utf-8?Q?pzmwL+/1rIKzlGiQ=3D?=
X-Exchange-RoutingPolicyChecked: kXfpNn9Wqjc6Vt4+B8mI1cJjmmLnfo/LXFVXpMAVofI85LX09nTtyBjZtHUjpPcZlZPhLDexVsXW4VTW04n7shZYioyubenYPCKC9K3xfvRdAKEmIa6Xr3MRcr0JEEqhxnohwjeHv4PMLmiedckYBUdxx+Is4dy2gz8BFVtM+TQp2nWxDVhbpot+opYlE6DG6KmSKHwwvcxBJzYtIoBdjKU7xud8EK6T+Bxym/njQuAi4JWFE5xI0Jf05kiKunRcIfDiWllqeE7r12DyLvjGN67upOhyMo+zWmzcw4z91xg2zOYDOxx+LQfVIndVSut/ipFPx2eG5OD2scAVLIiyJg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d02f5109-bfab-48fd-f54a-08df5d07b9f6
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:06:27.7476 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6RCpv4KoW09u/COW5z5uFtgxzJ49h566lUudiuyRQ9uqnrZ7WqnhGw7Myvzz4vbKWQRLAsBe2OrT8FzXnLk7tvbuy0t+kWws/+/ClWyo4PQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB268872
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:07 +0100]:
> Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
> from the PF and reserve them in the VRAM manager, so they are excluded
> from further allocations.
> 
> Retiring the bad pages is best effort. The query is only possible once
> the VF/PF relay is available, so a bad page may already be used by a
> pinned kernel BO and can't be reserved. A failure to query or reserve
> them does not prevent the VF from initializing.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Make vf_reserve_bad_page() take xe_tile instead of xe_gt (Piotr)
>     Protect against buggy PF (Piotr, Sashiko)
> ---
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 140 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  13 ++
>  drivers/gpu/drm/xe/xe_guc.c                   |   3 +
>  4 files changed, 157 insertions(+)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 3bfffdf5cbf6..b669cdb4c976 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  # graphics virtualization (SR-IOV) support
>  xe-y += \
>  	xe_gt_sriov_vf.o \
> +	xe_gt_sriov_vf_bad_pages.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> new file mode 100644
> index 000000000000..8af684caf2fa
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -0,0 +1,140 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_gt.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_guc_relay.h"
> +#include "xe_sriov.h"
> +#include "xe_sriov_vf.h"

The AI is telling me that this header is unnecessary—please check it.

> +#include "xe_tile_sriov_printk.h"
> +#include "xe_ttm_vram_mgr.h"
> +#include "xe_vram_types.h"
> +
> +/* Return: 0 on success, also if the page was already reserved, or a negative error code. */
> +static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
> +{
> +	struct xe_vram_region *vram = tile->mem.vram;
> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_tile_sriov_dbg_verbose(tile, "Reserving bad page %#x\n", pfn);
> +
> +	if (unlikely(offset >= vram->usable_size)) {
> +		xe_tile_sriov_notice(tile, "Bad page %#x is outside of LMEM\n", pfn);
> +		return -ERANGE;
> +	}
> +
> +	err = xe_ttm_vram_handle_addr_fault(tile_to_xe(tile),
> +					    vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE), true);
> +	if (!err || err == -EEXIST)
> +		return 0;
> +
> +	/*
> +	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
> +	 * bad pages on reinit, before any allocation
> +	 */
> +	xe_tile_sriov_notice(tile, "Failed to reserve bad page %#x (%pe)\n",
> +			     pfn, ERR_PTR(err));
> +	return err;
> +}
> +
> +/* Return: 0 on success or a negative error code on failure. */
> +static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
> +{
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	u64 max_pages = tile->mem.vram->usable_size >> XE_PTE_SHIFT;
> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
> +	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
> +	u32 limit = ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 count, remaining, num, i;
> +	u32 start = 0;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, limit);
> +
> +	/* this is part of the 1.1 PF/VF ABI */
> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
> +		return -ENOPKG;
> +
> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
> +
> +repeat:
> +	request[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
> +	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));
> +	if (unlikely(ret < 0))
> +		return ret;
> +
> +	if (unlikely(ret < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
> +		return -EPROTO;
> +
> +	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	count = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, response[0]);
> +	remaining = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, response[1]);
> +
> +	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u remaining=%u\n",
> +				count, start, remaining);
> +
> +	if (unlikely(count != num))
> +		return -EPROTO;
> +
> +	if (unlikely((u64)start + num + remaining > max_pages))
> +		return -EPROTO;
> +
> +	for (i = 0; i < num; i++)
> +		vf_reserve_bad_page(tile, pfns[i]);
> +
> +	if (remaining) {
> +		/* PF must make progress, otherwise we would loop forever */
> +		if (unlikely(!num))
> +			return -EPROTO;
> +		start += num;
> +		goto repeat;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad LMEM pages.
> + * @gt: the &xe_gt
> + *
> + * Query the PF for the bad pages of the VF's LMEM on the tile associated with
> + * the @gt and reserve them in the VRAM manager to prevent the VF from
> + * allocating them. This is best effort, any failure is only logged.
> + *
> + * This function is for VF use only.
> + */
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	if (!IS_DGFX(xe) || !xe_gt_is_main_type(gt))
> +		return;
> +
> +	err = vf_query_and_reserve_bad_pages(gt);
> +	if (err == -ENOPKG)
> +		xe_gt_sriov_dbg(gt, "Bad pages query not supported by negotiated VF/PF ABI\n");
> +	else if (unlikely(err))
> +		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
> +				ERR_PTR(err));
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> new file mode 100644
> index 000000000000..c62ab3e880ad
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +
> +struct xe_gt;
> +
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 0e7c78092339..f61b78802d28 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -25,6 +25,7 @@
>  #include "xe_gt.h"
>  #include "xe_gt_printk.h"
>  #include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
>  #include "xe_gt_throttle.h"
>  #include "xe_gt_sriov_pf_migration.h"
>  #include "xe_guc_ads.h"
> @@ -1356,6 +1357,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_guc *guc)
>  	if (ret)
>  		goto err_out;
>  
> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
> +
>  	return 0;
>  
>  err_out:

I'd like to highlight the migration issue again—sashiko noticed it too!

Additionally, there is an issue with configfs—theoretically, we can modify 
enable_vram_page_offline via configfs, but this is not handled correctly on VF—please note this.

Thanks
Piotr

> -- 
> 2.43.0
> 

-- 
