Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A310606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ckMKWj6e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE13110ED8B;
	Wed, 16 Dec 2026 13:11:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 650F310ED8B
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797426715; x=1828962715;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:content-transfer-encoding:mime-version;
 bh=ckyPAuKJ5La2p69W2vgeHEipY9JC1TVI3RMG+mD9Nyc=;
 b=ckMKWj6eQ7K85mJ5MRq8sB1MCJItFBWoN02ZlfVZ6cZs0nafYBssGSiz
 IfV680wRg0bI3auGC0BXWgSs4ESTS+DZL7Ny5+VTT4HY9shv2cvUqX7mi
 dXmhkMWLIOIIgo6rwjiz2AlZ5agZTZ1ICoDwrJGbOOJsH0/xweDL6sr42
 Vsh0DLCJyDljDcB6HY1v8mkoFBhYjo3fnJQaa5liyvRsgMc/juLAmqLAF
 cAYbDwZ+VVQLvmOB3lVcv9Xu+v850MqT4TaqahkG3R1eZBAI7J40YiE5A
 05iZoTAWGaBIYekkNbAVZX2LIJJX/Mjmtg99znpbnFi06QrJ07OKthwGd Q==;
X-CSE-ConnectionGUID: 4Imc00B+Qh6/Pl9ItrJwIQ==
X-CSE-MsgGUID: ov2pwj03QPeAQENyPv7QGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6456998"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6456998"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:11:55 -0800
X-CSE-ConnectionGUID: So5bqeZAThW8MHbGVuXzWA==
X-CSE-MsgGUID: KzKjJMOrRCaA5rIJF1yQZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17843421"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:11:53 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:11:53 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:11:53 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.66)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:11:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EzxxzEFEJWJKDuf9iArEBDkwlrs9bLHTQ7MvG+okONN/0thlSK7QOQDXhDKXtMQbVVWGGE6iUXSioiSySCy4artRM7DdMugZVLY5p0IBmPWMXWyUlKQUd5r1UOec87wpCfYgtfhVD6wr5Dgi+RtEkwl7tzODJX0sEbUePz3YDxB+Az23lHPmuDEkkpNSmwJw8Wbo+/CIIbliHUVSzozw4mfnkIldO30WR34iC8o7ykT1oSFCNecHYknXNz/mVUWa+33XnQu7AR1CWrzCy4tH11/GAffNXQXytCaKoVqeHlmtjd4/44zLbZAMTK4jIgggkqq9FCfqMJ5cTVPfjgLECw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ckyPAuKJ5La2p69W2vgeHEipY9JC1TVI3RMG+mD9Nyc=;
 b=PtSDLboj0090050Yn6MpHsILpZIub6lo9LFEfEMMT8cCi0oX2dAQ83Nt57g0q6rqL1KOWDZZPdQ3f35HzpuXdc0cb5hFckQuyNezay3pNVpsXAT6uN5x4y0FIpEtz3pvUgKtI+e1a3j6CLKWXLNfuR0DUUHHR9rxv1/0YARDEbeXnqM5KyijYricKN0EIZPeg4MXThWohbojDjPCIbk0q0kUHSk0/koEesb2zpr/ZQsAey5mPZTHJKLF5fPtPNBqsKlKRpmU5w9MQdlyt7golpu6wwr2KwON27TjDqING8993qHGYXD9kGRlMNTWHriW43m6jVZdk+/NHkI5rwNP9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by MW4PR11MB6861.namprd11.prod.outlook.com (2603:10b6:303:213::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:11:49 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 13:11:49 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: <sashiko-reviews@lists.linux.dev>, Pallavi Mishra
 <pallavi.mishra@intel.com>, <intel-xe@lists.freedesktop.org>
CC: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: Re: [PATCH v5 1/1] drm/xe: Read GMD_ID only once
In-Reply-To: <sashiko-outbox-257412@kernel.org>
References: <20261208201619.168159-1-pallavi.mishra@intel.com>
 <20261208201619.168159-2-pallavi.mishra@intel.com>
 <sashiko-outbox-257412@kernel.org>
Date: Wed, 16 Dec 2026 10:11:45 -0300
Message-ID: <8733rxid4e.fsf@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SJ0PR13CA0168.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::23) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|MW4PR11MB6861:EE_
X-MS-Office365-Filtering-Correlation-Id: 75d2ca24-02ac-46b0-1274-08df5b76251b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Xk0VGFpoEIeH2XB3jqZ66bW5fNGgIDdmxACsAywfVVyLO4KQAKvYqyZWHhyy+5LNR8sIDVgG2LxDxX0rvghQ3SmhLdDgKnBETATJ8fbyrTcbqg9W299eluryR8WverXjgB9yjEjMkVyhIxT38spgmRKztiJoTLNOX20xxuT1t9e+o7NA4eyN7KudXt7qDpARl/2+zmvM6rSI80eHRYSO/W5wOBywIEZOL/ZRDAL4iOb4GPaniqdQP0yk3TdRJy3eGPQH88C4U2ckF9qHWAr6nBC5ZKg8DPDmSswPFcfYYgQRYQWUqJi2GmZPz+zbkAvlZ40Vz0VmoLB5upEPIsJpMu1F3Qcs8X5xRc2Fz//sXHrZtnhJnMiNvrMydID2RXCDY+sEaq9ZG7ytjbjvsL/0icSL61YuVSQD40Olb0zTmtgcKKqiw3XerfxnVDMS8AIEIickCQ4Gocoqi1Zn1cOm+OaHHuPyLJ/6srqtOOwzV2B0OR08RVr6x/nUKnEGNuU347Mf2exCXHbIfPxRBoQLnmwF2ggpRUobGmJVNREytJ/6Q2AYXb0K+qHrz77cWaPQQ3iXPvJFqd45F7II2DrqvwgCnE0PZgg6Q7JY9Y1E6OM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5095.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWhJRmcrWWxQNm93d0JyQXVick9Nd2R5ejAwbWJnNHFEdFRrTkREeG1RM1RD?=
 =?utf-8?B?aEdYTHEwVFZ5VUpXVi93bFZrRldDUGdxcVU0THFCZ2grTjhISlZYTzNncmVJ?=
 =?utf-8?B?U0dBejY4dU9kdXdkQTBHZEg3NzJVUS8xZkplMEJianMzUGZEb3dxNllueUpo?=
 =?utf-8?B?SkdKaUQ0Vk5aaG4wbU1nR08yV2R4dWkydGRqaGVBU3NKUG5paGpUTzhUSG9v?=
 =?utf-8?B?YVcyck5DRE9zd1NORlZ4WVRGOXAybjN1dWJZdER6ZFNhLzJ2Q0QyY1NWbG5H?=
 =?utf-8?B?a1RBWlN0QnkyVHFlNDAwcGZ0bWZmWUdSY2pCNmw5MHN5MUovV01YU2lHWGM3?=
 =?utf-8?B?QVB6L0tTS21lWXd5QU5LR29yaVJKRTNLV1JiUWx4K25ZOHovVXBNMzBzSFBi?=
 =?utf-8?B?bUlacEZBcUFZYnNVazcwOGRUcFJqVXVtTWZiTTdZQVdaVHcyK3pmMElSYm10?=
 =?utf-8?B?ekRWUGdacGlkMGR0SzdVZWpNT2QxeFk2WCt0T2VTUmc1VTZUblNDNkU0Tzhm?=
 =?utf-8?B?anJ2dFZ2ZkQybmU3c0pIUEtvYTlZUFMzcDZxRHlTRTNnV3prWjJmd0JQcWt0?=
 =?utf-8?B?d3RoNmhiWmRQc0RrQTcwYUhUMmQ2RWNURkEwSGY4Slh6TXVTSGlxdnlQZC95?=
 =?utf-8?B?Z3FvcGNSQjkwcDlmbkE5OVp3NE16Q2lCYU5YY2lteGptUlFodnZEcHdnNXRm?=
 =?utf-8?B?M3gvY0JLS29JV1VoMVVXczJvdUhjNG91MncvNWxKM3ZDenhRY1VZNzVGWUV2?=
 =?utf-8?B?NEp0MmtCUWNFc3BHb1k5Q2xBZGYybWdaTHVtU0lCbWpMUG9DNHdtTWZMUEF1?=
 =?utf-8?B?M2VUbkVYQ2JGZngram00QUg5ellOeFRzRXdHUU9pWFJvcWRKeWJmdERFemdt?=
 =?utf-8?B?QmlCYmdCeUJqVVIxcmM1TmJYeFg4bUVMUkkzc0wzZ1J1eVI2U1VOVkFTcG5C?=
 =?utf-8?B?OWM3K2VoOWRzemRTRHpkM083ZHhGZG1VNmJMT3RLWXNLZjU2NFhxbWNsZ2Vt?=
 =?utf-8?B?cVFrbXd1Sng4a1l6SmtuRVlXbXArNGVoamhmY2UzSUZCRWlsZlRSL0djVzBC?=
 =?utf-8?B?aDNHUGdQUVlYbS9FRXZPS3gxT1orSHBEM0ZOWDhLVk9uQ2NySkJuM2J4TFlJ?=
 =?utf-8?B?c2dBcmVRNjRMVHUva3dKTTFtcEVyZVAyZldNaXBFNmVDajZhZlhhVzJSdW5m?=
 =?utf-8?B?SzRYWEF6RmNKMHV3dVh1WExVUGdBTE9wYkFNbUkxS0s1RDA0STV2WXJRNTN5?=
 =?utf-8?B?ZUQ2bU10ckV6QkhhSHM3cVFCc0JRa2xHM2VPbDgrREdEV05YV0tyWUU3b2x5?=
 =?utf-8?B?SGJzVWZsbFZ2bzQ4bUQ1a1RWYmJxb0s1TTVnYm9iOEVnY2hNcnc3VG5jMEY3?=
 =?utf-8?B?dGJhcHBSRVorRlR5cVZqcjZUWnJMcVllSWdzVFR0Ui9pVExzbmFudytjbnRo?=
 =?utf-8?B?RTNnNTN3cEFYUVVyU1pWd2puRlMxekx1aWZJT3BLZ0pDSVhKWncrL3VaUERV?=
 =?utf-8?B?YlRtalppeGRIc29yRkc0MmNXdm9HVlFnTkV0KzZwelNodzlkbGRhdE9uYmpl?=
 =?utf-8?B?VjBkazYvdW9aMVhNTkZYc3FSQWNHeHFTdE5CNWdpM25OOHpqQzJCVzFVMzhi?=
 =?utf-8?B?T3hLQThQMXZIalZFdmpldS91M21XQS9ka05RQlEwMmNEWEwvTTA1dit5RzFt?=
 =?utf-8?B?VzNub3ZZOEtIUjBRQ0tPbXA1dWZHcTF6M25mVGU4dE9BUzQrVXM4TnhoVjFD?=
 =?utf-8?B?RWNXUVo3YXFGUVR6UytaNy9BWnVOZGd3U3dzQ3RTb2tnU1dFNkdCSGtNb3cw?=
 =?utf-8?B?SGJoRitSVkZZeDk1TFdpdit1V3BkV3pISEhmWW80eGVpU3U4Qm8vdFk3cFFo?=
 =?utf-8?B?K0RORG9HMnRwYUhJRlMyVmh6aStpYmFydmQrT0RBbDZGd0pleEpPYWYyQVVB?=
 =?utf-8?B?S3lmaGlvNVJBWEplWDhTUkpyWHpQRitDckV6WEZZUjZWdVNpV1Y1QmNsbkcw?=
 =?utf-8?B?QmdyalZSeFMySThSNWFoWEdBZS9mUzZRdGVvMHk2VXEzV21tbVJ1UE5zV0xK?=
 =?utf-8?B?S2o0WUdQOUtLazZZY0lBOGU3amRDNmV6ZFJtTVplMDhWalc1eU1LaFpOS2Uw?=
 =?utf-8?B?djJDakRTd3VCbGtId0xGVjRNRzV4Vkpacng1TVpUQkVNNXhhd05hUGdLYUwy?=
 =?utf-8?B?TG5NNlh5Q0ZNTUlCMllKTXo2L2J6QkhZck9ldjBiN3NadllLOVVoZDFPTmhV?=
 =?utf-8?B?RVNhY0YxN2c3WkZxbXIzbDlvdHVjKzkxRXo2YW43OTVEL3dPcTU4dkE0cHpU?=
 =?utf-8?B?aWZrNmFDTnVJKzZMaWw3M2dqbWVlb1VwSUNTRkt1bDNyUzB4U2kzZz09?=
X-Exchange-RoutingPolicyChecked: VnYfEFO9dhcW+z+tzYxLYorrnQjnGqIcd8wO3c0CaKaCIv+tH0TpRAmAFDGncba0LVzBtsuJGngYMuik4lgzkAvFG8xldmrG4N1HdJYoGRzWGp8lM8RfRBV6+K7Q3xOhST2tJnpAvOccB9ay1nCHiayn2/lKoTsB/w3xkyWg8Kt/tyRg/Jq/ysv57RrP4tq/8+ZF0VXRE7n+X12fXOSgP9iTczT/hNRrTfgqxzpBE8LUv96GsAa3Vy17WkeSPb1DEFtkPnuf2E6YFAgBdG/xvCG+N1otiEKnWAun8afyt8S83Ez6thKECRbWKQ/O0DDpb2lb8tbifn+SiAStGzpxdw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d2ca24-02ac-46b0-1274-08df5b76251b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:11:49.8211 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7p8XvtJK/GD8AFBgzPCqDtwISHnMV+HMeigfkmfTxCH7hfqpkfdFWRt97zN7IiGXcpY4SnLD3BTUMH199dmyTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6861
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe: SR-IOV VF still re-queries GMD_ID in
>   xe_gt_sriov_vf_query_config()
> --
>
> commit 0911a62e7eabad93a51bc511eec428f2ae4daf22
> Author: Pallavi Mishra <pallavi.mishra@intel.com>
>
> drm/xe: Read GMD_ID only once
>
> This commit saves the raw GMD_ID register value read during IP probing in=
to
> gt->info.gmdid when allocating primary and media GTs, and removes the ext=
ra
> GMD_ID MMIO reads in gt_init_with_gt_forcewake() and
> xe_guc_using_main_gamctrl_queues().
>
>> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
>> index 9622d7e5ff1c5..3e642a52a90ce 100644
>> --- a/drivers/gpu/drm/xe/xe_pci.c
>> +++ b/drivers/gpu/drm/xe/xe_pci.c
>> @@ -631,7 +631,8 @@ enum xe_gmdid_type {
>>  	GMDID_MEDIA
>>  };
>> =20
>> -static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u3=
2 *ver, u32 *revid)
>> +static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type,
>> +		      u32 *ver, u32 *revid, u32 *raw)
>>  {
>>  	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
>>  	struct xe_reg gmdid_reg =3D GMD_ID;
>
> [ ... ]
>
>> @@ -693,6 +694,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
gmdid_type type, u32 *ver, u
>>  		val =3D xe_mmio_read32(mmio, gmdid_reg);
>>  	}
>> =20
>> +	*raw =3D val;
>>  	*ver =3D REG_FIELD_GET(GMD_ID_ARCH_MASK, val) * 100 + REG_FIELD_GET(GM=
D_ID_RELEASE_MASK, val);
>>  	*revid =3D REG_FIELD_GET(GMD_ID_REVID, val);
>
> [Severity: Low]
> Should SR-IOV VF also stop re-querying GMD_ID in
> xe_gt_sriov_vf_query_config()?
>
> On VFs, read_gmdid() already queries GMD_ID via xe_gt_sriov_vf_gmdid(), b=
ut
> xe_gt_sriov_vf_query_config() (called on VF GT init and post-migration
> fixups) still runs vf_cache_gmdid(), issuing a duplicate GuC MMIO query p=
er
> GT to populate gt->sriov.vf.runtime.gmdid.
>
> Its only reader is the GMD_ID.addr check in xe_gt_sriov_vf_read32(), whic=
h
> has no remaining VF callers.  Commit 9081f8ca2713 ("drm/xe/vf: Cache valu=
e of
> the GMDID register") added this cache because GTs were not allocated at p=
robe,
> so vf_cache_gmdid() and runtime.gmdid can now be removed.

This could come as a follow-up change.

--
Gustavo Sousa

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208201619.16=
8159-1-pallavi.mishra@intel.com?part=3D1
