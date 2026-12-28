Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7F3606A682
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqttCKi+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEE1410EE9B;
	Mon, 28 Dec 2026 13:15:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 232F610EE9B
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463698; x=1829999698;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Ji2LxoeMHVK7FlX6xz5jDtMDEnck6fFzkhAkbsl86Zo=;
 b=kqttCKi+QQAjbpep8mhf1Gdn0J2F9EYNBDKfgEI4NC3lIibv8+NLUljq
 P/Hn0RLiOyB7oRRM2wUVfnhJlqBfXaeVdZdZ6badhynsZp7Kgr6rlFAC7
 6bCj3kFc703bFROOpL4JljhSl8sAz6uha9Vwq0DpPpM1ZZ2ieI4kZ7F8a
 z7gn0d5VW6/qaSpy/38pv6nSEud8kwPeuFSfggK1hghFD3hkd5yV21Odg
 UNWYqQqT3GPSLZ6rgsDbeG8NnrX9FwZEZxIYvrYaytZ4KgqZ2Qee+e2PI
 sLIDM/BR+8yymoeKo7kVg5vdmZo3MYgV+pi/FXkhukZqfNwUjOWTiQanU Q==;
X-CSE-ConnectionGUID: Ltl6U1R2SoW/nirBYjTOWQ==
X-CSE-MsgGUID: 69QeBLF7ReORIAN5RJtpWA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7337092"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7337092"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:58 -0800
X-CSE-ConnectionGUID: HFnS3q7IQ1ud59ReXKrKxg==
X-CSE-MsgGUID: 1SoC5b7fQH+4WCxz2Vnrhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20005277"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:58 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:57 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.51)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=acfyS6XQ6j7WV/dM4tARkUi5ZSM++RmZFbh5va1Zhw/L/yj60o7KYun2iEdpW7oVaH9L/7kHzXqqNR50Hz5ILjR50ilUPgm8nB9ybfhQm76UTEy3ekAJQYusP9TegHwL1lCsKaOxrrCdTzKvDLdx4Xa0+UfXpSK/uVEdd5A0n9Pc4SaA22exh0M1ZVGRu4Wtep+ydBTewPN+4GmiwZ52GMbbu7eKBZe+K40HBa33Qvz63VLn8Gmqk4L5tcBhmIXKD6PzksFe9ujZwtJ7LHbaNCXK12lnvt/XMxGsAWUTXqHMhfFI1n1HxqShGInvwbT7thYnLsMDyU4uX8n782tOQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ji2LxoeMHVK7FlX6xz5jDtMDEnck6fFzkhAkbsl86Zo=;
 b=zMa2D0Z95Z4pcDA/OM2SbvPJxPXFM3mQXlFcuc3mA3U2JAeOlZ7KO2ddcZv+YHrrz5N4yQ6VcKmlEmXNCeETKY2C3Kvrn3R7ODlchhB4OdKJSFrEbmsmT7fy/eIoRucC2Y2JK4C+LS3Ti2BG0SiUZ1F3y4eSGrpSOQRNnnj1Ovh7YdtF+lOrBNWgWzszvP2I7hQI3hb4GbCEdZo3g+xPAEMB2w8lMb5HHSbteioNpx8VvwF2ac9Z7PNAPiLW/t/3pJD0uByXYI7o5rXvCLcHKQ+qR0RqOJ6hrWFkGShe1hITVkvp5SRQQXwSebzObn69zPsSmcm87inHac1K6G7isQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:54 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:54 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v7 7/8] drm/xe/kunit: Test zoned VRAM manager
Date: Mon, 28 Dec 2026 14:14:17 +0100
Message-Id: <20261228131418.1910719-8-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0197.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: b9ed05ef-7f3f-41d8-c32f-08df64e49009
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261026140227099003|261022113327099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8Ua34ER8vCHTD+TJ0cEGihNdIkSn/HQoXyGs8laUNfkO1jQi6DtyaNIQ3n7sa20X8ln3zqJ5DS2XjA2q3YmXpsY6SqvssbdmsXRyM/gkVfokmShCyN5egWYw0qFloXLeSM/vDnuiCdmqLL9o2B2D3IxDRHLrvndYYKbmaYCuDW2Iu2VGJzld3SVUrBXP5cSKWI7D9XhpA2i6Ci9ceB0cnly+KCYvcr2i3sljFcHEPVRPplj5MzHUjB7OmhoMUSMsRykxzrF48tFs9p0761WX9aAxwF7DhUe6qwN6MXeLVoONbooDDZtyW/bTZXT8XMhvelpRhDbXklbf7eB7THMSf5qiJnQYpf9IZJ4U38TabHk3gUZGP4p2ogncqkYzsktxDhzNCNtlxWL0wmqYC5WQldlXVmXYUqAB7jGKYk+b3DHLIm+h/0vCTop7EXX5zuddSRUtSBRvyE7lb3k3xC92pI1/1ktenHbLEVU7qT2lgUGQz7QaNPTjMTzaMWwx0GkIqRnRh8lovSORbYnOD0aEAvGmQYCPUmxHF62NCkzj+oPxX+qhiivcH8iOdApZSrw/HkNc4WTZzsDtSXRrKL59rjOb1H7LuzAReMGIz2T+zSCOddN8o2NPcJKi7QX1ZQqnobGUg9K6jluPY1tGC21dxXtfrMfc8Ir8tueYDlQu8pY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1FCY2hSNTJtVkZwMFdXUFU1NDZQeHFRMStNNThlYy8vMFVrVlNYSi9kRlpO?=
 =?utf-8?B?bXFzTmpDb3RaYVdYN3Y4SDB5OGFZWkhreUhEamVwU0Q0SmcydGM5cmpFaFp1?=
 =?utf-8?B?T0JoZ2RMYTRYSEM5UklBOWdaTmhhMmxtajBrMHBJOXBrWGUyb2F6RVAxb0Vm?=
 =?utf-8?B?UytnZ29RRGRCeHZ0WnRqc2tpQUN0M3A5QldXY1h3L0QybHhFV3ZmcFJ1YXFF?=
 =?utf-8?B?Q01ORWIyQXQyWEJ1bTZTWmxtd05MU25SVkRSK3N5ZjlLTFlIRWw4eTUyeGtx?=
 =?utf-8?B?WmZKQkthMnk4VVlDVWJCbXB2SkJUNEZ4MVBNZ2ZoWWQrenNLSFJkNGRKb2Rt?=
 =?utf-8?B?Q1pWUXNJVmdmYWVVd2VCaVd3VHFEb0NYUVMyN2dnWVJ0bVYzUTl0elJKbXVZ?=
 =?utf-8?B?TS80MzVieTJlT0hRbDN4Vm8ybTJ3clVwQVlhS0VxQkVxU0hRYUpSWENZWmh6?=
 =?utf-8?B?ZUpxWkh5endBYk9ZZFdaL2Q1MnZocXAzS1ZGMmU0L0dYUmlha1psbEtTeG5O?=
 =?utf-8?B?SkZGdWhmOHA0NDBkUmhqdXRyNDU4UWFqR1pTZ1dBVmdlRzV0Q0ljb2hEZE83?=
 =?utf-8?B?ZDZ4NDA0aXNiWFhDZzNwYWJlWWhPc1NLZVpDakZXTHBMWTRZQmFnRDdyNkJ3?=
 =?utf-8?B?eUtUZUFUeTNkYmxlWmdsTWFySE1QKzc5SDVPYnBXQlp1RFF2OEx3ZFVKTmg0?=
 =?utf-8?B?N2tBd2NwMW5rZlRHaDI4bGNXTUluazBqYUdXVXdCYTk0S3R6NzFLMkErcEVT?=
 =?utf-8?B?MWlCV1liSFVlVzJBZ3pYdlE3Y2h6SjYvWndJUnRRZHNjY3ZiaURTenJsdGlO?=
 =?utf-8?B?ajhSSzFqdGtTU29DZ3VOTUdKRWhnR1FZTHVOWC8waGw4RGVXcDh6UmhQbStP?=
 =?utf-8?B?SnYvMlRkNytVK09VWUhNRHdReVBxSVRicCtXbkVoTjVoNzBNZEk0VTBBd1NX?=
 =?utf-8?B?VEUwcHl5emVrbFZaeXpQVTF4a3Rva0NDd3htWGlRZmdtcnBwbkg5Rko0WGxk?=
 =?utf-8?B?anI3MnlOd1dRakxUV3hSYUd3RVBVRnJyQ2xhOG1zLzJLUjNKWU9STzVVcDBZ?=
 =?utf-8?B?OGQ0MVpJUGQ5SnBiaGllNmEyeG9WbUNVTnlGVkJndVhmLzBpN0h3UkZwSWdE?=
 =?utf-8?B?NXJFY3lMeW1zWXN3bG5uVVFLY2ZrbHNIZjhLUjF5c2puRkR6Sjd6K3FzaTVT?=
 =?utf-8?B?Rk4wRTlLSFBlQ3J6NXZYL0txdERqUWtWNEZUaXFjQXovK3hTSkxGRW9iOERM?=
 =?utf-8?B?SnZmNUE0SzMxS1B3czdFbEMwQlYzYTNDT2NHa29CY1Y5N1hJSTYwMmZqNmZT?=
 =?utf-8?B?RmZTUFlPRlJzVS9rOFAvKytSSHZGUkdqUkN0akF5OER0dnNmNE9tQUFkY2Yw?=
 =?utf-8?B?c2diT1RLaGx0clhsZHBYVXR6eTczcEdLd2ltR0xHZWNQdUxmZjJBUGNEb2I3?=
 =?utf-8?B?bU5RWjQ0MElHVU15SmpuaDhnY2FQdHFGditLMjlmbzVGTDlrUnM0aTgvN09N?=
 =?utf-8?B?ZERGVjJVRWRVVGlVUXZVdktRSTkxczNKQ2U1Y3NnSW9KVUNwK2I3WS96NmFy?=
 =?utf-8?B?a2g0WHBJak1Od3VkenVwL2sra2dZLzlscE5GY3U2b29KdWZXUll4Rnd0Y01G?=
 =?utf-8?B?bnlRMGlwN2drdmhycjdqbXdBVlFudFh6eTBsZndxR2pJeks4VVVhZmdrWU50?=
 =?utf-8?B?WW9qdXZNS1Ayamx6L2w0REVTekdJaXB1eFVsYnp2UFZLUjg1Z0w1a0ZrL3Nw?=
 =?utf-8?B?aE0xcG1SZkhleWJWUmFTK3owRkF3bUVLU3M0V2JXNzVQSHF2YnBwWm84M3pB?=
 =?utf-8?B?cnRSTTF5bDhvZUg0aGhsQnhPVHFLZlVPaUhnWWM4bzRrcHdYQnczbjVxZHcr?=
 =?utf-8?B?bTI0Ri9leC9Pck5Nb2JJZXVqc3I1VzFpOXVGTTdqenNoeCsvdDZ6TlMwUU1U?=
 =?utf-8?B?a2VDTnlMQW5Eb0p3UWtiUXhnblgxQmh1RktxRWE5T1BBN1gxK0ZTc0Y2TkZ6?=
 =?utf-8?B?anlqL2d0ZVZoaFZUMFZRVWl3RWM5NFpiR3JxbklJdmh0YXNLS21RSkg5aFBK?=
 =?utf-8?B?MnVXazZ1RUdZTWJmdkhkZWh1Q3gzR0hWV3pxM01WTUR6amdTaVcvR2dGZlM0?=
 =?utf-8?B?RXFuNFZBRzg4UjdpbDN1VkxCOGpIalpQakp1WjhZTTh5R0hQcWR6aXl1aGlp?=
 =?utf-8?B?aHhZbDFCZVBqMEdoRDZvcHdWZmhRaDlsQ1ZwZkJjNkZzZkhBdC9tRW1Vdlkx?=
 =?utf-8?B?WStZdDdPNFlRZEJaY1lPNUh5ckZ6Q0U3ZHdVNjRYVXc5MDZiT2ZqN3FxQTRD?=
 =?utf-8?B?RlpqV0dydDdva3V6MHVWMzhmbXpmdnhrRXpqYlB6bGVDMTRZQ0hNVHlIcy9P?=
 =?utf-8?Q?iee4WrwaIrV8gahs=3D?=
X-Exchange-RoutingPolicyChecked: o0YVM8+63KpaMOWUl+RJAOYa7dynPMxX6tk2UOZB18QxrVIX5ERrjmQFpOsa2ro2h2OvfexBlNCPL9D0kMgVJl8PsqbJG90LiN2ng/NAc2G8Nv6ouzqNLQ55ac6bdkUzS0lFQP1sjPPPuT94ky1U2ReJ0vv/M5yau2f+nXSQI8CnUNlBjDJt4jW24/fsGSnPT3ZtjihEMNdN1K/iCCQ9Aq+Q0eQ2X2zfHhD4r55NA245yzoYfdl4981/kpcQ5fZanidItQKK21asj1yW7Z72tH4Y7kDWlwIUS0cYeF8nBtNkUp5qc29ks/pz3MriO9l3LndHGN1yHhkI8MSiSSDNlQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b9ed05ef-7f3f-41d8-c32f-08df64e49009
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:54.3798 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FZPG9Kl4nIvfGnA9oMOQldcDNgLPtE1E0xRU5XBYkJ9rmTfPcyWnRoeCW+mRsJ4zEYv2y7LMUVKSb/XCJbGD1HDTZzIClK4g97tCDEVZqQ8=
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

Add KUnit coverage for the zone handling in xe_ttm_vram_mgr: carving
zones out of a region (including invalid sizes and alignment), picking
the zone for a placement range, address to zone lookup, per-pool total
and CPU visible usage across the small BAR boundary, and intersects() and
compatible() for places inside, outside and across the zone of a
resource, including places without an upper limit and resources that
are only partly CPU visible.

v2:
 - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
   that the suite is not built into xe.ko when the KUnit tests are
   modular (Sashiko).
v5:
 - Follow the move of the zone layout to the VRAM manager, and test
   adding zones (Matthew Auld).
 - Release the buddy allocators and the lock with KUnit actions, so that
   a failed assertion does not leak them.
 - Rename the test file to tests/xe_ttm_vram_mgr_kunit.c.
 - Test intersects() and compatible().
v6:
 - Test carving a zone out of the top of a region (Sashiko).

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 .../gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c  | 351 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |   4 +
 2 files changed, 355 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c b/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
new file mode 100644
index 0000000000000..c2ed13e1605a5
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
@@ -0,0 +1,351 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "xe_vram_types.h"
+
+/*
+ * A region of size bytes with a kernel zone of kernel_size bytes carved out
+ * of its bottom: zones[1] is [0, kernel_size), zones[0] is [kernel_size, size).
+ */
+static struct xe_vram_region *split_region(struct kunit *test, u64 kernel_size, u64 size)
+{
+	struct xe_vram_region *vram;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	vram->usable_size = size;
+
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, size);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(&vram->ttm, kernel_size, false),
+			    &vram->ttm.zones[1]);
+
+	return vram;
+}
+
+static void add_zone(struct kunit *test)
+{
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 2u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, (u64)SZ_128M);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)SZ_128M);
+
+	/* All zones are in use */
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_2M, false));
+}
+
+static void add_zone_top(struct kunit *test)
+{
+	struct xe_vram_region *vram;
+	struct xe_ttm_vram_mgr *mgr;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	mgr = &vram->ttm;
+
+	/* zones[0] keeps starting at 0 */
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_1G);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_128M, true),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 2u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)SZ_128M);
+
+	/* The aligned zone offset extends the new zone up to an unaligned end */
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_1G - SZ_1M);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_128M, true),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M - SZ_2M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, (u64)(SZ_1G - SZ_128M - SZ_2M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)(SZ_128M + SZ_1M));
+
+	/* zones[0] can't be left empty by the alignment */
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_128M + SZ_1M);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_128M, true));
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 1u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_128M + SZ_1M));
+}
+
+static void add_zone_invalid(struct kunit *test)
+{
+	struct xe_vram_region *vram;
+	struct xe_ttm_vram_mgr *mgr;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	mgr = &vram->ttm;
+
+	/* A manager without zones, e.g. of the device aggregate */
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_2M, false));
+
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_64M);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, 0, false));
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_1M, false));
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_64M, false));
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 1u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)SZ_64M);
+}
+
+static void select_zone(struct kunit *test)
+{
+	struct xe_ttm_vram_mgr *mgr = &split_region(test, SZ_128M, SZ_1G)->ttm;
+	struct xe_ttm_vram_mgr_zone *zone;
+	bool exact = false;
+
+	/* The ranges a pool places in cover a whole zone */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_128M, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[1]);
+	KUNIT_EXPECT_TRUE(test, exact);
+
+	zone = xe_ttm_vram_mgr_select_zone(mgr, SZ_128M, SZ_1G, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[0]);
+	KUNIT_EXPECT_TRUE(test, exact);
+
+	/* A smaller range still works, but needs a range allocation */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, SZ_256M, SZ_512M, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[0]);
+	KUNIT_EXPECT_FALSE(test, exact);
+
+	/* A range can never cross a zone boundary */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_256M, &exact);
+	KUNIT_EXPECT_NULL(test, zone);
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_2G, &exact);
+	KUNIT_EXPECT_NULL(test, zone);
+}
+
+static void addr_to_zone(struct kunit *test)
+{
+	struct xe_ttm_vram_mgr *mgr = &split_region(test, SZ_128M, SZ_1G)->ttm;
+
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, 0), &mgr->zones[1]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_128M - PAGE_SIZE),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_128M), &mgr->zones[0]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_1G - PAGE_SIZE),
+			    &mgr->zones[0]);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_1G));
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(mutex_destroy_action, mutex_destroy, struct mutex *);
+KUNIT_DEFINE_ACTION_WRAPPER(buddy_fini_action, gpu_buddy_fini, struct gpu_buddy *);
+
+/*
+ * Initialize the lock and the buddy allocators of a region set up by
+ * split_region(), with only the bottom visible_size bytes CPU visible.
+ */
+static void init_zones(struct kunit *test, struct xe_ttm_vram_mgr *mgr, u64 visible_size)
+{
+	unsigned int i;
+
+	mutex_init(&mgr->lock);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, mutex_destroy_action,
+							&mgr->lock), 0);
+	mgr->manager.size = mgr->zones[0].offset + mgr->zones[0].size;
+	mgr->visible_size = visible_size;
+	mgr->visible_avail = visible_size;
+	for (i = 0; i < mgr->num_zones; ++i) {
+		KUNIT_ASSERT_EQ(test, gpu_buddy_init(&mgr->zones[i].mm,
+						     mgr->zones[i].size,
+						     PAGE_SIZE), 0);
+		KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, buddy_fini_action,
+								&mgr->zones[i].mm), 0);
+		gpu_buddy_driver_set_lock(&mgr->zones[i].mm, &mgr->lock);
+	}
+}
+
+static void pool_usage(struct kunit *test)
+{
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+	struct xe_vram_pool general = {
+		.region = vram,
+		.zone = &mgr->zones[0],
+		.type = XE_VRAM_POOL_GENERAL,
+	};
+	struct xe_vram_pool kernel = {
+		.region = vram,
+		.zone = &mgr->zones[1],
+		.type = XE_VRAM_POOL_KERNEL,
+	};
+	LIST_HEAD(kernel_blocks);
+	LIST_HEAD(general_blocks);
+	u64 kernel_visible = 0;
+	u64 general_visible = 0;
+	u64 used, used_visible;
+	u64 size, visible_size;
+	int err;
+
+	/* Only the bottom 256M are CPU visible */
+	init_zones(test, mgr, SZ_256M);
+
+	xe_ttm_vram_get_pool_sizes(&general, &size, &visible_size);
+	KUNIT_EXPECT_EQ(test, size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, visible_size, (u64)(SZ_256M - SZ_128M));
+	xe_ttm_vram_get_pool_sizes(&kernel, &size, &visible_size);
+	KUNIT_EXPECT_EQ(test, size, (u64)SZ_128M);
+	KUNIT_EXPECT_EQ(test, visible_size, (u64)SZ_128M);
+
+	mutex_lock(&mgr->lock);
+	err = xe_ttm_vram_buddy_alloc(mgr, kernel.zone, 0, SZ_128M, SZ_8M,
+				      PAGE_SIZE, &kernel_blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &kernel_visible);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	/* Crosses the end of the CPU visible range */
+	err = xe_ttm_vram_buddy_alloc(mgr, general.zone, SZ_256M - SZ_4M,
+				      SZ_256M + SZ_4M, SZ_8M, PAGE_SIZE,
+				      &general_blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &general_visible);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	mutex_unlock(&mgr->lock);
+
+	KUNIT_EXPECT_EQ(test, kernel_visible, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, general_visible, (u64)SZ_4M);
+	KUNIT_EXPECT_EQ(test, mgr->visible_avail, (u64)(SZ_256M - SZ_8M - SZ_4M));
+
+	/* Each pool only counts the VRAM allocated from its own zone */
+	xe_ttm_vram_get_pool_used(&general, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, used_visible, (u64)SZ_4M);
+	xe_ttm_vram_get_pool_used(&kernel, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, used_visible, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, xe_ttm_vram_get_pool_avail(&kernel),
+			(u64)(SZ_128M - SZ_8M));
+
+	mutex_lock(&mgr->lock);
+	xe_ttm_vram_buddy_free(mgr, kernel.zone, &kernel_blocks, kernel_visible);
+	xe_ttm_vram_buddy_free(mgr, general.zone, &general_blocks, general_visible);
+	mutex_unlock(&mgr->lock);
+
+	xe_ttm_vram_get_pool_used(&general, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, 0ull);
+	KUNIT_EXPECT_EQ(test, used_visible, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->visible_avail, (u64)SZ_256M);
+}
+
+struct place_case {
+	u64 start, end;
+	bool intersects, compatible;
+};
+
+/*
+ * Allocate size bytes of the general zone of a region set up by
+ * split_region() and init_zones() at offset start, and check how
+ * intersects() and compatible() see the resource for each place.
+ */
+static void check_places(struct kunit *test, struct xe_ttm_vram_mgr *mgr,
+			 u64 start, u64 size, const struct place_case *cases,
+			 unsigned int count)
+{
+	struct xe_ttm_vram_mgr_resource *vres;
+	unsigned int i;
+	int err;
+
+	vres = kunit_kzalloc(test, sizeof(*vres), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vres);
+	INIT_LIST_HEAD(&vres->blocks);
+	vres->zone = &mgr->zones[0];
+
+	mutex_lock(&mgr->lock);
+	err = xe_ttm_vram_buddy_alloc(mgr, vres->zone, start, start + size, size,
+				      PAGE_SIZE, &vres->blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &vres->used_visible_size);
+	mutex_unlock(&mgr->lock);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	for (i = 0; i < count; i++) {
+		struct ttm_place place = {
+			.fpfn = cases[i].start >> PAGE_SHIFT,
+			.lpfn = cases[i].end >> PAGE_SHIFT,
+		};
+
+		KUNIT_EXPECT_EQ_MSG(test,
+				    xe_ttm_vram_mgr_intersects(&mgr->manager, &vres->base,
+							       &place, size),
+				    cases[i].intersects,
+				    "resource 0x%llx, place [0x%llx, 0x%llx)",
+				    start, cases[i].start, cases[i].end);
+		KUNIT_EXPECT_EQ_MSG(test,
+				    xe_ttm_vram_mgr_compatible(&mgr->manager, &vres->base,
+							       &place, size),
+				    cases[i].compatible,
+				    "resource 0x%llx, place [0x%llx, 0x%llx)",
+				    start, cases[i].start, cases[i].end);
+	}
+
+	mutex_lock(&mgr->lock);
+	xe_ttm_vram_buddy_free(mgr, vres->zone, &vres->blocks, vres->used_visible_size);
+	mutex_unlock(&mgr->lock);
+}
+
+static void intersects_compatible(struct kunit *test)
+{
+	/* 8M of the general zone, above the CPU visible range */
+	static const struct place_case above_visible[] = {
+		/* Anywhere */
+		{ 0, 0, true, true },
+		/* A zero end means no upper limit */
+		{ SZ_256M, 0, true, true },
+		{ SZ_512M + SZ_256M, 0, false, false },
+		/* The kernel zone */
+		{ 0, SZ_128M, false, false },
+		/* The whole general zone */
+		{ SZ_128M, SZ_1G, true, true },
+		/* The CPU visible range, also limited to the general zone */
+		{ 0, SZ_256M, false, false },
+		{ SZ_128M, SZ_256M, false, false },
+		/* Parts of the general zone */
+		{ SZ_512M - SZ_4M, SZ_512M + SZ_4M, true, false },
+		{ SZ_512M - SZ_4M, SZ_512M + SZ_16M, true, true },
+		{ SZ_512M + SZ_256M, SZ_1G, false, false },
+	};
+	/* 8M of the general zone, across the end of the CPU visible range */
+	static const struct place_case across_visible[] = {
+		{ 0, 0, true, true },
+		{ SZ_256M, 0, true, false },
+		{ SZ_128M, SZ_1G, true, true },
+		{ 0, SZ_256M, true, false },
+		{ SZ_128M, SZ_256M, true, false },
+		{ SZ_512M, SZ_1G, false, false },
+	};
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+
+	init_zones(test, mgr, SZ_256M);
+
+	check_places(test, mgr, SZ_512M, SZ_8M, above_visible, ARRAY_SIZE(above_visible));
+	check_places(test, mgr, SZ_256M - SZ_4M, SZ_8M, across_visible,
+		     ARRAY_SIZE(across_visible));
+}
+
+static struct kunit_case xe_ttm_vram_mgr_tests[] = {
+	KUNIT_CASE(add_zone),
+	KUNIT_CASE(add_zone_top),
+	KUNIT_CASE(add_zone_invalid),
+	KUNIT_CASE(select_zone),
+	KUNIT_CASE(addr_to_zone),
+	KUNIT_CASE(pool_usage),
+	KUNIT_CASE(intersects_compatible),
+	{}
+};
+
+static struct kunit_suite xe_ttm_vram_mgr_test_suite = {
+	.name = "xe_ttm_vram_mgr",
+	.test_cases = xe_ttm_vram_mgr_tests,
+};
+
+kunit_test_suite(xe_ttm_vram_mgr_test_suite);
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index fafec74364915..5b2072485e315 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -1516,3 +1516,7 @@ void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root)
 		return;
 	debugfs_create_file("vram_bad_pages", 0444, root, xe, &vram_bad_pages_fops);
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_ttm_vram_mgr_kunit.c"
+#endif
-- 
2.34.1

