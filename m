Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BD1606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 06:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WnkmcRnU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03E5410E2D1;
	Mon, 14 Dec 2026 06:07:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AEBE10E2D1
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 06:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797228444; x=1828764444;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=p4w8ULvcbgWqTCfcZgpZAKDhcot4eFrfKkonqXzsyHE=;
 b=WnkmcRnUYCddfWVd9o0EPRIEJvuTEDra7waYXndImpYDvhepjmveSFJ0
 SmYtawW2fNH8IUyqFpAXOUkZ2MKIp47HCfsI/o+f48EgixZG0grlvk2Go
 xOJxa1ZcUL9p3Q+oz08Me1+GegvY2Ekl3AOJVNy9u1o4Ni+v/4jgdOush
 9vscgdJpvSrP8MatP9/rY7q1K3cE64wEhLIIeM5UVMbz6vmdjO0s1yQqu
 nJ5hYIkRNrUTaoe5sUtP+QxRQbtwdARtAjBOwejTK9/XKZsPCgeWUMK4b
 BPlSJIFzy+JOIzAQZNeQbShXySZJmp+hhwMQTtsA9H7ainqvGNk8L/L2E Q==;
X-CSE-ConnectionGUID: TQ1l1rivQdaA85YLAVE2ww==
X-CSE-MsgGUID: GegXYZZvQjmkJ/PpfCBl1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="124084"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="124084"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:07:24 -0800
X-CSE-ConnectionGUID: 9EYrHZiPQymzwRIx7RZMvg==
X-CSE-MsgGUID: GvsWdGl2Rri64xchGnL6sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16453172"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:07:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:07:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 22:07:23 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:07:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F3M2EZquMORPxJX6z2fk3qmFGe5bpvyewvr8BWK4jrAhQciQBrvpjjqN8zqrYGltCp9tNov9bIbDtrdXoZtsxRQnS1HNCDAxSDy0LLlMv2ACwWiFRd5meSlF6xuo/VDCrkppKbG6vvk9i/GGB5OyzVeaqKNFUzRhrAKpvxV+1xoOKgksefvwOIfGb5gQcnfcoLmhch3YFip+ac5vI3l34mmPAX7j0huX1U94yCG0WbjpXr4ME3cfwtdx4Ql+6d5wCEY2kolEmhLN+KJlj9NY/bYIbkXWMDPZG8aMMcLTIEy6XXT+b13swzVPLrBq8Lm51VpdtQ42t/Pu+FJ23rkdJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C60TWIBySOg8aJCk9crBAaGRF15fDRLbS5j5Uf3EB/w=;
 b=fidQURZ9ukVSYUXNlc9cjH9tDBSWVbqIrYlCNU82U0LHbgHaFSFwcXXciW0v7OWsx0G0SFjw7xCUHziM4Q8i/W0HVA9Mq8T8UfHSI7i1/f1PfHlW/37d+gIu1VMNIvMKVxhWyq20E0s7xC8zTxjg5aoigXdG/Gn31a9nmQHyWI1jdTD55oF+qpoBlrspnL+Xvk/6O7P4LTMs514I3jaFkdGE3q93sRy/GCPyiDBBxcvaShlwjtji74rz4j+3KcOrqWtPkazB6LJ/2+8cZKlcd/gJuSaLEarn9NA0d6mWZFmb1WJ63T/QpNNw8LeKaCdq9zACluDYiSxmw+bowmTEuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SA1PR11MB5825.namprd11.prod.outlook.com
 (2603:10b6:806:234::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:07:21 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 06:07:21 +0000
Message-ID: <eebb9ec4-cd7b-4c54-9a42-d620b77d7e84@intel.com>
Date: Mon, 14 Dec 2026 11:37:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe: Fix unused tjmax_fan_control_enable attribute
 without hwmon
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: kernel test robot <lkp@intel.com>
References: <20261211153756.3329006-2-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261211153756.3329006-2-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0356.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::12) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SA1PR11MB5825:EE_
X-MS-Office365-Filtering-Correlation-Id: 27108edc-f7cd-4344-dc88-08df59a883be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|6133799003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: r0flHRevP6mCdIhM3G4D0dL7BRrkDg+Ptpc8MtDxWHsMCEGHZExWBFlre+fkpH4yQGqFlT8CAseMSwEfVut5mDjDhGPSDPil7XWffHaw4895K00pXa7+ITTq7TkWEq9xYax3nHSky3PPRR6IKMmyk8fEqNFnnhUH8se1PMvIv0AcVECUxpb1joDAVfmVapefvxUrbUAzQLP9dxGaAHyRlynvzu7922yprDLu2HK++oZTyJN+yOcIjy8FlV2rcuiEDnYZtxFdt8QRnB5wAWE7HtwLslgBVI5tPwhIi29geOGPCYU+HFnQz14tP1/q8d0DGux5SfckmD+pJ6a8AbMa5Z59FoYwFerXyIwWz4myEAJG9+M3CoyOgdQB33ZPbuUwoXJL+ZKyYHo91lQJ4UQLI7yUpFYU74499yasUDo5EM7zvNx8w1LHYi8G3zLejrDxoJANAkZLTQg1hiyv7zdN6Ez8lZR2+kVwtBVFlM3Ijd/VzLFSaO55S28mrPXwSXdkKgolgDd5i/DtDEFurkiBHF9YtnX8TUgUTlL0TYs6UoJKBs6mrPQMzpNJ0/0vMB/JEWVvtWdpkHSHauwO+CJvxep9P5eQY4W6+f/RR4EBvEE2s2tMSYnKXcT+pBwJsDMu
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(6133799003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVBMVmVYeVhaakZNalhVc3NudXk2dUdIYzNGb1ptN3I1MER4UGw0VzE1U3NW?=
 =?utf-8?B?ZkJCV1NLVDRZRWdUMDdyai9Cbjg3NUZFMHFYZmxGM202a0VLeTUrb2RCY1o4?=
 =?utf-8?B?bXJXaTl0VnNVRzUzODV0M3RRRDhMb3J1TTJoTDNHdzN0ZXFveFBaUlRPN1dI?=
 =?utf-8?B?RFI4aDY2MTdJT2k0OHpBcTlFK3JLZ0lPWkFJbnZpVDN1Z09WbEtkVkhvU01w?=
 =?utf-8?B?WGVXZElrYmZ2RU55anphekRVUGx4enoyRWNXbiswWmVHS0ZVbElZOTRNU2xr?=
 =?utf-8?B?RjVXQ3pmb1YwR1VHZFN3VkpOczA4aERIWTNCeDhjd3ovbVdnNm81R21UcEsw?=
 =?utf-8?B?Z2QxakhWeFFOR3hkK3ZMTjYxZ013aHF5bmZobEtPYVoyTlN4bkVUc3RJbnh6?=
 =?utf-8?B?bGtkZ29XMUhTRVprK0s1VUU2aVRRRkFNNTdJa3Zubmt4bmxZOElmd3RlaC9z?=
 =?utf-8?B?RkFhRHFZaHNta3pBZTU5UnJidkhiQ25DeEMwNDdmTmJHWlR5bnlhajdpQWtT?=
 =?utf-8?B?cEttc1lOMk1tWGQ2NHQzVlcrbVk5Ly9lUzdjRXFiNVQ5Vm91eldnNGlhQkt1?=
 =?utf-8?B?eC9JbGk4azVSMkZnTGIyMkhjU3UzR2EvdW5BYmZOdkg0Uzg3c3I3eTNGNnJr?=
 =?utf-8?B?NEhvMk42bXlKY29BbWh6OHdWNzZUWFhRZm5BUHdCNXlOTmtGSXhkMFJZUFVq?=
 =?utf-8?B?NU1oRUVYTjV5cUJhdHVpRndjWWdJeVBxNjZYT3ZaT2NJYzJ0QnBTb0hQSXRp?=
 =?utf-8?B?cXJoQkg4MVpSTmFUZEpuTEQ1aEp3aWhHMHZCSE82MnVoUnY4TW5pVEYreHpW?=
 =?utf-8?B?YXRQWUlHU0hzbzA1U1I5MUpSdU9sdDhTUU5UMmFjWnhLclVnVU10aEIvdWxE?=
 =?utf-8?B?NVdxYlZtdHhvbGt0V0RRK1h2YlJobUVTcTFUcExTUmcrWEMwbG10V1RPK21L?=
 =?utf-8?B?LzN6d0lndzNtSEh4bk1MUGlHRVRIR0MzLzI0eldkcnlIOUNsek1vbTU0REhO?=
 =?utf-8?B?aE1pekVqcG0yQlFKalJyOFFvOTdyYU9Db2JTajJFS2lTaDNOdFk2dW9kd3Qy?=
 =?utf-8?B?WnFEbWUrdnptanJTTEQraE41RVRhU21COTVBTmMvUXkrK0NVbkZ3eXhQYnJV?=
 =?utf-8?B?YTUrZWM2emM3Y1hmQjFsWUJZVEdRaXJ2S2crTURYS014Zm81V2M3dUF0YTM0?=
 =?utf-8?B?VndHMFd6WExicnVWc2FuUUxvKzllVVJEbmwwUDh0aERLcUNaTDQzK24xTmJO?=
 =?utf-8?B?K1FlTmowU1hFNXpOcWZHOEM4RjlxSXM5d3VhZFJPS1BFR251T0RCUUlJSSsv?=
 =?utf-8?B?YmZmUVhidUNMN1FVVi81dkFEVGR3OWhmVjd0WVhvZG01TEJybks0dmJYN2l1?=
 =?utf-8?B?aHprY0NRK05yZ0dndW8xU0tZRmRqcFNUdmtwN3dyVG5RaTRzSlg0QkcraDJO?=
 =?utf-8?B?Ui8vNWtXRjh5U2ZiWmVFdnJQMWZEVG5XNGdlRjFQZTc2bnRwdU5SeDd2Rk8v?=
 =?utf-8?B?VWVxVW9qRDh2ZVZ5ZlpNU3VmZlRjZXlPVmJrWnh2Vm40aFNoVmJSN05jTjEw?=
 =?utf-8?B?NTZLZE9xTXVHVzVpeEY5YUt2WkdUcytNTHFvU2d1N21RZ081QWtpOUVMRHI5?=
 =?utf-8?B?ZG16TGYvU01NaGI2Sk83OXhnYWdDaUZDZ0RWa2JxOTdXcDN6OE0rc045d0VT?=
 =?utf-8?B?aVF4WXM2eVNFT1FQUFd5YkkwamhRbmJUK0xVWUE1SFk1RHI1S1RhMi9Fd3hp?=
 =?utf-8?B?TmdKUFloYzRIenE1UHFnc2xwQmVwZ09lUVl5cVNudUVLOWJZaTBHbkdoNC83?=
 =?utf-8?B?T1FmZG1iOXZRWHpCZ1dVcXRwWFVjZDVVTVF3dzNqMm1mUis3RGVENHdoUk1u?=
 =?utf-8?B?V1cwOHd1MmlRVW9HUndxZEFWbHlZN0JLMEpjbVdyZUtSVkl0b0pKaFlWTlI5?=
 =?utf-8?B?azRoSC9HVzJqK2VRL1UrMFhDMjBlM0RIdy9pUUpnejZJcTE1Qnh4ODd4ZjZU?=
 =?utf-8?B?QTFnZnNsaWk3OW9GS25XcEFaVnkrV25ESktURjgrOHhZdGdOTi9SbVF6aVh6?=
 =?utf-8?B?cktYWHRPMjBiYjhXYmE1MlBrcUxZYlkvT05Ld241T3cyQm03U1p6SVA4dldz?=
 =?utf-8?B?ZXZKbFViMlJtaHVuZkNPS1pyeDVqQW83QzNOMmgzdXRVOHJKcVJqUnNQZ01L?=
 =?utf-8?B?UUZCL1E0YWV6NTgyb3ljRCtCTjZwQlg3QjJkTkFWR0RIL3BoQlBOd1JrdVB5?=
 =?utf-8?B?cmpKMUFrTklaVzg0clo1MXRFamwyemdnMko4OHVnMTVHK01nbk1aUGRDVlM0?=
 =?utf-8?B?dXY1VnZ5NERJOVJXTEg5R1RJd1pZa0tNTFRUWWlDdm1obUNkcXVQdz09?=
X-Exchange-RoutingPolicyChecked: f1Ec0tApu2qKY16mV8wrPzS3z2vt1FsvjtYkJhGwdcbPxc0OlkrzV/vRpsJoM54aX7vDtjqGKVS46BkgX+QGXqumN09WYgQ9uFiraoqNxqX3ytX4qXlt244xpNr4XpAqvlmEMzzTPRNf4Lo4EWYD8w0MnbEapqdOMyYH3nN4s/DHCM9z9Vwy7aZbGHFrjDajuvxxqwfKSgTI1p2H09foELN/NX/bDNd9hCUFMg5jLIkzPGIQ8ndK3XziuJ2pOXm08oGhnhup5oJi2vX8msGvgKLYwy2NPNZ62e8cKgYs2IxZIkWuODbCn/tNuR6JF74iKR49x2B59N8hfgspns62/A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 27108edc-f7cd-4344-dc88-08df59a883be
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:07:21.2754 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0W/67pbQZ4tviJ8+Bik2oXG9WcBFOGh5Bppd8LQUKFMramvXoONqoAtxjCXLlk+VCUqil6jRaas+Q3xw8Y//1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5825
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11-12-2026 21:07, Rodrigo Vivi wrote:
> The tjmax_fan_control_enable attribute is only added to its group when
> hwmon is reachable, but it is defined either way, so without hwmon the
> build warns that it is defined but not used.
>
> Always add it to the group, and only register the group when hwmon is
> reachable instead.
>
> Fixes: 6cd31c727241 ("drm/xe: Expose tjmax_fan_control_enable device sysfs")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261203210110.0FJlLE9J-lkp@intel.com/
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_device_sysfs.c | 5 ++---
>   1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
> index 29bdb6f08ae7..62ecd4009a20 100644
> --- a/drivers/gpu/drm/xe/xe_device_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
> @@ -256,9 +256,7 @@ tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr
>   static DEVICE_ATTR_RW(tjmax_fan_control_enable);
>   
>   static struct attribute *fan_control_attrs[] = {
> -#if IS_REACHABLE(CONFIG_HWMON)
>   	&dev_attr_tjmax_fan_control_enable.attr,
> -#endif
>   	NULL
>   };
>   
> @@ -520,7 +518,8 @@ int xe_device_sysfs_init(struct xe_device *xe)
>   			return ret;
>   	}
>   
> -	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe)) {
> +	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe) &&
> +	    IS_REACHABLE(CONFIG_HWMON)) {
>   		ret = devm_device_add_group(dev, &fan_control_attr_group);
>   		if (ret)
>   			return ret;
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
