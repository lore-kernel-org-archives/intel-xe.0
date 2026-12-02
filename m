Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE931606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWIR+bnx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 774FF10EA5E;
	Wed,  2 Dec 2026 14:23:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C3AD10E9E4
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 14:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796221394; x=1827757394;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=pB1uxd89mavXqzAI+prqT219wvVxB701wT1s1BngBc0=;
 b=hWIR+bnxzyHlg9geTFwmlkUE9JTztrwc1C/rZxLF5DmvQpY3AlO7k56S
 ID2Afc7x1X+xd+3AB7lTlrjOp6j5WJKawuH0Anv+GTl2f/9aK+JEQ4AFC
 E4woB/Jabi/llVW3RoV9g3sZ8px6x/i4kCqg8CIheHxzx1GPCAS++F5KJ
 Hw4iSaPfNAnYaXfXnoaMAcvX6pkIkIeVFU2uiq0hPkn1tNbGAziC2kphY
 imn/vRk8tewVYW96op+16o48R9e4ikE+SRV5R8Vl6Wx9RZ/xz+lWAawgb
 +nZegr9fOWMkKCt7zlN8DvgEYjPfgmx7SFGZUTeP/i2ieSzqRIbMoLzbi w==;
X-CSE-ConnectionGUID: MJG8gXJQRYyzWFv3eufIrQ==
X-CSE-MsgGUID: OFcuCZl3SQ2O7BCpKiFzpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5061347"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5061347"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:23:13 -0800
X-CSE-ConnectionGUID: uVPelQk+TpWuIuAN7Z06/g==
X-CSE-MsgGUID: XtyK7dZARfmpY9GsK6GlFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15296867"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:23:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:23:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 06:23:13 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.3) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:23:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DR8MJFXE6OrstNyNMaKZDlLxA3lQrT9ZKsjzLUyH7LVSC2Sg7sQFg8oFm4Vx5MM/saMVwHZn0HtyprjeGgL75f3Sx4ChvOgVngKKRV2ssoTAbmCqaB1eLl5qSx4qHOTkbiUN0vPJkrOZ+3lFZ8qYfony6bvii+S0fCXWUbOFaMLJmAnADfEgx66Gj50fzU9pXrNd666saaD/U1DlOBhgP+Yr82VcbQjDuyBtfsc+0/iEV55P37RuGlOilF1q/p1dMi3JZG69gB+bVQn3vV20NZzg6OXkp88rMjSHRJamm9jZFhskUIjAZ5cpzFry3yojNocKUy5K57lIkHS+x9bsjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pB1uxd89mavXqzAI+prqT219wvVxB701wT1s1BngBc0=;
 b=ycd/wFjGFD1Bbk33hNPEft56kjhO+82DLVd2/rhqOg9Lo9ll3QpD/zScuUh3noTUDeE1S8e/PU3W95w7mu/CvviNJyHdlwfE2AWt5ACqq7PA7ueVZs8ZCXmfJNJGROq2hih4A1aTOMfCxuDdlXvaxrlxoIgfjcLx8dtQkuFbaOaYkanz4/C8arXfHVJ8XR1Ex8DZlywXgYNTXaEEvtQIiUlJU5ow+eo2z/U+BqqXsb3iGSKNvLG6eewaEee1j3XWHZ0ZwID2GCa+6i4ayjGyXr6qBs+/qz2c3v2g6jbAnK4k/pVQkXrLb3TRBx3nxzz8DPapRHq6a+ta3RhHJAJ1jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH7PR11MB6979.namprd11.prod.outlook.com (2603:10b6:510:207::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.7; Wed, 2 Dec 2026 14:23:11 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:23:10 +0000
Date: Wed, 2 Dec 2026 09:23:06 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, <ravi.kishore.koppuravuri@intel.com>
Subject: Re: [PATCH v7 07/10] drm/xe: Expose tjmax_fan_control_enable device
 sysfs
Message-ID: <axApyqoK-C0_RHkM@intel.com>
References: <20261202125637.1581881-1-karthik.poosa@intel.com>
 <20261202125637.1581881-8-karthik.poosa@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202125637.1581881-8-karthik.poosa@intel.com>
X-ClientProxiedBy: SJ0PR03CA0267.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH7PR11MB6979:EE_
X-MS-Office365-Filtering-Correlation-Id: 60e7a91e-9cc0-4d13-0dbb-08df507fcae1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|18002099003|261009223027099003|6133799003|22082099003|3023799007|261022105027099003|11063799006|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: UsrBGbqGeSO1qI8VkcEvova3mSxX9qOzWcswN3FHENSMMyRccCwcKbtvMrYVBkd3o2Wr/IbjrKvOKWDWjB7SlGWyivX7PpmJfibifbh5j97Y16o8A9ozwLavv8y67K4SeuuI5lLAB/CuMHk+N49QFgtCX8Rp/ibX+EX8MqnUbzZx3tmaXwDqHlY2EelK/9AOfnHND3tvZLY93kIZBHpGb3YZLgrn9TYoi/+yYRLJyEE6r5iqPlkErjNa2qw9scPuQnEKQzNLxOZ+gBkssQhLCgyRzuB24qRcwwsbQqgmvuV25VtMcYh2lIaHt+xAbbLxVxIPse9bj/Wc+TW9FqDMR6QzRQZNWFAL7GNCF2TDldnsFwSdTx5VzszWfICWnz9fGnPK6PlR9gOx/QzXkYyaDk5Hlw87MDo5HHtrei/yYceMptW9zWlOkt2DjfzUOINdabMEQixzawYR9Y9cONFPvPxfP16A7Aiv8ij+89yXQJvp9M4uqFgHNxL7I4i45htOAkSuBNke4TfEhfXaZJbSp9ynv1XbtVDfF1GqsnZWkbSImdLgE2RuiNWgCc54QYAkufDLh1Abrp5BYh9tjBbXiTASBZdrt7ANe/rYsonRk32BEM+x5ZyHCXxOb2cjnxjykDBf1je3Krzi38DgTspMH8Y3ZZ0h9sYaqV9/YACRxto=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(18002099003)(261009223027099003)(6133799003)(22082099003)(3023799007)(261022105027099003)(11063799006)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZiI7LF6NWOYwanjilCpn15EfTImemX0GE96VVDXDnHX+muO+7OJqVWJQSmYl?=
 =?us-ascii?Q?67vzw+RWsIeKBHfu8j6Yx4s+j364JzLqC6VI3DzsYAFWfdODHHs6sZM3dDcM?=
 =?us-ascii?Q?vLtQpED+41SIbObA1AIfCOpqZdmJyNljisSuvulJjWlzqCkoyGVNVBj93YCq?=
 =?us-ascii?Q?9lnQQ/CZDTusUOjT4OZlOzfXprUsSXwl99Jwsa4jdXSqRYamVQY1BuH3uZVg?=
 =?us-ascii?Q?hwVPHycHeGOenC9Uu5A7D6+heQvEoKU19kFSGccOZQPvOId+Ir3jGfzRRfkw?=
 =?us-ascii?Q?gG7UaLAEuOy1HKEzOWiEtek0glg6L46aRFacPXSz1FOhof5+05m09pqzjx6H?=
 =?us-ascii?Q?6zQjijv7N1a4CkRv5KCPF/IxSQEjbQ2ht/fKPw1qMKA8xBN/2oUHubWHlTWp?=
 =?us-ascii?Q?Ztznh732l5819Yt3bc00Bnt0cHbaMxak9hk7CbACPcNOr5p9gyPHzc3chPWf?=
 =?us-ascii?Q?HgHsBbGoWzVOgHBRukut7lQlFmmlF01D/u8AjaCnCnvA7X5vEijs3jkPZ8Ht?=
 =?us-ascii?Q?wmwMRAPPFtyu3+cB/7ctn9g/LFBzB9lK2HLf0tNt6YrRk+bsdk0adwNsm6R8?=
 =?us-ascii?Q?+QBzO9dveVrkAlJxel2v+yH8fUqBbJFerebnNRRvMAtX2tl4Q7unj02HuwKk?=
 =?us-ascii?Q?mHq0z3L/N/GtIjmko0i2zZpg+PrUneudlsQAeXzluj5YURVpJf0W+6HV36UK?=
 =?us-ascii?Q?OU0wBJqbXsPuLs5MNY7S5O6vFpHlbZHcJ5haEX8adfFAO3YdjwMRhLNb7TtS?=
 =?us-ascii?Q?+dOOK9GtUnuobduZAOK5yNQjDRi5/Dnjypw8MJssHfXXwORpJ3nAnI7Hk0Uc?=
 =?us-ascii?Q?pSmTzMYq7ObJ9pxkQpLvDStV3UZvptBPH7SyCLBWc982msN+CnFdDbzUrAi2?=
 =?us-ascii?Q?0qoRUk/C3e34P/PmVdojeNvPua9QFdBNoHnZbRw6U8RUmcacO/BPg6/Hv+Nn?=
 =?us-ascii?Q?rhJxUGNQNJrHIvY34MG67OkaHK6R7+fsahn9AjUKjxEOkAn9dYc2aGUHv8uu?=
 =?us-ascii?Q?qs3zfe4O1/aSFCB5nYTnv02J1c2JY15g/osSRSaVZLhrvQldIwa1bIg1O27p?=
 =?us-ascii?Q?bO/81JhznHSZowSt6HWEZsWSSxMm9DOE9n++NIa4Cja70mUxk9aeN3LhxJ3s?=
 =?us-ascii?Q?VEMBNyaiPKNWtA/jM4RAXS0BM79FwFQv4f3AcqQg4zmLyN4yqT07UHBsvn7L?=
 =?us-ascii?Q?JeY5leOCVpgGZRRevsefjuqzz+JJ+iye+AwwTwWs9VM8LJcDq+gUtw1w7WlC?=
 =?us-ascii?Q?N0ulaGMPpitwhlBM3GUriUcfewT7aST9F+UoZZOsXO3l+j3vHwuRtFRMeXsV?=
 =?us-ascii?Q?Qd1ua7Jdknwd8fh7ZxR1WFLnxWKmFWzBRTTRZV7NyXOokUmDVeV5ZtQXKgX/?=
 =?us-ascii?Q?DVwdlaTpkWaI9FLHeMdVTQrPtPUE+OL9qN0XNcVDG42Syu7rcmG/XY74DCK2?=
 =?us-ascii?Q?tBScXoQkD0xjAezRJ522pl+9wj40qMOQDxOB1k1lbboyot0yuhmLMpCDelYs?=
 =?us-ascii?Q?TThcD3IHjxs9MuaijD+RBb+rfWyKUFEByLrTq6qm25PohwzXHFqWFLVOGx76?=
 =?us-ascii?Q?hW4lQz12WjhUkp59eh7rsoFGdhURfUt6GtpKOgWveA7HvdpEDpw70lVKU6Tr?=
 =?us-ascii?Q?O70Ki7carrUxAYfdm8XN6Rkt39E6xG5JL+0dSOGFh8U666cE5oq845bCGhnw?=
 =?us-ascii?Q?JxOdh5S1hdRfIuDZ/qsiWbTzkpP6Aw2o/b24RygPBd5VZTSjp2O0IMeZiMIv?=
 =?us-ascii?Q?c/CDUw2dEA=3D=3D?=
X-Exchange-RoutingPolicyChecked: G68VQw7ZOimPDEiPjurv/pt+QuJJ6rxi8xlEPSduMT6RDEj2+3vNBV4vEV/Lj5329XHGnZgrj2z5Jr0O2wSZFsIlgmwb8ZWQm5n85yuG7uWEswP3PY2lli/A3IUpDMweSbwDC/dC534mItbzujRkC0amRnYQwc13sLKqVW92skAE+M5Zdgy05TCGvPqtp6rkL11NW+SffctiOAgSVgOcyEDratQeU9AZ7sHWyBl/aVI5Dek8BKe99LAd1Nk7ZBJg7ecoRANm7qu13OCgPvKSrK2McwCv9SVcY2+pBNpCF1ulKpEu53mG6SZKemfEzpuiXgtx7mkzLT8Vc8+6j5yZkg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 60e7a91e-9cc0-4d13-0dbb-08df507fcae1
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:23:10.7418 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hBLKoV7uM6Bjhxv7x3lfKWUXfQoh57R6My/0RlgSwO7KiAp7qC/vRbtny5haKH+6EYE3jIOy3dNJyhEpyP5Jvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6979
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

On Wed, Dec 02, 2026 at 06:26:34PM +0530, Karthik Poosa wrote:
> Add a device attribute to read and configure firmware TjMax fan control,
> which forces maximum fan PWM as SoC temperature approaches TjMax or
> GDDR/VR temperature approaches its thermal maximum.
> 
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> ---
>  .../ABI/testing/sysfs-driver-intel-xe-gpu     | 20 ++++++
>  drivers/gpu/drm/xe/xe_device_sysfs.c          | 62 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_pcode_api.h             |  3 +
>  3 files changed, 85 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> index b563b7e8a9d9..85091d44df9b 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> @@ -21,6 +21,26 @@ Description:
>  		This sysfs file is present only on Crescent Island devices.
>  		It is readable by all users.
>  
> +What:		/sys/bus/pci/drivers/xe/.../tjmax_fan_control_enable
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		RW. Firmware TjMax fan control.
> +
> +		Write 1 to enable or 0 to disable firmware TjMax fan control,
> +		which forces maximum fan PWM as SoC temperature approaches
> +		TjMax or GDDR/VR temperature approaches its thermal maximum.
> +		Reads return 1 if enabled and 0 otherwise.
> +
> +		This mode is applied by firmware on top of the hwmon
> +		pwm[1-3]_enable selection; hwmon pwm[1-3] and
> +		pwm[1-3]_enable do not reflect the override.
> +
> +		This sysfs file is present only on devices with fan control
> +		support, except SR-IOV VFs. Accesses fail with the firmware
> +		error if the command is not supported.
> +
>  What:		/sys/bus/pci/drivers/xe/.../tile<N>/memory/max_freq
>  Date:		October 2026
>  KernelVersion:	7.5
> diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
> index 9b734aeefd33..87ee91f51977 100644
> --- a/drivers/gpu/drm/xe/xe_device_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
> @@ -35,6 +35,11 @@
>   * lb_voltage_regulator_version - Voltage regulator version provisioned by late
>   * binding. Exposed only if supported by the device.
>   *
> + * tjmax_fan_control_enable - Report/change firmware TjMax fan control, which
> + * forces maximum fan PWM as SoC temperature approaches TjMax or GDDR/VR
> + * temperature approaches its thermal maximum. Exposed on devices with fan
> + * control support, except SR-IOV VFs.
> + *
>   * shrinker_non_purgeable_seeks - Report/change the cost, relative to
>   * purgeable buffer objects, of recreating non-purgeable buffer objects
>   * reclaimed by the shrinker. Higher values reduce reclaim pressure on
> @@ -209,6 +214,57 @@ static const struct attribute_group late_bind_attr_group = {
>  	.is_visible = late_bind_attr_is_visible,
>  };
>  
> +static ssize_t
> +tjmax_fan_control_enable_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val = 0;
> +	int ret;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
> +			    &val, NULL);
> +	drm_dbg(&xe->drm, "pcode READ_TJMAX_FAN_CONTROL_MODE: val %#x, ret %d\n",
> +		ret ? 0 : val, ret);
> +
> +	return ret ?: sysfs_emit(buf, "%u\n", !!(val & TJMAX_FAN_CONTROL_ENABLE));
> +}
> +
> +static ssize_t
> +tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr,
> +			       const char *buf, size_t count)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val;
> +	int ret;
> +
> +	ret = kstrtou32(buf, 0, &val);
> +	if (ret)
> +		return ret;
> +	if (val > 1)
> +		return -EINVAL;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_write(xe_device_get_root_tile(xe),
> +			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
> +			     val);
> +	drm_dbg(&xe->drm, "pcode WRITE_TJMAX_FAN_CONTROL_MODE: val %u, ret %d\n", val, ret);
> +
> +	return ret ?: count;
> +}
> +static DEVICE_ATTR_RW(tjmax_fan_control_enable);
> +
> +static struct attribute *fan_control_attrs[] = {
> +	&dev_attr_tjmax_fan_control_enable.attr,
> +	NULL
> +};
> +
> +/* Not probed: the command may only be supported after fan-control late binding. */
> +static const struct attribute_group fan_control_attr_group = {
> +	.attrs = fan_control_attrs,
> +};
> +
>  /**
>   * DOC: PCIe Gen5 Limitations
>   *
> @@ -463,5 +519,11 @@ int xe_device_sysfs_init(struct xe_device *xe)
>  			return ret;
>  	}
>  
> +	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe)) {
> +		ret = devm_device_add_group(dev, &fan_control_attr_group);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	return 0;
>  }
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index bf321ed19251..a217256f9e9d 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -95,6 +95,9 @@
>  #define     FSC_READ_FAN_TABLE			0x7
>  #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
>  #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
> +#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> +#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
> +#define       TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
>  
>  #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
>  /* PCODE_SCRATCH0 */
> -- 
> 2.34.1
> 
