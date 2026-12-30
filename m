Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B6B606A68C
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJAgp8Vm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E400110E501;
	Wed, 30 Dec 2026 09:45:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3341010E52A
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798623932; x=1830159932;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=2phAV5+bYZ8fbaGIbCl3mulCFjKGvKQIZ3z6Gf9EIpc=;
 b=fJAgp8VmE1dJqHUbstaY8DNaxn3sjbGlICcv7TIQ9b+pq8DQFAn8iGOo
 5LBVVLxfOGTttP63V2mjOVVWlWpH2qh2Qq5floisrYqCEUliv0eSLKJgr
 HeIJ3PzeL+PTXCmF1ELjjgGNSLsxNUEdV/tjpH/FTrocO2r9Fxr5NSucm
 zUYWAGzVnJx5pe+KcZSPCMjeRRfKtggU/3xFktYvJLmf0kbaqsPGjbZ1S
 Wm8Iqv5/M32tnTbgfvOiU6RDRKaElu2W3erSDN6CHoAJ4h0jmFCALDFvs
 cI2FY1iv8ihy4VivYAIKd2bWDmj8RaP/L9owgYBCb/VcB2C4ZPf7C0uOj w==;
X-CSE-ConnectionGUID: rYgEnwrIRk6EL/TltNzTLA==
X-CSE-MsgGUID: zHvkZUPPQDqgpGwFT/FLDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7404203"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7404203"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:45:32 -0800
X-CSE-ConnectionGUID: voCZVWmuS4KjMT+hS531Tg==
X-CSE-MsgGUID: aZHpRdMZTCSRRFgjTJUMlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21172081"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:45:32 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:45:31 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:45:31 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:45:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zLVDScKYEFtK63ZiS46VzUDFQv9pQ5eQ3roqTTbsiS9Jd3vo52DvUqQX14pyrpjNBSbTqkvngTgZefS57sOcnkrqozujwRETIv97aluCCLaanJd+pkuN8TrqGIEiZ8YkQkgsM+tedLJwasZ7tY2PBSTxnN0EAiFS7FLE0pd888BOr2g65+shgDkqBcLT9+Qi6kLtDe619yST2z5ngPXM3JRnLGhbZqyciIP85plnLdFiNoUTL6XtiScnaHR/zpzXhoTI6w/592i/sLrw5uAdiG/UWuiTWLF3oVpqOQcmDAu+CUnTMnhJpWO5hvFo/qd3RUb2B6OHMuCAQIZosI5NTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2phAV5+bYZ8fbaGIbCl3mulCFjKGvKQIZ3z6Gf9EIpc=;
 b=wQcisiiBFwL0nV4E94hQHJB7SqQBB6fgieZICeCJegMgNFP3rNl66V0Ynwinqzj5nzAvb8caqyqVio7xdVYpwKTKBIA36MLwEWm+JdfLapQqsVJ1+akEnHewAcYsyOQXaSG+s9jAqMjFCC8sqUIKHOE3kbe0DjZ2jhnNPw5ecPX0EJxLKTZLS+CcEXcOomkAGnf3IMhyjYK4NA4TSbiJlVEaEqdURgRZzPZmOGeQzL254gqyvaxFyxChnSgSP3vQ110q6O8jPzwnMDGjVC7fBpDyBbYFgUUS7uvo898lwd6HFlT9kB6iM9mYaT53oZmtDBcU3nicAfjvIZD1dYgajA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH8PR11MB280672.namprd11.prod.outlook.com (2603:10b6:610:32d::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 09:45:25 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:45:25 +0000
Date: Wed, 30 Dec 2026 10:45:20 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>
Subject: Re: [RFC v3 11/11] drm/xe/pf: Enable GuC error state capture for
 auto-provisioned VFs
Message-ID: <20261230094520.vd32c6tgmv53eocu@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-24-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-24-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH8PR11MB280672:EE_
X-MS-Office365-Filtering-Correlation-Id: d263745d-e096-46fd-d0a2-08df6659a15e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|4143699003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: xcqpZAYqOoazgUIL0vGPNrD3p3jBonz8BoKXFsvvTX1T5k82ToECP8+echR17oT/E6uUY42ffLv+MV8fqLgk67xBRxHB5RFdRqSpbHLfrS/8lkSjY2QF8vvQL+YYoBsY8SIiikSEJS6fq2+1HTz+dq8YSyW5INaCn31ZsfHyjszGNwl2nVeNDDHOAhXdVFXJ8xrmjWADH9lAB8whksPoHOfPPcllmDs2li4I5HrTxkYB2PY+GwdG4GVK+uX4Oz1WeTOEh5nMPv2bBHQWn4LYIPFtLAv0ceYP3FMizWK2vp57ypABxjm0nzH9DG+qLcqr2DzrqILEmG5Y8/COxzefjs+D3Ce+279HQsnlVsS0lDNCezTHA77iPcjj7rp0SyP5leddmp5PJQ6B9GTs3a39coWlfppRT4SCLEdqygminy0+oz+fPBVN5uH+eTvwetOvUg0Jb+4/4Pvf7nrul0P/MMia9bGbwQqoEBZXQ+SACcryLJ3FHNaa5znPQEzDresguYht2wS9I4WQ+pUwvn+/Ng3RV89WyNaZpSP5ZLHPSCbqz7+uGO+o4YCQCRcmA9PdNa5cVK36BkqI1tSVUoOFBRUBtKGqaERrbtPXxk/2EMEUK4aZIzFez9XeYR1h/TxlvvJ0uIeY0rJNBTXhaQ+NPF1NaalqmV0TVYAdM2//318=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UnpqRVhJQWsybFV5bkhGWlB6cGNEd1VGd1lOMFdiUFFsbXNkUEl3TGFaT01I?=
 =?utf-8?B?STRhejB1cVY4OGt6NURtOTNHVUgvbFd2MC9KYlFJNDNaZ2RTSmFiekVxUXh4?=
 =?utf-8?B?eGlGRnkvTy9xa0kwV0hzRGxEZk9UVFdWK3Baa291ZkUxTy8xVklobDlERDVa?=
 =?utf-8?B?WDhrdXRXR2Q3SFZyd2xlZmpFSTVSb1RhVWNEb2xIUGhPYms5M21MQzlCVjA0?=
 =?utf-8?B?Y0F3Mi82c0UrOFdFR0d6MHNoM3NFYmlmNHB5TmsveDF4K21XampDRE91NjFH?=
 =?utf-8?B?VjkrNVpEVnJsZEljRGpkV2U0U2htdk1DNkZEVXpPUURQK2RkMFBHTkV2OUY4?=
 =?utf-8?B?b0R2eTFodWlPVXJFN0p3R2QvUFhhZzNmaitBY2VBUndQUXROWDNILzRBckxN?=
 =?utf-8?B?RGdEZDZVQ1FpWXEwa0xtTzFFejNjT0pBbUlVdnorK0FnYkhERVFyZk1ZaVpi?=
 =?utf-8?B?NzlFYjIvTDBtUVZPaXlQWjBBb20vLzJ6b0pSQW9yZW1QOExaeHBKU1pIMXB2?=
 =?utf-8?B?aCswYU9QaktVVmNjcnU3ODlpN0k5anlhczdKajUyN2lpMFlmemFqbjV6OGE2?=
 =?utf-8?B?SDNmaFVsSkJLd1ZwWW1Xc1ByZzRzOFdMckxlY0NDWWE5ZFdQTnhRK3JWbEdC?=
 =?utf-8?B?aC9vc052UTlFaWw1N2R5d0NMWFVibzVGWVpGYy9xcmRyTXo0OU1YVXY1Tkl3?=
 =?utf-8?B?c3BjWUR4cG5DdnU0WWxwM09ROE95WVJRbDVmdDNSbE1INzZ2cjJQTVc3aDNG?=
 =?utf-8?B?anE0VTBZbHYzem4vRWQ3VW9CMTVtcFVNQkw2dllNQ3VXRTRDMnpuRUJTVi9o?=
 =?utf-8?B?L1pvbjNVY21POXZUNmVwM3RDT2c1VHdUZ3g1dkRLUDY2eUxkeGZFcVkxNU9N?=
 =?utf-8?B?QlJFWDJ4NjZHSXdsd3FwaW42Wms2cUx2SzRMaDNvUTB3c1BUUlRUS00wYjdl?=
 =?utf-8?B?bUtudW92U2gydThBYnBKalZETW5zS3hVa09FUGl5MmNhdzdnUGF1TlIvRTIv?=
 =?utf-8?B?UU9TZVJ0TklIYWp6N1pNUkVLSFZ6TEJxVGQ3ZkF0Wis5UjN1bUF5bU5YMnpR?=
 =?utf-8?B?bXgvdVBXVllCQmEyZ21RMVplZUQyak5reVpaYXpCZ2o2MW1UQTYxcTJKZUw4?=
 =?utf-8?B?bkR0VzlNZ1dVQksxQngyNnYvWUtWeE4vcHJlV2MxaUw4WkxMcmZpakg3aVFy?=
 =?utf-8?B?RW9qUkhZTlI5NGoxTzB3RCtvbENhVUYrSDBMVzlFTmVVYVVRNFVFWWFrSkFE?=
 =?utf-8?B?MUFPckU0TVdmcHh5aktGRnZlM1VxRFNrcXpseDIycUEvNFVlTmprNThxdXZK?=
 =?utf-8?B?YWZwQlRYWVhLSjI3MitKQk1LeTVvSjJWd0ZxUzZxSVJVWnJFaDFuSVlDQ2dF?=
 =?utf-8?B?T1Z2OFdOS09wWjVtV1o5ZmI4TWZnd0JiZCszN0c1c1RteU40bFJuQ1EveTFT?=
 =?utf-8?B?SHAzcHhFTzM4TUJPeEpVcUlEaXZrZ1JDWUdUTk5vZzZCWW1EVWZHNDh1eUFa?=
 =?utf-8?B?NXNFZWFnTFI0UGo1dTY5Mmgwc05STy9vcm5aY3NtQkZBMlI0VnAweGNROUhZ?=
 =?utf-8?B?cy81UndvTW1WUDlrYml2OW5qeXYwL2lnNUpadllsQVU1aVgwekpRWEpxZlJN?=
 =?utf-8?B?UjhvTm0zV1NTeTluZlYrckVmUHF3T3RzVEtPajJlRmxYSElkVEk0MGJtSjZ2?=
 =?utf-8?B?cm5DRnVCZnlJSEF6b21OdWhmajF3WlBwNjRGbWZEVmg3d1RKeksrNWZmcHJX?=
 =?utf-8?B?ZXBrM1dReko0RFFrTVlSVTRMNWxDRFUwVDRSWlF6UzQ1YWpxZ2VMeXNicWdt?=
 =?utf-8?B?RmxhRFNjSXNJK2duQTJaK3doYjd6MjAycEtpK29IT0ZnQjZDQ0poRjhOQzFI?=
 =?utf-8?B?UXRsNVovNFhGd3RQUEFlZUpxa0MyL2I2c1YwZDRJZlZMaEE0N20yMVdlZUs4?=
 =?utf-8?B?eXJlYUJETmY3TW5pa1BpWjV4c1BUWmhCV3E1NmRqdnE4ZTZENUN5TThuRlVw?=
 =?utf-8?B?bTRNYkU3OG85cDEzUFZjVzh6V3ByaXgxRlRTaTMzN3lkeW5qSE1jK1lWQWZJ?=
 =?utf-8?B?a2t1dS9LVnE5Sm80L0UrM254bVYwNUpqWGtYU0FVSFVWSm1Ubnl2U1hRMnZV?=
 =?utf-8?B?U1Y2Tjl4UDdTLzUyZFBTQ01XdEtLSC9ycXpDTFIrV3Rnc1FOR0N1SlFSNVA4?=
 =?utf-8?B?SEtFbndRRnMrUlZTQzl4RmdMcnN4T2tpQmYrVHBRczl2QVd6WU5iKzdXWXZN?=
 =?utf-8?B?ZkV1NXlZNzFsZGNITHJQcGlPRGExdE1PRDJvMHIzSGlwNEhqS25WbWZoYzJa?=
 =?utf-8?B?Yll3dE0xRnpIL1hFakkzUEZRb0VsMTVhbUk3bzdKcEdobUYxTlBMZVliTTV1?=
 =?utf-8?Q?MiTkVTHVit1/Wo3k=3D?=
X-Exchange-RoutingPolicyChecked: DtPKcU1bMU6NvNJBndF31olwtKRrVRmfQGwRFT4dQZIwWsdFuTI6JDND0JBEh6ISU84ylx2854jQmOWlfXjnJukcguBNP5Ms459ZpBwaQ4YTPXsDs56lM8ubROVSoIieYSWwwNhuzMikFK03a43BwBU56xV7jZ7VR+wyQQB2mPVM1D1fT39ml30uKUruMmTern2DgzUJn7lTgm3D0F6Q01+ufxMbpYLmPTJTJRzip7L+Umo/KHt0MYAtGcj7zQiuKLef/6s0GC+6o1+vqx5ED1yIyfoos+j8HvIG48Oenjzyy/BgxxaG+fw2RbXbUlIhcmoQTNAYD9+4LPGFV3/4rA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d263745d-e096-46fd-d0a2-08df6659a15e
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:45:25.6436 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9pcb0f6VRWLxz8GgJ1+OzqAWACwvcEjmAef+zWZ0/Yn1jCKi/gtPGb+LS8R+GgvpfVvqe3F4lw6dEDf0o0JUR02GW6v5xlkxJ7ytaiA3+WI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB280672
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:57 +0530]:
> During initialization, a VF queries the GuC for the size of its error
> state capture buffer. If the PF has not enabled capture, the GuC returns
> zero and the VF skips buffer allocation and registration.
> 
> Enable error state capture for auto-provisioned VFs if supported so that
> VFs can collect error state capture.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Sashiko).
> 
> V1 -> V2:
> - New commit.
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  9 +++++++
>  drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 30 ++++++++++++++++++++++
>  2 files changed, 39 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index e85677c36ca6..8901f8da2755 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -3551,6 +3551,14 @@ static void pf_prepare_self_config(struct xe_gt *gt)
>  	config->num_dbs = GUC_NUM_DOORBELLS;
>  }
>  
> +static void pf_prepare_vf_default_config(struct xe_gt *gt)
> +{
> +	unsigned int n, total_vfs = xe_sriov_pf_get_totalvfs(gt_to_xe(gt));
> +
> +	for (n = 1; n <= total_vfs; n++)
> +		gt->sriov.pf.vfs[n].config.engine_error_capture = true;
> +}
> 

I see a few problems with this:

1. It's set even when the feature isn't supported.

2. pf_validate_vf_config() now treats every VF as configured, so
   xe_gt_sriov_pf_config_is_empty() is always false. After every PF GT
   reset we push configs for all VFs instead of skipping empty ones,
   on all platforms.

3. It only works once. pf_release_vf_config() clears the flag, so
   after "echo 0 > sriov_numvfs" the next enable doesn't turn it on.
   Same after a mode change or a profile.

4. sysfs shows 1 right after probe, but nothing was sent to GuC yet.

Maybe keep the default out of the per-VF config? E.g. always enable it
in pf_provision_vfs() (when supported) and store only the admin's
choice. Or reset it to the default (not false) on release, and drop it
from pf_validate_vf_config().

+
>  static int pf_push_self_config(struct xe_gt *gt)
>  {
>  	int err;
> @@ -3595,6 +3603,7 @@ int xe_gt_sriov_pf_config_init(struct xe_gt *gt)
>  
>  	mutex_lock(xe_gt_sriov_pf_master_mutex(gt));
>  	pf_prepare_self_config(gt);
> +	pf_prepare_vf_default_config(gt);
>  	err = pf_push_self_config(gt);
>  	mutex_unlock(xe_gt_sriov_pf_master_mutex(gt));
>  
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 43ac5fce3b3d..2f72f03709a6 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -8,7 +8,9 @@
>  #include "xe_assert.h"
>  #include "xe_device.h"
>  #include "xe_gt_sriov_pf_config.h"
> +#include "xe_gt_sriov_pf_helpers.h"
>  #include "xe_gt_sriov_pf_policy.h"
> +#include "xe_gt_sriov_printk.h"
>  #include "xe_lmtt.h"
>  #include "xe_sriov.h"
>  #include "xe_sriov_pf.h"
> @@ -54,6 +56,32 @@ static bool pf_profile_provisioning_mode(struct xe_device *xe)
>  	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_PROFILE;
>  }
>  
> +static int pf_set_error_capture_locked(struct xe_gt *gt, unsigned int num_vfs)
> +{
> +	unsigned int n;
> +	int err = 0;
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return 0;
> +
> +	for (n = 1; n <= num_vfs; n++) {
> +		/*
> +		 * If the error capture is disabled by admin do not enable it.
> +		 */
> +		if (!gt->sriov.pf.vfs[n].config.engine_error_capture)
> +			continue;
> +
> +		err = xe_gt_sriov_pf_config_set_error_capture_locked(gt, n, true);
> +
> +		if (err) {
> +			xe_gt_sriov_err(gt, "Error enabling error state capture to VF%d\n", n);
> +			break;
> +		}

nit: this prints a notice for every VF on every GT. One summary line
would be enough.

Thanks,
Piotr

> +	}
> +
> +	return err;
> +}
> +
>  static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>  {
>  	struct xe_gt *gt;
> @@ -64,6 +92,8 @@ static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>  	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
>  
>  	for_each_gt(gt, xe, id) {
> +		err = pf_set_error_capture_locked(gt, num_vfs);
> +		result = result ?: err;
>  		err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
>  		result = result ?: err;
>  		err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
> -- 
> 2.53.0
> 

-- 
