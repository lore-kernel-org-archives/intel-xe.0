Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3F8606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O+jzk2me
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE23E112251;
	Wed,  2 Dec 2026 14:47:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FD4E1121A2;
 Wed,  2 Dec 2026 14:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796222820; x=1827758820;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=N3q6vlZdCB13KEirWoZoSLhiux73txqT6I1QkqFzt5w=;
 b=O+jzk2mepFDC2ZW3ExPw7XqdfQNhRp5NeN/PaJP/m7MkRevsMiYMS+4r
 /EG419SJN/ulKwvfIDpGgK2myBVYA4486GPwQdKQdCPF19hcYQjIpla1q
 nPDafTAonWRzXnhFQ0V8BLsm0GY6xAasmnR/JsNSDnG0ymCQmdhNM34td
 WFz8wtBpW4Sm+a4+5YQprf5D9D3D2SDgFEpULdhX+vShvIjwchNfmPrjY
 y29ZJaZGuHadOSpgPMUHzWk5YcMbTjOgn2RkKRjiuxOWebQtGuG1Y8Cnx
 6BI6WB8O0zqCehcyvFXENHLRZ59K/iR3dFWyflQEhyxTAwHmb2U+PTkoq A==;
X-CSE-ConnectionGUID: w/rGVf2WTn2yehbVIB+Y0w==
X-CSE-MsgGUID: sSLjYJvTTU+tmfzHHkOyuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150397"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5150397"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:47:00 -0800
X-CSE-ConnectionGUID: m3gKarc8SLiknctfBPHvng==
X-CSE-MsgGUID: xlk5BRXRS4qVMm+TQLgwnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13394846"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:47:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:46:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 06:46:59 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:46:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GhWOGlUzBO2Aplg0JjgAqhpW340GJ3dTC2QI5+o4SvVdz/xKIVhLMOPNnBFLTZayna49j8qf1d6u7L3GeJi5NcLvjgrgL2Qxvp8JQ1oLOl9WMOwkxEue/+TfLANK2/H1SNeUzweIOA+dqFAcrY1nTtAm2J4gEsUWEq5KPI60fFCEjNPnJC8yQrW3lbW8IhUWu/cyZe1RxzKtPiwFV1ZZnyAmVstfXdP0vp+hD1ulOPj5Cv4dB5VpR3voMPXufiMrBtmYAKeG+eC9zHMLrGaMHuxJNMh4oA1TLCi/cn8zZWTZKTr8CxLOC3PVMjUtPZbr8jifzYg1yMsARsqlxiQxiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N3q6vlZdCB13KEirWoZoSLhiux73txqT6I1QkqFzt5w=;
 b=lZCO7kw/BnsxbjimVTssxiRd2+OjVNyyXzUPXM4kwZTJnDkMr9ORcAJZ77w62mpaKJPgduE9nvv60tyTFw55Z1rYoFZpYgfj0m7PxemdLxzMeGAHZ5bg6/lzKoLnWj6zO2snm6wbtKHnNh/uRel0OSfezHawi9c6oPvcfDaf66/y1KZDIQAZRXhiX4nygtG7rUIAJUkzb8gPjkyXVevaMTv/WV+0GDVIDdUro9dzdvhjDTZtfR2yEPNUUACkhe8j8JiZmbXWFdDSaYKrMldc26U1Hy68WOXE2UsbCwDq8qRF/IX8lKgQV0I2m2Msai7TfD1GOGiY4piSpSrVHecKBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by DM4PR11MB6406.namprd11.prod.outlook.com (2603:10b6:8:8b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 14:46:54 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:46:54 +0000
Date: Wed, 2 Dec 2026 16:46:47 +0200
From: Imre Deak <imre.deak@intel.com>
To: Mika Kahola <mika.kahola@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/i915/display: Select AUX path before power-up
Message-ID: <axAvV0P0N-rYAfyG@ideak-desk.lan>
References: <20261202114932.3985646-1-mika.kahola@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202114932.3985646-1-mika.kahola@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVX0EPF000982AB.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::3c4) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|DM4PR11MB6406:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b95780e-26be-42c5-73b2-08df50831b11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|18002099003|22082099003|261009223027099003|10067099003|261026140227099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: YoQUini7Jp6bw+7SsRvnY7wi6Aj7gK0RJWlcpywD9zYAYLEgDRVQNd6FcBk12cv8T9YcLWzQu6imDkkYqYeysZwFMiNObyl+OtaSavigHjVKScDPn3Gi91jFyVH8LiDp6qasqLIDZbw90eSfUO7XDugnhPeVbOGEHZQiDbl8zqIBd3mriCUeRYvCVp41PKtRq5RWNt0vsAVttgiLUwGnLGvAEfHAOBHErVQbleNYTPsVKkdFR6AkTw6/WmNXI1J6onFEOUwZ4ZF7E4UpPxX8vHifK1Qt4IPjD/4jofsUrX5+aLiPq5K2o+GOCqorJ4P1z0oR5fbzYy9cZglGQQq5rKVSO6pmvhFyafc+RHpoU7wMMslkP4gWH8eHy0azAnYjNKd4JaViXztNSp6mkN/xqwohjP0XF2Zq8S23X++XY8FHMuDFDuDSCcQ7bvt1wGI8Bv633uI9wQitvj25nFq3pY0i3o8AVwze2IEVvhzQErXQYcx0BgkJ8I32Jyih9iNmxU5x4JJAGbCB7jQemsEZc0X0TG6IMvh81CF2JyA/CwSbnQM7Pa72u5Alg1qKWy4tapQXLOebuFTEK1TjOdhxWkgg2UYFHxWJSVHOwjwu7/T7UizxTH41tZuRQKUUV3Fg1VCydY1FSbqy+UDhfIAqMWcpFENfuUubJjMyrwb5wTs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(261009223027099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HvwLmHJDcytKDa2ZPOeBel4QnP+zimBbVNG44Fw5w7KTpgUgNKjjcDfMRvI8?=
 =?us-ascii?Q?SabXXZX9VaSsMmpdXeZ3pSIGdxe58bqq/3nxOuMZZcqLypq1rGyuTNq0kTBL?=
 =?us-ascii?Q?0joYggR2BVcmhcB1veAdRSsuxWpjTYNxf8lSBUMoGJsuhoWKliVHECnnnz79?=
 =?us-ascii?Q?hH71P6F2Ph500IjTDXuR3wu6T3s/34w5w+LC3/RKLVgLYt1l/TbvrI/rr3PE?=
 =?us-ascii?Q?QSNSbcQNZqfAPp1Vet5vrRZKvmW/pGmppM5svZVpFh/zmlju+jIshi67JhA1?=
 =?us-ascii?Q?3MgkyYR+ETBS4sdScFnRcmwwi30kzswayRwpKwbzetqQqAWsH5XeVXWOhpwn?=
 =?us-ascii?Q?thoWnoC0NmffBd+SpzQfw0qjyKM+Jh/5MdtfSdtTzKiXgFBqo56LvO408BZw?=
 =?us-ascii?Q?fb5zJ/8G/0QMUPwifb1FmnIBX0UVTvzQofO9B2GGZA1FoojBWUGDHdkiEzOJ?=
 =?us-ascii?Q?qGpF29ptq0GxJ7c4NACdmAqOAV8PV0i6LtJM12GhK5RnD54xyoqlm0QE8dqq?=
 =?us-ascii?Q?faFFlZOl5bSjHEpG7dqtqk28M5xc3L6w0l2HSornA5PFuIzaBGSkPBzrP6Xp?=
 =?us-ascii?Q?2grDlTKMxBk6/HiMyXx2Gxf5ASPjojaeF0LDZuZz6spWcrz/3P36ujldRnqd?=
 =?us-ascii?Q?CCCZuz1CMpKE4Vbsb/x1dx+trN7sD7KatKZUmSyBpsakS4sd568dLGH5NCgg?=
 =?us-ascii?Q?DCFOiEx89biWSgxgt+ZjyFuureYoSAXqTcsF/b8l6LUp6ihfKgIgnry2WLyn?=
 =?us-ascii?Q?xc4WOw48WJCsuPGbgASWqyeWyFtW7gESMz2uamL3DA80TWtaqK/8KotnzHm/?=
 =?us-ascii?Q?AKAYR1wCP+39As3ySkT/gT0IR0jDqxvOMsCL7dJ5HG25iyT+7qfqlLXe1L9U?=
 =?us-ascii?Q?gAUY7u+eZOARQBTAK9VUvmtR1sBQAklXMmHx6QUKmLbJyQ8mrNcP8yWuWSs4?=
 =?us-ascii?Q?33kHOSo1sUyIYu4gHc5Jvr8++459Omu0KtIYKKRzeKiyhsfVYz6PLjppKieO?=
 =?us-ascii?Q?y674hQ1D3LzNwJUDFpBEIPou2Hp7DcDEKRkMfo/ACVPwmw0IFAhg7wCxwdo9?=
 =?us-ascii?Q?oL2CzqJ6J6F3zEtdtbwmRDrQWXcCB8vPe8iNLqUhJ5KU4PP7YneQGP1O/DgC?=
 =?us-ascii?Q?fwoJsduc7wV9+gzynuuxgPYErTE1lm/EXgcJZAa70ghUI2Dqu+cNxoWnjgaS?=
 =?us-ascii?Q?8ndBuZNIMi/V9j3XYxE2NFVqsxxXJ142/dLPKLdWGvy2bAMUyznMV62KSL9d?=
 =?us-ascii?Q?FYcnQqfv2fS4HN9ZzvB3lapiZGplNfLFBCpDvl+k44v8CkGiqot+tAderaMR?=
 =?us-ascii?Q?1AroMyO3EweaF34+zVZA1M8CfAFdHEfcSPRd7sYmZ+1g8dQnUtI+Wem3pqqE?=
 =?us-ascii?Q?MWSgUSiavcNedTbqV+S5F/HthlV3esw9VT0IAhqOV+i/VDbZ9z6H9+ih3bIj?=
 =?us-ascii?Q?DQlWj7hv9bekLj4FG/TAOsBo1PIGAz15+q1HdXPgjq+cqGigfazQlpBUhIag?=
 =?us-ascii?Q?X/3WaMgtdA32YRrYlro10YSKRDRy7wnP7chxehHU0DWzdy9tocx2cfZZo/VK?=
 =?us-ascii?Q?3HkZ11520oJWso4h6IlOkEBn5pX3IL23AhRb3ZYepKJL1MJEXbY+18jVWxC4?=
 =?us-ascii?Q?taaAXcKi5jZnx9fLXCYeTHT8BE/NtOw9zMJE0T4iWpGTdRiZxGqVwKYt0v8x?=
 =?us-ascii?Q?CA+duYdKYxZQ5WNQhr3xYOEGhIoEMtZfo6tc8imLSolQMEEHoAMl2d3jzxdT?=
 =?us-ascii?Q?tXdvYmkatQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: GxyBvaN1pQmguBm/tqBOHRUZsGr83inhcoB4nsLS3wtq79fHzR/BJLebDogYlyh7KoawrTRhudm4NajgAcpNFG6m0NQdITAQy4Uum2Lfw3gZnbq9Pfq4rueTPtSh6t3Rjwf1jwXNjKrhyE99ueE+VgHWjTpRN7R6C5dMVGH4kTZezu70kAXb1QxEZhYc+ne8EzoMmOGD0Ab8dS/raKMnLjTuCmcOE9fdss/xUYwfgT25pB155fH0OzD1pYnn0OEVr+OxGtw5aC9n8UTDw0DsmoFlbd6LeXBQ1w2DjUvucgL8LBpOJp/t0iBeZXiGuopAQpGluGNw6sc3oxo9nHZt2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b95780e-26be-42c5-73b2-08df50831b11
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:46:54.2071 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /wUQNWXeiWdQifmcLeMZx0YgiHKzMSxu812ON7+cAL4nO5R9yHZVWdTtcixnGWlIjE8OSJuMwVxsWx6SkSDwTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6406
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
Reply-To: imre.deak@intel.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:49:32AM +0000, Mika Kahola wrote:
> Select the AUX I/O path before requesting power on LT PHY platforms, and
> clear the selection on disable.

The log should mention the effect of not doing this, i.e. timeouts after
the first disabling and that an AUX transfer on completion leaves on the
flag, and that only a recent bspec changed made it clear that the flag
should be set already for power well enabling.

> 
> BSpec: 68967

Let's also add 65247 for MTL+ reference (and perhaps also the ones for
ICL and TGL).

> Signed-off-by: Mika Kahola <mika.kahola@intel.com>

> ---
>  .../drm/i915/display/intel_display_power_well.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display_power_well.c b/drivers/gpu/drm/i915/display/intel_display_power_well.c
> index cc91eafb30f8..71ccf14ad67e 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_power_well.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_power_well.c
> @@ -1941,18 +1941,25 @@ static void xelpdp_aux_power_well_enable(struct intel_display *display,
>  					 struct i915_power_well *power_well)
>  {
>  	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
> +	struct intel_digital_port *dig_port = aux_ch_to_digital_port(display, aux_ch);
>  	enum phy phy = icl_aux_pw_to_phy(display, power_well);
> +	bool is_tbt = dig_port && intel_tc_port_in_tbt_alt_mode(dig_port);
>  
>  	if (icl_aux_pw_is_tc_phy(display, power_well))
> -		icl_tc_port_assert_ref_held(display, power_well,
> -					    aux_ch_to_digital_port(display, aux_ch));
> +		icl_tc_port_assert_ref_held(display, power_well, dig_port);
>  
>  	/*
>  	 * This is the same register the AUX engine is driven through, so
> -	 * mask Send Busy out of the read-modify-write.  Otherwise, if a
> +	 * mask Send Busy out of the read-modify-writes. Otherwise, if a
>  	 * transaction is still in flight, we'd write Send Busy back as 1
>  	 * and trigger the transaction again.
>  	 */
> +	if (HAS_LT_PHY(display))
> +		intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
> +			     DP_AUX_CH_CTL_TBT_IO |
> +			     DP_AUX_CH_CTL_SEND_BUSY,
> +			     is_tbt ? DP_AUX_CH_CTL_TBT_IO : 0);
> +

I don't think setting the TBT_IO flag must be a separate register write.
I suppose you could use clear_bits / set_bits variables and set those in
a platform specific way. I think LNL should also set/clear the flag,
matching the updated bspec sequence there too. I wonder even about MTL,
it would make sense to me if we needed to set the flag there too, since
the same thing was needed already on ICL. Maybe set/clear the flag only
on LNL+ for now, matching the bspec update but do ask from HW guys if
MTL would need the same (since ICL did need it as well)?


>  	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
>  		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
>  		     DP_AUX_CH_CTL_SEND_BUSY,
> @@ -1981,6 +1988,10 @@ static void xelpdp_aux_power_well_disable(struct intel_display *display,
>  	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
>  	enum phy phy = icl_aux_pw_to_phy(display, power_well);
>  
> +	if (HAS_LT_PHY(display))
> +		intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
> +			     DP_AUX_CH_CTL_TBT_IO | DP_AUX_CH_CTL_SEND_BUSY, 0);
> +
>  	/* don't write Send Busy back as 1, see the enable path */
>  	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
>  		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
> -- 
> 2.43.0
> 
