Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B92606A682
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 15:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z4npXC/5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3937A10E77D;
	Thu,  3 Dec 2026 15:10:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72BF110E74D
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 15:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796310611; x=1827846611;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=PNpBoYonK3O0yr59sAlRhqtmnGKEwn5MfAM1O/pZVio=;
 b=Z4npXC/5GfoHR9Df+YXiah5frOiDuCcfxeKq6VOxLQlBEGvapEEgYMGs
 ocI8XtnlaeuRKJGaFX+Ac6Y6SbIPHP114PjnA3RF3Ub9YC9QTsgZdg6qG
 kyOTaae8575GY5YBT3L4Ty1XlIgTItUbZsB7+Jmw47peYPqUasBLuyf/U
 SQ92T3GoM+OM76UAg0XVrZ3fMb3Vjr2cAEZap3636rxA0fQMdwI6gTXiP
 sN0zM342IayC2zRqIEad+vK+6sVNmXuQbvArQIp+D6hpph43aUjeW1Mrg
 tG7K5Nxf7p5H4Kop7nl/lB+MgulKvqubissffbcKeQU4KfM+iBqSbdM5O A==;
X-CSE-ConnectionGUID: juTuJ6fjQRGJLKtvZoH8iw==
X-CSE-MsgGUID: wkC+LnkKTW2lQd7VpQKbEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5161688"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5161688"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 07:10:09 -0800
X-CSE-ConnectionGUID: a7zdx11OS06TMgBBIXBUYw==
X-CSE-MsgGUID: EZ5x87KjT8idzWMH7DG3vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="15800879"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 07:10:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:10:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 07:10:08 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:10:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PrRtmv0xD9fB1X9hS+WQqrcI6Johu3Rv6yZOk+PzxVft9r6+CmRPUQkRF1FTrLO/T4gr8hSQu7anmtjRlRBBzBm9i9dTxMA0W8AJg6AI6TdZ4deyiSBNL3IqLG9MidHUbxAQn3aMj5GgVMAJDgTdRR+rXatgjLtWO6D+h5wXVOH+dy7m2YmPwnmWEEcPGfH7EPmKDk4XYnXTcb8yIAxqEL3e+FFSV5tULJcw/QNa5ID4X3vHcCG/CFM8CHFs4NMK9hglDJKL105IARMxpsCxbVK8qgKubPhTya5R+gKc90ZA+48j+N3fc5lYTotDIQXjMg8vck8Vkm4wIZMFRUx0Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PNpBoYonK3O0yr59sAlRhqtmnGKEwn5MfAM1O/pZVio=;
 b=KdiVJDNF66LrG/vxjTJmY1OfqaxPus/6qDs4QmQdP6rZt18K2SHdw1TW0F1zA/CR6ctmheAfAhGQ0EUERL3iZcR1BMw+jhU0zuN7qsnahj4UiJ3e8TeAIdaj3qoICQMUYcnRCb+WF+5Gcz7MDnUcQJxETINrhkeSdaaS43Y7/fTu309TGt9mvZel96yQojSO/tSFiKRuvqgvzpvpv3/vaPYQw2LAa4G9k31zoS6hUbXTLU5tZv5g0QnAaudM9o8qOTyyT1JfzepBlqqARkS7nkt/0eo89McBBWL6+lJMMGEllbb/4sqWgYeZtlJPIChL51qUYMDzJN1JcpC+1mNcuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY8PR11MB7172.namprd11.prod.outlook.com (2603:10b6:930:93::10) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 15:10:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 15:10:01 +0000
Date: Thu, 3 Dec 2026 10:09:57 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Soham Purkait <soham.purkait@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>
Subject: Re: [PATCH v3 2/2] drm/xe/ras: Wedge device if page offline list is
 full at probe
Message-ID: <axGGRY3qxNzwtLmz@intel.com>
References: <20261203131610.1375755-4-soham.purkait@intel.com>
 <20261203131610.1375755-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203131610.1375755-6-soham.purkait@intel.com>
X-ClientProxiedBy: SJ0PR07CA0027.namprd07.prod.outlook.com
 (2603:10b6:a03:414::22) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY8PR11MB7172:EE_
X-MS-Office365-Filtering-Correlation-Id: cc24de5f-572e-4352-643b-08df514f804e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|5023799004|4143699003|261009223027099003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: IwiaqoegmmBgszBQqGY1bykTV58/akJ/OI3ojGVq3HPzimpt64NDDVweBpQmdYAgE2pUtkSrlLyTLskWs9tH7q8FcWobBupozUkWeWihOEDki7TheGL8jwyEiumiKe5G9IVd4jkSBUuqv0SCt8FMb0LM51sVkGOH/9i9gp1UJCJRZBcHBod8WG6K6dsv3qur/02oaqm6S+APYSnAHR5+nxU7tZSf+WZ2UcG/aVhVt5rlddZB6uOB5H6zRVwFIwk7UbRA/9388oaerunYH1+G9PC3H/K7ITmo4IzCYHezG1UfH18xhh6C6TSjfQ8/qk2PiCjo96RJAMSZv2q/B5w5uC7A/hIKT5S1xKMoSegoDHNDkTJo2S1ZtIKQ89mY/6B7+8c2xcvJnscyZdUlGImNDATr3YdoN7LDaG/U4zQBdxEAMAFp1cOtPeyef3ojbwH2D64hord19BVNypqt5PzAjgcipjmC25FBaxTfU0mqRckJcOlUu8hbZ8xWByxubL6Xbqkzgp1CIz2GRUB805kyczp2LTKtYQD3woNZQM4fK1xv9MPWzTFFyQDvQ0AqpEb0wcAGhi6gjw+V3lxeNlLZryewZKa2y/ivwaVOZbh0JrxXr5Zfl5WOEbyNK5D8j8U9kTN8AfCIOjBPaaFSQ3ijPjPAO5MxdSufyyVUJPE6vYI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/6rGM4pXWMNLu/PILX4dza20/PP3FLwlIkPhww5lxxpEJSxDkBpbYuPnI4Ud?=
 =?us-ascii?Q?fW7rvDuqktxY8FWXNCTTvVzHjwW5IOniqevFEwRyMoLC0Nn5jBCzAhfrQjAQ?=
 =?us-ascii?Q?ZWstDQOgM3YTMCIru1TUrfXpllX8vZtIlSn6NgXHb9Ti/pzQFJfIh6pXKbhe?=
 =?us-ascii?Q?lGlSDo8ljU8ICt+Aor5RACAOflh109UwxjjK7fyVF9yjvoSLGIiI73YTlKXL?=
 =?us-ascii?Q?W798NN8rWVkgLxF9nFy2P8TcYuuMdbhjaRkfPvGw0Jp7iqDtb4T2g12wYAN6?=
 =?us-ascii?Q?qXqnz5eTLNozFZVbu8O5v09bXVX80CZwhWchuh9wZRGRW4tvBX5q25R8qgg+?=
 =?us-ascii?Q?S9oTsXISVzQslxld/zaLzcD3n/YJsvWjdVimUWVhx9lVVJ6d1B357AK55gMH?=
 =?us-ascii?Q?xm7f2kuijQyz7wQFoz6XewZPh0gDi8pedSwc7s8aT8F6ShIf1IgmF2pRMW0r?=
 =?us-ascii?Q?ZCAHli9+sDtU7GLmS+6R2rB3pg3YLXCm5JKcjEbfYTaDHgersVppIkx54qxk?=
 =?us-ascii?Q?9yeHD0PFZtgukkHnvkceqWtXwat9mGmc5PYVO4zOwhYMiilLvoKD79dSAz4p?=
 =?us-ascii?Q?ACc7YjNkfEcNmEfJGaRgn9URUuHiECjDYNMpe6yOx/cLQnO14TXiqk8m08mv?=
 =?us-ascii?Q?MI/qWVscv+Kdq0bhROWopCNEmkkGevUYnNxuaWBHZBV9lZ6+morFdAmoa+YS?=
 =?us-ascii?Q?YlHo13pPgbNPX3CW7oUevplbS/QC03qcIRYZG4bZVGeZtwW0UHqpyv6+MzUK?=
 =?us-ascii?Q?5Nd41In7WjleHlsYhCpBuPt9Qea/OluYc98wTSGb6kePVfiuALzq0l2vmu0J?=
 =?us-ascii?Q?zv+nRvtZZ+X5TRZA+iL/84O2gb/Ak+h4LmuN/8bU5uTAfQ8RUNUoWwG49J6e?=
 =?us-ascii?Q?0O1xda7kbDd9hS8iwh/bTTTGusf82dm3waYzqSXqARhMjv5Qaej2cXJoEndV?=
 =?us-ascii?Q?R770HtJFa8aEryZ6xqvV3k+RtDlN4URi3u4KFmcKPgbu5AJlJ5M7FpfuT0JD?=
 =?us-ascii?Q?h6pmUuLM4h617qlFsUTNyerQdSI3Lzql7AOAgnXlu+GKZF65ywVWJ5ygc0aL?=
 =?us-ascii?Q?Ssbkg59z2UVPllMYdr71WiipfKZR6847vLtywSGSJfFyq516fcVHgWEXwW5p?=
 =?us-ascii?Q?aP+cX00/nqD+mJPoYM1KHg8Hp5a4nbrAMlo2OTf3AwTDnKI6ThP0GBHX7vq9?=
 =?us-ascii?Q?oBg+66CMl2jCXCaxLplz63IXzc9yjtxH2eKjf3tyNISgFTd04Gbkg9opw9su?=
 =?us-ascii?Q?tgPPUQt8newKt7hOKFfzNnVOydqbOeohzPXyuvnxnO3VGsCKXHexTTm5eVkv?=
 =?us-ascii?Q?b6sggrobU/v/gpABzUmpOruwQx0YTXtwYOIpvCPkriWCFRmk2G+WBtT2wvIv?=
 =?us-ascii?Q?oWv0tAyjv47yoyUyJU3iPn0035ebq7JoYg/CgQDFBQFqyEiJ7xUFpQU+MQ0h?=
 =?us-ascii?Q?fWXQ4jAtJkJQqO11FXpkvKSQ0ct7ShRuerj1f7bAURoZSnc/05AXkXsA7n8D?=
 =?us-ascii?Q?qyjFnAtjqqAO8gpl/EJH+PrtwJk5teV8g69Anx3DillZs3nuSt/CF/er4If9?=
 =?us-ascii?Q?fnKCowUHeGCl8xPx2vLI+ZqcxdAXYLi3PtxUe7Tc+UOAy+i8UAL3tYS7kDpQ?=
 =?us-ascii?Q?uy5NTKQWB9FriQOzhOMBl6Ozz6oBo52QLDRZGVVtmDl8ybJKXcIneHIcMMkO?=
 =?us-ascii?Q?wGiab9w8O7Pw4N/Qwjfdh2x56tP5q5QTeNKMln2TUPmyo0Flf70ULzfalkfG?=
 =?us-ascii?Q?fjvDnSmJDQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: I/Ktz8xlr6pdZ3No2iiYh8OWHwCYie36xshKq+W3HCnvL5ffavlY83UMtB8OG5aQaJRvZPm29EhAFzHQBrtLZSJLWNH+6ubawp8qbPcnaf/QZyf7fQSIhvcXJKYzOIijYi3g8C3nWP1A2hVrJiuTK1A6a9pn7FyF7IVkiFXq/B5HwuNBzegYFDWXRaXtMuQ7XyGl5kq2X92wJQEbktOrrQP/EFlR2neT4/WTzgnx3LL9lLDCKTbwJlp5p/6HUQDkgXXj80YRAmlqfs6jHRPbsnrwQJzq229Ed3vLiqDpcpv03YT6wPBooN9mbpclbqGmJzhTGOUorDzS/hwB5xcLqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: cc24de5f-572e-4352-643b-08df514f804e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:10:01.0958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jwmKuNVwjNWZbmB4ZXyFgdyVJ2cEf8CaVYA/QLWIGaD+BjSuCEELKuXZsrYiH916NOxNShuf/erWtiPNGu7New==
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

On Thu, Dec 03, 2026 at 06:46:13PM +0530, Soham Purkait wrote:
> During probe, the driver reads the permanently offlined pages from the
> firmware's offline list. If the list has reached its maximum number of
> entries, the firmware cannot offline any more pages, so further memory
> errors cannot be contained by page offlining.
> 
> Wedge the device with an unknown recovery method and fail probe in
> this case, as manual intervention is required.
> 
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
> v1:
>  - Add consistent dmesg. (Riana)
> ---
>  drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index a934ba7f66d8..8b1c2777adb5 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -467,6 +467,11 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>  			return;
>  		}
>  	} while (common->additional_data);
> +
> +	if (!xe_wedged(xe) && list_req && state->max_pages && total_pages >= state->max_pages) {
> +		xe_err(xe, "[RAS]: page offline list is full\n");
> +		xe_wedge_declare(xe, 0);
> +	}
>  }
>  
>  /*
> @@ -1538,5 +1543,8 @@ int xe_ras_init(struct xe_device *xe)
>  	if (ret)
>  		return ret;
>  
> +	if (xe_wedged(xe))
> +		return -ECANCELED;

Wedging and then failing the probe don't go together. A wedged device
is supposed to stay bound, so userspace gets the uevent. Here we unbind
right away, and the uevent is sent before the device is even
registered.

But do we need to wedge at probe at all? The device works fine; a full
list only means that a future error can't be offlined. I'd just report
it at probe, and let 1/2 wedge when an error actually comes and we
can't offline the page.

Also, nothing to do here if page offlining is disabled via configfs.

> +
>  	return xe_cper_sysfs_init(xe);
>  }
> -- 
> 2.43.0
> 
