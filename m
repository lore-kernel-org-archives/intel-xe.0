Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BFE606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 23:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eiVOXYm0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F120210EAB3;
	Mon,  7 Dec 2026 23:50:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AD5C10F5CF
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 23:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796687422; x=1828223422;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Nb49B8FVvwHJkaxw41G8MycnRbwzheVi4/rT9Kau1/8=;
 b=eiVOXYm0ztT8R/+pBtVEU5aa6A8hgPLd7GN6WUHjVKzJAtij6+5vSrnk
 mFLAUiq04qkBKtSWvrnh6oE9exwtsgaTw6CLDSsNW4JZZa+pQxzDLpNfy
 yA+ZgBV1ebzQBi02vQueW/YhVZ/XuX/eInRyAJb4NQjW8XcWq/jxHV8bf
 oYhyhodLv0qKecNUIWA0R7rPpqUgcMO2JBrzvIKJWr4bHqLllyS7gMMem
 eyLfYAbVXBQ6T66IBdPIdWLVA7KtOjy9CWy1bky2kMJuDyv1XP1Nyswvp
 ONUVXobZfnNXlCNH9DGnm3kh18KE/3+a+Oe9nTW3Ktjv+hQGxpsjJ+aD+ w==;
X-CSE-ConnectionGUID: 2LFYdG9ETW2zbApfebnVYg==
X-CSE-MsgGUID: LAQj7VLWT8SMCKfpoFLl1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5601765"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5601765"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 15:50:21 -0800
X-CSE-ConnectionGUID: TtjfkPDQQeq1n5+RAAGCWw==
X-CSE-MsgGUID: VsC7K40QQp6Eu/25w8HBAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14862071"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 15:50:21 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:50:20 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 15:50:20 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:50:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D061G/Hq6+feNUcjLUAKE0PK5WTQ0W3QWTsXOIqgSA+q6954AnKQ7yk8JLka4Dd54ObzIodaqd+Ylw926/QSjkoUi/L5zqqC8gwDnFTWw79iphlt4SDqd5wfL6PZsOQLiJMoUp3acjsP80xSffki3mViGbHVi3JK2hye1A7Ov0Et+kwjMCHq1SnCOzgoYis1RYME/gtzIgs/Fpir7dXtskaI8DxiSalBw4L6lGMCBwQajmZLJWH4DOINBKpSvRuCWYPl1DOWZIYCuWJThnTut5x9HAUx4mERPSLFuEZLwHJrUU7A52pfCVQmxu5RB8BJowV3rKshN0SvnCaFxo0Pbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nb49B8FVvwHJkaxw41G8MycnRbwzheVi4/rT9Kau1/8=;
 b=bJlRcy4qCsYa9F+6vluafVRNfKGJsM1aLrptA2BEU7Xb43zWjDewft1h4N4EuFI2e+9RVfWUPGOrtmM1B1xWO4t3LH3XG48T+pbRz7Ca4SVbxYCDgVukdpDueQKuERtr9FLWJ/ry3anlknLB6/zgnLNmhrD2lQ+OmCM/Ex83n1qRgc6IIsux7L0n1nSOeekRCSSJzmLq5o1aLAIXNQ/JR1YGDGMQ67a24eb1HZGE+lFqJP2sohaA3iDYv3cTZWAKWpmdsLa4F6LSejyaUzbsLSvoNb1AgqqX5ZG3sYYYSsdKwY1MPZPBCT57PAjgxhGB79YWwQvPvwQfw68ZUDF3Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CO1PR11MB4947.namprd11.prod.outlook.com (2603:10b6:303:99::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:50:11 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:50:11 +0000
Message-ID: <ead37830-b468-4a0b-af94-95d1fdce9c4e@intel.com>
Date: Mon, 7 Dec 2026 15:50:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 06/11] drm/xe/vf: Query and allocate VF GuC log and debug
 capture buffers
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
 <20261204144712.3520695-19-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-19-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::7) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CO1PR11MB4947:EE_
X-MS-Office365-Filtering-Correlation-Id: c8e5019b-f5ae-4b01-b4d5-08df54bcd516
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: vcRhJgIu6D9MyXZcvu6lFrzGjFXco1xp8D8G5SCCZTyyILrU00V5d50nvv1OCQA1e5bTFcUFTZZoEILOmdXRXExUT4EYXMoFjdqY1n7uQHPX7kKRByyeMuyEkFENH4Qfs9NUdQ6eRgLjJCDPukNBBGCCPReZdivCOSeMXnwJ1ynHTSEUeXUd5pIXJSjXJJ14d6zkleWTUSAlIfPe//1DX8tyNei24VibTLZlFbu62ym20Q9aj7trbEIKSyDRzOZtpxg8iY41xzlG8gcErttHT3u5s+ZDwwx/H5iBpSxBQBvY6zc/ohbd9paRM6TSYws3ujmdJQ8j2q4usYo069XMriKQquSnYHSb2fWOqgeM7RqIgSwB3pNhJXfRx5mq4ufiso5XhnUZGYM1c1iTMCt8a0cqAe8Qb6XmZT401f70I31ox4BdLya9h8Zj5FC0UO2GPn4PUVzoUp8wSXjzq7QZMKZT0hZ7wUOn/vN9AHOwv7xYDWP8UKHPbvdLcDCuF2v/rX39W1/wEGzT+bMWWC3gThexcsaz+5zsgfe0184iJHsmDEnJQMwVYBh+cKBz4VcvXMt7HlIDc/9vx8sMd8lfAVOyx1G+gZHaJE+OoNBfwPRwdMi1eFQf1FTq2+na96Wdok1UB3b8kv33fCXE9Zsr5Z/56E+UOtgI4t9DiR8kuFU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TWJRZk8zM2t4ZnJ0QmpBaTc5eGIwdWd1YW9pakJjVnRTVmxabFdRQ09MampR?=
 =?utf-8?B?OFZRNG9MekxwMDh2MTdTWjNzalNwdnZTUlloVFIvSEQyRzBKb2dxeHQ0Lzd0?=
 =?utf-8?B?RkVQSm1qRUlhVi9sUnYyZjFLaVNidjgzQ0h0SDNzbzVQQnBSOEJ0THJGYWs0?=
 =?utf-8?B?U3NNa0lyQzdidlZod1V2Q20vN280alFDWG50T2JpTGkxdHk2c0dNU25qK2Ur?=
 =?utf-8?B?R2VZakpMalFpSFlLcURRV2gxQWdNcGh5VXpuck5QMzlEbUJYUi9kS0kvSnZ1?=
 =?utf-8?B?aEsvME12WFBVbG82SVBWR0lwU3RYQ01ob0tJc1QwbFVHUDBQMDEvckx5SGFG?=
 =?utf-8?B?dkNYZWVVMTdTNmtTWnBoK3AvQkpjaXhEVk1LbnBHVElpWXpWV2lvbjhmVnZH?=
 =?utf-8?B?SlBsZ2YyZkl0QmNKMXh5TkpQc1Mza20yN2lWYkVDL0NNYVE5ZDBISjltUXdX?=
 =?utf-8?B?QmtpSjFjZWZFd1J3SXVFREZvUVB5NGRtYTFUWE9xU2Y0QVhCb3lYSGNoOWh3?=
 =?utf-8?B?b1FUMWpCZ2xjSjlDWHpWU21KVUpSQTBla0g3bVVlZ2lHSjhmZWttUXE3bXJy?=
 =?utf-8?B?aXRhZjNsazdabmxKM2c4VVErR1cxa3Z1UDdhTXNsWnB6a3ovdG1GRzBIS2lK?=
 =?utf-8?B?aEwzeE0wNWp4a1ErYjExMm5zSU5QdlBYYnJYb1ZkZitLVk5LZEcrNXJEanJS?=
 =?utf-8?B?SGw0Wmx1cTQzMWxkYWxYaVVBZUYvbk43V0M3Ymh5NzlFajZzNHBsaW04NURO?=
 =?utf-8?B?SHd3ZVVVMml1aWVKNUpTZHlOQ3NvSXJKQnNnS1JQK0lyVGZrcWFkT3MrUVVj?=
 =?utf-8?B?MjRTekV5VVZ2Y2tzNWJXV2tHN3YvMkFkN25qTHNSM3REdWpMVmpla2oxSlVT?=
 =?utf-8?B?QWF5aWsyWUZYR0FUWHFFYTJoSEI1YjFoQzg3TUdzUkdGMkJhMFZsb0pNaXpV?=
 =?utf-8?B?RHAxZ1BORGIvQjNFTVhreDBJdFVoSXFSMm4wdlRNSkIxUGVMOXNNWnIvVjdX?=
 =?utf-8?B?dytaaGg2RDRQUlM3WDV0aGxZeHk4SlArMWYzblM4OEZQSVUzMldrS1JKSFls?=
 =?utf-8?B?YVBPVVVtbFJzYzYwZDl0a3daMGZoejlEcTBSbnFHdFRTNEV1cGZwSGg4Znh6?=
 =?utf-8?B?ckxtRlBqLzBCK1VMSElWbjd2OHhkRlFEem55N0FENy9nS0g1TDNGTmNiNGdX?=
 =?utf-8?B?OUQzVVpwZFVOQVZnSlhUTVk4MzQ1Q0xYcU9seUVBRlc3azlrTkFrVU9PUEp5?=
 =?utf-8?B?ZEVETVJDNUdRM3RBZ0dOVWRGUzRNNjhLNXU0MnJOZ0xEMmtCLzhOUFZFS2U3?=
 =?utf-8?B?aHR2UG5xTUl3YU1QTmJtamtXOURQNHVQdlFvOGkxWmNwSW53bTJOTFRtSThi?=
 =?utf-8?B?RzY1TmdzaHVzcTNMRW8zaFR5RGl0ZDZlNk0yNWxKVlJHclc5dHFERkU1cm9l?=
 =?utf-8?B?b0NvZytvQjNjZG5sbkNwRjVkV2thTzBScnlTTXBEYVEyOXY0eFFGTkw1WTg2?=
 =?utf-8?B?WWkzY3V1ZlErb0swOHUrQ2pReFV3MUp3VllKMVgzN2l2bE8xZE1wUWJOcCt6?=
 =?utf-8?B?N1N2YWl4NDVZMTdtT1h3VDlSbEQ5SDVLbGo4elpGd1d0SFhNMnA2dUEyaGpY?=
 =?utf-8?B?WHE1WEZ0ckN3dlg1bWx3cGFUa3VSZGJsVWlLZ0o0RDlNcWJQUjgySXRnLzFT?=
 =?utf-8?B?SUJLZmpyMzIrZkZ0YmdVTGtnMUdzTWtVN1VVOWFiYWhERkFEMXFLMEpkdU0y?=
 =?utf-8?B?OHJlRExUSWU5YlhWZE1GRUlkbnBxSytRd1VYaWE2WTRsazB0aVpHZUNUSDBs?=
 =?utf-8?B?MHdvVy94U2dVd0pxSGZkcDBLMEdKNmZ4UUJpWTduL1dFT3RwbzBxd0IxaVlE?=
 =?utf-8?B?UGlUZDVTNE9qZllhaFdhWWlDNG5lUjR6T0xHR3ZMV2RESU5PNkVWUUQyQnZ5?=
 =?utf-8?B?S3NZeGJoRXAyNFU1SWpveFV4bUh3MFhjN1gvYzcrS3NadDdVZTNXSWp5OENh?=
 =?utf-8?B?eVM1RlRNQXRYRk1sUmlndDY0clVBSDhOOXFpMDlKZi9YTDRTOEIva3NLMXV0?=
 =?utf-8?B?L1F2M0pxTmhDeU85Z0hHK2d0K25FdXBvWGRBS2N1STFYeDlFNWpZbDRGNGl5?=
 =?utf-8?B?c1NueGYyb2p2OXhRYnR3dkxTdEJ6TDB6S2FFSjg2MWdTYk9YY1A2TkFyTFc1?=
 =?utf-8?B?YStibDRiSllXeHJTVXk5ZFZLZW0rU1g2U001QlE0c3kzRTBKdXk3SXN0Y1lR?=
 =?utf-8?B?QzlmRjd5bDNleHZaMHFETlIwSzMzR1RDVDc4SmhkUUViaDRCK3AyZ0pSRHdR?=
 =?utf-8?B?SWZ4L0dpdENkU2ZzbVkyT2Q3T2UxWGdhSlhGbG1WYkNaalNQMzdrSXVyT1VF?=
 =?utf-8?Q?9mFjc0GE7badxcIM=3D?=
X-Exchange-RoutingPolicyChecked: OA66HJqtcvbpfawyLQxCv99sYSLj4eE2ypKnkarKsTipH5QaP7u/oSvt7bXEDcWOsbXhVCIaSFCC9axbcmQUwq6mbRbowJMI3drpylJtLr+wOp1QSCljkEJxQVJGQ8gaEMREqh10lPPD3woKBmXs9zDO9xnNksfTFH/bkJN9LOEHin+5EgbB4U1LnGAnrxA79Sm+ETIcL7Wxxn6nnUhdPNtS3+muZUZaAlnLWSAvZKN+AMXMp8caJ5j5vRDCD7jG1fRXOcGR1vYiZabVN+Wx3qfjddozQX/pJQZz0OukWke9BqdXxYp/iYQy4nCfPIhkz0kXqbC7brrgDTMTUZYUNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c8e5019b-f5ae-4b01-b4d5-08df54bcd516
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:50:11.7144 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4S0pEScdW5BK5mqhALTS43glZlZglyCIN4ziMsEMiuS16FKHPBIhGnfGg4c7/tHzSH2MXkY0qvpJ81IWVfJI09+YmSpY1lpvA9JpsvimRAY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4947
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



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> Query sizes of Guc log and debug state capture buffers during VF
> initialization and allocate buffers for the same. A zero size
> indicates that the PF did not enable the feature and so skip
> allocation.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c       | 43 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |  4 ++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h | 12 ++++++
>   drivers/gpu/drm/xe/xe_guc_ads.c           | 51 ++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_ads.h           |  1 +
>   drivers/gpu/drm/xe/xe_guc_log.c           | 46 +++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_log.h           |  2 +
>   7 files changed, 157 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index 60f1b29358f9..8bb01d7e41f9 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1623,3 +1623,46 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt)
>   
>   	return atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
>   }
> +
> +/**
> + * xe_gt_sriov_vf_guc_log_buff_size() - Get the size of the GuC log buffer.
> + * @gt: the &xe_gt
> + * @size: the &size of the GuC log buffer
> + *
> + * With size is zero means either it is not supported or not enabled by PF.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size)
> +{
> +	int key = GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY;
> +
> +	if (!xe_sriov_vf_debug_log_supported(gt_to_xe(gt))) {
> +		*size = 0;
> +		return 0;
> +	}
> +
> +	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
> +}
> +
> +/**
> + * xe_gt_sriov_vf_guc_debug_state_capture_buff_size() - Get the size of the
> + * GuC debug state capture buffer.
> + * @gt: the &xe_gt
> + * @size: the &size of the GuC debug state capture buffer
> + *
> + * With size is zero means either it is not supported or not enabled by PF.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt, u32 *size)
> +{
> +	int key = GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY;
> +
> +	if (!xe_sriov_vf_debug_log_supported(gt_to_xe(gt))) {
> +		*size = 0;
> +		return 0;
> +	}
> +
> +	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index d171a8242a34..f4447319ac7e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -43,4 +43,8 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, struct drm_printer *p);
>   int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>   int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>   
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
> +int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt,
> +						     u32 *size);
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> index 466f0abd9c28..d495ddfec23a 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> @@ -83,6 +83,16 @@ struct xe_gt_sriov_vf_migration {
>   	bool ggtt_need_fixes;
>   };
>   
> +/**
> + * struct xe_gt_sriov_vf_debug_log - VF debug log configuration.
> + */
> +struct xe_gt_sriov_vf_debug_log {
> +	/** @guc_log_enabled: whether GuC log is enabled or not. */
> +	bool guc_log_enabled;
> +	/** @debug_state_capture_enabled: whether debug state capture is enabled or not. */
> +	bool debug_state_capture_enabled;
> +};
> +
>   /**
>    * struct xe_gt_sriov_vf - GT level VF virtualization data.
>    */
> @@ -97,6 +107,8 @@ struct xe_gt_sriov_vf {
>   	struct xe_gt_sriov_vf_runtime runtime;
>   	/** @migration: migration data for the VF. */
>   	struct xe_gt_sriov_vf_migration migration;
> +	/** @debug_log: debug log configuration for the VF. */
> +	struct xe_gt_sriov_vf_debug_log debug_log;
>   };
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
> index f333480f94e5..a4854d5a7080 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ads.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ads.c
> @@ -434,6 +434,49 @@ static int calculate_waklv_size(struct xe_guc_ads *ads)
>   	return SZ_4K;
>   }
>   
> +/**
> + * xe_guc_debug_capture_support() - Check if VF GuC debug state capture is
> + * supported
> + * @ads: the &ads
> + *
> + * Returns: true if VF GuC debug state capture is enabled, false otherwise.
> + */
> +bool xe_guc_debug_capture_support(struct xe_guc_ads *ads)
> +{
> +	struct xe_gt *gt = ads_to_gt(ads);
> +
> +	return gt->sriov.vf.debug_log.debug_state_capture_enabled;
> +}
> +
> +static u32 guc_capture_size(struct xe_guc_ads *ads)
> +{
> +	u32 size = xe_guc_capture_ads_input_worst_size(ads_to_guc(ads));
> +	struct xe_gt *gt = ads_to_gt(ads);
> +	int err;
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return size;
> +
> +	gt->sriov.vf.debug_log.debug_state_capture_enabled = false;
> +	err = xe_gt_sriov_vf_guc_debug_state_capture_buff_size(gt, &size);
> +	if (err) {
> +		xe_gt_err(gt, "Failed to query debug state capture size!\n");
> +		size = 0;
> +		goto out;
> +	}
> +
> +	if (!size) {
> +		xe_gt_notice(gt, "VF debug state capture is not enabled by PF\n");
> +		goto out;
> +	}
> +
> +	gt->sriov.vf.debug_log.debug_state_capture_enabled = true;
> +	xe_gt_notice(gt, "VF GuC debug state capture buffer size: %u bytes\n", size);
> +
> +out:
> +	return size;
> +}
> +
>   #define MAX_GOLDEN_LRC_SIZE	(SZ_4K * 64)
>   
>   int xe_guc_ads_init(struct xe_guc_ads *ads)
> @@ -444,10 +487,13 @@ int xe_guc_ads_init(struct xe_guc_ads *ads)
>   	struct xe_bo *bo;
>   
>   	ads->golden_lrc_size = calculate_golden_lrc_size(ads);
> -	ads->capture_size = xe_guc_capture_ads_input_worst_size(ads_to_guc(ads));
> +	ads->capture_size = guc_capture_size(ads);
>   	ads->regset_size = calculate_regset_size(gt);
>   	ads->ads_waklv_size = calculate_waklv_size(ads);

IMO having the VF capture inside the ADS code is not the correct 
approach, because ADS are usually info that the driver gives as init 
data to the GuC, while in this case we need to query the GuC to get the 
info. Also, here you're now allocating memory on VF for golden_lrc, 
regset and waklvs, all of which isn't needed. I think it'd better to 
just have a "xe_guc_capture_vf_init" and call that from xe_guc_init for VFs.

Daniele

>   
> +	if (!ads->capture_size)
> +		return 0;
> +
>   	bo = xe_managed_bo_create_pin_map(xe, tile, guc_ads_size(ads) + MAX_GOLDEN_LRC_SIZE,
>   					  XE_BO_FLAG_SYSTEM |
>   					  XE_BO_FLAG_GGTT |
> @@ -459,6 +505,9 @@ int xe_guc_ads_init(struct xe_guc_ads *ads)
>   
>   	ads->bo = bo;
>   
> +	if (IS_SRIOV_VF(xe))
> +		return 0;
> +
>   	if (xe->info.has_usm) {
>   		/*
>   		 * Allocate a separate BO for the HW fault ring (UM queues).
> diff --git a/drivers/gpu/drm/xe/xe_guc_ads.h b/drivers/gpu/drm/xe/xe_guc_ads.h
> index 7a39f361cb17..9918fd615702 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ads.h
> +++ b/drivers/gpu/drm/xe/xe_guc_ads.h
> @@ -17,5 +17,6 @@ void xe_guc_ads_populate_minimal(struct xe_guc_ads *ads);
>   void xe_guc_ads_populate_post_load(struct xe_guc_ads *ads);
>   int xe_guc_ads_scheduler_policy_toggle_reset(struct xe_guc_ads *ads,
>   					     bool enable_engine_reset);
> +bool xe_guc_debug_capture_support(struct xe_guc_ads *ads);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 80d80393b05d..7625e07026a7 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -812,14 +812,58 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p)
>   	xe_guc_log_snapshot_free(snapshot);
>   }
>   
> +/**
> + * xe_guc_log_vf_supported() - Check if VF GuC log is supported
> + * @log: &log
> + *
> + * Returns: true if VF GuC log is enabled, false otherwise.
> + */
> +bool xe_guc_log_vf_supported(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt = log_to_gt(log);
> +
> +	return gt->sriov.vf.debug_log.guc_log_enabled;
> +}
> +
> +static size_t guc_log_size(struct xe_gt *gt)
> +{
> +	u32 size = GUC_LOG_SIZE;
> +	int err;
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return size;
> +
> +	gt->sriov.vf.debug_log.guc_log_enabled = false;
> +	err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
> +	if (err) {
> +		xe_gt_err(gt, "Failed to query Guc log size!\n");
> +		size = 0;
> +		goto out;
> +	}
> +
> +	if (!size) {
> +		xe_gt_notice(gt, "VF GuC log not enabled by PF\n");
> +		goto out;
> +	}
> +
> +	gt->sriov.vf.debug_log.guc_log_enabled = true;
> +	xe_gt_notice(gt, "VF Guc log size is %u\n", size);
> +out:
> +	return size;
> +}
> +
>   int xe_guc_log_init(struct xe_guc_log *log)
>   {
>   	struct xe_device *xe = log_to_xe(log);
>   	struct xe_gt *gt = log_to_gt(log);
>   	struct xe_tile *tile = gt_to_tile(gt);
> +	size_t size = guc_log_size(gt);
>   	struct xe_bo *bo;
>   
> -	bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
> +	if (!size)
> +		return 0;
> +
> +	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>   					  XE_BO_FLAG_SYSTEM |
>   					  XE_BO_FLAG_GGTT |
>   					  XE_BO_FLAG_GGTT_INVALIDATE |
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index bb6415271e5f..e0e63b0fc659 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -81,4 +81,6 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>   				   enum guc_log_type type,
>   				   unsigned int full_cnt);
>   
> +bool xe_guc_log_vf_supported(struct xe_guc_log *log);
> +
>   #endif

