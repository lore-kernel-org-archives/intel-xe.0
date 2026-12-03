Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115F1606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 15:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SI1lINrv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C90D210E034;
	Thu,  3 Dec 2026 15:09:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BFE310E034
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 15:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796310571; x=1827846571;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=z2nkYc+X+Pj9B2GOwStt5ABUyE7HYYwuNHTgi1WgPsc=;
 b=SI1lINrvZku4yLCqkA/d0xIjRXc3DWDkH04BYmMEXU1aJkRw9Ke35NjV
 m5CIZKp+vAcu1b1A3R/ytWajxTJrYhdFpug02sqj9nw7tf1Me4IgnLsMu
 Mmr6OBG1gSYgmXWLmNYtv6Vw7GJ7BTQ8twPso/UNTtZGS9uj+vCq6SDwd
 2KdFlZ/b/Y2flx1I39MIv5iVOzm/sqPNAz6YGr14dMWfg2Dgw/mraztmw
 AJF8/9ZeH1ciz92EcBDd1NWxGYwTClvCMtMDKzvFWlBQKv2zbKI2SoG1e
 t6bDxz54Hsx0xRxpBBcPLEeT0fEOTA2pWXlipYONDR2Es0yYC8SNF8ap6 Q==;
X-CSE-ConnectionGUID: 83Pvm2ZSSBWR+DrIs4dUGA==
X-CSE-MsgGUID: HyuPg1BtSDWkxK2935xBlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5210786"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5210786"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 07:09:31 -0800
X-CSE-ConnectionGUID: WKhpvLTxRYWKtBsNjSfk8g==
X-CSE-MsgGUID: FJx0YUuXSvWJgkq57orD2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13631150"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 07:09:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:09:30 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 07:09:30 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.5) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:09:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i/9p7sm+QYMTaEKRWsKNLdbDhDeENXG8LKATFJw0+K9JEsFDs5Iuqj0V8E8tqrH65oX1iTAEHdkBI4PFNdIKAkrjPm32dKO2mv3ec+6FGvSlD/8lVbIPLK6nXdUkYv4bOJL9YlqeL9zvelbvwnrzME1vfIZTXwFzFD3x5R+FufLTXgo0qz152M3ub9MJ90W2YoWNx0oN+ZWwtppbjTtMTI9w5Q8Saw5DNzj/BKkd007ggoNCnMPXDVJoBW4OKlP6VusGb0paHRoliKExs1gdcLFHsunegQ1vpBn6sz/zXMiSlIMOHtlmZtotn04NmkUHEABoi54u3oAw4DyfWIBEBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z2nkYc+X+Pj9B2GOwStt5ABUyE7HYYwuNHTgi1WgPsc=;
 b=cryYZUevmuDZGo0+Lzz8IQupomWzNdy/cJq/24Kbcilxesn2Pj1zAamy6MOvmozs59ZzXe1eDkmvs+614mx3Nr+/Po5c4EO80QVU9PTBTUwtaUpjjQIsEv4C1b9HBuJQ4c1seNW98Dw8lb33HdE/09F4ZfbRvv/nlXeQbvgDoUZIrXdCdZw3yXWTzgcvjsXZe1BGYH5lhUg9RhjpuqWWZ+ukT1BVNp2gc88fbn6ZLnehsPqQSitHFzZ6fKExONKWwH+lfdDBqqtS8Zmf8o66h5+vrwxmyg4QsSuOfmS6RHJsh61Yjd3dAJ1yjo2YKwLtb1CJg392QLERsnYaFd9CcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY8PR11MB7172.namprd11.prod.outlook.com (2603:10b6:930:93::10) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 15:09:27 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 15:09:27 +0000
Date: Thu, 3 Dec 2026 10:09:23 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Soham Purkait <soham.purkait@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>
Subject: Re: [PATCH v3 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
Message-ID: <axGGI2DiQUCY6n3i@intel.com>
References: <20261203131610.1375755-4-soham.purkait@intel.com>
 <20261203131610.1375755-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203131610.1375755-5-soham.purkait@intel.com>
X-ClientProxiedBy: BYAPR05CA0022.namprd05.prod.outlook.com
 (2603:10b6:a03:74::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY8PR11MB7172:EE_
X-MS-Office365-Filtering-Correlation-Id: e94b2afa-ed8e-435e-9083-08df514f6c2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|10067099003|261102123227099003|56012099006|261028144727099003|261021121427099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: x5rWdRg97dn7OME1Wou2ibLGD+8yT+LjjI2OlKieraTUs7LTkB9wSmGu/4aKbpiP2utUnibDU/oROG5n6FHqxdF1cHcbrua3l9Fjpq4CF2zXuCkl1zttnBWzjEx5PBrHHonqaTR7KuseAePAXEnVJX2A30iz3WdjgGNdL9YxsUZRnA9V09ddVkWTOYqy5rTiG9Jl/VpJamM/69r0ju1baVdrWiKoKclYghoduZ/gZK3pxiroMOUoSo91qhyRK4Llba0lJcmOY3VRzxoyQ3CeFa22jViZl5B09xPJnDK7CBsyt8jQ1lMX/aWxlHYzVEquzrHNUpCvYoewM8tlqj6UEZBLpbogpIx5aK3BYYNEUY7BCipgJcMtluTfPnD+7IMSVtrx/Y/al/rOVAS8XShmkp1AaTZynIqfdP+fD99RQ+mnthkgJKFBUK62Zg6EenLahK5CrBeDWjrVW2qq3sSiduAv0PcWoLlsf2FjZ8z0qOWhPYi45aMuMBW0uwrHsOrQo39rcZ1GDxYffmGaBkWKBjo9HqNjcocbKdOTWFIb0op0iCIgNduSzEdnYm3bCFmY81EiGO22fOqYrSgLidMRakCoo4KJtyV7I9lKNUyZTnsCN8DyLz2b73caqzfluXx6RSSI6wwnLAndaGTnh3thCVWcZsRPygZEJxNO1+aZZrA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5ailW+t8PoQzyMC/ky/TW3imcPihawYuXdgoVmzOJgq/Q79nRL5a9ppXKIy+?=
 =?us-ascii?Q?a95Sz51fwMUGA50i6uHcUiZd00crnCYXnrDVRDFnTKESKW3SGNuNj3ms2l8Y?=
 =?us-ascii?Q?mrUVOD9tixRqjDnPzPmXT+biiYViMwufA7r3GVXG8TO46Psfl+mKGQTJN3EF?=
 =?us-ascii?Q?uOiR8gOlNaixrhr/tSfVPUOzH8EZoWyVwSK62KFNEmJYTa0Sjvr5i712+2v1?=
 =?us-ascii?Q?zrHTaXsddsIOpv/nXmEb4hQmFd4meQ2yJ/6Ghnv3QJ9HoCoqc6ExAtoWYO1k?=
 =?us-ascii?Q?hQIpLNQPHRL85Z25EbBYJj9ENiP7Dm0p6FuV7s2ollotYewEDqVn5R/NqvLp?=
 =?us-ascii?Q?K2Y6EuYk07wiM/7wft6DL5tCKR1g56XRSb/YTw2TPqydmueTEP/JgkiDXRnL?=
 =?us-ascii?Q?zxpG7xuiXZ+8WClvb0zGuA+pmPNdLq8Krovag0pIKgt5U9s5T+XpFBZjaOm3?=
 =?us-ascii?Q?0TW5muK8R8fBeg5oSPaAOmShELqMqv9HR02FWBgnODHLM7bCOXRnP+xhKp1g?=
 =?us-ascii?Q?17c72AyC6r3Hb9jgyQTuTVsK4UIluTy0wBqEvOD6rV8T77xHz7N/KgXoQRut?=
 =?us-ascii?Q?bbn1Fw5bTvFBtqp+0ftcdch0Suq2iwKNRfHmRAShu3vkqbATgtSAjLHo9wg7?=
 =?us-ascii?Q?EGYECszeWKQ19JNoEyB2dXoMRFn0P9yGWArXpkbru2TKi6v7tkm2SI2a9wM1?=
 =?us-ascii?Q?yAP0XZwCfdBBlcH6mECmp0nse8SanHskWPL7bfhaDDTCYHVYWh8qlWJ5BPjb?=
 =?us-ascii?Q?P/90GfQBhLLOoUZUo67VTFpEbMHFGq6562WxSSt8u4obJuvGLHOIZr6GCw7u?=
 =?us-ascii?Q?x4GmTjl2i3Qqu/3HeN3LGcbwfqdGBg2xZFfmpdCPdhUlW41yr3Nu5rKVRVNa?=
 =?us-ascii?Q?UB7yQYsKBUNJCJ4e5xtbP2j7lnAa21pEcD3EuJcWdGJF29dSRuuD96GSSCRM?=
 =?us-ascii?Q?0pf2W3u7s3xaJnrqXq34+zgRapFJM3VDXWNZBn6I/TT8B/XKHXOV9YlvDubq?=
 =?us-ascii?Q?5h1dPnsv7gVvnwquBs8D5LPD40EGdYcHbdKKdR9esr4v12RT+ln7kfuzn0mL?=
 =?us-ascii?Q?56BFJPdxekfTG+MLexq349d+MWseHUFiKLKM+3YTi1IZ1JgNdhwjDRlEJAFd?=
 =?us-ascii?Q?JejqSeFeEZvXE3RUkQiE7TdTPu+o9ZPq4yTE06UDH22gC75nmndBGUImvm+n?=
 =?us-ascii?Q?ILFhw9OkieU+vcN6F27Tp+vdTxNddDcBlt+EWBFBcykeqbEZFkbl7tnYJmAy?=
 =?us-ascii?Q?Dg65bhesKBKoom3DW3N4XwL7kfXwjEzThrDqWTxaNzEby5H/xE/7Zep16U/d?=
 =?us-ascii?Q?R3SggBRYiY6/+9YADQJ3KOvFcQlUfVxdGMEchG9nECRyABGMDVu3lIShNlBk?=
 =?us-ascii?Q?Ed2sWHbPlF7w5ch29XaF6LJ4omt8yGIioMJBsXJvweXRme7msVUaGUB+9T20?=
 =?us-ascii?Q?FQWknryLi/VhS7uLKB54NbI+kraSKsIVJDyrGasrNp/18GWrUs2cPlmY26KU?=
 =?us-ascii?Q?89Rkr0UfTm0kz88tp05zQ9uFaQb6PUwzVNs25MNOyB4MIKXA08e9ORbGMNgB?=
 =?us-ascii?Q?jBsIdbhxhHkXJbrYNHPwPT8YqH+1geAO49EP5hEUocpul6POOSFU2PQgEUCG?=
 =?us-ascii?Q?emFMeduWzyL43m9qXjHFWCai8iPIPmiVB2LTP8t3f1FQ+BbSkIBlV8pyzMXv?=
 =?us-ascii?Q?WtzvwmKlr23RRxMrwJ7X3Ufpi1jv4zCszddxb4NLu0p+Z08nYnxe91tlvMol?=
 =?us-ascii?Q?kTbeQqLWpw=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZDgLM5hVeTa7cXV7NrRW0YgmI+G1cQwtKuaIEMeDiUQeCCMRweIAElgC2oZe9eQgUTfWW3bxSjb6GojlOkI/wBGfUvbC+cSYkGlic7kdoIh2NOQ2tZ7y2w1tvc09dVhxSP1y/0aKHBwbuk9ilSzvFjNim42CxEcZ+287i11dMYDmaECt9OC1Cu+g8MV1LgluV37H7WWUh26dzJvs/sUBcf+lEBHLtSc78k+MSB8WTuPSWHbjTDBzRJNCwe8zS9CpUOmbmy4MSkgJiD89wJcEHluYAcY2rYNr2CT7rSIo7TupkS17Cis2KzbxK92MJ44qgM3KZ/jyI3e7LinjrurjMA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e94b2afa-ed8e-435e-9083-08df514f6c2f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:09:27.1555 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sTGSfGpOk74bxS14x4ZxfO+WayhRnMbdXnqZSNRS2/Nz20h9+QFyp+Op40e5gOjDlFMnQO/VlL164tJxDANwtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7172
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

On Thu, Dec 03, 2026 at 06:46:12PM +0530, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> OUT_OF_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
> 
> Wedge the device with an unknown recovery method in this case, as
> manual intervention is required.
> 
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
> v1:
>  - Add consistent dmesg. (Riana)
> v2:
>  - Rebased.
>  - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> ---
>  drivers/gpu/drm/xe/xe_ras.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index f8113530068d..a934ba7f66d8 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -291,6 +291,10 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>  	if (ret) {
>  		xe_err(xe, "sysctrl: page offline command failed with status %#x\n",
>  		       response.status);
> +		if (response.status == XE_RAS_STATUS_INSUFFICIENT_RESOURCES) {
> +			xe_err(xe, "[RAS]: page offline list is full\n");
> +			xe_wedge_declare(xe, 0);
> +		}

We now decide twice: this wedges with unknown, and then
handle_device_memory_errors() sees the error and wedges with BUS_RESET
and returns RESET. Please just return -ENOSPC here and let
handle_device_memory_errors() handle it in one place.

This also runs at probe through get_offline_queue(), before the device
is registered.

Also, the commit message says OUT_OF_RESOURCES, but the code checks
INSUFFICIENT_RESOURCES.

>  		return ret;
>  	}
>  
> -- 
> 2.43.0
> 
