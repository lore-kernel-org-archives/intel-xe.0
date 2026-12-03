Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D12A606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=INJ5g+s7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8FA410E54A;
	Thu,  3 Dec 2026 23:35:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87FD410E54A
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796340936; x=1827876936;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=9tGUQF1ps37F607iiO9TzAqTeIn1cbRWAzKn9b9EirY=;
 b=INJ5g+s76f1r2GiSq4O6nEkwkLhf/4PE3gxIz8GPIZNUk7FiGJnOKlAn
 TBIhK3g45lfGQIu+I9B1Bi7tTzGetHIJgekB6LzLzQN4QjzVnOrIRwYEd
 9WcrZI3TH1F/AAdavWI2oza/WTij5RgKuRrAfjJ7pLYuuuYVWZmjrCQkX
 axp1aY8Cjd7nf1+cbBhnm+9gCWJuWagR3vbBZCiSdted7ouS5sdH6U7/R
 y/Mzxaehr/K/mbYj46BJGiIWCF2PqMTHkoYKuf812ByiwKmzePDZj1cuD
 M9GJOs2Z56QrjKCtFqLXhaqt23rl/DV305TY2czKmbpdpZrBdUZSOizSu w==;
X-CSE-ConnectionGUID: z9O9o5/eQFS9eT7IDCvXDA==
X-CSE-MsgGUID: PhFMuidGRA2C0MEqqLEu+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5228432"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5228432"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:35:35 -0800
X-CSE-ConnectionGUID: Cm+ZXCUDTDuYxv+5W/8qNg==
X-CSE-MsgGUID: sLLppT9pSmGqFeX+moXUjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14002779"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:35:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:35:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:35:34 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:35:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AN7hKyQRJQZ9n37Yb2WB9FgLxriJLCbNuQ3OMMd29L2wzgRozb8n3JYpkj2RdpKF4eNfGS5Qptv1/ZyhJvBjwDzAlwUUlU8vIZ6wJCFNi7cym1nH/uMUN1Ac6O4PYQpz/owi01dSGVr0Z3YAKbQAGCMUxGjr8CG//oqrB9vBSuWMsZLCXRgT92QA4Uq6GeQIqcnQFTGudU4RWbA/iXbvz+SkoNtPYkmb0JrqVR+XIofaEWPeR26acQVULMtVmt/yJoNo+sMKp3SGuVY3OUvbdV4EzaFMbyaHjKH6R5A5p/q2MUfhgjJNEKAG+bFHa7EGIug8OVxebxAwLbl29YrWsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tAEFX4yDt9wmkN/BV+q+jLrdTwfU+2LE5RnEVLPQbHY=;
 b=kRWEWrktXkoMWCXOY2VlcgsmvW2xY12CCB878WrRUQMdpYT1z9htzHlp+1lWTsIJJPNcX4RlKjnYe6NSUsURIDSlxVzLRYzAfbh19VgwWnWQhSj+rGcgaDc75L4xjo4v2vpuSfOPBdlq18gcabfN4sxp8bU2KpQjEaOjCgrce7F8zePRMpXrKj3z1jIL2+8ekRohHk79V7yU5J3hbflyTvCE5so5omCCkrhsJiCHhevegRc2OVKHoefdaIpxb2l4kTzAtCJZ6nRzgd3nBjtLw2kLsSDBr8Rvo+fR+/bwc4GwjRxfBkO9J2eidGLHfGzIVPhQdko7DeeUXkUxrlyyfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by IA6PR11MB975055.namprd11.prod.outlook.com (2603:10b6:208:5ec::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:35:27 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 23:35:27 +0000
Date: Thu, 3 Dec 2026 15:35:24 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: =?iso-8859-1?Q?Pi=F3rkowski=2C?= Piotr <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Shuicheng Lin <shuicheng.lin@intel.com>
Subject: Re: [PATCH v1 1/1] drm/xe/guc: Don't send the multi-queue disable
 KLV to the media GT
Message-ID: <axH8vDHk3eO3Bpll@gsse-cloud1.jf.intel.com>
References: <20261203233242.457394-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203233242.457394-1-piotr.piorkowski@intel.com>
X-ClientProxiedBy: BY3PR05CA0013.namprd05.prod.outlook.com
 (2603:10b6:a03:254::18) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|IA6PR11MB975055:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b4c813c-cf95-47f1-650a-08df51961c19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|261026140227099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261021135927099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: ql7Zac5V1HP3O1a6yVpgNr82iSU20pS8Ks1Sf1Iw3PU2dSfwAVETthjJ46DGlbaYyLOylAKurNr19fxh7zFg5WJOu6FEqqgIx7526h00lrQ6xWE3OgmfZdWON5XY1yGx13bS2WC8+ikpBHSgqjfByiCEHhGzeUDTpKsXkyPBQ4qtP+oW482XT0Laojk93pMJy+/RVLS1GR9Za8FPJEweJQbPGrySewJlX8sLmg+uyPYDSdT5+VjAAzJrAS+Tavg+7SfN9Cmu2hZPwlXhnSb+ZPKBMzIfNsKhUyV2W/ixKqMJeU7Qp3P4/DhrjFKgpQE8Va4ighyR7ftXwnCiRctjrGzNXs4NHjuwJQErtxtMJkUkyqzvLoo3BxJ6Ad3swX7p9s6CijmAg6j8iO6W0Vs1whwsnpvgNejDEwivsISv3Wi1++KsoE+0tT/vyTxkgYczXY90RZ5nEeS/WetXFC5U5ePUav1iNH+116ISDqF3+o5GiO5NfBHcRIrJtKhZuwTv26mdPn91aOKt1o8up0QS3iY8+O+FirHi72SiNw4ErhiAYCwiaoS6sdKW4wQd4rWitFTpwgSwQ+Ttl3CSaFmm+v6BY5S+zimiJyxXnkf+EK1U8z68ZO2uQA1tRbdM7ucZe5XpB13sLbggZNuX8PnfaijBDm57rYaWdh1O/YenqPA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(261026140227099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021135927099003)(10067099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?iQOHHRbWOipkU+hJO7vsq5ZT0oKDM9rVQsjRctoPCH+ji5diuP5hyqh171?=
 =?iso-8859-1?Q?mB4qUKnpyN8AVXGCW+SoeNYAnNUcndfNTcMFwlKE3LXn18m79gfhttCK9N?=
 =?iso-8859-1?Q?ExJyT+IYDpwhEzp9ddOuH3/MpaoQPGSS3mAjOJcYLL+XBhTYKSxc0smC6H?=
 =?iso-8859-1?Q?iCFbxTUT5nz46LQDyS8NLvKs7G7QSyH2AALQYHZLp9+LKXgPCgYGGLbOjm?=
 =?iso-8859-1?Q?QHWkn19xBl0IbRLmoNQHk1MHim1ANgrxhGcVCq1yA3gxl5X6b7cppmGuQn?=
 =?iso-8859-1?Q?+T1RN0Gy7AHHQwvv8/0rzSxShcoW21YciC3ppRUAnmnGOU50jkGcUoGYxw?=
 =?iso-8859-1?Q?2m8ds5LOPek2UpR3h3B4hSLBMSwkAW2REFc+XQCfXWJumFvM6X6NXOQcXS?=
 =?iso-8859-1?Q?QDb2JzNzJ0vOpKIcbO1tm25itpPWXV/5zkGBzOh45/ULkl/phEuj1Yhe4m?=
 =?iso-8859-1?Q?tUsOpZM7CuoE4h/08hzS3gqw/FeOLiN/C9FVPXuB9lqibxP2bnBAuvukIm?=
 =?iso-8859-1?Q?sMUyMQIvaNKKGb4h6lKCvpUyK3q8AWU95S3zRbRYJM5zPogSw4YVQH7pDK?=
 =?iso-8859-1?Q?NdBLYRcdYp8/eWua0E4Y2Okzzpnw7oYnjlwk2SyxJDOBzypepfWKzdeb1U?=
 =?iso-8859-1?Q?NNXh5FXAtsl/nTJ6KlFbqAHcLTFVQgy1+DZfVssrmAMAWEQ96eWoaXzBlo?=
 =?iso-8859-1?Q?O+xP96oKjf4+MNX15ABC0LZYNKkeg8fQi4HayxNdqQL+wcJqsy6NdZx/2I?=
 =?iso-8859-1?Q?41ji5ct94gsVsqZ2eNn8w3lsPa+zinB0k5jkh20t4isEplEC+b8THAuE+F?=
 =?iso-8859-1?Q?I55xPHm30PcL2T/Gs4oCxqz18ksSOwga9LxJpPCcj56rms1x6YsPD6ebm2?=
 =?iso-8859-1?Q?ayjjFjmFdDiDBO8Suerj7gsyWegLln9KeRzlOR3nkgvjpbN3sRcxqzangz?=
 =?iso-8859-1?Q?myE/FavQtiPrM4HOjplpJJZD6d0VYU7nFDT/hTG2b7nd0R45IV+fSC/ZTo?=
 =?iso-8859-1?Q?tlNe3wYmpWzb5VL6rLF35u7hCqtVhoETny/nsdEiqi5hOI9N8da+inTfG6?=
 =?iso-8859-1?Q?Qbud8P0GM6j/CK1BynXUzq7fALIdKdTPVptl0ge9eDxujG3Q3AI+EkQPle?=
 =?iso-8859-1?Q?77uxuwCvKqURMrHCVULtxCtmOJjbkMy6JSIyzbhHHrSnNSXfzRW2+3KGdO?=
 =?iso-8859-1?Q?UU2QNRZT/CKy++4tu/Kz6rmRt5t4XUNeE1wL5rD1uMwxV9GWkLaDqcveIP?=
 =?iso-8859-1?Q?z/2jpReN+mmoEEYP08lzVHLO5X2mvQPjMZ3lwnPQYxKTEsJR0K1/dHbhVB?=
 =?iso-8859-1?Q?FNQSBCDpz56Hn3i47nJS2dzN85dBzudEyshFcL6T6SZ+jR7A49WqTnarbw?=
 =?iso-8859-1?Q?zmdN1t9hnLeOus6WNT1yv3x/1ZwxQis9WN52U6OD31gkR2MxeJMdPQt80/?=
 =?iso-8859-1?Q?P74By+Tqx3X7xQ0F/9QkkDd0r/uzxB/UU4kkngiAvrRYriZ2gkGAHf/lWk?=
 =?iso-8859-1?Q?Qc1Lhx2QEkvN4lF9seZK2Jr7AiE2NxKpOufDi2CG7aQ6uRNaEly4Iu5tsT?=
 =?iso-8859-1?Q?aLlYWKDul9hrfYNfDuXOSJRnTXzH4GoHcggJ/05fQTjCR4o/1cp2VVZ2bp?=
 =?iso-8859-1?Q?T/JIAwcB8b/7sfmdCxBuZwfScIIzdwjCQcuYq2uYRH2dMr6Ku2Yys6OwXm?=
 =?iso-8859-1?Q?gN58nx4FCkZonPVyyaJj25Vj+9MNQ672YhRslQQcDgqkSmWRJ2dGffILYv?=
 =?iso-8859-1?Q?QdDvwb/K5/DelCOJ7XTPxUZ6HqikTmI2zMp50HpQ7KBA3Aa4Z3nanYDxwM?=
 =?iso-8859-1?Q?Bw/WJTFTukAbhup9wRuxHKp1DwVBt1w=3D?=
X-Exchange-RoutingPolicyChecked: KqAYeXYv8XEaSTGiSW9JwITEBfeWSna3ga2SybNrhK+eXDQaEVRKcQ3LWoKEH3PdiWCoWjeDm6WvWis1y2vWvLNAiK2ELadQqJJ7+VVA1xFmzbji70Yj4ouHm1tGJYN24I+JGrMT8JCU86Luqs9LxLtblgt9GPGfgyMeZVDXtvgb6QQ2ViTKMDFFroj7JW60NHTDGzEewKZ516f+zNTSKzc6qXPsfIj/U3b9V4fcVxO+L3vPdNHceOLTaFOzMQAFNJrpQW2xVsmN+rvxB29hbrOeXiU764hmpnqEfYO2Ad9zXvK9NzgA07rwErB5waJMr1R+KLGE3S0YjnpEcMCgbA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b4c813c-cf95-47f1-650a-08df51961c19
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:35:26.9985 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y+wQfCfVzgnu66YmzbTU9U0LwGi52mPoFeIQ+tdDq0KHiJwnB5z9p4DzKAMWjoTcndGuVccJQUBa4hESGVYENQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB975055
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

On Fri, Dec 04, 2026 at 12:32:42AM +0100, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> When multi-queue is disabled via configfs, guc_waklv_init() adds
> GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE to the ADS of every GT. Multi-queue
> is only supported on the primary GT and the media GuC rejects this KLV,
> so the GuC load fails and the probe fails:
> 
>   xe 0000:00:02.0: [drm] *ERROR* SIGID=104 (-EINVAL) Tile0: GT1: GUC: Load failed, GUC_STATUS=0x80007534, time = 15ms, freq = 1250MHz (req 1250MHz)
>   xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: load failed: status: Reset = 0, BootROM = 0x1A, UKernel = 0x75, MIA = 0x00, Auth = 0x02
>   xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: illegal workaround KLV data
>   xe 0000:00:02.0: [drm] *ERROR* SIGID=101 FATAL (-EINVAL) PROBE: driver loading failed for device 'd750'
>   xe 0000:00:02.0: probe with driver xe failed with error -22
>   xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: GuC RC setup HOST_CONTROL(0) failed (-ENODEV)
>   xe 0000:00:02.0: [drm:guc_ct_change_state [xe]] Tile0: GT1: GuC CT communication channel stopped
>   xe 0000:00:02.0: [drm:guc_ct_change_state [xe]] Tile0: GT1: GuC CT communication channel disabled
>   xe 0000:00:02.0: [drm] Tile0: GT1: GuC not ready after disabling idle flow (GUC_STATUS: 0x80007534)
> 
> Send the KLV only to the GuC of the primary GT.
> 
> Fixes: 73c5a253068e ("drm/xe/configfs: Add enable_multi_queue attribute")
> Cc: Shuicheng Lin <shuicheng.lin@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_guc_ads.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
> index 4b7d423e715c..d4b2b54f2027 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ads.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ads.c
> @@ -403,9 +403,10 @@ static void guc_waklv_init(struct xe_guc_ads *ads)
>  	/*
>  	 * On GuC firmware 70.66 and above, use the Feature KLV (shared with the
>  	 * WA KLV buffer); older firmware uses GUC_CTL_DISABLE_MULTI_QUEUE in
> -	 * the init params instead.
> +	 * the init params instead. Only the primary GT supports multi-queue.
>  	 */
> -	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
> +	if (xe_gt_is_main_type(gt) &&
> +	    !xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
>  	    GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 66)) {
>  		u32 data = 1;
>  
> -- 
> 2.34.1
> 
