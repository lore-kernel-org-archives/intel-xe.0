Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81F9606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ccTZ6V58
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABEC610E33D;
	Thu, 17 Dec 2026 20:31:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFEF210E33D
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 20:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797539460; x=1829075460;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=5kU6Ri3vv+LpNhN0UpPNLPi/LUTDbZzUU62V5GhmhZc=;
 b=ccTZ6V58Ll6SGcUm/R7/LCm1b+a625iOFQdqRcjgDmx0a4+rUBBVbl2a
 u3GE6+qDTvyj1tSt7fRpW9uv7vBbIN3ERI8YU2VBsYFuGdiOlpKc6XQ6G
 uI8apBnb+7ObgS43bMnKu+mI9TKM6cP8TnMLrfybIeDxY1gfspcG1vsY8
 94t6FJFGcw/f+r+SOh+Zv1RxnLGnbFGYuBYQEUniOErjxJV95APMce+E1
 PSrfGxlAijm0AM8oA65g2t9l2jDsRPZjoYk9lqDeBYGAdm01EzmbvqdG+
 OT0BOS9ma0irgfGmngymWemJqpcMIXHo0CPZ2JW+DRrzh7UB2fFLQCLnW w==;
X-CSE-ConnectionGUID: AWBUAKJMTkODx7qygdmLsw==
X-CSE-MsgGUID: TaNbT3oBRCuHqCOUmopXvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6554092"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6554092"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 12:31:00 -0800
X-CSE-ConnectionGUID: vzf6HlWkSnaey/Hp2g68oQ==
X-CSE-MsgGUID: E3yS+pnkRm+Tq0Ur4G0EMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17688693"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 12:30:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 12:30:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 12:30:58 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.0) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 12:30:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DebNaxarTQ+PffCuLh5068jaXi8+xX6QcPnO73Nu33bhq4QMdK3hneqaKHNYseiWjAM+zNvuzNQOoeHqWfn+lFp/KQy1Pvt6du/fHOe4bjl4L4Ooh9hekQyt4lUUC0bKFxKUOCbNo7z9abc4bjFjXNssahNeXjqvIe19m6psOcAC1j8WlkGJhjVFhPTFcutNqlxKCJWZdsNtElmXFu7jvrboG4+Ul6X3v85RtsLzAzhaHjMsaQTnz0/xZvsga858jU7gPp1vJDhRsJ+codvROOBZxYWNU4df5lvnmK5azklKc0tqTszQ7Cnr1di2pj613FjCcAe6v9zF0hJ0+QezOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5kU6Ri3vv+LpNhN0UpPNLPi/LUTDbZzUU62V5GhmhZc=;
 b=kqKKHycCcRKQEb0E8BPLjlTQCruzpwPhjD7mTPJB8TiZPfSXn0hLL8Ug2yqBOGNfNCUJ8aKtrRakqgFbocKhsRbCG6h45AtdzHZIKn7I2/78oWqnCZB3s/sUd7eNi+d0lroviR8/UT1OjccwOrKojIy1DaLSSfa6SYjDvEnnTJEW9pan/6hlS+COm/28AKU1k8NVspOxa4FduWQ+QAH3OQHIi4W1YcZJ1tjTQYOc1n2rXz2coyZY6KWD2exfBHp1rrYK1t/5rUm//D89hx4OhOgUTATDhS80C9+OIRTAdZr5//7yuSeId5+rrollbodZPKoNpZkuAFrV04OuGvRs+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CH3PR11MB733910.namprd11.prod.outlook.com (2603:10b6:610:363::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 20:30:51 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:30:50 +0000
Date: Thu, 17 Dec 2026 15:30:46 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, <ravi.kishore.koppuravuri@intel.com>
Subject: Re: [PATCH v3 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
Message-ID: <ayRGdrREaxlsVA_n@intel.com>
References: <20261217154020.1292492-1-karthik.poosa@intel.com>
 <20261217154020.1292492-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217154020.1292492-2-karthik.poosa@intel.com>
X-ClientProxiedBy: SJ0PR03CA0067.namprd03.prod.outlook.com
 (2603:10b6:a03:331::12) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CH3PR11MB733910:EE_
X-MS-Office365-Filtering-Correlation-Id: e9bec1a6-a6a7-40ea-57f8-08df5c7ca3d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|4143699003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ejl7RG8diC/z8VYKvgNDsPlEAmZmCE1O/BUyyjWKNytDpLkTx4+NH7mBXEKRY/yAeOqLpY6p9z6ZBpPqcJx3NI3ZoWjyweayiCd37mXYwtGW+F5Iy3vqHMEVSEW1aZIYmGOs3DHswY8QV2v01B2AH9l7wGX5E0M1mmbg60ZIHel4RbMpwfy5nNyzfyOqGKeYlT0TvbcdII6032JWQgeNA6HjTTv7uq2IwhtFZy0Z/lRh97yfkogQzQuZoBjkvkYAq4kg+D8tlfh5SL898he/i42XnANW8/PWX7MlvqyNVuR5D3E0QuHghNxAvszloSsn4xhAYI7WgQ4A8M0rQfS8RNTBPmbwxQrGSAnqqVTI4CaqR/YN+JL3PJA6E1rK8RZvSiftfdyYv9/T9toXLgIpOWh4BVl3PKb5EowJ+3eERt3CWqK3SOqDXCX43P28JOvnt/jLn1yW4D9FpanoLHckntuW2eCo0NCDktCkqPjemKHkXsN9RWUMscaU+PpiNbyV6T0cCp+6BlATYEt5ww8PR9OAfC2Ef3tvZtlUn0iwWdGRySrSlUVSeE9GYLYSrBRVX8YzApdC5Dm6PBHN9nnY0BGhicTFUI/hvT4dBlxtx5X6A+Gp5kLa/AtflzxbKi46SRllNu3S+w8LBbubJTupsXM0XcrpOi1aVaglb5sIPO8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(4143699003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XThBHkNT4AvCc5eHWb/bzxK7YUjeA8wB+eL6Uha8WOJVPM9Ej91g0Sm0B/kG?=
 =?us-ascii?Q?sdrrqdF8DWLfLsZfEtSjBbRrt9Idtl2FWlM4NFr/Pp/Xoqj1u4Kr4+No3aZ6?=
 =?us-ascii?Q?77lqrITlkn43GOk5s2zMeW1llkpxxvcpWh94rkzSfuSnU2bh0iVDX+jRnpdD?=
 =?us-ascii?Q?kjdHWREn/b8SIiQRMuBpvTGrNE7JWLmjx75YbfIOZ1Qkju0uzuZ8LDnWvMyO?=
 =?us-ascii?Q?JIpCEf+O3rO+WgzAA1ftRWHGvSztNzMs6+Mej9RLLatsgNAy3Wk2cynw3nz/?=
 =?us-ascii?Q?e0QE8makMToZQ3UO6EcgO2In8GOiyuQzxXQxAfWIeHDhjIgiCMRySGPvi5ui?=
 =?us-ascii?Q?1M2QOTk7WjI3rAm1Y/1XqAbBqGl4VLo9paLwkNjV8qWzdVN0ak8WsC5mvtSl?=
 =?us-ascii?Q?vvbztdBtUBGmaP4DSXBpwlsXX0gfO4GGpzX8+N/GdvdayqPCrLhwTT4ZtQNs?=
 =?us-ascii?Q?K/Vuq8ng4T7c9p9Bz+d3Rd4W0/rpyDmh04eDtppsFwjIEyi3AjHerFyqilaC?=
 =?us-ascii?Q?plp2DcAzeE1J8L2brr4DSgY98UmaqspqtZzyQKT7YIFSA23UdDmpC0QXluRj?=
 =?us-ascii?Q?t+FNtqca2JLpxQyWDZaA0OFukNKqChkLAeo8gSd4bHgC7tOkq6xCGhC6rEHv?=
 =?us-ascii?Q?4uqcQePs9UjjpFc01fbgrP8ic8X8vDvlDo32a6Tn+KzkxosdKS7gWrDdto0W?=
 =?us-ascii?Q?HIM8le/Va2pseKHVGwMZmvONz9cL5CteBDtmSqqI0DDMymy5sjrcPhNiAGZt?=
 =?us-ascii?Q?dCnCvGlgBg3DuhGFeOWJvF5gso92TNKLrMwzQLUMi6kqONp169Ekf+5TSY02?=
 =?us-ascii?Q?B6BeD4TiCijqMhSWKT9VQIHMNBQvm9zF9g3QLHUWjhDTLFttlAQuIfx+EUGT?=
 =?us-ascii?Q?cw5mimPmi4+RT5RhrOVdZG+oqGUkAIF/kZF65EQ/tEPWnMysRXZGzzTCHj/a?=
 =?us-ascii?Q?HKMumV9OztAVHZAaWZ9/VFWMwbWys2rG1I60sS83yYOAxvy+ueMwwrMoxprx?=
 =?us-ascii?Q?4ozoOoUM6+GndFhF5IlTByjeIDJqSIy+e6q7SwPum1CxTD99GyGd+u0wl7dS?=
 =?us-ascii?Q?C+pTEJQLhMpOJ8LnajeJxuJF9gsNIU6qgPUWvLWJ9SvZJ7c903XuJnLMKlDS?=
 =?us-ascii?Q?l4pTUgRPU6YjZa/eVfb9CyQ3gOM0wBs5Ks1CPjrRfpX2gQP0saHQoOvilnwW?=
 =?us-ascii?Q?AuDuuZJWl54Qq/a9nKG0XnAJILiXV6d2ykFpIYQhgRNWYMsWXsLUTjH+CDb9?=
 =?us-ascii?Q?gAj4yG0UhrhezTDDN34/FLqH9W6psYKXpm09rKYn05sv7qY8Iu+tIuAVOF3/?=
 =?us-ascii?Q?ePRL+VhkJQoAtUbkAXOgzEgwUYD6OzrCecmKhZaV+wDJgtV4b/7BwTUTICl2?=
 =?us-ascii?Q?bk12ofcDbe+gOwIDpa9PkNkQ5d6UsADp3927ttnY/ORt1QIs0jFRrTqNGZhM?=
 =?us-ascii?Q?3RkFMFNcHHf1K5AWejskWB7XtfouEYXLsVJm6yitEXP+Awb2ukycK6NINFXU?=
 =?us-ascii?Q?6IZ6oIUl9sRn1Jq59fNdk/dLGqulU6nJf8fix7uMFtcmgyZootPTclkQVqSz?=
 =?us-ascii?Q?vmtBNM+JdWRu1quwI9gbtJCfaYigz3mEbL5h/jZrbyPLMleyDiWmA8pD91YM?=
 =?us-ascii?Q?oHEW7hskGleaUmISebuehGKajN0Ror3NBBCdPgE5Aqp9+9D0umqUwQ3BdcQa?=
 =?us-ascii?Q?++1//8GLWydzyuzK+FBjnNmRlIliHeNbaJunlxbEwfpU5L2XwbN2IKh7J8xs?=
 =?us-ascii?Q?olijc2Aj6Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: aEtdHMqwuZV1+iZ/UT3Z1s8tT+wUpwYPNVf8HnTtXiTu4kzVVdnMtrh1Xu6gzj0m68uJpy0lw2xYELVky/jF7MNjK6hyojWRvYKCaXmCgctUKgiOClpwwHJ1wbdtj8fpfpE+YByvk8ndiObzGWYksHPFp5TtUa7dYY5Ob/SLZgAeFd82K4JT4FbcIqgMOAaYzeCMAb3MWrWfpo81xP6WguwJ/zm/2NZ69Szji/lahmQ/FaFHtJ8rhNUAaXSCUDD/8kYFzThy8MT9rOyRN2URj6MxzwcsjPixMSLHiJCWg8vjH8v/SYcuJwVPXL9Sxs+H9S/JnRIpoJMbqb4iiaw5hg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e9bec1a6-a6a7-40ea-57f8-08df5c7ca3d9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:30:50.7689 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 90o3zNS6JNAZdscuDTGUwwhN170s9SyCY+9Lbcx014gsFXgVy6oQIV7QlRkHEo2es1KXwUuwF0Uh84zRmUx6MQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB733910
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

On Thu, Dec 17, 2026 at 09:10:19PM +0530, Karthik Poosa wrote:
> Expose temperatures of platform voltage regulators VR 0-3 and composite
> temperature, read from PMT telemetry, as temp86_input to temp90_input
> with labels vr_0 to vr_3 and composite.
> Channels are placed after the VRAM channels to keep the existing
> temperature channel numbering unchanged.
> 
> Only input and label are exposed; critical and emergency limits are not.
> 
> Supported only on CRI, not on VFs.
> 
> v2:
>  - Add missing PMT sample offset of composite temperature. (Rodrigo)
>  - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)
>  - Changed warning log to debug. (Rodrigo)
>  - Add a debug log for unsupported PMT temperature channels.
> 
> v3: Rebase.
> 
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>  .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 19 +++++
>  drivers/gpu/drm/xe/xe_hwmon.c                 | 76 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_vsec.c                  |  5 ++
>  drivers/gpu/drm/xe/xe_vsec.h                  | 10 +++
>  4 files changed, 110 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> index 81c0c8217d4a..091d7695f5a4 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> @@ -235,6 +235,25 @@ Description:	RO. VRAM channel temperature in millidegree Celsius.
>  
>  		Only supported for particular Intel Xe graphics platforms.
>  
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_input
> +Date:		December 2026
> +KernelVersion:	7.6
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Platform voltage regulator (VR 0-3) and composite
> +		temperature respectively in millidegree Celsius.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_label
> +Date:		December 2026
> +KernelVersion:	7.6
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Label of the platform voltage regulator and composite
> +		temperature channels: "vr_0", "vr_1", "vr_2", "vr_3"
> +		"composite" for temp86 to temp90 respectively.

Missing "or" before "composite".

The PMT definition names these VRs: GT (VR 0), SA (VR 1), DDRQ (VR 2)
and DDRQX (VR 3). Should we use those in the labels, like "vr_gt",
"vr_sa", "vr_ddrq", "vr_ddrqx"? Or are you trying to be future proof?

> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
>  What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/fan1_input
>  Date:		March 2025
>  KernelVersion:	6.16
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 30b2cbe9ec7a..55d2d4f82d78 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -58,6 +58,11 @@ enum xe_hwmon_channel {
>  	CHANNEL_VRAM_N,
>  	/* Compile-time upper bound; actual channel count is hwmon->temp.vram_count */
>  	CHANNEL_VRAM_N_MAX = CHANNEL_VRAM_N + MAX_VRAM_CHANNELS - 1,
> +	CHANNEL_VR_0,
> +	CHANNEL_VR_1,
> +	CHANNEL_VR_2,
> +	CHANNEL_VR_3,
> +	CHANNEL_COMPOSITE,
>  	CHANNEL_MAX,
>  };
>  
> @@ -1055,6 +1060,7 @@ static const u32 hwmon_temp_config[CHANNEL_MAX + 1] = {
>  					 HWMON_T_INPUT | HWMON_T_LABEL,
>  	[CHANNEL_VRAM_N ... CHANNEL_VRAM_N_MAX] = HWMON_T_CRIT | HWMON_T_EMERGENCY |
>  							 HWMON_T_INPUT | HWMON_T_LABEL,
> +	[CHANNEL_VR_0 ... CHANNEL_COMPOSITE] = HWMON_T_INPUT | HWMON_T_LABEL,
>  	[CHANNEL_MAX] = 0, /* hwmon config terminator */
>  };
>  
> @@ -1080,6 +1086,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>  	NULL
>  };
>  
> +static int xe_hwmon_temperature_decode(u32 reg_val, long *temperature);
> +
>  static int xe_hwmon_pcode_read_thermal_info(struct xe_hwmon *hwmon)
>  {
>  	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
> @@ -1171,6 +1179,59 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe_hwmon *hwmon)
>  	return TEMP_INDEX_PCIE;
>  }
>  
> +/* Platform VR temperature from PMT in IEEE 754 format. */
> +static int get_pmt_temp(struct xe_hwmon *hwmon, int channel, long *val)
> +{
> +	enum xe_pmt_sample sample;
> +	u64 pmt_val;
> +	long temperature;
> +	int ret;
> +
> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
> +		return -EOPNOTSUPP;
> +
> +	switch (channel) {
> +	case CHANNEL_VR_0:
> +		sample = XE_PMT_VR_TEMP_0;
> +		break;
> +	case CHANNEL_VR_1:
> +		sample = XE_PMT_VR_TEMP_1;
> +		break;
> +	case CHANNEL_VR_2:
> +		sample = XE_PMT_VR_TEMP_2;
> +		break;
> +	case CHANNEL_VR_3:
> +		sample = XE_PMT_VR_TEMP_3;
> +		break;
> +	case CHANNEL_COMPOSITE:
> +		sample = XE_PMT_COMPOSITE_TEMP;
> +		break;
> +	default:
> +		xe_dbg(hwmon->xe, "Unsupported temperature channel of PMT: %d\n", channel);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
> +	if (ret) {
> +		xe_dbg(hwmon->xe, "PMT temp read failed: %d, channel %d\n", ret, channel);
> +		return ret;
> +	}
> +
> +	if (mmio_temp_valid(hwmon, (u32)pmt_val) &&
> +	    !xe_hwmon_temperature_decode((u32)pmt_val, &temperature)) {
> +		if (val)
> +			*val = temperature;
> +		xe_dbg(hwmon->xe, "VR temperature for channel %d: %ld\n", channel,
> +		       temperature);

do we really need this one? It prints on every read, and also for
composite, which is not a VR.

With those addressed:
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>


> +	} else {
> +		if (val)
> +			*val = 0;
> +		return -ENODATA;
> +	}
> +
> +	return 0;
> +}
> +
>  static int get_mc_temp(struct xe_hwmon *hwmon, long *val)
>  {
>  	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
> @@ -2024,6 +2085,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
>  		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
>  	case CHANNEL_PCIE:
>  		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
> +	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
> +		return !get_pmt_temp(hwmon, channel, NULL);
>  	default:
>  		return false;
>  	}
> @@ -2104,6 +2167,7 @@ xe_hwmon_temp_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>  		case CHANNEL_MCTRL:
>  		case CHANNEL_PCIE:
>  		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
> +		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
>  			return hwmon->temp.available[channel] ? 0444 : 0;
>  		default:
>  			return 0;
> @@ -2190,6 +2254,8 @@ xe_hwmon_temp_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>  			return get_mc_temp(hwmon, val);
>  		case CHANNEL_PCIE:
>  			return get_pcie_temp(hwmon, val);
> +		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
> +			return get_pmt_temp(hwmon, channel, val);
>  		case CHANNEL_PKG:
>  		case CHANNEL_VRAM:
>  		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
> @@ -2888,6 +2954,16 @@ static int xe_hwmon_read_label(struct device *dev,
>  			*str = "mctrl";
>  		else if (channel == CHANNEL_PCIE)
>  			*str = "pcie";
> +		else if (channel == CHANNEL_VR_0)
> +			*str = "vr_0";
> +		else if (channel == CHANNEL_VR_1)
> +			*str = "vr_1";
> +		else if (channel == CHANNEL_VR_2)
> +			*str = "vr_2";
> +		else if (channel == CHANNEL_VR_3)
> +			*str = "vr_3";
> +		else if (channel == CHANNEL_COMPOSITE)
> +			*str = "composite";
>  		else if (in_range(channel, CHANNEL_VRAM_N, hwmon->temp.vram_count))
>  			*str = hwmon->temp.vram_label[channel - CHANNEL_VRAM_N];
>  		else
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index ae545d97fe06..c5c6e336de34 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -885,6 +885,11 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>  	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
>  	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
>  	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
> +	[XE_PMT_VR_TEMP_0]			= XE_PMT_SAMPLE(28, 32, 0, 31),
> +	[XE_PMT_VR_TEMP_1]			= XE_PMT_SAMPLE(28, 32, 32, 63),
> +	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
> +	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
> +	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
>  };
>  
>  static const struct {
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index bc37e5f0dbda..17b72441855e 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -27,6 +27,11 @@ struct xe_device;
>   * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
>   * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
>   * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
> + * @XE_PMT_VR_TEMP_0: VR temperature 0
> + * @XE_PMT_VR_TEMP_1: VR temperature 1
> + * @XE_PMT_VR_TEMP_2: VR temperature 2
> + * @XE_PMT_VR_TEMP_3: VR temperature 3
> + * @XE_PMT_COMPOSITE_TEMP: composite temperature
>   * @XE_PMT_SAMPLE_COUNT: number of samples
>   *
>   * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -49,6 +54,11 @@ enum xe_pmt_sample {
>  	XE_PMT_PCIE_LINK_L0_RESIDENCY,
>  	XE_PMT_PCIE_LINK_L1_RESIDENCY,
>  	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
> +	XE_PMT_VR_TEMP_0,
> +	XE_PMT_VR_TEMP_1,
> +	XE_PMT_VR_TEMP_2,
> +	XE_PMT_VR_TEMP_3,
> +	XE_PMT_COMPOSITE_TEMP,
>  	XE_PMT_SAMPLE_COUNT,
>  };
>  
> -- 
> 2.34.1
> 
