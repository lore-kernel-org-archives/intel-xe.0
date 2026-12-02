Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB52B606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 19:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IRSyH/SA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F2F410E7DB;
	Wed,  2 Dec 2026 19:44:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C871610E7DB
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 19:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796240669; x=1827776669;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=QM20whcIzowmRxxPaiOjNpZ51nnoMEkmBrdptc2XFBc=;
 b=IRSyH/SAdD2hX0CIXmil1wtfWw73Me/upkRvoL8cLNHqYGWnuDi9fBss
 jQ/WuMkXN5aUWlllXu5mbenPHm2n/wmRIEaD3lXa7DHMiS2WBlH+rJen6
 REgcyHXgiZ1x+7sGraYHHttFR5uTeReynUrfCummme+vqtOGh5BuybrAX
 xTi+hDWP4Lujc0TU57b5iD9vHPd9oBURqlu7/uDrpk7s9fu5AqWfwU4tL
 7jqPeeZ23h3rwRDV6sdN+soogfZlGO99fwcubD6MqBd9g3xOCjp6/T39Y
 z8iNJ0gtfUPsoDy6ysaaSBIGBUFDQwM6IPirQtxIJ4cgqmxNzUDVsY9P7 g==;
X-CSE-ConnectionGUID: T19QYrjjTXaqFaozBpRJKg==
X-CSE-MsgGUID: 4a2uD7zzTf60mMQvTF0LMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5179036"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5179036"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 10:57:27 -0800
X-CSE-ConnectionGUID: yW3HKlVWSom1YZ8dOcF7cQ==
X-CSE-MsgGUID: 24UUbbWjR+iSWLfNlGXwRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13807159"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 10:57:28 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:57:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:57:27 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.46) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:57:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oI1IQRsEblUAKaDZOVg2zIdlhBB8TzVDivkrZ5vmCv2/ZrmyiDQL1AGc7z99UbeiNud/ElUACJ5Z/ytdVaPaeGpbWCYm+GZdvy0DJ0zflHQW3BDZu9HiCJI7jxwan33ktiBh4RDU9/iqwoMQgDqTLpdPqSMl+h7z5qlTGWqpBhLV4lDDhoBjrsPiNjDxKqm4nX0UwyHuY3NmdoGd6bmJsk2OA6hbhdIbEyAeBZtveGlMRD/0+F8vhdOgvtF4aOBOp7LSTvGtqWYyDMMCd7pbo0E0aqVc9zqZCQgHioo10VbBZGaX/UIpo3BHasgLMeHlvEXY4YyZrjkZYFj0/0VDPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QM20whcIzowmRxxPaiOjNpZ51nnoMEkmBrdptc2XFBc=;
 b=qpWaG7uUrQ0qKBP2Wp52HlufeJYLsniljf7VIaDW6ddDo5S4yKLp1aoXdFI62cpOn+j1cXUwuC4RyU1O/h46VrsyA+ioVUs1hz2ECFP7UOnDkc2YhNsqts7Ctif68YMJCs8Jb2biKnpr97rEwReoG46OFSpZDZV10EvyR+1R/rtHssSy/4NmJYG7BsD6n1klyIqxc70lNTSDz+wbXVJ4tcHmVV1L0tNCFW87DGVqetVaRNQ+ffdCX+yABT6xxn5Fk1PzWmaFy1LVpCKI7owhpTx74c6rD0aF504pk8JKc+cNHw6y52T/6J32ZtNvAI+J7Z0l4jxyOFNnSr+QojLtxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by BY1PR11MB8127.namprd11.prod.outlook.com (2603:10b6:a03:531::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:57:24 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:57:24 +0000
Message-ID: <3afd8ff6-02b5-41f8-b6d6-caf89308e488@intel.com>
Date: Thu, 3 Dec 2026 00:27:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 08/10] drm/xe/hwmon: Restore fan user tables after
 resume
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261202125637.1581881-1-karthik.poosa@intel.com>
 <20261202125637.1581881-9-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261202125637.1581881-9-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0204.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b0::16) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|BY1PR11MB8127:EE_
X-MS-Office365-Filtering-Correlation-Id: 850ef4fe-073c-49e1-cf6a-08df50a619fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261022113327099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 3Db89NR7xxFv9heDt+xilswKIA831a+xPDeSMgBxjBnqjxprlF657CwQYFQxynia1tctAcxp72lfIEB1vRSumtTD6rmcY5FxV4NsXWgdp+IB2bwRtY2Zl2EOBb8toeEzUajn9RpwyHuk9LAd2g2PPATFVjQcG4fRtXGe4oFUdu+ar6KzKcoFsaq15AJOt/zy+pieNetqJ22ugz8xzGPUaoFwgxrcJTYX2ZQ0HCHmGehlqsUNxIt/WcB7/0l6fqYHZSD+n+dZcplD4pB+YqZ9YzirFDH21ko4aD2elmVqig+IG19bvYZhdIAQB1XiVMZ9hoFf+fGal3KMOTwDiMt/ppzojxUkF73d2T6nWzcFj7IX8GtlHnn7FqqC8mJY1dhU3WYhkfapkbRD9BPP6fOU9C7PNcI0Z6Iz5RDNql6sYR9Qk0QRVfHiuQf12BlFugs3XQPqRWiX5ElU1kwFa20gTJzjmIX37wLCV7BA3s0rfJBjiqESVcuIWlYds31zyZgFiHCC/oF/aH+2l7z3PAdEaf3F+CCs2OvvmEw22gQ4Zshad1SrRYtB0BL8yDTzz4ZQqHAnVhbhcBbXE30HALLkV8R29x1vaqeRNag4nCW+VIrn3tKJpxRS5QnZiwDHs2lP0SpyehlEpv6A6Ol2LPIJGTG1S1jbsGHSZkWHcUjE6rA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261022113327099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEZrWTF4ZnNZemJHTlZFNW1KcFE3NkFnMDBacFQ4MmVmRjFpTnNJVk12ZWtu?=
 =?utf-8?B?UEkrck1TaGpvZWJ2bjJ6RzVWSlFCUlNnaSs4THIvd1FSNjVCSTJRUU82QzNV?=
 =?utf-8?B?ZHZPVWEvSktGRDN1S3ZjeEduUmxpbDEzUlA0RU5TUFRrenE4elB1Y29VenZn?=
 =?utf-8?B?T2lEZXVHZnZCY3pwK0lxZkdkR29SczdmcDFnMitYcnltSjVBTXBDSDNKV3NG?=
 =?utf-8?B?eU5BdVhReDVlbEtFcXZ6RUxla2E2Q3FLQ25kei83a1FNRnRLdGg5QnBUL0hq?=
 =?utf-8?B?MTZreDZmSDJ3eFg5SjRhV29LR3NYczArdE1lYVJrVDh5ZlplVWtPbGMrK095?=
 =?utf-8?B?WDVUcVJOYWZEQktDOHBKR0hLQ2RwUXNFT3VXMXorQVE4UFlIbE5QRm1ZaElP?=
 =?utf-8?B?UG9icERGUys5bmlhVE9sY2lCUWRaWm9zY2NqTzdlT0dITytOWXNWTitMWDdx?=
 =?utf-8?B?OHB6MCtRNiswWnI0dzRtYUZkSloxUVVwLzYzVS8rSUtCVXJrZ2lFUkdNZENq?=
 =?utf-8?B?dTh2ak0rYWhIc1AvOWhIVTllM3RtMlgzNmN1SUpDQnJLU2k1M25NUkJtK200?=
 =?utf-8?B?UGFKQ2szSVQ2QlJLZklhRzNEcG04WVdxU3BaOFFkUmRhQWsyejFWV2FiSFha?=
 =?utf-8?B?V2c3dXVpd2NZeXBYUXBITms2Mkg0bmNxUXVhRXEvaEhsUzZGdUlDUjkwaDVt?=
 =?utf-8?B?aG9kVFFMaVlTaGUyL0c2Tnh5YTc0RnVjSFBmMC8vbjBtTHdyZTRHeThOVWhw?=
 =?utf-8?B?SXphczNlNGtMWm5iYjBYUzRFcDRZVDdyZ2VjdlA1VmtzWnM0QkZ0NjZuY1BL?=
 =?utf-8?B?emhkaklVc3BqQlpMVk50dFhvNTNyK2xxYUlRL00yaEJjR2ZLY2xGMlJtTG9D?=
 =?utf-8?B?ZisyUWZMa1A5QmZvSXdocWNncFViWG93Y3RqcDJkZTVmTXVzemEvd1RSRnMx?=
 =?utf-8?B?ODMyUnVGM1pPcHpvS3d4Zm1MRGErckhNSzlUMTBrWWIrWUdjTmlEN2tSTkw3?=
 =?utf-8?B?RWxSTEpteVNPYWFsQW9sbnZ6RnhtT3diNGxqZVR2VThrYnVSZzloenZ2Q3Z1?=
 =?utf-8?B?MFhBYWpVaU9OVW5ZSWVGMmJOZlFMU3gzQzloZkxKV1RWbFQ3aU9oaDdGTml6?=
 =?utf-8?B?SS9aRXpvRUhWOHFtV3BoRlE5YTFNMHZieklwcklteFg3eGd5YmozYmNNTHZm?=
 =?utf-8?B?bTJ1K1FrdFBzU3lhL3ltK3dkaEt5MXhWWEs0a1NUOWdQRkFKcythZUhSMXFR?=
 =?utf-8?B?dHFMQk40dXRXYnRMa3kyZys4L09TWHl3MXhyU0dTRC9MODc4T1AvdFlXQ1BY?=
 =?utf-8?B?VjZUZGk0NHIxNUdRWE43Z2I2STVPbmFxS3hPaXU3NzNvNjR4emtHOWtxK01M?=
 =?utf-8?B?bUEyeUpjME1LNkJLYi9DclVIeUJTWVA2azZVT3dpVFBsNU5YM0Q0WG4vSzkr?=
 =?utf-8?B?UEh3VmthYTB6dmNkZ1E1Z2ExelVzM3FXUE4wN2NHUVRITnVneFI1YzJPUG9v?=
 =?utf-8?B?Um5TTXdaWWF0TUJEeGduc3VONEIxdTBGeVVWUUZnbjAxMjduenNxdUlMRnRN?=
 =?utf-8?B?czNrTDFEdDFoSWlZQngwOHk0b3B5UVA0UllTVGppbzNlL1pxTHBYb2xYL0VC?=
 =?utf-8?B?NjFXdU9Rb3RyTEZJNlI2dTlTaXBlTVh0Um5UV3FDNWpObWU4b3lmSWNjYjVB?=
 =?utf-8?B?akxFdkRKckRSdWhQdFh6TEpPekJIOU9WYy9Rc0hJQlNIUFFYUzZxVmdpeVlq?=
 =?utf-8?B?TkU3L1ZMUG4yeWNCN2cvNG1MQWRoU1RObHlDajgyWlZ0VStsajV1dEZmMmgv?=
 =?utf-8?B?R0tacHhqWGVQUWVtRGZKbkUvTGJMS3BGczFYRzRWcEl3NnQ4NEpCUUFsS2VV?=
 =?utf-8?B?eWxPdCtIekR4Q2pwQlVSYjNOQ0VUTjMrWHRuRlRFUU15d0N0WkQ4Rkp2SUNJ?=
 =?utf-8?B?aEp3TmZJb0NQaEZzMlgyTzZmY3ZqL3VCaDdhS1JOY0JsOUxFUXd1dG5VMjFX?=
 =?utf-8?B?TlV4a29TTENJVjNsQVkyU3RicGR1V0ZxZnN1K1pCL2x3UnEzYjhaTGpUZ0I1?=
 =?utf-8?B?Nnl2OXFNSCsybk5Yd05ZSjFadW41RU15K0FrT3dEQTQwMFQ1ZjltNDU4N0dm?=
 =?utf-8?B?OUNPMk9ud1lmSXFYM1VhSXJJMFRQNVYwWmttZ3FYNDh3cU9JUTdJRmIwWGto?=
 =?utf-8?B?cmlTNWlLeGJ2elUzbjYvUEwzc1pFcEQwZy91LzhPRDRZMjF6cS9ENDFmd0VI?=
 =?utf-8?B?V3FDaFdKQTdsWG9Vb1UreTUyL0F6eFU3L2pCdldzRTZoczJ5L1hwcm9Sa0sx?=
 =?utf-8?B?aU1xWDJBNUp4N3E0VUV0SGNLUGZ0dGhuNWpURnFOS0pnZWo3V3lUUzZGQlpx?=
 =?utf-8?Q?dsOso0qv1Fl6e+m4=3D?=
X-Exchange-RoutingPolicyChecked: gRFHD/SFepfIt/2LttFht99ermVYuwZ1J7C4jOh0S/ezP42b83Zdg9PoISy5+V7jL4BRsoc5yuweVBoBdMxhnd7/WozFHhDXJFKnflvrl9GY0wdJTRI5jMZZLvbHkGz7ZUlSu2KCV2kGtBn35+ZoLCfjmlUYlF3X8XTuxNu7S6UDzOtoHkMhl8eueuMG14ZcmUvkAKKlMvXqacsLeEHndCj8dcaCCoPkmf+R5sLRmj3zU0nq/iFVaHLMnzH7dh9ymbfqzU0U+ZeKxaqQGVZS7TThXoJRXH0rFYYGeii40aprOur+cxr0OeIrg42jI4thyzeJElLgTHY15GevVpUNPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 850ef4fe-073c-49e1-cf6a-08df50a619fd
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:57:24.2010 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WxYke7ukuDqV2VvWRKZt31kE1uSTFJ0BWhAqldsdEx8HWiv7q69oFrb+SY9qyR2RPuZ3T3Tw9EAvljfKUP2Hmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8127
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

Hi Karthik,

On 02-12-2026 18:26, Karthik Poosa wrote:
> Preserve active manual and full-speed fan tables and
> tjmax_fan_control_enable across system suspend, runtime D3cold, and FLR.
>
> On resume, restore the cached table without waiting for the late-bound
> fan-control firmware, which reloads asynchronously. If restoration fails,
> fall back to stock fan control.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>
> v2: Use xe_pcode_read() instead of xe_pcode_read_timeout().
>
> v3:
>   - Use u32 for the point index. (Soham)
>   - Say "user table point" in suspend warnings. (Soham)
>   - Sort the xe_hwmon.h include. (Soham)
>   - Call the system PM hooks from xe_device_suspend() and
>     xe_device_resume() after the upstream refactor, so FLR also
>     restores the table.
>   - Check d3cold.allowed only for runtime PM; system suspend always
>     loses the table.
>   - Pass hwmon to IS_FAN_ENABLED().
>
> v4:
>   - Avoid fan-table reads during suspend. (Badal)
>   - Fall back to the stock fan table on user-table restore failure.
>
> v5:
>   - Do not flush the late-binding work from xe_late_bind_pm_resume();
>     it can deadlock against the MEI device resume. (sashiko)
>   - Drop the duplicate stock fallback in xe_hwmon_resume(). (sashiko)
>
> v6: Preserve fan TjMax control across suspend and resume. (Soham)
>
>   drivers/gpu/drm/xe/xe_device.c    |   3 +
>   drivers/gpu/drm/xe/xe_hwmon.c     | 145 ++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_hwmon.h     |   4 +
>   drivers/gpu/drm/xe/xe_pcode_api.h |   6 +-
>   drivers/gpu/drm/xe/xe_pm.c        |  11 ++-
>   5 files changed, 163 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index 86de5f183c0a..d11e01ce50ca 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1425,6 +1425,8 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>   
>   	xe_late_bind_pm_suspend(&xe->late_bind);
>   
> +	xe_hwmon_suspend(xe, false);
> +
>   	for_each_gt(gt, xe, id)
>   		xe_gt_suspend_prepare(gt);
>   
> @@ -1555,6 +1557,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>   	xe_pxp_pm_resume(xe->pxp);
>   
>   	xe_late_bind_pm_resume(&xe->late_bind);
> +	xe_hwmon_resume(xe, false);
>   
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index ab44748fa0f2..1e118498769d 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -153,6 +153,18 @@ enum xe_fan_pwm_enable_mode {
>   	XE_FAN_PWM_UNINITIALIZED = 0xff,
>   };
>   
> +/**
> + * enum xe_tjmax_fan_control_state - saved TjMax fan-control state
> + */
> +enum xe_tjmax_fan_control_state {
> +	/** @XE_TJMAX_FAN_CONTROL_UNKNOWN: no state to restore */
> +	XE_TJMAX_FAN_CONTROL_UNKNOWN,
> +	/** @XE_TJMAX_FAN_CONTROL_DISABLED: state was disabled before suspend */
> +	XE_TJMAX_FAN_CONTROL_DISABLED,
> +	/** @XE_TJMAX_FAN_CONTROL_ENABLED: state was enabled before suspend */
> +	XE_TJMAX_FAN_CONTROL_ENABLED,
> +};
> +
>   /**
>    * enum fan_table_type - fan table types tracked per fan
>    */
> @@ -217,6 +229,8 @@ struct xe_hwmon_fan_info {
>   	u32 max_rps;
>   	/** @pwm_enable_mode: current xe_fan_pwm_enable_mode */
>   	u8 pwm_enable_mode;
> +	/** @restore_user_table: restore user fan table on next resume */
> +	bool restore_user_table;
>   };
>   
>   /**
> @@ -277,6 +291,8 @@ struct xe_hwmon {
>   	u32 pl2_on_boot[CHANNEL_MAX];
>   	/** @temp: Temperature info */
>   	struct xe_hwmon_thermal_info temp;
> +	/** @tjmax_fan_control_state: saved TjMax fan-control state */
> +	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
>   	/** @curve_sda: fan curve sensor attributes */
>   	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
>   	/** @curve_names: names of the fan curve sensor attributes */
> @@ -2886,6 +2902,8 @@ int xe_hwmon_register(struct xe_device *xe)
>   	if (!hwmon)
>   		return -ENOMEM;
>   
> +	hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
> +
>   	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
>   	for (fan = 0; fan < FAN_MAX; fan++)
>   		hwmon->fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
> @@ -2942,4 +2960,131 @@ void xe_hwmon_unregister(struct xe_device *xe)
>   	hwmon_device_unregister(xe->hwmon->hwmon_dev);
>   	xe->hwmon = NULL;
>   }
> +
> +/**
> + * xe_hwmon_suspend - Save hwmon state before suspend
> + * @xe: xe device instance
> + * @runtime: true for runtime suspend, false for system suspend or FLR prepare
> + *
> + * Save any hwmon runtime state that must survive PM suspend transitions.
> + */
> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
> +	if (runtime && !xe->d3cold.allowed) {
> +		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
> +		return;
> +	}
> +
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
> +	if (!runtime || xe->d3cold.allowed) {
> +		u32 val = 0;
> +		int ret;
> +
> +		hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
> +
> +		ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +				    PCODE_MBOX(FAN_SPEED_CONTROL,
> +					       FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
> +				    &val, NULL);
> +		if (ret) {
> +			xe_warn(xe, "failed to save fan tjmax control, ret=%d\n", ret);
> +		} else {
> +			hwmon->tjmax_fan_control_state =
> +				(val & TJMAX_FAN_CONTROL_ENABLE) ?
> +				XE_TJMAX_FAN_CONTROL_ENABLED :
> +				XE_TJMAX_FAN_CONTROL_DISABLED;
> +		}
> +	}
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		u32 point_count = fi->fan_table[USER_FAN_TABLE].point_count;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		fi->restore_user_table = false;
> +		if (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
> +		    fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED)
> +			continue;
> +
> +		if (point_count < MIN_FAN_CONTROL_POINTS ||
> +		    point_count > MAX_FAN_CONTROL_POINTS)
> +			continue;
> +		fi->restore_user_table = true;
> +		xe_dbg(hwmon->xe,
> +		       "fan %d cached user table marked for restore, point_count=%u\n", fan,
> +		       point_count);
> +	}
> +}

the polling work isn't stopped on suspend.

Regards,
Soham

> +
> +/**
> + * xe_hwmon_resume - Restore hwmon state after resume
> + * @xe: xe device instance
> + * @runtime: true for runtime resume, false for system resume or FLR done
> + *
> + * Restore any hwmon runtime state that was saved across suspend.
> + */
> +void xe_hwmon_resume(struct xe_device *xe, bool runtime)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	if (runtime && !xe->d3cold.allowed) {
> +		xe_dbg(xe, "d3cold not allowed, skipping fan state restore\n");
> +		return;
> +	}
> +
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
> +	if (hwmon->tjmax_fan_control_state != XE_TJMAX_FAN_CONTROL_UNKNOWN) {
> +		bool enable = hwmon->tjmax_fan_control_state == XE_TJMAX_FAN_CONTROL_ENABLED;
> +		int ret = xe_pcode_write(xe_device_get_root_tile(xe),
> +					 PCODE_MBOX(FAN_SPEED_CONTROL,
> +						    FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
> +					 enable);
> +		if (ret)
> +			xe_warn(xe, "failed to restore fan tjmax control, ret=%d\n", ret);
> +		else
> +			hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
> +	}
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		int ret;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		if (!fi->restore_user_table) {
> +			xe_dbg(xe, "fan %d user table restore not required\n", fan);
> +			continue;
> +		}
> +
> +		/* Re-program cached user-table settings for fans active before suspend. */
> +		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
> +						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
> +						       USER_FAN_TABLE);
> +		fi->restore_user_table = false;
> +		if (ret) {
> +			xe_warn(xe, "failed to restore fan %d user table after resume, ret=%d\n",
> +				fan, ret);
> +			continue;
> +		}
> +
> +		xe_dbg(xe, "fan %d user table restored\n", fan);
> +	}
> +}
> +
>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
> index e67e0134f02a..50874b6b6527 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.h
> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
> @@ -13,9 +13,13 @@ struct xe_device;
>   #if IS_REACHABLE(CONFIG_HWMON)
>   int xe_hwmon_register(struct xe_device *xe);
>   void xe_hwmon_unregister(struct xe_device *xe);
> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
> +void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>   #else
>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
> +static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
> +static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>   #endif
>   
>   #endif /* _XE_HWMON_H_ */
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index a217256f9e9d..b950bb064b01 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -93,11 +93,11 @@
>   #define     FSC_READ_STOCK_FAN_CONTROL_POINTS	0x5
>   #define     FSC_READ_USER_FAN_CONTROL_POINTS	0x6
>   #define     FSC_READ_FAN_TABLE			0x7
> +#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> +#define     FSC_READ_TJMAX_FAN_CONTROL_MODE		0x9
> +#define     TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
>   #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
>   #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
> -#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> -#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
> -#define       TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
>   
>   #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
>   /* PCODE_SCRATCH0 */
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index f73f68bd449b..4d4b398cbeda 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -20,6 +20,7 @@
>   #include "xe_ggtt.h"
>   #include "xe_gt.h"
>   #include "xe_gt_idle.h"
> +#include "xe_hwmon.h"
>   #include "xe_i2c.h"
>   #include "xe_irq.h"
>   #include "xe_late_bind_fw.h"
> @@ -567,6 +568,8 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>   	if (err)
>   		goto out;
>   
> +	xe_hwmon_suspend(xe, true);
> +
>   	/*
>   	 * Applying lock for entire list op as xe_ttm_bo_destroy and xe_bo_move_notify
>   	 * also checks and deletes bo entry from user fault list.
> @@ -683,12 +686,14 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>   
>   	xe_pxp_pm_resume(xe->pxp);
>   
> -	if (IS_VF_CCS_READY(xe))
> -		xe_sriov_vf_ccs_register_context(xe);
> -
>   	if (xe->d3cold.allowed)
>   		xe_late_bind_pm_resume(&xe->late_bind);
>   
> +	xe_hwmon_resume(xe, true);
> +
> +	if (IS_VF_CCS_READY(xe))
> +		xe_sriov_vf_ccs_register_context(xe);
> +
>   out:
>   	xe_rpm_lockmap_release(xe);
>   	xe_pm_write_callback_task(xe, NULL);
