Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C32606A331
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 06:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDwfNvTE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B6C11224E;
	Fri, 11 Dec 2026 06:35:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C13CF11224E
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 06:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796970907; x=1828506907;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TjL3xpdATelYQIM8qdQs9GJidRf/GsKNMBFzT9HXJSU=;
 b=GDwfNvTE2ryAPZ2C9fcz4i39nMyFpr/gsbeCV2dbl15gYBmq5mKYXNQ+
 DydMvU4utKRX+BK7D3mt2wwFnjt5duRAl37qTOOUrvkq1nuXmuxOPTQ0+
 Af7SX4ci/T5gA+xVY1sYwsh9h9cLuKILw85Immrs8rUzgQMPgnridfJUW
 7dnd8ZGazY+wxGHMILsoxxMzSi/Ak0Iy/IoM1EEU2yqIYSdm/iSI8YtSD
 htSViRDvZPbMrOY/UD8g0gZeO2X4fD9wmNGFZ+Ojcf64xl6sP+PITx9gx
 uwuNSrETxd9pQAngKujhHTApGtWHFqYYLW5GVIr0nObxbshRkZ0P1nl0q Q==;
X-CSE-ConnectionGUID: o2IzczahSuyZIDPRfEBuBg==
X-CSE-MsgGUID: UTtiAeslSO+LHqxVtHQEVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5992376"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5992376"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:35:06 -0800
X-CSE-ConnectionGUID: ebHr2/0MSRKYcvMGaCeooA==
X-CSE-MsgGUID: X+MKgd89Q7+mmQ7L9uTyCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15586779"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:35:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 22:35:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 22:35:05 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.2) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 22:35:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BSo8SkTeXf/DfhmkXgSYQVn241MM7CItgGET+Si//noRwPk450vuNqPDhLjU/YX+AX31SCWuIl5AXBE2bilm2Bq+22Pe941kAfds85GU11arr/g4xxYeTiUCIcLoDJtUAGbXNKZnrfIDUGoVwhrf5+1HFMGTGd0f+dFG5um3voM/JWXAElR/mKnwxtjLpUkVJv6ta3AufHaFvkOUQ/Efu+/0UCRAi5WM6k+BjZOzmteJws1ZFOvMZaYlJXdrg8mALKHCbiodWp2/D/1uv4Nc5HLWBwhswXAJbz+dlri3iLfphmcMSHFX1KHjkfSxnDSEQzORRI9DTkKLdHupEsNcaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TjL3xpdATelYQIM8qdQs9GJidRf/GsKNMBFzT9HXJSU=;
 b=ZTZHeDUQ/zF5wduTFDBQVEgj8oNRjts5AbV4ooQyHW+zvMKg3s8w3+cdQrbYaMPvoVz4YP8e8vUfnFgExehNdiTOWcgixb6Z8tfUbpVDphx80dYUK/6jiOcajKLEfENeViZ+ONDhcXpsRrQ6q82N5pByswM08A8ji3DqaHAl+jDZTL2kOFJnulgtcMBNmQ5VCZJinLQqWUbRIE2dC2IwZM4QPW9FlduOWNbKi5PHCdOamz/C657Iz8TZ3wUjp/0Vhs2XiCHNJso8s7+tnaDalaudtkzfHx+XkItd2qtW174dBUfHKTBa66M3KrQVLL0a+bho7llWLuRN6lcuFEmc4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by CH3PR11MB8749.namprd11.prod.outlook.com (2603:10b6:610:1c9::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:34:54 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 06:34:54 +0000
Message-ID: <af6bfe7d-c7e2-474b-963f-a35e3303707e@intel.com>
Date: Fri, 11 Dec 2026 12:04:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] drm/xe/cper: Add KUnit tests for GUID uniqueness
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>,
 <raag.jadav@intel.com>, <matthew.d.roper@intel.com>,
 <daniele.ceraolospurio@intel.com>
References: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
 <20261130140815.2227101-8-mallesh.koujalagi@intel.com>
 <fd977d77-e724-4db5-aa68-c2d060e1f350@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <fd977d77-e724-4db5-aa68-c2d060e1f350@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0105.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::19) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|CH3PR11MB8749:EE_
X-MS-Office365-Filtering-Correlation-Id: b4c6c977-e8d1-4cb6-b1ab-08df5750ddf6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|261022113327099003|56012099006|261021121427099003|261022075727099003|261009223027099003|261102123227099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 2G5lmp3id64+fHmtf89t4BDv2s/MTHpo4nH66px4BoS0W8ZwytE6TNpNLOiCG6PnT6QN2UeHSsZKGRXh5HZRGHYwyEY/31dHjS3awPd7JH15dUtKJEkIfLTTItM42bGNwd75z1Iu6sYlEWV3PCW0mjcturvi9Nqk3to105QGpUO6wLIW8VMqyG4x+1Lt7JWF+8OsChli2BBGy8s642fW82UcG7wE28IIzHBUvfNvaHDk8QS/jTekPdGtT+VpO4CjNeWoNSXNQY6T24/cKOkJsF3qY1lcjY/qFOp4zwJu74JerNtOs1ImLbOHRd5h1VIJTkVijLpZZ+v/6ITW51Ehwz7MYIEZ5ZYHOmEjWunvyMEyixz31o5ZIVH2aSbai50JLjbZPe1isLs6YQ3pfR3jbGQVvcOaGxstw1Sz3TM5P4/InIiDhC5j0eFOt/EhwNIwhJW5xlQNN7b2mD1Vu0TeS5Mp/bG1mXk9+zu7zTDTKf8Pq+dEKyZopYIhyb0afchzStLad0kddS0/GF5IgJCJbFFfOkf4i2XVfYdp3FOs/Yt1PjAjVfbYVVPH4+1ESQvn/5LUuGF2+9UyCllMIH+GKpMeKVjjikv8oQ8g0Y5TWaGHr+bwtz0cHHQKFYAdAHR6rVvnrcWPWtVkwTd1wWpAUiBDGS1C6hKxtKD3PmaZmlQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(261022113327099003)(56012099006)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2EwSGdpSnNNNmFPNDRMenVYZGRtbzBMR1dYY25iWE83RVVMNmY2S1V4b0ZE?=
 =?utf-8?B?eUMrS0swZjBOZ0NDR3pjeTVyYzd4UlFJZkJyRDliN1lhMFVyWGpjcGFMVE5H?=
 =?utf-8?B?Q1FLN2diWVRMSTlrNVFQWEtwdzE2TFh5dHM0UERaYXM4cVFjYkszK2pPSXlr?=
 =?utf-8?B?cG4zRVZ1T0lscURFOFZldmovejVkNGFkdVRDc000dTM3anZJOWhVbHB5N1dq?=
 =?utf-8?B?RDNlOCt6SXl3QTA4V3lyMGY0NUFVVmtDVzNxbk0rdGJBYVBYMkdNaFYwaWtS?=
 =?utf-8?B?Z1dGU2hDdjN6cHhwTjI5cTVnT0tDdGkzMGV6WVl0QUVSb0tzUlp6MXpPejRO?=
 =?utf-8?B?Q3V4cXNvNHVHR0pZejQyajhkVVpKSmtqdHhVQkhZS24rUHZ1ZE1WUDZDQ21j?=
 =?utf-8?B?bmpyOTlYZWNWeDB0NE9zMmRzWTdSMUdsVUZhdEtiNmVnRzAwQVJDRmczdHAy?=
 =?utf-8?B?UGhWbEd2ak1QMkJIUG5qOVhPS2t5YVJaWXI2MjErR1htYmxKVUp1dDNYU2dJ?=
 =?utf-8?B?bUdOU2lyL2IxU3FMOHYwWHZCbVlXcXFBMUFnaG1jQjBHN0d0YWNiSE9ZKzFs?=
 =?utf-8?B?OS9sRURZRERVNVMxRkV2ck9EK1RHd09RdkJ4Y1ZwMHF1SE40OUkwTWpYUWRF?=
 =?utf-8?B?cUF2TUJGb2MyNjVRSkZVcnpqaU5XOW1aVXRpdVZZbS9xcWN1WDhrQlg3YUsz?=
 =?utf-8?B?Z05idjRueHdCNlNUbjluRVJmRzlRV3YrMFAxTmttMURzTGNXNHdoakdpaTQv?=
 =?utf-8?B?RzlYbE5YVjl0S2pvVWZqckEvd0xtRzBTMTNVeSt6Y0JDdTFUdElzNWpoRlht?=
 =?utf-8?B?bjNTdTVKWVoxR1RDemVLdkdPbmJoV2k4OFQ5eU5mUDAzUGNGZTJYSkFnUVdu?=
 =?utf-8?B?b2tKVzFkWkNDZlBGUTN6UnpKSUk0alRhc1pUMFlNK3BHODJReWZ3c2wweWRD?=
 =?utf-8?B?Y284NHM3OVhMazNsMnRPSjBFL3hMekM1K2ZhMFZkNFJ4NTJ3QkZ5ZUltdlAv?=
 =?utf-8?B?cm83OWM2dGhLZVorbVR1S0JvR3YyYnBMRHlDTENMWnRwUVUrU2pNSm9Ebkwr?=
 =?utf-8?B?Wk4vMm81RW9pQzRhVXZ1d3lqbmYxeE9vek5hMTlSRTd5T25lSW84Ly9jSnBj?=
 =?utf-8?B?NXhKSytNbjdJOCs0WURETm1SK2pPb21hT0xuUmExampSd2Qzb3hkT3MyOUcw?=
 =?utf-8?B?RitlZWtDZmJWd2dFcnpVN0hGbW5uZGlvTlFyRHpIc2hrNERuUk8rN01qNm15?=
 =?utf-8?B?bnowai9vNDVCVnRzWkFSODY5M0pnaStva2wwMGdBMXFCQ3RzRGJzM3RDWGJh?=
 =?utf-8?B?V1hlMm5FWXk2Q3FCbW5LTXl2SnU0WnhlSFU3cDAxOE9xd1JSSU5rbk5FNy9O?=
 =?utf-8?B?dlJtZkxjektRZGo4a256UmEzazFuYXhWOGpWLzQvT053ZzdvSGQrMmRVcGVC?=
 =?utf-8?B?TFdpV2tRa3BWRWF6RjI1b1RITEF5Y3MyK0tOemRTT005dU1YaVVhN3pxTW1F?=
 =?utf-8?B?aVIxY0lDTEovQStjNlh2T0tUSk92c3VZb3BQVnRxK2JRY2FDVDlxTXoxdmw1?=
 =?utf-8?B?M2VkMXo1ZElmZi82SE90OGZOeWh5NFErcVI0WGl3Q1JrY3h4UllPbUFCcTJn?=
 =?utf-8?B?UlN1dlplZXZPQ2JIM3AxVlZOdFVZZ3BvWDVqdjV0RkM5Mk8zWXFrUmlrUmho?=
 =?utf-8?B?MlROSmU1VjN6bjY5anFVZm5LSUFOd0NXeVZIeEZVd25peTNWUmNxaEtPa1hk?=
 =?utf-8?B?SjAyaU9XY2Q3U1VpR2RwZnNPd0tBSmVOeUNMb2NYNHpOeTZNOE90YWZwWU1j?=
 =?utf-8?B?K0s0OWR6bUtDMml5a3c5TkJSSUF1RXEyejlRcXBkbzEzQjJEVGVWMk9yMk96?=
 =?utf-8?B?Y25rK2NJWmhKSlJHNWNvRFN1WHJxdnZXcS9FcFhCTE1YQVMyVEFvQTNtMnl3?=
 =?utf-8?B?eDByYUpGQ0Fxb2RoTjRxTUFGbFN3TXB0c2d3ak9DVmswd0NjMTFzQVpkM1dv?=
 =?utf-8?B?eWpKK3oyazRQNkhzckdPbm5SaGN1S3g4dk5vdzJKMFBYTnhUTEN1ZlVkdTRF?=
 =?utf-8?B?amxFQVJpQW9PNkZNamNiYU5ZNjRuUlE0aS9SRFRWTHVUTzRNSVVvVHVYelNJ?=
 =?utf-8?B?RHVNN1lUS3dwNUtFcXBMN3AzWXhPZDNqd3NMTUgwamptT2ZpVG1FVFMwcGNC?=
 =?utf-8?B?NVpneUZsL2lJZ04xT3FrNmx2RVZuNkdPYkZGYUliaHJhVVlaVjAvbDFMRE04?=
 =?utf-8?B?Vkp2a3YybXQrU3hjc3RDYWJRaDdla1d3dkxHa0NSdVQ4a3UyUEdoQ1ZGb2ZN?=
 =?utf-8?B?L012cG12Ti9Bb0U0VE5INHVnRTc4UXplK2RvajlrdTZTOTZFZk1YSnJtVGF2?=
 =?utf-8?Q?158jnUsEte7yRJzo=3D?=
X-Exchange-RoutingPolicyChecked: VJIM7LhmWKTWB9H9EczaoNBK7LuZMkUUi7KuYXmkBsKvcLnA30Ja4ZIZLvs2pypW4mw57E/alEZ4iQ9C2Bd22eZoVlOTNoOYQyuYN7Kw+XQEuMcqL9q6ANZ4M0VbEQ36/vVniEQfKCo98INpROzIgmVr4B191fSs6U5LxoXm3ZB0Vrah3pLZnFtof4w+Kc0qsA1VObSkRLeJbPNFIwSeEADAtllWGvvKUPkGJT3ymerHnmxBnGDZTXya/m4q1mdUjIjcQOwniEEA0aa/oYo7Cw3AIQOglcRbWz2aj8mpy0v7yZMtBx6Wkg9Ngh8l8F894FyQELrL8U5utRFpalZkKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4c6c977-e8d1-4cb6-b1ab-08df5750ddf6
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:34:54.6527 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p73wRKF65Io2yEagQbaeQtG9rttJbELI7zycPVc4FfnKdWpD8yb3OimA1DyQreT25eRWwHpWovcR2FRz3Y2w8LoQdwxaEHdXfPs9CcBuC08=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8749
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 09-12-2026 01:09 pm, Nilawar, Badal wrote:
>
> On 30-11-2026 19:38, Mallesh Koujalagi wrote:
>> Verify that CPER GUID entries have unique PCI IDs and
>> platform GUIDs.
>>
>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 21 +++++++++++++++++++++
>>   1 file changed, 21 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c 
>> b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
>> index 6376f9e91d7e..c28df26cc10e 100644
>> --- a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
>> +++ b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
>> @@ -62,9 +62,30 @@ static void cper_test_guids_have_pci_id(struct 
>> kunit *test)
>>                         i, xe_device_guids[i].device_id);
>>   }
>>   +static void cper_test_guids_unique(struct kunit *test)
>> +{
>> +    unsigned int i, j;
>> +
>> +    for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++) {
>> +        for (j = i + 1; j < ARRAY_SIZE(xe_device_guids); j++) {
>> +            KUNIT_EXPECT_NE_MSG(test, xe_device_guids[i].device_id,
>> +                        xe_device_guids[j].device_id,
>> +                        "duplicate PCI ID %#06x at [%u] and [%u]",
>> +                        xe_device_guids[i].device_id, i, j);
> This test is not necessary as pci ids are coming from CRI_PCI_ID.
>> +            KUNIT_EXPECT_FALSE_MSG(test, 
>> guid_equal(&xe_device_guids[i].guid,
>> +                                &xe_device_guids[j].guid),
>> +                           "duplicate GUID %pUl for PCI IDs %#06x 
>> and %#06x",
>> +                           &xe_device_guids[i].guid,
>> +                           xe_device_guids[i].device_id,
>> +                           xe_device_guids[j].device_id);
>
> I think this check is also unnecessary, given that the GUIDs are 
> defined by the specification.
Agreed! if it's guaranteed then better to drop this patch.
>
> Thanks,
> Badal
>
>> +        }
>> +    }
>> +}
>> +
>>   static struct kunit_case xe_cper_test_cases[] = {
>>       KUNIT_CASE(cper_test_pci_ids_have_guid),
>>       KUNIT_CASE(cper_test_guids_have_pci_id),
>> +    KUNIT_CASE(cper_test_guids_unique),
>>       {}
>>   };
