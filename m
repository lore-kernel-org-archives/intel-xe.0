Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1B7606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 18:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ep/oI8Y+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF5F110E21A;
	Mon, 30 Nov 2026 18:14:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4EE810E21A
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 18:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796062461; x=1827598461;
 h=date:from:to:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=HXdrBtlgx7FU+tx8ePVu7MoC8H8HlWoI68edV4YjPMY=;
 b=Ep/oI8Y+G4+75WAlrq3Psm7ZXHbalvsfxRcpwIu2nyKC7w/3RJFm1t20
 PH1h6NC2GUnNAlvmNcaY0GIgoMSHyuyNBNxFNT4YaMS09cv9lx2lbC890
 aV/DjRfsv4f0tVWS9cOhj7uzhxkIxWFyd0n25TShclRAq5ejjC81m+X9V
 SJIwVjT32YywHIpPM2Ytl3BJqqVdSI3o1PEXVx2rqi5lcztYPGAh0PJPx
 VBSXDeAUirLS4vscl846VoYoDw1jBbdRG9MavyLYSC+eQAvQMt+ksHM41
 oMiHZFy/o1DAqdHkJTYLuFMQniql+6LA4RuOJCIpNnLm6eJ1wb4NiiK7k A==;
X-CSE-ConnectionGUID: fq4ouBr3Tw+p01OOiNNO9A==
X-CSE-MsgGUID: DquamsNhQVmTknlnza9QJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4908153"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4908153"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:14:20 -0800
X-CSE-ConnectionGUID: UjZ+SUmST2yjYrjyzxZp3A==
X-CSE-MsgGUID: r3L5mmm2QWasNMVOIGWlQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13133489"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:14:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:14:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 10:14:19 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:14:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O8x3F3xzcj6qL7hHLG6WExPb6uvsDNHPnPn/Mfm4wY7QMdUjSiVBBhJsXJpJfI1oYEUMa9bPkVXXjMPMLtX6s8OI8YQKM4M/wl+JK7Yo6E3FxcJRlSkCuzPYIi04WFH/xoFiBqc5xu0KceMdVb8JkecNCWaCdwOOxoYJ9HjNWJdpU5XnFBTYXIW6kovKTzOLFfAmrcQEYuTIzG1ycyDbFzzlvVueTZUjMJHImdch14cUg1ifsxi4RzuN6kh2EZ4knoX94T0VMKb+FmKXmyMwiRyp0+oRrIhIV6V4XmejjgdE1LZ/oExG2lUfIkKnBt6l96wyD3ImZ4cfJ9XFidOgOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HXdrBtlgx7FU+tx8ePVu7MoC8H8HlWoI68edV4YjPMY=;
 b=SJNXZmWwzrvhDssx7Gv7/b9J7jktnb9t0DSFMApnWowekyh7OkpqgQormSGexVNdtYQZJYZBPY2YChPF3sQKuA31Xov5oCQ3m9IxeB1ibVzGIFtlg0v++XFj4hcdfkFW8OSsDrYjANUVfYR14i0TKstcjxcFcN85dTxzvg1AEavj5Wbg2kS2F6N4g6mXFbIY16k/jxBB/v0Ko5uzHpaYb4Ofqrz4YIRgKcn6Tl0OLjTawaA0BPbztMsceZyRUfA/jUiLuUDkpkCL18hIKfIluxDCOFsXSCTuDyDyGCkELNBgreZbJfUWaqdCHo2/v9jFvy6CkEnmC/tvHrDK1C8bXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA2PR11MB5051.namprd11.prod.outlook.com (2603:10b6:806:11f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:14:16 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 18:14:16 +0000
Date: Mon, 30 Nov 2026 10:14:13 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: <intel-xe@lists.freedesktop.org>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkZVTEw=?= =?utf-8?Q?=3A?= failure for
 Cleanup OA stream on PCI unbind/remove (rev10)
Message-ID: <aw289XbHjBy3rG+m@soc-5CG1426VCC.clients.intel.com>
References: <20261124201150.405479-9-umesh.nerlige.ramappa@intel.com>
 <179556845903.81525.2691743025685021179@9ac1b63fe3ea>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179556845903.81525.2691743025685021179@9ac1b63fe3ea>
X-ClientProxiedBy: MW4PR04CA0044.namprd04.prod.outlook.com
 (2603:10b6:303:6a::19) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA2PR11MB5051:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e7b0bc7-4c8d-465d-b7bf-08df4f0dbe69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261026135527099003|261026140227099003|261028144727099003|261026121527099003|261026130827099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003|261022113327099003|261021135927099003|261022115727099003|261021133027099003|261022075727099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: DKyQPk9VBfG7yrGW0Wu+rZ3Yf1rTE1TAHrqLUm1DgontncHHJDwHFQOgUC1F18qVO35apRMBjtsLU1LuJH0oBGFP224qqy7hX0627uH21DWDVqOAEYNpPxdJu+/suqd8tJuV0BCIXfjtbAXuk0yPb0KfhT0sLLbb+MQ/zokqoseLYBqmFt9clO28tsSPzmvvdaiNSt4PfCS800PxiP/Lv+guf2FSQsk1DINKB4DDnRvyZfD8y0Bluy12D5r9VrKpyXF+ipPYG9l8E2IqYCnO/LEv/3k4LNvt+VA4VeNr7RdPQpQym72BMpbtZwFQqkeaPbjah6XHANx1sS31QNhOrlPNrcPHDmVtSHb3PqA0Kjm7OLHXsMOT0bXHXA6kJDc6cbPqOCjFpZ59ujqXnzn8w6clier0FqduLX1BFBOdgr+ILMGVDIZmtoSdZi3N3sI/cit7YdLUxa5WLpe6p7l7LRjn/E04nm5lWtDHYqe67Yx8OrszN1/dMkN6beJIFTXZERAbhQFdIdrSvfiJVCkVi86aA11KurCm3tVnnNB/U+le/vWQBB5XExjIjfiV5JPUW2I4LYLDin8KeD7u1tFskqXCg0eoOJAseUwtTCXhR98=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261026135527099003)(261026140227099003)(261028144727099003)(261026121527099003)(261026130827099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022113327099003)(261021135927099003)(261022115727099003)(261021133027099003)(261022075727099003)(261021130227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUVCWHBsMGhQYVdrNHNxYUVkMmZPdzY3UytsVmhhckdqcCtWQzVnNmRVTC9z?=
 =?utf-8?B?dk1SUHVzK2hmd1ROYXNmL09jOWQybjhTMjNaVU83eFBmYzVVV3JaSnlQb2hW?=
 =?utf-8?B?YWNCWldaN3VCNTJyQTh6RTZnTEUraFZLZXM3MXFQZ3o3dS9BSVRMK2l1LzFG?=
 =?utf-8?B?d08xRnRLaDVZTTh3Q0hRQkhTamMwbWlDWC9QTDVaWS9vcWVlemxSL0F6YTEr?=
 =?utf-8?B?ODVYWFR1c3l0dkFKWTIxeWhZV0xDYmZia2pmVG41eVRBVGRoZm5VWWovaTE0?=
 =?utf-8?B?WVpvclBEbDF1QU15UEJ5L1hXOVh4c25BOVZ2WFpYUzJtUnlwSGk0VWN2ZVo5?=
 =?utf-8?B?R0x0ME55TXFVZ0ZueUJoNTRhK1ArRndmZEJubElXTklETEdORTAwOC8xY1JG?=
 =?utf-8?B?cnRWdVdHclpZVlJUT3FHZGpWTFZUaWpUbkdjMWlPcnAwZkxIVHNxL0Z4MjRG?=
 =?utf-8?B?Y2FBY0hwWkU4Zk9Xcnk3RnIzNGFPZTQwSXRHNmNCK3RvRzl6QlNTbFpqRmJP?=
 =?utf-8?B?N0l0elZlTENsTEMzOVU3UU9XUnJORHdvRE1WZ2FMSVFiVys1QlpJemMrR09E?=
 =?utf-8?B?TnAzL0FzbXRoa0JwajB3SVJjZEZFenk1YVdhWTJuV1M3K2U4VGxsYzA4VE9t?=
 =?utf-8?B?WVI4Rlc2cE1BR1BKaXdzV0ZNL3RwTEhzWm1hNmFSbmJFOXMvT0I3LzFyV2JS?=
 =?utf-8?B?dHhNUkNhNFpIZXpUeGR0U1hmRkxJdnRWY05KZWU1Qmpyb2Y5TlNLWGhHUm0r?=
 =?utf-8?B?cDFUa2Z0NGVFYmNZWjIrTVJZYmtMcmVEblk4bU5saksrOWlXcUw0cmhHYWhx?=
 =?utf-8?B?d3dVTU5jQWRzQlY2SC9objlzdURjeFJNSkFxMXZMVVdkM2xNV2NDRDFPdnhE?=
 =?utf-8?B?U3AvckM4dXlBbWRidkYrd2twTGh1aFl0a1BnWXJ3MVdaYy9WY3Z5SzE5L0xB?=
 =?utf-8?B?bXd1TjRJV3gvREk3bHkxMUszZWhOeTBTRHpGc2NhK242d3l3aHJPNGFGVUt5?=
 =?utf-8?B?TWR0eFNjd1A3M3dTOTltZFhyazhkTUNlUVo3ZjRCaFM3aTlUMWFVN2t5SVhP?=
 =?utf-8?B?NnJlMlhQMEpmUGFxcFRXR1l3bk5sd0s4VXlzVFE0S3cvSURDL2luWUJhMm9C?=
 =?utf-8?B?U245Q1JaMnhmZUliR2ZqLzkzOGFJTlhqblpZQURrR0QyVlIxMUZLVXYvYzVM?=
 =?utf-8?B?Wjk0cnE0STJYL1JDK2hwc1FnWjF2emp6Znl3clRvRzM2MEVkS1ZnOTE5cWJq?=
 =?utf-8?B?NjhLVnhEODIzblZVWlE1N0ZPblZuTTg4eHBCN0JmbGdBK1ZKeTB6Qk41NHlG?=
 =?utf-8?B?a3dSQXlKYUh4M29TV2pYcHZtYkIybXJSWko1d2MyWDU5Q0RydWVTcDNjRTVu?=
 =?utf-8?B?aWJGdGRGSisvb1dBM0pBVVhlMUxYb1pJeDJsWnZDV2wxMzk5OFJBdkJaUU4w?=
 =?utf-8?B?a0M3cFJ4QS9SVHJ3ZzM3TjRmTkZ6YVF2dTR6YlVhUWh3SUJzdHFuRnlNdWhM?=
 =?utf-8?B?Sm9vUFJiM3BlRFY4dlQzbjdCNDJLeVR2dEJOQWRUNXFWM1ZGK3ZkdmZzdXFO?=
 =?utf-8?B?bW55aEhTQ1R3cTgwQ0RjZXpjdE9idDI0K1lFYXRwM0JNMkUwRXAzU3MwcE5Z?=
 =?utf-8?B?Q2FkV3JzVnN5a2JEN01jMzFvVHFKMzhYTkNKS3M5RjJYS2QxWjZRc2FCSVA1?=
 =?utf-8?B?ekRYUjFDcWZtN0sxalhpL2V0ZGFQeGFtS0dEdC9FSmg4OGh1R1BNVDJvTGRt?=
 =?utf-8?B?eW9jbjhQWFBRNE1MRkRzdzQ2K2c3M1QyTWIrOXdOUG9MaW9BWHE0ZitLRXM3?=
 =?utf-8?B?blNUY1dIRTZPQy9mNnpwNjJWWjZ2blRvTkp2WTJHT3oxL2tKMWxaUmhiZ2E4?=
 =?utf-8?B?ZkROQTkweUcycnU4b1N5ak1qUHNnRlgvaWphdEZHSnBwVHovZ21LbEhWOXNX?=
 =?utf-8?B?Um5WSXlUU3d0cTJJTDMyWURHdkx4Rk1saWh0eS9HR1lUN3lvMWZaTUczREI5?=
 =?utf-8?B?RGIyWE42OENaSjl2Ylo3QXI5YU9pL3RQcFhpZ3FxZ096UWhuSmpxcGpraTJo?=
 =?utf-8?B?R0xMNjBpeU1NbkkwZ1IzejBoOS9rZkxpd2UwZ2pieVJHeTA2Ukl6M0ExdGlL?=
 =?utf-8?B?S3J1ZDRudnR6dk9LSDF2WW1xVDdyTGh6K0owbzcvZzRMakJRaEJraFlzOGJK?=
 =?utf-8?B?ZlloTW8xV3p0UG1oU0tFZUZza3pvRzdnRHVEWDMyYThoVXF2WEhESXNsV1Zo?=
 =?utf-8?B?blVjWDBxR29mSm14YnRjNkhIVzc5L0VhSFI3dnpyUFNMSm9NQVBTRGVwQU5K?=
 =?utf-8?B?RVBOME5pcXpuTXp1OU9rRkV0QUdQblNoUHVCVUNtNUFOejBRRU1yaU9PK0xK?=
 =?utf-8?Q?PPsdVb3VtvIHUR8Zl0VV5oOm27sFk0eouVI9k?=
X-Exchange-RoutingPolicyChecked: DWaFglnCqetzAUlSLaRPzQnMVSK9Si4s0zRzrU+YkHHeYCg+Hz5FUZ7DxJFnkeWpCHE+dbRCsaEu7BY0K7vlSyUAZcRJlEfX4nylUPwPwysvj991tUdnSwOErc5WA21QSH0soknnHtMHS2cqpd51/OrkkD7i7zWM2CUV1qFeHPU+SstVIQpZ5qMy3NCRyHfZfVi2Tga5BXhbbEN8A0OXkucyRA3nwj50EN5yAuS3b4LZiis43fzQC5yM6iEvNgjJxTvsFxXNDnPVhcqWXBKvtwY3F5I+KfPZ3MS3GUo/8lxVva2XcBShAJ1J+xXusm7Sk96LZS7LUeoQ/3Po7sl9HQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e7b0bc7-4c8d-465d-b7bf-08df4f0dbe69
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:14:16.0946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wyec/i6tU6mYWjbyP5oTwLd5I8hqb2jcWfWwzvzeAgiFaNcEzR7SYadvxQrhK5kwZBUVlj8sIwKHKWGwAljL1nVv5IFnRUPlXa6SwUj5np0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5051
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 01:00:59AM +0000, Patchwork wrote:
>   Patch Details
>
>   Series:  Cleanup OA stream on PCI unbind/remove (rev10)                =
      =20
>   URL:     https://patchwork.freedesktop.org/series/177300/              =
      =20
>   State:   failure                                                       =
      =20
>   Details: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177300v10/inde=
x.html=20
>
>CI Bug Log - changes from xe-6226-15cdf8e9c94983183bcc93cfe2d778bfd18bf63f=
_FULL
>                            -> xe-pw-177300v10_FULL
>
>Summary
>
>   FAILURE
>
>   Serious unknown changes coming with xe-pw-177300v10_FULL absolutely nee=
d
>   to be
>   verified manually.
>
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-177300v10_FULL, please notify your bug team
>   (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in
>   CI.
>
>Participating hosts (3 -> 3)
>
>   No changes in participating hosts
>
>Possible new issues
>
>   Here are the unknown changes that may have been introduced in
>   xe-pw-177300v10_FULL:
>
>  IGT changes
>
>    Possible regressions
>
>     * igt@xe_exec_system_allocator@many-large-mmap-remap-ro-dontunmap-eoc=
heck:
>          * shard-bmg: NOTRUN -> ABORT

This looks unrelated:

<6>[  666.930270] Console: switching to colour dummy device 80x25
<7>[  666.930340] [IGT] kms_getfb: executing
<7>[  667.092523] [IGT] kms_getfb: starting subtest getfb-reject-nv12
<7>[  667.110649] [IGT] kms_getfb: finished subtest getfb-reject-nv12, SUCC=
ESS
<7>[  667.143161] [IGT] kms_getfb: exiting, ret=3D0
<6>[  667.159644] Console: switching to colour frame buffer device 240x67
<6>[  667.304818] Console: switching to colour dummy device 80x25
<7>[  667.304888] [IGT] xe_exec_balancer: executing
<7>[  667.341391] [IGT] xe_exec_balancer: starting subtest twice-cm-virtual=
-userptr-invalidate-race
<7>[  667.372615] [IGT] xe_exec_balancer: finished subtest twice-cm-virtual=
-userptr-invalidate-race, SUCCESS
<7>[  667.388363] [IGT] xe_exec_balancer: exiting, ret=3D0
<6>[  667.405260] Console: switching to colour frame buffer device 240x67
<6>[  667.510230] ------------[ cut here ]------------
<4>[  667.510244] xe 0000:03:00.0: [drm] Use count on domain AUDIO_PLAYBACK=
 is already zero
<4>[  667.510252] WARNING: drivers/gpu/drm/i915/display/intel_display_power=
.c:794 at __intel_display_power_put_domain+0x1d2/0x220 [xe], CPU#15: kworke=
r/u64:47/14988
<4>[  667.510776] Modules linked in: snd_hda_intel snd_hda_codec_intelhdmi =
snd_hda_codec_hdmi pmt_crashlog mei_lb mei_gsc_proxy mei_gsc mtd_intel_dg x=
e drm_gpuvm drm_gpusvm_helper drm_buddy gpu_sched drm_ttm_helper ttm drm_su=
balloc_helper drm_exec drm_display_helper cec rc_core drm_kunit_helpers i2c=
_algo_bit kunit overlay binfmt_misc intel_rapl_msr intel_rapl_common intel_=
uncore_frequency intel_uncore_frequency_common intel_tcc_cooling x86_pkg_te=
mp_thermal intel_powerclamp coretemp cmdlinepart hid_generic asus_nb_wmi as=
us_wmi spi_nor sparse_keymap mei_pxp mtd mei_hdcp wmi_bmof kvm_intel video =
kvm irqbypass aesni_intel r8169 gf128mul usbhid rapl hid nls_iso8859_1 real=
tek snd_intel_dspcfg phy_package intel_cstate snd_hda_codec phylink intel_p=
mc_core snd_hda_core pmt_telemetry snd_hwdep snd_pcm pmt_discovery pmt_clas=
s snd_timer intel_pmc_ssram_telemetry i2c_i801 mei_me intel_pmc_pwrm_teleme=
try snd i2c_mux spi_intel_pci soundcore acpi_pad i2c_smbus idma64 spi_intel=
 mei acpi_tad pinctrl_alderlake intel_vsec wmi dm_multipath msr
<4>[  667.511327]  nvme_fabrics fuse fsdev_dax efi_pstore autofs4 [last unl=
oaded: snd_hda_intel]
<4>[  667.511368] CPU: 15 UID: 0 PID: 14988 Comm: kworker/u64:47 Tainted: G=
 S   U       L      7.4.0-rc4-lgci-xe-xe-pw-177300v10-debug+ #1 PREEMPT(laz=
y)=20
<4>[  667.511384] Tainted: [S]=3DCPU_OUT_OF_SPEC, [U]=3DUSER, [L]=3DSOFTLOC=
KUP
<4>[  667.511390] Hardware name: ASUS System Product Name/PRIME Z790-P WIFI=
, BIOS 1825 10/09/2025
<4>[  667.511399] Workqueue: pm pm_runtime_work
<4>[  667.511419] RIP: 0010:__intel_display_power_put_domain+0x1da/0x220 [x=
e]
<4>[  667.511945] Code: 7f 08 48 8b 57 50 48 85 d2 75 03 48 8b 17 48 89 54 =
24 08 e8 38 3d 4c e1 48 89 c6 48 8d 3d 8e 58 1f 00 48 8b 54 24 08 4c 89 f1 =
<67> 48 0f b9 3a e9 7f fe ff ff 4c 89 ee 48 c7 c7 60 8f 04 a1 e8 4d
<4>[  667.511954] RSP: 0018:ffffc9000b777b70 EFLAGS: 00010246
<4>[  667.511968] RAX: ffffffffa1220caf RBX: ffff88810ee2a0b8 RCX: ffffffff=
a122a485
<4>[  667.511976] RDX: ffff888103f1cc90 RSI: ffffffffa1220caf RDI: ffffffff=
a100d060
<4>[  667.512010] RBP: ffffc9000b777bd0 R08: 0000000000000000 R09: 00000000=
00000000
<4>[  667.512019] R10: 0000000000000000 R11: 0000000000000000 R12: ffff8881=
0ee2a000
<4>[  667.512028] R13: 000000000000002e R14: ffffffffa122a485 R15: ffff8881=
0ee2a848
<4>[  667.512037] FS:  0000000000000000(0000) GS:ffff8888d5fc5000(0000) knl=
GS:0000000000000000
<4>[  667.512048] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
<4>[  667.512056] CR2: 000079bd531e63a4 CR3: 000000000384a002 CR4: 00000000=
00f72ef0
<4>[  667.512065] PKRU: 55555554
<4>[  667.512072] Call Trace:
<4>[  667.512079]  <TASK>
<4>[  667.512109]  intel_display_power_put+0x35/0x60 [xe]
<4>[  667.512681]  intel_audio_component_put_power+0x3e/0x70 [xe]
<4>[  667.513269]  snd_hdac_display_power+0x12b/0x1b0 [snd_hda_core]
<4>[  667.513312]  ? __pfx_pci_pm_runtime_suspend+0x10/0x10
<4>[  667.513328]  azx_runtime_suspend+0xc7/0x180 [snd_hda_intel]
<4>[  667.513352]  pci_pm_runtime_suspend+0x6a/0x1e0
<4>[  667.513371]  __rpm_callback+0x50/0x170
<4>[  667.513387]  ? __pfx_pci_pm_runtime_suspend+0x10/0x10
<4>[  667.513401]  rpm_callback+0x53/0x60
<4>[  667.513417]  rpm_suspend+0xf8/0x6a0
<4>[  667.513433]  ? _raw_spin_unlock_irqrestore+0x27/0x80
<4>[  667.513459]  ? rpm_idle+0x134/0x3b0
<4>[  667.513470]  ? __pfx_pci_pm_runtime_idle+0x10/0x10
<4>[  667.513481]  rpm_idle+0x26e/0x3b0
<4>[  667.513500]  pm_runtime_work+0xaf/0xf0
<4>[  667.513516]  process_one_work+0x2ad/0x890
<4>[  667.513555]  worker_thread+0x200/0x3f0
<4>[  667.513572]  ? __pfx_worker_thread+0x10/0x10
<4>[  667.513587]  kthread+0x113/0x150
<4>[  667.513599]  ? __pfx_kthread+0x10/0x10
<4>[  667.513616]  ret_from_fork+0x3bf/0x470
<4>[  667.513630]  ? __pfx_kthread+0x10/0x10
<4>[  667.513646]  ret_from_fork_asm+0x1a/0x30
<4>[  667.513690]  </TASK>
<4>[  667.513697] irq event stamp: 561555
<4>[  667.513704] hardirqs last  enabled at (561563): [<ffffffff814c0999>] =
__up_console_sem+0x79/0xa0
<4>[  667.513720] hardirqs last disabled at (561570): [<ffffffff814c097e>] =
__up_console_sem+0x5e/0xa0
<4>[  667.513733] softirqs last  enabled at (561372): [<ffffffff813dd4b6>] =
__irq_exit_rcu+0x116/0x1a0
<4>[  667.513749] softirqs last disabled at (561365): [<ffffffff813dd4b6>] =
__irq_exit_rcu+0x116/0x1a0
<4>[  667.513764] ---[ end trace 0000000000000000 ]---
<6>[  667.594398] Console: switching to colour dummy device 80x25
<7>[  667.594468] [IGT] xe_exec_system_allocator: executing
<7>[  667.715465] xe 0000:03:00.0: [drm:drm_pagemap_dev_unhold_work [drm_gp=
usvm_helper]] Releasing reference on provider device and module.
<7>[  667.716577] [IGT] xe_exec_system_allocator: starting subtest many-lar=
ge-mmap-remap-ro-dontunmap-eocheck
<7>[  669.843185] [IGT] xe_exec_system_allocator: finished subtest many-lar=
ge-mmap-remap-ro-dontunmap-eocheck, SUCCESS
<7>[  669.860381] [IGT] xe_exec_system_allocator: exiting, ret=3D0
<6>[  669.876510] Console: switching to colour frame buffer device 240x67
<7>[  684.286159] xe 0000:03:00.0: [drm:get_mc_temp [xe]] thermal data for =
group 0 val 0x2c2c292a
<7>[  684.286336] xe 0000:03:00.0: [drm:get_mc_temp [xe]] thermal data for =
group 1 val 0x2c2c2d2e

>
>    Warnings
>
>     * igt@xe_wedged@wedged-mode-toggle:
>          * shard-bmg: ABORT (Intel XE#9781) -> DMESG-WARN

This also seems related to audio

<3> [664.725442] xe 0000:03:00.0: [drm] *ERROR* audio power refcount 1 afte=
r unbind

Regards,
Umesh
>
>Known issues
>
...
