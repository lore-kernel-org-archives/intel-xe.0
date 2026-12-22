Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9FA606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 09:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nz0hFeLY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90FA610E0A0;
	Tue, 22 Dec 2026 09:05:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8011210E0A0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 09:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797930320; x=1829466320;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jRXr4+kPOdcqOWnemM3XSIh/hzQ9F0tANb20c1TWz6U=;
 b=Nz0hFeLYSIzpqo03Frj2s8oy4GzTEJj4T92+t/OgkssMddOf8YoOv7Cc
 lPPTmKztL+V6aGIjPAcWOpoB1NsunJIB/RLtUCdxYP2tUN/qGsTj74WkS
 Rq/pjPuEcPZWWrBEGZEvhA26MBxJeUil2zO4Be2B/mD0MBguPyaVsz23+
 Q7Wkhqb3chKNqE2BebioD7xtAW8uTn/QIwd2j2/TImV2yPGIQ/gtB+qTo
 ymKs2fj8b+9NZdkcM9sNUtnjdIDF4eFEaqKndz5phXOKW/h7WIp5c2UBG
 uJPVJsaEHE5/LLStOOyHxAI4gmTn/VgzRIbUMFfopmYUKkMWpsV3CwjYl g==;
X-CSE-ConnectionGUID: cLSii+0gQk2SwVYt5SjBgg==
X-CSE-MsgGUID: Z0IrzCh4S1eqjNorwHFFuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7039046"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7039046"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:05:20 -0800
X-CSE-ConnectionGUID: jt4q2x8OQc6/1yAMx3A8fA==
X-CSE-MsgGUID: RIH0gj5HTG2tNqYXH83O+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20653285"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:05:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:05:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:05:18 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:04:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lpEV+3+B8eHc0cA15RuuBvsixiLbOmxJvpi02QCIqmKO37L1d+bv7MNUklH+PfOYwzod7zUotx2iFQEFp8+RQEl9xPbov1JdT60qVIhSxA6vgCCuSHcEhBGVM2B+F6UNK290oEQDNuACbH3X59Pi6ULG1eM2QogHqhO2h7PvtPvoKAr6hzXiyMwBhQSfi2AOOg8zT3QDQAsR63X1aVqwxWDjddqfjbdJWHB6WRVeWPwpJCrq+OtosV3VWso1nip7S38wZAijt9ZhE3/n9Pkt3OLV32qO92LyVjK8Id14iHKsskVYmYjsmacJ/pJhLan2pApk+vjoEFplo2bzLiA+Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jRXr4+kPOdcqOWnemM3XSIh/hzQ9F0tANb20c1TWz6U=;
 b=N42sI68erWnmroBbBW8YUBmpf9p6KN3KYZ67HG/tDgUItNY/ElK+j4PXoM5cDojILM+86JAtAhqrIBHZwgPSh/F6l/Axb9lUJniNaMC1EYuOc7x1NV+j4r302MekIjhHsrBKWBw9fAiL0vHAO4R1jI3Xp4xIMG5Ue1KyalmDC4QB44lWAsYMA2vS67VIH2jasYlyZWIlmrn7VdNK48hS4vShQUsH0xfnCSutz4tNbLSafFDA18qbLzybSZjxUye9udE5LW5DGAQ6iIs1SIegyfzHiZ1LsvMjKrkoCpuzyxUyLNYPmTXN6eEGWB6XaQS1Iz+QcrSBV56AiJkLkYFf6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DS7PR11MB7740.namprd11.prod.outlook.com (2603:10b6:8:e0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:04:45 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:04:44 +0000
Message-ID: <ea1a13be-52ee-4942-963d-7f804c532dae@intel.com>
Date: Tue, 22 Dec 2026 14:34:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/vram: Use drm_info for VRAM information
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261222005110.2630921-2-mallesh.koujalagi@intel.com>
 <7880156c-ed5d-4077-bd36-57359a6bf5b3@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <7880156c-ed5d-4077-bd36-57359a6bf5b3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0313.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::17) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DS7PR11MB7740:EE_
X-MS-Office365-Filtering-Correlation-Id: a6bf1225-7b54-4e45-60c9-08df600a9efb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|6133799003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261022113327099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|56012099006|4143699003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: +GtcgYhYzJ6OyxtUb9hWSvJQ8gVCULtkjlGX1HWos6lpCDEikFAQ9rHmI8/y91L4Kof36ScH8DRlMKJNad0F3uqNs8M8L8u2Hhcw4HW7SFE1sWD8wPDN1Its/tl0Lotx7Cy69w0UK9td1R5Ix6aABUYMdFdsqpedUf25pM3bfDiO9P+0drppodvLMRrjRYV5YCSft+gyNxA1O1KdCzyC1gXwN04VBtX7KwtP60XAEEM5I0fxQ5rf6N7me7mc8ueT639SDvpwcbS0YDDbsWd0JvTpOA1th+vVyAs/2syGT/r0bynHj8TsVh8PRnvEdpI4To/rny7MeZpEJ3hR8QEWTjZgsZyFURkch4tyWrHudToIsSmPWpAgF1MF87QcLhEmvMmoybnS++vnJ2ddZcBRy6F8NOxuGwwo5lNx3HWqOWZF6FuYgQzz9IopXG5YajwCdoy7hKf3hUaNO1HBy3Gs3/g0AXkJ+BJnQanks4xWqr+1yxzW9kF5kB1qy/S7vO4zbscLYS/BLR+C1nQYupem12+5mJxQTTrzwko5ev1Fb778fNP4gCUBOoq9xdoqz4PHcFIATxN1QsQUGRHIE+MCSBrEYij+ybWyHR3Kqts2jMbTAhJ6NV/nfBkY1PbyOPXGcD82Is858GD8iQxyjpGDKL3MejJhWPn02NyFzzNOpS8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(6133799003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261022113327099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aHF5eGVQaFRxcEhRUTA3VFhRekR4NWlKWVNleGRQRVlRT3BSTXZEZlExOHlo?=
 =?utf-8?B?UzJlRWFkc1ltcmR0MlR0bHgvNytoZDd4NFNueE41b2R3SU54alNNMVB2SFp6?=
 =?utf-8?B?cXVxN21WNktTWnRadXR0M0VBR2dYYnNzZVcwcEpObkNvb3ZyRG14VTdoQlZz?=
 =?utf-8?B?R3dwQW1jQlZya2NseWszbG5EWEJZMytjUFVQVDU3SkVFSERWNkc0MTNSeis1?=
 =?utf-8?B?UENTZy91WGYxNnFnN1h5K2cyekJXcE1NMkdOOWhYUTR1eG9XZURkcDh5eHds?=
 =?utf-8?B?cndkcWZNOXNqanpsYUxkb2J2cEVHOXQ4dTlETkN0TmsxdXR5NlVrdlVVK1Zi?=
 =?utf-8?B?Z3N1dFhTTENkbFY3dGZrRXYvODNoVUN2UXo5YlYySFJ1K09pY2pBRmJOSWUw?=
 =?utf-8?B?L3JuQ0dmUGRIK2FDbnJ5OEhRZFM1TXVZU1QrVitnOFJtZXdBU3NjZ3B1dXBU?=
 =?utf-8?B?M0R1QVZIeHEzeS9CYnl5MXdsM3g4d0VJQmpnTWlEamhVbGJpN3RrZStVVUMy?=
 =?utf-8?B?cUhVUUJuVThLNTJudDBaOTNGa0N2eWFZZGJxL1dCYW4rS3JqSHpDOTlnUVp2?=
 =?utf-8?B?UDRUbVpuSEhicW1obWoyK1MxeUpwWk5md0hqVVNKbXMvZ1BSRjJlazhLL3Z6?=
 =?utf-8?B?VEdnQUViakh3UTN3aDdRRVpiNTNsTTNLWUo4b2hpVDdLa0tXanBxYWJxNHVn?=
 =?utf-8?B?dUFzU21wMEl5TittYjVHQ1ZRVHhiRWwwVDNTYkkyT1BLaXZBUmhadXVTMC9V?=
 =?utf-8?B?QlVPMG53NlRJd0gvY1NHcVczZEVSeVdqcUJEcXJ3RWtNMHU5YzRjRVVyZDhu?=
 =?utf-8?B?d0xzS3B0bDhFKzJURW43Y2o0cVkyd2RkN2hDZkN6bFExMjJtdzhyZGJGTFZL?=
 =?utf-8?B?RHd3QU1uMkd6UzNUWFZhQnhJYnpCTUhNUzhmZVFTWXpDTlNoNmtQdGxhbkwr?=
 =?utf-8?B?Ry82elJaNmVHZElESW8xbVM2bHQ1Zk5oREw2bmxMc2ZXWTNTc3JBUkszbXdB?=
 =?utf-8?B?SzBhUUR2R1cwZ2pPT1dVVVUrblpKKzBnUTRpTXpsNTN6TWhsYXhMR0hDejFB?=
 =?utf-8?B?aldhVHRnS01UbDNjVFd1TEtxZE5mTDBjbXJhVVRreG04QklOWXJ6QTBKSVQw?=
 =?utf-8?B?MG53MkM1NTBSMCtJUmpyUW0zMXg3QTc1R0JOdDRtWTIxZmwvZFBiOTE4dldu?=
 =?utf-8?B?cnZGNWtiQkpvbkgwRjJvTEtVUGhsa3lMY09ZNi9QR0FsdnJ4OFBkbFVjQm5E?=
 =?utf-8?B?SVFoRkVqb2pqWnZZc3JiRDBScml4QXVWb2VnR0xxaFljLzRyREw4aW91Q0lu?=
 =?utf-8?B?YXFXZ0VWREhnZnRtQUV3LytMZEJKZGFmckc3MWlKUEpLOTQzaWpac0pVeXZk?=
 =?utf-8?B?ZGhlUi9iRjNpZ0FHc0J3UmJRVEZETFFGVWthODJHMWdGZUZRTXpsYWFQOGpF?=
 =?utf-8?B?U3BQTXlJQkdnd2VlaC91a2JURkl1UjIxQXVzcUlzcjVpaW5ITGNmNzR5ZHQv?=
 =?utf-8?B?VWNQWGdmcEY4a0g5cDVOd3JyV1pqMkdWZ1hrVGNmeFhBOHJBZFV6cExxeTYw?=
 =?utf-8?B?L25kZnk2VGJ2VzVVMERZclFwVEROb0lleHRwNFNyU08yTElXTk1ERmtEN3hk?=
 =?utf-8?B?UmpDQnNSRkYrL3FLdlEreW44ZGRpMGt3d2lxVE1wNzlzTUpUNHNIUS9JTWkz?=
 =?utf-8?B?bUVlbGhjNGQrencydTc4Mk80WTYrekdHSHRtNmVTcW9KMTFUK2pyZ3FOdXM2?=
 =?utf-8?B?b3pLV25kbUsydEtlVHFvTWdvR1lDelQxcWNCWk9RWWhHa2FnUVZmQmdDbThl?=
 =?utf-8?B?R3BCK1YxalhsNENWR2dBODFZNit4OS9lMlN5NTQrTG9na2FheWNoOTVFdWd4?=
 =?utf-8?B?Q1NxV0R3bXVjd3FaTG16YzFvaENCRUJwc0RRb2hqY0hUWDMwVno4dm9FYi8w?=
 =?utf-8?B?VGE5RWNyYUdIQTlqeUJwM1hrL2gwWHUrUDRUL3V5OEc5d0E4YUdmNlVTcS9v?=
 =?utf-8?B?TTJ3ZGtLZ1U2NHVuUEJBV1FsUVU0M1AwZ1RIZVlkU1ZUYm9WNmU1cm5wNDhw?=
 =?utf-8?B?Y09Pb2EreXlHZWxCbGs4SnZIVmpnUjBSbmUveDhTZFdPdys5ck5CVXRPYUhL?=
 =?utf-8?B?eDYzTlAwWWlSUlBWQVhTS2c5WUdVc0pWdGZJcHRDOEdkcHB4ZHI0QVQ5ZUx1?=
 =?utf-8?B?Ylp6dkV5QkFudnhrRWVGNDhhcGdrSmFpMUx6bzZUVCtkUU12KzdQbTc0cm9T?=
 =?utf-8?B?RjFqQXR5dnZ3R1VpaUd3UFZhYk5VRXd2b3AxVDZCUjBPTjF6N0pUQnZMb3hH?=
 =?utf-8?B?ZlNCN1p2Z3NWUlRKTWF5M2RjMkdKVUxrWHovbnBCZkR5NEVGN2NNL3JPQzRm?=
 =?utf-8?Q?g3rdENABaOZJlpmw=3D?=
X-Exchange-RoutingPolicyChecked: XhhNnIi9rMJb+GeRy1jWod6gf7twLon1VrvaiTITq8PNmqdiO1OEk/Gqyhqi2OfoEll2CRCmzVZdvyd6JkK0bjyVkj6TjXqbKrsW6iv+l3o8MrM+5BL5FLoSDyJUdRiBPHP1jQ/tvOnKUguWXKoBWoZD41ATq/CByUB7186tbEaueMrDoCQWQJOCHt8UHMCVza0LH0Bwy6/+hwrayrHV1ewpTM94Vi6z6dat+1WYzA5gPtOGb2dPuoNiYHjU2rX+SQF/6gRrQ/AisGSmYbx+7hGT3l5DW3jlAp7jf6xUfvzi976hSflDe8L67h4M9FPO978DJ5erUNNNfa7lV8I1kQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a6bf1225-7b54-4e45-60c9-08df600a9efb
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:04:44.7176 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bp2jDZKNPwSQTLj6dl5rxk/I/BUcf7uxNVQdVmqdhE16XK7J5AeoERDYfV+igUfb73iHkGuAYqvbDQY4UMKeB/Z4tyAxCHOeL/35Dk0d/RI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7740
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 22-12-2026 12:05 pm, Tauro, Riana wrote:
>
> On 22-12-2026 06:21, Mallesh Koujalagi wrote:
>> VRAM size and range messages describe the device configuration,
>> not errors. Use drm_info() to avoid reporting them with a SIGID.
>>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using 
>> structured xe_log API")
>> Reviewed-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>> v2:
>> - Add fix tag. (Riana)
>>
>> v3:
>> - Use "VRAM:" prefix in format string. (Sashiko)
>> ---
>>   drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
>>   1 file changed, 14 insertions(+), 13 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
>> index 946970236208..986bad58c5ae 100644
>> --- a/drivers/gpu/drm/xe/xe_vram.c
>> +++ b/drivers/gpu/drm/xe/xe_vram.c
>> @@ -229,15 +229,17 @@ struct xe_vram_region 
>> *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>>     static void print_vram_region_info(struct xe_device *xe, struct 
>> xe_vram_region *vram)
>>   {
>> +    struct drm_device *drm = &xe->drm;
>> +
>>       if (vram->io_size < vram->usable_size)
>> -        xe_log_info(xe, VRAM, "Small BAR device\n");
>> -
>> -    xe_log_info(xe, VRAM,
>> -            "[%u]: Actual physical size %pa, usable size exclude 
>> stolen %pa, CPU accessible size %pa\n",
>> -            vram->id, &vram->actual_physical_size, 
>> &vram->usable_size, &vram->io_size);
>> -    xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: 
>> [%pa-%llx]\n",
>> -            vram->id, &vram->dpa_base, vram->dpa_base + 
>> (u64)vram->actual_physical_size,
>> -            &vram->io_start, vram->io_start + (u64)vram->io_size);
>> +        drm_info(drm, "VRAM: Small BAR device\n");
>
> Not all Sashiko comments need to be fixed if they are not revelant
Agreed! however some of comments provided by Sashiko's are more 
relevant, based on how you look into right?
> Is the prefix necessary? Do all the info/debug logs follow the same 
> pattern in xe

I'll remove VRAM: prefix tag, however I can see prefix tag in drm_info 
in xe driver as well, case by case:

for example:

503:            drm_info(&xe->drm, "Tile %d: Running VRAM memtest...\n", 
id);
647:            drm_info(&xe->drm, "Tile %d: VRAM memtest completed.\n", 
id);

:

905:            drm_info(&xe->drm, "tile_count: %d, reduced_tile_count 
%d\n",

>
>> +
>> +    drm_info(drm,
>> +         "VRAM: [%u]: Actual physical size %pa, usable size exclude 
>> stolen %pa, CPU accessible size %pa\n",
>> +         vram->id, &vram->actual_physical_size, &vram->usable_size, 
>> &vram->io_size);
>> +    drm_info(drm, "VRAM: [%u]: DPA range: [%pa-%llx], io range: 
>> [%pa-%llx]\n",
>> +         vram->id, &vram->dpa_base, vram->dpa_base + 
>> (u64)vram->actual_physical_size,
>> +         &vram->io_start, vram->io_start + (u64)vram->io_size);
>>   }
>
> Can you please restore it to the changes before this commit
>
> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured 
> xe_log API")

Hmm, Ok, however that fixes changes is having VRAM: prefix tag in 
drm_info, like

1. drm_info(&xe->drm, "VRAM: %pa is larger...

2. drm_info(&xe->drm, "VISIBLE VRAM: %pa ...

>
>
> -       drm_info(drm,
> -                "VRAM[%u]: Actual physical size %pa, usable size 
> exclude stolen %pa, CPU accessible size %pa\n",
> -                vram->id, &vram->actual_physical_size, 
> &vram->usable_size, &vram->io_size);
> -       drm_info(drm, "VRAM[%u]: DPA range: [%pa-%llx], io range: 
> [%pa-%llx]\n",
> -                vram->id, &vram->dpa_base, vram->dpa_base + 
> (u64)vram->actual_physical_size,
>
> The previous logs had VRAM[id]: which was more accurate than VRAM: [1]:

IMO, it's varies person to person, anyhow I will change to VRAM[id].

+       drm_info(drm, "VRAM[%u]: DPA range: blabla..

>
>>     static int vram_region_init(struct xe_device *xe, struct 
>> xe_vram_region *vram,
>> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>>       err = determine_lmem_bar_size(xe, &lmem_bar);
>>       if (err)
>>           return err;
>> -    xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
>> -            &lmem_bar.io_start, (u64)lmem_bar.io_size);
>> +    drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
>> +         &lmem_bar.io_start, (u64)lmem_bar.io_size);
>
> not consistent with
> drm_info(drm, "VRAM: Small BAR device\n");

hmm, will change it as:

+               drm_info(drm, "Small BAR device\n");

>
>>         remain_io_size = lmem_bar.io_size;
>>   @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
>>               return err;
>>             if (total_size > lmem_bar.io_size) {
>> -            xe_log_info(xe, VRAM,
>> -                    "Total size %#llx is larger than resource %#llx\n",
>> -                    total_size, (u64)lmem_bar.io_size);
>> +            drm_info(&xe->drm, "VRAM: Total size %#llx is larger 
>> than resource %#llx\n",
>> +                 total_size, (u64)lmem_bar.io_size);
>>           }
>>             remain_io_size -= min_t(u64, 
>> tile->mem.vram->actual_physical_size, remain_io_size);
