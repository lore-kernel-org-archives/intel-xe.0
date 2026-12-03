Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A084606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IpnKiMG9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8E5D10E3EF;
	Thu,  3 Dec 2026 07:43:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A357710E3EF
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796283828; x=1827819828;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=niLink5G7XJphgIm2uMcytHaDUBYqPWdEnv8ddTCWBI=;
 b=IpnKiMG9jt4n4Cv/xxZglFaY7y98emjSLKQx942gY4H4W8lhx8WF2Xzd
 YRlVoydhMbDzIeAF6fJYR12BQvYjdu7uMdD99O3jm+D/VTlJyuyqROv/7
 wb//OtUruO3hgb5sMUeRwg17JZ3UruAp9cDoKW9srAurtLq7mIc/WI3Dn
 OFZKR3U0vzHRW2AID314gWIwhsXtbuUZBVPlc7h8lUWfMOgKp3Iq6X2SC
 sh7fr9bPMXb5DCN88b0DxDM/VElSFLXhRi1ZSP3fluqPaGkjRqCXdnkqb
 sbYjK9YukD7ur5qd9ppX8PpsFGQnw/oQwLE627uCX/Td8EeyRGDM6ophX Q==;
X-CSE-ConnectionGUID: Ab8cahiTSqGbr+3p2LgdCw==
X-CSE-MsgGUID: vcTpI2huTdqInWa7C2BbXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5079650"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208,217";a="5079650"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:43:47 -0800
X-CSE-ConnectionGUID: bwR95pvhT2GkZ7p5IiotyQ==
X-CSE-MsgGUID: 5kslUnkCRzOHwfLn+BlEDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208,217";a="13564131"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:43:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:43:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:43:46 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.7) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:43:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h354BCBYIcD+nJAoqGoVcMZEfsckkCEwwR0pwr+1TlnzxkJ/3nkqqoqRD5YSu3kMbdOg+QnyWRe3BVcCFybLbkciweTCvkO1Wv9/h6gXluj1Oqd0PBRi2/qSmzRNPcMjqS9gSC7JNgZUymanTQKo5nh9HnZoCuh8oAgvQ3VF25MO91ZrOKXquOpt0edUPwZbdnt7H21KGotMYQB3HMct9L/xvdPEiSJPm20SUIrz4yiIVCMvw0n6MdZ3cajy0esMHO6kFX0iBPbTyCY3P11i3T4VR2JrA1Hud/gB0pEgN2A5Z7mMzERsZ0tU/75v1Zmum2r7WwS/NHjn4AO/kQA8DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=niLink5G7XJphgIm2uMcytHaDUBYqPWdEnv8ddTCWBI=;
 b=qHhea0pa9TuXd5/+sL4uWcfAb5L1UEoWvX0QKiZLo7m24M8keQLnKEqls3TlKonZadRx+yJgUMmiVMnbBIDQKDWdXeBPUu/vDXips8gdfvNICd0a8uwl0cM6VkH2kKkHScry2Md+tEi19pHx7uVlFaxKaBIrMCcuBSqJf1LJ0lgCk+A9+J2nTADSpnsSdFfQnCBdD4rwwbYCwGraaq0wep4PFZ/0knOQx9d9Q2YngbOwo24XSRZm3Sh2w9hVgUqbTwjlPXIbhPv9zY6i7Q4m8xaiRlgl7yXxP1AvL9rpYsp6pvoSilKYaioILoQzLuHV2G0KjIBj4LJXCqhLqehohQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by DS0PR11MB8000.namprd11.prod.outlook.com (2603:10b6:8:128::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:43:44 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 07:43:44 +0000
Content-Type: multipart/alternative;
 boundary="------------uEEv1JUr5zRmu0TXHGYwj7Wq"
Message-ID: <195472e3-682f-4343-b2bf-322a67d3a810@intel.com>
Date: Thu, 3 Dec 2026 13:13:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/11] drm/xe/hwmon: Refresh fan data after late
 binding
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <soham.purkait@intel.com>
References: <20261203054211.2277454-1-karthik.poosa@intel.com>
 <20261203054211.2277454-11-karthik.poosa@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261203054211.2277454-11-karthik.poosa@intel.com>
X-ClientProxiedBy: MA0PR01CA0097.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::14) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|DS0PR11MB8000:EE_
X-MS-Office365-Filtering-Correlation-Id: 153c76f3-b16f-4e69-bb5a-08df51112838
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022113327099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|4143699003|11063799006|8096899003;
X-Microsoft-Antispam-Message-Info: UDLKGbxyG+w+U7QrGwMiKtZXgZHbeaGFt337+KQ2UaWnE7jJ//zgLyaSxJ3zo/i16JqOBh1ZatFdnI8NJyutLe3bDBAPUWdZsSXQNomBPg19NdbxVQpYuSi2dT2dZTV7MRXoq3SY3VqTNbR2i+xt+JXMQUFgoCBB/Y4UdkMT1hpWFxY/2wsmk3O+yX3cFQI8YBkeT+QWgz7Uq1eDkY3SBV9IP5tkPcBmENitwmbHM3/nAoEYyckVUeWEB0pfTb/b8Nj+M8LMQV/rVz2CMwIlDHu0h3iJ9v+GwiHGTY3pLSJ1D7T0sWWjVaFl1DEt/xcU9lUs73hqOSzWGFv1rgKkiF2p4pgZ/Kr2naDykf+HQY5ll35PVhy45LsiA/7JZp//RgeL00rQnfjAcIxvTnm2IvDK79OC+Qyx6/zvmPdkg7uzkJ1+G3T99TaP22oLfb0dpSjE3eoTlvHmhkUgAxSLJpVFUeyeG59pEGUvPiPqQ8ZGT6lVVh2tAU3AGdn7ZxKmkml4OifBX5X0DSQN2JLFB3K52fc4xli4mYr7f3FqX23sZmedbbUnn9U9v5lb9aaeWdZgnV8yBCSXOuWIjcTa2+9cWu7FnGJSeK6HcrR8VlleKO4gofshZIX+n8XjX11LMyVaLG8l/dEjzDGMRhJA/6xE5vjJcTcRbJFHT1SVVoc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(4143699003)(11063799006)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?djZNZVVaSFlkZTBQQ1BUTGx1TERaZFZOZTAvd3BRMVdPdEZuWlNXdmVzVytj?=
 =?utf-8?B?Y2dJeVdjSUxta1JYU1ZHMjNkaXRtQlBxeTI4ZDVrbGVzWXhpMkRyMVo4UXNP?=
 =?utf-8?B?T0VIZnBVL0RKVy95cWRycjFzZG5nTXJzSGphc0pkWXRsQ2V3WHJMUFJpNm9y?=
 =?utf-8?B?TG04NlB5L3ZHVjJQYVVPNnJoN0pGaXpiU2RIK1kwSWpzYVFNOWtzY1E0eXlH?=
 =?utf-8?B?cU9qUWQzTGphSUJtYUNKY1dVNDUzY0ZhaGhYTEZsa3dramNoS2IvTjU3R2Ju?=
 =?utf-8?B?UHlBaWU1ZGM0bGxJVFVqdlg1U0tFVXpQZ1pIQTAzS0N4YmxabGpRWkxQdm52?=
 =?utf-8?B?MnRuM0tRMG5xTC8xOHRDNmIyMWRTciszWFBYbkV6S1lkeGVzVWEyL3ZSZXVz?=
 =?utf-8?B?dlpJNFVPVnd3RlRYSDh6VDQ2SERhc1FjdGlxZ0piWUxBdjRNcHNzOHRUekhu?=
 =?utf-8?B?RVc5V2FEbUlpYnkxRm9ld2VsTkMwM3hhWVREdHJQMTFSbURYRGd1RnF2aFFu?=
 =?utf-8?B?Z005VndvOXFISUhHTGFWVGVEekltY3pmbTJFdHR6U3VWU1NUd2dKbk5vUGhE?=
 =?utf-8?B?QitpNis2aERub3p3bXFSSVZwYkJ6NlRKeG4wVGwwZTdqWEFEaEFmcEx5Ty96?=
 =?utf-8?B?NUttK1pYSi9mdmNIZ2dsbURnOVYxbEp1VmJ3UnU4ci90U1JocHo3SHlIajdo?=
 =?utf-8?B?MzF2NFlobHZKOTlCY0tCUi9UUFR2Q2RZVWZKUkJ3ZTdUL3FjZ3NYT0I5bDE1?=
 =?utf-8?B?MkFpLzFoS0x3Q3gzWEhKTDYvblh0QzZ1bjJ3NEpJTzUxYUJSRTltTnBrZ0tU?=
 =?utf-8?B?Y3l5Zkhwc2dKRjQvRHBobHpXdmhSUEdKRTZGajY0SGM1a3ZBV2VOa3hPWnVK?=
 =?utf-8?B?SGFOSS93SVhPZ3ZjV3Myb0psUCsyR3NHNE9tNzJFcTBycldwYXVWdEZVdFNv?=
 =?utf-8?B?bXhUb3B1c1dGZWI2TlA3R3BrYmloOFhJRndrYjJxS2FZQm9WaHQ0WU9iUWVL?=
 =?utf-8?B?WldJRy9lN0tKNnkwTGFRb2sxM3RjVXZCQTJOSGEzbGNYd3RlaXhFYS82WWJM?=
 =?utf-8?B?aWR3czFJcUJ1RlJwRHVUSTlpT3grdlZPZnN6VjRuZk1zQnU1MDdsK2JmU0hY?=
 =?utf-8?B?V0NWVW5lL1ZpU2ZWc3NBSE5aUUxpdnp4dTFJelU4c2NtNGJadENpcU1nQlJj?=
 =?utf-8?B?RlIwNWVDbFFBVVBJVlZDcGx5MzJBcDB0Mk42RjFtSEZaejZRZ2I1SlgwbTFZ?=
 =?utf-8?B?VjJzZzFDZ0NycHNvQUs1eERvNXN6YWRsTE10VDJ0Y0tyaUw1RmF6RmVLcmlw?=
 =?utf-8?B?WkZpc2h4QzIwZzVzOW9LUFRNK0RUMWpVNjQ2T0lWWUxad0U0NXFCSHd5TkRm?=
 =?utf-8?B?OW1mYTBYOFlIZXBYazlNQkU4SUw2eDJ3MmxaRTFnVEd1K3pLQUlBYTczWlow?=
 =?utf-8?B?QktmaVdnZ2MyYTlqVEQyQnpzZFc5RFJyM0J3NE1iVHNHSmtBb3p6S0JqYzM0?=
 =?utf-8?B?U0xIbVFneVNHY1pORWJHZ3NESy9FTi9LZDdGZzgvbTJLU3k1Z0V0bnhuUmF4?=
 =?utf-8?B?bEpJTjk3d1pwczk0LzV0L2FVMkcxRVpmNHBmYWtjNHZKUUlMT1k3anZZUnQ4?=
 =?utf-8?B?bkRnQjBoZm5GNnVleEM4S1dVSUFxVEhFNDZDcCswRTRSMVIyL3ZyVHV0MEhm?=
 =?utf-8?B?SncvMml4Ui9qUlFVR2NaQWtoNHhWK280U1Z2ejk1ODJNdkd1bHZsMUREZWxL?=
 =?utf-8?B?SE9IV1A1V3BKMm54ZFJNMm5ZdUJ1bCtrZjg4QUxydWVNMXExd3BPb2pLMjFJ?=
 =?utf-8?B?MEpySVZ3NzBzRVpiMkZWK0hqN0JpRkpxYm40Y1VxYkwwTjNjOHAwVXRXZHB2?=
 =?utf-8?B?bllybWpFaVppbGxHZWttbGR6VnFPNU8yMDdpcGVkL0UyVE9QMCs1TzhrZDFz?=
 =?utf-8?B?QlVwYy9rdWp6UmpRL3J5RDdnMm5HUS9xUW11T2dXVnprMWdwdGhpWjJHZHdw?=
 =?utf-8?B?MGVHMndiQWl2eU15NzE4RkxpeVluVE5vMW9tRHAyRFBjbWZBdkNoRmJkREZt?=
 =?utf-8?B?MHlXdVdWNXlGc29tTVdwV1ZoUnpPclphTndhbTI0ZjlMdGIzWURiYTJEU2JK?=
 =?utf-8?B?eW9qdGcyZ1JkTXBaT0dyOVhDb1pCUWVPSUdIMzFFTldEM0lEUFp3b0dyb2hu?=
 =?utf-8?B?MkR3Nm45azdEL1hZbkNrdFNsUjR6TE1zS2t4YWNTK3g1SGNoNWdOMWFsTTZv?=
 =?utf-8?B?Q3dRNlNhWStUekRrVTJGSWRCVDBVZWJiUzhlanZJeUIyT1FvbVk0S3dwZCtw?=
 =?utf-8?B?YnFSQmVkVEtZT2Y0MXJ2OFZhWVdJTFl5NXRVclQzSm1pZTNGKzA0UT09?=
X-Exchange-RoutingPolicyChecked: fuzzSvlmqMXATyGgNK+ROBRsQoNwdKumY/TYHnmNUJsXMiTVJAF1SWvFzBJ16RmNR3ABXlDHuTR12gtgjctV9ElBis6h3pPu8vuf0cSdjhf1rg7+HRdlplbzowX1Pnnu2lX6dMVxMJ5Q0X9zOlz9mRSu0HoTR68xXiJaJDGXzwiZ9TdanDpb8bRCg5JogGJqWtehEp3EiHpu0IO/MDGruE0BIlQ5qc4gaIgCk5/8PX2QnxgOKmwvZgd7M9780DovWCfhD4NFMgTsnQTomgiSNI/qWqd+0DNKybvBnVqOHVjXkvMjwCtOGR9ZxMUXb55Hn2zghdthzi5Cf3IdAra+jw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 153c76f3-b16f-4e69-bb5a-08df51112838
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:43:44.4122 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZCKdU3EZk6B6BNy2T6CIAMZfLX35T00ddOz7OM/WnJVqnSZFRQY/C5845kJfeLj3609Vie+TggunU5iZNgcIJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8000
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------uEEv1JUr5zRmu0TXHGYwj7Wq
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 03-12-2026 11:12, Karthik Poosa wrote:
> Refresh cached stock fan tables and maximum RPM for registered fans after
> fan-control firmware loads. Keep the previous stock table if a complete
> table cannot be read, and keep the previous maximum RPM if its read fails.
> Re-program user tables for fans in manual or full-speed mode.
>
> Serialize refresh with hwmon registration and teardown. Protect cached
> fan data reads against concurrent late-binding updates. Unregister hwmon
> outside registration_lock to avoid deadlocking sysfs callbacks with
> late-binding work. Use drmm for hwmon state shared with the late-binding
> worker so it remains valid until DRM device release.
>
> Signed-off-by: Karthik Poosa<karthik.poosa@intel.com>
> Reviewed-by: Rodrigo Vivi<rodrigo.vivi@intel.com>
> ---
>
> v2:
>   - Compare lbfw->id with XE_LB_FW_FAN_CONTROL. (Soham)
>   - Use xe already in scope. (Soham)
>   - Spell out "late binding" in warnings. (Soham)
>   - Start fans enabled after late binding in automatic mode.
>
> v3:
>   - Serialize the refresh with hwmon registration and teardown. Flush
>     late binding work before releasing hwmon state, and protect
>     fanN_max reads against concurrent max_rps updates.
>
> v4:
>   - Keep the previous stock table if the refresh does not read a
>     complete one.
>   - Re-program user tables of fans in manual or full-speed mode after
>     late binding.
>   - Unregister the hwmon device outside registration_lock, so sysfs
>     callbacks resuming the device cannot deadlock with late binding work.
>   - Keep the previous max RPM if the refresh read fails.
>
> v5:
>   - Fix xe_hwmon_fan_late_binding_update() kernel-doc; it does not read
>     the number of fans. (sashiko)
>   - Drop a v2 note that does not belong to this patch. (sashiko)
>   - Use "late binding" consistently and rename
>     xe_hwmon_fan_update_post_lb() to xe_hwmon_fan_late_binding_update().
>     (Soham)
>   - Use guards for hwmon_lock. (Soham)
>
> v6:
>   - Move late-binding status polling and fan-data refresh into hwmon-owned
>     delayed work.
>   - Poll V1_FAN_PROVISIONED after hwmon registration and resume; avoid
>     waking a runtime-suspended GPU and cancel the work during unregister.
>   - Remove the direct dependency from xe_late_bind_fw.c to xe_hwmon.c.
>   - Read maximum RPM into a temporary value and publish it only after
>     success, preserving the previous cache on mailbox read failure.
>   - Allocate shared hwmon state and locks with drmm so they remain valid
>     until DRM device release.
>   - Protect fan cache visibility checks with hwmon_lock.
>
> v7:
>   - Address review comments form sashiko.
>   - Gate fan provisioning polling on the fan late-binding capability.
>   - Cancel polling synchronously before suspend/FLR state snapshots.
>   - Restart polling before the D3hot resume early return.
>   - Delay the first resume check and retry inactive runtime-PM acquisitions
>     within the existing retry limit; release only acquired PM references.
>   - Replace deprecated system_wq with system_dfl_wq.
>   - Remove the stale acquire/release pairing comment and use WRITE_ONCE()
>     to publish xe->hwmon.
>   - Add few debug logs in fan late binding flow.
>
> v8:
>   - Avoid fan late-binding refreshes on D3hot resume. (Rodrigo)
>     Add fan_late_bind_refresh_pending flag for this.
>
>   drivers/gpu/drm/xe/xe_device.c |   3 +
>   drivers/gpu/drm/xe/xe_hwmon.c  | 202 +++++++++++++++++++++++++++++++--
>   drivers/gpu/drm/xe/xe_hwmon.h  |   2 +
>   drivers/gpu/drm/xe/xe_pm.c     |   1 +
>   4 files changed, 200 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index d11e01ce50ca..5decebc0361a 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1152,6 +1152,8 @@ void xe_device_shutdown(struct xe_device *xe)
>   
>   	drm_dbg(&xe->drm, "Shutting down device\n");
>   
> +	xe_hwmon_unregister(xe);
> +
>   	xe_display_shutdown(xe);
>   
>   	xe_irq_suspend(xe);
> @@ -1465,6 +1467,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>   err_display:
>   	xe_display_pm_resume(xe);
>   	xe_pxp_pm_resume(xe->pxp);
> +	xe_hwmon_suspend_abort(xe);
>   	return err;
>   }
>   
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 236df4c039c7..d366a359c830 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -9,6 +9,7 @@
>   #include <linux/overflow.h>
>   #include <linux/types.h>
>   #include <linux/units.h>
> +#include <linux/workqueue.h>
>   
>   #include <drm/drm_managed.h>
>   #include "regs/xe_gt_regs.h"
> @@ -16,6 +17,7 @@
>   #include "regs/xe_pcode_regs.h"
>   #include "xe_device.h"
>   #include "xe_hwmon.h"
> +#include "xe_late_bind_fw_types.h"
>   #include "xe_log.h"
>   #include "xe_mmio.h"
>   #include "xe_pcode.h"
> @@ -190,6 +192,9 @@ enum fan_table_type {
>   /* Maximum number of fan control points supported by each fan. */
>   #define MAX_FAN_CONTROL_POINTS	10
>   
> +#define XE_FAN_LATE_BIND_POLL_INTERVAL	msecs_to_jiffies(1000)
> +#define XE_FAN_LATE_BIND_POLL_RETRIES	30
> +
>   /* Minimum number of points required for a user fan table. */
>   #define MIN_FAN_CONTROL_POINTS	2
>   
> @@ -276,6 +281,8 @@ struct xe_hwmon {
>   	struct device *hwmon_dev;
>   	/** @xe: Xe device */
>   	struct xe_device *xe;
> +	/** @registration_lock: serialize registration with late binding updates */
> +	struct mutex registration_lock;
>   	/** @hwmon_lock: lock for rw attributes*/
>   	struct mutex hwmon_lock;
>   	/** @scl_shift_power: pkg power unit */
> @@ -300,6 +307,12 @@ struct xe_hwmon {
>   	struct xe_hwmon_thermal_info temp;
>   	/** @tjmax_fan_control_state: saved TjMax fan-control state */
>   	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
> +	/** @fan_late_bind_work: polls for fan firmware provisioning */
> +	struct delayed_work fan_late_bind_work;
> +	/** @fan_late_bind_poll_count: polls since the fan firmware check was queued */
> +	u8 fan_late_bind_poll_count;
> +	/** @fan_late_bind_refresh_pending: fan firmware may have been reloaded */
> +	bool fan_late_bind_refresh_pending;
>   	/** @curve_sda: fan curve sensor attributes */
>   	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
>   	/** @curve_names: names of the fan curve sensor attributes */
> @@ -1710,6 +1723,8 @@ static umode_t xe_hwmon_curve_attributes_visible(struct kobject *kobj,
>   	struct xe_hwmon *hwmon = dev_get_drvdata(dev);
>   	u32 fan = index / XE_CURVE_ATTRS_PER_FAN;
>   
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
>   	/* Manual mode, and thus curve writes, need a stock table, as for pwmN_enable. */
>   	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, fan) ||
>   	    hwmon->fi[fan].fan_table[STOCK_FAN_TABLE].point_count < MIN_FAN_CONTROL_POINTS)
> @@ -2379,7 +2394,10 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   	case hwmon_fan_input:
>   		return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
>   	case hwmon_fan_max:
> +	{
> +		guard(mutex)(&hwmon->hwmon_lock);
>   		return IS_FAN_ENABLED(hwmon, channel) && hwmon->fi[channel].max_rps ? 0444 : 0;
> +	}
>   	default:
>   		return 0;
>   	}
> @@ -2388,6 +2406,8 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   static umode_t
>   xe_hwmon_pwm_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   {
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
>   	/* Manual control starts from the stock table, so it needs a usable curve. */
>   	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, channel) ||
>   	    hwmon->fi[channel].fan_table[STOCK_FAN_TABLE].point_count < MIN_FAN_CONTROL_POINTS)
> @@ -2448,7 +2468,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>   	case hwmon_fan_input:
>   		return xe_hwmon_fan_input_read(hwmon, channel, val);
>   	case hwmon_fan_max:
> -		*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
> +		scoped_guard(mutex, &hwmon->hwmon_lock) {
> +			*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
> +		}
>   		return 0;
>   	default:
>   		return -EOPNOTSUPP;
> @@ -2890,6 +2912,8 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
>   	return xe_hwmon_init_temp_info(hwmon);
>   }
>   
> +static void xe_hwmon_fan_late_bind_work(struct work_struct *work);
> +
>   int xe_hwmon_register(struct xe_device *xe)
>   {
>   	struct device *dev = xe->drm.dev;
> @@ -2905,23 +2929,32 @@ int xe_hwmon_register(struct xe_device *xe)
>   	if (IS_SRIOV_VF(xe))
>   		return 0;
>   
> -	hwmon = devm_kzalloc_obj(dev, *hwmon);
> +	/* drmm keeps this state alive until late binding work is gone at device release. */
> +	hwmon = drmm_kzalloc(&xe->drm, sizeof(*hwmon), GFP_KERNEL);
>   	if (!hwmon)
>   		return -ENOMEM;
>   
> +	INIT_DELAYED_WORK(&hwmon->fan_late_bind_work, xe_hwmon_fan_late_bind_work);
> +
>   	hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
>   
>   	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
>   	for (fan = 0; fan < FAN_MAX; fan++)
>   		hwmon->fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
>   
> -	ret = devm_mutex_init(dev, &hwmon->hwmon_lock);
> +	ret = drmm_mutex_init(&xe->drm, &hwmon->hwmon_lock);
>   	if (ret)
>   		return ret;
>   
> +	ret = drmm_mutex_init(&xe->drm, &hwmon->registration_lock);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&hwmon->registration_lock);
> +
>   	/* There's only one instance of hwmon per device */
>   	hwmon->xe = xe;
> -	xe->hwmon = hwmon;
> +	WRITE_ONCE(xe->hwmon, hwmon);
>   
>   	ret = xe_hwmon_get_preregistration_info(hwmon);
>   	if (ret)
> @@ -2944,11 +2977,17 @@ int xe_hwmon_register(struct xe_device *xe)
>   		xe_log_err(xe, HWMON, ret, "Failed to register xe hwmon\n");
>   		goto err_null_hwmon;
>   	}
> +	if (xe->info.has_fan_control &&
> +	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
> +		hwmon->fan_late_bind_poll_count = 0;
> +		xe_dbg(xe, "queue fan firmware provisioning check\n");
> +		mod_delayed_work(system_dfl_wq, &hwmon->fan_late_bind_work, 0);
> +	}
>   
>   	return 0;
>   
>   err_null_hwmon:
> -	xe->hwmon = NULL;
> +	WRITE_ONCE(xe->hwmon, NULL);
>   	return ret;
>   }
>   
> @@ -2961,11 +3000,27 @@ int xe_hwmon_register(struct xe_device *xe)
>    */
>   void xe_hwmon_unregister(struct xe_device *xe)
>   {
> -	if (!xe->hwmon)
> +	struct xe_hwmon *hwmon;
> +
> +	hwmon = READ_ONCE(xe->hwmon);
> +	if (!hwmon)
> +		return;
> +
> +	/* An in-flight late binding update finishes before xe->hwmon is cleared. */
> +	mutex_lock(&hwmon->registration_lock);
> +	if (READ_ONCE(xe->hwmon) != hwmon) {
> +		mutex_unlock(&hwmon->registration_lock);
>   		return;
> +	}
> +	WRITE_ONCE(xe->hwmon, NULL);
> +	mutex_unlock(&hwmon->registration_lock);
> +	cancel_delayed_work_sync(&hwmon->fan_late_bind_work);
>   
> -	hwmon_device_unregister(xe->hwmon->hwmon_dev);
> -	xe->hwmon = NULL;
> +	/*
> +	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
> +	 * that needs registration_lock.
> +	 */
> +	hwmon_device_unregister(hwmon->hwmon_dev);
>   }
>   
>   /**
> @@ -2983,6 +3038,12 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>   	if (!hwmon || !xe->info.has_fan_control)
>   		return;
>   
> +	cancel_delayed_work_sync(&hwmon->fan_late_bind_work);
> +
> +	scoped_guard(mutex, &hwmon->registration_lock) {
> +		hwmon->fan_late_bind_refresh_pending = !runtime || xe->d3cold.allowed;
> +	}
> +
>   	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
>   	if (runtime && !xe->d3cold.allowed) {
>   		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
> @@ -3033,6 +3094,36 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>   	}
>   }
>   
> +static void xe_hwmon_fan_late_bind_restart(struct xe_hwmon *hwmon)
> +{
> +	struct xe_device *xe = hwmon->xe;
> +
> +	mutex_lock(&hwmon->registration_lock);
> +	if (READ_ONCE(xe->hwmon) == hwmon &&
> +	    hwmon->fan_late_bind_refresh_pending &&
> +	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
> +		hwmon->fan_late_bind_poll_count = 0;
> +		xe_dbg(xe, "restart fan firmware provisioning checks\n");
> +		mod_delayed_work(system_dfl_wq, &hwmon->fan_late_bind_work,
> +				 XE_FAN_LATE_BIND_POLL_INTERVAL);
> +	}
> +	mutex_unlock(&hwmon->registration_lock);
> +}
> +
> +/**
> + * xe_hwmon_suspend_abort - Restart fan provisioning checks after failed suspend
> + * @xe: xe device instance
> + */
> +void xe_hwmon_suspend_abort(struct xe_device *xe)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	xe_hwmon_fan_late_bind_restart(hwmon);
> +}
> +
>   /**
>    * xe_hwmon_resume - Restore hwmon state after resume
>    * @xe: xe device instance
> @@ -3048,6 +3139,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>   	if (!hwmon || !xe->info.has_fan_control)
>   		return;
>   
> +	xe_hwmon_fan_late_bind_restart(hwmon);
> +
>   	if (runtime && !xe->d3cold.allowed) {
>   		xe_dbg(xe, "d3cold not allowed, skipping fan state restore\n");
>   		return;
> @@ -3094,4 +3187,97 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>   	}
>   }
>   
> +static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
> +{
> +	struct xe_device *xe = hwmon->xe;
> +	int fan;
> +
> +	guard(mutex)(&hwmon->registration_lock);
> +	if (READ_ONCE(xe->hwmon) != hwmon)
> +		return;
> +
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
> +	if (xe_hwmon_read_fan_control_info(hwmon))
> +		xe_warn(hwmon->xe, "failed to read stock fan tables after late binding\n");
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		int ret;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan) ||
> +		    (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
> +		     fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED))
> +			continue;
> +
> +		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
> +						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
> +						       USER_FAN_TABLE);
> +		if (ret)
> +			xe_warn(hwmon->xe,
> +				"failed to restore fan %d user table after late binding, ret=%d\n",
> +				fan, ret);
> +	}
> +}
> +
> +static void xe_hwmon_fan_late_bind_work(struct work_struct *work)

This function name is miss leading, it sounds like its doing late 
binding of fan, rather it is refreshing fan data based on Late binding 
status.

Please rename it properly. May be refresh_fan_data_post_lb() or just 
refresh_fan_data().

Similarly for xe_hwmon_fan_late_bind_restart, 
restart_fan_refresh_post_lb() or just restart_fan_refresh().

Patch looks good otherwise.

Acked-by: Badal Nilawar <Badal.Nilawar@intel.com>

Thanks,
Badal

> +{
> +	struct xe_hwmon *hwmon = container_of(to_delayed_work(work),
> +						      struct xe_hwmon, fan_late_bind_work);
> +	struct xe_device *xe = hwmon->xe;
> +	const char *retry_reason;
> +	u32 status = 0;
> +	bool active;
> +	int ret = 0;
> +
> +	active = xe_pm_runtime_get_if_active(xe);
> +	if (!active) {
> +		retry_reason = "device is not runtime active";
> +		goto retry;
> +	}
> +
> +	ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +			    PCODE_MBOX(PCODE_LATE_BINDING, GET_CAPABILITY_STATUS, 0),
> +			    &status, NULL);
> +	if (ret) {
> +		retry_reason = "failed to read fan firmware provisioning status";
> +		goto retry;
> +	}
> +
> +	if (!(status & V1_FAN_SUPPORTED)) {
> +		xe_dbg(xe, "fan firmware does not support fan control (status=%#x)\n", status);
> +		mutex_lock(&hwmon->registration_lock);
> +		hwmon->fan_late_bind_refresh_pending = false;
> +		mutex_unlock(&hwmon->registration_lock);
> +		goto out;
> +	}
> +
> +	if (status & V1_FAN_PROVISIONED) {
> +		xe_dbg(xe, "fan firmware provisioned (status=%#x); refreshing fan data\n", status);
> +		mutex_lock(&hwmon->registration_lock);
> +		hwmon->fan_late_bind_refresh_pending = false;
> +		mutex_unlock(&hwmon->registration_lock);
> +		xe_hwmon_refresh_fan_data(hwmon);
> +		goto out;
> +	}
> +
> +	retry_reason = "fan firmware not provisioned yet";
> +retry:
> +	mutex_lock(&hwmon->registration_lock);
> +	if (READ_ONCE(xe->hwmon) == hwmon &&
> +	    ++hwmon->fan_late_bind_poll_count < XE_FAN_LATE_BIND_POLL_RETRIES) {
> +		xe_dbg(xe, "retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n",
> +		       retry_reason, ret, status, hwmon->fan_late_bind_poll_count,
> +		       XE_FAN_LATE_BIND_POLL_RETRIES);
> +		mod_delayed_work(system_dfl_wq, &hwmon->fan_late_bind_work,
> +				 XE_FAN_LATE_BIND_POLL_INTERVAL);
> +	} else if (READ_ONCE(xe->hwmon) == hwmon) {
> +		xe_dbg(xe, "timed out waiting for fan firmware provisioning\n");
> +	}
> +	mutex_unlock(&hwmon->registration_lock);
> +out:
> +	if (active)
> +		xe_pm_runtime_put(xe);
> +}
> +
>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
> index 50874b6b6527..4eba2bbcc469 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.h
> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
> @@ -14,11 +14,13 @@ struct xe_device;
>   int xe_hwmon_register(struct xe_device *xe);
>   void xe_hwmon_unregister(struct xe_device *xe);
>   void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
> +void xe_hwmon_suspend_abort(struct xe_device *xe);
>   void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>   #else
>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>   static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
> +static inline void xe_hwmon_suspend_abort(struct xe_device *xe) {}
>   static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>   #endif
>   
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 4d4b398cbeda..65728995cb81 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -608,6 +608,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>   	xe_pm_update_pme_enabled(xe, false);
>   	xe_display_pm_runtime_resume(xe);
>   	xe_pxp_pm_resume(xe->pxp);
> +	xe_hwmon_suspend_abort(xe);
>   out:
>   	xe_rpm_lockmap_release(xe);
>   	xe_pm_write_callback_task(xe, NULL);
--------------uEEv1JUr5zRmu0TXHGYwj7Wq
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 03-12-2026 11:12, Karthik Poosa
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261203054211.2277454-11-karthik.poosa@intel.com">
      <pre wrap="" class="moz-quote-pre">Refresh cached stock fan tables and maximum RPM for registered fans after
fan-control firmware loads. Keep the previous stock table if a complete
table cannot be read, and keep the previous maximum RPM if its read fails.
Re-program user tables for fans in manual or full-speed mode.

Serialize refresh with hwmon registration and teardown. Protect cached
fan data reads against concurrent late-binding updates. Unregister hwmon
outside registration_lock to avoid deadlocking sysfs callbacks with
late-binding work. Use drmm for hwmon state shared with the late-binding
worker so it remains valid until DRM device release.

Signed-off-by: Karthik Poosa <a class="moz-txt-link-rfc2396E" href="mailto:karthik.poosa@intel.com">&lt;karthik.poosa@intel.com&gt;</a>
Reviewed-by: Rodrigo Vivi <a class="moz-txt-link-rfc2396E" href="mailto:rodrigo.vivi@intel.com">&lt;rodrigo.vivi@intel.com&gt;</a>
---

v2:
 - Compare lbfw-&gt;id with XE_LB_FW_FAN_CONTROL. (Soham)
 - Use xe already in scope. (Soham)
 - Spell out &quot;late binding&quot; in warnings. (Soham)
 - Start fans enabled after late binding in automatic mode.

v3:
 - Serialize the refresh with hwmon registration and teardown. Flush
   late binding work before releasing hwmon state, and protect
   fanN_max reads against concurrent max_rps updates.

v4:
 - Keep the previous stock table if the refresh does not read a
   complete one.
 - Re-program user tables of fans in manual or full-speed mode after
   late binding.
 - Unregister the hwmon device outside registration_lock, so sysfs
   callbacks resuming the device cannot deadlock with late binding work.
 - Keep the previous max RPM if the refresh read fails.

v5:
 - Fix xe_hwmon_fan_late_binding_update() kernel-doc; it does not read
   the number of fans. (sashiko)
 - Drop a v2 note that does not belong to this patch. (sashiko)
 - Use &quot;late binding&quot; consistently and rename
   xe_hwmon_fan_update_post_lb() to xe_hwmon_fan_late_binding_update().
   (Soham)
 - Use guards for hwmon_lock. (Soham)

v6:
 - Move late-binding status polling and fan-data refresh into hwmon-owned
   delayed work.
 - Poll V1_FAN_PROVISIONED after hwmon registration and resume; avoid
   waking a runtime-suspended GPU and cancel the work during unregister.
 - Remove the direct dependency from xe_late_bind_fw.c to xe_hwmon.c.
 - Read maximum RPM into a temporary value and publish it only after
   success, preserving the previous cache on mailbox read failure.
 - Allocate shared hwmon state and locks with drmm so they remain valid
   until DRM device release.
 - Protect fan cache visibility checks with hwmon_lock.

v7:
 - Address review comments form sashiko.
 - Gate fan provisioning polling on the fan late-binding capability.
 - Cancel polling synchronously before suspend/FLR state snapshots.
 - Restart polling before the D3hot resume early return.
 - Delay the first resume check and retry inactive runtime-PM acquisitions
   within the existing retry limit; release only acquired PM references.
 - Replace deprecated system_wq with system_dfl_wq.
 - Remove the stale acquire/release pairing comment and use WRITE_ONCE()
   to publish xe-&gt;hwmon.
 - Add few debug logs in fan late binding flow.

v8:
 - Avoid fan late-binding refreshes on D3hot resume. (Rodrigo)
   Add fan_late_bind_refresh_pending flag for this.

 drivers/gpu/drm/xe/xe_device.c |   3 +
 drivers/gpu/drm/xe/xe_hwmon.c  | 202 +++++++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hwmon.h  |   2 +
 drivers/gpu/drm/xe/xe_pm.c     |   1 +
 4 files changed, 200 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d11e01ce50ca..5decebc0361a 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1152,6 +1152,8 @@ void xe_device_shutdown(struct xe_device *xe)
 
 	drm_dbg(&amp;xe-&gt;drm, &quot;Shutting down device\n&quot;);
 
+	xe_hwmon_unregister(xe);
+
 	xe_display_shutdown(xe);
 
 	xe_irq_suspend(xe);
@@ -1465,6 +1467,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 err_display:
 	xe_display_pm_resume(xe);
 	xe_pxp_pm_resume(xe-&gt;pxp);
+	xe_hwmon_suspend_abort(xe);
 	return err;
 }
 
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 236df4c039c7..d366a359c830 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -9,6 +9,7 @@
 #include &lt;linux/overflow.h&gt;
 #include &lt;linux/types.h&gt;
 #include &lt;linux/units.h&gt;
+#include &lt;linux/workqueue.h&gt;
 
 #include &lt;drm/drm_managed.h&gt;
 #include &quot;regs/xe_gt_regs.h&quot;
@@ -16,6 +17,7 @@
 #include &quot;regs/xe_pcode_regs.h&quot;
 #include &quot;xe_device.h&quot;
 #include &quot;xe_hwmon.h&quot;
+#include &quot;xe_late_bind_fw_types.h&quot;
 #include &quot;xe_log.h&quot;
 #include &quot;xe_mmio.h&quot;
 #include &quot;xe_pcode.h&quot;
@@ -190,6 +192,9 @@ enum fan_table_type {
 /* Maximum number of fan control points supported by each fan. */
 #define MAX_FAN_CONTROL_POINTS	10
 
+#define XE_FAN_LATE_BIND_POLL_INTERVAL	msecs_to_jiffies(1000)
+#define XE_FAN_LATE_BIND_POLL_RETRIES	30
+
 /* Minimum number of points required for a user fan table. */
 #define MIN_FAN_CONTROL_POINTS	2
 
@@ -276,6 +281,8 @@ struct xe_hwmon {
 	struct device *hwmon_dev;
 	/** @xe: Xe device */
 	struct xe_device *xe;
+	/** @registration_lock: serialize registration with late binding updates */
+	struct mutex registration_lock;
 	/** @hwmon_lock: lock for rw attributes*/
 	struct mutex hwmon_lock;
 	/** @scl_shift_power: pkg power unit */
@@ -300,6 +307,12 @@ struct xe_hwmon {
 	struct xe_hwmon_thermal_info temp;
 	/** @tjmax_fan_control_state: saved TjMax fan-control state */
 	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
+	/** @fan_late_bind_work: polls for fan firmware provisioning */
+	struct delayed_work fan_late_bind_work;
+	/** @fan_late_bind_poll_count: polls since the fan firmware check was queued */
+	u8 fan_late_bind_poll_count;
+	/** @fan_late_bind_refresh_pending: fan firmware may have been reloaded */
+	bool fan_late_bind_refresh_pending;
 	/** @curve_sda: fan curve sensor attributes */
 	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
 	/** @curve_names: names of the fan curve sensor attributes */
@@ -1710,6 +1723,8 @@ static umode_t xe_hwmon_curve_attributes_visible(struct kobject *kobj,
 	struct xe_hwmon *hwmon = dev_get_drvdata(dev);
 	u32 fan = index / XE_CURVE_ATTRS_PER_FAN;
 
+	guard(mutex)(&amp;hwmon-&gt;hwmon_lock);
+
 	/* Manual mode, and thus curve writes, need a stock table, as for pwmN_enable. */
 	if (!hwmon-&gt;xe-&gt;info.has_fan_control || !IS_FAN_ENABLED(hwmon, fan) ||
 	    hwmon-&gt;fi[fan].fan_table[STOCK_FAN_TABLE].point_count &lt; MIN_FAN_CONTROL_POINTS)
@@ -2379,7 +2394,10 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	case hwmon_fan_input:
 		return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
 	case hwmon_fan_max:
+	{
+		guard(mutex)(&amp;hwmon-&gt;hwmon_lock);
 		return IS_FAN_ENABLED(hwmon, channel) &amp;&amp; hwmon-&gt;fi[channel].max_rps ? 0444 : 0;
+	}
 	default:
 		return 0;
 	}
@@ -2388,6 +2406,8 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 static umode_t
 xe_hwmon_pwm_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 {
+	guard(mutex)(&amp;hwmon-&gt;hwmon_lock);
+
 	/* Manual control starts from the stock table, so it needs a usable curve. */
 	if (!hwmon-&gt;xe-&gt;info.has_fan_control || !IS_FAN_ENABLED(hwmon, channel) ||
 	    hwmon-&gt;fi[channel].fan_table[STOCK_FAN_TABLE].point_count &lt; MIN_FAN_CONTROL_POINTS)
@@ -2448,7 +2468,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 	case hwmon_fan_input:
 		return xe_hwmon_fan_input_read(hwmon, channel, val);
 	case hwmon_fan_max:
-		*val = mul_u32_u32(hwmon-&gt;fi[channel].max_rps, 60);
+		scoped_guard(mutex, &amp;hwmon-&gt;hwmon_lock) {
+			*val = mul_u32_u32(hwmon-&gt;fi[channel].max_rps, 60);
+		}
 		return 0;
 	default:
 		return -EOPNOTSUPP;
@@ -2890,6 +2912,8 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
 	return xe_hwmon_init_temp_info(hwmon);
 }
 
+static void xe_hwmon_fan_late_bind_work(struct work_struct *work);
+
 int xe_hwmon_register(struct xe_device *xe)
 {
 	struct device *dev = xe-&gt;drm.dev;
@@ -2905,23 +2929,32 @@ int xe_hwmon_register(struct xe_device *xe)
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	hwmon = devm_kzalloc_obj(dev, *hwmon);
+	/* drmm keeps this state alive until late binding work is gone at device release. */
+	hwmon = drmm_kzalloc(&amp;xe-&gt;drm, sizeof(*hwmon), GFP_KERNEL);
 	if (!hwmon)
 		return -ENOMEM;
 
+	INIT_DELAYED_WORK(&amp;hwmon-&gt;fan_late_bind_work, xe_hwmon_fan_late_bind_work);
+
 	hwmon-&gt;tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
 
 	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
 	for (fan = 0; fan &lt; FAN_MAX; fan++)
 		hwmon-&gt;fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
 
-	ret = devm_mutex_init(dev, &amp;hwmon-&gt;hwmon_lock);
+	ret = drmm_mutex_init(&amp;xe-&gt;drm, &amp;hwmon-&gt;hwmon_lock);
 	if (ret)
 		return ret;
 
+	ret = drmm_mutex_init(&amp;xe-&gt;drm, &amp;hwmon-&gt;registration_lock);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&amp;hwmon-&gt;registration_lock);
+
 	/* There's only one instance of hwmon per device */
 	hwmon-&gt;xe = xe;
-	xe-&gt;hwmon = hwmon;
+	WRITE_ONCE(xe-&gt;hwmon, hwmon);
 
 	ret = xe_hwmon_get_preregistration_info(hwmon);
 	if (ret)
@@ -2944,11 +2977,17 @@ int xe_hwmon_register(struct xe_device *xe)
 		xe_log_err(xe, HWMON, ret, &quot;Failed to register xe hwmon\n&quot;);
 		goto err_null_hwmon;
 	}
+	if (xe-&gt;info.has_fan_control &amp;&amp;
+	    (xe-&gt;info.late_bind_mask &amp; BIT(XE_LB_FW_FAN_CONTROL))) {
+		hwmon-&gt;fan_late_bind_poll_count = 0;
+		xe_dbg(xe, &quot;queue fan firmware provisioning check\n&quot;);
+		mod_delayed_work(system_dfl_wq, &amp;hwmon-&gt;fan_late_bind_work, 0);
+	}
 
 	return 0;
 
 err_null_hwmon:
-	xe-&gt;hwmon = NULL;
+	WRITE_ONCE(xe-&gt;hwmon, NULL);
 	return ret;
 }
 
@@ -2961,11 +3000,27 @@ int xe_hwmon_register(struct xe_device *xe)
  */
 void xe_hwmon_unregister(struct xe_device *xe)
 {
-	if (!xe-&gt;hwmon)
+	struct xe_hwmon *hwmon;
+
+	hwmon = READ_ONCE(xe-&gt;hwmon);
+	if (!hwmon)
+		return;
+
+	/* An in-flight late binding update finishes before xe-&gt;hwmon is cleared. */
+	mutex_lock(&amp;hwmon-&gt;registration_lock);
+	if (READ_ONCE(xe-&gt;hwmon) != hwmon) {
+		mutex_unlock(&amp;hwmon-&gt;registration_lock);
 		return;
+	}
+	WRITE_ONCE(xe-&gt;hwmon, NULL);
+	mutex_unlock(&amp;hwmon-&gt;registration_lock);
+	cancel_delayed_work_sync(&amp;hwmon-&gt;fan_late_bind_work);
 
-	hwmon_device_unregister(xe-&gt;hwmon-&gt;hwmon_dev);
-	xe-&gt;hwmon = NULL;
+	/*
+	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
+	 * that needs registration_lock.
+	 */
+	hwmon_device_unregister(hwmon-&gt;hwmon_dev);
 }
 
 /**
@@ -2983,6 +3038,12 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
 	if (!hwmon || !xe-&gt;info.has_fan_control)
 		return;
 
+	cancel_delayed_work_sync(&amp;hwmon-&gt;fan_late_bind_work);
+
+	scoped_guard(mutex, &amp;hwmon-&gt;registration_lock) {
+		hwmon-&gt;fan_late_bind_refresh_pending = !runtime || xe-&gt;d3cold.allowed;
+	}
+
 	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
 	if (runtime &amp;&amp; !xe-&gt;d3cold.allowed) {
 		xe_dbg(xe, &quot;d3cold not allowed, skipping fan state snapshot\n&quot;);
@@ -3033,6 +3094,36 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
 	}
 }
 
+static void xe_hwmon_fan_late_bind_restart(struct xe_hwmon *hwmon)
+{
+	struct xe_device *xe = hwmon-&gt;xe;
+
+	mutex_lock(&amp;hwmon-&gt;registration_lock);
+	if (READ_ONCE(xe-&gt;hwmon) == hwmon &amp;&amp;
+	    hwmon-&gt;fan_late_bind_refresh_pending &amp;&amp;
+	    (xe-&gt;info.late_bind_mask &amp; BIT(XE_LB_FW_FAN_CONTROL))) {
+		hwmon-&gt;fan_late_bind_poll_count = 0;
+		xe_dbg(xe, &quot;restart fan firmware provisioning checks\n&quot;);
+		mod_delayed_work(system_dfl_wq, &amp;hwmon-&gt;fan_late_bind_work,
+				 XE_FAN_LATE_BIND_POLL_INTERVAL);
+	}
+	mutex_unlock(&amp;hwmon-&gt;registration_lock);
+}
+
+/**
+ * xe_hwmon_suspend_abort - Restart fan provisioning checks after failed suspend
+ * @xe: xe device instance
+ */
+void xe_hwmon_suspend_abort(struct xe_device *xe)
+{
+	struct xe_hwmon *hwmon = READ_ONCE(xe-&gt;hwmon);
+
+	if (!hwmon || !xe-&gt;info.has_fan_control)
+		return;
+
+	xe_hwmon_fan_late_bind_restart(hwmon);
+}
+
 /**
  * xe_hwmon_resume - Restore hwmon state after resume
  * @xe: xe device instance
@@ -3048,6 +3139,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
 	if (!hwmon || !xe-&gt;info.has_fan_control)
 		return;
 
+	xe_hwmon_fan_late_bind_restart(hwmon);
+
 	if (runtime &amp;&amp; !xe-&gt;d3cold.allowed) {
 		xe_dbg(xe, &quot;d3cold not allowed, skipping fan state restore\n&quot;);
 		return;
@@ -3094,4 +3187,97 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
 	}
 }
 
+static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
+{
+	struct xe_device *xe = hwmon-&gt;xe;
+	int fan;
+
+	guard(mutex)(&amp;hwmon-&gt;registration_lock);
+	if (READ_ONCE(xe-&gt;hwmon) != hwmon)
+		return;
+
+	guard(mutex)(&amp;hwmon-&gt;hwmon_lock);
+
+	if (xe_hwmon_read_fan_control_info(hwmon))
+		xe_warn(hwmon-&gt;xe, &quot;failed to read stock fan tables after late binding\n&quot;);
+
+	for (fan = 0; fan &lt; FAN_MAX; fan++) {
+		struct xe_hwmon_fan_info *fi = &amp;hwmon-&gt;fi[fan];
+		int ret;
+
+		if (!IS_FAN_ENABLED(hwmon, fan) ||
+		    (fi-&gt;pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &amp;&amp;
+		     fi-&gt;pwm_enable_mode != XE_FAN_PWM_FULL_SPEED))
+			continue;
+
+		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
+						       fi-&gt;pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
+						       USER_FAN_TABLE);
+		if (ret)
+			xe_warn(hwmon-&gt;xe,
+				&quot;failed to restore fan %d user table after late binding, ret=%d\n&quot;,
+				fan, ret);
+	}
+}
+
+static void xe_hwmon_fan_late_bind_work(struct work_struct *work)</pre>
    </blockquote>
    <p>This function name is miss leading, it sounds like its doing late
      binding of fan, rather it is refreshing fan data based on Late
      binding status.&nbsp;</p>
    <p>Please rename it properly. May be refresh_fan_data_post_lb() or
      just refresh_fan_data().&nbsp;</p>
    <p>Similarly for xe_hwmon_fan_late_bind_restart,&nbsp;
      restart_fan_refresh_post_lb() or just restart_fan_refresh().</p>
    <p>Patch looks good otherwise.&nbsp;</p>
    <p>Acked-by: Badal Nilawar <a class="moz-txt-link-rfc2396E" href="mailto:Badal.Nilawar@intel.com">&lt;Badal.Nilawar@intel.com&gt;</a></p>
    <p>
      <style>
</style></p>
    <p>
      <style>a {
    text-decoration: none;
    color: #464feb;
}tr th, tr td {
    border: 1px solid #e6e6e6;
}tr th {
    background-color: #f5f5f5;
}</style></p>
    <p>Thanks,<br>
      Badal&nbsp;&nbsp;</p>
    <blockquote type="cite" cite="mid:20261203054211.2277454-11-karthik.poosa@intel.com">
      <pre wrap="" class="moz-quote-pre">
+{
+	struct xe_hwmon *hwmon = container_of(to_delayed_work(work),
+						      struct xe_hwmon, fan_late_bind_work);
+	struct xe_device *xe = hwmon-&gt;xe;
+	const char *retry_reason;
+	u32 status = 0;
+	bool active;
+	int ret = 0;
+
+	active = xe_pm_runtime_get_if_active(xe);
+	if (!active) {
+		retry_reason = &quot;device is not runtime active&quot;;
+		goto retry;
+	}
+
+	ret = xe_pcode_read(xe_device_get_root_tile(xe),
+			    PCODE_MBOX(PCODE_LATE_BINDING, GET_CAPABILITY_STATUS, 0),
+			    &amp;status, NULL);
+	if (ret) {
+		retry_reason = &quot;failed to read fan firmware provisioning status&quot;;
+		goto retry;
+	}
+
+	if (!(status &amp; V1_FAN_SUPPORTED)) {
+		xe_dbg(xe, &quot;fan firmware does not support fan control (status=%#x)\n&quot;, status);
+		mutex_lock(&amp;hwmon-&gt;registration_lock);
+		hwmon-&gt;fan_late_bind_refresh_pending = false;
+		mutex_unlock(&amp;hwmon-&gt;registration_lock);
+		goto out;
+	}
+
+	if (status &amp; V1_FAN_PROVISIONED) {
+		xe_dbg(xe, &quot;fan firmware provisioned (status=%#x); refreshing fan data\n&quot;, status);
+		mutex_lock(&amp;hwmon-&gt;registration_lock);
+		hwmon-&gt;fan_late_bind_refresh_pending = false;
+		mutex_unlock(&amp;hwmon-&gt;registration_lock);
+		xe_hwmon_refresh_fan_data(hwmon);
+		goto out;
+	}
+
+	retry_reason = &quot;fan firmware not provisioned yet&quot;;
+retry:
+	mutex_lock(&amp;hwmon-&gt;registration_lock);
+	if (READ_ONCE(xe-&gt;hwmon) == hwmon &amp;&amp;
+	    ++hwmon-&gt;fan_late_bind_poll_count &lt; XE_FAN_LATE_BIND_POLL_RETRIES) {
+		xe_dbg(xe, &quot;retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n&quot;,
+		       retry_reason, ret, status, hwmon-&gt;fan_late_bind_poll_count,
+		       XE_FAN_LATE_BIND_POLL_RETRIES);
+		mod_delayed_work(system_dfl_wq, &amp;hwmon-&gt;fan_late_bind_work,
+				 XE_FAN_LATE_BIND_POLL_INTERVAL);
+	} else if (READ_ONCE(xe-&gt;hwmon) == hwmon) {
+		xe_dbg(xe, &quot;timed out waiting for fan firmware provisioning\n&quot;);
+	}
+	mutex_unlock(&amp;hwmon-&gt;registration_lock);
+out:
+	if (active)
+		xe_pm_runtime_put(xe);
+}
+
 MODULE_IMPORT_NS(&quot;INTEL_PMT_TELEMETRY&quot;);
diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
index 50874b6b6527..4eba2bbcc469 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.h
+++ b/drivers/gpu/drm/xe/xe_hwmon.h
@@ -14,11 +14,13 @@ struct xe_device;
 int xe_hwmon_register(struct xe_device *xe);
 void xe_hwmon_unregister(struct xe_device *xe);
 void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
+void xe_hwmon_suspend_abort(struct xe_device *xe);
 void xe_hwmon_resume(struct xe_device *xe, bool runtime);
 #else
 static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
 static inline void xe_hwmon_unregister(struct xe_device *xe) { }
 static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
+static inline void xe_hwmon_suspend_abort(struct xe_device *xe) {}
 static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
 #endif
 
diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index 4d4b398cbeda..65728995cb81 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -608,6 +608,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
 	xe_pm_update_pme_enabled(xe, false);
 	xe_display_pm_runtime_resume(xe);
 	xe_pxp_pm_resume(xe-&gt;pxp);
+	xe_hwmon_suspend_abort(xe);
 out:
 	xe_rpm_lockmap_release(xe);
 	xe_pm_write_callback_task(xe, NULL);
</pre>
    </blockquote>
  </body>
</html>

--------------uEEv1JUr5zRmu0TXHGYwj7Wq--
