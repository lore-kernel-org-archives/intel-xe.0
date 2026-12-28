Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6E8606A68E
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vi+jr48b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1952C10EE77;
	Mon, 28 Dec 2026 13:14:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC08110E54B
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463671; x=1829999671;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=JWBMdPgRQQKVaMprcaqg9MabAS6gd7EIIvut/eyJJiM=;
 b=Vi+jr48bdd+w5ub/UvSXhKwyc/nIpRW5RGWPZyZBsKFfNgHyxZ1EVJYT
 MfuvhuPB165wdGWrtzH9Ijucyqk2azr9rAww6pCLMv09cjAwlKsnsJ8wY
 6A3cwppHyoqdknHX7Ajgb0i2cSi0i1hiAI/xNcQB7/lqA5geJJhpBK8ws
 eKg58DxOXOatxMnTbgkCrNzCQQwyNuxr1IJUA+2JzVBMAgl+l+qQ0uVvG
 TJdBRsphtUPCBc5vRtHosWh8kVxaIT5De/vqtz5Lj9I4NLDEcol1h5lPJ
 9erKwc0kN5dlplxquoUQFbJ5F2g+GRqP7KjRo2eUCSev/LSeuUk8x6Zx6 w==;
X-CSE-ConnectionGUID: iuzg/HnBQrq6NV31UgEwVw==
X-CSE-MsgGUID: 6yTUpCccQmmj6RBbkSVo2g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7367632"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7367632"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:31 -0800
X-CSE-ConnectionGUID: QkUs+vj/QsGS3FKd0+093g==
X-CSE-MsgGUID: ZRZLcsWFTqmBxF99WraeIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="11808110"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:30 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.40) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l3VWrZS2yqLEcM4wXUXtCZ0BTeG9egATy+4CGb6gqvbS9de2tyVZrP0O0vngPMSFUx4yboKbm3DKUqCaays/JaowyW9CuZaYfsn65ZLGw7SUQIvWIvCfD2psGKRws2229Nxom1FPk46rZtWNHRwpfGLr/yBxknHXnmmfRWosSmUhfwGmjxv5NmLrF5AZhOqsYLpXEbhDJOcV4GuQOtUPGHSOpp2q7JU4jXdvytqQAp/7R98+WQ5FDhx0L3/7d3j3HpJkzihfJYRLtqLDwUg3U4+CW5GcbbwCkgaMXY1lpKhNSonp4O+JvCbo04GsjReFcDyLNOMqZeCVUoxoJxoIBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JWBMdPgRQQKVaMprcaqg9MabAS6gd7EIIvut/eyJJiM=;
 b=eRh71pMhZLDGx2CU+861pp21EYhrrXURJoKz4pYbNpy8wjy0ebWLOrJ7JXGVcCvqgkD5jpYKI/kEBjr/q8rNOMvi6lc0CbSDFrDJunxtGNYR/UjQzDdAGGQlMxaIQzZnHxG2numaWo2F6dA2JIzBi9MkAGIW4enUzvRRT63Yc/YuaTOt01MSZ37qMrEEc1UsD7b34jTg5VTEYw1+LbJp3huODosfve7wgwaJd85cZzln2Z29HrEvWtzXDBy8RDzfYPXV74d+2Ra6XJLMNMBrTsp9R++1OszOuz6q5NRmHWR1a5rR84+fXOr5aIouy18m+MxTrJ5JIGz1iE75evqeHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:29 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:29 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v7 1/8] drm/xe/ttm: Treat zero lpfn as unbounded in
 intersects/compatible
Date: Mon, 28 Dec 2026 14:14:11 +0100
Message-Id: <20261228131418.1910719-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0397.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:189::6) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 50e8a72b-a202-4c2b-4762-08df64e480ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: K8PvRuUL4WCr/l57qgMGFFFgpTJvgYk7oZblwgmB6xMRZ4WJmrAD8GDvryn8l9LFfgv9/A4ie+gHaMegTVlSLlf/CFB0CB+k5TPkAjaIQuKsryfewzAxQszQFkvloGHEYnfSUVF2/cBkT6oibMoU9gaCfmrbqryR594iv+H2UtPi00lo2m5rOIJCGUluS5BZtPqXi4J1BNz/UTf5T5Ms9aCugSVgo97OsBjoZYVzP3BmwRjDjS5/xZ+YxRYHzQ6MvPzrGIjqpne1jDjHJZwh+8+MRY33lJpgW9TTc/930Wyzl/ql54vRkG3Z3lUpU3hsaBMdTT/6XCxIjOKcbepk2sH4Li5nr+QpWRp4TzVqY4j6/CGDb21ioifgiv717PsM7+O8ZbZ61rhbIHkRKUbRQeFll1Q85nJvaeuxdUE4ssM4s8X/+quC24upVXYsFBJe/QItvwMfxDSZd3aC6liW5XE70sb+o21ardagIQSpLWGsE6zUDs9+TpytTdDkopeQnBK3ugNXnfudNyEecuD+MRyutPfXinr+V1bB3jHUBc44DRXUyklI8vA5lFdualUrA0hH0H87a51SPBEx46KSMOFl81YbRpNbvxrhjPgwP5wo8zFZddcOuISiCRclTc9k651WFPVZR2F9Ifz+hW79rI+RfF0VHKM8eu91h7SbhPE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cHRxcEU3OWFUeWgyOWtpazhkQ0JKb0ozYWNiYXl3VHUxcSszWlBkR0w5SkY4?=
 =?utf-8?B?c2hiNEhnb1dmZW40MHpRRlViandVamJyTS9WNGpqSlRtb0YyYUpPejEzcHgx?=
 =?utf-8?B?MXZibTRzbldJcGFCU24vYlpvdWdkSldZVEc4R1I0OTFKbHpKUVlXaHJ4cXlZ?=
 =?utf-8?B?R1NHRWZ6QytKRVZzN2Z1TVlCOVlHTS8zcjNmM1gxc1Z6WEZXaktIZWxKWjkv?=
 =?utf-8?B?U2VjVlF6aWJMYmpyWG9wWUpITUNXSlZITS9US3hZY1U3M3dPTGxIVitJYTBh?=
 =?utf-8?B?WmhDS2pKd3psbEwzRW9PV3pwaDlGRmtnTnBZaVVXb3hzeUdobUt3aTRRa2F2?=
 =?utf-8?B?R3hPS2RrbEttSkxTTE0xakovRnJGc2tFMGY4aGFKMGNVNTNLZkJZc0xHZXhE?=
 =?utf-8?B?aWxpcDZtVEYxNjRHckNwL25QTlVoclNvMDQyN0dSSlVDYlNDT2RBeWtrcG9U?=
 =?utf-8?B?OFZYeDdpSm5JY2R2UlVCeVUyNzIvNnFOd3EzUzZmQk8zdGh2dWh5OG9idkNz?=
 =?utf-8?B?amliMFBWYzhYNnMrU3FFbzJmWGs5cVV4bEtWTnpsTUpRVlh5OHNROE9YSk1T?=
 =?utf-8?B?Z0xnNGlWTjRSZEcxTXlhT1RjN2FDYTJOVGhOMzg4dGk1L1lOTVM3RE9MRmJh?=
 =?utf-8?B?NGVhU2RrZ2p4TmViY0hGVHk3VmMxV2JYRTI3YzFVRjZjNENadEV6SExXdGIr?=
 =?utf-8?B?TWk1eFVlOWpzVDVJeEdTQ1ExMG83NDkwV2l5dTRkay9UN1BmZjB4NnYvSjJT?=
 =?utf-8?B?cGV2MFVYYzB6V0xXRXBBOUhpaFMvdTNGVTRyRTkrQXluT1V0emxhM3Y2enFO?=
 =?utf-8?B?cURGRTkvL2RsMmYzL0lyc05tekFiNFFWc1BQZHpYVnFuM2lHTG53bnNWWjZi?=
 =?utf-8?B?bFdhWFZadEVSRERRcHNXUkQ2TUFyYXQyMUlTdXZ1NjBnaThCWTlKRjVQVzVk?=
 =?utf-8?B?V2xBUHA4RCttbTBBODE0OXNoMHN6RGkwWDRTeUpoYlREamZQaklrU1p0MnlY?=
 =?utf-8?B?dTBXZ1Y4dnFYSHRpY2Zzc0dUR1pIdlZqdDJja0xsUDYyL2JhMHp5OCtEZ0pa?=
 =?utf-8?B?SCtCRlJLOE4wTUZsNFJXV2ZwM2ZSTU5YSk1SYlNsYUJUZ3ZtMkozMVZvbzVi?=
 =?utf-8?B?WkRXYVVCOW5CelN6eDVkakFSUjFHdVp3dzMzREJaRTdYWm1pbHZ6QmJxbUc5?=
 =?utf-8?B?YTdvTi9yMTR4SlpiR0xBZE1mUUhROEZRdWdKYTVubndYN1JvVjRGTVpmck5v?=
 =?utf-8?B?SE5jU1JvMFJGYjRsVWd6ekV0YjhPOG5JVXE5Ynl6M090OUx5ZkJRZndtTWpY?=
 =?utf-8?B?SDJFVytxNlhGNnFsY0lmR20rY2M4dm94RThCN1hJdWRYYzN4NHQ3MDQvS2pw?=
 =?utf-8?B?c3AwbTUvcHpwOCs0VzlLWDJvWC9aWk1aUklEUDkvVlVHWVA5eENqcE1qZmVp?=
 =?utf-8?B?N1JGekFkd0ZwYVl0emtubFBXT1Jzc1dRNkxxY0hFRndTMTFXQ1RoZENZQmtJ?=
 =?utf-8?B?OVZsZjdvVTM0RlhGOFdGNWRzVmdhN1hIUlY3d1FBbDVmUUJCaU83cnU2SmR3?=
 =?utf-8?B?Tjh5S3BqUGpISWhhM09lTXd2Sk1ISDJqeVVJNzk0N283WUo1RDdtWlEzc0Y1?=
 =?utf-8?B?K0FzVmlDcXo0c29IVzFYbmFvTTZsckxEMUp1NW4vaS83TnVXVmgrQ1dWSlQ3?=
 =?utf-8?B?QnRQUW5wMksxc0RIWTViNVVnWndjOXhJMTZ1K1I2OW5kRE1NSVFIV3R4cFRM?=
 =?utf-8?B?VUYwQWI1N043RDU4TmRLYTVSd0ZYcjg4Q1Z0dUI2dTUraW4vVEJaSUhjRTBX?=
 =?utf-8?B?Y1FBOE1PU1RwZGlxQ2dQR2FTSzF2dkdla2doeE5rTjdieXZTeDJMcjRlbFds?=
 =?utf-8?B?N2p6cHVhanhxVGM0cjJhQU44S1VHRGhiOWdaVmFJak1GTlgvVjNxNGZDSnFQ?=
 =?utf-8?B?TVI0YnluaVVIMjAvaVFuU3M2eUsxQ3BLM2lqdTNXdFlYUjBBYktUQ0UrY3Fs?=
 =?utf-8?B?Rjh5NlRsNWF5UFdYWWpwWTBQZGM1Y0NSWm5SNDdsOFFHNFhISzhXdUUrR3Bn?=
 =?utf-8?B?VzFUbzRmS1kwNFE3WWdqYnNjWTZkNy9ycy9mdFFBY2xTMnR6SnE3UlZwVXN3?=
 =?utf-8?B?MStydmkvU3VTMGZRd2U0SHlEY1o0LzZFYVhaVVlGdzlDb29BVU84SkhjZWFt?=
 =?utf-8?B?NU83dWsrWldodEkwQm80ZW1QNGlzWlhwWGZtWXljZzBNRk4zMk9ldmtINEdQ?=
 =?utf-8?B?ZEZldmlObTdWc3k1eUdjUmRsVEx3K0hLRzZxcmRnVitlUGRjSG9TSVQ1NXRk?=
 =?utf-8?B?b0dQU3N5NkxtYTVrV3kzU0VjbUtCb1Q4cFlsT1YxdkRYNmROelJmL1VlSHhO?=
 =?utf-8?Q?6e4w03F1kQCRjMcQ=3D?=
X-Exchange-RoutingPolicyChecked: Ox+Elntb4sFD9XiHfuIoxDwRBw7r6Y9vzM31K60xPWbMOX5dzxxt2BMI5KG/HJXnSmh+yuuZwVzdQok3hvNjfrRXKrzON4BqaVJ4WFFTnZqTHxPZjoW5hYY9jalTIL7Ipg1b1x54Bx2RmWybxMJ8U9sfs6QjaKPo+mQRkwQ28C00NwaZJXtoJha3JGLhkBOAV3cBNAEpTIiR3mTaePOs5RWe/bqQeqHFqTZoYAvhyVQ0ouFRbqkHo3ytZ/ScUiFm7/EVJggetVECN0PdTCGH4RjWXjjzTzUdlMclxgkblhMiNbTbXdPrjZK3H5DDiCvN0JTWA9feYoDGqZckiXyJvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 50e8a72b-a202-4c2b-4762-08df64e480ee
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:29.0684 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TqpIRaSCLGj7T15dJ0NN0ajgrzzNbdRjye5r+ZwIfED5jW+RXkfNgGTzOdKFWdg6lvS2r5nTY/RJjtiWayDYJB+Oy8ULpwbNZCwo/OO5zGc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

TTM defines a zero lpfn as no upper limit. xe_ttm_vram_mgr_new() already
follows that, but xe_ttm_vram_mgr_intersects() and
xe_ttm_vram_mgr_compatible() only special-case fpfn == 0 && lpfn == 0.
With a non-zero fpfn and a zero lpfn they compare the blocks against
lpfn == 0 literally, so intersects() never reports an overlap and
compatible() never reports a match.

Clamp a zero lpfn to the end of the manager before walking the blocks.

No current caller passes such a placement, so there is no functional
change.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index fb552c60be9bb..03ed4a86aa46b 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -305,6 +305,7 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 		to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
+	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
@@ -312,13 +313,16 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
 		return vres->used_visible_size > 0;
 
+	/* A zero lpfn means no upper limit */
+	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
 
-		if (place->fpfn < lpfn && place->lpfn > fpfn)
+		if (place->fpfn < lpfn && place_lpfn > fpfn)
 			return true;
 	}
 
@@ -335,6 +339,7 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 		to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
+	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
@@ -342,13 +347,16 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
 		return vres->used_visible_size == size;
 
+	/* A zero lpfn means no upper limit */
+	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
 
-		if (fpfn < place->fpfn || lpfn > place->lpfn)
+		if (fpfn < place->fpfn || lpfn > place_lpfn)
 			return false;
 	}
 
-- 
2.34.1

