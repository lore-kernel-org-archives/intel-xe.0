Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5965D606A324
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+IKpgOt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20A6110E077;
	Mon,  7 Dec 2026 14:37:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB3CF10E077
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654273; x=1828190273;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UrynpIXIdogncL7fxGDzqGz6RzBb4YmOE/znqSSuuo8=;
 b=I+IKpgOt8dc7vIhHaZVctX5H1g093ATTaiH4piZwYp3I7O5wBxz0i3eN
 qia8kLezDTfW+Q8vLjFNToru+LzdNjfiE8zyF/iZrXTgc7dI4mFxVOfGb
 sqt+/J9Q6obpIpynmSY05oSOt2SZA7yXkOEFLxl2BJPcvR5p3dmg9FAGb
 cfNbjOXu76AuR6jjiELSYBEZDLu68hHu40L0z174DQdFOHRCc5mN7MPnz
 rOEWGT5DdsGCToqiBWqAXj6kksXB/L/WNnpkBHcf1b/kUsUtnT1DEWPE7
 YUaQdnNT4iwkAinmvnzRb2mCLhGbVLSc1/mXMBvPrHz/kTVQuBsvHhP3m Q==;
X-CSE-ConnectionGUID: iM1+1WvuRkeW4SaeZpcj/w==
X-CSE-MsgGUID: PVpsltQ3RXia7F42JtcxWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5588794"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5588794"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:48 -0800
X-CSE-ConnectionGUID: mJlHlxoWQW6tFPI5gpquQA==
X-CSE-MsgGUID: 7DX5t2cSQMa8TdakFPHl8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14727317"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:48 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:47 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.20) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rl/VmU8kYHXCO6vw7+QfaOENmv8k6faySLBHUkbv5ViCkxgpctf1HZTbCr4sdAFdnvNLYMEUWf8fkazpEo9HD2pyCnzYTmaR9+COsPG180djYIyLLbldeKF/6mJxZgeQ7X8/3OmtL2Y1mdBHx5E/oo0nRSJCx3tp5bdqptwaER1aFUW7QDs7zMvO/CWyCdqcN0z5MmUk/Hk6QvpML3HDbfk0GavCoJ2z0BGHkPhWxcNEEtCwuu9SBxGU9QSndNN6ZdOojZujpSUQmgtvhKogDg3afHBrX2LRG+3ZBCtVrwFgKHm4ndq7eNR2Y3HUrpePKp5gqjmKjFXCorkkLwW4sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UrynpIXIdogncL7fxGDzqGz6RzBb4YmOE/znqSSuuo8=;
 b=zEn9Wrq9V4u7irHAjewXRoNfN7qelFRU7hJlMhi5DRn99npVyy8mcKS/Fe6ChYlWgmnXRu6a/pMgkysB8dxf613KvZyD4PahxP2d3GrbIupa/1tfNTH8Hf87Qisun55J61tXlaDNIeDuka477/umHmBcuHMnopkC86CmQQIs3vwU++twqewM1WLmSUp+nSGG4ufqs0OnggMawvgetJXu4UXb5wZbfCLpo1p4m51kbkB61kol919DmDBDsZIhwiPDnAf+az3QxEpabC+hO5f5PGXLJIybs9Qzl+zlzv3cma6vNj2ckUgO1Wovw1w70nMSqvDfQ5DzG8x95ALhTB4hCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB8920.namprd11.prod.outlook.com (2603:10b6:208:578::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:39 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:39 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v5 8/8] drm/xe/kunit: Test VRAM pool allocation
Date: Mon,  7 Dec 2026 15:37:00 +0100
Message-Id: <20261207143700.833625-9-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR06CA0015.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB8920:EE_
X-MS-Office365-Filtering-Correlation-Id: 4775eb1f-1f55-4210-3900-08df546fa4ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261102130727099003|261026121527099003|261022115727099003|261022113327099003|261022075727099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: Fs12Poe2RTAv6md/6wMn+WD9JQi6hpcx0AAeYZkiVcbGD8O2lsuWrL1/QM8I0/p19kCCp/v3ktp9FEe/WqpHouhW9NVMWneZmFFx9ymQarsRkvaMk4JhE+zl3n8+xaoeBLq9Zeb3hAsR0YCf/6zphy9Wdw35A9R9HNdxH9JjKnV/0uUZVcQCxIy3FxzfIjuN76ebKfkZ+4JveJaggGVFJsvTI1yCA5kHreTs+qL0xMryCCxErnlFPS0Zb50vJ4tW//CCqysBFWUUB5vy7py3g0p33l0czZ/Aq2FzFwcJ7ioagFAdI2so4Y34ZKMikD4k1Ej7YEToUIQUq2NZ9flzO8b6wjHn3bSuxYFukewUnjYmPw5+rZI7k5jbPOWYN7vLSeR+94BiHAvtBtr6ZalnHC9ENPQlDOEgx8pcspj6ImHRC9YTyoYqC4CqXEBym0CVevprFT5KefL0g3VZymnSpCuuznO/mwsGg3tiaSGwDKLSa+eBs/oGAlIAHjsSJ6xH6IZotriYEJa0XzAlnewXaW/zNl3/pYWGxXga0wAFU+ZFiktWgqUxpHRpf7jgqsA3HdcDM5dFCRFYezzHjXMtxP80sEqH+BF9HnXJyz4gR0UK7tOFrLMXTRdI0wXtLJ9CNIF5oY2EYey4mxrVUQ3XnswuDFIM+t06lZSfCInB/DM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261102130727099003)(261026121527099003)(261022115727099003)(261022113327099003)(261022075727099003)(261009223027099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YytQdkdlNGtMMmVqUmxLU216LzB1RDM0bmFjanE0NG9IOUVla05TT3ZpMkw5?=
 =?utf-8?B?TmxXTmI1UVlSSDNHQ0h0eG5kM2h1MU9jTTJXQ2FoUVhHcG9Rdkw3d1RKUHRt?=
 =?utf-8?B?ZEFNcVBIQmYzZHFKMFM5K3RkcS9jVXZPUWdOVG43RDRvenJ5TVY0d2FZNnNq?=
 =?utf-8?B?U3NvcVpuL1d2UzhnTkR0ZHhJL05leWxaUWxwS2hRZGQ4SERCc2E3Y3ZucTJP?=
 =?utf-8?B?dFA4Qlh1d1dhWnc4ZHoyVlR6S1RESmJEalNXOHdVdWlCRkMrdVFjTzlXNHhv?=
 =?utf-8?B?ZGROcTlPRGhtcm41UE83ZXhLMTNCZmFZS2ttSFlZNW1nQit5N29GTStRL3hr?=
 =?utf-8?B?NkVybFZudU1HN25NMlMyS3c5SFQvNlluTEZtMm1MMGxsdlFMUTJYMmJteldE?=
 =?utf-8?B?Q2VNL2laTCs0V1UxYUJSNTd2eWxJc3A4MVRQaWhya2QxMGMyVWpURXNROUpv?=
 =?utf-8?B?bEVOcDlPZWhxZUVBbGZ4dmVtS3BRZWdsbjB3cTZqanN5eFF1anZEVi94VmVi?=
 =?utf-8?B?aDV2TFcveStndm9sTVZyd1dtV1dhTWxhSGRCZHZnQU5NdlBEQVptV01tNkh5?=
 =?utf-8?B?bHFHSkk1QmJIQXVwSTg5UURPbHlaMEsxeFRDMTN3aysydFBKNXZBQjh0S2RB?=
 =?utf-8?B?Z3pYM3VpZklzbXBDdTlvUlk3NU9zQWhQWXBiaTJXU2RMTDlocFE3M0xjQXRv?=
 =?utf-8?B?cmhxbXkwY1dWcTY2VGlRYVoxVXhMdzA3b3hEK0pRUDVlSTg4LzRKeXhKSDhz?=
 =?utf-8?B?R3JONXBmWUV6WURldFZFd2dmVWhQSEl3Y3lFOU1WSUdSRVhQUHkzTWdON20z?=
 =?utf-8?B?R25wMTlpQ1hPQkxxVnVCV1hKamgwVjMyUHozOElXY1BGOXQ3eE10bk4zR3lo?=
 =?utf-8?B?bWRnSE1aa01hcW8vUWhGWDNtcVo2d0tZYXNZZVpoY2V4QmpqYkZBWDNlUERv?=
 =?utf-8?B?b1J1aGlqWS9RMTRDS1NGeG1qUlhKTGdidm5BNU4vb0tqcXpDL01va08xemtC?=
 =?utf-8?B?S0xqM2lXei9jZDVPd3Iwc1dBbkdSN2ZMZG1CNUdvRCszVVlvSSszd0w0WmVz?=
 =?utf-8?B?WnhTRU9Wa2FqK01TOHY5cUF5NDlqYVkxNXJ5amY2a0hvUTVBamt0cGh5S2VZ?=
 =?utf-8?B?b0t3aTVQVFdxUU5SVlZycDU5dE14bVFNbXFVdlVML3VUUHdmT3gwTDA0V3I0?=
 =?utf-8?B?MzVESU56MmNiUExMRnlNUFNaTy9NWE1FQUFQV3krbWRXbkV3RGF0YXMzK3ow?=
 =?utf-8?B?TDNYZllvanIyU0FPTkhXZzJrYUp3SHNXWkx6eHpuTnBwaDJmWkhBdTdmTlF0?=
 =?utf-8?B?VCtYYlE5WTRrdEF0ZjgwNHRpMnZMMVhvMXZFNUpkY1ByWExKb2krWHFQaGpm?=
 =?utf-8?B?eHk1eWx1azN2TjBYOURZeFM3YzBlKy9ldE5ibUlYRjNja2pLVjRBTDlOZkV3?=
 =?utf-8?B?cDh2Z2FnYnlYdnJ6ZEQxQlBPaDZieXFYNjk2Q2FDT3dNM3MrRkN0Um9Bajhv?=
 =?utf-8?B?d3UxY2xvYW5EK2VudEZLTnFZMyt3WXlzZS9JeGlaUS9wRHIzQjhFd0dxRUNt?=
 =?utf-8?B?ZE9JYWNHZVF1NFFOV3FBT204NmI4WlJwWUFaT1p2NU5OSjVTVGVrTmlMajA3?=
 =?utf-8?B?cy9kSzB2czRmUlB3OHZoUnI5VDA3U2lSZ2lKMzhFUDRPa2NRUXRTWGpZWE9v?=
 =?utf-8?B?MUJ4VjFIYnVZemFoLzhXZGNzL3A5aHJXWGxNTmZ1WlZqNTBCK3BXOElUUm5w?=
 =?utf-8?B?VzlKb0hXditYQ3o0eG0rT21XOE5KbXR3c2tnWHlyOUxIb3YxZkxuVVllanN5?=
 =?utf-8?B?VzV3ZmtodjRtTUpPQzg1TlVmSXpFSXlHbWVOZ3VkVTBWUTEyVHNNYzdSTm02?=
 =?utf-8?B?VlJkNUlqN2g1QWZsL3BpaUE0VFRwbmRuRjhZMWFqOVlUUkU1TGZseTd2Ly9O?=
 =?utf-8?B?SG40RlB0b1AvM3QvTVQ4NlNDWWpXc09WMnZ2eFBaOFRLWkwvOU1ZTG9FLzRr?=
 =?utf-8?B?VUN5UUpVbDluNGFkWkhld2RpY1hoWGtNbm9nalQzZFpTdFFCSDBadStob1Ur?=
 =?utf-8?B?RHlnUnU0L3JkK2JuYlhjU0ZHaGJadm4ra01DMkVRcDJ2U2FXNXBSQkJpeTRi?=
 =?utf-8?B?bHZYQ1pFVlQweTVCUGRpbG04ZXdZU01xYnVYUXJsY1B5SGdUbTNsZTB1RVpt?=
 =?utf-8?B?VFQ1MzJ4alBzUWlQdnlYQ1luMkJOejRScHBNYmduTDVUMFd3Z1ZiMVhBSitD?=
 =?utf-8?B?eXNxYVFURFlhTHVWd3hCak9mUWpXQmMvOEpDeDFaS0FVNFBHV09DMW80cmIr?=
 =?utf-8?B?UXNOLzkxNGVuWDNDL2tBWG5rTHRycWRudXk2T1pyRUdkMDA1WVJUV1RFRmVw?=
 =?utf-8?Q?NiJyZoziljqKjAs0=3D?=
X-Exchange-RoutingPolicyChecked: UGiTnFHmzTGfZMWPIBmgIpijoFBFGIT1xlkanN37ecYarec58LfWvVLqpPpaJ+yVSFfHSRLFC42WtAv5M1WKx9Tag2iu6B/5sxyTXn1waGhM1SluidYi+Y1/th6r0/7br2i2H80TcxzsiTAO2qfPQ8BT7bL2GGSDTNhCQC4Ik4Py+QzKfvyRywf23hO+/HugEL0/67yDkJivXrRYNNNs/QuWFgYbaoEmoN/8glKqJ+4QNLtOAYN87Mkh5EXzL5lSBLZGBc4TXCgdRWDUQ2vzfqgcNn+iF0JpCRjIiyugg1SVsIe/ENIJjikeiR2aTxIbdpKSpvGOSEKeoU+QnUpzEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4775eb1f-1f55-4210-3900-08df546fa4ed
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:39.6771 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uLH/ROU0DF7veijbbXUXT2+Gr1H6hTJV3GLfzYfH8Vf2I9HSVJc+8nQ5SAZa44tzhkcAFiwT5LCnD/ANE7PITw9KlOuEbEPglQaC6PmgGgo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8920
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add KUnit coverage for the VRAM pools of a tile: the default general
pool and the kernel pool aliasing it, carving out dedicated pools up to
XE_TTM_VRAM_MGR_MAX_ZONES, also on small BAR, rejecting invalid pools,
and fpfn/lpfn clamping in xe_vram_pool_place().

v2:
 - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
   that the suite is not built into xe.ko when the KUnit tests are
   modular (Sashiko).
v5:
 - Follow the move of the zone layout to the VRAM manager, finding the
   zone of an address is now tested with the manager (Matthew Auld).
 - Rename the test file to tests/xe_vram_kunit.c.
 - Test carving pools on a small BAR and the rejection of invalid pool
   purposes.
 - Keep the fake device data static and include the test headers with
   the tests/ prefix.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_vram_kunit.c | 201 +++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vram.c             |   4 +
 2 files changed, 205 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_vram_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_vram_kunit.c b/drivers/gpu/drm/xe/tests/xe_vram_kunit.c
new file mode 100644
index 0000000000000..d808d628e8d4f
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_vram_kunit.c
@@ -0,0 +1,201 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "tests/xe_kunit_helpers.h"
+#include "tests/xe_pci_test.h"
+
+static int xe_vram_test_init(struct kunit *test)
+{
+	/* test->priv is restored to this pointer when the test ends */
+	static struct xe_pci_fake_data fake = {
+		.platform = XE_BATTLEMAGE,
+		.graphics_verx100 = 2001,
+	};
+
+	test->priv = &fake;
+	xe_kunit_helper_xe_device_test_init(test);
+
+	return 0;
+}
+
+static struct xe_vram_pool *tile_pool(struct kunit *test, struct xe_device *xe)
+{
+	struct xe_vram_region *vram = xe_vram_region_alloc_tile(xe, 0);
+	struct xe_vram_pool *pool;
+
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	vram->usable_size = SZ_64M;
+	vram->io_size = SZ_64M;
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, SZ_64M);
+	pool = xe_vram_region_alloc_general_pool(vram);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+
+	return pool;
+}
+
+static void general_pool(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+
+	KUNIT_EXPECT_EQ(test, general->purpose, XE_VRAM_POOL_GENERAL);
+	KUNIT_EXPECT_PTR_EQ(test, general->zone, &general->region->ttm.zones[0]);
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(general), (resource_size_t)SZ_64M);
+}
+
+static void kernel_pool_defaults_to_general(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_tile *tile = &xe->tiles[0];
+
+	tile->mem.vram = general;
+	tile->mem.kernel_vram = NULL;
+
+	KUNIT_ASSERT_EQ(test, xe_vram_tile_alloc_kernel(tile), 0);
+	KUNIT_EXPECT_PTR_EQ(test, tile->mem.kernel_vram, tile->mem.vram);
+}
+
+static void pool_create(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *kernel;
+
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, 0));
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_1M));
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_64M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+
+	kernel = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, kernel);
+	KUNIT_EXPECT_EQ(test, kernel->purpose, XE_VRAM_POOL_KERNEL);
+	KUNIT_EXPECT_PTR_EQ(test, kernel->zone, &vram->ttm.zones[1]);
+	KUNIT_EXPECT_EQ(test, kernel->zone->offset, 0ull);
+	KUNIT_EXPECT_EQ(test, kernel->zone->size, (u64)SZ_8M);
+
+	/* The general pool keeps zone 0, which now starts above the new zone */
+	KUNIT_EXPECT_PTR_EQ(test, general->zone, &vram->ttm.zones[0]);
+	KUNIT_EXPECT_EQ(test, general->zone->offset, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, general->zone->size, (u64)(SZ_64M - SZ_8M));
+
+	/* Both pools use the same region, manager and placement */
+	KUNIT_EXPECT_PTR_EQ(test, kernel->region, vram);
+	KUNIT_EXPECT_PTR_EQ(test, general->region, vram);
+	KUNIT_EXPECT_EQ(test, vram->placement, (u32)XE_PL_VRAM0);
+
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(kernel), (resource_size_t)SZ_8M);
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(general),
+			(resource_size_t)(SZ_64M - SZ_8M));
+}
+
+static void pool_create_invalid(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+
+	/* The general pool always exists */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_GENERAL, SZ_8M));
+	/* Unknown purpose */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, (enum xe_vram_pool_purpose)2,
+						    SZ_8M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+}
+
+static void pool_create_small_bar(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *pool;
+
+	vram->io_size = SZ_16M;
+
+	/* A new pool has to leave CPU visible VRAM to the general pool */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_16M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+
+	pool = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+	KUNIT_EXPECT_EQ(test, pool->zone->offset, 0ull);
+	KUNIT_EXPECT_EQ(test, general->zone->offset, (u64)SZ_8M);
+}
+
+static void pool_limit(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	unsigned int i;
+
+	for (i = 1; i < XE_TTM_VRAM_MGR_MAX_ZONES; i++)
+		KUNIT_ASSERT_NOT_NULL(test,
+				      xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_2M));
+
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, XE_TTM_VRAM_MGR_MAX_ZONES);
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_2M));
+}
+
+static void pool_place(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *kernel;
+	struct ttm_place place = {};
+
+	/* A pool spanning the whole region only sets the memory type */
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.mem_type, (u32)XE_PL_VRAM0);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, 0u);
+
+	kernel = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, kernel);
+
+	place = (struct ttm_place) {};
+	xe_vram_pool_place(kernel, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_8M >> PAGE_SHIFT);
+
+	place = (struct ttm_place) {};
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, SZ_8M >> PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_64M >> PAGE_SHIFT);
+
+	/* A range set by the caller, e.g. the CPU visible one, is clamped, never widened */
+	place = (struct ttm_place) { .lpfn = SZ_4M >> PAGE_SHIFT };
+	xe_vram_pool_place(kernel, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_4M >> PAGE_SHIFT);
+
+	place = (struct ttm_place) { .lpfn = SZ_32M >> PAGE_SHIFT };
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, SZ_8M >> PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_32M >> PAGE_SHIFT);
+}
+
+static struct kunit_case xe_vram_tests[] = {
+	KUNIT_CASE(general_pool),
+	KUNIT_CASE(kernel_pool_defaults_to_general),
+	KUNIT_CASE(pool_create),
+	KUNIT_CASE(pool_create_invalid),
+	KUNIT_CASE(pool_create_small_bar),
+	KUNIT_CASE(pool_limit),
+	KUNIT_CASE(pool_place),
+	{}
+};
+
+static struct kunit_suite xe_vram_test_suite = {
+	.name = "xe_vram",
+	.test_cases = xe_vram_tests,
+	.init = xe_vram_test_init,
+};
+
+kunit_test_suite(xe_vram_test_suite);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 79e6dfc6b884c..8fef4b4ec196f 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -657,6 +657,10 @@ resource_size_t xe_vram_region_actual_physical_size(const struct xe_vram_region
 }
 EXPORT_SYMBOL_IF_KUNIT(xe_vram_region_actual_physical_size);
 
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_vram_kunit.c"
+#endif
+
 #if IS_ENABLED(CONFIG_DRM_XE_DEBUG_MEM)
 static void memtest_bo_cleanup(void *arg)
 {
-- 
2.34.1

