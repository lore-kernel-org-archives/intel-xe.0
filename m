Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534C1606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fwn7OQlx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18E2210E57B;
	Mon, 14 Dec 2026 13:04:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A05010E57B
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 13:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797253489; x=1828789489;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=zfa1qjHPPxKyyZBaqLoDMR+usy83o+NLslxXXOH8HIo=;
 b=fwn7OQlxqe4nOFgJwuHEPwRhVYmBL0mGa6a8Q1ZCyZycwbz7En3jrnHQ
 iEsCxiBjKC34/fyfDBid+tzVzSwkC+13fWn7rWfWhH/KO7PpNTNiMV2Zl
 CNkOv7/5iIb9Tfiwrw4RVrPvLX4tLq/QUMbzx9zvJwGI/zhWwfMN7l5Kw
 swt4o52KsF6KTIU9qUOtQCYminNmcXwAbyAIj3kOTAV981NMNjAIfXX11
 7nNNAeMyatffgY5+JqE1CxDhMWOzdMXK5abYr7yfv3rIoz30mtyX+VWrA
 xgeY8tybkuLZCdBvZRA2ejA0WSRTVk7Juwm9nB6rWQVLeVmqOBj4QeMmh Q==;
X-CSE-ConnectionGUID: lnMGnwnzSNuCLZ3RZvwCiA==
X-CSE-MsgGUID: 6zjD/FYjTeearMmlhoKlMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6130876"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6130876"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:04:49 -0800
X-CSE-ConnectionGUID: CpLRAv9FRe2w6OL0wNxQtA==
X-CSE-MsgGUID: LntwpP2hSe2cPCgE7LXDQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16527816"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:04:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:04:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 05:04:48 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.63) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:04:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iiH8eHSeoC1roWuzQBX/74wewbqOyIMBgLU0moMYFAMyHjhGinyyjRgp4lDhsA4aGYlE/XDz1F+7Xv1CKI3UGtO3xe7Bwtg/6gRtHJwVpprSkJ9tioM3+hJrCyFndECOTSfw1PmyUlXGs2WmiVxhDuoFaeZNnk8oVdtdLGe33zPbO+/W++cEnE6vSDgoW/ntd3xq+XYdop64FeIANUy+Dn/V5w41eK6aK/gUfY0rzalR/+kTS7th4rxpXpjpwD7khmVLb/ZGoiF/87ezUzWL+i546FBLST50iU3w+8aoYPBR5Tm8j9kD7NFDBzPVR077fa3WzNxnV2Nh1l/s9d4LMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zfa1qjHPPxKyyZBaqLoDMR+usy83o+NLslxXXOH8HIo=;
 b=GtnXf7gt6pDzOWKc09XZVSlOKH/XUGuCzNkZ1FvCgVa0rOSt1Jyw5on6+ut097raPCbLi6MEtAvgiQXhYhcNVtwI+bXLEoBGw5ODDlzIX0NkFhDZ/7oVi9OnGnPTKoPgt1LVnRly+WF94s6i2VTMTJJ70bRsdJDKVbvaD4yFJOcgm2jmLOoAefUSUxIGSFT6qaBV3j0viheqhBcTDjQN1zEqayB1bPeZTeLr91hLv+e5VMftOTDLMBNVNGDNUrYmayd3kFULhednlgDAMvWXxfIOUW9xcGa5lF3YF7jKoqZRFZDaVljw5SgqdUjjq7Z8wJo2JEfsOyM7sCp7heywhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4905.namprd11.prod.outlook.com (2603:10b6:806:117::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 13:04:45 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 13:04:45 +0000
Date: Mon, 14 Dec 2026 14:04:42 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 3/7] drm/xe/vf: Query and reserve bad LMEM pages at init
Message-ID: <20261214130442.vcvzf4pu4utarfd4@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-4-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211101318.3556727-4-lukasz.laguna@intel.com>
X-ClientProxiedBy: DU7PR01CA0025.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4905:EE_
X-MS-Office365-Filtering-Correlation-Id: b2e86d10-028c-466f-a6c5-08df59e2d384
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|6133799003|261022113327099003|261022105027099003|261009221227099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0AbOrzRcGMa4zZkbe8nWMVV2UBojH/3kwceRRGoz6K+VBgZv77DjQO7PsGe5L00R8k3sgLOJI+WCHmVTtXv5QQBobA9QHJQ7P7wwjcbEwCHuskQ2UcD8fmm8dCgqu40A7T3EA1sU0QZ6nkAMCWRNozs1Uqron7Arl7+2ndeD3DcFMd4ExKPuf76/OcEN7qA/00GG1UZ+uYDRAt8e145PzXymGcN4ctxY3wluuQBCzsyp6rBAIx/XwkhkVHvh792FEn+nmGC/BZ6t97f436hnuoUZtF4QlyaLz597cD3OHsXmqKzFRxbR7L5OQPCMuuBN/5rnMEcnPQHoAzEgTr7BjdPfP3BKEUhfeyjqKP0Vhdp+F5mJTKmzh/vlFveWQ/afGpgYm8JSJ7Gi3y2VXBwjfjWx/s+HRz0xpZ6+pHyYs2TbYmca9QGtfWklkaz89vSiR49qVy2TMTt2He2toHu2af+GvdMkWIFAV29kznNkPZi5oCFNLI4SDVA2IQ9T3pqY8qAAEFnej1UmtpaS4lltU7oVzVCn8A+/cpwtUpu8eBhA2+Ex9cgW/OiF9ToR63LoLDizKL57jfEaQnvNjJbiEoUsM1nal92SyVVvjpgS0BEPY+mEF6Q5DCOOL/kGauxzIXyGnWSgaxHdM22adabZnErG+RTOAapvjOkwYZKx+0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(261022113327099003)(261022105027099003)(261009221227099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YjFhQnJCQ2dHOC9TTktGS01TbkNzUk4wNmh4OHVSKzFJUHE5K2JkY25jZ1Zq?=
 =?utf-8?B?NW9LMjRPT1FNdEl0b1gxN2JlQ0ZodWRJZjNtVWphUHpSc1RPZU1Fdi9SQ0lz?=
 =?utf-8?B?MmJoRHJBQ2djbW5idWhyUWFIRFFZS3VhcU1DdjhGWkRGOExGUW4rKzJZbWRW?=
 =?utf-8?B?bTFJL2xnbVMrQjhaOWFraEVxUUgxT2VFbDhNQUJ5eFQ0aTBGM2FIcGRvNnht?=
 =?utf-8?B?V1I0R1FIUWRDYUZERUNibVhncU5YeFZWMjFBN0Rrc2NPaFhHRGxFdnV0WmpF?=
 =?utf-8?B?YVA5ZTJOTk1iNFZOQlVGYXFtV3FhNzlGUFV0WTNHaDBTV0luOUtZdWo5eENw?=
 =?utf-8?B?VnByTTQvSyt3cTlGWjV6QmdleVYzaGFHVWY2UVdOb0RHendvT1hGUDl2TWhO?=
 =?utf-8?B?WDBlNlJ4cGt2LzRqR3FmZXRnbTlHemZodmk0NzlSMVJGUEw3TldPRzF2Y09a?=
 =?utf-8?B?cmdzR0pSMHRkZFg4YjRySnFzR3pIbUx6TURwSHp1L3huRVcwL0hnd0wzeG4r?=
 =?utf-8?B?Q2VGZ1R6OGtybUhaeU5oc0JYME5ydjhkNUl5N2xoU1ZOOUF3Uy84bGFQS1FW?=
 =?utf-8?B?K0pyREd6b2NtR1J2NHdIZlRKOEcxUmYxNW13TjNRR042bGpZNlpRYmNnVnZt?=
 =?utf-8?B?Z1FBVW9RSFlZRUk3RTJzc0JwRHpKenJHNE9wZ05WVGZqa1Z0aW9vU2IxTmJx?=
 =?utf-8?B?YUxMYnlJTlFlOVM2Z1hMalpCQUNJWFJoYVlDM0pxMUdUMHZlTHExRHVIOWln?=
 =?utf-8?B?em1scUFaNTBSZHVhZm41RnAzODFMb1ZzN1ZjOWtWdnBySS9sSnFDZ1ExSXVv?=
 =?utf-8?B?T1JBUkFUZEF4eEdqeDVyMkxML1huWldxSDY0Q09GNjN4Q2lRU3lUYk9kNXhs?=
 =?utf-8?B?Q2VQRlZvTjNBVmtCSGYxT2cvejVHTlFkTXFJM0wvNDNqNjNudW9hMGZVUU53?=
 =?utf-8?B?UUFVVjB1V29hZUQ3STIwajNNZUtmMzlrYkdvSkI3NVlxSVJBcVNIaGV2bFRa?=
 =?utf-8?B?S1ZzbEhhVEdrLzF4emJmZURKa2d1ZVU5TWd1UEV6V0lYakFMNkx0N1RnS3Zs?=
 =?utf-8?B?Rmo2NkZxWHlkNFhWa3NyUS9ZNkdrbTY0eUFGM05NVGxKT3IwRTRJR0ZpQTRN?=
 =?utf-8?B?SWNUOXdUSVlRK3VPRmJwM1JEZmo2QTFMTCs0aGVGSURsRy80WUc5bEdDTmpR?=
 =?utf-8?B?WGZLQkh6THVTWFBDZy9mUUVJT0FXOE9ucFJwRTFSVWZ1dHZiSExocmxOR0w2?=
 =?utf-8?B?MTlxemxFOVI2U3M4U2ZtMVp0Uk5jMUsyMW45NTZoNUZJWjg0TFpiZG5Kb2ww?=
 =?utf-8?B?N0FpNjVwNE1LNnphcE50WGJsd0dIZ1V5cStxVnQrNi9yOWZyWStDZk1DYXdQ?=
 =?utf-8?B?YlVhZmFWcEp3QlVIU2g1bXFHTVo3S0gweTNnQ0RsVkNtZ2FOZTZMWjlTRTZt?=
 =?utf-8?B?SUVtVnR0NDRyTHZlSlY2aFV0ektCM0pNTzVpbjZXYTFLdFBNRW5oYUtqVTJ2?=
 =?utf-8?B?NGZ6dm14VUhZdG9tQzdpTjFwbVdzSVk3M2F4WFhLcm40NDVmT291aW9FOVcx?=
 =?utf-8?B?aEJDQXVzRFAwTXNFVGsySDdCK0pSRFhEWVEySXRpTWlqRmdpMGVsL0NYRU9Y?=
 =?utf-8?B?YWdPVkU3RGhSeDR2S3ZiTkF6cVdxY2RwdGpITVZ5ejd3enF4d2RTdTNNdStF?=
 =?utf-8?B?QWtPQ2lodXlqMTI3YUlncGRyU3FwUFU3MHQ0Mm42cDNpS2g1cnI4SnJkenlU?=
 =?utf-8?B?b28xRTdjTUZMZUNKVXRJV042ZncyU2xIV0V0MGxrWkFKZEhxUkQvNXRxNFM2?=
 =?utf-8?B?VkJmQzBVYTA1R2tsV1dqSzdkU1N5SnhYSkpJbXRCSDB6aTZDYjl6Q25mMWN3?=
 =?utf-8?B?NE4rNVErOEUrRGZhQlZ4UVRxSkE0Zk8wMjNhV0JaUVdqdHE0WC9HNGRkNDZ0?=
 =?utf-8?B?UHBJbmhEVzdhQW5QbURxdUJXWFAvWDMwcklucHNDcE41cTZWUEJveVpDSTFS?=
 =?utf-8?B?eTRVeThRSjVqSjVFWElzRTlzZzRHM3ppZzY0WEtPUnFLVlpJK3FHWEROUGZ1?=
 =?utf-8?B?eGkxQXlmaWpZMjg4VjhRZnVDMkdHTDF5SXVFZ0QvWmR1Zmo0bXdWbVFLOEVG?=
 =?utf-8?B?UGhmL29aZWZ5eEVYaTRuR1ZJWWQrbmprNzdnd0FXTkZuOWRIWVMzZm54MmJy?=
 =?utf-8?B?eFRiLzNESGVmMkV2YXdjTUhWVGZVWUM0cTN5NEF0NURlNm1COURyQWJmYnBB?=
 =?utf-8?B?RkNNTFVlTEVzVU9NMW0vTjV1ODZuOHo0OXhzZ0Q0NXc5R2FlY0RRRGsyY1RD?=
 =?utf-8?B?UzR5RFBpTENrZ3NjRXJweVYrMFk4U0NLbnZiQUE3SC9WMVlzUkYzcmlsK3dm?=
 =?utf-8?Q?4VQ854trNl2LE5+0=3D?=
X-Exchange-RoutingPolicyChecked: YupHppfNZvzJLuOGN4L9AaCLJ4ZFr/IdXGCjUzUuBJGNfQiKalEb/oOQ0Xbd9MEpSMxINp4blKYgAtSspOn+6nZewU9Gi7v96HywWfUETxI+f+en4qJsbXXlkJ74cQsdO5l9TS+4paPtwtiGRAZ2OghJP8PsKCgFSSd6MYEbbf/Cnd/vvlIXHlmOAk9pizO5XTNENGQmcl8N7NGD7GuQJSUH3K71jQZTZ3pKXUWq6U26C21e7RAdY67uJLLMtfvQHlzHFMoWSovr6s4fJ+II3KAOCsFSZxi8/LbaKjoZq1sOvS7GfKDxXqyHn60y9bsVxoxDTrbq1aYjkf614ZhiSA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b2e86d10-028c-466f-a6c5-08df59e2d384
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:04:45.7379 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9w3xmoBsKbuko5vnn6YbY9734qXdsbc6JjLP8C6dyz1GLmetHDlYSZfcjnLkolZppLL7TrzQZtvhpDTJ6hIzT4v+F9gZY2/kAWzsHbm5eno=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4905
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:34 +0100]:
> Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
> from the PF and reserve them in the VRAM manager, so they are excluded
> from further allocations.
> 
> Retiring the bad pages is best effort. The query is only possible once
> the VF/PF relay is available, so a bad page may already be used by a
> pinned kernel BO and can't be reserved. A failure to query or reserve
> them does not prevent the VF from initializing.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 137 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  13 ++
>  drivers/gpu/drm/xe/xe_guc.c                   |   3 +
>  4 files changed, 154 insertions(+)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 3bfffdf5cbf6..b669cdb4c976 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  # graphics virtualization (SR-IOV) support
>  xe-y += \
>  	xe_gt_sriov_vf.o \
> +	xe_gt_sriov_vf_bad_pages.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> new file mode 100644
> index 000000000000..dfe925e44ca4
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -0,0 +1,137 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_gt.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_guc_relay.h"
> +#include "xe_sriov.h"
> +#include "xe_ttm_vram_mgr.h"
> +#include "xe_vram_types.h"
> +
> +/* Return: 0 on success, also if the page was already reserved, or a negative error code. */
> +static int vf_reserve_bad_page(struct xe_gt *gt, u32 pfn)

LMEM is a tile resource, so we should use xe_tile here

> +{
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	struct xe_vram_region *vram = tile->mem.vram;
> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	xe_gt_sriov_dbg_verbose(gt, "Reserving bad page %#x\n", pfn);
> +
> +	if (unlikely(offset >= vram->usable_size)) {
> +		xe_gt_sriov_notice(gt, "Bad page %#x is outside of LMEM\n", pfn);
> +		return -ERANGE;
> +	}
> +
> +	err = xe_ttm_vram_handle_addr_fault(gt_to_xe(gt),
> +					    vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE), true);
When a bad page hits an already allocated kernel BO (or a pinned user BO),
xe_ttm_vram_handle_addr_fault() prints:

  drm_err(&xe->drm, "... is critical kernel bo, requesting SBR\n");

On VF, querying bad pages happens after several kernel BOs are already
pinned in VRAM, so hitting this case is expected and VF cannot trigger SBR
anyway. Even though we treat this as best-effort here and log it with
xe_gt_sriov_notice(), that underlying drm_err() will still cause CI failures
(dmesg-warn/dmesg-fail) with a misleading SBR message.

We should avoid logging drm_err("... requesting SBR") inside
xe_ttm_vram_mgr on VFs (or move that error log to the caller that actually
requests the reset).
> +	if (!err || err == -EEXIST)
> +		return 0;
> +
> +	/*
> +	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
> +	 * bad pages on reinit, before any allocation
> +	 */
> +	xe_gt_sriov_notice(gt, "Failed to reserve bad page %#x (%pe)\n",
> +			   pfn, ERR_PTR(err));
> +	return err;
> +}
> +
> +/* Return: 0 on success or a negative error code on failure. */
> +static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
> +{
> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
> +	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
> +	u32 limit = ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 count, remaining, num, i;
> +	u32 start = 0;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, limit);
> +
> +	/* this is part of the 1.1 PF/VF ABI */
> +	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 1))
> +		return -ENOPKG;
> +
> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
> +
> +repeat:
> +	request[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_TILE, gt_to_tile(gt)->id) |
> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
> +	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));
> +	if (unlikely(ret < 0))
> +		return ret;
> +
> +	if (unlikely(ret < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
> +		return -EPROTO;
> +
> +	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	count = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, response[0]);
> +	remaining = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, response[1]);
> +
> +	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u remaining=%u\n",
> +				count, start, remaining);
> +
> +	if (unlikely(count != num))
> +		return -EPROTO;
> +
> +	for (i = 0; i < num; i++)
> +		vf_reserve_bad_page(gt, pfns[i]);
> +
> +	if (remaining) {
> +		/* PF must make progress, otherwise we would loop forever */
> +		if (unlikely(!num))
> +			return -EPROTO;
> +		start += num;
> +		goto repeat;

We should protect against overflow here
by calling
check_add_overflow(start, num, &start) and !FIELD_FIT(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start)
to avoid an infinite loop in the case of an invalid value from PF.


> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad LMEM pages.
> + * @gt: the &xe_gt
> + *
> + * Query the PF for the bad pages of the VF's LMEM on the tile associated with
> + * the @gt and reserve them in the VRAM manager to prevent the VF from
> + * allocating them. This is best effort, any failure is only logged.
> + *
> + * This function is for VF use only.
> + */
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	if (!IS_DGFX(xe) || !xe_gt_is_main_type(gt))
> +		return;
> +
> +	err = vf_query_and_reserve_bad_pages(gt);
> +	if (err == -ENOPKG)
> +		xe_gt_sriov_dbg(gt, "Bad pages query not supported by negotiated VF/PF ABI\n");
> +	else if (unlikely(err))
> +		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
> +				ERR_PTR(err));
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> new file mode 100644
> index 000000000000..c62ab3e880ad
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +
> +struct xe_gt;
> +
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 220103877413..1e7aab166dc4 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -25,6 +25,7 @@
>  #include "xe_gt.h"
>  #include "xe_gt_printk.h"
>  #include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
>  #include "xe_gt_throttle.h"
>  #include "xe_gt_sriov_pf_migration.h"
>  #include "xe_guc_ads.h"
> @@ -1348,6 +1349,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_guc *guc)
>  	if (ret)
>  		goto err_out;
>  


> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);

It seems to me that we should only do this on the primary GT. That's why I'm wondering if this
is the right place to call it.

Besides, what about Migration? We have new hardware with new VRAM, so we need to support that
somehow (or at least explain why we don't support it).

Thanks
Piotr
> +
>  	return 0;
>  
>  err_out:
> -- 
> 2.43.0
> 

-- 
