Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1C3606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fYu8dGls
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C7A310FABD;
	Tue,  1 Dec 2026 16:23:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1634710FA97
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142185; x=1827678185;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=OHWlDVbVOuxuMo9IB1qE964zMBlfYb1TIZ81TFP6QcM=;
 b=fYu8dGlseKC0Or0BcmA3oFDCOLFOW74aQTUkzuDpKem6LJ9T3r55144X
 00IIeys3wURl0Y1lR2Iz7saJMfrYxw7OwxeRjfZRrhzDQS1GUk0tH0jr0
 ZsJs8qzRJWa0x5KiePYhSWuYGrDjWf8ynKCqis8cHpRN05JwNbuQvm210
 BW+y1PmLs6LDEsoohMvSdJLNPbgYeaswXjbdfCWcPycZ1VZ7QIiNcEfrJ
 8o17Rt11eNYavnCXkrDoy3OnGLD7fI5Lww4hx8bcYbCDJiKWQSCmK9s88
 THt4XVT7ZaRJYyFmWuK1KDXwcUYBnzGgBe04YBqe6YikCojHiqqoEhJiG w==;
X-CSE-ConnectionGUID: QWH2+fnHS26a+FEldqUdLw==
X-CSE-MsgGUID: abT4Iv0zT7yEBmfRK68eTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4912922"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4912922"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:43 -0800
X-CSE-ConnectionGUID: stXGo8K3Rq2qK8uE9/dR8A==
X-CSE-MsgGUID: wVoeT5PTTBedD4S0LnTQdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13769851"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:22:42 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dp7Sk1+OokENntitG9CaiNENu1bxP1Fjp9IXeKr9ooTTguozmtAM8Trg55v0Lf0GkGdocqkxBim6QHsVq7os4J+PxiAka9R4ulEyrjQRPFB8pJOAETdExIjYklw2hzLd2ghI3HTJUTtwiAqUmzJw+2kiMl/R5eai8FYrjvJ8e2B60u7OXPFpw3SLn2y1yVNF9xsHbOPO1CWdqGg6H9nckCUGpnNdrfDa3SawJKAERtR7dttE2Cb1U7VK3bukpRn/OenUHdyNK3rk/CyLXOd/c9mKZaCEgnWOeVKuo7OJ8aYmLfaxmLvwCHOdZDgEVypQoj6JqXSm/+YTzzi7uf31tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OHWlDVbVOuxuMo9IB1qE964zMBlfYb1TIZ81TFP6QcM=;
 b=lslZae1YziMETglA2neHQtkuARe9xszNszqjeorkv1xWT3dNcuWtbH3XCaIriwRtAvaf6eUNRXI4IuTflwNSJnHnhnwIQLmPM4CXywEgi/zW/saT1yAYhk+JNiFwZyyCkHQF49grGKiURoxQz5MijB0999Hm1s36LT93U/t1SHoT0O5dGQmsUON+hhPDdlpGU702M2TQJU7ojgNFL9nSET+FETq9GiHvyTBCYXtQGp5N/mjUEoBtX1SBUWvkUxkheA6eayNx2qMPKp/c9o8P5DiySxAW5LRLfANEl5PS5jS2NLDO/k5B8uwTYe0vyLRkYSlXMoHmBiXSAcXkJTcxtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPF56FDAD370.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 16:22:38 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:22:38 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 3/4] drm/xe/pf: Allow to configure preemption timeout for
 range of VFs
Date: Tue,  1 Dec 2026 17:22:18 +0100
Message-Id: <20261201162219.22723-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201162219.22723-1-piotr.piorkowski@intel.com>
References: <20261201162219.22723-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2P291CA0045.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPF56FDAD370:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f1981bf-024e-4d38-edab-08df4fc750fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: DydKZUbeoCroX6AmfwZdi3/HXXDM+IUBNIr8DivWYbkcaKuK4LzfcgpKLBrLQMdK4xCk+Z8vza2o42zjukn2Q2biR4jf6JKNZEOj/DQW90EOcfbmftRQBFMnnSlKZvlTTPi2+wpDfveF9Xd9kZBtESwW0ruBCriGDBYhwEmBQoONRFeSo0um3AxZUlp4df8PvtbFoFYCoR8mNl29/JgrVNJO9h5dXkQzc1E+JLqh7rGFzMozM9Z11USLra8OmwnWCCN/CyFCE2lo2MdDH5mmzsgGXuiIfrCLxGCQ2sCQCq9+N/UnFH8ksb92cCwVHu1+HXiPbA/G0gN6Dbeez9LFbrsY8GOiyAqsY+8PP5mnnVs+2BYkrNIhI9Zl7DtAnS22WuI/YgctJri/EurhBh35jyKg4RBsni7+x1KmEfljKJnb1xgStw7MJXTwImAvcY+qGNoiWkmUbLnCSaHMpme+1DuqTyFBxTUZtMknci3aZmf0Ms1sCF/blaAJtMpAzjPi+Mih19qK6H1Hk8Crgf9u42nW+7DrfN1Wdr2mtkHP+MNoUK7v+iIlpIPsjqrYne8j1wUqlSYG+Kjjd7SuJRCCP0yJ1qaBlO8PLTryuAwIb35Q52f2rvs8GL1/jhr8J0CdjzCM2U51BzhchfmSUIRM+qCA4jn/+6s4TH25UZOmB8s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkJUdHVHYU5vR0dZMmRZM1QvN2J5eExBTktTT2hjRzZtYzJEcFpaUFVvWmtj?=
 =?utf-8?B?Y2tRU2d0Z2Y5a0o4Vm8yWlpUOG5OTlVLZzNuaFg0eHRrOUVqdmhWb3l2SmJW?=
 =?utf-8?B?MzZ4RXc4UkQzZ2tQbVNUeXZlZVZ5UlI1NmVBUlErcFJPbm9NKzlnYXpvamdD?=
 =?utf-8?B?YmFaOHJXUklSRWxPT3dKOU5sOElHRXNIdW9kSmhLdjdqSWc5RDRiejRqS1BG?=
 =?utf-8?B?QnNWNVp6eG51Yjd2WHBOaVNlQW5Uc2hBcUtBeEJ0QkVNMEtjVDFmZWI4NTQz?=
 =?utf-8?B?RVkxeWNadVFlYzQ0VW9MSExZY3J0RTI1TUQ0ZjJvSElNWklhUi9iaEFaRGIw?=
 =?utf-8?B?VG1ZWklWQ1Z2TWh5VCtnZGpROUZweWMra29qUEgzV0ZjWk1QQVFja0k1WDhH?=
 =?utf-8?B?bFlNSDhiMUFlcEJqY29TRmZtRXMzRXhkOXlrbnNqSWt1UHE2MVFwT2N6N01E?=
 =?utf-8?B?SUUyUE5neU8zNHpJV1BFNjNPZWNBV0Z2QnhoQlB5MVZvQ1FjS1liUWJWTHRs?=
 =?utf-8?B?ZTdiRUducmxvSTAvVXNpc05Xck1na0JzT3NUR1pTRUpmK2pZQkZkN1BuNXd3?=
 =?utf-8?B?bnFSSzhxV2dSVGNrd3Blc2pxWXBxSUVBMzhHa1NFZVB1cFo4MWtQM2VWeE03?=
 =?utf-8?B?ZGg4a1QvaTBtTmNNU3Y1K0xHZThEbGRaaWFJNGZRQ2Z1V2RiU0dGZ3BmbFpO?=
 =?utf-8?B?NTVYVmJrbVZ3c0hyb2xyaVdiUjU4TUk5UHc2NTNNRktYeFJZakR3K2taUWY4?=
 =?utf-8?B?VjhTZWNVaFdDYzMyQzhFL1IxNzBlSVhKN3gyWXQwVk1tbldBSWhia21UY0J0?=
 =?utf-8?B?WFFUZGwvcFhlbnJxNXJYK2J5NnFSVjkzOTZ3clkwd3BNUzRRanBRUnZuQndh?=
 =?utf-8?B?bG9nN2d6ZUlyU3dDcndFaW5md3NNSFRmbGhudFhCOUN4ODdtdUNuRkVBRi9q?=
 =?utf-8?B?MFA3R3o4VWJIL0duMVNmbmRGeHlwV0h5bmxJSW5qZ3RkbHN5UU0wZVRlWmVV?=
 =?utf-8?B?ems1aHViUTJZY3VYSFYrNklWNmN1WkhMOWlmYVFqK2RpTW43dmFjK05XVkda?=
 =?utf-8?B?a1NKRElGRG16VlpmMktZK1cyWlJwV2syOWF1TE9ONkEvSHZVNU8yQmptaFUw?=
 =?utf-8?B?MmxNemNtbHl1MENXNTNJUm5VSXcxYll3bzNMd2RtYTFpTmF6ZnU0MlZ0OFU2?=
 =?utf-8?B?Q3c0dlFjbHFkOC84aWxvUEEvQ0JyTHJTYldoYUJncWEvdkVvZk9SdXRJOUk0?=
 =?utf-8?B?NC9rYW5vU0VrVHNhRk5xTlVsa0FkZE5rZkFZYlFodWoyN3VHb2Y4cGJQWkFp?=
 =?utf-8?B?V0dnTW5QVmFHU1kvdnBJdUxhU0ZrUzhhdDJDRmJoQnZyN2tFT3UxalFJVC8r?=
 =?utf-8?B?Z0NiMlVEeVArYUEyNDkycTU5dlZWSC9jaXBIMUV4QlVNWTE1a2JWUTlqbXVD?=
 =?utf-8?B?QmZkZ0ZDb252RlMvZjJ2blZNaVJnTmdjNzZhTG9PTityQ1FLVlRtMThUN25j?=
 =?utf-8?B?VWVnZWxKOXZYQnMyb0p5TmkxbWtScExtd2JXRXVEYzFJSG9uWHdNemZkRW9B?=
 =?utf-8?B?akNSR3AydVVJaHozeUFocGVEVERCV0NrVVRlbEN3cTkwVXNNSDd1N0h0ckhh?=
 =?utf-8?B?OEswNlVsY05YWUEvQmdLOEpjTGg4eSs4cFBRdStrekJZSUdGSzZZN3Z3UUR0?=
 =?utf-8?B?d045TWI2SEJIQy9qRDRLUkhLMzBhcWdkQVcrbG1NUGlVVGdkSHJNbDBTaDBV?=
 =?utf-8?B?eUFqWFFwUjB5N1JwSDk0djNiM00rSTlkUU05YkhBc2tpV0E4cWRRTUl6czYw?=
 =?utf-8?B?NEVNWVpxVHI4Ry9KTWVzeWdac0pCbkRBRGdLVGl1NGUwNkQ4bGJHcHdoQlpE?=
 =?utf-8?B?YVhDWm93L25yMVFNQy9LUVorYWRpb3B5dy9hKzQzTEZ5VnZqOExKSnl4REJI?=
 =?utf-8?B?VDRyUFpqZHgrODNFakpOdVZHTmFNWWd1UElwMUdUSzE5cmttYVBVVDhZL09a?=
 =?utf-8?B?TitLV2tnRTVYcEdLWC93Nlc3K3VNMEsvbnYwRjlGNzBlMG1jUEx1bXBjaHFK?=
 =?utf-8?B?SXppRFNIM0ZJVGU0K05nbFhnekNCMWxXNnpmYUIyeGpvZkxwSlNqQUhZSkkv?=
 =?utf-8?B?RXR1QzhmMS9lN2U3a3FKMzFmTmVUNWg4d2RTcnlRTzlqN0lRR3lkTm50TG11?=
 =?utf-8?B?LzBFaDhvR0owU3plei84SlVQbHFOV2h1YnhlRlBjODhSNDlkbUxMUjhmODlo?=
 =?utf-8?B?bERoRkxzU1pjeEZwRWRKU08rd1Ayb2x5ZTlubkFFT2c2R2prTVVrVjZHb0RP?=
 =?utf-8?B?QlY5ZFlzYVBIRWpEMFQvMlRLNzl3QXJha0pFVzJpVnhmeWVUeDAzNjdWVVBz?=
 =?utf-8?Q?NDwmeYBzn9Drai90=3D?=
X-Exchange-RoutingPolicyChecked: Z+qsvYSqcLmJZO3IgAMuRrit93xntR6ISU35WTHyO3VJopncsNqd4iKWK32xvw11xF240/86qlqSTMHG8HhUibqIIgYM14KlWbwlPHTu2tJi8KZOCekODbFJSMTlxcsAIAwQ8HiUm2pzvs94mRA18rlGbFg4GoqpMZk4GWVNQVKg9x6i4ktIsDDWjjJsdpSVKcpHBuiMD3btGDatkd8YcLSrN42Xw546jIezXd0h0dsLC9/hTH7jZHUytJ8EmOF6bDCjilb01BXGtpATfMl3UA8p9AGXeBJcPwk/TFa/j2Ff14Mx6PkB4LC84jJZbq6mOXO+9FH9r8HlgRqxldPEtQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f1981bf-024e-4d38-edab-08df4fc750fe
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:22:38.7067 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CzyST5ycKf47/wRyGWjkXtNFiuieM3ipxPkz33SoX+EFg0oahTINCJZXX770fbi9OTn2tB9dKBetIUqgPmqyU5VsIV64FIbOitqMFy2QoZ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF56FDAD370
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

We already have a helper to configure preemption timeout for the PF
and all VFs at once. Add a variant that configures only the given
range of VFs, as we will need it to provision VFs using the VGPU
profile, where only VFs defined by the profile shall be provisioned.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 23 ++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |  3 +++
 2 files changed, 26 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index d84b5279d7ea2..74e1f91a40bee 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -2537,6 +2537,29 @@ int xe_gt_sriov_pf_config_bulk_set_preempt_timeout_locked(struct xe_gt *gt, u32
 	return pf_bulk_set_preempt_timeout(gt, preempt_timeout, PFID, 1 + totalvfs);
 }
 
+/**
+ * xe_gt_sriov_pf_config_bulk_set_vfs_preempt_timeout_locked() - Configure PT for many VFs.
+ * @gt: the &xe_gt to configure
+ * @vfid: starting VF identifier (can't be 0)
+ * @num_vfs: number of VFs to provision
+ * @preempt_timeout: requested preemption timeout in microseconds (0 is infinity)
+ *
+ * This function can only be called on PF with the master mutex held.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_bulk_set_vfs_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid,
+							      unsigned int num_vfs,
+							      u32 preempt_timeout)
+{
+	xe_gt_assert(gt, vfid);
+
+	if (!num_vfs)
+		return 0;
+
+	return pf_bulk_set_preempt_timeout(gt, preempt_timeout, vfid, num_vfs);
+}
+
 static int pf_provision_groups_preempt_timeouts(struct xe_gt *gt, unsigned int vfid,
 						const u32 *preempt_timeouts, u32 count)
 {
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 3927b5f4d46c4..1e9d8c65531bb 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -74,6 +74,9 @@ u32 xe_gt_sriov_pf_config_get_preempt_timeout_locked(struct xe_gt *gt, unsigned
 int xe_gt_sriov_pf_config_set_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid,
 						     u32 preempt_timeout);
 int xe_gt_sriov_pf_config_bulk_set_preempt_timeout_locked(struct xe_gt *gt, u32 preempt_timeout);
+int xe_gt_sriov_pf_config_bulk_set_vfs_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid,
+							      unsigned int num_vfs,
+							      u32 preempt_timeout);
 
 void xe_gt_sriov_pf_config_get_groups_preempt_timeouts(struct xe_gt *gt, unsigned int vfid,
 						       u32 *preempt_timeout, u32 max_count);
-- 
2.34.1

