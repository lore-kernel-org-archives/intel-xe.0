Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE919606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 05:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FsQ23i1y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F0E610E3BE;
	Thu,  3 Dec 2026 05:27:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48C8810E3BE
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 05:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796275645; x=1827811645;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=SK3lIciwcNdou0xfaC6c7x7Yv6G+orz2wDAFkx53+eM=;
 b=FsQ23i1yuC5mWV9kLvtk8kQBcvcsxH+pXXmuzd1eq01NOpTHz+E3B5E8
 5dcFWUF/v+jEHk9oWqcjdm2CDieWIiNFd0LuJBqYdv45/HlrwOCHO6FYE
 pzjF8n6pfHSSSWcajTwZF7MTO1UEkJz5ZdW1hpKPrShecQHDj8NeNEkFJ
 S8nF317tjHiLqeh8EATTXAkuE1c4UCCOuAusygIuu8IbGHC6vvzODT+kc
 TOIhSfOAmzuRUUJTAtbBy+YmLsHetm0khlciu6wldz3H8sUSGHrpQP2uL
 UsgGlWjgLEfvK810whe72O5WQY3GvRkHxQ9I833f584tNxO9PKSg9A4Vk w==;
X-CSE-ConnectionGUID: /WsNrgTVSKyJOfIjmYfQew==
X-CSE-MsgGUID: Dvl33R6pQkaWkPI2pYNrNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5190866"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5190866"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:27:25 -0800
X-CSE-ConnectionGUID: j+gdljefSD2xpsZ/uZophQ==
X-CSE-MsgGUID: vcvTy8h1S+K0dqfE67Roew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13587367"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:27:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:27:24 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 21:27:24 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.47) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:27:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PFE2G9JQQts1bLFBbmy5EhGFCaZkcWkTWXQ9c0lxIauCyRZ/9y8N26pKpazvn2athWg3Bf3+pfAekAxdP2reuvf+UbLAY6axM5xEp21DmRgD2+wIN1//xniOZbC5ZtyloyXnYekEz/7Kha+FJ5yNYNbCDNfumpzgjQSaISMFPbe6IXDZ+nD3o+5BCzBXJ1FTz1jxJY1/fv5Lu2PkB49dhW3xgCAAk5+N7AViCOayzKGBDtKN9zUIRdBG9JDI+guQNegPiVMNyxKeXoA5sC6xEiEjwP24+7BiJiPtVSv2FqxIX4H2oomllZXgPbbMCV1cW3XZYge+rWONaDw9qxS5AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SK3lIciwcNdou0xfaC6c7x7Yv6G+orz2wDAFkx53+eM=;
 b=mnF2AjhICKaB6Hl6Q0qq+4sWlmQw5ztprbMT0VNXoaLMfascOzVG3y3PtJgiOfd3hHXbr74nn1M6VuamYNQ9aLb8QmZUQGiqHieIjeZ1jP1zfGzwCKFYlKLJRAeqoBgtsibajXuP2tBTxRh8gzqblDXx1ZIlPFOVpG1I9G2bKDBPKNuzBlIElkSbUQvHBYfi7AmP2Mt4jCKvcKJSCqXmL/L6h6xEC8Xl0gL3B8prsP/0dWP7cs+HFqGL0m1AmXdCp3sZrMEPHwaeYbifK89W3HXwI6EkKeNT6BZCpuSyvfH6CemllRNtLZrgMp3vVjUuYIEL9T5XxjbuPS58AScqaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH3PPF681F257FD.namprd11.prod.outlook.com (2603:10b6:518:1::d29) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 05:27:13 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 05:27:13 +0000
Message-ID: <d1aaa557-2b1e-4f84-b03a-63e905cdd948@intel.com>
Date: Thu, 3 Dec 2026 10:57:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/4] drm/xe/ras: Downgrade repeated page removal
 message to debug
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0068.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::14) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH3PPF681F257FD:EE_
X-MS-Office365-Filtering-Correlation-Id: e2f0df81-240e-438f-4321-08df50fe15ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: OyMNrG71WIEAt7JNdKCBXflbnmaahS4VirF+KM1ncCwGHF3pjuE83ZPuK53gh5zL4PG8NW63F1hT3hFYBSPlEkfFQhGqkJjVVd7Z7JzjEzdQUoi182PXezO/zMcSgies6TQvOim+tctPAZ//lahd3eZhxFG6sy1nMrcZpCiGoPlIyw1szCcHLdTAiQnOzQBWksUnsKkCFWAk4F2YzpdeFKLy/5eVKh9xTE0QdQK1vM09KK7OdgQnxG3qFBkynr51mR/5RmgzqQ9kMuBtiQcUzdfz26aH53wqbhh3zhWwFWnWIy+EZ7BEXE6B8/jnICDntoEY6yNiYO4E/khbrT7KImj1ojUbbKVG+GGQ/G0FRNa5cMjchmyVyh9zZR89PQua2r8LxjkEoFIIY8eXm/zaos5vn8XQoPku4ZO3p/y8LUsLR+VCMv6CkkO262uRHqKclmYaXmdmRHJZyTIFpsO1iYojvdkV1G3wxwH9JFbrM90ctgxS7ZB/P6U969BgOAg5Zc7i3filGwnHaOeHD3mgx62pkUEcHyK+8UOXZ05s+vTGPWYXKOM0ImIBiMUsPtw+yvyJE4V/vhhTrGrrKmk6RKK1SE/ymbFW7AkpJK0l+eSjs+k3lsM9uabfauxxAr1mOKFGZzhGxFUfgt4tVsLua5NZUTtPSYXZYijX4H2ijYw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?emhSR1VxWjAxNjJxWGtPeEFBTHNtTjlqNFZqQVFYb2hEM3RvK2k1U2ZQOEVX?=
 =?utf-8?B?L0JVY2hMTlFTdlFxOHZucWRwajhIZDg1Snp4cks0Zk80WWhRN2Fza3ZEeGJa?=
 =?utf-8?B?NnJGV3B1V1lwZXVxNnpIU1NHc1c3ZG5UMER3aU1QQVduNDk1aFBCNkE0cDdu?=
 =?utf-8?B?dW4xUTVYYjBqNDZKOEl0MnAzZ1kzd0V6NnRDcitTa3VRb04vNlZCazVqTHJN?=
 =?utf-8?B?NW8yRVpST0RSdlNzNU5KMXcyZVRZY3p4cXJDbWdkdyt5VW5qemJydy9aRUFk?=
 =?utf-8?B?ODUwdmZ0OU1mYWR2V0tzRlJBZEpCako1QVdML0NRR0x4bEpFVFAvOUJ0eVhp?=
 =?utf-8?B?aFZoSEsxS1lwNjFJdlhEVC9tc2Z1VTdUazczL2lBeE8va2ZHZHo5ZDc4OXhZ?=
 =?utf-8?B?UlpoTy9hMWNOSm5rSlpzdmx2K2o4K0R3VWpBR3Z1V2txWDlGdmd4VnRGREQ2?=
 =?utf-8?B?TDd3U3VyNENvenBaL0xyeW1DRE5Xc0pqTDVGV2g3MjR2OGYrdmZ4SkFGcS9j?=
 =?utf-8?B?TGlZM0ZyQlFERlRtNVBKVGdRdEFENXdhY1dHZi92WW9KYk9teEJRNEFkeVlt?=
 =?utf-8?B?Vlh4eHUreW1XN1FVem1JbjFEbjFlNFVYendFcHZ6d0tFaWZhVmFwTTJxcVha?=
 =?utf-8?B?ZGVqUUNlcXlUWGRhVTFiWjRUNzFGK3U3M1YyT0JYN0Q1bTQ2M3FiUTlYWkZ3?=
 =?utf-8?B?YjFOZmhiSGlQMGFsVFpIR0JndzRUSnFxTHh6MmVET2xSZWsvaWF0ZUdGZzlC?=
 =?utf-8?B?ZDc5TXJ6UzVickhGTmhvVWY5Z3pqUngycnNieER6MjZjcmVtT2JkaEN5T05w?=
 =?utf-8?B?ZFNjS1VVblNxUEcwWW5xcGExQlIwcDFZdUY4TlBqN1RqMG5pQmFqdUZXeHZx?=
 =?utf-8?B?ZG9KTFE2ODVEL3pwZWdabTdLTFpSYk1YcmpmcmRlNXpuTWxNNjlxZ0RGRFdX?=
 =?utf-8?B?bHUxWjFwU0txTHpSbUpmQWRWcFVZajJUOVFPaFliL3JVUXJjSk1TelBTUXAr?=
 =?utf-8?B?MmxhR2tlaEkvUU54TnUxNWNMOWNCcVg1WCtodWlFYXJ1djE0YzU0d0NOeGtU?=
 =?utf-8?B?b0tMRFQ1dHhnUTZBdjhsRUcvNE81R05aN3BRWnh3VDJIUlhZREIrdjF3YldT?=
 =?utf-8?B?NDFXV1dvM3JMU2hYTXJVK2JoUkpvQzZzT25WS3JZRmN5cVFXZ2tSenVxZ3pN?=
 =?utf-8?B?VGJ5Ti9ra1ozbVZiQy9rb0ZQdXRidHNmdDBxSjE1cVU0anREbHlTUnZWOUk3?=
 =?utf-8?B?QzFsN2hxYnlGZWUwM2txdkJMbHRVOHpJR3NQc2kwTlJTUlVSaG9meXlEWmhr?=
 =?utf-8?B?aWt5cWxWRlhzTndOa1U0UU4vS1hEMVU0cTh0S2NNK0R3WFQxL0ZBMlNqREUr?=
 =?utf-8?B?dGdxTHp0WDgwaEpNUzhrNzJRQkNSVldXOWdCSzkzK05FOTFDb0VCMUROMFFx?=
 =?utf-8?B?MURicU9qZm9qeXBTMVYxWHNTcFA2REFlWEVLNU1vREx5bG5FU1E2MlBiT0dy?=
 =?utf-8?B?RTdCRUxTS2xhdXc2K3RidHNpMHVrVTgyemc0VWtDaEdjUGI4MEdhclVOR3k4?=
 =?utf-8?B?bGdJT3MxOFA3VkY4a2g5NTlJc2ZGbVN3R05yOEtJSEVaTHhOeUFZbWpRM2Jm?=
 =?utf-8?B?SVN6K0NPRVB4ZkpNdzcrSjcxUmxMOHlKLzBTcnMrSE4veU1BbDVSUW1UMmw2?=
 =?utf-8?B?OTA2M0l2V2JQQzlMWndGbEp2SFpSTm83RFozbFkrOVkzUUQ5ZVdJK2ZzeVFG?=
 =?utf-8?B?cmVJTzd1SWM2Z0ZOdG1hWUhSRVllOWV1eS93b1pTZW1uUEJEUzNoSFNxLzhU?=
 =?utf-8?B?Qk9HZmdIYXI0clh5VDdkMzg3Y1hwaVZBbS9RNFZKWVFGSHpDOXhNaERCZk41?=
 =?utf-8?B?ZThITHZLOERXeFB6UWU3NjFXQXJ2ZDNaWTlwZmtYRkZ4R2xnTUdpS3JhZTVn?=
 =?utf-8?B?V0dqOGptM0V5aXdNemM3UHdaWnQ4Qk5PNDJtRERRTi81ejlhL2dNc1NVYzlo?=
 =?utf-8?B?SCsrQVNRWlVGbGU2ODVwU3BsNS9JQ2lYVmRkVkwzM2FBc3JXWUJhSkFkYkJ5?=
 =?utf-8?B?Qm5sM2hrYmMxRytWdmQxSVJSR01ja1ZPVHZ6RGxubmhuOXpMMDllQkdIb1ho?=
 =?utf-8?B?Zlo4RzFzUmNVZUloQklCQ0VxT21tZ3ZSdHpWNEU1NTdqU1RmYkZLb3ZIdVox?=
 =?utf-8?B?VThscVJmenFLbVZXdWhxQm1RYk5ROG1GWXVZYWpXRkdJU1huYTIrck9JclNy?=
 =?utf-8?B?bnJoODQwTlJydTFRQko4cFJUaUlDWm1ka3dsdXpLTzdOcVd0U2FCQ1I2Ymwy?=
 =?utf-8?B?Qzk4dWpmU016NkRTRUg2UEV5M0l6YU0zUzZWNnhrRnVid1ZFbFRwdz09?=
X-Exchange-RoutingPolicyChecked: kirQWG2bVzLRQSiU23oqg8TnCxQqjw4rfA9UbUHJUIU7jqC7lfPYcoSgFiIFiPuDrnZ4v5Mc9dPKx3JDoRU6FvV6Yv1mWAIIfptQ1L7vqzkE8YasZUY1Z9w5vHZb8pmX1/0Bd0RMUQYUfFnqq/7cw98OOb2+GuroV2Rxk0lxzR+X0atO80PF9EElIdWdDjtZ3yyvSBgQ1Xfa4mzb61LD2pdu4A7kYkxu6j3depds3htPU6sk4sFZW2k9DkaT9CWARqU4SpLUIXrmQ5b5xUzRImi3GRQ0AZBYBSuRMq7NyzteyXa4oI3PVuyHAPbYcQNOtN2KL9vKEQLXxLGMymO5Gw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e2f0df81-240e-438f-4321-08df50fe15ca
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:27:13.1571 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wclPK4OdpHCVH7F9Zk4xWWeaS0gUCZCZ0UQvmoQfbSQqALRDpsRfvjz7Tph5wTfmFNKGmQmCig4CKVU/QLAWAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF681F257FD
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


On 02-12-2026 17:27, Mallesh Koujalagi wrote:
> Repeated errors on pages already hard-offlined by firmware only trigger
> removal from the offline queue. Log these events at debug level to
> avoid unnecessary dmesg noise.
>
> Keep info-level logging for other page removals.
>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 6bce682c32d0..fa23325fb691 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -307,6 +307,9 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   		if (ret)
>   			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
>   			       page_address, ret);
> +	} else if (page_is_hard_offlined(xe, page_address)) {
> +		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
> +		       page_address);

What is the issue with info log?  Without any logs, it will be tough to 
debug any issues here

Riana

>   	} else {
>   		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
>   	}
