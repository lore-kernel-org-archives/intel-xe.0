Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37138606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 05:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mg7R65i/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F01F710E0A5;
	Tue,  1 Dec 2026 05:13:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6BC510E0A5
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 05:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796102004; x=1827638004;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=KVD+aqBU+DpW9q9v2sPHIm9uYbkKTvc/F53BBB15nlw=;
 b=Mg7R65i/1XycFevLU5A1T66AY1+VJ/bwo4ayzK5c+gsbnu93BbhUYs5+
 5c8MMHq3bkoXGShkyVXJJfg+TADteqmAT9ISepr3mk0xwQNVRidtwfQGx
 kM2UZhtQIpBbCpxoibWtcVtMdGFvwl48QPVuzCD9Jmt9yHKffpBeyQ849
 89p3BB5xExRLEPdatsZwIgBdklbkk9waNCx08b93JlLhLXYZgpetSgMIn
 KZC1CXFwumEtvuFNIRZES7FPOoQWwki0cEcGF54Y4G//IOqiAfJQ/gPgS
 zNhZlBWBHHIhSLLIFRh/3+aK7G0JXgkYE8Zx1PJ48SFg4D5Mp5lbco6Ed Q==;
X-CSE-ConnectionGUID: G1VgZHDCTjG5eT1IGthEkg==
X-CSE-MsgGUID: f5Z+tWE3Qbu9d669bgIMsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5026726"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5026726"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 21:13:24 -0800
X-CSE-ConnectionGUID: Wox83eplSbK+/U70mpFtFg==
X-CSE-MsgGUID: mIeh3EZzTdWqsH5GuKMg9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13445634"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 21:13:24 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 21:13:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 21:13:22 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 21:13:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wljZwRbj78TQ3AmBnWDak/qAvJ4m4JrYzTIUKAV54kYsC/4vy3iOF1VkqQd9GjSDxkuZw1WBUlS7OowvUeYg5ZXvQOP85FQUzixdPDtmbwt0Nxw54fSqff7dcUNbJz8RWov/VdH7YKnzDtPgucUBSkcd20lfZDPIWBYUl3ATEe0EHK/DE0guhJrMojJe8ZI5iNDhxoHFYSdF1/C+gJyKTxKR2esolsO6rGAEeGEf+DilUov2YdtUnrpRtuOHxonL7mlCC4QnCbZ0P2stoBcQibhSfH18XQ31lmAfIJ3ErTfW64OqQtzhUCsm3fyfdOrkm5Wt83jlRsqS9/093TWGmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KVD+aqBU+DpW9q9v2sPHIm9uYbkKTvc/F53BBB15nlw=;
 b=abV9HkN/yZKJ5RCQAxXs79VyW3Xe8SJHVPnXyk6gc7UnyBjquzaOSQZQ9iYyc2COnnTlNjtr/1KdawcnQ2MWayx3qENYxOeJzjBleIEUsy3IMTMDc/zIvLMUlCCeHPomKQxSZNKWAwOiD6QjLB3ewbL5L3APILlE7Vd4mMoqxTXW5WJ7PoEeELfznxTi1GtKLCdcV81x5yqbImoDUTlqXUGoenULpf2qvSI3vgf9xJv5VMesFIskcYWp64xJnNtBg7EVX9JcZi7iPQlitS+Yz1ZbKvd2HBkjcHHYGjoUaoNSa8feJ8ICAKntaOtfynEITXBQYENRSU7pxr4BW6V3aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CHAPR11MB9631.namprd11.prod.outlook.com
 (2603:10b6:610:2fe::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:13:15 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 05:13:15 +0000
Message-ID: <f8699c9e-4c3c-409c-a97c-e46757d33807@intel.com>
Date: Tue, 1 Dec 2026 10:43:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/10] drm/xe/hwmon: Restore fan user tables after
 resume
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>, <sk.anirban@intel.com>,
 <mallesh.koujalagi@intel.com>, <soham.purkait@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-8-karthik.poosa@intel.com>
 <b589c608-d29d-47f7-8523-554643a6a4a5@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <b589c608-d29d-47f7-8523-554643a6a4a5@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0102.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d4::6) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CHAPR11MB9631:EE_
X-MS-Office365-Filtering-Correlation-Id: 57d45ee8-e90f-416d-101e-08df4f69cdd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261028144727099003|261026121527099003|261022113327099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: FbxMVOS08amGMc+YJa7FnsjtAy/siHKV3LiOW4I99FCns/wBHw+haZJ9cc+dnhmJnKETsFac3y0Pz4uoSY2Ndi1rCoCPNc+vN6Jda2QsOeBEhKfWQ/e64VoZrJzVDTLOpbusIYV/lA/6rb27ZAqXSLAxW/F5U8lhni5U8hfDlS7ycu2nbY6AxV89RR6dwRgLsJeE7Z0706ya/eAS18HEo0lyfTU2wu5qR0twGCqQ1CKeuJ9y0FLgY/g3lH0Bw+jOfv+PHhM7AoajnoYat2uivaAKl2OjYnZaJspGVdZD+ylMFNy2KIiBVVrlC64WcHZYwzolh9++dgIz/EndvXutvJYykhXyqVWgFWIpW3MFHNKMIyO1xeBFM2l6MGjqLQuavXmweB+R2PPYAzy3k+Vu5ijhb5YRUocui+nTTV7JJFJGnkeL3doMbrVKq2QW6UI1SofuPVsO5m+Jr+vDCuvFr6M3ILQngbI+w6arvyMcEGv4WMrZpjRdT+iaI0OhLP7zQ8EwJGmq23b++OIslEtBzbb6rPccECimwTNSSO7icZHGZQQVbF5/ylugkrGq5Zgn2ioL9ugVyVki1sGEis1NQL0MgfwlYZzflKj2sLqvT55u7KMtc314MAeSplJ6rrtf5sRi9ZMt7dRdcEMtOGnzLLefxwJ4KIMGsn63dN+kuxQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dmlFQW5NSE5SRjl3YUdFQXBMUzVrUmkrOHpEVXZad2tVOU1MQm1zN3ZkZkND?=
 =?utf-8?B?cVJBZlUzVEtFYlpZcVFBRkJZL1BiaS9BWHI5UWRMQ09Vc2NwRDJWMjFqeUlm?=
 =?utf-8?B?QWRLUjRNRkFBYWtiajBvUDNqYk5CeEhVMHJlOW1ZajgwWmhMWTA1ZmJoUWZC?=
 =?utf-8?B?RjM2b0NTSUVvQzZERVZDZDdQUjduamErWStldlRPbGlZYmIrVC9rK3lvcmRO?=
 =?utf-8?B?eUcxYlBHcG4yYmpLZ2puTXJDSkJuOTBlQmd2aVV0QWN0end5bWdUMDVSMEJD?=
 =?utf-8?B?L0R1b3Q3eStkRDFWREZJajBXUDZUR24weGs4QUlQNUxHSk9VL1JFUlBkUit4?=
 =?utf-8?B?MFRaUEthV1NLcTFOYjBWRjFveVVCMWFaa0lJTysrZjB6SGZCemxhVzBDd1hP?=
 =?utf-8?B?b21aS1lMWnhoU2J1d253NVU2aGlzLy9FY1ZyaDkwZWJLU1NVNVBtbGVVYkFM?=
 =?utf-8?B?cHVxRXhaZTBGdVpwNzZYN1dzbExkNzNNUUZiaDhaRVdWNTRUdmZxdEJGUkgv?=
 =?utf-8?B?d2RUdy9kb1U3YldvUDNkaGZTNGVSeXRHQ0lpMFpzeklEVGoybXJEcWMzSmVJ?=
 =?utf-8?B?Z050bVgrNWM5WWFHcnY0SjBnS3c0elpSa3BaeDlON1JYVUtMM0VMYXdCR1J5?=
 =?utf-8?B?RXNLQWRUV0dna1lkRzdUSzFPZ0tTNDhkdmtGYmI4VlIrYlpHdlVQbW9BckR6?=
 =?utf-8?B?M3hUaUlPWnZNNGJ5dm9UNzBqM0NScTB6bFRlTVBkWm1WZCt5aXFrTEhmcDlS?=
 =?utf-8?B?YWtDMUlMMmRqVGJ6L3I0UDRiaFVWNitjaURBOVlnT28xZ1V2UEduSVVGVHQ2?=
 =?utf-8?B?VXdJNlppcm1BS0ZyUkV3YnQyTnhROUgwQUJFaE1hOHI3alp3U2FleWtEbjJ4?=
 =?utf-8?B?aTVTUDU2dFJ1UmxqWTZvOEt4L3l5d29TbHhtVlBEVXhqMCtOQ1AvV0JrTFdw?=
 =?utf-8?B?NHhaQmlUN3hocEI1Yk9pZjFWMW5ReVlKd2NRdWZEc1RqTU9xWWJtYjhNR3h6?=
 =?utf-8?B?SWRJOGY5REhuRy9nVUhiTUF0eXVXSXVnR0wzSmlOY1dHWm9hMzBrMTIzZ0NS?=
 =?utf-8?B?YSsyVnBYUmVtSE9wZVd3dlhQMElNOUp6cWI5QVkyMXcydVIzanM1N1IwaXVl?=
 =?utf-8?B?d3V6WGdNRjdXL3NDS2JyZUFpb1JDRWh5VjBtVUU0Y3ptd2xka2IvNkhoME1w?=
 =?utf-8?B?aUprVVQ1by9GY21Ra1lhaXM0OWgvUTlTamxBcndzdWRsVDNQUHhzMEZZYXdH?=
 =?utf-8?B?aExQREJlbEsyc3FWUDUxdTdNVC8xbWZSZkNEaTJTWHZIVWRNaFF1K2RUdWt4?=
 =?utf-8?B?M1JLK0x3dEZtOFB2czk1ZFVMUkhMYzl5b3hqWjJ1S01zRDk4TVdSSVZtbjVB?=
 =?utf-8?B?Q3g4dWgwZ1NpaVVLSlE0WDFpRmJtWUVjYk9SOEVMMkhxRFhOVFBRZkVCWkJR?=
 =?utf-8?B?Ylg3YWQxVGpELzBvNi9weEJ0WHkrYVUvN2hBUnVva3YwZUh3WjRrUU9QZjdk?=
 =?utf-8?B?eWhGR1NONlhlU2N1TndKMko2MEg1QXpWNGs2c2pNeTVVMGZBcnJHRXFQL1Ra?=
 =?utf-8?B?cHBKR25DbFRpckR3dEQzTG41eHJVSEZ1azdPR200alhBVVJtaTBBQm52MU1S?=
 =?utf-8?B?N0VhVU1iWUhmTUtDaisrRndYM0lnVUhEK1J0cmxvd0NzT1ZURmM4UlZEK0xE?=
 =?utf-8?B?Z0s4bHd3Y0YrazhTUXBDN1kyNGlXMTZwdWlhMXJzTExtYTJsSkNENnptVmx5?=
 =?utf-8?B?azNObC9rUDRkUXMyMzhiL2VqdGozYmc3bDZZcnFwbWxjMGMxSjltMXQrcm9Y?=
 =?utf-8?B?SEJUak5relF1SEJmYmpHeXZaSndGSjJpcnBWWGwyWXdmUXBtcFM1MHkwakll?=
 =?utf-8?B?dy9NMm9PMlpPU2tsOW1YekovaUp0bXFTeElMSlZsaTR2WklBdmUzUXFrSjIy?=
 =?utf-8?B?alh3aGExcXQ1L21PTG9IdUg0bEhjUHAxYVdSRVNLZEtRVlg0RnRSQ1hoelRm?=
 =?utf-8?B?Zk4rYWV0dldNdEZQMU1rTlZlMlJOd3JDVy9hei9SdmR5ZmoxYnJ6WCtjcnhJ?=
 =?utf-8?B?TTdpVlM5U1Vsa3NUM3dBVzdaMWhDWCtPUEFnRFM0bW53ajlpMkpZOXRhNlJW?=
 =?utf-8?B?ZzVXYUwxWTZsVml6cU5ramdZaFVrWjR5NDRvQzN1cG9uZGkzUHhkU2VseExn?=
 =?utf-8?B?R3diYU1TRUNUN3pHUjBuSlcwT3pZMHhKZmRvSXdpWVlFSlpFcnRWRmZHUkJN?=
 =?utf-8?B?L2ozZVNSRnNqRjRhQkt0aVdoRHY3SWpFZDdJZUo5SnZOTlZEdVlCeFlxREY5?=
 =?utf-8?B?ZHl5OUhRMFUyeGM1S1NHWldONW5qYmxUdTlFZFptWDBrYWduL0t2Zz09?=
X-Exchange-RoutingPolicyChecked: aGsmi/cB3y51Hl8rj4wql5LUBTinRDa5lMdpGKzJXHYaIpLZyVZ/ffqf86vVm4/K+TBtACXNyVAHWIlFqv5YFKYykejJY54RJGy3aYIIOXiEh7jFQFVLbn3Nt7mhqjh1XtfQgfze9vVqheNVEfrECqdMzftGTk9efwjkeSWuJ/Qf8+q5NCLiv1/6Znw01UZxLYHay447Ay18hgEpdf7aU6IRHf9GC9JDRsjYJ9ghKlMiuuzeX1IhpWnFA4iGJcKylkrsv4Wma86jTYHcJTCEQyxSCynXslonNrm2xk5mPC0YxrZcFu87VKYgX7cfuQvPtynuA0YpaTcdaXNFvQJQ2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57d45ee8-e90f-416d-101e-08df4f69cdd6
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:13:15.6453 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A5WzL6hnv9jbh9f6tSi5uqzvhEltPnTz5hH0B0c1GbeMpcjcgAWrJcHw66nEpwcMxIWydpw5EiFf2/LBoz8xig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9631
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


On 01-12-2026 10:25, Nilawar, Badal wrote:
>
> On 01-12-2026 00:20, Karthik Poosa wrote:
>> Preserve active manual and full-speed fan tables across system suspend,
>> runtime D3cold, and FLR.
>>
>> On resume, restore the cached table without waiting for the late-bound
>> fan-control firmware, which reloads asynchronously. Waiting for it from
>> the resume path can deadlock against the resume of the MEI device that
>> loads it. If restoration fails, fall back to stock fan control.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>
>> v2: Use xe_pcode_read() instead of xe_pcode_read_timeout().
>>
>> v3:
>>   - Use u32 for the point index. (Soham)
>>   - Say "user table point" in suspend warnings. (Soham)
>>   - Sort the xe_hwmon.h include. (Soham)
>>   - Call the system PM hooks from xe_device_suspend() and
>>     xe_device_resume() after the upstream refactor, so FLR also
>>     restores the table.
>>   - Check d3cold.allowed only for runtime PM; system suspend always
>>     loses the table.
>>   - Pass hwmon to IS_FAN_ENABLED().
>>
>> v4:
>>   - Avoid fan-table reads during suspend.
>>   - Fall back to the stock fan table on user-table restore failure.
>>
>> v5:
>>   - Do not flush the late-binding work from xe_late_bind_pm_resume();
>>     it can deadlock against the MEI device resume. (sashiko)
>>   - Drop the duplicate stock fallback in xe_hwmon_resume(). (sashiko)
>>
>>   drivers/gpu/drm/xe/xe_device.c |   3 +
>>   drivers/gpu/drm/xe/xe_hwmon.c  | 101 +++++++++++++++++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_hwmon.h  |   4 ++
>>   drivers/gpu/drm/xe/xe_pm.c     |  11 +++-
>>   4 files changed, 116 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_device.c 
>> b/drivers/gpu/drm/xe/xe_device.c
>> index fccb0eff54ee..066949bee1ac 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
>> @@ -1428,6 +1428,8 @@ int xe_device_suspend(struct xe_device *xe, 
>> bool hibernate, bool flr)
>>         xe_late_bind_pm_suspend(&xe->late_bind);
>>   +    xe_hwmon_suspend(xe, false);
>> +
>>       for_each_gt(gt, xe, id)
>>           xe_gt_suspend_prepare(gt);
>>   @@ -1558,6 +1560,7 @@ int xe_device_resume(struct xe_device *xe, 
>> bool flr)
>>       xe_pxp_pm_resume(xe->pxp);
>>         xe_late_bind_pm_resume(&xe->late_bind);
>> +    xe_hwmon_resume(xe, false);
>>         return 0;
>>   }
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c 
>> b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 857c9d293f09..ea342f12a756 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -217,6 +217,8 @@ struct xe_hwmon_fan_info {
>>       u32 max_rps;
>>       /** @pwm_enable_mode: current xe_fan_pwm_enable_mode */
>>       u8 pwm_enable_mode;
>> +    /** @restore_user_table: restore user fan table on next resume */
>> +    bool restore_user_table;
>>   };
>>     /**
>> @@ -2920,4 +2922,103 @@ void xe_hwmon_unregister(struct xe_device *xe)
>>       hwmon_device_unregister(xe->hwmon->hwmon_dev);
>>       xe->hwmon = NULL;
>>   }
>> +
>> +/**
>> + * xe_hwmon_suspend - Save hwmon state before suspend
>> + * @xe: xe device instance
>> + * @runtime: true for runtime suspend, false for system suspend or 
>> FLR prepare
>> + *
>> + * Save any hwmon runtime state that must survive PM suspend 
>> transitions.
>> + */
>> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>> +{
>> +    struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
>> +    int fan;
>> +
>> +    if (!hwmon || !xe->info.has_fan_control)
>> +        return;
>> +
>> +    /* Runtime suspend keeps the fan tables unless the device enters 
>> d3cold. */
>> +    if (runtime && !xe->d3cold.allowed) {
>> +        xe_dbg(xe, "d3cold not allowed, skipping fan user-table 
>> snapshot\n");
>> +        return;
>> +    }
>> +
>> +    mutex_lock(&hwmon->hwmon_lock);
> Perhaps use guard(mutex)(&hwmon->hwmon_lock) here instead of explicit 
> lock/unlock.
okay
>> +
>> +    for (fan = 0; fan < FAN_MAX; fan++) {
>> +        struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +        u32 point_count = fi->fan_table[USER_FAN_TABLE].point_count;
>> +
>> +        if (!IS_FAN_ENABLED(hwmon, fan))
>> +            continue;
>> +
>> +        fi->restore_user_table = false;
>> +        if (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
>> +            fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED)
>> +            continue;
>> +
>> +        if (point_count < MIN_FAN_CONTROL_POINTS ||
>> +            point_count > MAX_FAN_CONTROL_POINTS)
>> +            continue;
>> +        fi->restore_user_table = true;
>> +        xe_dbg(hwmon->xe,
>> +               "fan %d cached user table marked for restore, 
>> point_count=%u\n", fan,
>> +               point_count);
>> +    }
>> +
>> +    mutex_unlock(&hwmon->hwmon_lock);
>> +}
>> +
>> +/**
>> + * xe_hwmon_resume - Restore hwmon state after resume
>> + * @xe: xe device instance
>> + * @runtime: true for runtime resume, false for system resume or FLR 
>> done
>> + *
>> + * Restore any hwmon runtime state that was saved across suspend.
>> + */
>> +void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>> +{
>> +    struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
>> +    int fan;
>> +
>> +    if (!hwmon || !xe->info.has_fan_control)
>> +        return;
>> +
>> +    if (runtime && !xe->d3cold.allowed) {
>> +        xe_dbg(xe, "d3cold not allowed, skipping fan user-table 
>> restore\n");
>> +        return;
>> +    }
>> +
>> +    mutex_lock(&hwmon->hwmon_lock);
>> +
>> +    for (fan = 0; fan < FAN_MAX; fan++) {
>> +        struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +        int ret;
>> +
>> +        if (!IS_FAN_ENABLED(hwmon, fan))
>> +            continue;
>> +
>> +        if (!fi->restore_user_table) {
>> +            xe_dbg(xe, "fan %d user table restore not required\n", 
>> fan);
>> +            continue;
>> +        }
>> +
>> +        /* Re-program cached user-table settings for fans active 
>> before suspend. */
>> +        ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
>> +                               fi->pwm_enable_mode == 
>> XE_FAN_PWM_FULL_SPEED,
>> +                               USER_FAN_TABLE);
>> +        fi->restore_user_table = false;
>> +        if (ret) {
>> +            xe_warn(xe, "failed to restore fan %d user table after 
>> resume, ret=%d\n",
>> +                fan, ret);
>> +            continue;
>> +        }
>> +
>> +        xe_dbg(xe, "fan %d user table restored\n", fan);
>> +    }
>> +
>> +    mutex_unlock(&hwmon->hwmon_lock);
>> +}
>> +
>>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h 
>> b/drivers/gpu/drm/xe/xe_hwmon.h
>> index e67e0134f02a..50874b6b6527 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.h
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
>> @@ -13,9 +13,13 @@ struct xe_device;
>>   #if IS_REACHABLE(CONFIG_HWMON)
>>   int xe_hwmon_register(struct xe_device *xe);
>>   void xe_hwmon_unregister(struct xe_device *xe);
>> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
>> +void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>>   #else
>>   static inline int xe_hwmon_register(struct xe_device *xe) { return 
>> 0; };
>>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>> +static inline void xe_hwmon_suspend(struct xe_device *xe, bool 
>> runtime) {}
>> +static inline void xe_hwmon_resume(struct xe_device *xe, bool 
>> runtime) {}
>>   #endif
>>     #endif /* _XE_HWMON_H_ */
>> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
>> index f73f68bd449b..4d4b398cbeda 100644
>> --- a/drivers/gpu/drm/xe/xe_pm.c
>> +++ b/drivers/gpu/drm/xe/xe_pm.c
>> @@ -20,6 +20,7 @@
>>   #include "xe_ggtt.h"
>>   #include "xe_gt.h"
>>   #include "xe_gt_idle.h"
>> +#include "xe_hwmon.h"
>>   #include "xe_i2c.h"
>>   #include "xe_irq.h"
>>   #include "xe_late_bind_fw.h"
>> @@ -567,6 +568,8 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>>       if (err)
>>           goto out;
>>   +    xe_hwmon_suspend(xe, true);
>> +
>>       /*
>>        * Applying lock for entire list op as xe_ttm_bo_destroy and 
>> xe_bo_move_notify
>>        * also checks and deletes bo entry from user fault list.
>> @@ -683,12 +686,14 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>>         xe_pxp_pm_resume(xe->pxp);
>>   -    if (IS_VF_CCS_READY(xe))
>> -        xe_sriov_vf_ccs_register_context(xe);
>> -
>>       if (xe->d3cold.allowed)
>>           xe_late_bind_pm_resume(&xe->late_bind);
>>   +    xe_hwmon_resume(xe, true);
>
> Could fan-control late binding override the user provided fan tables? 
> If so, we should disable late binding once the user tables are active.
>
> Thanks,
> Badal
Late binding only updates the stock tables, user tables are unaffected.
>
>> +
>> +    if (IS_VF_CCS_READY(xe))
>> +        xe_sriov_vf_ccs_register_context(xe);
>> +
>>   out:
>>       xe_rpm_lockmap_release(xe);
>>       xe_pm_write_callback_task(xe, NULL);
