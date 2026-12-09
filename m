Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B397606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 13:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnbGYdJ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4426D10EAFC;
	Wed,  9 Dec 2026 13:51:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 048D510EAFC
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 13:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796824255; x=1828360255;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=O3oylu2xeghtR1whcinKORIIH/gnEoNyJLgaoKzf8PY=;
 b=cnbGYdJ9cnCTDmsW7vD5lLSZar/gd7zvgfjcEJ3BGj5J99A5s9cwLiXf
 PQ1u9TPIld4enuEGDaLlRHLq0T9xNjlgj8wktAeCIbSZwZFwZnfiM9pSm
 xCqjnS//H59rIxA9e1sBbgitW1bsdSurOECLtLyxFZhln5gCzaEo0puCG
 ojybVIFkx3UbPdLOBhsQGpGox7ZFKqa2lLE0nyDXunV1TdBdsWC7napDi
 3Ri2DCkAlA00wA+8xGyH5e8UzlhKO4w/tOl7MVLdqJBc41PX3WVrYB7EJ
 y5rShcoTFKsrcSsIrgXTT0BGCEwDDEULcBLlBMDqaSZA1TfGalu5cb5Xn w==;
X-CSE-ConnectionGUID: ruPfKtE4RcqmsaoHATYCwg==
X-CSE-MsgGUID: fDum3tyoSyygAO2SY9XsxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5834993"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5834993"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:50:55 -0800
X-CSE-ConnectionGUID: iOKdeGenQRCVIMQu2HImHQ==
X-CSE-MsgGUID: H/mRB/f9QH2k9rNuSxdDag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15412089"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:50:54 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:50:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 05:50:53 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 05:50:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R55P4wysXkRVaAcek8LU+gdYlyC0NHphW73WmFW3DKm+S53rERMge/jps7mFsbRxTehRb+DHyqXHAQI4m/KgGjuqW83PquVOG6/GB+YuAJdwl0zFLniCbX0j/vG0XEUgerJRYAOTMpJodPoPmgDlahCFggnbmxaIpJrV8TILGbxsDGg6yAiRkXy3Z9I8SIwRNlPKBr+oxFsVYp6PGvHXRK2LKt1kcZni+pP5/tGp4FndyHgRRRQ+xax3lhNf+BOS3Q2y3ibJx41Z9YcNg7GuAnO7L6zkmji6mYDSG++vBoAez6oZxRoamrBvq/HQi+g9WDHRrutAufpXulH998M9xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+sqE6znvAEyd2tuP7wfx/iTLAuahZrVwJqKCUhsf6g8=;
 b=F42L940S2WYc4oiaVsZ2dKLbNC4yDhiGW4ngEQJhsn2wS0bjjbqNXyyzHit9I9MJHDc4Gq5aD0HP14lDT5xj1WTg0Zoar5tXrIwvxUJu+tZdlYbPjjuoleNJhk+vmn+bx4D+ieGPGEZ9ScF6N0UdrynQxShMvhzby5dKPLEmvC+rYjbA7+nM7zmnYRNkCkkvdKnCaXQaJPG8eKz7FtNkRMLiGc45Be6fDSN4WcP7zTQScUyGYMvVMGr5eN4Fm0rXIv74lkqIHPhUeUxwlkTVx69Mab9qzvt7w568oMBeoUrsv8oJXYsj6T1wnwS+IcSB56jYW6Au5vJ6+z3jIIuXMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by LV0PR11MB9813.namprd11.prod.outlook.com (2603:10b6:408:384::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:50:52 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:50:52 +0000
Date: Wed, 9 Dec 2026 08:50:48 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Jani Nikula <jani.nikula@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: Re: [PATCH] Revert "drm/xe/Kconfig.debug: select DEBUG_FS for KUnit
 runs"
Message-ID: <axlcuOzlL00Flq9j@intel.com>
References: <20261209090956.1370947-1-jani.nikula@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209090956.1370947-1-jani.nikula@intel.com>
X-ClientProxiedBy: BY3PR05CA0055.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::30) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|LV0PR11MB9813:EE_
X-MS-Office365-Filtering-Correlation-Id: 80915d6d-028f-4333-e196-08df55fb7024
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|261021123027099003|10067099003|261021121427099003|261009220027099003|56012099006|261009223327099003|261102130727099003|261102123227099003|261022105027099003|261009221227099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261009221727099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: OyVW3ZUHd7IqgLkIB7gyEBC1YFrECVdo3FykSZt7q73cT2zBY9qIcDsd5O7qEiRfJBpXncECA4nz6iBoF0lsoQDTzBhKCCxh1LJzBG7hGqJoGbhNfgXFkcgxgaSLHTuvjZWzXzUJcUm6Jxp3jc4hehvP9MgqEsqkIjTNmYxd7hKS+iRHqMSKF1YPYl7ZnCfJO8p7lIZtonig/Le9wYkj2zjp7eJO/33horkWDQv54PUxuB4l6QuWu4BtZ9KH8QPqEC2B1S1ZZrfx3MzFm0ERInEKFBeC5t/yUrVj+JjeFuh5kpRnTVQqKWVNvNR9JHmSgSD+aKHXPY8GeF6Z9IlKA9D/A/gtZclsqjfNtA78S+7EkuJ8p4PI6kJD4Volq452eWdIFts3mFPTen3cs9Dj+DlKk7r27WWanEZOgrpkTzIocmyXdGOVqgeU/zu1maps1HL1qW88GUO/C7uYXSaxbAF+B9ngjoOFzAQGMKdrTcyEKDrod1aMYOeix0EE4RIt9aBmL3X2aT+9QpBo8oHEZ4o1LsgNudf33Z1KpaknzGKoYbLges+IilZ0XqMogvczFYFxPd9fXvX/bd9zFXg98z6bTYOBkZ8HuUyy5A977468g1XqXDjaT5GEMRWvjSYSqqZC5vKEv6HZ7hZ54ID2Z12z1k7QzRFi93V2g0BAmZ4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261021123027099003)(10067099003)(261021121427099003)(261009220027099003)(56012099006)(261009223327099003)(261102130727099003)(261102123227099003)(261022105027099003)(261009221227099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009221727099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?GYSwXa60swFzQCn+MX3Tu6SIOoP1nlAFynoO+2aSXAOOzs1G9j3igIVus7?=
 =?iso-8859-1?Q?3fMMso/sjbWMQHDscEoJ1eP44OL75uY2doRZm0oBwyUtZn+P/z0zv/eOqA?=
 =?iso-8859-1?Q?NCXFI0FkLIhFbenvTxoq7xDrvt5xEInYSSwtbGsFNdqIXMGK8suHaH6rdM?=
 =?iso-8859-1?Q?Fzq5Diu0tvYBRcZdCxdeXfQRmw9AD8QJvWFhjhL8zg684fYIWmd5yWYRs0?=
 =?iso-8859-1?Q?tpKn752ONEXt52tkAyT+RcANf3HH52NSqyiML5QmTSecas5ts7hrrDzVU8?=
 =?iso-8859-1?Q?6z7d6cRe3YzUDxz+8jDLwlld7IweBUFUQPv+Ws7F9tzCZfxqcuQIlhQ2bG?=
 =?iso-8859-1?Q?wpbNVxNXbKvlX58bmqq3trxtPkYXs98gIebTD33/BtDrZh2vDlqNLyaEXD?=
 =?iso-8859-1?Q?sYcjjtUewuAGrLxBoLzoHQbhMMRksFFotTeMDhSZanuxQb3KT/sqgnDQG5?=
 =?iso-8859-1?Q?ILLcnSY4HcyWC65Z4VK398TbgqdF/wf3cr7pog2VOaZbW3AzuLiwmIBC6U?=
 =?iso-8859-1?Q?roX1XY3x28tspok1yIDaUAfPTUUeadU3JeCchq/dK1mSzEZX09PHhCYgsU?=
 =?iso-8859-1?Q?jOaLU9aTt+jSx5Wx6+Sr4fXrfH9OllJBV6ZKQBm3AGnzjN1OkqsZfGXE/y?=
 =?iso-8859-1?Q?WCZ9GXMsMzZzpfvtlHGEeHYLu0y1R9/tE1UILXPru9HKICM7EnuudauCYE?=
 =?iso-8859-1?Q?T5cN2OwsMXs7cZbthaUtI3V/GpxJjCtzHtKlkKolUYF7N2haVwBvP6+NK0?=
 =?iso-8859-1?Q?niJsHJiiBdSsBkQ+4FCljcgzjPW/1IFwbB6I6bD2fMcfTRXRpnk1RAh5o2?=
 =?iso-8859-1?Q?OndxbxcPOsk9j6nzehbOA+5vpRoxFBFVh4LatKcha3CImLWS+mf/9p4fds?=
 =?iso-8859-1?Q?MpfwsZxbc2dehaLY2MDSTMk+BcS9Q2zXVqd9nc2EwHGFX1/K9XDR//JJv6?=
 =?iso-8859-1?Q?LRqcywPte1sSawwpj7+N79KZFfVAkACEaWxH7K6TObvEIvOpB3YeAyHcnf?=
 =?iso-8859-1?Q?AXTzdUcn+sajOs9TzJkFN/Kd1s8exBFXa0XbNM9mtAeGWQj4a78s5YnQxy?=
 =?iso-8859-1?Q?mf9jIqM6N2Hp273jLHv6nRFVWbnyKbo9r47yBpAoHZrlH6P1Ldr4uLUKmd?=
 =?iso-8859-1?Q?KgryRLTAoOH2mnjvGUJjoqjhwz+fGx6cbJ6rWhlDiH2f48fGl8SHWF6FCg?=
 =?iso-8859-1?Q?b815jTFMv8Ingv/3J3AwisVZxoqQGWSqzxbG9fs+OdpANZdLRa8EevBT/u?=
 =?iso-8859-1?Q?eB33dSPeNo8r1h+3j4W/X0nuT0agTmIlXtm6BuC1j6KELhlz8jzmByb9L8?=
 =?iso-8859-1?Q?LYBoOALw4Rgyk+RIRdjxid8d+DYkNn4IZoo1sbsv8fzunn+WOA5tAx/cBU?=
 =?iso-8859-1?Q?yNbWe31F8JoM1j4xVq98oAH6iRlA40854FxsILWYXcR5HhMRaCEcHlSosB?=
 =?iso-8859-1?Q?TANux83ug5fJAJQfLD0A+qEbdGCOD40dOVyH3/1LfpQN3bfxUPCP2AbsfW?=
 =?iso-8859-1?Q?i7JqGPrgZW+qXdgvZFct09d9Kr9oarR1C4GiiMwP4RW5scn5y0qQL85mek?=
 =?iso-8859-1?Q?/wsZGKvpeFsVmcntDGCW/0hZeYz+yzeRrcSdPOKCFqKPixKMWly6JvqyuW?=
 =?iso-8859-1?Q?XMJGEOsEp+WXEEMGgpltl/ofvobGEee6pyQsuOziWvMpYQ/u8OL8Cm9SM+?=
 =?iso-8859-1?Q?EoKh9VuIy0akprAnVe2etLlYb+bSBLR3MO/Nl/+51l1n7vpJr2kFb5jmT0?=
 =?iso-8859-1?Q?l6iwsuoz9TXm62GN00ZunpYwOa6TZQJAc/tpq7cNo6gRF2odGMsW5N2Vj2?=
 =?iso-8859-1?Q?9Oc8VZqPsA=3D=3D?=
X-Exchange-RoutingPolicyChecked: bpuETvbvYiutWtP3Z9x5cJNRK0O/TbMAVz0JKQe6hs1H6A7b13gI3fG/MGJ85Ky7P+KkJa294wqMM9oSH+ftQe5ZLx39Yfdp69SornQnHlhscmopIYq+jzJATlels9XMKUZlFZ6AfpD/wfOWRxZGViobTcswmVIIMK/krYej+QK098mYdY7cJj9CTYab/Z7OgaeMN/Jvs4GRcxaPqzvcD79N/NJ8i3UohMp8cKfv84kL2dOUEcUlsisLK+v1ZbdZfodqqyw7/jKQkPeOCL6tbRbBIUIpnXEHjzeXoctnGt2L/+ccL2qAsC0Qf5COEXOmK+25a4RLICBbQ/ezxIFT8A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 80915d6d-028f-4333-e196-08df55fb7024
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:50:51.9234 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jNwIfA8Zf+7hl1W9313viHpnah1rDkupkMm6YYcJlQADn2IvclogOvUS58qPXyub724HITzem+FuWWqjAHd8zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB9813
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:09:56AM +0200, Jani Nikula wrote:
> This reverts commit 1598955dfce242113c4ba2cbdb5d4c7c28695a70.
> 
> Commit 1598955dfce2 ("drm/xe/Kconfig.debug: select DEBUG_FS for KUnit
> runs") claims kunit requires debugfs. That's just not true. The right
> answer is to not build intel_display_debugfs.c for DEBUG_FS=n, as
> intel_display_debugfs.h has static inline stubs for it.
> 
> This was fixed in commit 439987f6f471 ("drm/xe: don't build debugfs
> files when CONFIG_DEBUG_FS=n").
> 
> Note that there's really no benefit in backporting this to stable.

Agreed and pushed to drm-xe-next. Thanks

> 
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  drivers/gpu/drm/xe/.kunitconfig  | 1 -
>  drivers/gpu/drm/xe/Kconfig.debug | 2 +-
>  2 files changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/.kunitconfig b/drivers/gpu/drm/xe/.kunitconfig
> index ad4b9b4a9f55..dfa272daa7af 100644
> --- a/drivers/gpu/drm/xe/.kunitconfig
> +++ b/drivers/gpu/drm/xe/.kunitconfig
> @@ -2,7 +2,6 @@
>  CONFIG_KUNIT=y
>  CONFIG_PCI=y
>  CONFIG_PCI_IOV=y
> -CONFIG_DEBUG_FS=y
>  CONFIG_DRM=y
>  CONFIG_DRM_FBDEV_EMULATION=y
>  CONFIG_DRM_KMS_HELPER=y
> diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfig.debug
> index 79118d9efd93..c7a877cf6325 100644
> --- a/drivers/gpu/drm/xe/Kconfig.debug
> +++ b/drivers/gpu/drm/xe/Kconfig.debug
> @@ -75,7 +75,7 @@ config DRM_XE_DEBUG_MEM
>  
>  config DRM_XE_KUNIT_TEST
>          tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
> -	depends on DRM_XE && KUNIT && DEBUG_FS
> +	depends on DRM_XE && KUNIT
>  	default KUNIT_ALL_TESTS
>  	select DRM_EXPORT_FOR_TESTS if m
>  	help
> -- 
> 2.47.3
> 
