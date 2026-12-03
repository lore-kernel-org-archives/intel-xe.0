Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364FC606A338
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b1WceK1t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF39210E0A6;
	Thu,  3 Dec 2026 06:44:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C9C410E36F
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 06:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796280270; x=1827816270;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=u/q4S3Tgd02/u6460ZP4NJoI61SbU8Fv2WZGr/8ooSg=;
 b=b1WceK1tyI/qO6OPGjtd8G6D2gYHcBsCPV29RmYazDABb7BJ1+xDtymh
 0D6h3yKmPkqX2JQJr7jhp/GyT6aKb6bMJ0Mi88PL14seSx74QLbFDiChI
 2gewBRL/SpFRYYKesPPJAP0MdfP8/8u3wL7beyAsPJ8nYq5zhNZWJe9Iy
 mO/r3ovsP+UMHxglPCiN+j5OVVA+kuVmOQCIp0vj+3PGy0tKDNGUNtmix
 9re9XEZlfg/WJ768Mx/Y/ONUVDKCJiaP4PoevwpaawuT/5CVo9hEaeRqX
 3fFhwKR1wjErvWuXfHnOmwsi0fDDv+gwu9Piv3e6UCojC7qgRcrDhmeRb g==;
X-CSE-ConnectionGUID: PYy8q08jTomA8ZTM0EF2wg==
X-CSE-MsgGUID: brJlEQ7jRTSNM+4O9HyAuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5073844"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5073844"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:44:30 -0800
X-CSE-ConnectionGUID: smhjeWVaTBub4ka9k+2olA==
X-CSE-MsgGUID: ZooxaDRISK2vTg6R4t3YqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13976407"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:44:30 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:44:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:44:29 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.17) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:44:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u9/H/4Tgr3pyFKC5LjgIk4iT+itNXD9J3NY+Pn8lz476u+uHPqZtyr56jlKPZaJqzM+WYW7IfqYOgDMtFwYNESkaIKRLDRyJP8E+cufePrIwez8MQzDSc2FVQh/uzf4wmLgA9BlWKZu5LFE4e7R6lkYpwvn40ITT2hol3FPrtqcfzqSLp1VTmj+Q5kO0ZMO8R1dsFxrXcHT0Xbtjhwjv/O+BhNgFKb97G8W5MjH+6L5x8lS7K3a9li2iFaGzCDNyujpQ+GLq5/eQxny838MYPJ98Iqe36uBtnsRemzz658OJqsxfbGPiRtTdXd0IqddS5K7TzsmXCKyMvMPW2a0XnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u/q4S3Tgd02/u6460ZP4NJoI61SbU8Fv2WZGr/8ooSg=;
 b=WQrvnlx/RT4zMOb6GTLaLlFmQZCUOnulfXdhn4lUlSLMx6rnFKwRNhxyxEg0H0J0uqD25oYawCQNeDfqw/NEd8cD6mhSflto7Ji6tsERnK9nCl7snogv3P8Sc9YL8rM9AMCKEa0W3s/i/1c4UH14T4c2pIUxNQvluRCcxgtvydXYMK2pmexlPq4xDo32djlKycdGYI45iSTWkaesd8BJK1bSWqOSggw0s1pSJ/gGx8fOoony2SBCastFk2WeaVqWL3vAN+4sr6AtpyRey2aZmEbFHBB4dq3IeZwIZT62fDiMkLR0702ucd1NUMgYTn6fWMS2gdSua/LpSs3CNh9U3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DS4PPF821BFB4AC.namprd11.prod.outlook.com (2603:10b6:f:fc02::37)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:44:27 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:44:27 +0000
Message-ID: <a7d68532-20ce-4b55-9a3c-e6fb60eaa299@intel.com>
Date: Thu, 3 Dec 2026 12:14:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/4] drm/xe/ras: Add helper to check hard-offlined pages
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
 <7d334f9d-8bf1-4a3b-885d-4f2702aa0131@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <7d334f9d-8bf1-4a3b-885d-4f2702aa0131@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0348.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21f::6) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DS4PPF821BFB4AC:EE_
X-MS-Office365-Filtering-Correlation-Id: 58d3927f-0918-4eec-6359-08df5108e037
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 0Wlfv0W0HXGXzjqd+tO2RU0ZQFq+YHyhUjov2F1R/P04rAFDHVSxqOFDc43+kEAdDF9zIUySgcsCalExZh8AUqaLYzbEOVp+i8MMF/20KvsFLytYvuhlF3PztZ7kIzYP9vmXrRU3ZMVnsrdFZYrKMA9jdRPDrbjZT+wmGaGQJZgP+jTiOLR5v14vZgroKxZlFK429cmjJu6xzBA1k6J5JSxuWJUvXW9v7s0KRZIZXttsVXhB18jsO9G1LTOT63KJI8w35jospDYTL1d/oqmo//pJiMzTOZzj7N17FCSWPUcwsV0cXq62xNiErLlc2FsMtpK7BdsdkJbez/KX8XFwVmv82iukee0b9Ciz/fi6+sDtat0sPs2BKmGGhrfuD78FftDIpQIgjOqbAbktcmrcsvUfdgMXqhUNRXSAiX6w1IX59vbEIUKLHn63W+p9mDSkAKi15nECVvfveWc4ctudhuXZKZ4RgMNiobKsp4cRWCTAomRMNd9ysBCSINrcL20bkOBy2Ny7xmWOyixLsC5ACDWzrIKSMv5jkCo7PJTXcqouGpXy2HNs81wtwS6RaWRiHoHdztqAG07XE0F/dUdgsaO+yN0Qb8av5JpXlo++k4daBQJ9Z3JqeIoOCKQTDZwHKI6zRZPDmwp4A4U1/++zqZtPq1P+R46q+I/05QCk7Ro=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1UyK1NHc3FscC9TYVd3Z1d3bDFKd3hCQmcyNlJHbFVqdFdkMXVQRitNaThp?=
 =?utf-8?B?VHVJem5GVUxFMHhFMStDRWdtRlkyb1FZSCtOVUhEcGNXcWZWOTl2dTYvQkNo?=
 =?utf-8?B?N3pFSG84bVpUUlk3bm1jT2wvaFFSU21NUDlKOTFzbmhpckRUc2EwZ21WYko5?=
 =?utf-8?B?ZTFxVnJsSCtUelJuSjdteC9DL3BYOUh1WGdGQ25VRHZYY2hXUkgxQlNqeDJn?=
 =?utf-8?B?TUFuVHl3amZSVVVRTjFObTJ5bXIzQVFHYWNEUkVRSmVXNEJ4d2tGM2RIUG9X?=
 =?utf-8?B?L3VxWDhweUJ3NFRQcDVVaEpEMzNwb01wTmtRZ0FGQUh3bEhBeWtxM1dYV3JH?=
 =?utf-8?B?NkQ2Y0RJWGViVWJmTUphbDl4RmZMMzIvYWdhWFNSZzhWbWxUb3Zra3VkRGtk?=
 =?utf-8?B?T0tmS0J2dHZ2MFFrVTBsRS91S0NqK3IwN1VKRmxJMkxhRXJmOEVaL0NVMjVC?=
 =?utf-8?B?UWRaZ01nNzNiNWY0dEUrZGRFRG9WMHFUN3M4NkN2T1BqdVNJekkxMWVXeWNX?=
 =?utf-8?B?VG1oZGduRDBJQ0RSbnhpYU53eDloT1RkK001cmxKdEZCMXl5cGtTZi9hNFo0?=
 =?utf-8?B?SllxMWNmSTJiWDNQNXdtR3RsUGRnalFPNW9OdzN4MnJjY2N1Wjc0NTNLQzlH?=
 =?utf-8?B?ZnBOc2FyNVhGbFdUZ3NvTTNaUzhaNjhxQytZTnl0NGJuN2VLY2d3ZlU2U3Na?=
 =?utf-8?B?dk9zUlpLM2E3RnNNbXB5YUtzOWdFZ2dLWnlUYUdlR2VmZGFwQkRSdUd5L1FS?=
 =?utf-8?B?aWhDMXNzVUFXYjUyMnBnRFFXNjg0ZFhXczU4YUFQQlJxZGhNcmRJL0h6bm1p?=
 =?utf-8?B?TmhJZm1wU2g2dzlCdkpuNDNkSG5iMFNDd2xqNkxwOENvT3dicU1JdFI0d1dY?=
 =?utf-8?B?WTJuUDhmV0NSV3YxY1ozU1BlWnhiWG5LbUZ3NTg2cXBXeGJSOTM3NU9XK1pZ?=
 =?utf-8?B?b3JLWEMwQzRHYnFCemhDMU15NVpLUkJvc3Z6UlNGL2lobWhtbzBYczRWUTBi?=
 =?utf-8?B?MTBrTldVMVFBNUl0eW42eUJzcVkrQ0RWMzB1Nk9LNGNnZXA3K3o2anZaMkor?=
 =?utf-8?B?L3J6T2plRnMvSUtLbFlXNTROM0Q4ZnB5ZldCVU5saTJrWmU3ZWpkWjFWR1hX?=
 =?utf-8?B?K3pwU0lsMHIzMXRjRDBYYjVmYmFGSE16dCtjMGdPem40RytURkVud2haVXo2?=
 =?utf-8?B?MUlNclJjamUzR0NkcmdmZE9tbnFnZ3F6NjZpTE4xc1dWOVprOSt2bUtOVnFP?=
 =?utf-8?B?VVg1SDNMS29EVmFqZFRWWjVUMDBaWk42b2xNSXZXMWlFaEFQSjFhNjlXMGkv?=
 =?utf-8?B?d1VzazJjNEFsWk1yWklXOWxFTE1WREI3UEFZVGdsU1pFREUrdjNTTkMycTZK?=
 =?utf-8?B?a0lOcE1PVTZ4ZDRWYWhtWjhVRmd5T2FNZVdQUk5DOEtuQU1XZUhiSGg5VXh1?=
 =?utf-8?B?UjhtWGsraTgrdkVDME1FQkJ6aWk5NDZ0eVhhVzBQb0x1L2NTbUxvNW1LeHBS?=
 =?utf-8?B?Qm44WlFMcUhzTlNqU3VEQUwwZzBSb3hueG5GS3pQSllDT09OYVl4MzVENnVC?=
 =?utf-8?B?VktadkwrOWVLS29OQjAxRDJwMzllUnNrY2syMitwdmRGMmZLQVUzV0RoWlI1?=
 =?utf-8?B?RENHMlJoQXVUTFVtWkkzeHFucC9qaW9WMlA5ekczelVFcFNDNi94WFhFS1E5?=
 =?utf-8?B?YVg0eGRZWXhqYUhCRkNvNnZUQk1PZHdrYmlqTldxSGNvN0F0R0JTWVljQmp3?=
 =?utf-8?B?cEhOQndHWi8vUGRuRHNFcHpiMHVnOWdjNWl5RE54ZWpabytZVUdEUHZJVS9T?=
 =?utf-8?B?d1dDSnIzdURWOU1kZGdvOHlReFZsYmo0dUM4YnpJeTlSYWwzaUV3OHhITU05?=
 =?utf-8?B?L0RTazJDVElLQktZZ3hueVhQWFdobUFPdTRKY3NwdnlwNHU0eUVQVGhHMktZ?=
 =?utf-8?B?SGd1U3JmQWp0QjhTSnY2eDJaNDZyVytrS1VUUlNneEVwZCsyaUI4TXZCSm9Z?=
 =?utf-8?B?NlI2djIyT01id2ZZS1RaNm9CTGJrNENtT0ZOdHZ1ZzFOWG42RVlpeGQweUtC?=
 =?utf-8?B?UlBSdG1YdHh6aUhEWTBtOVB4YXNQWjdlT0dMZjR1WmdZZ0JPaGhmRmZOb3o2?=
 =?utf-8?B?Z2VXQ1ZPWEkrOTVNZHJIcUFCbUdzc3liU3g2cWZSMTFyZVh5a25pd3YzQWZM?=
 =?utf-8?B?UUVHbEZ6eTRvbDRGeHFPM25WMTVIczdXbGJ4bVl3bGFlaHNCN3hZVHNIcjM2?=
 =?utf-8?B?SDAzbGs3YXhYNjBPcFhTSkNCQ2NqZyt3dDhXY29wZGRSYUNjVUFVbzBCRUV5?=
 =?utf-8?B?STR3cmdhbU5KM1ZDaFpWQXFta2J0ajB5TEl5ZjV3aXpUMkZHQlpWZW1zRzVE?=
 =?utf-8?Q?ILPR4IzgpU/6gKCw=3D?=
X-Exchange-RoutingPolicyChecked: KvVfNiO26z3Vmm5eZgnWa6D6HaQuyqbui3aDPnQlLE0Ht0Kd8ZynrJ+VjPhmlaI8M/Zaq0KRrdZMvMYKezw+l7Bzug3zxcEWHn8gUKuJo9WNOf8LrVxIz9mXQ12A9KsTGP6CoW7yr6Nat96APWqiuFI4dgiQuFvXhn6hSVNWLx1lixK1cPfd+zz0H4IfmRbK3RAVs5O2k4DktYSt2aOXxPNNIjvsJyuYBIytRIs+luTIDZPx+5eLQAvDnBBPjZjRPnCw7fcGg56JUIMg9U2RKyHHb/I/KluwaHTsYYfK9Rlm9w2rgy35/M1a7cQDh2SfPHFjPykaxHRFOs6XMWpM2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 58d3927f-0918-4eec-6359-08df5108e037
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:44:27.5964 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dgxSNvLIEEr1wCM3Aj3GiWFMImUYmdgBvGhA5XeuvZ9TYyMsb4dM+kUjCaHTEkdgePniJGAmH56euJ115oa0roCHzhmqdrOKXHFR5mMf54E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF821BFB4AC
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


On 03-12-2026 10:59 am, Tauro, Riana wrote:
>
> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>
>> Introduce page_is_hard_offlined() to encapsulate the lookup of
>> hard-offlined pages in the offlined_pages xarray.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>> Co-developed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++--
>>   1 file changed, 6 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 57d3f4b92fad..6bce682c32d0 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -254,6 +254,11 @@ static inline const char *comp_to_str(u8 component)
>>       return xe_ras_components[component];
>>   }
>>   +static bool page_is_hard_offlined(struct xe_device *xe, u64 
>> page_address)
>> +{
>> +    return !!xa_load(&xe->ras.state.offlined_pages, page_address >> 
>> XE_PTE_SHIFT);
>> +}
>> +
>
> Why do we need this? Isn't the current condition enough?

hmm..

The current condition works for existing code in handle_page_offline() 
which is not enough.


I added the helper function because the same lookup is needed in a few 
more places

like send_page_offline_cmd() and handle_device_memory_errors() etc. to 
check page is hard-offline or not.


This helper avoid duplicating the lookup and make the check in one place.

Thanks,

-/Mallesh

>
> Riana
>
>>   static int send_page_offline_cmd(struct xe_device *xe, u64 
>> page_address,
>>                    enum xe_ras_page_action action)
>>   {
>> @@ -311,7 +316,6 @@ static int send_page_offline_cmd(struct xe_device 
>> *xe, u64 page_address,
>>     static int handle_page_offline(struct xe_device *xe, u64 
>> page_address, bool notify_fw)
>>   {
>> -    struct xe_ras_state *state = &xe->ras.state;
>>       enum xe_ras_page_action action;
>>       u64 addr;
>>       int ret;
>> @@ -351,7 +355,7 @@ static int handle_page_offline(struct xe_device 
>> *xe, u64 page_address, bool noti
>>       case -EEXIST:
>>           xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined 
>> page address 0x%llx\n",
>>                  page_address);
>> -        if (xa_load(&state->offlined_pages, page_address >> 
>> XE_PTE_SHIFT))
>> +        if (page_is_hard_offlined(xe, page_address))
>>               action = XE_RAS_PAGE_ACTION_REMOVE;
>>           else
>>               action = XE_RAS_PAGE_ACTION_OFFLINE;
