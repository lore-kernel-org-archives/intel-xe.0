Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13768606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 16:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXdKEWPq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBA5010EF7B;
	Mon, 28 Dec 2026 16:05:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 299BD10EF7B
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 16:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798473952; x=1830009952;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=ivqWIr8aS+EnsFy+a3mpSBNtc/+otMMmg3K+1EUay6k=;
 b=VXdKEWPqI9LaYydZPTmT4anEpgV4mhW1DE2LBrjbrh2+5YeNR7Ggg+eH
 TJ7kNbSVajVdrGVjgjtd9b/rx0OrThlsXUmqJNSi2qjDCek0A3WMXOcLl
 xSNVs1Y9u4WCtunb+IYRFN9axnWRCv1nxzfevJMEsvoOVNY0ymEPufFcm
 b5tALhU5rIg5PVXPEKE1bVl4C+lSDwF/hGd+qHfv7+scCrwyPv1CCSBcT
 Ln+5giXPinJkiiuxVcnPXlE1HuzVZZ3RmkMGNGQN1s3rSqGecMQGygqHG
 Wn221FvV7bQxW8IVcIv+gMSKu7Yr6qsKXorUH1qLGrirk+CwkFM1lDfI9 g==;
X-CSE-ConnectionGUID: o4otXUGZTYa775EOF3Wxcw==
X-CSE-MsgGUID: CGRCDR75Sh2r68JdNppmyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1146766"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="1146766"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:05:52 -0800
X-CSE-ConnectionGUID: igbC+a9mT4OdcKY4saaYOg==
X-CSE-MsgGUID: nHTxIIH4Qc6eR9daW6NQug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20329779"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:05:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:05:51 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 08:05:51 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.32) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:05:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B/VobDFFpRsoVmc9A0ILe2JBk+WZK+/uwUzb9z5mNMwdzr1pj5fOQFHpF6nqDksasF1g///wn4v0VD4Ma+D2PWLuA9D3Xht+PDm/R+dk6CeOMvjXOIquwMu6M5xpLqq+oY1ybtRSYkeGmj5If2DetMW8GUro0DjL4NQk7/ylwGGYKZ4Q/Lx6mhn2HraXGxqyUg1txvnzf7Mg6yB+1917IDxRn6H8o1NwgfQfBXmfC/XQKpWkQu5pje//sGDaLTqzAM4moSJSXE2fL8Nxy1IhkKVZPyPP4YVWPn5z/vmqduKsHIS/daEwCyBVtAifpuQDi2nzVzEYoWQLXJCC8hUbig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kfCytyyD+Xre3nAC4s+EMe+qostQbQWxCQHPmjYymmY=;
 b=nOEEgVZf0YpbG2oKP6P+J3hCkZMOcVdNdwrZlsCNEeErVy4E7l6Ld5zr8GR9i6/674cvEsyx/z1RZ0+qpksJCmNDSSXXQ+Eya0kartOmfsIYpfjq2KcXEHo1teEIKPXz4jVYUrhVfQqM8lL0McvKw3INQkc2tIPZ9gQDoRKFyW6++zQexNVedL6L0vbkSwAW1TkOvhls5zNoGK4TEWSpopy2JLtq7oNhrUpOQ8mWkSfDF3uwY/DyUGBR0XqqPHLd63zLrqCH2RwB8aHGFbQzeBTiF11P72nIQe7sG4wGaHJV+XurnJ/iCmDkZKNeYryMFM/Il4Wo2A5rIbLim1MMbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW4PR11MB7161.namprd11.prod.outlook.com (2603:10b6:303:212::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 16:05:49 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 16:05:48 +0000
Date: Mon, 28 Dec 2026 17:05:45 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v5 04/13] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay
 action definitions
Message-ID: <20261228160545.zs2az2nv5b3752li@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222175933.888879-5-lukasz.laguna@intel.com>
X-ClientProxiedBy: LO4P123CA0525.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2c5::8) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW4PR11MB7161:EE_
X-MS-Office365-Filtering-Correlation-Id: 606a78b8-e590-48ac-aa8a-08df64fc7044
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|261223233116899003|23010399003|376014|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 0f3YcayHokRmXgACQC7LTWERafaS6eY8eJLGsJwBoO3gucvo8q20zPFZ9tPsuM3elHsaA99JpiY72xzNyd7UEOR8B/LjxxTsOs/GqvqZ2RXa65uk+BBBpuNnpGja7VbfCOzpW8NB1eODFBC0Cmpu0ygMOtwrM2EKArFQLuaa5Jaap2otaSpQLwSwit4xRfWLOCHn+YPByq8zNlcTEWBi+vcM16+A5RxV48DoPzKfqxZgMHGcx2ODbHlg60dtDzQgT7fO+aWZ3d/uCTjRroot9gVvrL6ODVGukxScbI9M0DyfGQUgeN1C7k+mi2TMMzNdfieJ9q8aLvirOw3jjfMzs+H2/xa6Bow52VdwBdjdAdyvgHdkQIXTIXoW6PKmAU1lKEbRXa4ubqnwbVS6z9yJVDkke1VlqlOYffaJHFiL+fx5cCKJondrhvWLxJVbnSb+pBs9lxJJyOre+0rKFn3fZ7WJ7nc2GZHU6A4mjc2I4b60Aw8CAKcfnhfa+0vKVZ4bthql7G0/+KAjtrcP/GJGVGa7Wo16Vm66fpvnk8KfLG0lWPLeoKfo1+DTjtsMvf3oWhGH8ttbrJaG41bmrX+1yqFBcgH8+v5T7VoikgAP9ToRr/Wu9hjrFmq+tsNys4SiliK4rt8ZvbzHYPJwQgdjtChoXGM1m76vBXGJG3/J3Ak=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(261223233116899003)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZFNxRXhnWFUydHM0VytyamFsbzRZby9XdldDcVpwbExnZzNpYjFWMjFwT3R5?=
 =?utf-8?B?WFBnK0xwMEZpdFc3RUozVzlzU2tyOGZuSXczZWRiVGIyYXp5eWJSUDIvWUMv?=
 =?utf-8?B?UnU1QTZSSE5hQWo3bE1saG13RUdISTJJN0V0UnJyWkl1TC9XNGhPcjJZWHl6?=
 =?utf-8?B?OHYraGFmNnR6MHNkWlR5dVVtTmFxNVV2ck8xOTJLOVFCc3N3QTcwbEZvWXhj?=
 =?utf-8?B?N0s5bkRVUWdybWtnVkRtaDBoUlZ4UWEzSDdtOUowQ1kvZC95T29kOCtYZS9u?=
 =?utf-8?B?dTB2UmJvcldoT2pQTG10QlpLcGkyc0xyUEV0NVg3ZDFkaTdBdi9MUXpIaVBM?=
 =?utf-8?B?WEx1OXlidU8rNXRsdzhYVG9GVjZ5ejQ4aGNOZzZGOWRBbWluanMyUDY2YWYy?=
 =?utf-8?B?UlNhRDloWERpaEt0RktQL1hGTkZzd2JkM1ozN25FYkoycGQvTHNUL1IxbVRt?=
 =?utf-8?B?cDduajR1TDQvK1pNQzY0VXpVTFRJME52YmtjNHpjbXBYSHM1N3pnSkFBVklN?=
 =?utf-8?B?STdEZktISURxWTkzVlRLUlYyMWlUSWE5Zm5BOUdORjFlS2dzRFVwRHpETW95?=
 =?utf-8?B?cFRmQklNaVdQNkQzQ2YrQ0JPbFNDcUVBaUZuclROUUxRYmFWRUF0eVV1bHhK?=
 =?utf-8?B?bHhQWlI0U01sVWY4VDE1VHJuRWV2RDBwZ0lRanNjaC9GSGIzUFJocS9FVlMv?=
 =?utf-8?B?Q25YMC9GdXN1TFhyU3p1dlZZTWRYSDlWUGszYkhuR1AvYjN3MFlvOWhzZ0dM?=
 =?utf-8?B?R2hzUkF1aWRDOGVySFJoUGp0K2hHWlBZZDJDZU1tbDg0RU55bFlLMlpoZlhR?=
 =?utf-8?B?YkltNmVlR3ZYek1aRERwajFIMGR3UitnVnk4aTB3QUt6YlpQN0ZOaEMzRjFI?=
 =?utf-8?B?T3RNZEVVL3ZSZ2dWSGpYaGx5TGtXVjljclVsRHVHNnllWGJIL2JGcW9hZlJE?=
 =?utf-8?B?R2hDT1JWcE9CUGlwRHNXL1pCM05PZmV5QWRFVllqNTBhU3ZFQ3pXWXlHeS9u?=
 =?utf-8?B?blIvVGZjQzYwOHRjNmI4eWFlMHJzZlNVM05wekQ5cDhwU0pDajRMOC9pOUVH?=
 =?utf-8?B?VlJWL3gxa3l5clhIaFhXSWdjQlp5U0FDL0xKakJlOG1pbHR5M0V5ZGYwS2gz?=
 =?utf-8?B?MCtYMkcwcVRpQWNXazZXMzYzeHNiUCtzOC82N1dlaHlXZUxyZmFweXFNOFJO?=
 =?utf-8?B?QzBFcWZ6ZUlqbDlvbFpXeWNCcUNFRW9vZW1wYkNHTmxSMFczNGkxUjBjMi9O?=
 =?utf-8?B?NHhyOWtJREZtaTdKWEZLbktiL2ZISktYeTUyTVNtc1NWeTN0ejhDbWJnd0J4?=
 =?utf-8?B?OWlQcXZkZUQrOURzZGZPVmdJOEhiUjBVRFNsLzBOQ3RLQ2tKLzBZcFR6eUtR?=
 =?utf-8?B?MXZ6TzRWTkdLeWxOMldjRjd5UDVLQlMySzNPdStvOHZUSWc4dm9MY1E1SEhX?=
 =?utf-8?B?ZmRkRTh2eVpRWmFIRFVYenBUbHdKTm9mMHFFWE4yZ0QrMGlsamtnWmw4M0RF?=
 =?utf-8?B?aEhMT3dNS3VkY0lyQ1RxNWludDIydXhJbTlpdkd3OXVESTEvY3FYYzM0bnI1?=
 =?utf-8?B?cDluRE9nZVlEQkUvMC9XQlJsTldFckhLTlQ3akorWThsWkdEQTdIZ3BrWTBz?=
 =?utf-8?B?SzRCNml1S3J5T05zY1JIT3BkNlBPUEJsQW5YaXlEZzZ6WE16THJic0lXSWlF?=
 =?utf-8?B?aElERjMxbjFYZmh6NkFRR0tWc21mNEN1dlNZUCt5WXo2Y1ZURDFGMHhiV21C?=
 =?utf-8?B?T2E3OUFhaXVuTVZQZHJma0plWkhwamN3Y254ZFM5ZGl4TVRRdVhxZFk4UlUx?=
 =?utf-8?B?Z0FwVFYxd0xQaDFidlFQSDBGQUdFOUpPR3ovTENkMjNqeExBSE9MekFJNUx3?=
 =?utf-8?B?N0U1bUNZSFk5dGViSlJDbW5rK08vYzcvRU5EM3BwZ1FxY0U5SEthNVRnT2pL?=
 =?utf-8?B?Y281d3dkbW5MS0lMbU5aQnMrcDRQNnV4Nlo4b2ZQdjVLMlhsMG9SUzBvbldZ?=
 =?utf-8?B?Z0krb2Z1OExyUUh6R1ZUNGVxaitMZUxtZm0yaVpNSHlYZkpXK0swM2l2dHU1?=
 =?utf-8?B?QkJOT0ZYaXdEWFpYMVdySHNBY1VHam9jUnlCbnR4NDEvV1BkRWZISFVYdnpI?=
 =?utf-8?B?aWI5eHF2STZWU0x5aTVwZHN3Q2JYNWw1SGlLc1Y1M2R4dC9kdlZtMWczS3JL?=
 =?utf-8?B?dGtDNU43VVBwWmszVE1JanBvWjVleFZjNG45Y3lWbmtZaU12b1FBSGtOalo1?=
 =?utf-8?B?N3Q2UWN2bHJBY0xrZnlaOStxZStDVEl5TTJkb0orNU5CQ1NiRHhsNEczRXla?=
 =?utf-8?B?dGk2elg1RThwcEdqZWFTRjc5OVR3RVFwd0dHckozT1JjSS9UdDVJanpBSUFD?=
 =?utf-8?Q?E9aerIYxPGYfs7qY=3D?=
X-Exchange-RoutingPolicyChecked: FeedE5+gkmchRwJ0+X4A5r+N+Z5UWrFebJ8NLXlwIWWTSb7LCExsJsUil98hi3brpf0aHJ/NN9uGvtyAQP3OL/768NJBjvHco4T8qNxsL1lhsOX5rtH88luTQRNNXPzEYDTgifI0dTylUdf+SLAacauP6fH/y64rcFTPAdP+RVmFPBKtwC9hO+BPgX25g/BY3gN6DQTuXCCep1pP9Oo2w2FeMMa+aRq3bQiF4QrDq//WDod0jaE7JF5iP9EmORkMRKtMxW8qb1QNX4c/dDuctn2jbxV2kT2Sa7zJNADxvXdI3OtyXZo/2vC+PX95UQPTWV72x47eCcSUmh6xG/eFMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 606a78b8-e590-48ac-aa8a-08df64fc7044
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 16:05:48.9150 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +d5wcVI83ZvzV6ueLQ+Ugf12kgNP9Acx4epRDlZ08P9XIJEaEGIhLCoTQeTwD+xh1qiZHXz9VJ12ny/jijLBPXxuYmBKsuQxpFf8EXhT5TU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7161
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on wto [2026-gru-22 18:59:21 +0100]:
> Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
> version 1.1, which allows the VF to query the PF for bad pages within
> its provisioned LMEM range.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
>     Drop TILE field (Piotr)
> v3: Clarify that the message shall be relayed by the primary GuC (Piotr)
>     Document the reply when PF doesn't track bad pages
> v5: Make START the lowest VF_PFN to be reported instead of an index into
>     the list maintained by the PF, and require ascending PFNs in the reply
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 87 +++++++++++++++++++
>  1 file changed, 87 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index 6c2834613081..b8d53da9683e 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -34,6 +34,10 @@
>   *
>   *  * `VF2PF_HANDSHAKE`_
>   *  * `VF2PF_QUERY_RUNTIME`_
> + *
> + * The following actions are supported from VF/PF ABI version 1.1:
> + *
> + *  * `VF2PF_QUERY_BAD_PAGES`_
>   */
>  
>  /**
> @@ -174,6 +178,89 @@
>  #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_OFFSETx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_VALUEx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  
> +/**
> + * DOC: VF2PF_QUERY_BAD_PAGES
> + *
> + * This `Relay Message`_ is used by the VF to query bad pages within its
> + * assigned LMEM range.
> + *
> + * Bad pages are LMEM pages that were found to be faulty and shall not be used.
> + * The PF driver owns the information about all bad pages and, for the LMEM
> + * range provisioned to the VF, reports them as 0-based page offsets @VF_PFN
> + * within that range, so the VF driver can avoid allocating those pages.
> + * The @VF_PFN is always in 4K page units.
> + *
> + * The bad pages are reported for the LMEM of the tile associated with the GuC
> + * that relays this message, which shall be the primary GuC of that tile.
> + *
> + * The VF driver may only initiate the query sequence and indicate in the @START
> + * field the lowest @VF_PFN to be reported.
> + *
> + * In the response, the PF driver will return @COUNT bad page PFNs, one per
> + * dword, in ascending order and not lower than @START, along with the number
> + * of bad pages above the last returned one that were not included
> + * (@REMAINING). If @REMAINING is non-zero, the VF driver shall send another
> + * request with @START set to the last received @VF_PFN plus one.
> + *
> + * If the PF driver doesn't track bad pages, it shall reply with @COUNT and
> + * @REMAINING set to 0.
> + *
> + * The VF driver can use @LIMIT field to limit number of returned entries.
> + * If @LIMIT is unset then PF decides about number of returned entries.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **LIMIT** - limit number of returned entries         |
> + *  |   |       | (use zero to not enforce any limits on the response)         |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES` = 0x0200  |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **START** - lowest VF_PFN to be reported             |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = **COUNT** - number of entries included in response   |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **REMAINING** - number of remaining entries          |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the first bad page (0-based      |
> + *  |   |       | offset within the LMEM range assigned to the VF)             |
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   |       |                                                              |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | n |  31:0 | DATAn = **VF_PFN** - PFN of the next bad page                |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES		0x0200u
> +
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN		2u
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT	GUC_HXG_REQUEST_MSG_0_DATA0
> +#define   VF2PF_QUERY_BAD_PAGES_NO_LIMIT		0u
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	GUC_HXG_REQUEST_MSG_n_DATAn
> +
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN	(GUC_HXG_MSG_MIN_LEN + 1u)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN	\
> +		(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + VF2PF_QUERY_BAD_PAGES_MAX_COUNT)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT	GUC_HXG_RESPONSE_MSG_0_DATA0
> +#define   VF2PF_QUERY_BAD_PAGES_MIN_COUNT		0
> +#define   VF2PF_QUERY_BAD_PAGES_MAX_COUNT		\
> +		(GUC_RELAY_MSG_MAX_LEN - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
> +
>  /**
>   * DOC: GuC Relay Debug Actions
>   *


Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> -- 
> 2.43.0
> 

-- 
