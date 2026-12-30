Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC563606A684
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cO72MYDD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6C2510E139;
	Wed, 30 Dec 2026 09:19:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4DDE10E139
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798622363; x=1830158363;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=1Sp3X26k753DQO2YcLTUREHgrzpcR8sNKJ2XDLr3X4g=;
 b=cO72MYDDE1JP3+sGMVnOT32sPYMSvIQHTjhcYy2qq2FMEQziq4vU+ZSE
 Lo7pkzdZxKLUdLukHPdjjrycA4b8kU5NIGLg/Ms4xXkq5fIrFGz4z6RC5
 xxDUrSMx+aI2vWSVnGy1gXiPIuPdU5SY5dXWZyUnh/ymV2hB4X73dQqD2
 9oSsiY3jHu+nnB3gSbebjMazY/P1Qxh+8ktVE99I7GqtGw2RgeI7HTPby
 ifKsPIqWFH3nyaJuZ4L+gUtiaVRrn9YWDpukPiIODf7W7JNIavn82tz5m
 QsQoyKOMaBoqPfGEcHofBwhipzTp1B8QkwNRRfFKgQ+sPmw+rYnlFQMU5 g==;
X-CSE-ConnectionGUID: ssdnW6+uRzC17wZWHqS0sg==
X-CSE-MsgGUID: nzxIDBTtRcyxs0c9piSnqw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7464076"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7464076"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:19:22 -0800
X-CSE-ConnectionGUID: y0Q0Bu/QT4GH3qIPSjutfQ==
X-CSE-MsgGUID: TGNiOkhFSwGzrgr9N6viPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21354828"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:19:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:19:21 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:19:21 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:19:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u+Xnm5UB2OPFbbZyOstFiO+GYiTs7qzj1jkB416RPRy5OuXIWM9MzOLSsIWxmRc9TvYWPdMNlk3nzTSL/DugP0RTdAarPIl5gWX2Pjz+g1HBxk+prCkVbk1neGTVpzI8orJEfX+3br2Gkcs5pFjoPM8b4OOsKJYEcDrXwslVOs/eRO2Pu6fr4XEx2VJEd8v22ckJq2rzfG2rs4IsFqOuZ50MaaUpRNjSCS16BxL8RWDmT2V+JuCO8JKzXaVmagHS6aULN7NfP2Ob4YRQMBGW86SIc+EgmuhvcBkluRmp171t3fM0eQLm+63qkoNP/ERbQw0F2FmiCz1hH2uo7v4f9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Sp3X26k753DQO2YcLTUREHgrzpcR8sNKJ2XDLr3X4g=;
 b=WCvAbRaxSpaDto0mtv5fM5h36IDExs1rk3U+XBktSQzDQPnkWeBZ+l9aKog/jHQsMT/Q2UFqI0PChUWykgQdhqaVq+UF1PKLe3X+dB4Vkp3mwnoqptREGubXWk707KV7KtkwnWL9oOYCsnq/gwzWJuZg2NjBa+SqtPIK64btBqwMnGpHRCJiTZEWtxFvCCZCH+61NmK8oAt//idBX2PHC2BFu5szwQncfvOlM7AcdzwyadtCy0CsijoW6cZfX9JAjgxk8aGv8kqdhlggIIj2IX6deUIj/+UmaUeDXNvOp1p8qaVUri7rn5VUKOuiBVbpKB8GJh6B3hGRjpJ6snesMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SN7PR11MB7603.namprd11.prod.outlook.com (2603:10b6:806:32b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:19:17 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:19:17 +0000
Date: Wed, 30 Dec 2026 10:19:13 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 07/11] drm/xe/guc: Register VF-accessible registers for
 error capture
Message-ID: <20261230091913.suikdbiedj6qmcbw@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-20-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-20-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: DB9PR05CA0008.eurprd05.prod.outlook.com
 (2603:10a6:10:1da::13) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SN7PR11MB7603:EE_
X-MS-Office365-Filtering-Correlation-Id: 31e7b404-e1ed-43c6-0482-08df6655fa89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|11063799006|56012099006|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: r+mm7NkcPN2DWwaxkhMaQYvAXBguxOblVswZX0vtpomyVze0diQfU0u9Oin1BuYzYtfkHHhRbRWeHxzB5CaSi3t9W+k3K+HOmU+dnZ1NZSGdbYcbmImRfY9azPWzK+4cclIRtOVmOYBcj+A8ZVxTKmpVSOFnsHkc3w9udvjhBVPPGihppYlct1kW12zV39p4NVZWt7yVhk7MsnUlwbIadVHezDSmGgcAp12SvEHtnFbLszMzPeqRTMSK4WjB2yAH47842p8gvtLemH+cTO16eBKLV9LIl+Op5l7Fg41AR74f5RkX8qksMQmuv9AeHiFFHoQzdchVoa+ZhuJpEM5VlghaYk+etrz3wbhSOcR9hhQakvm+lMVNo+lsmpN2v4b6vZdeQVov/jpbuvD+tzAuCglaRN0Z7O7r7ECo0a+fWYyE+uGVn5UREtcrMOLsXivoQyJmIm65YrFu8BdGbO6Rp3ML2LMv9D0hGiV3FR8TbZ2hwrpPtAA5fCMawNrxfXC6uX98reFN5gpdzOJbB8wrpa4q/0tYq7wht5QsUYOAkwTKfCY+vaDHr6DhZsQy5rkUpdOJYqAxm+IgDXdBwdKB9QgMclKOwvDYr/6zIY5X8I5FtkLZLSPBilQe30Vsb74iepDYehpNp801XI/s+z7TG6TEXOIFYcSDZbbMIpY61g0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0FubDV3TVhkZkRwUmFNNUZOaDluaFlLQlNIQXpqdXVlVGMrWXNGWnFnL2ZI?=
 =?utf-8?B?eGMrZ0J0Z3FlQXVLdXFNTld2aE5OTFZHVGRia1ZLWko3Z2lUZGhPSUk2LzRG?=
 =?utf-8?B?aE1ZeHF5TjdVbUtwUmZ3VlVEdTVwUGNjUDc2N2JTTW93c2FKM21UeUdoU1RI?=
 =?utf-8?B?Z3M2YnFJSXJpRVIvRDFmT3YrVHp3TUUzN2xKUFAxWGVTNklHRkFVaG9PR2tZ?=
 =?utf-8?B?U2tTTU1QM1JHeUc4OUNkaXhVSFUzNDRpYkJSdStUVVZsaEdCWmRFNFBMcytr?=
 =?utf-8?B?QU5iM2E0VUtENm1uWEhpM29KUFU0TXZacDA3M0tkZ0FRMHFuZXltNVZIbXhQ?=
 =?utf-8?B?NEdWK0lIUXNyei9ILzlCNTJYVHZyTTljMWlmWXZCUU9nRFFNWmNQbDkzZ0tS?=
 =?utf-8?B?eVFBRC9FdHNacjJWeEJWZ3V6OVhrdWxLSTBxc1ltTGU0emdsam1jM05jVkVn?=
 =?utf-8?B?R0FLNmI2MlBGU3Y1c0grQXZteGFYQWhXcEw3SVlBTTJ3YjE0UjAxM05JanM1?=
 =?utf-8?B?T2R6Z0lBMW5DSGdzMFZUZUxoL25MWkNmVjhmaUtFQTYvWU1oSllMRTRUT0RE?=
 =?utf-8?B?b2NvN2g5MllENDFaTGE2d1BKN1JJZUFjbGlHcUpUK2hsNFZJdDJtUGs1ayts?=
 =?utf-8?B?MVl1OE8rdEVhZk5HUHYxT3ZwaFgvN3Q0d2x1WC94NkxBY1ZibWY3ZXZGUG9x?=
 =?utf-8?B?MmYvMEM5Q04ydjRaQUhUemdmTVZnaU5CQUtIcHkvREVtNDBSempqeS9nSzFT?=
 =?utf-8?B?NExBbjBnditzTXZCMXhMcEdqbFlTUmlRTVR2QnJsUDYzeUs5TW56UjI5S2tL?=
 =?utf-8?B?NmxTWU1Ua3BoZUVDUXVhWEpTZkdDNGVSeEZVMG5kTXVieFB6MDhjajdoU2NN?=
 =?utf-8?B?dTBuOUthWWkzZllNeHdRVjhlTHlMQUUwK2lFaUQwRVRHN05QWTJZUjJrbEFQ?=
 =?utf-8?B?MmVXaFlES1JMbW9IT0tEd0JlWTh6aVZXK0toY1J6WCtpcTd1ektIaHFRb29D?=
 =?utf-8?B?dGs2SERrRHJsdTFrejAxWk1JV0N4aUhsc0QxcGhxcG9LdnBUVGRvMnZZd2lK?=
 =?utf-8?B?c2hRWlI4K2RsL3lZVU90OHg4Uk1PNHVLK2FyUTVqdXFEd1NzWTFtM0U1dFky?=
 =?utf-8?B?bERIVGhRYVI4UG82TGhYcCtGem8rZitPcGRXeVJnODR5Y3pkVXJjZnJ5RG1p?=
 =?utf-8?B?ckJWNWJrSGcwS2JxVlpZeWlkby9idnJneGMvZVcrekpWL0E1K0xoZW9FdUhW?=
 =?utf-8?B?NlB3UW5YdERCcGxYWHllaS85MEt6ZkNnWUFzL1pUVFl5Qk5kNEJ3TmZDemxS?=
 =?utf-8?B?b0JvZVpqZkVRbEtaYXM3R21lcVRkcEFzWXczdDRnWVhSN09wVW1sdHcwTXJJ?=
 =?utf-8?B?bTlrVWFId3E2Qm9EYzZNakhaVUNGMUVBVEFFT0RhRkdscDRqRS9uNXBRL1cy?=
 =?utf-8?B?ZnFuRVM4Q1BkSzE0aWJ1bUluYnFBNU5SZHptbGROSU9ZaXhYUUdnQzNibTRF?=
 =?utf-8?B?Snk4ZlZCRFFZdmZENC8xbkkwcjRNbmJObWc5aStteVNxUUtaM2EwcUNTWVJ5?=
 =?utf-8?B?Mk1LK2N5K0U0cmNsNVV6MUZBQUNRRDhkNzBObko1NmlISDZMUlNMR1QyQ2VC?=
 =?utf-8?B?NU52TlhIUTRKOWtoK3ZIdEg0c2UzWnl3ZzFWMStTaTB6dnVXWTcyVUVuWnE0?=
 =?utf-8?B?OG1kTWZtazUvc094eGRESEtKd2Ruc3ZLaG9SS1UxL2VqZDduNWYySGxScUla?=
 =?utf-8?B?MkU3NmZRWXpTd3VVOHNVT21xT0lTUU9pcWM4Sms1cnozV2ExMU41d3BvU2Iy?=
 =?utf-8?B?TkhpQlFvQndXd1V4dC93NDlYVWR1YVpGOXFMM0hTOUFxalQzWFF4SU5LdDRJ?=
 =?utf-8?B?aW82OFdOdkFFRXFFWGp6QnZLL2hNMEd0M2pObk94eHBJT3F0TWo5blBoekpy?=
 =?utf-8?B?Ui93VWlQYmlrbFB0Q2o4ZFdqNTFxc2M0QkZDVkUyL1YxcEk3azBOdnhNcW5n?=
 =?utf-8?B?NHdNcitRbVBvTU8xbXJ4SWtiT0xMNThuOGY1MCtmTWhKN2ZzM2UwYSs4QU4y?=
 =?utf-8?B?Vnd3VDZJL0RDQ0huVndpT0dySThrUkE4WndXMkY3ZjN5N2tiY0VyY0lRUTUz?=
 =?utf-8?B?TXlYSERwOURQSGlxNEY5dDZSWElNRlpMY2U0OFZRUWJwbjZFK1JDTjJoZk4r?=
 =?utf-8?B?Vi9veGRxeVN4V05peWFJN3BmUTRkeWRoMGNBRUVXS21KZ2tsSUpLbUV1cThk?=
 =?utf-8?B?VnFkOEczcWl5LytEYzQwMXpqK25RM0h3QW5GSStMakRKSnVEVHZnRlIyL2E0?=
 =?utf-8?B?cXR1bVAvbmdoK0xkZmtmNHkrWFFDT0ZoWFpzWjVDTXJxWmlTWEV5RkZiSUVp?=
 =?utf-8?Q?5JQfBUT1zj+acTkQ=3D?=
X-Exchange-RoutingPolicyChecked: BWSCU51mpFomKycHQjShtobuImmCVIacnjZH4OOazlhVEWCVYbxUyf9LR6YqmpY/8WgPHU9Sia2FyzhZv0b58yjneEB5T6vIzipcavjkKEBZZVj1uHjhytVy4zer7ljDq84f/YJFM3ss4K3vmZ5k7XoMtpImYXJTV5h2i+xV4ny97S+y8Y6p33cq8jynxhZ1qGCVeDydzFNIgizZ//d4N0v9rXpQoyVetn1ubhmPU/+ZJQ64aLsPuFEJNd03t8oUdBcWHIAxQJ74ckH1YVUqoBZImLXUq9ZZd3GFRD3fKtTfII2pDgTn2dnGWpTTsIeE5ld29tERcXdsTHQ5X65pvQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 31e7b404-e1ed-43c6-0482-08df6655fa89
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:19:17.2755 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m4Ko9itgDY/K/ht4xgHXtiNo8fQp03jjEOv/cdC2BvoFBZ4kjvNKH4tGumzu5GRDhUfc/rIZys7DDXPgMfDHYkaojWnHKa55dZv2SsvwYQs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7603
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:53 +0530]:
> Separate the capture register set into common and PF only register sets
> and register common register sets for both PF and VF.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_guc_capture.c | 61 +++++++++++++++++++++++++----
>  1 file changed, 54 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index e528b3e9d158..08871f0fe451 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -106,13 +106,11 @@ struct __guc_capture_parsed_output {
>  	{ FORCEWAKE_GT,			REG_32BIT,	0,	0,	0,	"FORCEWAKE_GT"}
>  
>  #define COMMON_BASE_ENGINE_INSTANCE \
> -	{ RING_HWSTAM(0),		REG_32BIT,	0,	0,	0,	"HWSTAM"}, \
>  	{ RING_HWS_PGA(0),		REG_32BIT,	0,	0,	0,	"RING_HWS_PGA"}, \
>  	{ RING_HEAD(0),			REG_32BIT,	0,	0,	0,	"RING_HEAD"}, \
>  	{ RING_TAIL(0),			REG_32BIT,	0,	0,	0,	"RING_TAIL"}, \
>  	{ RING_CTL(0),			REG_32BIT,	0,	0,	0,	"RING_CTL"}, \
>  	{ RING_MI_MODE(0),		REG_32BIT,	0,	0,	0,	"RING_MI_MODE"}, \
> -	{ GFX_MODE(0),			REG_32BIT,	0,	0,	0,	"GFX_MODE"}, \
>  	{ RING_ESR(0),			REG_32BIT,	0,	0,	0,	"RING_ESR"}, \
>  	{ RING_EMR(0),			REG_32BIT,	0,	0,	0,	"RING_EMR"}, \
>  	{ RING_EIR(0),			REG_32BIT,	0,	0,	0,	"RING_EIR"}, \
> @@ -138,6 +136,10 @@ struct __guc_capture_parsed_output {
>  	{ RING_BUFFER_HEAD_PREEMPT_REG(0),		REG_32BIT, 0,	0,	0,	"RING_BUFFER_HEAD_PREEMPT_REG"}, \
>  	{ RING_BB_ADDR_DIFF(0),		REG_32BIT, 0,	0,	0,	"RING_BB_ADDR_DIFF"} \
>  
> +#define COMMON_BASE_ENGINE_INSTANCE_PF_ONLY \
> +	{ RING_HWSTAM(0),               REG_32BIT,      0,      0,      0,      "HWSTAM"}, \
> +	{ GFX_MODE(0),                  REG_32BIT,      0,      0,      0,      "GFX_MODE"}
> +

Please use tabs instead of spaces.

>  #define COMMON_XELP_RC_CLASS \
>  	{ RCU_MODE,			REG_32BIT,	0,	0,	0,	"RCU_MODE"}
>  
> @@ -168,10 +170,12 @@ struct __guc_capture_parsed_output {
>  	{ RING_CSPWRFSM(0),		REG_32BIT,	0,	0,	0,	"RING_CSPWRFSM"}, \
>  	{ RING_CSBEFSM(0),		REG_32BIT,	0,	0,	0,	"RING_CSBEFSM"}, \
>  	{ RING_CSFE_GLB_CHICKEN3(0),	REG_32BIT,	0,	0,	0,	"RING_CSFE_GLB_CHICKEN3"}, \
> -	{ RING_PSMI_CTL(0),		REG_32BIT,	0,	0,	0,	"RING_PSMI_CTL"}, \
>  	{ RING_INSTPS(0),		REG_32BIT,	0,	0,	0,	"RING_INSTPS"}, \
>  	{ RING_BB_STATE(0),		REG_32BIT,	0,	0,	0,	"RING_BB_STATE"}
>  
> +#define XE3P_CS_DEBUG_INSTANCE_PF_ONLY \
> +	{ RING_PSMI_CTL(0),		REG_32BIT,	0,	0,	0,	"RING_PSMI_CTL"}
> +
>  /*
>   * CS_CHICKEN1 has GPGPU/3D preempt bits; keep with RCS/CCS only.
>   * RCS+CCS share GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE, so these cannot
> @@ -193,6 +197,7 @@ static const struct __guc_mmio_reg_descr xe_lp_global_regs[] = {
>  /* Render / Compute Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_rc_inst_regs[] = {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
>  };
>  
>  /* Render / Compute Engine-Class */
> @@ -209,6 +214,11 @@ static const struct __guc_mmio_reg_descr xe_hpg_rc_class_regs[] = {
>  /* Media Decode/Encode Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_vd_inst_regs[] = {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
> +};
> +
> +static const struct __guc_mmio_reg_descr xe_vd_inst_regs_vf[] = {
> +	COMMON_BASE_ENGINE_INSTANCE,
>  };
>  
>  /* Video Enhancement Engine-Class */
> @@ -219,23 +229,41 @@ static const struct __guc_mmio_reg_descr xe_vec_class_regs[] = {
>  /* Video Enhancement Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_vec_inst_regs[] = {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
>  };
>  
> -#define XE_BLT_INST_REGS \
> -	COMMON_BASE_ENGINE_INSTANCE
> +static const struct __guc_mmio_reg_descr xe_vec_inst_regs_vf[] = {
> +	COMMON_BASE_ENGINE_INSTANCE,
> +};
>  
>  /* Blitter Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_blt_inst_regs[] = {
> -	XE_BLT_INST_REGS,
> +	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
> +};
> +
> +static const struct __guc_mmio_reg_descr xe_blt_inst_regs_vf[] = {
> +	COMMON_BASE_ENGINE_INSTANCE,
>  };
>  
>  /* XE_LP - GSC Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe_lp_gsc_inst_regs[] = {
>  	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY
>  };
>  
>  /* Render / Compute Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe3p_rc_inst_regs[] = {
> +	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY,
> +	XE3P_BASE_ENGINE_INSTANCE,
> +	XE3P_CS_DEBUG_INSTANCE,
> +	XE3P_CS_DEBUG_INSTANCE_PF_ONLY,
> +	XE3P_RC_CS_PREEMPT_INSTANCE,
> +	XE3P_RC_SLICE_INSTANCE,
> +};
> +
> +static const struct __guc_mmio_reg_descr xe3p_rc_inst_regs_vf[] = {
>  	COMMON_BASE_ENGINE_INSTANCE,
>  	XE3P_BASE_ENGINE_INSTANCE,
>  	XE3P_CS_DEBUG_INSTANCE,
> @@ -245,7 +273,15 @@ static const struct __guc_mmio_reg_descr xe3p_rc_inst_regs[] = {
>  
>  /* Xe3p Blitter Per-Engine-Instance */
>  static const struct __guc_mmio_reg_descr xe3p_blt_inst_regs[] = {
> -	XE_BLT_INST_REGS,
> +	COMMON_BASE_ENGINE_INSTANCE,
> +	COMMON_BASE_ENGINE_INSTANCE_PF_ONLY,
> +	XE3P_CS_DEBUG_INSTANCE,
> +	XE3P_CS_DEBUG_INSTANCE_PF_ONLY,
> +	XE3P_BCS_ONLY_INSTANCE,
> +};
> +
> +static const struct __guc_mmio_reg_descr xe3p_blt_inst_regs_vf[] = {
> +	COMMON_BASE_ENGINE_INSTANCE,
>  	XE3P_CS_DEBUG_INSTANCE,
>  	XE3P_BCS_ONLY_INSTANCE,
>  };
> @@ -307,16 +343,27 @@ static const struct __guc_mmio_reg_descr_group xe3p_lists[] = {
>  	MAKE_REGLIST(xe_lp_global_regs, PF, GLOBAL, 0),
>  	MAKE_REGLIST(xe_hpg_rc_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
>  	MAKE_REGLIST(xe3p_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
> +	MAKE_REGLIST(xe3p_rc_inst_regs_vf, VF, ENGINE_INSTANCE,
> +		     GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
>  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
> +	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
>  	MAKE_REGLIST(xe_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
> +	MAKE_REGLIST(xe_vd_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
>  	MAKE_REGLIST(xe_vec_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> +	MAKE_REGLIST(xe_vec_class_regs, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),

Why do we need an ENGINE_CLASS list with regs for VF? Class regs are
shared by all engines of that class, so also by all VFs. Here this is
SFC_DONE[0..3], so a VF could see in its capture what another VF was
doing. All other VF ENGINE_CLASS lists are empty, maybe this one should
be empty too?

And on VF, xe_engine_guc_capture_print() still uses
GUC_CAPTURE_LIST_INDEX_PF. It works since the VF list is a subset, but
the VF index would be cleaner.


Thanks,
Piotr

>  	MAKE_REGLIST(xe_vec_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> +	MAKE_REGLIST(xe_vec_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
>  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
> +	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
>  	MAKE_REGLIST(xe3p_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
> +	MAKE_REGLIST(xe3p_blt_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
>  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
> +	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
>  	MAKE_REGLIST(xe_lp_gsc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
>  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_PAGING),
> +	MAKE_REGLIST(empty_regs_list, VF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_PAGING),
>  	MAKE_REGLIST(xe_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_PAGING),
> +	MAKE_REGLIST(xe_blt_inst_regs_vf, VF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_PAGING),
>  	{}
>  };
>  static const char * const capture_list_type_names[] = {
> -- 
> 2.53.0
> 

-- 
