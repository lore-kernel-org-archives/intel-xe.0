Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BB6606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ULafk0Pa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27AC4112B89;
	Thu,  3 Dec 2026 20:07:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8F42112B89
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328415; x=1827864415;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=tAhjzG3Jci1zhFl0feKolgDOhvxW4EYlxPsplZ2EUek=;
 b=ULafk0PauwoEVN7OHSZ5yP53ftH9xziCxyFMSIBTYcfjwwt1mtcjApf+
 e3+9N2NzCKaZ3nnUxet/5iVzNRMdzcouVLJJK8l2+I61GrU7/n3idFjJH
 nt24A39eVW/eN6PGzgi9Bo2HdYHkVNM93Bl0PrDk6CypFU1Tw97O+fw4S
 YitkjMTFM9nCV7JR+XPH4jGrxQDaCeZTaHfFlw0o3j2URIpCApAztrsAp
 MrBmnPYAXxI7+jPSb+rvpntuVCPhwOMbw8U+4PilmxP+ucPdEynEXnV+2
 eGkLDfoz5XlYt0jkhm2u3K+qSzvrAKTOhOV9ECE56/oZsWd5nyroXybM3 A==;
X-CSE-ConnectionGUID: aLNkNYNPQH2StntCjbu/xg==
X-CSE-MsgGUID: YDub10VdRlehcMKzfcWtnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5200951"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5200951"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:06:55 -0800
X-CSE-ConnectionGUID: ONgppKZBSz2XU5zotPK/tg==
X-CSE-MsgGUID: OKIjQH2iSQGgctn//AKRAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14135372"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:06:55 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:06:55 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:06:55 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.43) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:06:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D8CyMN14nUcjyHk/5c+SFB6mH6PGtVjSjvUfnbuvYw+06c6YFr8SWtoZJtesO003UIoSiIQnRKqxZ5HcQ/ZUEfUmt2aZEBCD4yIfkWNTjIV9xX7l48803ISU39khPcTgkPfnNRUU8aSr7CICbq9EvcB2wciQq/u2l8B6GVqcsfM6iPkzhbeHKSpCtgIg3/In1BqHGJYM27uCVUfP4svrZbCzzHRF/5L4B5gDEpZAgBf6Q2grCar/O57/TDvmszjfE0sdLmHPx/U1+T16RzSMRvsbhJ/ImCXOyvWJt93duyJRxybmP2FGPZaUC2q0TevP/LT2W1El5RwoEWtEypRjgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tAhjzG3Jci1zhFl0feKolgDOhvxW4EYlxPsplZ2EUek=;
 b=JQEkbGpFnvf9s454od9ekc7qnrwaGUC4EE4XE7EuqaxEkcxwnYBBbbkB1FWB/mVSRNtaBZ4h1tWzUajBh9z44jYe2/X1UWwTUgxO+nqS+5r3sTv0Sx2QRTOMNb2DLR0moFKezsgblcs+VVkNFCniOy4MF2ukTbL+0Moc2j6650Vxpmc4YRbOY3Tee5zO72cXhmUqFUhucGHqk5UgZDgcudJEe1pdTVtJUGP/qLdjoqrN5IB+y4rzDiK1ynN/5XuFvdv3jj7EUWfmSZ5eYuT+0RowtgRQxD3UvmtIf31KJWOs3wf2yeroIDrB5N3lngGB7z4HePYFjZl3joPgHY8/BQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS3PR11MB9817.namprd11.prod.outlook.com (2603:10b6:8:365::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:06:51 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:06:50 +0000
Date: Thu, 3 Dec 2026 21:06:46 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Matt Atwood <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Satyanarayana K V P
 <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: Re: [PATCH v2 1/5] drm/xe: Don't allow disabling multi-queue on PF
Message-ID: <20261203200646.7rpwrjyoq62ej4uu@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
 <20261203181408.362175-2-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203181408.362175-2-piotr.piorkowski@intel.com>
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS3PR11MB9817:EE_
X-MS-Office365-Filtering-Correlation-Id: 901404e8-cf27-4ac9-0788-08df5178f7cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|4143699003|11063799006|261009223027099003|22082099003|260925021311599003|260925022911599003|260925021911599003|56012099006|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: SVDhqLslwjWwFORf2r+BCfdCP12Ct9hQ7sd3rVPcasKbh65r849ts3Cv4iV2Pm7DL/B6bEQ9ZsgmxMGmIjQKjh1LBYmZzXxPJDRI2wB+qwuKXlbizGaVp35VaBMKjZiI7+EBSp8Zp996eE5Vdg5eB9pxMCjqUwuh8IeWxEuVOxto2Ktcgm16OkQ8+JPH2R6tcO2tnCdVgMjCQYSK/NTedWrQUwAgedi0z9NMt2/CKuJEgTv5spX/riP3xori7r3evc1H9Sjj6PAbT6DhFc3drOEZY1UjbguHoOrv27tWFD8wmwOETpg0ld+jK8WOtCXGBDjyPwqtvGQzNFNhp3WdBvfBZOMlj7VnA8+hXYLtMQz7T9wusq6WxHq/wqZTuCToSdgl2jrlbOeoB6XUfR0PouYBxTMw1qdDz776CxDkHs3xpaeZp1dn4Ahy9CvQTP7Gt29bkE7GjKDaZBhrxYjOz2wARD8y0q4CBsXL5PzW/MHvEFUDeO81N5QFXULqwJ+7r2EydYoC0soyHuHYyIeAFyMBjHtcAo1rLki7M7Gpis0od0fEO76/fEvTPjwgSuax/CcbTOrgGsiMwWQpXtkb2v31m1ukenZK3aCSlLFhkoMMaelzaJ1lsGZgF1nBcyYOp+E9L2iiL3gJFY7hs5rv/8xyI/96wqlM4R4bx3EXImI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(4143699003)(11063799006)(261009223027099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b0lVMjM4aTdWUERIdmFYR2l5eHVXTG5PeHdjU2t2bEUyQ1NqT3piazV3L0ll?=
 =?utf-8?B?L0M3ejM0cE41QVdHTnEyRWU2dXd1TnpBSjlQbTNlNlU0eXl6WEVZS3JLMnBT?=
 =?utf-8?B?Yy9Zc3lOcFRHSW9Nek5iaFNHZFBaR3ArbkFHOEtDS1JWNUlKR1Y4bXM3OFlG?=
 =?utf-8?B?VkVSUVF3NkhiakZxSDNiUUF2S2hYby9FOXNtcmh1SGdHYlYzZlFEL05WcmdR?=
 =?utf-8?B?eUpzcjJOZGRxc1FYRExITGg5UjI0b0JHUEJqOGFoVDByRkpwaTA4V0JPa0dk?=
 =?utf-8?B?QzYwaU9vNVpkRHVTY1o4dElrVWhxUFZUbGwwTGRBbTBoTnRvL0E5Q1I1UXJG?=
 =?utf-8?B?UVQ4ZHcxRE1aVDNDeEUwM3JQQkUzaUdvdFJpeDVTa0NnM0tpTVc3dHRlN1My?=
 =?utf-8?B?RFh0WHdrZUpHVmJTL1ozYUV4WTR2eWxla1I5Y3R4SnU0bnc1dmoyV1g2TUJ0?=
 =?utf-8?B?bGJ2SklTelBtdlVSaW50QW14ZzBFUkVmODNmQTRlT2E2cGtKVm9zNmYvb05p?=
 =?utf-8?B?dDRNVkVkdmVGUWlqelYzZ0xDMWlwZEM0QVoxQVdFUm1CQlZ1V0pvdm5wQ24v?=
 =?utf-8?B?QWhRdUloRDlhelp3VjMzeU43SktSZWZZaG9MbFFTd3EyUkpKVmFXU1BHc2gw?=
 =?utf-8?B?blMyY0Npa2c1eW9Pb2Z5dHp6Q3Q1OGJGNm1KTjMvd2ZqVitISituS0xRUUli?=
 =?utf-8?B?TERiVXZZWnNXMDVjRGg1N1ZvRWFvL0lHWjNUZ3FKNW16UGI0dTVsdXFLdkdZ?=
 =?utf-8?B?WThXeWs0SWdoVXExUlNsU2l6WDhqajVIMVdNV2hMOXdjZUFTRzlvUStwa0s2?=
 =?utf-8?B?RG9vbklBcENJbzJhM00vWmpjYmgyMkFJV1FZdEVvZDBsdXpqaWRMZFFCQUk3?=
 =?utf-8?B?QWJtTC9DcTNVcklMb1B4S3VIeXg5Y1FCRStMQXM1Zm5tMHdrS3JhaXZNR09J?=
 =?utf-8?B?NjNuVm5FRUR5OXVOTXAvMG5xSkZUT0d1d3BpUlVnd1FBZDhXak9pVVJWSTR2?=
 =?utf-8?B?QmJITSt6TkhRSzhub3c5NnpraCtmckw4YTJNK3ozR1dZclNZNWtpSnk0N2dK?=
 =?utf-8?B?SVNBT0tNbVlJc0NjOS9KZHpqeGhvbkU5cVdUM1I5cVlsWGxNSmlGUzZ1ZU9z?=
 =?utf-8?B?VVp5VXI3MTduWW5laGd0cGlybXJtZHlpeWhJK3ljRjlFT0pBeHRiOFpxR0tN?=
 =?utf-8?B?TWR1Z0dVVlNCcmVnTFRvSmkyL0hKRVNXaXdYaytEQlZvS0FYVzFpaFR4cGpN?=
 =?utf-8?B?NmpjaGpuYUVubFp1OVhreWpkMS9zVndaZEZxZDB2STZ5VHZ5YmtmOVREbjNz?=
 =?utf-8?B?UCt3TEhNbUt2UE1lNXl3amprN2x0VGJsK0h2UkNrL2doYUpaeUdoYVpsdVFU?=
 =?utf-8?B?a045T3VNTHBCK3RRVGxqRWlWUTJCUjVUdURmWHo0ekpJeXBTS0NZMDl5aXls?=
 =?utf-8?B?dk41NWV1OFJNcEx1MjFGMm5nLy8rV3BsbmtQck1qMUlack5DQmVDNlluOFp5?=
 =?utf-8?B?SXpvWTBDR3ZGQnpNN3VuenV3U0Z0cTQ2MTBycGtFTE8xOTJoMjgrcE0weS84?=
 =?utf-8?B?QzJGbUdNM3h5elR1VjlzMjBUZDNCZWFxSG9nWmdQR1hiQ0ZtNUxoZDhZNTdr?=
 =?utf-8?B?WVZRT0Y4UFdianZRSTJuSE5lNjZBQTUzQ3NTTkcrMGZ0UnU5NUM3bE5OYVR3?=
 =?utf-8?B?ZXVZd21aaUhNeGdHNXFkRnAzWmpqbGhjaDZYalVQWGE2Sk9aK0RBL1h4MXZw?=
 =?utf-8?B?aitEV21HVitGWlRQQld4T2NoM3ZDRGV4eFpSRVlSUElPYkdXaGtJczhBSjgw?=
 =?utf-8?B?RWZraUppL25veGdDQUszK2pRTmdmK05RQlpUQ1FhYWdaL21MVGFGVTRnYld3?=
 =?utf-8?B?UHJLMDRSblJOalI5RzR1R0p6SzkxS3JWOFBtdHVIMlcySnV0ZGcyd1pZRWJv?=
 =?utf-8?B?RW50SEt4WElSTk1sQlRqMERmNW9CVm1KTnlHT2dVZlNQemFoRUdUSEgvaTFV?=
 =?utf-8?B?L0NwTE0vK2hsbzlWdjdQOWFBckxYR1ZBemt0NnZmZXdmUFFNSER4TGRhazVL?=
 =?utf-8?B?cEtBOUFNZEttTHpDVnBSczlFcWlRaG1FQ3NvVFVKMnlZUUVHZlpFeUpRcDdN?=
 =?utf-8?B?dGUrVG5HdFBOajRuSWhUV1lyTEZKZmlaYWF4U2VtaGVGMnZ5NHZ2eTFpdkxv?=
 =?utf-8?B?eVk3VjNYODNOT1Q4VlpkVWJlNXFMTVphVW5OYXNMdXo2ZEV3SGxVQkxpbGFU?=
 =?utf-8?B?enlZUDFobnp5YWlhdEpUNWJTRmNvTTVBa1hiREtoUUl2ZzZLMFZXa2lCZ01l?=
 =?utf-8?B?T3NlSDRJVDRIaVA3Tm9VWXhsaER0OTdiZXhzVHd1RFloazRwL1V6RTA0eTJT?=
 =?utf-8?Q?z+Oqy8Wh5EwIu8Xk=3D?=
X-Exchange-RoutingPolicyChecked: n+NTPXirZfrxRu6G9FXJS/KyvhUAGiY0BwtVxDFlEoWAyUcJ5Qi/8GLBi6IipSfkyLVyluOkf4kbjlld7rI9ClkAaElpx05C0Y56q+IM38R0m5hgvIp/Ho/KDYSjgRfc+JDmR1CJ5AyfbfP4iCCCTHDryDOlTl2JEUXaOslD28CWAtKvkbh7/0OtIN8Cnc/5SksRPzNVrkRqP/qIspRUMQqsr81WKbQwmqxw3twuQoqNiOPxwZU2bIViC4DFodRHgj97rRfQeP6ZQcpX8V3Pv/zEkNHe5ovw1TXq4Lw7Zb93FNigGF0LAbAsnv+iGoqmcAXwu+RTnktBRS2wKZWoaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 901404e8-cf27-4ac9-0788-08df5178f7cd
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:06:50.7700 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ggP8sqjaOng2643j9YnTEDoo04slwq4ecYVdYEWg5jYIMGN4+KIeaGTrXVXvNyYxt31JbileHfwn2oI90OPJupTo6Onn63iXFBtvORSeVh4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9817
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Piórkowski, Piotr <piotr.piorkowski@intel.com> wrote on czw [2026-gru-03 19:14:04 +0100]:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> Multi-queue can be disabled via configfs. On an SR-IOV PF this also
> disables it in the GuC, which is shared with the VFs. Each VF has its
> own configfs setting and may still expect multi-queue to be available.
> The PF also has to prepare the VF resources needed by multi-queue, like
> the GGTT layout required by Wa_14028597154, and it skips that when
> multi-queue is disabled on the PF.
> 
> Fail the probe if multi-queue is disabled on a PF that supports it and
> tell the user to disable SR-IOV (sriov/max_vfs=0) first. Disabling
> multi-queue on native and on a VF works as before.

This patch, as it is, is garbage - but it seems there's a way for VF to realize
that MQ is disabled - I'll implement it in correct way

Thanks
Piotr
> 
> Cc: Matt Atwood <matthew.s.atwood@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> Cc: Varun Gupta <varun.gupta@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_configfs.c | 6 ++++++
>  drivers/gpu/drm/xe/xe_pci.c      | 6 ++++++
>  2 files changed, 12 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..9ad07ee4f58e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -139,6 +139,12 @@
>   *
>   *	# echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_multi_queue
>   *
> + * Multi-queue can't be disabled on an SR-IOV PF, because the GuC is shared with
> + * the VFs and each VF decides on its own whether it uses multi-queue. Setting 0
> + * on a PF makes the probe fail. To disable multi-queue on such a device,
> + * disable SR-IOV first, e.g. with ``sriov/max_vfs`` set to 0, so the device
> + * runs as native.
> + *
>   * This attribute can only be set before binding to the device.
>   *
>   * PSMI
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 0c6bc82d917b..1a457b3f8d25 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -931,6 +931,12 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
>  		!(GRAPHICS_VERx100(xe) == 3510 && xe->info.step.graphics < STEP_B0);
>  	gt->info.multi_queue_engine_class_mask = graphics_desc->multi_queue_engine_class_mask;
>  	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
> +		/* GuC is shared with VFs and PF must prepare their multi-queue resources */
> +		if (IS_SRIOV_PF(xe) && gt->info.multi_queue_engine_class_mask) {
> +			xe_gt_err(gt, "Can't disable multi-queue in SR-IOV PF mode, disable SR-IOV first (sriov/max_vfs=0)!\n");
> +			return ERR_PTR(-ENODEV);
> +		}
> +
>  		xe_gt_info(gt, "Multi-queue disabled via configfs\n");
>  		gt->info.multi_queue_engine_class_mask = 0;
>  	}
> -- 
> 2.34.1
> 

-- 
