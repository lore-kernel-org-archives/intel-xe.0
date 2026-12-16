Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55239606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 10:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dxVxGyNx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B17710E376;
	Wed, 16 Dec 2026 10:57:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89B5210E732
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 10:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797418616; x=1828954616;
 h=date:from:to:subject:message-id:references:in-reply-to:
 mime-version; bh=GxFwUM0/ghZSK99n2SXw1pyP1+Eu1KiNUvU70UPJ6JQ=;
 b=dxVxGyNxcC/RUWoqIjL1PmSUB1dqWd9hCwHFDrWt7/XqjXdjASgbJ8Gh
 k3VW+ACkJhD/m1QeYV7Ue6gq7ThxS/O3BGxa+Is9+Dkee/P9jVRaMg6N8
 ex+jRyHz6Y65NCbH5WCFOAHzGfgg5Pm0FW2DE4cFPQH+nx1N96ZJNUUwK
 dvoIieVwlEJGQN3xlHG2qHt3bsekfc1/xK+3HC2zsN3BnIReISggdULTO
 vBgxj6+hogHDffWIZ2d+Ig3rqswSREpY4PhwQYjfqBtpNOHlMEQHHWgvi
 yzacEm7qo6yFZRP10OxCY2ZpYP9KtWwQzgjkhdmmsVDaOrkZeE//Fw4IH A==;
X-CSE-ConnectionGUID: CttKgRaiRVyQdd9Zi2GWMQ==
X-CSE-MsgGUID: 3AiiNAt1RJuFgmJAoClwNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6573118"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6573118"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:56:56 -0800
X-CSE-ConnectionGUID: msgaiAGlSzy8DE2h38Y1cQ==
X-CSE-MsgGUID: 9pm7qmpaSHGKIf9XWuTmoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17474466"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:56:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:56:55 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 02:56:55 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.15) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:56:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AyYHjOm1B/YZnuzfWX8V9tE9shZ1aRYiVOJhHgCq+JtXU4jufYdSMXkuod4vfnyWfTEuI6goU1pKHO57H+EXAZhB0+uotUYeRa5WqMQbqswU4bC3Zk4yoxzPdUi2O379BEldnCWKtCqWS9NEdHU+y4RKSfahaFptyqSu/d8SqzgjWFPfMj1dsOyt2InLbGJj0QeIsHwMTHVICPmEE8CU8lSFvHn+v097DKjiLrsDpD2YzMGJCobNCEwWF18RosiK1e0+QGoFetEyO75sJtrCWTJwgViFElNOSa/gXz6a/8e9IHC+Fi7WNWGFM7BpPTQZDsKvAqMBrTStpC4sVH9w9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GxFwUM0/ghZSK99n2SXw1pyP1+Eu1KiNUvU70UPJ6JQ=;
 b=gK1wY+bqwKncaw2B+h3SDKEVwc2PcBPjKvPnbRFbvsdJ+nj1pQ1Rn+MEA0DM8mUMdAhqS6xj4uxp3+0hsQupEpE3kUeIMyvpl5slNZpFiyR3S6kxVy8/S72NMlscBjEZ4GnqCRy5RAMnf3ggnA6HPLEoAjqmW7FgtTkNsD7Af5ujs/Ke9PyFMBPLroB6ZwHRkcRWlf51DKPB65T0nWMnp1hCRnnKFy9qjgj1ZJK9xi2f/rJl9D2zmdGJXE5sagKuMe4rz8CK8Rh1a6HmF8f+dscYYt5IZVjJwizEmJSe0dyCHho30xtZrTHybrigXfUvLe+qMt0UOel94Lq89wDruQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by EAYPR11MB103376.namprd11.prod.outlook.com (2603:10b6:303:2f8::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 10:56:45 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 10:56:45 +0000
Date: Wed, 16 Dec 2026 11:56:39 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
Subject: Re: =?utf-8?Q?=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_Spli?=
 =?utf-8?Q?t?= GuC doorbells manager into usable and shareable pools (rev2)
Message-ID: <20261216105639.7denukm3uelalmfc@intel.com>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
 <179711293261.1075.13969595223227382461@6630a4f26a2b>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179711293261.1075.13969595223227382461@6630a4f26a2b>
X-ClientProxiedBy: TL0P290CA0009.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::6)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|EAYPR11MB103376:EE_
X-MS-Office365-Filtering-Correlation-Id: f7a6be2f-d343-496d-d90e-08df5b634689
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009221727099003|261009223027099003|261102123227099003|261009223327099003|261009221227099003|261028144727099003|261021123027099003|261022075727099003|261026135527099003|261022113327099003|261026140227099003|261021130227099003|261021135927099003|261022115727099003|261022105027099003|261021121427099003|261026130827099003|261021133027099003|261009220027099003|6133799003|11063799006|56012099006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: lE1423D1Pct8fs39gff8Uos7Q1qFF34LvIgZHcLHxdcen9SCiGvhrMwwJR+1p0Sv6vReRexL92JPNkGy5Bdkg5fy4LmQM6whr2JSXPHm66NYVZaxTqehUDtUb8e3KZILMP+jsUHTq/LaBgP/yQ+mufNXJ5vfxsEUGWt/Z42/R0jlwYjt7x/booc/YIfdUImGlUmhWl2hdIxqNonN4TSZwjC5dAsUZtFc9Lhnt3ep6W4rerqSF6gp9XYd/oCJsIUIZcgYR14UgpmyAKKBoQom2hXkP/NdWnLk53NJOhGsHfFGSCiJ+G8MoGOz8wQzus6x6WyJXj5GryF803VKdVfNQPCAfNDBkHXUpcR9ouL5icqibHJXfT87Fyb4Q8BtD0pQ/kPQV8aGyLr+iAbybguoWaRLZsGK/WsQz3Inik2Ai6yktaLd/SeYKlwRHhrBVwBJKRU46UoTml7gpr+vSOBSgncu7JOFq+XYc/oknV6TaNZvNcqLiesmFSr6n9TsL92cuMCD2lQ1iTbQEeW0ZlnHUELN1AzHZU6q9JhFVrLUevnAiljoTQhjJe7XoMsSjGusSYsQ+lUEanYrQNh1/fCJjYWSKN3VurFLh6WTWlxqEjg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009221727099003)(261009223027099003)(261102123227099003)(261009223327099003)(261009221227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026135527099003)(261022113327099003)(261026140227099003)(261021130227099003)(261021135927099003)(261022115727099003)(261022105027099003)(261021121427099003)(261026130827099003)(261021133027099003)(261009220027099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDd4MnlXaWpaTXp6ZFIxUG9vVWxTWkRNMytjdStDaHg0UExsSmcrZ3F6MDla?=
 =?utf-8?B?OFJBd0Z6MVEzMmRBV0NYZHZMMzZUMUh0ZVFSa21jUnpWY1VmSzgyOHR1cnVP?=
 =?utf-8?B?TDdQMUdYdkxwR21FTktHRTBPSkF2TW5Ob0FzWExyRHpIOGJyS1RXY2dOVE9W?=
 =?utf-8?B?UE9kekdpQW9HRFRUamVjaW5DbDJ6MXNGdSsxWW9IVHpWUjd2ZFFoaXJyK3VZ?=
 =?utf-8?B?Qy9oaGk2OC8wMkk1K2p3MkNPSW1keCs5cFpVYmJLeENLMUIyNURzZ3N6am5G?=
 =?utf-8?B?cER4c0ltQ245UTR0TE5pcFB4MkFCa2lvTk52b09HWGtpWjJDUVd4VmszeVNu?=
 =?utf-8?B?VklHaEJmKzhtNjd3d3ZiOElvRXpWMTNBRGY0TzRnZkM3MExkallEMnpLS2th?=
 =?utf-8?B?ZDgrWStKRWFOdDQ0YkJFRk8za0tFN2cvWWZUTkNXRWJQeGM2Q0RweHp4TTVZ?=
 =?utf-8?B?ZEZ4MFF0NkM0dlgxYnZGdDRhcDZCWlpydk5NeWNSVEEydWgrZVIrVTNUTXh2?=
 =?utf-8?B?V0NoVlFzQzJndHNlRDhEOVRxc2NnR0xZcTFLRDBrSWN6Z1VQbExKTENscHNs?=
 =?utf-8?B?VVNqOThRODdKTXJ5cklZam9GTUNwdVVyNEpvQnA5UE5leGY1V3p4cUN1V1Fk?=
 =?utf-8?B?M09YTDA3dVJpZVFESktZbG5iYXIzTVA5WGxVMXJ4eFFNVU5NUXdRQXRGYjNK?=
 =?utf-8?B?blp6MmN4eXgvdkl3Vm1JQzljN25jaGR4a3VCcWY5TkhTQm1yYzlrdHl3RzA2?=
 =?utf-8?B?bjdKZU1KVFZyQnB1TDduQ0doNEJCRHNEeDF0TGVDQlVpZXNOdlpwcHZIMWM5?=
 =?utf-8?B?ZEFjbTJ3a3hQdzAzS0ZsS0xCa3I0dStOTGUvWWgvR0c0Z1hWT2o2cnhQeXc3?=
 =?utf-8?B?Sk1XNGhvVmYyblpWTGkzVFBCbWFvL1ZyTnhHY25Ec042ejc3VStDbW1QUUU0?=
 =?utf-8?B?WUdUb3B1SFNCekxLYzdqMWxKRVBNNlBqeGlTVEZ4c0pQcXJDZ0d0a1cvekRo?=
 =?utf-8?B?ZDhIR1pHb054QTkzcU1mb1l3bGxsUU52MUI1bFR0Sks0SVB6WllNMG9XZlZv?=
 =?utf-8?B?TnhoZnUxTDRuVWJrUHNPQ2pkRGJFYzg2WldqblcwRjRHREJYcFN6THFVWDFl?=
 =?utf-8?B?QzJYU3JBa0tPaDdSM0dCdktJNm1YaDhyMGtmQ1pqS1gxTFU0ZGpWSWI5WTF0?=
 =?utf-8?B?d2MxY0lnSXlyamVLV1VEYXBaaWMreFVpWWpvS2d1UHhXd2FZS2RocEFkSkxR?=
 =?utf-8?B?REgwTFJISDFZTHNpdUFORjVkdHF1ZWIyOUNHUDA2REczNm1yZldyMVE3cklw?=
 =?utf-8?B?VXZxdFRMYTV2R0VoTWxqUWhvM2N1ejhBQmREUGd5Nit0Uk4wZ0ZrejBLTXY0?=
 =?utf-8?B?T2ZualFzR2tLcUY2U2ZkRXhhczhsTUxNUE5NbVlLZE5EVThLMmdDbXkrOWho?=
 =?utf-8?B?R1FYV1ZXL2lwaklZTjRCUyt3YXhTS2dWZ0FueDI3Mk5sL3dnMFVwYXZnK0Nr?=
 =?utf-8?B?V3NmanpkcUJQRS9HTTNTQkNBTXVmWVN1bndxeE9DUFZNMzNqbnJFRzN4K09S?=
 =?utf-8?B?Tm5GZDMwYXJ4cEU5Y0JtMkpZdmMyZUFmb1VVMTZZcUZCYmI0NGdDZDJmeS9z?=
 =?utf-8?B?WWozdVhSTUxyaFVRaXE4dU5SbnIzNU1tYnpSbURCUytNcklQR3JSU2VXbWtX?=
 =?utf-8?B?SXQycW1lU3oyaWRrSE5BcVphbnhMZEdEam9uQ0hWT0ZGamUzZzk1b0c3T3dB?=
 =?utf-8?B?WDREam8xZ2ZpUVZCcUZJa0dUSGdNODJBcThMdXVBSzI0ZlZuRXp6Y3pieStq?=
 =?utf-8?B?bnNKb3YrRE5FUmxXanZQWnFpMEVhd05ZOGg3aXR4Y0ErMHlLMkY5THR0Zkp2?=
 =?utf-8?B?NVU5NG5Ob2JqeHFFVXVodDRnWmErM1RvWmN6K0N6OTNxSmg2QmhSU0NCc0tS?=
 =?utf-8?B?YkNCTjZmVlVUMjZncTBNZk1UcFRCS3NORmx4a01hWWw3eVViVXBCenlCb1Nz?=
 =?utf-8?B?ZmovRGtmOUtnWmNYMTN1b1RRSTlwdGtWdVNnc1ExNjBLelVxVDNPbWRHU3Zq?=
 =?utf-8?B?b2FaMCt5NjZsUDkwMHh4alRqRGViVmNtY1J3YU50a2k3aUM1ZFFVczNMajM4?=
 =?utf-8?B?cDBvVzhPZEV2NEVBU2FOSW5TdE1IWlIwMjJpbUdCOUFEcGRpZjlFYTFoanN2?=
 =?utf-8?B?OGZ6eEJvZWZiQ2ZNdnE0QUpQdEU1NUxqYThjL0taT0E0dTF5ZGRtZmd0dUJO?=
 =?utf-8?B?dmo1YXROZ3lVS255TGlRQ3VEc3BwL3NnQ25oZ2dPOVAvbW5EKytlK0lQYXQx?=
 =?utf-8?B?elVWZ1RiZ3JyUVpPSzRBZjBHMXYzb2NDSGlFcFlnYjg1blFpa3c3azZWc0xy?=
 =?utf-8?Q?Eobi0VDqSqSPoTHs=3D?=
X-Exchange-RoutingPolicyChecked: HQ0LU7yfy7sTqC0sfFioz0Am/L456in3mp/eXg+Ev0zAz0/LjQTx3WgFQu6ZhID5Q3epxezvH4+QwgT7I+EsGO8jFFR9orEpykdfhVW0CZIKL9FarvK72bHts9JrS18iog6GYI3t4PfzfLB8+w6N+Wok8mkQmAkFKKGeY/JUpxNN8v8hd2rxLXm/QPIEudiVXFkBq+fYfdbBA3XBK9YH4xQvr5aOUa8swQevl4rR14PbMbyiYKbcGWEKA1nglhr8fIM5NqHgngTGkS0myaWK1K6dFcKzfvcuTsrG8bGYldf2n9lgVyngBXGPGuZsW0hbVHR6b8h38oo4oSjfyWKQWQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f7a6be2f-d343-496d-d90e-08df5b634689
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:56:45.6090 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BoqgZ/gR6Tq/UNCfpqvIBERQ8afJfgcD2JMfN2Lexd2vyZHRhi0AA2vvVNOV3N7wYPmDXileFsXhXdoKHfQF4/ytDZyRmQ4lfYG7laLQdro=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB103376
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patchwork <patchwork@emeril.freedesktop.org> wrote on sob [2026-gru-12 22:02:12 +0000]:
> == Series Details ==
> 
> Series: Split GuC doorbells manager into usable and shareable pools (rev2)
> URL   : https://patchwork.freedesktop.org/series/176850/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6348-84809ed2c661f63bfb532ed879e882234ff70740_FULL -> xe-pw-176850v2_FULL
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with xe-pw-176850v2_FULL absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-176850v2_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (3 -> 3)
> ------------------------------
> 
>   No changes in participating hosts
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in xe-pw-176850v2_FULL:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@kms_bw@linear-tiling-4-displays-target-3840x2160p:
>     - shard-bmg:          NOTRUN -> [ABORT][1]
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-bmg-1/igt@kms_bw@linear-tiling-4-displays-target-3840x2160p.html
> 

Not related.
Thansk,
Piotr

>   
> Known issues
> ------------
> 
>   Here are the changes found in xe-pw-176850v2_FULL that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@intel_hwmon@hwmon-read:
>     - shard-ptl:          NOTRUN -> [SKIP][2] ([Intel XE#7225])
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-4/igt@intel_hwmon@hwmon-read.html
> 
>   * igt@kms_async_flips@async-flip-suspend-resume@pipe-c-dp-2:
>     - shard-bmg:          NOTRUN -> [DMESG-WARN][3] ([Intel XE#9906]) +6 other tests dmesg-warn
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-bmg-10/igt@kms_async_flips@async-flip-suspend-resume@pipe-c-dp-2.html
> 
>   * igt@kms_big_fb@linear-16bpp-rotate-90:
>     - shard-ptl:          NOTRUN -> [SKIP][4] ([Intel XE#5901])
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_big_fb@linear-16bpp-rotate-90.html
> 
>   * igt@kms_big_fb@x-tiled-32bpp-rotate-270:
>     - shard-lnl:          NOTRUN -> [SKIP][5] ([Intel XE#1407]) +1 other test skip
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_big_fb@x-tiled-32bpp-rotate-270.html
> 
>   * igt@kms_big_fb@x-tiled-addfb-size-offset-overflow:
>     - shard-ptl:          NOTRUN -> [SKIP][6] ([Intel XE#5851])
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@kms_big_fb@x-tiled-addfb-size-offset-overflow.html
> 
>   * igt@kms_big_fb@yf-tiled-8bpp-rotate-0:
>     - shard-lnl:          NOTRUN -> [SKIP][7] ([Intel XE#1124]) +3 other tests skip
>    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_big_fb@yf-tiled-8bpp-rotate-0.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip:
>     - shard-ptl:          NOTRUN -> [SKIP][8] ([Intel XE#5808]) +4 other tests skip
>    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip.html
> 
>   * igt@kms_bw@connected-linear-tiling-2-displays-target-3840x2160p:
>     - shard-ptl:          NOTRUN -> [SKIP][9] ([Intel XE#7679])
>    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_bw@connected-linear-tiling-2-displays-target-3840x2160p.html
> 
>   * igt@kms_bw@linear-tiling-3-displays-target-2560x1440p:
>     - shard-lnl:          NOTRUN -> [SKIP][10] ([Intel XE#367]) +1 other test skip
>    [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_bw@linear-tiling-3-displays-target-2560x1440p.html
> 
>   * igt@kms_bw@linear-tiling-4-displays-target-2560x1440p:
>     - shard-ptl:          NOTRUN -> [SKIP][11] ([Intel XE#367])
>    [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_bw@linear-tiling-4-displays-target-2560x1440p.html
> 
>   * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs:
>     - shard-lnl:          NOTRUN -> [SKIP][12] ([Intel XE#2887]) +3 other tests skip
>    [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs.html
> 
>   * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs:
>     - shard-ptl:          NOTRUN -> [SKIP][13] ([Intel XE#5822])
>    [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs.html
> 
>   * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs:
>     - shard-lnl:          NOTRUN -> [SKIP][14] ([Intel XE#3432])
>    [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs.html
> 
>   * igt@kms_chamelium_color@ctm-green-to-red:
>     - shard-lnl:          NOTRUN -> [SKIP][15] ([Intel XE#306] / [Intel XE#7358])
>    [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_chamelium_color@ctm-green-to-red.html
> 
>   * igt@kms_chamelium_frames@dp-frame-dump:
>     - shard-ptl:          NOTRUN -> [SKIP][16] ([Intel XE#2252])
>    [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@kms_chamelium_frames@dp-frame-dump.html
> 
>   * igt@kms_chamelium_hpd@dp-hpd-storm-disable:
>     - shard-lnl:          NOTRUN -> [SKIP][17] ([Intel XE#373]) +1 other test skip
>    [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_chamelium_hpd@dp-hpd-storm-disable.html
> 
>   * igt@kms_chamelium_sharpness_filter@filter-basic:
>     - shard-ptl:          NOTRUN -> [SKIP][18] ([Intel XE#6507])
>    [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_chamelium_sharpness_filter@filter-basic.html
> 
>   * igt@kms_content_protection@dp-mst-type-0:
>     - shard-lnl:          NOTRUN -> [SKIP][19] ([Intel XE#307] / [Intel XE#6974])
>    [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_content_protection@dp-mst-type-0.html
> 
>   * igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-1:
>     - shard-bmg:          NOTRUN -> [FAIL][20] ([Intel XE#6707] / [Intel XE#7439])
>    [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-bmg-7/igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-1.html
> 
>   * igt@kms_cursor_crc@cursor-random-128x42:
>     - shard-lnl:          NOTRUN -> [SKIP][21] ([Intel XE#1424]) +1 other test skip
>    [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_cursor_crc@cursor-random-128x42.html
> 
>   * igt@kms_cursor_crc@cursor-rapid-movement-128x42:
>     - shard-ptl:          NOTRUN -> [SKIP][22] ([Intel XE#5900]) +1 other test skip
>    [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_cursor_crc@cursor-rapid-movement-128x42.html
> 
>   * igt@kms_cursor_crc@cursor-rapid-movement-512x512:
>     - shard-lnl:          NOTRUN -> [SKIP][23] ([Intel XE#2321] / [Intel XE#7355])
>    [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_cursor_crc@cursor-rapid-movement-512x512.html
> 
>   * igt@kms_cursor_legacy@2x-cursor-vs-flip-atomic:
>     - shard-lnl:          NOTRUN -> [SKIP][24] ([Intel XE#309] / [Intel XE#7343])
>    [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_cursor_legacy@2x-cursor-vs-flip-atomic.html
> 
>   * igt@kms_cursor_legacy@2x-long-nonblocking-modeset-vs-cursor-atomic:
>     - shard-ptl:          NOTRUN -> [SKIP][25] ([Intel XE#5962])
>    [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_cursor_legacy@2x-long-nonblocking-modeset-vs-cursor-atomic.html
> 
>   * igt@kms_dsc@dsc-with-bpc-formats-bigjoiner:
>     - shard-lnl:          NOTRUN -> [SKIP][26] ([Intel XE#8265])
>    [26]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_dsc@dsc-with-bpc-formats-bigjoiner.html
> 
>   * igt@kms_feature_discovery@hdr:
>     - shard-lnl:          NOTRUN -> [SKIP][27] ([Intel XE#8586])
>    [27]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_feature_discovery@hdr.html
> 
>   * igt@kms_flip@2x-flip-vs-modeset-vs-hang:
>     - shard-ptl:          NOTRUN -> [SKIP][28] ([Intel XE#2316]) +1 other test skip
>    [28]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_flip@2x-flip-vs-modeset-vs-hang.html
> 
>   * igt@kms_flip@2x-plain-flip-ts-check:
>     - shard-lnl:          NOTRUN -> [SKIP][29] ([Intel XE#1421]) +1 other test skip
>    [29]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_flip@2x-plain-flip-ts-check.html
> 
>   * igt@kms_flip@flip-vs-expired-vblank@b-edp1:
>     - shard-lnl:          [PASS][30] -> [FAIL][31] ([Intel XE#301])
>    [30]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-lnl-6/igt@kms_flip@flip-vs-expired-vblank@b-edp1.html
>    [31]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-8/igt@kms_flip@flip-vs-expired-vblank@b-edp1.html
> 
>   * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling:
>     - shard-lnl:          NOTRUN -> [SKIP][32] ([Intel XE#7178] / [Intel XE#7351]) +2 other tests skip
>    [32]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling.html
> 
>   * igt@kms_frontbuffer_tracking@drrs-1p-primscrn-shrfb-plflip-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][33] ([Intel XE#5800] / [Intel XE#6312]) +1 other test skip
>    [33]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_frontbuffer_tracking@drrs-1p-primscrn-shrfb-plflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-shrfb-plflip-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][34] ([Intel XE#6312]) +6 other tests skip
>    [34]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-shrfb-plflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-spr-indfb-move:
>     - shard-lnl:          NOTRUN -> [SKIP][35] ([Intel XE#6312]) +5 other tests skip
>    [35]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-spr-indfb-move.html
> 
>   * igt@kms_frontbuffer_tracking@drrshdr-2p-scndscrn-spr-indfb-onoff:
>     - shard-ptl:          NOTRUN -> [SKIP][36] ([Intel XE#5812]) +18 other tests skip
>    [36]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-4/igt@kms_frontbuffer_tracking@drrshdr-2p-scndscrn-spr-indfb-onoff.html
> 
>   * igt@kms_frontbuffer_tracking@fbc-abgr161616f-draw-mmap-wc:
>     - shard-ptl:          NOTRUN -> [SKIP][37] ([Intel XE#7061] / [Intel XE#7356]) +1 other test skip
>    [37]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_frontbuffer_tracking@fbc-abgr161616f-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-mmap-wc:
>     - shard-lnl:          NOTRUN -> [SKIP][38] ([Intel XE#7865]) +5 other tests skip
>    [38]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-move:
>     - shard-lnl:          NOTRUN -> [SKIP][39] ([Intel XE#7905]) +12 other tests skip
>    [39]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-move.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-rgb565-draw-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][40] ([Intel XE#7865]) +5 other tests skip
>    [40]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_frontbuffer_tracking@hdr-rgb565-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-indfb-draw-blt:
>     - shard-lnl:          NOTRUN -> [SKIP][41] ([Intel XE#656] / [Intel XE#7905]) +9 other tests skip
>    [41]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-indfb-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-abgr161616f-draw-mmap-wc:
>     - shard-lnl:          NOTRUN -> [SKIP][42] ([Intel XE#7061]) +1 other test skip
>    [42]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_frontbuffer_tracking@psrhdr-abgr161616f-draw-mmap-wc.html
> 
>   * igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:
>     - shard-lnl:          NOTRUN -> [SKIP][43] ([Intel XE#9312])
>    [43]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
> 
>   * igt@kms_hdr@static-toggle-suspend@pipe-a-dp-1-xrgb2101010:
>     - shard-bmg:          NOTRUN -> [ABORT][44] ([Intel XE#9906])
>    [44]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-bmg-7/igt@kms_hdr@static-toggle-suspend@pipe-a-dp-1-xrgb2101010.html
> 
>   * igt@kms_joiner@basic-force-big-joiner:
>     - shard-ptl:          NOTRUN -> [DMESG-WARN][45] ([Intel XE#9686]) +1 other test dmesg-warn
>    [45]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_joiner@basic-force-big-joiner.html
> 
>   * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
>     - shard-ptl:          NOTRUN -> [SKIP][46] ([Intel XE#7591])
>    [46]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_multipipe_modeset@basic-max-pipe-crc-check.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-cc-modifier-source-clamping:
>     - shard-ptl:          NOTRUN -> [SKIP][47] ([Intel XE#7283])
>    [47]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-cc-modifier-source-clamping.html
> 
>   * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled:
>     - shard-ptl:          NOTRUN -> [SKIP][48] ([Intel XE#9779])
>    [48]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled.html
> 
>   * igt@kms_pm_dc@dc5-dpms-negative:
>     - shard-ptl:          NOTRUN -> [SKIP][49] ([Intel XE#1131])
>    [49]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@kms_pm_dc@dc5-dpms-negative.html
> 
>   * igt@kms_psr2_sf@fbc-pr-overlay-plane-move-continuous-sf:
>     - shard-lnl:          NOTRUN -> [SKIP][50] ([Intel XE#2893] / [Intel XE#7304]) +1 other test skip
>    [50]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_psr2_sf@fbc-pr-overlay-plane-move-continuous-sf.html
> 
>   * igt@kms_psr2_sf@pr-overlay-plane-update-sf-dmg-area:
>     - shard-ptl:          NOTRUN -> [SKIP][51] ([Intel XE#7304])
>    [51]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_psr2_sf@pr-overlay-plane-update-sf-dmg-area.html
> 
>   * igt@kms_psr@fbc-pr-sprite-blt:
>     - shard-lnl:          NOTRUN -> [SKIP][52] ([Intel XE#1406])
>    [52]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_psr@fbc-pr-sprite-blt.html
> 
>   * igt@kms_psr@pr-basic:
>     - shard-ptl:          NOTRUN -> [SKIP][53] ([Intel XE#1406])
>    [53]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_psr@pr-basic.html
> 
>   * igt@kms_rotation_crc@primary-x-tiled-reflect-x-180:
>     - shard-ptl:          NOTRUN -> [SKIP][54] ([Intel XE#5813])
>    [54]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@kms_rotation_crc@primary-x-tiled-reflect-x-180.html
> 
>   * igt@kms_rotation_crc@primary-y-tiled-reflect-x-270:
>     - shard-ptl:          NOTRUN -> [SKIP][55] ([Intel XE#5821])
>    [55]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@kms_rotation_crc@primary-y-tiled-reflect-x-270.html
> 
>   * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-180:
>     - shard-lnl:          NOTRUN -> [SKIP][56] ([Intel XE#1127] / [Intel XE#5813])
>    [56]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-180.html
> 
>   * igt@kms_vrr@cmrr-video-mode@pipe-a-edp-1:
>     - shard-lnl:          NOTRUN -> [SKIP][57] ([Intel XE#9271]) +1 other test skip
>    [57]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@kms_vrr@cmrr-video-mode@pipe-a-edp-1.html
> 
>   * igt@kms_vrr@flip-basic:
>     - shard-ptl:          [PASS][58] -> [FAIL][59] ([Intel XE#4227] / [Intel XE#7397]) +1 other test fail
>    [58]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-ptl-7/igt@kms_vrr@flip-basic.html
>    [59]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@kms_vrr@flip-basic.html
> 
>   * igt@xe_compute_preempt@compute-preempt-many-vram-evict:
>     - shard-ptl:          NOTRUN -> [SKIP][60] ([Intel XE#5191])
>    [60]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@xe_compute_preempt@compute-preempt-many-vram-evict.html
> 
>   * igt@xe_evict@evict-threads-small:
>     - shard-ptl:          NOTRUN -> [SKIP][61] ([Intel XE#5764]) +3 other tests skip
>    [61]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@xe_evict@evict-threads-small.html
> 
>   * igt@xe_evict@evict-threads-small-multi-vm:
>     - shard-lnl:          NOTRUN -> [SKIP][62] ([Intel XE#6540] / [Intel XE#688]) +3 other tests skip
>    [62]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_evict@evict-threads-small-multi-vm.html
> 
>   * igt@xe_exec_balancer@no-exec-cm-virtual-basic:
>     - shard-lnl:          NOTRUN -> [SKIP][63] ([Intel XE#7482]) +4 other tests skip
>    [63]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@xe_exec_balancer@no-exec-cm-virtual-basic.html
> 
>   * igt@xe_exec_balancer@once-parallel-userptr-invalidate-race:
>     - shard-ptl:          NOTRUN -> [SKIP][64] ([Intel XE#7482]) +4 other tests skip
>    [64]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@xe_exec_balancer@once-parallel-userptr-invalidate-race.html
> 
>   * igt@xe_exec_basic@multigpu-no-exec-bindexecqueue-userptr-rebind:
>     - shard-lnl:          NOTRUN -> [SKIP][65] ([Intel XE#1392])
>    [65]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_exec_basic@multigpu-no-exec-bindexecqueue-userptr-rebind.html
> 
>   * igt@xe_exec_basic@multigpu-once-bindexecqueue-rebind:
>     - shard-ptl:          NOTRUN -> [SKIP][66] ([Intel XE#5575] / [Intel XE#7484]) +1 other test skip
>    [66]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@xe_exec_basic@multigpu-once-bindexecqueue-rebind.html
> 
>   * igt@xe_exec_fault_mode@twice-multi-queue-userptr:
>     - shard-ptl:          NOTRUN -> [SKIP][67] ([Intel XE#8374]) +1 other test skip
>    [67]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-4/igt@xe_exec_fault_mode@twice-multi-queue-userptr.html
> 
>   * igt@xe_exec_fault_mode@twice-multi-queue-userptr-invalidate-prefetch:
>     - shard-lnl:          NOTRUN -> [SKIP][68] ([Intel XE#8374]) +3 other tests skip
>    [68]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@xe_exec_fault_mode@twice-multi-queue-userptr-invalidate-prefetch.html
> 
>   * igt@xe_exec_multi_queue@few-execs-priority-smem:
>     - shard-ptl:          NOTRUN -> [SKIP][69] ([Intel XE#8364]) +6 other tests skip
>    [69]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@xe_exec_multi_queue@few-execs-priority-smem.html
> 
>   * igt@xe_exec_multi_queue@many-execs-preempt-mode-fault-basic-smem:
>     - shard-lnl:          NOTRUN -> [SKIP][70] ([Intel XE#8364]) +5 other tests skip
>    [70]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_exec_multi_queue@many-execs-preempt-mode-fault-basic-smem.html
> 
>   * igt@xe_exec_reset@cm-multi-queue-cat-error:
>     - shard-lnl:          NOTRUN -> [SKIP][71] ([Intel XE#8369])
>    [71]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@xe_exec_reset@cm-multi-queue-cat-error.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-cm-fd-userptr:
>     - shard-ptl:          NOTRUN -> [SKIP][72] ([Intel XE#8378]) +2 other tests skip
>    [72]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@xe_exec_threads@threads-multi-queue-cm-fd-userptr.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-mixed-rebind:
>     - shard-lnl:          NOTRUN -> [SKIP][73] ([Intel XE#8378]) +2 other tests skip
>    [73]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@xe_exec_threads@threads-multi-queue-mixed-rebind.html
> 
>   * igt@xe_gt_freq@freq_suspend:
>     - shard-ptl:          NOTRUN -> [SKIP][74] ([Intel XE#7070])
>    [74]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-1/igt@xe_gt_freq@freq_suspend.html
> 
>   * igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit:
>     - shard-lnl:          NOTRUN -> [SKIP][75] ([Intel XE#2229])
>    [75]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
> 
>   * igt@xe_mempage_offline@inject-duplicate-page:
>     - shard-ptl:          NOTRUN -> [SKIP][76] ([Intel XE#9203])
>    [76]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@xe_mempage_offline@inject-duplicate-page.html
> 
>   * igt@xe_mmap@vram:
>     - shard-ptl:          NOTRUN -> [SKIP][77] ([Intel XE#5776])
>    [77]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@xe_mmap@vram.html
> 
>   * igt@xe_multigpu_svm@mgpu-latency-copy-prefetch:
>     - shard-lnl:          NOTRUN -> [SKIP][78] ([Intel XE#6964])
>    [78]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_multigpu_svm@mgpu-latency-copy-prefetch.html
> 
>   * igt@xe_page_reclaim@binds-null-vma:
>     - shard-lnl:          NOTRUN -> [SKIP][79] ([Intel XE#7793])
>    [79]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_page_reclaim@binds-null-vma.html
> 
>   * igt@xe_page_reclaim@many-vma-same-bo:
>     - shard-ptl:          NOTRUN -> [SKIP][80] ([Intel XE#7793])
>    [80]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@xe_page_reclaim@many-vma-same-bo.html
> 
>   * igt@xe_pm@d3cold-basic-exec:
>     - shard-ptl:          NOTRUN -> [SKIP][81] ([Intel XE#5741])
>    [81]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@xe_pm@d3cold-basic-exec.html
> 
>   * igt@xe_pm@d3hot-i2c:
>     - shard-lnl:          NOTRUN -> [SKIP][82] ([Intel XE#5742] / [Intel XE#7328] / [Intel XE#7400])
>    [82]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_pm@d3hot-i2c.html
> 
>   * igt@xe_query@multigpu-query-invalid-size:
>     - shard-ptl:          NOTRUN -> [SKIP][83] ([Intel XE#6019]) +1 other test skip
>    [83]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-8/igt@xe_query@multigpu-query-invalid-size.html
> 
>   * igt@xe_query@multigpu-query-mem-usage:
>     - shard-lnl:          NOTRUN -> [SKIP][84] ([Intel XE#944]) +1 other test skip
>    [84]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_query@multigpu-query-mem-usage.html
> 
>   * igt@xe_sriov_flr@flr-vfs-parallel:
>     - shard-lnl:          NOTRUN -> [SKIP][85] ([Intel XE#4273])
>    [85]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@xe_sriov_flr@flr-vfs-parallel.html
> 
>   * igt@xe_vm@overcommit-fault-vram-lr-no-overcommit:
>     - shard-ptl:          NOTRUN -> [SKIP][86] ([Intel XE#9597])
>    [86]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@xe_vm@overcommit-fault-vram-lr-no-overcommit.html
> 
>   
> #### Possible fixes ####
> 
>   * igt@kms_flip@flip-vs-expired-vblank-interruptible@c-edp1:
>     - shard-lnl:          [FAIL][87] ([Intel XE#301] / [Intel XE#3149]) -> [PASS][88] +1 other test pass
>    [87]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-lnl-7/igt@kms_flip@flip-vs-expired-vblank-interruptible@c-edp1.html
>    [88]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-1/igt@kms_flip@flip-vs-expired-vblank-interruptible@c-edp1.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsr-suspend:
>     - shard-ptl:          [DMESG-WARN][89] ([Intel XE#9365]) -> [PASS][90]
>    [89]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-ptl-8/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html
>    [90]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-6/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html
> 
>   * igt@xe_compute@loop-duration-2s:
>     - shard-ptl:          [FAIL][91] -> [PASS][92]
>    [91]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-ptl-3/igt@xe_compute@loop-duration-2s.html
>    [92]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@xe_compute@loop-duration-2s.html
> 
>   * igt@xe_exec_reset@long-spin-comp-reuse-many-preempt-threads:
>     - shard-lnl:          [FAIL][93] ([Intel XE#7850]) -> [PASS][94]
>    [93]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-lnl-6/igt@xe_exec_reset@long-spin-comp-reuse-many-preempt-threads.html
>    [94]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-8/igt@xe_exec_reset@long-spin-comp-reuse-many-preempt-threads.html
> 
>   * igt@xe_exec_system_allocator@many-large-execqueues-malloc-prefetch:
>     - shard-bmg:          [ABORT][95] ([Intel XE#9923]) -> [PASS][96]
>    [95]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-bmg-1/igt@xe_exec_system_allocator@many-large-execqueues-malloc-prefetch.html
>    [96]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-bmg-1/igt@xe_exec_system_allocator@many-large-execqueues-malloc-prefetch.html
> 
>   * igt@xe_pm@s2idle-vm-bind-unbind-all:
>     - shard-ptl:          [ABORT][97] ([Intel XE#9362]) -> [PASS][98] +2 other tests pass
>    [97]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-ptl-7/igt@xe_pm@s2idle-vm-bind-unbind-all.html
>    [98]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-ptl-7/igt@xe_pm@s2idle-vm-bind-unbind-all.html
> 
>   * igt@xe_pm@s4-vm-bind-prefetch:
>     - shard-lnl:          [ABORT][99] ([Intel XE#9362]) -> [PASS][100]
>    [99]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-lnl-4/igt@xe_pm@s4-vm-bind-prefetch.html
>    [100]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-2/igt@xe_pm@s4-vm-bind-prefetch.html
> 
>   
> #### Warnings ####
> 
>   * igt@kms_big_fb@x-tiled-8bpp-rotate-270:
>     - shard-lnl:          [SKIP][101] ([Intel XE#1407]) -> [ABORT][102] ([Intel XE#4760]) +1 other test abort
>    [101]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/shard-lnl-1/igt@kms_big_fb@x-tiled-8bpp-rotate-270.html
>    [102]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/shard-lnl-7/igt@kms_big_fb@x-tiled-8bpp-rotate-270.html
> 
>   
>   [Intel XE#1124]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1124
>   [Intel XE#1127]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1127
>   [Intel XE#1131]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1131
>   [Intel XE#1392]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1392
>   [Intel XE#1406]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406
>   [Intel XE#1407]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1407
>   [Intel XE#1421]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1421
>   [Intel XE#1424]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1424
>   [Intel XE#2229]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229
>   [Intel XE#2252]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2252
>   [Intel XE#2316]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2316
>   [Intel XE#2321]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2321
>   [Intel XE#2887]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2887
>   [Intel XE#2893]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2893
>   [Intel XE#301]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/301
>   [Intel XE#306]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/306
>   [Intel XE#307]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/307
>   [Intel XE#309]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/309
>   [Intel XE#3149]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3149
>   [Intel XE#3432]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3432
>   [Intel XE#367]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/367
>   [Intel XE#373]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/373
>   [Intel XE#4227]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227
>   [Intel XE#4273]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4273
>   [Intel XE#4760]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4760
>   [Intel XE#5191]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5191
>   [Intel XE#5575]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5575
>   [Intel XE#5741]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5741
>   [Intel XE#5742]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5742
>   [Intel XE#5764]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764
>   [Intel XE#5776]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5776
>   [Intel XE#5800]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5800
>   [Intel XE#5808]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5808
>   [Intel XE#5812]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5812
>   [Intel XE#5813]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5813
>   [Intel XE#5821]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5821
>   [Intel XE#5822]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5822
>   [Intel XE#5851]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5851
>   [Intel XE#5900]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5900
>   [Intel XE#5901]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5901
>   [Intel XE#5962]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5962
>   [Intel XE#6019]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6019
>   [Intel XE#6312]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312
>   [Intel XE#6507]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6507
>   [Intel XE#6540]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6540
>   [Intel XE#656]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/656
>   [Intel XE#6707]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6707
>   [Intel XE#688]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/688
>   [Intel XE#6964]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964
>   [Intel XE#6974]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6974
>   [Intel XE#7061]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061
>   [Intel XE#7070]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7070
>   [Intel XE#7178]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178
>   [Intel XE#7225]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7225
>   [Intel XE#7283]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7283
>   [Intel XE#7304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7304
>   [Intel XE#7328]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7328
>   [Intel XE#7343]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7343
>   [Intel XE#7351]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7351
>   [Intel XE#7355]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7355
>   [Intel XE#7356]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356
>   [Intel XE#7358]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7358
>   [Intel XE#7397]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397
>   [Intel XE#7400]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7400
>   [Intel XE#7439]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7439
>   [Intel XE#7482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482
>   [Intel XE#7484]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7484
>   [Intel XE#7591]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7591
>   [Intel XE#7679]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7679
>   [Intel XE#7793]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7793
>   [Intel XE#7850]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7850
>   [Intel XE#7865]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7865
>   [Intel XE#7905]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7905
>   [Intel XE#8265]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8265
>   [Intel XE#8364]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364
>   [Intel XE#8369]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8369
>   [Intel XE#8374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374
>   [Intel XE#8378]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378
>   [Intel XE#8586]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8586
>   [Intel XE#9203]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9203
>   [Intel XE#9271]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9271
>   [Intel XE#9312]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9312
>   [Intel XE#9362]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362
>   [Intel XE#9365]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9365
>   [Intel XE#944]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/944
>   [Intel XE#9597]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9597
>   [Intel XE#9686]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9686
>   [Intel XE#9779]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9779
>   [Intel XE#9906]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906
>   [Intel XE#9923]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9923
> 
> 
> Build changes
> -------------
> 
>   * Linux: xe-6348-84809ed2c661f63bfb532ed879e882234ff70740 -> xe-pw-176850v2
> 
>   IGT_9235: 9235
>   xe-6348-84809ed2c661f63bfb532ed879e882234ff70740: 84809ed2c661f63bfb532ed879e882234ff70740
>   xe-pw-176850v2: 176850v2
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-176850v2/index.html

-- 
