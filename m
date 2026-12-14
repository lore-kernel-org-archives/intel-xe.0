Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0354606A68D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dwvkDijY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A69F710F6E0;
	Mon, 14 Dec 2026 14:49:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A8D810F6E5
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 14:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797259780; x=1828795780;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=2Iq7uxOM0TcPEF+Q+HZAbKhOEKgND9znh7QZVZwezfM=;
 b=dwvkDijYOp0HKPx/t2mSOpBQjTkdf7RW21ASleBJcMc8HFm2Oc1m1SAX
 BJs9vSY3++EiWUsnbKiD1qJ10gqIDLP/FngfwQ4yuY5CoJJ+YRkzLIYSe
 iY/Cd3lKp7iC4BIoHghbFEGibrtXxSY6nqYw0ps8QxBbIXqdf1Pq9Bzf5
 FbdkzknbYC9p6ykhGYji53U617ZL60r4ywh5ZnzstrQjfXnEKqYRx8QsY
 z9in/O0QrX6CNaPSpA2I9hvzdU07woo42aocgYuhmkprSWQsEilWp1mwK
 1Lbk9BlixPcufaIr0TvoJUT3M2Y8Z075hXkILp6+heDSK7mo66qVtmOu/ Q==;
X-CSE-ConnectionGUID: 0e4xP1+bTXO+HMMxalipUg==
X-CSE-MsgGUID: kaj2JdLTSuS/HKtafkGCgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6300653"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6300653"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:49:40 -0800
X-CSE-ConnectionGUID: W2Bxe0eDSIqUaxQJHJynWw==
X-CSE-MsgGUID: R+QV6lwSR1qGsY7eSNDMWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16573188"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:49:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:49:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:49:39 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.55) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:49:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aRDwaBhmp1yWvOyMTq/1FLS7mvehXZ8HopMjPStaqgnI8pcFf5bhqBY1GRUTdFVTbTvAEIMiwzGvx7RIcPyBbcXnK4lR9XeHeXm+f80bGD9L++AIFDr5D+erHqYCun55bLWlUZcm8dYEeEUXuFYun7Vdh6mh8u8mrpaWUs3r7G0yNe31+C5HnogNvFm5ir9hpvFZpSokVlr0Dgl0ngu+dm2ZjEnmMW9XXTBJaXHvQpWe3ejIYM1SlHP2JqkQ7qCr9EoRMJ/i5Ypv5claWLMJU+Ii5rcmvYLBJxkSG62ByF0zI8VP3+fVISZfEFrhjLepNRVnPnHeWV4AzBriyaqC2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Iq7uxOM0TcPEF+Q+HZAbKhOEKgND9znh7QZVZwezfM=;
 b=USflLKwR8w5CaHrA8LK5E2F7+z+w1BxU/oZu+U88GEbQR7L0T21vm07nt2SEKY+uf2nc8XPNFgekvAUyt/D4IVhPcsIfKxao9O232ssnj5fRBI9hBapitGmF9h4N3/5GRdKjQ0uM+LjrubVuEPGEJWJTRKPNEmeY5n/JO77Cn8a64EHqLptUsLk5RxIjUuR1Qc5PPJP1lCiAsPZXkuHPIeL0vO+HIAGKQhGOI5aifpx7zYiQb0c9Nz388c08DVmT5QhkD/CxImJJtCE3yQuCDp6Ybq0YTUgwx5Wj2gc6dOZ1Mkn680SAzMhLCUnVSmpBKA+eHxfZUxSaRL4Ndbea1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW5PR11MB5858.namprd11.prod.outlook.com (2603:10b6:303:193::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:49:35 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 14:49:35 +0000
Date: Mon, 14 Dec 2026 15:49:29 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 6/7] drm/xe/abi: Add VF2PF_PAGE_OFFLINE_DONE relay action
 definitions
Message-ID: <20261214144929.pzrlwcwf7x6hmgcx@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-7-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211101318.3556727-7-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL2P290CA0010.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::8)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW5PR11MB5858:EE_
X-MS-Office365-Filtering-Correlation-Id: 00803723-bc42-4402-91a9-08df59f17872
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: UeKO7ig7ZnrOeE5HUsybZ4QygPDGq5tmDttMuG7/2iCW8hkTIzQSPyscJlVr3XjIGyigh3CZ2LlsUlyh0wGTD4AgmI9kHZ/lzZZun8VTxvwQSkc2oHX0W5YLSvm84/OOUYZIoKETqKuOk7McHff7e34cHuvdNGIEvZprRYSEJ2yvwUGgavyIVN0DN1f/MmEEsWPiuYf5cSB+fqjeBmlhecVASZICwnpwDqjwKHhNLAGC1ZNaMBrOQLUEytmAWWLHCA/UDQseyOkPa30jTmUW2PQFb6Ccuq1Ff5APBaK8ZBjq3OPqdixNtU2ZWc5uXtV90NKeP8MwdSsTxi2hKgPDB+o4r+RX3nuHS8ijq54qU2+tF/uq7BsAwTPG6XMEG4RD0sT8HS7i8myFslliMKj9wq8knSIAUbeM/rpgucvuK4S7wFSrq4/pA0Sw5DdIhWIxgSZWS3MZwbF8LhiSpmgAgL3E+tbH7SMIKCc6YM6dzG0r98bbts4f4cvfXlu/uY93ndmGutizxbZgUsY1CPaBwE/oCXLSlRy4DRSkjEQPKF2Ikz0gC9nVb8giGlxYEfgyuc/3JSzGqUHtnGfj7ZM6emU5501UMggB7ndJxcqjX/uFqv7vYpnC/pRQGVyJanSe6OhJ0exiwYuig6DZ8CWr2atQWJmQHCocR7AI0PcJodo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHlXbWc3VWtDTkFnNGlTZkxaNXFhaER5czExZk5rQXZyMFF1N21SNkRtWXVh?=
 =?utf-8?B?akZGWGdWZUdMZG8xdDE0UVNCUDg4clBBUUxxUXZENlQ0eWx6UkhkdWZRbWE4?=
 =?utf-8?B?TWNyVGdnSmhlOG9MckpWNDVWUU9Sc0xoQ0VoK3FQY29IWlMzc05Velp6cjkw?=
 =?utf-8?B?eUhLYnNYQTdORFpwNmZCQkI2cGYzNmJDR1RnU3RGeUx1WVJ4b0ZqNmE5TTdC?=
 =?utf-8?B?dk84R014MkZDcWJhQktRMC9GdDRFU2xKaXI5a0M2cU1WZlZGT3NxYXJTa2FM?=
 =?utf-8?B?bzFOcDBZNWNuTFJoWW5iWXZHU283dDV1WXUvMVZIbkpRTXh2K3NUM1RtODNr?=
 =?utf-8?B?cGt2QjZHWEZiZmJ3dzMyRUd6dEgxSWtoeHdYYXBWMS91Mysza1dHY0VkZWdw?=
 =?utf-8?B?azRvWWUvdk4wai9kbGZQUUFJeHFPRWhOcFJ0aXNFUTRhSzNrNDNZek90UmF0?=
 =?utf-8?B?NklQbFpZVTJVTFlWdUlkZFg4SFJraU5tZUVJRi9UYThjcGxRZ2lXeVdWU3Zu?=
 =?utf-8?B?UTQ5QlMwS2RXb1VneEdmVDFoMUlGRjJNYllPMDRCeUlXemFoblBoTGRtWkdP?=
 =?utf-8?B?U0o2Ym1FWFdoYjBVOFdNYmE0cnR3SzJ5VkV3T2tJNklESTZEaXhZY0RtNDUy?=
 =?utf-8?B?RHIyMTVCeGxidWVocEs1SmxIam9Ma3RrNkZmNU5VcW00UFNHZjFhM1QxTE1a?=
 =?utf-8?B?K0VPNUZ6cnNDM01iNFhqc3h0K3RDNUgzeHdEbmRWbFNMS2QvSCswM2VtSU5i?=
 =?utf-8?B?YVd4bFBmc1BmRWxrZHRIZTlsZWI5UjRYaHIvTVpLWnRtVXJvREdQTWJKc09U?=
 =?utf-8?B?WUZlL0pCTm83eWtQNG1FRUlmblJvN2pWbFZxMTcyNjZzQlRyNGZYT2owTnZp?=
 =?utf-8?B?TVhvYytTUmlPMUUwa3Z5cDVsZnEvQTdSTlBDaFFZR1BBbklZN1JUcEVqNGVt?=
 =?utf-8?B?bHBSdTlMRVVtZ2Y2Qml1WTliSHdzS0I3RlBnUFRJb2M1MHJnc2ZySWVaaW5n?=
 =?utf-8?B?cVBkZGlidEs0TDl5YjZYd1N3TW0xZGdSalAwYVpoQUIxdGIrai82b2o3aFBp?=
 =?utf-8?B?Z1VMeWhGbHRkQkxBUmd4ai9HbkdGY0xFWStRRW9BWm15WitlRmppOHdSRXdG?=
 =?utf-8?B?TVlqbXNCdmx2MUVyeUcrMWw5RkRqOGdWZWEyZkI2anZUV2ZneGtVZGFJVm8w?=
 =?utf-8?B?eWN0SXAzN1g2YkQ4OWxPWnYyczMvOEl6aHJXT2NnRGZFbUxIeEdBeEQrUHFM?=
 =?utf-8?B?OC9vYVY3TFlrTmc3WG5ESXJuYUJnVWNsbzdIbE53TmNHUXRLZjB4MXU2a0ht?=
 =?utf-8?B?SXc2ejRKd3Z2OXpaZkppZFZOM2RNVmNWVnRTdmlOYTlZZjNGcG05eVpPR05O?=
 =?utf-8?B?RysxTnJORCtZUXMxeWgvVml3ZHJhT2wxYng0M2ROeXo0K2tXRFkzQkh3WjU0?=
 =?utf-8?B?WWVFUUc3cmFHQ3Zwc1RJbVpmcys5VEZEdjVralB5Q2hIU2poVkZZbTFjdW1m?=
 =?utf-8?B?bC9oNFBjMTF3VGxqNjVranp6ci9IQ0MyWkt1RVlscVBrdXRVemErRTJKNUFJ?=
 =?utf-8?B?VXc0dlExNy9HZFhjdEROVFJJR0FkY29KWStpVm15dXBnTWtzZGxyYXNsOVc3?=
 =?utf-8?B?REUrTlZsUDl3ZDRWUWxqcitTNjdZZHg3MHlZc2VYZ0ZRdHlhc01kdFZ2WnNJ?=
 =?utf-8?B?bWZJU0dzblY0d1pnS3Jmb0xxVHNxRG96SzZsckdsbkJtOHVCWTBXRmd5M0pl?=
 =?utf-8?B?QzRZYk5OTVdqQjAwMmtVbjZQdE53SXNMRTFWYVFlY3d5dy9JS2N2OG1Od0E2?=
 =?utf-8?B?ak1DTEIrdUtyRDB1cHByMHlWbUg3ZjdlcE1lSUIxVDlzQ3hYV1RyLzZhYmJG?=
 =?utf-8?B?a2xCNTJBMnpjaHNDZ0JBWmh2d0xGN0hxbS9yNTVVL21HL21jQTllUVNXVUw2?=
 =?utf-8?B?RmlKL1F5NndFWGlzZlNEZStwbWhTTmFmU3ZVamZIcHdZT2NjWTJXYWFOT01Y?=
 =?utf-8?B?TlcyT20rMWhiTXpPTnVQSDNBbERQeHY2VG85Wi8rVG9kdU42ekFBZCtOVmM1?=
 =?utf-8?B?RDMyS05ZNGxKTzh2UDVZL3RoRXZpRU5Ddk5JR0ZRdWJpRFZqYktvTDZjbFh4?=
 =?utf-8?B?b1pkdzYzTWJVbGw0YmIvWUxlcklybUFyYWpSMVJFeG5iNWl4REpubzdZbC9s?=
 =?utf-8?B?VkdpUG1QcnF6TWlZWFRma0hZN2JEVXE1NEdrSGE0ZVUyeGZVblh4bFJBdWxP?=
 =?utf-8?B?RURRVW5Cd3VZMm01L0NrM3gwdmhTbWVBN1Y2S0JJcm92bjBtNFlCQnQ4MSs0?=
 =?utf-8?B?bjVjTHIxVm9CK3BENHBKdmR3ZloxOENsSmJ4ajFhQmZCMVhhc3FoUkRQS2hj?=
 =?utf-8?Q?DXyKXKNXf6LbwcjM=3D?=
X-Exchange-RoutingPolicyChecked: P5n0ooJHjqWLM75nTNnsLutvyamdHzkc348Z4aYlvorbqS2tidpV9t+2BtV38ou2uNZtlL55IyRIpTgAoJs5WBsm7OZx4H+2cbRln/rwdfWvfga8WYOAhYdcKlPrb1qC+vGeRccRIB7UE2b8ZrVkgIJy1QufmjQ2ti/YK4rxkLiHh7U5D6qzVUG/xRQpT/5yRzbXzZ+H5ayBHPtOW2ao6OdilyeA9OhvriCIrp/aUYGESETIZXhDQXl52aCqUb3RIl/BrjU9fC/iIQp01tt1MyWadirngRioa6pULQUokRmqKLORb/naKW9dCrzK1gyeUjUcHYNsYVuDm0xxhm5P2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 00803723-bc42-4402-91a9-08df59f17872
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:49:35.4411 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nzfXYNFvKxPZYzQUd9Y7WOHU0kJqDledhq8r/3bkMMT5qwnuQGAZplkY9TMb+KsAwQinJnyWTfrkmX5qh5DFy02H6CpGc23/8kDrW/FCvVM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5858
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:37 +0100]:
> Add the VF2PF_PAGE_OFFLINE_DONE relay event, available from VF/PF ABI
> version 1.1, which allows the VF to notify the PF about the final status
> of the page retirement, either when a pending retirement completes or
> when retirement of a page obtained at initialization fails.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 52 ++++++++++++++++++-
>  1 file changed, 51 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index 7cb4682e4dec..eb4e393cd8cd 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -39,6 +39,7 @@
>   *
>   *  * `VF2PF_QUERY_BAD_PAGES`_
>   *  * `PF2VF_OFFLINE_PAGE`_
> + *  * `VF2PF_PAGE_OFFLINE_DONE`_
>   */
>  
>  /**
> @@ -319,11 +320,60 @@
>  #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
>  #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
>  
> +/**
> + * DOC: VF2PF_PAGE_OFFLINE_DONE
> + *
> + * This `Relay Message`_ is used by the VF to notify the PF about the final
> + * @STATUS of the page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
> + *
> + * The VF driver shall send this message:
> + *
> + *   - when retirement of a pending page is retried later and finalizes to
> + *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_ or
> + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
> + *   - during VF driver initialization, only when retirement of the page
> + *     obtained with `VF2PF_QUERY_BAD_PAGES`_ fails.
> + *
> + * The VF driver shall use @TILE and @VF_PFN fields to identify the page, using
> + * the same values as were used in the `PF2VF_OFFLINE_PAGE`_ or returned by the
> + * `VF2PF_QUERY_BAD_PAGES`_. The @VF_PFN is always in 4K page units. The PF
> + * driver shall drop the message if the page is not known to it.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **STATUS** - final page retirement status            |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE`         |
> + *  |   |       | = 0x0202                                                     |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile                         |
> + *  |   +-------+--------------------------------------------------------------+

Just like in previous patches, I think we should use the GuC to get tile id as a basis


> + *  |   |  27:0 | DATA1 = MBZ                                                  |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the bad page (0-based offset     |
> + *  |   |       | within the LMEM range assigned to the VF)                    |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0202u
> +
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		3u
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS	GUC_HXG_EVENT_MSG_0_DATA0
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_TILE	(0xfu << 28)
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_MBZ		(0xfffffffu << 0)
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn
> +
>  /**
>   * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
>   *
>   * The page retirement status, as reported by the VF driver in
> - * `PF2VF_OFFLINE_PAGE`_:
> + * `PF2VF_OFFLINE_PAGE`_ and `VF2PF_PAGE_OFFLINE_DONE`_:
>   *
>   *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
>   *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
> -- 
> 2.43.0
> 

-- 
