Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FE6606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 14:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LzeHOWXq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BC4410E9D0;
	Tue,  1 Dec 2026 14:03:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2510C10E9D0
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 14:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796133804; x=1827669804;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=C5tQnq1KBlOv/1KiQRjfGEDx7DKXlCGQ0g64f6tsRqE=;
 b=LzeHOWXqZG2yYxSUKe2koA4ZsHOB2fBXg5RFdRk48Xub06ftk0KANhND
 crNChwpwxsAr8ArHfrpJ5sTFOBBOIEw2YWlY8+poPId97/hzME9iRYtDS
 Q1bL4U0pBWSnQFwgFBOBKPIVYpwwUh3KDxUTdh6q9L18wI0RYQH016J2x
 VauRRvTrgSZo7prKa3Ej1dkE07r8q1Prj7KpgOY0i5OdWYmqA4CjSaYtB
 yJQajoXvFeereGXL6zZu4f+qVSisLAit3setOcWMqD2LTpKakBWI6swit
 9INhG6V2356o1Tr8dFa1i51ZAJmrrrAJIz5MxSPjJ2a37xHmQb1eDGGfY Q==;
X-CSE-ConnectionGUID: kPl9w0j9SbG77b9q90saew==
X-CSE-MsgGUID: OBUaRGJaQOOaCOJGNMkPvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5079290"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5079290"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:03:24 -0800
X-CSE-ConnectionGUID: +mrBG6jYT6OwYrOjU7XCfg==
X-CSE-MsgGUID: TVVXdGfLQcS/dR8aJ5vYNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13229047"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 06:03:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 06:03:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 06:03:23 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.34) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 06:03:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vDnkGTPNOfUXHymZXcfXqmkr+2/L7ClFWTv3P8WuyR5/wY25IKzOxYaWiD8n8s45KIvmEUgkHTxyYWKh57FD6Fnjtdw5V+VkXe+VbwXjFJDc0bOBKNZFAh8hMLjXFH4F1rjN5PNe4rBmj1asYjn4nEOgnhL3+9MrNPITNwixEcggfT99GNmezaF44Ig7lHoL2cOk3VxUO8KG88pLO7m4tXd+96DUJpLle2esUoBywHg9GI6PL+Fcxv7qMIppd1jZvOqldSHQ4wuy0ZBCNHiPAbqs7UhgoFywKyUZZA/Ywvu2m2Wo93Q3oiCNDcYItwCG9ROXKSJh3ZoQXSkw7u4B+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5tQnq1KBlOv/1KiQRjfGEDx7DKXlCGQ0g64f6tsRqE=;
 b=tEHz7BYhH80JkwOA3eX980FySgCGQ+WNbIu+SzcWJSB/IBL5U/bxaEKG1TdxsFBsrGkQXE0Lzci4CppQbt4CceM3UsYNt8LtrFLvaj+vMT1auSdqSwaQd5wQ4wIIppwsEgPpm0UkDbNHFBfRFO6ECHeAi8mDlSjEfsLrgTMcW9kmzK44ZQctwEa3SgTJjZpNCm79A3kzSnLeBhkbT4JSsLklctjMK6C3ELVnQtcLdFjmJOkZ8mXVQOmjfF3i7E28V+qyelnZLW+4oGsRgAbKIlup70v8iXd/lkppse31kvnRHvpaUoPJTCQ4b8qmGZ5QES1PL0WJixfqgMJ5xiSgnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SJ0PR11MB4893.namprd11.prod.outlook.com (2603:10b6:a03:2ac::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:03:20 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:03:20 +0000
Message-ID: <7a2f0eb8-7865-4969-8fc9-5b561eec112e@intel.com>
Date: Tue, 1 Dec 2026 19:33:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] drm/xe/ras: Serialize RAS workers on an ordered
 workqueue
To: Raag Jadav <raag.jadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, <tejas.upadhyay@intel.com>
References: <20261201094549.3158286-6-riana.tauro@intel.com>
 <20261201094549.3158286-10-riana.tauro@intel.com>
 <aw7KUTyv4oByYYuS@black.igk.intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <aw7KUTyv4oByYYuS@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0148.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::13) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SJ0PR11MB4893:EE_
X-MS-Office365-Filtering-Correlation-Id: d5c64f67-51f4-4b22-3a21-08df4fb3dae3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261022113327099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: CsUBh+e0l4nABK1qfFutNObYyPof5+KMrMd32ER0Vuv7+zx+rd3TGX67Lt51tywZO+EH0I+lhRRrESbQ8nNmNBKuGObtKvlMxsAUIwg9u9eE/Vxbny0olEhNEFHrU5GmTSKjV5hlIb4hQ40e4b7ygsnqxdtcFrHHMS1eyFszh2RiDSenarMJSvhM6EyTUZ+dTKTsReUzdcqww/jbayblBPU4NfH9sFjLKKh03ADGJ13ndmNDwdoEYU9wEKy3q2s7fyL6zkYikHTWjGHd2cISoy/QLxR7QuvL8+vLAyG8WmwAHH640ljsmMcgWZmv0uuXjBagANSzxoC02sIRLmLhcuOSHtjrViBGbN9O7XV+PElJNAg3i5BUOEsI1p9u6rQb81E/fR+dpWsgcQbR5RmUEdnOG622pOQ7PK5XgAX7dyRcNrKHNI07qxMwyRp570P17Ct0u0ULYuOLy7gcrE9mviyxjZqX1vPeANTirtyRTjMjJFw1nvZO3tJejtS8hWqIU9l7ritn7LD9g/+tMmYEcxn12ux5evNAsHib8pu6ib+gSkc3eYx4F1xxaj6by3mgYYjAAqRU5qfPoiYlFenq6SLfia+hKH72UhywZo7UGsX0s8zsdXNJg17aa+lMNfhGCiew6l5SVtW3dPv/FTg34EtnppDwrqsbTqh4qm0M/1o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022113327099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2VtMFprSnVUUmtMVnZrYzFOeW5DRUM2bVZlN1lrRUZpRkRMMlloVUUyZndR?=
 =?utf-8?B?MzJnUnpqcTRyN1QzcWQrN1g0eWE0K1FrcXFwNmNvcW00bzRKdGdUUTluTFhs?=
 =?utf-8?B?S25pYWwraDRhZUtrSFltK0RiV0MzaXExVCtaWWtoV2RjcHVvUGQvdlNLMzlH?=
 =?utf-8?B?bG5MVmNHaWxvU2FaaHlZRkRvZlY3VHRnRlBzRGNQUzZUdE1Yb0Rzb0xucXhT?=
 =?utf-8?B?dmtzRngwb0RTVE5LNW8zcWVDSjFSeTVHaUcxZU42UWVJaDNpdzZkbk4ycXdY?=
 =?utf-8?B?ck9aaGcrVWIzZkdPN1hreU5oNGNldDhvUmduSXp5SW04SFRic1lReHJvbEZr?=
 =?utf-8?B?cW5qeVY1OStjNTUvSmpOYzJ5bUIvSGtnM3M5WTJ5dy9DTXBmcTdSOE1wZVlB?=
 =?utf-8?B?T0RaOFllVDRoOUhZZkc2ZWZLMkxPUFVueGs2L1dLQXB6anEwK1NmVEh4NVVZ?=
 =?utf-8?B?M0hQZTZZNHdaL0RBQ3ZIQVhrNFQ2Rnd3c2x6Q0hLTVNzZGJHY1lUVUN3dXBH?=
 =?utf-8?B?NUZFK0FwMEZteDM2NHJ2ZUZwTjZ6UjFsa1RoMkNVV2NaVHdxQkNlZFRtVElm?=
 =?utf-8?B?VVRmdGxXblcwOERBZmZTRllPRndQTTRPa05GbHJVSkNKcmNxeUI4VGpucVEv?=
 =?utf-8?B?SVF3MXZTNGdEczJPaFhRaTY1WEw1SDFCT0xrK09mMmJnem04MEZFWjN0b0Jz?=
 =?utf-8?B?M2JHVHFGak1YRmsxajIwT2VYbmw2YVFjSi9hSlhUZHRZdGcvcmY4RUJueXNE?=
 =?utf-8?B?ZzVmYkVoNlJ4MWQwdlpZN0FraW5WVXh5VGdYMFJFKytUeTBkeGM0cUY0em1z?=
 =?utf-8?B?eEx1QlBlYUxIK0gzWFE3RDZlKzQzd1dxWFFxSnJqVlBDNDVDc1kwWVpuREs4?=
 =?utf-8?B?MWhvN0NJdGdaNDFkNEhpWWdwaUZudWs5SDNCTml0Z0pNcUN4YU5rcGtQdWpx?=
 =?utf-8?B?TkozMVYzb2pST21uMzBob05nVlVxMGtsM3BFY2hFU1ZYNzRUU0hnYmNpN0Y5?=
 =?utf-8?B?c0hpVmVCcy9vWXc0Um1rUmhVN2NJL1dESE1jNEd5ZXdUenFEV1BiMk9KazFT?=
 =?utf-8?B?YWVaRERrSmh3MERjWUVMR1FpbEdvNkpTNDhoRzJFcUk5UXRPc2d5NCtwdXhr?=
 =?utf-8?B?Rmo4SWJveXU1T3JlTHF3MmY5ZmhyaFRlYzU1M3NUY2t3NkRwcHdERWl5UkVZ?=
 =?utf-8?B?NitDNlJNeExFUjlMcVdmZjlmZEdYOEZWVUc5Ky8yMjJGS0FTTzAvYngxZ2c5?=
 =?utf-8?B?Z0drY21qYjhqS1czUU44R1I0Znh1OFIzaGdiWXBra3JpVkUrYWNnRHVpTzJ6?=
 =?utf-8?B?RE9RZnAwczZvdXpBbjFvb0JRNXgrRm5WcyszZHY4UkxodVlzQTBNdG9hUTUz?=
 =?utf-8?B?RC9zaDE1RG9CWmVrU0h3eGptQ1RqWjhNK0VFeSs2UXA4WnZKVmE1ZnMxK3ov?=
 =?utf-8?B?R2V6eXlYK0RlT1JDcTMwZC9KZzRwTTB1eGxvRFpOTHRRZjFtN05sNkRTNHhy?=
 =?utf-8?B?a2s0RUxzc0FXUlJvLyt1NzU5WUpMWHVZdUMxSExCcGQzS1UvNVdDekJEL200?=
 =?utf-8?B?NG9Yd243QS8yTE5hWGM4RVlQS1NkZk5lQWtYamxHTHZ6L05JYUxaL1FMYThi?=
 =?utf-8?B?SUxNNEM5WlZabnFUT25KVVcwQ2RqTmVJSHFjdUlVL3dlR1VyU2RJRzVDYTFL?=
 =?utf-8?B?WnphMis2N0Nmbjl3UWUxOVJWRjlhV0ZrcFBCZFM3bHhzcFM0SkNDZ3NHWFln?=
 =?utf-8?B?LzBRMTZNL1Y3WGphQk9mWmM4OUJ3RVlxb0hWNkZtb05ONzJiZGdKNkJWK0or?=
 =?utf-8?B?eGRYK3hPQUdTc0g4ZXZmaVVCdlFocGFXR2hJTGVLdVBvWWpHQkw3NGdnUjQ4?=
 =?utf-8?B?ekdVc1ZUNVF4NkZCaUE1YUhvNFlkWUg4RjhzK2JONG5hNFVLYlNqVWRRaUp2?=
 =?utf-8?B?SWllRDhVd3ZNMXF0LytlOFVNekxhT3kvdkRpbkJvbTg4Z2llOWUydXhTUXFi?=
 =?utf-8?B?WHo2YTRaOGYvTzU0TlpDcUFKUmVacDRlc1JhR29LaW4zL0NFZUZUMXBGZE1s?=
 =?utf-8?B?cjFTVjRCOHFUYkpnZUkzWEZsaFlrKzhBOVkvNzRNTys1STVVVjBZeUdqSFVK?=
 =?utf-8?B?N0dNS3dla0U3RHFzdm9RQ1k1SkVTUFByVzhpeWliOHdieGRmMk82cTVVejhn?=
 =?utf-8?B?MWV0U1RmQ3J3WldXcnVBUFdBbmwzTzZkaC9hTmFWLzhEcE54RlQ3ZFNHT0ZC?=
 =?utf-8?B?c1J1dXZKaGQ5UzlrTDJ1SnBERXdJb1ZoNHVTM3c0Uzlzck9LeVBaa1R6VFpK?=
 =?utf-8?B?dUJuTDE4RGh1UDJEMHQ3ZmhVNFFoTkR0RGxmWmRWZTdOL3JXTitJUT09?=
X-Exchange-RoutingPolicyChecked: S9nHAazaDzCIOFgjdNuDJ8xeFCtkf8DisXk8cn6IZKB7WgoXBB1IfGEWo1hwIRhB5jAU/9aMjQuVUGxVqtRcf4sI3CrQoVf33gB4IrnS6WvsPrTkcRpXqzhxNleNLv2JUm52r+wj1WvqZky8kPeePWUhhgm3ZpTDurx6tCrOspgxOdkWh9K8vqL1ExC6i95kpj4uC/PSOKS5Ji7gd0cfyrqe0GHevLylDbktrzaiMwmT5Xlk/bPxxwaHTimbc3glV0wRqCeD4SqXsGntdBxI4JjxwGWTds56u1WgMCa079R44mq2zdFnGigZkCC8uuoZOQjV1PTDDxNeeSCId1Zomw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5c64f67-51f4-4b22-3a21-08df4fb3dae3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:03:20.3883 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: szuMLnaPWV/84eWlF251W7ugz3fNl6ZmvFX4zadTkGxEXNvDuywhwcVpSu7/WyR3V57tZJBLr7p3sbmhHBVf9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4893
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


On 01-12-2026 18:53, Raag Jadav wrote:
> On Tue, Dec 01, 2026 at 03:15:54PM +0530, Riana Tauro wrote:
>> The sysctrl event worker and the per-tile hw error workers are scheduled
>> on the system workqueue and can run concurrently.
>>
>> The page offline flow is not atomic. The soft-offlining in
>> xe_ttm_vram_handle_addr_fault() and firmware action are separate steps.
>> Two workers handling the same address can both see the page as not yet
>> offlined and send a duplicate or out-of-order firmware command.
>>
>> Teardown had a similar problem. devres runs ras_fini() before
>> sysctrl_fini() disables the sysctrl worker, so a worker queued before
>> the IRQ was uninstalled can store into offlined_pages after
>> xa_destroy(), leaking XArray nodes.
>>
>> Add an ordered RAS workqueue and queue both workers on it, so that RAS
>> workers do not run concurrently. Destroy the workqueue in ras_fini()
>> before destroying offlined_pages. By then the IRQ is uninstalled,
>> so draining the queue guarantees no worker touches RAS state afterwards.
>>
>> Also flush the RAS workqueue on suspend, after interrupts are disabled,
>> so no RAS worker runs across suspend or FLR.
>>
>> Suggested-by: Raag Jadav <raag.jadav@intel.com>
>> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_device.c    |  1 +
>>   drivers/gpu/drm/xe/xe_hw_error.c  |  7 ++++---
>>   drivers/gpu/drm/xe/xe_ras.c       | 28 +++++++++++++++++++++++-----
>>   drivers/gpu/drm/xe/xe_ras.h       |  1 +
>>   drivers/gpu/drm/xe/xe_ras_types.h |  2 ++
>>   drivers/gpu/drm/xe/xe_sysctrl.c   |  2 +-
>>   6 files changed, 32 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> index 36693df65594..b7e0d89e1b04 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
>> @@ -1452,6 +1452,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>>   	}
>>   
>>   	xe_irq_suspend(xe);
>> +	xe_ras_suspend(xe);
>>   
>>   	if (flr) {
>>   		unmap_mapping_range(xe->drm.anon_inode->i_mapping, 0, 0, 1);
>> diff --git a/drivers/gpu/drm/xe/xe_hw_error.c b/drivers/gpu/drm/xe/xe_hw_error.c
>> index 86b29f282837..7bf3f5688825 100644
>> --- a/drivers/gpu/drm/xe/xe_hw_error.c
>> +++ b/drivers/gpu/drm/xe/xe_hw_error.c
>> @@ -227,7 +227,7 @@ static void csc_hw_error_handler(struct xe_tile *tile, const enum hardware_error
>>   					     hec_uncorrected_fw_errors[err_bit], severity_str,
>>   					     err_bit);
>>   
>> -			schedule_work(&tile->hw_error_work);
>> +			queue_work(xe->ras.state.ras_wq, &tile->hw_error_work);
>>   		}
>>   	}
>>   
>> @@ -461,7 +461,7 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
>>   	 */
>>   	if (xe->info.has_sysctrl) {
>>   		drm_err_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
>> -		schedule_work(&tile->hw_error_work);
>> +		queue_work(xe->ras.state.ras_wq, &tile->hw_error_work);
>>   		return;
>>   	}
>>   
>> @@ -533,10 +533,11 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
>>    */
>>   void xe_hw_error_irq_handler(struct xe_tile *tile, const u32 master_ctl)
>>   {
>> +	struct xe_device *xe = tile_to_xe(tile);
>>   	enum hardware_error hw_err;
>>   
>>   	if (xe_fault_csc_hw_error())
>> -		schedule_work(&tile->hw_error_work);
>> +		queue_work(xe->ras.state.ras_wq, &tile->hw_error_work);
>>   
>>   	for (hw_err = 0; hw_err < HARDWARE_ERROR_MAX; hw_err++) {
>>   		if (master_ctl & ERROR_IRQ(hw_err))
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index febd151c92f0..4730b0abdbb9 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -1448,8 +1448,11 @@ static const struct attribute_group gpu_health_group = {
>>   static void ras_fini(void *arg)
>>   {
>>   	struct xe_device *xe = arg;
>> +	struct xe_ras_state *state = &xe->ras.state;
>>   
>> -	xa_destroy(&xe->ras.state.offlined_pages);
>> +	destroy_workqueue(state->ras_wq);
>> +	if (xe->info.has_sysctrl)
>> +		xa_destroy(&state->offlined_pages);
> Don't complicate things. Split all the page offline stuff into its own init
> and have its own devm action.

Yeah sashiko is also complaining about the same.
Will do that

>
>>   }
>>   
>>   /**
>> @@ -1494,6 +1497,17 @@ void xe_ras_set_aer_internal_error(struct xe_device *xe)
>>   	xe->ras.state.aer_internal_error = true;
>>   }
>>   
>> +/**
>> + * xe_ras_suspend() - Flush workqueue
>> + * @xe: xe device instance
>> + *
>> + * Flush the RAS workqueue.
>> + */
>> +void xe_ras_suspend(struct xe_device *xe)
>> +{
>> +	flush_workqueue(xe->ras.state.ras_wq);
>> +}
>> +
>>   /**
>>    * xe_ras_init - Initialize Xe RAS
>>    * @xe: xe device instance
>> @@ -1509,6 +1523,14 @@ int xe_ras_init(struct xe_device *xe)
>>   
>>   	xe_drm_ras_init(xe);
>>   
>> +	state->ras_wq = alloc_ordered_workqueue("xe-ras-wq", 0);
>> +	if (!state->ras_wq)
>> +		return -ENOMEM;
>> +
>> +	ret = devm_add_action_or_reset(xe->drm.dev, ras_fini, xe);
>> +	if (ret)
>> +		return ret;
>> +
>>   	if (!xe->info.has_sysctrl)
>>   		return 0;
>>   
>> @@ -1524,10 +1546,6 @@ int xe_ras_init(struct xe_device *xe)
>>   
>>   	xa_init(&state->offlined_pages);
>>   
>> -	ret = devm_add_action_or_reset(xe->drm.dev, ras_fini, xe);
>> -	if (ret)
>> -		return ret;
>> -
>>   	/* Fetch the offline list before queue to avoid duplication */
>>   	ret = get_offline_list(xe);
>>   	if (ret == -ENOTRECOVERABLE)
>> diff --git a/drivers/gpu/drm/xe/xe_ras.h b/drivers/gpu/drm/xe/xe_ras.h
>> index 18531f172695..5ec8eb692efe 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.h
>> +++ b/drivers/gpu/drm/xe/xe_ras.h
>> @@ -33,4 +33,5 @@ u32 xe_ras_drain_info_queue(struct xe_device *xe,
>>   			    u8 *dest_buf, u32 dest_size);
>>   bool xe_ras_is_aer_internal_error(struct xe_device *xe);
>>   void xe_ras_set_aer_internal_error(struct xe_device *xe);
>> +void xe_ras_suspend(struct xe_device *xe);
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
>> index 80f5d46d2dc2..1e327c9270f8 100644
>> --- a/drivers/gpu/drm/xe/xe_ras_types.h
>> +++ b/drivers/gpu/drm/xe/xe_ras_types.h
>> @@ -536,5 +536,7 @@ struct xe_ras_state {
>>   	u32 max_pages;
>>   	/** @offlined_pages: XArray of pages offlined by firmware */
>>   	struct xarray offlined_pages;
>> +	/** @ras_wq: Workqueue for serializing RAS workers */
>> +	struct workqueue_struct *ras_wq;
> Nit: It's already part of ras state, just make it 'wq'.

Sure.

I’m dropping the suspend change from this series. FLR follows the same 
path and needs additional work, so I’ll address both in a separate series.
Hope that's okay.

Thanks
Riana

>
> Raag
>
>>   };
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
>> index d362e8156fca..e1c057a50e7d 100644
>> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
>> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
>> @@ -122,7 +122,7 @@ void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl)
>>   		return;
>>   
>>   	if (master_ctl & SYSCTRL_IRQ)
>> -		schedule_work(&sc->work);
>> +		queue_work(xe->ras.state.ras_wq, &sc->work);
>>   }
>>   
>>   /**
>> -- 
>> 2.47.1
>>
