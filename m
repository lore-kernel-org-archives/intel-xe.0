Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206B8606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 11:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IQlDg+Jj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D895A10E8F4;
	Wed, 16 Dec 2026 11:42:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60A2410E8F4
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 11:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797421372; x=1828957372;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=eQH0j2NRG1nJJg5ASWuRmM+nzNJ+upj5/4eN9QgnmQ4=;
 b=IQlDg+JjNaGNMh5EG8NLG2gefDrWr5V7zLnPSVW2gCK/sU43VYxbhcjP
 +CEgP7NYYUrBKBqGnmk6vo6PcFhqxTaD4anc66w0EI1/tn5T1ZNFbwZd9
 qOxVUZz7KBdiD9ETWtiL/8fCav0U0Kgodg+g+lUJmeuulT6ENU5gdq58n
 cX/fqtiMCk9Y8PuL2ivC74Bhl/W0/4pJbH6G8kA19VCGPHR7+BV1ueDsO
 Q5OLFPoKZ4cV0fSVW2ITN3kVDVJ5bIfWBhA29z73k78qO38b5aQFpG2VD
 6KUXYOBm+61o9qKgs8C8a90rK5+EKquF5jbcm7IAq9J5YApvo1OPNT7NP w==;
X-CSE-ConnectionGUID: NWwQcJD3RLOZZkEr7sChvA==
X-CSE-MsgGUID: UgcaqkI8T1CZeaqxwaPdnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6392583"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6392583"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:42:52 -0800
X-CSE-ConnectionGUID: i0radlVtQxOCiPF7duQ4Cg==
X-CSE-MsgGUID: LCMEtNuHTqql4vutWZzFnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17271203"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:42:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:42:51 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:42:51 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.55) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:42:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=da8bAFKkmPy0xjvzEQiDrBEbraNjmRdAnunWm2loAReivJXF9R3Kp2J/BB4hlIryyXow1dqi5LqlHcIYao0xNsTL+w7W3NzLLxIdlP8en+QYM0cCKzOpe0HfYvQvfnTjh+/PWVtrwYS5jzErI3MUmihmhQjfWUpk7h2kFkRxjp0qblhE2xqVkYQBQA++N10midXiEY+vq+UY8NN+YljaTAKF4NPAoR6vX17fG4ZMd/3r/CP4I15Wt/5cwNhCN4Boahe15iCrf90deDW35xs1nFsleEiVMSBYd4h5lzklhH4KMMAvvZSdLv4HeiV7TgENINts9S/ptj5kXMK87kXwxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eQH0j2NRG1nJJg5ASWuRmM+nzNJ+upj5/4eN9QgnmQ4=;
 b=x7C9WFYRxQWVUPHAKqX0UlSpnzR9opURJTqwVSmrgGzl24+TNyK/Kaou62dB1gk85suS/MdbEqVch1y2WJza+XYfQo0mz2uO7l6GtLp+yVPq30V49rRnHSo5Rn2CXsrBI9NHNX5jHTG58lkOevoJMv4e+pF9GcTP0krmj7irELte+3IlAoHYXAqEmRPOn1FmYYJIrv+RmcR3OeGGJNLTdmfyeOYbpwLO2fAYr8PRg3FxH3jvlH6En+AbeESj2BYsA14Hajojj6EIH7tW+3/mA8HlyveW5YhgpXLrzWOBlEHjb+fjDaTfeK+dz0N5+R2E5YpKz09/Cb74CrS8EbeJkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by LV0PR11MB252462.namprd11.prod.outlook.com (2603:10b6:408:605::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:42:49 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:42:48 +0000
Message-ID: <ffa96b63-3316-40fd-ab2f-e01713df58ae@intel.com>
Date: Wed, 16 Dec 2026 17:12:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe: Allow overriding Ocode firmware file
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <ayaz.siddiqui@intel.com>
References: <20261208064452.2433083-2-mallesh.koujalagi@intel.com>
 <ayBiKwnLdhQ6nGSM@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <ayBiKwnLdhQ6nGSM@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0280.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::18) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|LV0PR11MB252462:EE_
X-MS-Office365-Filtering-Correlation-Id: f3a68e91-ab13-4e66-52dc-08df5b69b567
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261022115727099003|261022113327099003|261022075727099003|261028144727099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: Y6QwD+LfIz/Vtyqgd3KftxAJGoC6rCWiiEFXDvtDN0anc99UyQJQReS8JxM5448ZajzPXbbhHCX+kqejMLCD7SS0VpeygLdNdhTLBQXFaLYhScK5vfXgNAEfgZyTkSfD0CVA6F0ZugvBH79ziSIBnxElHLQiB8cAAI+7vlaHwT2IzTaav8jM/egDVMXIQJBTtU8FtUTQ5UGttDJ6eEYhGrXJiWNsVBxKbKdxJSRPPE7PuM9SAMPsbxtnqxxhfNUNbhNT3+uwg3spHfyDTS4b463dpdILAS0w270o7OO+I3aacJVdiW/m+DYsUPM0fiZtkUQBku3aMefYPkAEQdi3YkmCBHtYIk/leXiTrfQImWe5ujGShl5wMHwGI5kTBWfKDN9WAAkQTgsbY0QbjkU/2sXQg2vW4lFPXRTh8awT9v1Mn0aAVnlaltVQQ/7EL/B6CoId81K0lxoUqvvjcoIaiHJppd9DBiAGaExwEVQPpufPzUrPB9nVV6dlGFu3lLNnQD5Cg+LW7V4ZMoaclk0boX9oETm4qbPOhvNVpbm04rZ9e+cqk5V/9jrBqvglvpCaulQvQymTKRuwZViHI22Gn/h55UWt1Tyxf8fdE6NXqmLFQSXzdpmoErlOeoPyJVLxqzN0Zrp6DyCaP97o5IZUB5pBDhk6h/dMgdYpOXxeqXE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261028144727099003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHN0NXViaEZPVWFDeGFIOXFSSU5GcmFJS1VMckZwb0E2WjZmMGZsZTdzZmh3?=
 =?utf-8?B?dWlzdFZxRk92WG84Yzl2bkpHcDhMeGxkb2p3bHFOZGNhd3ZLa0xieklNSDZK?=
 =?utf-8?B?S05HeGVScFcrWEFNWDlicUZ0V01NYTN3Z0g5V1VXdXlTL2dQV0xVMVFrMnRI?=
 =?utf-8?B?a1RVUk12dmVmd2UvWnNmSWZBTHlLaTg4UlRhYmZPRFBnTnR3RC9DWGt4d2R3?=
 =?utf-8?B?Ync0cnZrbzFYNmgydWdSbFU5Y0E1RDE1SDVHMkIxY3NTWHpHazJKNWI0TFUv?=
 =?utf-8?B?SVZRZXg2aHNNZk5CYkJscFN1THFsSFV4UHBNaGxSenJKeVVPN2t3cmNud3FJ?=
 =?utf-8?B?TS9obXdvaHIxc0tEMndDQXNkUzhSME9mcEZLSjI0Y0FWM3F0Rkp1ZHJLYWt0?=
 =?utf-8?B?S3JmS2RVcEluQTh1SStHOWdGbEdmWmxFTUozbzhFQkloUURIbDI5aXhmUUVp?=
 =?utf-8?B?M2Vnbm1PT2FLV041MFd5SzN3UDg0cG1VQ01KSXQ2V2QvZWxEZ20rWHFxZE9Q?=
 =?utf-8?B?cGVzTTNnZ2szMzVNdWdKOVRSZnFFekZFRTRZNVNma3lydVVMcE5nVEJTVDRS?=
 =?utf-8?B?Y25zZENvMkxBakIyNGc2Q3RUcXE1SUp1RkIzOXUxdUVHOFBrQlcxZVVtSCt2?=
 =?utf-8?B?WGsyNjY4Tjd4Rlo3OHNxUllySWxIZloyZXhNb3ZmWjFhdGNJMmRLRExTVklL?=
 =?utf-8?B?OFZYaXAzdkFHZVJIYXlqZ0FJRUJiVEl6S0w0MFl1NkdScVlkQm5hOTlhVXUw?=
 =?utf-8?B?QUIxWlAxNzFoQmlHSGtMZ2d4SWNhVUU4ajYzeW85Y1NEaVl0S3JpR0xMT2ZB?=
 =?utf-8?B?MnpBT0wwSUhrOHpCWmVLMHNSNjBDcHFsdDh1WGpMd0VwNVVrM0FiUGswa1N5?=
 =?utf-8?B?cy9kZUNBNEdmQ1ZQdTFNMGtYckl0UmFMM1owVW9wWURpNFNpMGtFOThnOWd3?=
 =?utf-8?B?SHAybmdDZGxYTEtST0ozdCs4K1IxZUdQQkl2RFFzcGFVYUhkRFdRN0ZjZnE1?=
 =?utf-8?B?K1dCYmFUZVdzS1oxOVg1NHhZK1hTZWw5dDY1NWphNWIySktLMW8xYjg3QVlo?=
 =?utf-8?B?NDhKKzdlT1BDL1piQ2pWL0pGZUF0amNySUFUbWczQnpuclBrQXVIUnpCUHRW?=
 =?utf-8?B?N3JtSU1EOHZSQWJRNkU3TXRzSEFZTzR5bHFveGIzc0pJdmozMXByZ0FHazlI?=
 =?utf-8?B?NEtHVTdhb2w1aXBvWEUrRktCdEY0cUFkbXhjUFZmTUZSb2NpYmlNbzJlV2E2?=
 =?utf-8?B?dEg4YXR4U3I4T1pkTmRJaHFxWWNYWkQ3ZDlVUXRnblFUaERaYmVLV3E1T21K?=
 =?utf-8?B?dmpWNFJocUNnUzZzZHFFamw2SEZOcEF4LzNsSzJvaHBjejczZVZxOE9tb05p?=
 =?utf-8?B?ZmMySDE2dzJ3aFd5TEI5Um9RMFNKa0RyZ29mSnB1SVVnVGN4dkY5bFlLMGN4?=
 =?utf-8?B?cTBzWmdmSExFOGJoZFRZWUpNTVBQQVhQNUZUQ0E2VEFhN3VzZTUxRGdxSmlK?=
 =?utf-8?B?cHlwZWIzQWRLRkQ4NzdQVkxLUE5qSlNZZDA3QUJDa25RM0cwTzZJSmE4TUxK?=
 =?utf-8?B?VG9VRzBJd01Edm9MdUdVeUZzMWFjbGkzNXBnam9IRXhldVRJdHhQbEFpQjVJ?=
 =?utf-8?B?SE9EazdZUi9TbDlKK2g2UmsvSmp6dEpMd1pJbVc3Z2xuVzR3SUFXQlpwTDVx?=
 =?utf-8?B?c3FoYkNnWGp1SEFIYVZPOXovQXN0YlcvRXUxdi9vVmY3azlKVWFBUUN5Tlcx?=
 =?utf-8?B?a1NzdWcxelFsdkN1eUY0anVnMDg4Q2dvcnBqSGtzWjBXUzJ3WkJGbk1IUXF0?=
 =?utf-8?B?ZTlBZW9rRERjRXViQk9HWmkxNVNlRFNONlVQOVFveWdIS0dWVU5CbDZ2OE1B?=
 =?utf-8?B?eXpkeGpHbit6VzBsSi8ycUlUUHFKYm5OK0dUWWtiMzUrZ1pFOERwbHFNSE53?=
 =?utf-8?B?QUVBcTJlWTBUT3QyQnh4Z0ROWWhFLzZWc1pjUC9QL1hOcEt3Z3hyNU1pY2tH?=
 =?utf-8?B?M1RLQm9sRFFETmEySEFtc3ZwV2JvNG9ac0h6YmR4STFIbnZBQUtLOHc4eWJ1?=
 =?utf-8?B?aUlqY1ZvZkU1aSt2Y25uUW0zM0VmN29mSURYOE9GYldqZG5IVHRRM0FMczVO?=
 =?utf-8?B?OTg1NXhwVDAwdTYvZ1c4dy9tUGhxRGhXWkp6TnJmVXlpVGFlRWVDMUVMcFhH?=
 =?utf-8?B?OFlsd1V3czhIS1VIczRxZkxrNXNKU1Fqc1pTTk5RWUl0L09wd0F1UlNoUjhx?=
 =?utf-8?B?L0NFcFJHRTg3aXVqUG1PdklIRDh0bmh2UDFjaVVoRktuK0Q1MDlvOW90dmE2?=
 =?utf-8?B?c254Q1IwVmhVVmhrbWJldW9HT01MaE53c1JmUXhZMm8xWGdvcVRMb2NINEM1?=
 =?utf-8?Q?+qwRN9/UZExzYne0=3D?=
X-Exchange-RoutingPolicyChecked: heo4fuj9z0YpvTuO+1R7xXmtWMrA0tAf1/R6HPlmER85j4qrgdbDgezaWLv5drnfbWvEbzWWAM+PMefnDmadVKasLGeRPGsnVRUxyYqC/qOTDO8vOAOdZjFs0tt8CbmaUy96YcbCjBsq2sabYEaWraqsPgP+95DoG7chrAaBNbdz3faRMF3xknika5eR3DnCB80e4Gtjo7z8axjWOUVHoArVNFfGXasOzvoOGd9qZ8zlKn6I1gbTh4kVemWzhQ39fMNXOaMraevV8C8jrR1CAIPPLGujtBtKV/09LIJA7B1gfjIiFvXh/5z7AZMXu/P+ALKg6vM522QuuFf3RMRxOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f3a68e91-ab13-4e66-52dc-08df5b69b567
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:48.6971 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zhOe0dQtNhvpoyDjtFCW0FclaoqkzKxcawKp6Ex/GAIfcCqfkOgKGdtwECBRJfswx/4XlzOSBr4dBMjFEGMhhRkyDH7HGcqqn2Nt14Yq97g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB252462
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15-12-2026 03:09 am, Rodrigo Vivi wrote:
> On Tue, Dec 08, 2026 at 12:14:53PM +0530, Mallesh Koujalagi wrote:
>> From: Badal Nilawar <badal.nilawar@intel.com>
>>
>> Add an ocode_firmware_path module parameter to select an alternate
>> Ocode firmware file.
>>
>> Keep the existing default firmware path when no override is provided
>> and report failures when the requested override cannot be loaded.
>>
>> This allows testing custom Ocode firmware without replacing the
>> default image.
>>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_late_bind_fw.c | 21 +++++++++++++++++----
>>   drivers/gpu/drm/xe/xe_module.c       |  5 +++++
>>   drivers/gpu/drm/xe/xe_module.h       |  1 +
>>   3 files changed, 23 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> index ad39383a7e41..bad26b703210 100644
>> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> @@ -15,6 +15,7 @@
>>   #include "xe_configfs.h"
>>   #include "xe_device.h"
>>   #include "xe_late_bind_fw.h"
>> +#include "xe_module.h"
>>   #include "xe_pcode.h"
>>   #include "xe_pcode_api.h"
>>   #include "xe_pm.h"
>> @@ -336,6 +337,7 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>>   	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>>   	struct xe_late_bind_fw *lb_fw;
>>   	const struct firmware *fw;
>> +	const char *ocode_path = xe_modparam.ocode_firmware_path;
>>   	u32 num_fans;
>>   	u16 sdk_ver = 0;
>>   	int ret;
>> @@ -369,8 +371,15 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>>   			return 0;
>>   		}
>>   
>> -		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
>> -			 "xe/cri_ocode_%u.bin", sdk_ver);
>> +		if (ocode_path && *ocode_path) {
>> +			ret = strscpy(lb_fw->blob_path, ocode_path,
>> +				      sizeof(lb_fw->blob_path));
> If Ocode is already running, like after a module reload, the load is
> skipped and this override is silently ignored, unless force_ocode_load is
> also set in configfs, and that one is debug only. Should the override
> imply force_ocode_load? Or at least print that it was skipped.

Sure! I'll update next revision with below code snippet in 
xe_late_bind_work() worker function.

+               if (xe_modparam.ocode_firmware_path && 
*xe_modparam.ocode_firmware_path)
+                       drm_dbg(&xe->drm, "Ocode firmware override %s 
skipped: Ocode already running\n",
+                               lbfw->blob_path);
+               else
+                       drm_dbg(&xe->drm, "%s firmware already loaded, 
skipping\n",
+                               fw_id_to_name[lbfw->id]);

Thanks,

-/Mallesh

>
>> +			if (ret < 0)
>> +				return -ENAMETOOLONG;
>> +		} else {
>> +			snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
>> +				 "xe/cri_ocode_%u.bin", sdk_ver);
>> +		}
>>   	} else {
>>   		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
>>   			 "xe/%s_8086_%04x_%04x_%04x.bin",
>> @@ -381,8 +390,12 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
>>   	drm_dbg(&xe->drm, "Request late binding firmware %s\n", lb_fw->blob_path);
>>   	ret = firmware_request_nowarn(&fw, lb_fw->blob_path, xe->drm.dev);
>>   	if (ret) {
>> -		drm_dbg(&xe->drm, "%s late binding fw not available for current device",
>> -			fw_id_to_name[lb_fw->id]);
>> +		if (lb_fw->type == INTEL_LB_TYPE_OCODE && ocode_path && *ocode_path)
>> +			drm_err(&xe->drm, "Failed to load Ocode firmware override %s: %pe\n",
>> +				lb_fw->blob_path, ERR_PTR(ret));
>> +		else
>> +			drm_dbg(&xe->drm, "%s late binding fw not available for current device",
>> +				fw_id_to_name[lb_fw->id]);
>>   		return 0;
>>   	}
>>   
>> diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
>> index 897724cb5cfb..3ee5c9b52275 100644
>> --- a/drivers/gpu/drm/xe/xe_module.c
>> +++ b/drivers/gpu/drm/xe/xe_module.c
>> @@ -64,6 +64,11 @@ module_param_named_unsafe(gsc_firmware_path, xe_modparam.gsc_firmware_path, char
>>   MODULE_PARM_DESC(gsc_firmware_path,
>>   		 "GSC firmware path to use instead of the default one - empty string disables");
>>   
>> +module_param_named_unsafe(ocode_firmware_path,
>> +			  xe_modparam.ocode_firmware_path, charp, 0400);
>> +MODULE_PARM_DESC(ocode_firmware_path,
>> +		 "Ocode firmware file relative to the firmware search path to use instead of the default one");
>> +
>>   module_param_named_unsafe(force_probe, xe_modparam.force_probe, charp, 0400);
>>   MODULE_PARM_DESC(force_probe,
>>   		 "Force probe options for specified devices. See CONFIG_DRM_XE_FORCE_PROBE for details "
>> diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
>> index 6272d9e41207..51762472440f 100644
>> --- a/drivers/gpu/drm/xe/xe_module.h
>> +++ b/drivers/gpu/drm/xe/xe_module.h
>> @@ -18,6 +18,7 @@ struct xe_modparam {
>>   	char *guc_firmware_path;
>>   	char *huc_firmware_path;
>>   	char *gsc_firmware_path;
>> +	char *ocode_firmware_path;
> Since this aligns with all our legacy fw handling I'd like to
> also add this as module parameter.
>
> Cc: Matt Roper <matthew.d.roper@intel.com>
>
> ack? or even for this one you prefer configfs?
>
>>   	char *force_probe;
>>   #ifdef CONFIG_PCI_IOV
>>   	unsigned int max_vfs;
>> -- 
>> 2.48.1
>>
