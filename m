Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC37606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 08:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PTKGbTut
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31DDA112897;
	Thu, 10 Dec 2026 08:21:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C680112897
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 08:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796890893; x=1828426893;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=H9WRgsQo9Hz743EdAdK38WYdvqx5Q8WQ1GRGs3Tavxs=;
 b=PTKGbTutOz+CYoHbhsRytNhe89o9Lqv/5APXPI0T9aPAbPRN+VswuEwh
 oCRDUDqeYd1aEeBruHVg7G/Z5T93ieLe+6/G7OTb+M8HnZeBc1ELDFNvz
 IdDHyxRTp4nEW+tXqPd91Eof1QfnsZ2P4Sb8KeliNQkPXLKNjsUPH90C+
 lRosgA31rj9KXUqIBqtA4MJ2OJB9tdI6cgVCpoWQSntyidyyqEt0/tn7i
 JJ1VlogBLmUcoF1PzT3cuopUK3hPpsPC5Sd3KBotiCurOdUnGJ6WFRqDT
 o4W/CWa8xC1EHGRfDfTBdxIp+zh/2WUHw02TeOVqiMyHC9V9azyg3GRl+ w==;
X-CSE-ConnectionGUID: cAZ903n8TKa87B1vNV+lOg==
X-CSE-MsgGUID: 8aWJCa8nT7q7EBI3Jg/s/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5790805"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5790805"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:21:32 -0800
X-CSE-ConnectionGUID: xKKSd/NDQXOYcC6CcCV4Jg==
X-CSE-MsgGUID: UJq+HX0gTDKIGd+4Uli03w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17473275"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:21:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:21:31 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:21:31 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:21:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oQyDUHfLW2h3bB8uWNY35YGhN/p3IlH/HDLH6dwF/pCfrFah5413ZQ1fMOnub0wV/nPmuTL5dMbyD5OcEAaxfB5evjbu22/Vo7AKfke7uHC2EliI6On/V3qHfYjazllrGEHCRfWSf/Vg45PljjL9aTJXR2+uuobOBksx69qPNNEfsDRwQqmxLkgpmv5ko7j32DwZ8CJwz6U/zqhTROYS/yYKfWlCDq/4PTqJZy1HiLz0GFQ3elaAcFBySyvXgr37CZqpA2m7doT7fJdvbSEYLTMSveyT9lS3reyt2O7e3j8I/WhJri8hTRUh/f1nBInrTEnlZQPE1PBupqFAK3CNdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H9WRgsQo9Hz743EdAdK38WYdvqx5Q8WQ1GRGs3Tavxs=;
 b=qjOG9jSNgeMGoU2YmhE/B1q8d+fJU2cSz8uPyNYDO3ujyPgzZzL5HSGa/L6rVdR10iSnrKmuSsa/wR6z9QLnPmpvXm3wAggpsXlXjt/zN1rm66uuZxSbEJSkICQ7Xj/m84SztUb6e9CYAJjNK3SLYZLr7QbEUYd/D9Af2Oow8uzinNBU3nOemX9E6hYVVM/hANiuUcJzChYuvs11zUB/YQovr9bpXhlDJ1fBbrU+i/CDxYofwRHZTNjhIGsg0ouJJwcP+CN2tFPHsqpAKQL5FhlWv8+DtZmJClCxlUZ1a7ZziCDpjDltaJYHalxQIO+M2XcWZ3WhUHD5IJMbTRny7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH0PR11MB5190.namprd11.prod.outlook.com (2603:10b6:510:3c::24) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 10 Dec 2026 08:21:22 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:21:22 +0000
Message-ID: <df0063d7-e9a9-4f79-b567-57e7759e2f4b@intel.com>
Date: Thu, 10 Dec 2026 13:51:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261209205008.2664910-4-soham.purkait@intel.com>
 <20261209205008.2664910-5-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261209205008.2664910-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0258.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::6) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH0PR11MB5190:EE_
X-MS-Office365-Filtering-Correlation-Id: 61d8fda6-4bee-4a3b-9f8c-08df569692dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|261021121427099003|261102123227099003|10067099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: uYb5r1HYaHIidZpeBivf//jEFzEn5lqklfmKVh33eDpqLt6BoBXnIdkaa/0Rdeh0Kf/jLrGXuTXX1gWbbK0IhxSs8ZnInH6GYsPx4cG1f4HneoWVMFomBYoHqC/ZDAsjhSV14MNCjPaYLB9MBxtJMxxWTbm2hW1dzayM+27BvffIVgBPrzf1WMkOu7rNrBpRY2oin+ChvFYIQ2VA80RzOybso8AB1fo9a9kwY8UzrhRF6laxNSd293HdbOZRImTCVp1jNKpu03w4o+kfYprJV+Fq6lFj5gABlcXmzhUcMDxQ0v7AeNoTwIeAS42ofUhRexBb3V8k1qlKj+5n8RXtSqJHW0LERX5MPdE3wLFxT7BTb0hSZ3ML3hwX6PqkcfROnpxP8Mh1bQf8U8sk0ZWfV5MOG+4mi7rSjZW3KIY41ECZht+Ce+ikODYMoTYlHzcYP4Qj9KrMOquU6uBe3GzI+WOX+27HskbsvxdCbd01ZisH/qucNmy+9uviZFK/p0pGpuCGMD36aU/U9sFxhMR+SjBnjL7LJ04wt+Cb4QnC4sN+YvQnVcHLCHDKJ2278QZ+fTg4D20osNQVxtF9JHlchQCpAysfyobKfSlj6/caZFxIgzp/uZN/nl7Q/YVZY/MaY6IngWtJBpscFdQ3aD7yKKsEtiN+LScB2orp6N2pvcY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261021121427099003)(261102123227099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dHlZUi8xYjYyTWZlVWZlL0hBZ21UZnJ2WWEvOU9xN0xzV3dqS3JMS3lrbmV4?=
 =?utf-8?B?UjdNVVZ0UnQ5NUFTQjBobHgrVVBRNVhnb2xXSHJObUhFaG9kZnlFTVV6VmV5?=
 =?utf-8?B?UEwxTXIzeE1aTTBteEthMDhLWkRKWVhUY1pmTDRNakc5Qml0SHhEZ3dGV0t0?=
 =?utf-8?B?NUROWTZ1NXh2QVpMYkd6RU1iK0Uvc1VUQ1MzMXdqNi93TGYrbnFabTZrUWhM?=
 =?utf-8?B?aHU0ZEZHdWZwSEVHRzliOEk2YkxVcERBeExjM243UDhpOGJPUmMvck9nWWxs?=
 =?utf-8?B?UjBXSTh2ampaUVB2cjdXTUFkVG1keHp5OUdQekhmY2JBU3hNUURpUDlQZjRz?=
 =?utf-8?B?SSt5LzVQTitLOEVSMkNtcXVPSk1SNjlIVmhhcGlnNUNqaTB2NVYyMHN0UGph?=
 =?utf-8?B?eFN3NVBFM1VhZFA4ZFE4ZU91UFYrVnpBdGNHdnNaL2dlS25HWUR4WmFySHBa?=
 =?utf-8?B?TnNHMXZTK29aQnZ1c0xRY0p0TXE1Rm1pODVRRXZiZmxaeE5TKzY0SENRYnR4?=
 =?utf-8?B?c1JyK25UU2tvVGNpSHdWRU9ZYytqcXBoK3FWbEVyaXBSVHo3ekhtUUlyMGYw?=
 =?utf-8?B?a1pWSGlzWXlMNCt5UXIwQUVCYWtZR0pkRjh2VkVoNDhaRlB6b1Z2ZUtxRUEz?=
 =?utf-8?B?S001YnVvQ0lwVWhCN0RDZWUrZElYNnBsaGZRSHQ2cW9NSXJPRy9QNTJ3Mmd1?=
 =?utf-8?B?bTE2aHFEVEkzL3dhaHNreVVINThVVTVkRWJBeHFUdHlYeE5pdlZ5UW5zREJ6?=
 =?utf-8?B?aTh6MlZ0Q3hOSTdqR1R3WTFLOG1BMURtV0FodU9Gems1NUF1ZjNGYVhKc2F5?=
 =?utf-8?B?ayt1ZlhJdHFydkdSUlBiNDFKMThLT24zVDVJSUY2enF5RHdMM2ZXdkpLS0Jm?=
 =?utf-8?B?TytaZTRXMHZ4RjBvbi8yNzJMNWthUHBxSC8xd3lETzBtVHk0ZU5PWFdIQUQr?=
 =?utf-8?B?b2ZNL09sL3ZjanhTVGZnaHAxTVZLei92QnhBYzM0WWI4MGRKODF6MzFGdGY3?=
 =?utf-8?B?STNwWWg4TmpHanFpSnNxMGo0M0FOcFJaMDhteDRIMGphVmJOSFpCa0RFRkQ1?=
 =?utf-8?B?YmZ6Z3hxSHJRUVlzSGFuS3V5ZnlCcE9XcGo5QWplWjB5azJKUUNDMGk2NC95?=
 =?utf-8?B?Ym5WblR5MFE2UHl2YStzSG5jWTVBK1B0eDB2UWdaNzlPL2grbFl3L3lwb052?=
 =?utf-8?B?OU9mZklwekFUOFpaWmpralkyeFU2MFo1QVNEZXdhYk1wMWRSUlRwN0IwUkN5?=
 =?utf-8?B?UmtMaENPZ1JsUDJUdzZlZ1lHaVZzUEpKNWE0VXBlTjNSVm9pUnAzRVZuNzBr?=
 =?utf-8?B?WEhTRWtaUm02TFZhbFNkYUtsa1FKdk1PRFRuTytjOWJQYVM3UTVrWjVONklv?=
 =?utf-8?B?bnFvbnJJR2g5dlFyaDhmWTAzWDdvRkVUN2pKZFBPRU8xY1VMdEpjcGNCSlpJ?=
 =?utf-8?B?S2UwN0wwdHdMYVBJcEdDT0E3WlVtSkhsSklkSTBPVTFqaFdtWkpMVG5EbDFK?=
 =?utf-8?B?SVdnWHdVN2MvbWovd0hGNGJWSkhaUVUvOHRCV2RIWDZhQjd1Vm5xZ1o1MTJR?=
 =?utf-8?B?aDhqL1J0Z1BGakdVd2hycHRJcmQrR2ZKZ1BBOEJER2xVK0pzZmoxZnVtSXhT?=
 =?utf-8?B?eUZJekd5cEVMd1Y3VG1QdktZc2ZaLzd2Um1Qc0RnVFhuSG1KS1MvZm9HM0pR?=
 =?utf-8?B?dUd1WEE2RjNuOHFPWXlMZHlTVVhBaEJidUUwamgzN1krYWpLMFZXbzNDNFFa?=
 =?utf-8?B?VllnL2hxUzNBNjhrRk56UnVSTm93UmxxQ1N4djlZeHl3emtOVjRlcWU5empk?=
 =?utf-8?B?bnViRHRENDMyMDdGZE5aSndsaVRMUndPMDlYeXd1V3JZZC83ZkREWFVDL0hG?=
 =?utf-8?B?NTlRMkorcWV1YktSSXhCd2RCSkNkcUVrSU14bzBuc3lYTkZhRUdiMS9RMkx2?=
 =?utf-8?B?bXZQeVpINWdJaFF2d09LTWVlUWVkMmlOY0c3cTAwNkRqRmxKdkl5c1NLZmhC?=
 =?utf-8?B?b004NXZ1Z05uaWh6TE1yYjNCditLRzlYU1V5aEZlZXhpdVRhOUJwQjhsendD?=
 =?utf-8?B?WWZQQVkyTThIbVA1OVJTTU9mdEx2bUFvbTByVVJ2LzZYQ0J5NFBQd0NTazls?=
 =?utf-8?B?aVdMU1FCdjBWb00wZHN3ajFybXBQampodHo4NStLM3dOTEJRRWI4Nm5BM3Jk?=
 =?utf-8?B?eWZTRmNBQ3FnUy9mczNLbXE4aDExRUZ5b01ZczI5anZEcGZkcmJQRC9lbXhE?=
 =?utf-8?B?VmRXRW82WkVUcE5yclhJYmM3eldiaCsrM2l3T1gzTmE1SDFLQjRabERkTEpJ?=
 =?utf-8?B?R0E5TnNacW9ybjhiVWYwWDVncGNreWJDaGtXRGVMTTdNMXI5c0c3QT09?=
X-Exchange-RoutingPolicyChecked: QXeqORKoTIRgE0PMpOBUsXHNW9XK5w79+ZCII4aFKw4hXw5XwLBh/asvCIb6g6+roPRnPGPCxVgkP34WqcXEA15T/5oqVUGP0x4AhQOXiMmnCupAdGfrdudYLzTnHOG0aJGhTYZxNyVE4JYo3tQYIeij8kSbwgl0weniwOM5qTjkKz6viGrKu+qNIg39Rx8R+bQeL+oAr00CurJZIX1iRAEa+ObRne7NKjcP1Okdf07rDvCbeW8psjOqWq3IODRgl2okyMUbt3s8FQvcfrXyLLsxu2h+barjLl3/PO3NXQfmDbfil/HAzqHuMk9S5Jojdmqf1VF+97j0Ku5L+/2YoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61d8fda6-4bee-4a3b-9f8c-08df569692dd
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:21:22.2947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uKH1IJoLP2sWxAKhIfVNWqBXZ2cmRIp7VtRYurR4av1nN2Hf7QfP63Lfa6YU/PU718667nc3LBiks1eAzwFUkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5190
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


On 10-12-2026 02:20, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
>
> Wedge the device with an unknown recovery method in this case, as
> manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>

Reviewed-by: Riana Tauro <riana.tauro@intel.com>

For patch 2, there are valid sashiko comments. Please take a look

> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Rebased.
>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> v3:
>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 1f41481274f8..6c93b757a3c2 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>   			    "Double-bit ECC error detected at sw address 0x%llx\n",
>   			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list full.
> +		 */
> +		if (ret == -ENOSPC) {
> +			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
