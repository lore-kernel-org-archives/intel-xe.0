Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C535606A330
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EMpqYKwY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30C1710E7D4;
	Thu,  3 Dec 2026 18:14:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 036A210EA58
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321691; x=1827857691;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=sRmLowET+HgfjTX20ZLLv5g15VJJ4I9bjQWZwYrRzRw=;
 b=EMpqYKwY7bW4+aOt49MQffR6XR87oi/1hKZyvbYVtJy4wLRcUjr9nv10
 CHVj/FVud0B8ymBvZiXeZ4bPVswrFc70QMexxp48xECf08b9X5yBaBWHk
 ADxHC/FuOXTFUYuJbBMnpKUWvMhy4hxn37DkXZF1/773rdBQs4kY4NBxs
 3cs2fo8+xbksE8X11ncNuRm1fnhHoPjPUkkU8+zIZGRfHGpBc+1wwDq3y
 OcYJPViMAiPl07MmLVcfKEshOValP29oLjscrJYHjfRWTdtqPsA5z/J4x
 xfx81OKxHKkOtEHI/zClKTmViml+oMWz8TFdq180X8u0yZrjw9gUN4mz4 A==;
X-CSE-ConnectionGUID: qwM4K87YRx+4jAExloqDHQ==
X-CSE-MsgGUID: 5ieCGunEQQeFlHPaGhf4QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5148516"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5148516"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:50 -0800
X-CSE-ConnectionGUID: x2FLg/wfSj6CRKiTxR7D/A==
X-CSE-MsgGUID: gbMkla8+RMqjEGRh2bWFdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13877376"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:49 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:14:49 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jpg/wElV6OLoVE7FADGT7yIMmyEvz2GYR9GCfhBd+ztsoa+6PMdy8dCyZgb+0ZF2fRhdhndndOqHDmNtwDshaQvj7vsDVk36PHyX0xPnme/MLHrTXJKj7aDNq69OfdNxLhl5Pe8dW/AwJW1fr/EbBSfIFPSp4se56eoonIKyItdWqBrqhpXyGqzRv9wG+dbjoGDz+hdyflsolrxFNIbJj6iPtDmzpwDn+K4NJRsKyzTHDSF1Md1bMxKz3UHbG/knVo5xdtdZJjmmrifbgH3s3Sgd5JCR59zNKVgjLLzOGZIQFqW2/Ff+1ix5UL9Y4qiGpLHxcF2/8+aasw2Q15LFSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sRmLowET+HgfjTX20ZLLv5g15VJJ4I9bjQWZwYrRzRw=;
 b=nVB7XxPt83KMIjH0o81vzQSfNI6xtkZwjAeYhQ4MYDPFWv+ZGx0/s8i/Ranol4pWZMoauZ5kJ16/JuS5kd/0sUs9v+iN/2RJStFOMiBffQ690/yIJCd5arDtpWtk6kKE64VDoHhBD/1MHFXTfjFxEfvek5RQNN+l9+JJytix/GN9eYPvu+oKlazs8PKJM+5C6j6qm1S3I4tSspwX3lXf4KJElm5+CxtE9JbjVeyOB96p9LbegO1MC6xd+RIxKa25HwXmNL1D2ntq4Qdyi/ltkAGbvkYc7G/FBoAXH+qLpLMyflwmDhqNErL20ckl40Gl/paSmICKgnA7kx45pDTp+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA1PR11MB7824.namprd11.prod.outlook.com (2603:10b6:208:3f9::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:14:33 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:14:29 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v2 3/5] drm/xe/tests: Test shareable GGTT alignment by GGTT
 address
Date: Thu,  3 Dec 2026 19:14:06 +0100
Message-Id: <20261203181408.362175-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203181408.362175-1-piotr.piorkowski@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0190.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA1PR11MB7824:EE_
X-MS-Office365-Filtering-Correlation-Id: 87b99236-b313-4764-3d39-08df5169457c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: BkVVkg/XT2TZwAlEJ4KzA/8MJtg0kitZ4RbAAB1/O9sk8XNbp/oYt9b++th3KY42uBcJpLEfEzO01e9gioLq/H/4KgEceXcGCRzi1HIXswGfTuqub2ouKzb3PD0TamYdgbYbjHUcleCluK4RzX5/R0twLPVRK5QBecHZxd8K8Dj3ziJljzA+0M7bKtEULiMDZwC+NVgsDOaVJzHj3TiMnNCIuHhPZ9ZgSD9jHNKNwlt4q5Ujt3/WQCizlHA9fYZkFi5swhxKWZlbqOLzyI7C2WjN9mZLm3OZ5ptZN/1N+iyvpmGFGL1NzEuZdWIPrimmHpvcKE6xW1hfuHp9uYFXbLdbWYbWVn/Y3BTcblePg5dv08FJwGayvq3d8E3UwPa8CiDldC6LcYtHoZhzzokuKtAv3b0BM4DxkYG6CZGI99W43RkcKAVtYoLxNx2ybB4NO7ge6OUhjDpiU784ysFktL88ChdILG3sZKdTQNzGsgG1b6ixvIyJuU+EgcDVvBBI9hFrXPy5w6qa+jcOgp84AI31830seQF4o1OBocdjAyh91BFSG2XWeKRESoVS4DBr8zHcXXNoghkKtGfdxiGmZ3GDWsSaWVug42qV1FaT+/iP+G7kKwnJyyJHecR2YWuUzKkwEXg0fv0NdM4osAYuKtI7rVmciH7iusCV4S5LP7w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0xUcTUvZyszN3d4OUs5U0FNNXFMam8rZjhybTFvclM5Rk4vT1FDRk5TNjRH?=
 =?utf-8?B?NEorNDFHTkUxaWQ2Z2lMNlNobyt0WUc2UWRiNjVNbDBLK0s5TnFYQk5ETHNv?=
 =?utf-8?B?Mit3N0dNQzRwUE5oVjhEcHVmODRzT2RzVFhuY0JiM2xWTUE4UExObnd3Mzda?=
 =?utf-8?B?dDhEVGtYREJsNnN2bktZWll0T2hRZC8xbS9rbWdITmttUzRQUkNCSjE5Um13?=
 =?utf-8?B?V0NuUERnVmZuYlVYN2w3NWo0TmM5K1FMVWhQbU9IL1pQZVM1V1YvQUJDazNT?=
 =?utf-8?B?ZjgwTEdjNDA3QnRSY0VKL29tZnA2RCtwL0prd2hrcG9GbEt3emlXVzhOTG11?=
 =?utf-8?B?eENLd0hCWDVta2hGbms0T2xLTmpna2Jma0xaU3RVL0JNRUVXaDYyOTRjbWtx?=
 =?utf-8?B?NFRZbFc3blZ3SmlhNlNqaUJxQnFHS2p5Q3A3RkpJL1BtQzlkQlM3cU5qMkM0?=
 =?utf-8?B?L0tCblJoc2tVdUpCdDBwNURPRXBjYWxiRTRQUndxVDRKVVFmd0cvWHZGSlpz?=
 =?utf-8?B?ZUZWM0h6enB2WDE1K2F4OTVab21YQzVmTERGdDFHUmtVM1NuZTF2d2VqNy96?=
 =?utf-8?B?YTFESGxBKzFQb3FuUDYxdkVsdW9sc1NsOUdNbisrLzB5VDJlUDVsYTJkcnhz?=
 =?utf-8?B?WXdvK1hIY0dwRHFUV3g5WjJUZllrM21NK1o0NExxNndIeDRFbk1LczA5UUhQ?=
 =?utf-8?B?M09IMGI1Nk5MTEJGWkEyVFAwZk8vU0FwL0t5clFxZmRUQ2FCR1ViN2VmTkht?=
 =?utf-8?B?b1BOek1MMGJTRm00Q0hLOUo5NGlrQVF3NnAraTFUSFBwb09oeVNNZExxMDk1?=
 =?utf-8?B?WDkrZi96VUNpd3Qva1YvYzlYTjdxYy9LWjFiaXhBYlJyRWZvT2xqdUE4VFc5?=
 =?utf-8?B?MWZkUDByR21FbXIrN0h6UXd0c3ZnM1NDd0d1cUdaSktXaWVNSzZrSlV4RXJz?=
 =?utf-8?B?NlRHMHNFd08xeEZHUUFOT3g4YnVFZ1I0V2kxSllzNDdtYmptUVQwSzlmWXpo?=
 =?utf-8?B?L05SUHRqUndobEMzbEpFUi8rc0FhVW1PaStIcENuQ1I5amRNeFdrVVJURlN0?=
 =?utf-8?B?d2RKOExTaEt3elFJbWlCN1hhR2tiT0F2ZHk1Rk1aQUtPRUQ0YzNqTS9jenNW?=
 =?utf-8?B?eTJVdkw0VG9iZVR2OXBwdEJMY2l0NXRPQldEL1BrTjJWMDZKdldSeWpzcnRS?=
 =?utf-8?B?VUxLcUR2ZzJOSW5FRlVSR3Rjd3haR2hqaTJEQlV2c216SGIybXZ1am8vQjc4?=
 =?utf-8?B?MFdhdDRoQ3NyZC80MlVURmpEVU5UNFozY1VOSE5JLzhZbkNFajg5QWJuUVYz?=
 =?utf-8?B?NlZSc0tmZ3V1UXBxZVpUTnNJSUFreDUwUmRmRDRiMnpTWWFYV0tVQmc4Vk5C?=
 =?utf-8?B?M3dLWUUyUHRNZUxTNlhPRFhoQ2d2SjBVVXBqNnJrbHZwdjZiYlBJbUZBekRQ?=
 =?utf-8?B?aUNlRHVpWW02NTFzeUdGam4yTU0wNWlFZkxFWmNEam15OUF3MzNobUNSVGJU?=
 =?utf-8?B?dk9QakZ4cThucDFRWjBrU0hRR2hMMGc5ajkyNWtST2taOVQ1RWRlOWI0QnU4?=
 =?utf-8?B?VVVNbGxkT3M0OWtkZEJMTGlRTWk2UGpaWFZkQ2hHUVRUb21uYS9ob2FieWxa?=
 =?utf-8?B?cHdjZ0w0WkFJTk1DSmp5dDRPeWp4UWJESEsrRFo3WW5LZmhIaHRjY0liQUMx?=
 =?utf-8?B?UGZTTEdTRDZFakpuWjNmOHNWcmx4aHk3QVI5bzhmZUlxb2lNMU5UeEZjdE0v?=
 =?utf-8?B?UHgvdkFlaXl1cmUxVGdFSkNJTkowV3lJb1FwMmhCR3VOZUJZdzhFMjVWc2VC?=
 =?utf-8?B?WDhSQzBtdGQwUnVkRnVSeFZXVituZG53Vm5TMUZtYVZQdnhvczdnVnZYOWFy?=
 =?utf-8?B?TWJFQjMwSU1tOUxWcytjOVFERGIvV2NNRStBZEJGMUFRclRRaitCbEpYWDgv?=
 =?utf-8?B?UnlXUnV2VzNISEpnSkhLTGYrNHJ4VndHaW1pRUg3VlZGVG5wckY3UjlSalZJ?=
 =?utf-8?B?U09FRVBaNTN1MGpTTDgrN2RhZTlQMzY1R0V2ZnFGMVdodVhJaWIydXN1dTJE?=
 =?utf-8?B?ZVBjcnFnK3RObDV0VWJEMDBrSGZza25CRnYraTJmYWxBNlYzRjh2aWovSDZY?=
 =?utf-8?B?VWpjT0tnS2lNM0xWUkk0VVlYaCsvQ3l2TENyTVNseHgvUWpJekZpQVdzYjUy?=
 =?utf-8?B?YTNrbzNYOE05aDNhYXp0NTYzQTZyVFB6aWxlMzlranJFYWtnZ291OE5tYkhR?=
 =?utf-8?B?YVdMTkJWRWI4a21GcmJWZDdwa0ovSVpGNldGNVZISXhJQWJrQ2dzT3EwRnlp?=
 =?utf-8?B?YnVKeG1tcUszWm1mNzM4ak1FeXI3TGVsOHd2MTFYWkM5YmlUcVBTQldLM0lD?=
 =?utf-8?Q?Su2nyUEA9f74IsFM=3D?=
X-Exchange-RoutingPolicyChecked: GzB+GsHs1QvFfxPANLtoPN+ZMz8O8DrYUdL1d6Up6sdVxx/+9LuMXa6ujmzyWAT65Thto0iXxGCcPPYGZP3cZHVIb1brXHptyLXMkkr5SEN2o/pGk0y5U5kfDVd6byYHEVYYq45MKovlxOIS1A/Y4AnfZHHSvo3WpOhKr4Dzo91n/Ayj3ZGi7+13qrZHXNFYxD1neBkQ0Xu1loetiCgbVRuK8bJtfvQUSaon9SfEj+unn2u8bCfwphUoX6ijlrL6UXr3o9Eof48oHVr7X83EpX3/B4q7VpzQPLHgu+/1dUwa0fIuXy+oGx1h7t6Yl1wc63Ow/kyaLvYVU4BxAIOwng==
X-MS-Exchange-CrossTenant-Network-Message-Id: 87b99236-b313-4764-3d39-08df5169457c
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:14:29.1984 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HN2l8/x9XSmVdH6Qo/9tyv3LMa8mHP1iQPtEM1DmPvNAyREMKWKT6uxWWvXp/hurIH17ca5252sUs1d+3Y7EgyBnPskdyFwtfSLRjb4QqcM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7824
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add a test for a shareable GGTT node and the largest GGTT hole with a
4M alignment, which the 1M GGTT start used by the tests does not
satisfy. Check that the GGTT address of the node is aligned and that
the node is placed at the top of the GGTT. Also check the largest hole
before and after the node is inserted.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
index 202b48b0c984..090b7dd88888 100644
--- a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
@@ -306,6 +306,29 @@ static void alloc_shareable_pool_oversized(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, PTR_ERR(node), -ENOSPC);
 }
 
+static void alloc_shareable_aligned_addr(struct kunit *test)
+{
+	u64 accessible = ggtt_test_accessible_size(test);
+	u64 top = ALIGN_DOWN(GGTT_TEST_START + accessible, SZ_4M);
+	struct xe_ggtt_node *node;
+	struct xe_ggtt *ggtt;
+
+	ggtt = ggtt_test_create(test, accessible, accessible, accessible);
+	KUNIT_ASSERT_NOT_NULL(test, ggtt);
+	/* Force the path for a GGTT start that is not aligned */
+	KUNIT_ASSERT_FALSE(test, IS_ALIGNED(GGTT_TEST_START, SZ_4M));
+
+	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
+			top - ALIGN(GGTT_TEST_START, SZ_4M));
+
+	node = ggtt_test_track_node(test, xe_ggtt_insert_node_shareable(ggtt, SZ_8M, SZ_4M));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, node);
+	KUNIT_EXPECT_TRUE(test, IS_ALIGNED(xe_ggtt_node_addr(node), SZ_4M));
+	KUNIT_EXPECT_EQ(test, xe_ggtt_node_addr(node) + SZ_8M, top);
+	KUNIT_EXPECT_EQ(test, xe_ggtt_largest_hole(ggtt, SZ_4M, NULL),
+			top - SZ_8M - ALIGN(GGTT_TEST_START, SZ_4M));
+}
+
 static struct kunit_case ggtt_iov_test_cases[] = {
 	KUNIT_CASE(init_shared_pf),
 	KUNIT_CASE(init_partial_overlap),
@@ -316,6 +339,7 @@ static struct kunit_case ggtt_iov_test_cases[] = {
 	KUNIT_CASE(alloc_partial_overlap_shareable_full),
 	KUNIT_CASE(alloc_shareable_pool_unavailable),
 	KUNIT_CASE(alloc_shareable_pool_oversized),
+	KUNIT_CASE(alloc_shareable_aligned_addr),
 	{}
 };
 
-- 
2.34.1

