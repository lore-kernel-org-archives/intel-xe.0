Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D38606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J7rPFN5s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE9D21135F1;
	Fri, 18 Dec 2026 11:32:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7D951135F2
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 11:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797593552; x=1829129552;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=kNyoZ+yC2fnFK2zpLRqwCQ9RliHxU37PLLh0W08hkXU=;
 b=J7rPFN5sy9QTdVfRbWN9JhmvXfaZBm7I7aQY4pe8HsYJIIk5ExdiZMLx
 e/DToq/LvGvCpMo4x3xpfGEBydoAjXtjWsE9ihIfiquAEdsb8EKCC9C62
 pKwJcmtS/f44XNOZCYE+5A8sNDKt9s3frZ72ncnIpvpR8llGk2lwGu70a
 OCXdCRQcOLdqK1WZ+h749K3ahvtjqKbYO1zCVjlWAH9UA5nMqh814pnRJ
 cWx5x5tHIDtpbZ+Xa9Qm2pKOWxyylcSRzbqMPl7v2uWje/1YxbKxG7a6w
 SsqsswJRtMsg2g0QFerKM7cyHH95R8ZQR9cKvPxPKboQ6t/VPprMoX5K6 g==;
X-CSE-ConnectionGUID: d7xLY/HUQDKy5kfvHz5fOg==
X-CSE-MsgGUID: 3Ojfm6DCTzq6GObBuF2uyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6753945"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6753945"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:32:31 -0800
X-CSE-ConnectionGUID: F1kzSY4iRaux3dVKX0rJxw==
X-CSE-MsgGUID: 8B/NnWwgRK6Zm6A3gIl/FQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18110193"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:32:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:32:30 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 03:32:30 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.38) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:32:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=me9bLf9ux4jVMVa+32k9bMgZra8BDF+/atzdrM2i0GOyDFMyWuC9cf8HxifvHEFH/VrLzgsksanGlJvjcxRKkVKoWejdT56gjtY0c0hkG2K8QE5QSAOqLKus4/+UDF0RvyRoVmsN3diqouzXJg1ERqS3t60zVFR0R4Oepu3BkzEF7d5qWJy/qxOha5L76wWFBpVXGxba3nhbOds0wlJkpkRrkZuAZOfaYuMVwalFK5o8q5y1Ixs2ItJ9i37ZYObmgSd0stf1StP0wt30A27ZFXxpKQuseWj6KnbtlLHnSvpSaZJZj3bfYOj0MT2QTrv5aP2CtqipySRTw3yXfp6DOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kNyoZ+yC2fnFK2zpLRqwCQ9RliHxU37PLLh0W08hkXU=;
 b=muHixqiqaTjthcy8X/DYBJmqg4xICTdgnL9Bf+5yr6Q2CPs7fXFY7Vc4rTjq243Jp9OE9EGRk2rjd7nb4x6RjzCEH3hrmGd1DaILLiC3ZV0+gnUmZ/ReoknkFh9SPnNNqE4iwb/khqg38KGV0ZQYa9GPHel+rgPWixoBsZLIT0YjfFEPOdAYYmnlgQud70JFNTFWhMFuOid/cgWQBzywx5cKsPJ0wh+Ge4ikoi+xzrr4VNoOChqeaG1i57NfDpfsUyb3NtaFi7zmU1gqyo/WSPeMJo7iPqyeHg9kCjAwvjMA+/H10QTfSAwqx2A5SihqjD+wojMLLozTmKXPH3iBUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB400772.namprd11.prod.outlook.com (2603:10b6:8:528::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:32:29 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:32:29 +0000
Date: Fri, 18 Dec 2026 12:32:25 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 1/9] drm/xe: Update reset logs in VRAM page offlining
Message-ID: <20261218113225.27c3oeak6tu5qojp@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-2-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-2-lukasz.laguna@intel.com>
X-ClientProxiedBy: DB7PR05CA0085.eurprd05.prod.outlook.com
 (2603:10a6:10:36::43) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB400772:EE_
X-MS-Office365-Filtering-Correlation-Id: df5ba2c4-7393-4f10-ee1d-08df5cfa9908
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|56012099006|11063799006|4143699003|22082099003|18002099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9LyilZGGPUPy0sWumMryCUuP6vGnfD/UKPrOuQ0B9OwumPdHzNYcsnmonyG6HZu20itT+0W5Ltt6OrtAgojPf+c/dtI2J715YyERWSgslHkGdL1gFFFO+RBOmGsuwhSwdfxjXiYANvOFlYJ+zEpV93SCwTdZnLBeOa0xSGkg0tRosZDyrcu9gjVJpTj35m3VGSsJjjQvj6EhsU0ZGsJBA1hIKr/k3jfs9t+cCVoSOMWZ6Hz0PFkMYX3lxRSapuaP4CLw3Oan4HgQ7M9ZsQR3akxb5Oex1U2XxuUb6Pvlcn7/4aAkdR5IuoXLmsb7MGeQHpx12eTbApYQydeOEeX+DlyYxnvT0BYtv/fX/9u+EnbNsigwBZaaykS7y6e01+HtjtuH11Ke8ncZAjHU7QetGaLCfVs/0iA7BhNRjcjS8qASLmO2ajUhHw69hy4v0kLCV+hB7DDgI8RBHNSF8pOYOl9Xdy7/NI2YIJ5u9WCJYjNeiD0NPyZOzVkjZIIJ0560FM2xiubhx1RYnlYKmihM9KmoAHKFHKEa7jWuFiY3Di+KjHRt02HMTqD9+QY3XiIfS9Haq1k2VCQfjFhgKn7f6UafEau5y4eCFzCtg1HHdrfisV9CzeoXYT8xzR2f6yyVYKrWbS/w3SGKiwFFHQiidBgPAAASsQTGuf2Gkkki76Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bk9Uelp2alJ1KzdFbTBKQ0h0eVF0eklWdFdBL3NNelFLMkJadWliS1hJRkVk?=
 =?utf-8?B?aTE5M3JCUjhKcTFoSmRTcUJZZFRRdlBJa2xkRmthK1pSTFBuOGVGajdzOEhq?=
 =?utf-8?B?aU5uZzRoSzhtUCs3S1BHTEFjVC9RMytLZE9aM0NzRTUzOEJJbjVsTWJLblBM?=
 =?utf-8?B?dlk4cGdodmxYV0ZJclhRdnkzSDRseGZWMG9ibU5CZXJKTzFsZVN2SDJ1SGFj?=
 =?utf-8?B?d0xkbUIrZW9PK0VPT1dYdVl0M3FwNi80bXF4cDVXQitjSGhEd0NRQWJUNWs1?=
 =?utf-8?B?ZWtHYWxVOWJQNFM1TFR4MkhsNFRNQzlYOC9mejZXWDVzVnR6NUwyS1hPS1R6?=
 =?utf-8?B?cDRNbkRybGZOSVNCbjkzSFl1dHdsbFZHa2xIMklSUnNNSDBGVEpZdnArYitG?=
 =?utf-8?B?aFVINDRpN3BuUXBreElDWndrNjkwbHAzL2xxL2RNMnJUaVdNclMzK2lxRk1K?=
 =?utf-8?B?ajAvcGVLb0pDZ1p5cDdyakNYVkhpL1pYVXpFK1BKcEd6SHphRnFUUnpHNXZ5?=
 =?utf-8?B?RzNsUzNzVmRBKzRkZUVHRWcydGtKb0hYNUVSdmFBYm0rS0hIUEY0WUVOWHln?=
 =?utf-8?B?TFVuQ25XaGZUYmF6bmxubHFhV1VwaE1ncTNNYXZvRjVvTHdvSkRxRWhyQkVo?=
 =?utf-8?B?MnBYMnh5ZmxIN2NNRzNBYUVKNDkrUnpvQjdWcDNpTDlqSzExL0dReHQvbXc5?=
 =?utf-8?B?Z3pCVkJvQUV2cm9xbFhSSzc3UkxIZThnL1RNSW1BQ2JZK0hnUEgwTTAvOFcw?=
 =?utf-8?B?bzlSMGkySUduQ2l0THBjQ000SEl2SUtQdjZmd25Oczg3TjRJUGsyRmlxejlL?=
 =?utf-8?B?NGVXRVdUVEVzTVR0UkRyUm9zN3I0YWpGa3l4OStaL3VLNmR2VTdsaVZ6Z3lm?=
 =?utf-8?B?YWhJdEF2WVVxV2VmbGJhSzRPdlpFWWZxc1pFTndsTVdNTkh5eFVMVHhLS3Nx?=
 =?utf-8?B?WGEzanpWd081Z1RkZTZrRWlPNmxOOFAwZkowbCtucFNCYUMrNnhCRmhJSGRz?=
 =?utf-8?B?dUtwZ3dKNzFWUHgyeWEvTnNzNG9hSHFQdDJzbmZjSVRLR0hHSWhyNTlIMkRu?=
 =?utf-8?B?LzNzcmVkTUZsT2VnNkdIVlc1M0RYY2thSUY0K0l5WW5xckl5d24vSVU1Rlky?=
 =?utf-8?B?SStWakJOdHJGaTRjWEpIQXI0MDlZbGtJcE5yVnFXdmRTak9zcVg0QnBBT0Rn?=
 =?utf-8?B?UHc3VlJVbHM5QnZTWVVZQmNTSFFWQ3ZuemVsYjNydStVNlVHR3QrcUdEQmJr?=
 =?utf-8?B?a3pZSW1ZcWx3TVdqVGZudUZ1ZFZvK016UGhoYjljOXdHclYzaUVTemRMalVT?=
 =?utf-8?B?Q3RFL0NCc0ovNWsxb0FxdFBXNmVlTjAvNnZ1c1QyOW9zbU9jUnFydGx1QS9T?=
 =?utf-8?B?eFhVYTZ3Y0I5MkgwRzNxZ2NNdys2RnpZVzRvcWpWMTEvM3FZS2ltLzNrOWlC?=
 =?utf-8?B?b3oybjh0VmxENk9sU1UwMGNWVUJuZzFiUXZKaWlBemZZWGZMcWZGWUR5MW9P?=
 =?utf-8?B?OFYvZjBSN2RaOHR1NUliYUo3eGpLRjZnQWFZNUJweHlDTUxML2NlYUZveWFa?=
 =?utf-8?B?emFCL0Jjd1VXUlhxOXA2UVNqVG4zaVVZN2tRVUt1bW5kb0c4bjJid2VRSFJL?=
 =?utf-8?B?L1haeGtCS0RSUXRPR3VNL2Nvd1MrVE10TzhPQ1JQY0doMnQwZDl1anM2N1Zj?=
 =?utf-8?B?bGV2bnpjS0FWanpqUVF1ZENWNS9LejB5Q3hjMHVsbkZYYUI0eVI1OG1VenF4?=
 =?utf-8?B?T0pnZTlvWUh5RmxIRFU3ZmNmdFBlZE43enBkbTZDdm9qRTJGb2JpUC9ab0R2?=
 =?utf-8?B?NVRBVVRjK0JGaGxuZ0xyVFZZUjZWaEhZaGZLdk5lU0hTRUxNamQ2b1pXRDBG?=
 =?utf-8?B?cDNFY3M3TStBRTE1VzZLNzFXOC9KdVFYT21laW9RVXVSTzROM0VVQ1BaZllX?=
 =?utf-8?B?NVFzOVFOUzBobzJYeDBNLzhWcHNFWHJrSzRaZE9Gb0tWNmUvTVRZcyt5MXUz?=
 =?utf-8?B?SGx1aFpaZGtpR1hkcW85YStqa0N3NHpoSlJ2aTUrclpjdzNrSUp6azFDbzhu?=
 =?utf-8?B?OFZWN1lRYTYyb2p5bW11WHg1aXVET2V1dGtGTXg1aTRnS2FHenY3NUFNR2Jx?=
 =?utf-8?B?MTlpaXFIZkVFblQ0M1h4TWFuLzNMellzcVUyS0FSUTRlbjBUQnIxZzlvZTND?=
 =?utf-8?B?Y2hEZHhOUTlUNy9KTFBwZlFRTnB5WHBzVU1XZW9CTU1NaHZwNmRMTnZjUkpV?=
 =?utf-8?B?N0d5VkQ2d2Fya3JFWGtNT3RWYUxmVEMzdllSY0g5dktvK29Hc0VrcUJvUVlB?=
 =?utf-8?B?TlhnMCtLcG9haWlpV014eXBDcTFTSmJoZkVhWWpqMG1MaEwzRGtRNElCUmd1?=
 =?utf-8?Q?Ozq9bzgFenDPFrtI=3D?=
X-Exchange-RoutingPolicyChecked: HvpzuKNGK+Ovd1L4vjAbzF4x9HbCa6E00qF8exqxKNkZT2h6pPf0wQ0Sp3EODqS0AvuLMlXcruutQrXgTjM4vHgR0M2e0IiJo1EzSUzVVicH0IQ/awGrUKRV1LLDwxC1h1znJoMKugz6Blw2+FftcRPvJ2SAG3lSw9Mu/fdgobFFI8dPvBqsYVquQsaGEKyZOoZrOB816AIgDMDxheuakEMtxTsLdu+HVhNtq/vTDz+GDxgMQ9DpLFivhQDIne9mTmjC4M39MpqkrDGIs9LZqgRMg2Zy/xtj3c5Kj1PHrXWa3oU7EhZ2DwlGgB2WCmctVpmK+0qLz5lyvEEa4Cxnag==
X-MS-Exchange-CrossTenant-Network-Message-Id: df5ba2c4-7393-4f10-ee1d-08df5cfa9908
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:28.9937 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VrmvjCZYWdKqtStB44+qgWg+hhG7q6bL21566+3zHHDnN1cHzA5AsQ5v+nRLm5dGSE36O61jyZnhZ6qt3jIJlErjo5TDCLieeosDqBVHMsQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB400772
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:04 +0100]:
> The VRAM page offlining helpers return -EIO when a page can't be
> offlined without a reset and log that SBR is requested. In preparation
> for VF support, where these helpers will also be used and the required
> reset is an FLR, leave the choice of reset to the caller: remove
> "requesting SBR" from these logs and demote them to debug, as callers
> already log -EIO. Keep only the reason, so it is still possible to tell
> which case was hit.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 25 ++++++++++++-------------
>  1 file changed, 12 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index fb552c60be9b..91013e76d550 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -818,8 +818,8 @@ static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
>  	 * The caller's user+pinned check was lockless (mgr->lock only), so an
>  	 * external pin can race in before we get here. Re-validate now that
>  	 * we hold the reservation lock and reject the purge instead of
> -	 * unpinning a BO userspace still expects to be resident. Request SBR
> -	 * the same way the caller's own critical-BO check does.
> +	 * unpinning a BO userspace still expects to be resident. Fail with
> +	 * -EIO the same way the caller's own critical-BO check does.
>  	 */
>  	if (xe_bo_is_user(bo) && xe_bo_is_pinned(bo)) {
>  		xe_bo_unlock(bo);
> @@ -958,9 +958,9 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  				    (xe_bo_is_user(pbo) && xe_bo_is_pinned(pbo)))) {
>  				kfree(nentry);
>  				pbo_to_put = pbo;
> -				drm_err(&xe->drm,
> -					"%s: addr: 0x%llx is critical kernel bo, requesting SBR\n",
> -					__func__, addr);
> +				drm_dbg(&xe->drm,
> +					"Page at addr:0x%llx belongs to a critical BO\n",
> +					addr);
>  				break;
>  			}
>  			/* Queue free(to-be-purged) pages */
> @@ -996,7 +996,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  	/* Deferred put outside lock to avoid recursive deadlock */
>  	if (pbo_to_put) {
>  		xe_bo_put(pbo_to_put);
> -		/* Hint System controller driver for reset with -EIO  */
> +		/* -EIO tells the caller that the device needs a reset */
>  		return -EIO;
>  	}
>  
> @@ -1013,9 +1013,9 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  		xe_bo_put(pbo);
>  		if (ret == -EIO) {
>  			/* Raced into an external pin after the lockless check above */
> -			drm_err(&xe->drm,
> -				"%s: addr: 0x%llx became externally pinned, requesting SBR\n",
> -				__func__, addr);
> +			drm_dbg(&xe->drm,
> +				"Page at addr:0x%llx became externally pinned\n",
> +				addr);
>  			return ret;
>  		}
>  		if (ret)
> @@ -1047,7 +1047,7 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
>  
>  	/*
>  	 * Return an explicit error pointer so the caller knows the addr
> -	 * is invalid and should be ignored, NOT SBR.
> +	 * is invalid and should be ignored, NOT reset.
>  	 */
>  	return ERR_PTR(-EOPNOTSUPP);
>  }
> @@ -1095,9 +1095,8 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
>  		return PTR_ERR(vr);
>  	}
>  	if (!vr) {
> -		drm_err(&xe->drm, "%s:%d GSM addr:%llx error requesting SBR\n",
> -			__func__, __LINE__, addr);
> -		/* Hint System controller driver for reset with -EIO  */
> +		drm_dbg(&xe->drm, "Address %llx is in the stolen area\n", addr);
> +		/* -EIO tells the caller that the device needs a reset */
>  		return -EIO;
>  	}

Please use `%#llx` (or `0x%llx`) to stay consistent with the other two debug
messages updated in this patch.

Also maybe lets avoid saying "stolen area" - xe_ttm_vram_addr_to_region()`
returns NULL for Flat CCS as well as GSM/DSM.

And while updating page-offlining logs: in handle_page_offline() the -EIO
branch logs "[RAS]: Page address 0x%llx belongs to critical BO"
In production, debug logs are disabled, and the above log is misleading, so maybe
update that message in xe_ras.c to something more
general, like "cannot be offlined without reset".

With at least the format/wording nit above addressed:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

>  	vram_mgr = &vr->ttm;
> -- 
> 2.43.0
> 

-- 
