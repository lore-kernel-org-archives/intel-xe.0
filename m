Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02193606A33C
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 10:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cltKPMsO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA76010EEFD;
	Wed, 23 Dec 2026 10:25:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC30810E406;
 Wed, 23 Dec 2026 10:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798021530; x=1829557530;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=w5OpLitWq1P4d2+1gPQFThSXIx2BSXdgNJwg7+6TkpE=;
 b=cltKPMsOlMIs29hY95cWsClXzXNwsraK2UJZ4XZomtIt+Nm70brBp5hH
 vnxun5pbEUGzU3KHhEq5W/zuH74bJAbi2T2DceYceJlAs2xX3cFggJTGQ
 ymPFf8Oy1JLW7LQmGtqRcIM+vQ1IgYsS/6EwXjopq2KxHKpRz2Kz1LFh5
 596dXlJywobTfgBsmiQ3CvSzomb2AUVQtyd4pFC+63mYRdNHMz88PiP9Y
 0syFAjCegAcJ+oxnVSP/CIVXqYgYnMkBEQ5Mv34gCRdFTZ8b3FnfaCeQ2
 /uiXE7+faCgyiUP2axPc5a5IzaQOT/kVHje6uev2fUX5dShudcePxxD0g A==;
X-CSE-ConnectionGUID: IiwyV7d3SSS42plJwwEJtQ==
X-CSE-MsgGUID: 8MHCWn0bS3aZ2icZdmejwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6744475"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="6744475"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:25:30 -0800
X-CSE-ConnectionGUID: fROmIYmsRnKDzQmhPg8Dpg==
X-CSE-MsgGUID: Me3kwvt9T8iDzB3qGvdkuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16112648"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:25:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:25:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 02:25:29 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.0) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:25:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jShOUEaEpVnCnHnfrSOecOfsrM5stfEsdVG1VnTRAxDHHDtr7SGgvcxLwkqG6ot5LSPMuTG2YWTdMKQanDjJfE3nfDKKHdRb5RwdUnxjp4RBJCMXuWifHZBVEc3CJMapEKZ6RufV+MrHLh88Ed77lGRVn1/vn/WK06rtZgHqx1jCNjeq+lvJEUFok208m1kfqYDAvuo8dyS3JBI9PFG0WD5Q4pYus5wl+6UxSWAIHAsPSLNq/pfyg8cgiSWL115JVr0rH40mKyd9naDULSBap++reE6/54Cijpgu99f22RRsahj6u5VX8OVgdxcX/M2DylEwQtmVoSQfO/+xFX5nkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w5OpLitWq1P4d2+1gPQFThSXIx2BSXdgNJwg7+6TkpE=;
 b=cDwE9e635Q3GCa58JiUdVfSMDRWLbBSVgEHjH7MMiSQAel6urF/c68QrR796ODUFEpKlV1kOZbF3i00Dkp2DCqkIUrPaCoBvB4E/7Fn5yf55RjibxIa5FBakKeowWOMQIC+pzdMjuHSXvjusEet/2L+c9Vo2xVtkbapDzoNfSBQrVFNKSgcLip1Mk2LYoplQNl3TEDih1klXeG5++3dVT6bw+55hq0W9fEjX53jOJvWq1fvwKwRGty75nFHTnHnkdKBz+rZT26D5QDUAWckYOHPlqDOukLIjo2bQ5mQ0EwVIoMA3pe8EsWuRJFH8FMuX81vhGPwuJ2GldjNNZ22YZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by CH3PR11MB8467.namprd11.prod.outlook.com (2603:10b6:610:1bd::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 10:25:19 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 10:25:19 +0000
Date: Wed, 23 Dec 2026 12:25:12 +0200
From: Imre Deak <imre.deak@intel.com>
To: Suraj Kandpal <suraj.kandpal@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <ankit.k.nautiyal@intel.com>, <uma.shankar@intel.com>,
 <chaitanya.kumar.borah@intel.com>
Subject: Re: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only if
 the sink is gone
Message-ID: <ayuhiDJUbN_yplKC@ideak-desk.lan>
References: <20261223054718.1890970-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223054718.1890970-1-suraj.kandpal@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3PEPF0003BF0C.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::145) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|CH3PR11MB8467:EE_
X-MS-Office365-Filtering-Correlation-Id: 568578a8-aeb0-4d9a-06ca-08df60df0afb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|11063799006|56012099006|261009223027099003|18002099003|22082099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: mNwuXKzsEdgMl+aVCYUvocGgDVQFRAkxcyg0c1u6KCO3ZHuFEP2OOT1Z1KcjPqO0mT9aSNln1+O2oXUrFvsHAiMzenbUd5bTRfHXGO6AVlsoo/tZG8qEsAL0C2mc5ngpuPbPAmWRERq7CbLjK87VnMal7fmExmJGydH0QULArthmytO7oS3FQ1NjrmdhWIDIm98tTaeaqulTJ9hb6BYDpVMGF0TeDfKsy9xMrIaxxlkxiYqsmnve9K7FL5VusP3RyiLToJ3M2fcJHzpkuAgVprj/ZtDKEeqgpo9stV0iwAbQQVjIKKmf/7Bq7swXexrojLcadYHzIhiazU//LPM24821KaKNNxJxj8Ku0ltSI+oSuSa2c8LXpuLb9Awy2RY9DPD+CFgJXWJPatG8H4Mhz5tDdfhbzJw6lRqcYjxi5b6/WTU6H0DzeAxy3z5LTrfYH1ReszxYTgoau9PvcZr3u59zaSwwhu92f1pugVkQYw3UakIyYVLThDRwNHTVmEv642tL5LFC6h7nC17choC/eb/ENDvpI4tGR2rs1ADIm89GF6e1eP7bN25b8CYs+b9U+3LZZzOERNTvd4sbvw5zmd8VBXt03fqcTNeZpIYy9yECUSs0rbiMMiie8oJ92feYejIpEeEK86fD4hcRDQWNSm0KYB9Gv0Avjzg6z6MBOMg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MVVoOwAzHmyVaMbkIbvBIiknlKWYxzmYtH8znGCpNz/+iDKfJgFxSQusF6/h?=
 =?us-ascii?Q?EMK+nKJWsNjnZ6X3eQwW088Dgg4V7DT7Xvpmpr1mvvcDE3MNZH6q039YlP6p?=
 =?us-ascii?Q?X/+/4IVy38y4nG9iOWjwx12jxsDqyfTazwdFtOa2jq7L5t++HVGfz1U0sTnc?=
 =?us-ascii?Q?lUF/RlZIQraADpbY7FZTukXa0qVyV4QBx67eTpzDm+VOQ6pHl6HhIhXk3z6D?=
 =?us-ascii?Q?tqnqjKvshp7u8OWfN2mS+cYxiElBsU/PwzASmfWsvNVokgniLf4zRQtmQ7iR?=
 =?us-ascii?Q?5BVtMEIQ9TQGadSwwel1qKhBoO4RMRIh37XOp+EqV0CAn0pkVW4MSG9p7D1n?=
 =?us-ascii?Q?iJebjiPZJs/FpQ1gKt0WXHeueuSIfIjFvM797DOUOjbFtbCP3TH+G11VIXwk?=
 =?us-ascii?Q?TcUJRUPMsMOA2dXj+fgzsuUpzakVNA/36DFrSn/zgL6rmz59rVMbQpfOo9e5?=
 =?us-ascii?Q?Sqy+1klJvCJGVLZ7yQ6Srgxvjnirdp1Uj5LjiBpxZ6lHQ/RiEC8RuUR+4Pxk?=
 =?us-ascii?Q?jHovMcrvKQH5BRt2jb5HKH5MtZw2ewNTpMPRquAuDuuXDkzAA+WqMagYrYQ+?=
 =?us-ascii?Q?a8QwF/xPeyWT6zvsSSO/5bKBvKNWcuNj1q+lwzULNTy9v650p0ESFgRjJkRH?=
 =?us-ascii?Q?L6EBi3IWSEfeGxISChK+zeq9vruA7eGNCdnmZrBcDTidskZNIRvo6W4++ee5?=
 =?us-ascii?Q?m1ovd4cWOAmbUBm6SNQ7VUmuQw5Jvyvb4SrajNVE8DHpwl8rszodW+BYaP9x?=
 =?us-ascii?Q?bQ67sMiJxMtogrNtoG5uQdKHMkOEEeI2H5rlOM6fYdCapCDWf2PySNxpkRAO?=
 =?us-ascii?Q?Rinq5YGijEq6aApG/kUH7ZtAXX8wEg8QbpBx/RX+aZ3mx0LNUTSjCd34TGzF?=
 =?us-ascii?Q?KMulz4aMqi3ICTgwWmoZytJA4mxBpB0I/vt8aVMQai/ac2BPp2EpjWEqOUBq?=
 =?us-ascii?Q?Zqzeq6yxKhzog/IYOTcVNLvLsOn0bozbMxxo0tblKHQhoggNx/KFP4c1UDUE?=
 =?us-ascii?Q?Awcot9cbJajRvvX4vk9BGXttAiKaUuKX95d/huJDOZSabY+7aXxkP17BEtnS?=
 =?us-ascii?Q?LA7bvw+q2zk02BcxSJdba8kR1Eqc6gz4OyuaA5TvlNQnX7qo1ouqXhBjiNxg?=
 =?us-ascii?Q?adkb4UsviUas4a7j9GvCBgpDgbHxB2ZEzTr53L731CGuVMgipEMWs0nUDkT5?=
 =?us-ascii?Q?YEHszjk6ryyE9pSb59gzuNXNKsBL07KLzcvhEOCCo1tpzoasqxxgZA4o/Q7W?=
 =?us-ascii?Q?YlRFYQQxIhnpPNf2T1iy3KpOFW+O1Hl3xXzYhN9WO+SewrP2HAbxQGYTejhR?=
 =?us-ascii?Q?Y0Ie1zr86Rt/fbFktR4N5oGoPtDfYh+YyWj+GuHJXrzcoAVsFfo7L2CU71kc?=
 =?us-ascii?Q?S2Bq531L137p8w1gxzExDcU+4hf+CAR1kFR0EIYEKolPp7m7udxfIljOIPnW?=
 =?us-ascii?Q?zotE1Kb5OH28BBsGXjiuwG4WO2YSI7tE+TRTpxOjmXeIAlyRr+MFZALTZYnq?=
 =?us-ascii?Q?vVKFZ2qhS+JdEo/I9pQPHOMUX9xzS/MVjSWWY3OAaQXH5Vb223NeTM11Fuyn?=
 =?us-ascii?Q?WhxbeKR9P3zEfn7S0eeXuPV1HTPiM8RowHjDrgYrg4ySnysPnPku3cp12gJw?=
 =?us-ascii?Q?vvKLOXCDyNespln9rSUcXCy6be+2heQtse5oLEgzzVetpgUbz17IGxfXx/x8?=
 =?us-ascii?Q?e5f8nzLV3URWn/t/ofySCB5Kr+DfDV/aWaezOD0ISmMM/N8BVBqj57ZjuL4/?=
 =?us-ascii?Q?AT4s/0eHuQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: HFlyghfJIZYVO+ItlJhzzf5INXVzDcO0frhcGOuSC9atme0xWIKBi8y42uHEmhPe/oTi2GIRDxuQ4WwwxLZ80ZpwZK66xUSxbE3yVPY7KJtQ0j08T1y+UoIQ2SMmV9blNxqD+7H+DwY2eNdUCIkDmL+zird0bFcT/20wWsM5hARo2GZdafpmY3PZUroytoNgKHI5QhgBaRjSCylYwHAK7DBH1qEhe7CaTu/Mk1S9ZpyYOysl6yvMS9Tiq/7SH5Lr777Fb+SWb5NHSJJLRTHwKjcqml7N+jHPOdloUptkr0nI5vjmxVfyWzrI84bMKmgogWRbIFs5xmxo0ig6+j0oTA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 568578a8-aeb0-4d9a-06ca-08df60df0afb
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 10:25:18.9470 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: epXFR4laWrSFVusc2aU3UXheAkw8bW3zw5nbouJ//VRQJwKyqvB7XNDJqtYc+k93Fpm68M4Bz1C6FjDytZZzIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8467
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 11:17:19AM +0530, Suraj Kandpal wrote:
> Since commit c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled
> in DP-alt mode after the sink disconnects"), disabling a TypeC port
> disconnects its PHY synchronously. This is so that a port left active in
> DP-alt mode with its sink disconnected doesn't keep blocking the HPD
> status update of other such ports. However it also happens when the
> sink is still connected, including a modeset that enables the port
> again right away. The PHY then gets disconnected and reconnected within
> a few milliseconds, instead of staying connected as intended by the
> delayed disconnect added in commit 3e0abc7661c8 ("drm/i915/tc: Fix
> TypeC PHY connect/disconnect logic on ADL-P").
> 
> A port whose sink is still connected doesn't block the HPD status of
> other ports. So only disconnect the PHY synchronously if the sink is
> gone, i.e. if the port's TypeC mode needs to be reset, and otherwise
> leave it to the delayed disconnect, which a modeset enabling the port
> again cancels. This is how the PHY was disconnected before the above
> commit; the DPLL is still disabled before the PHY gets disconnected, as
> required since commit b108bdd0e22a ("drm/i915: Disable DPLLs before
> disconnecting the TC PHY").
> 
> If the HPD status of the port itself is stuck in the connected state
> because of another such port, its PHY now gets disconnected after one
> second instead of right away, still well within the firmware timeout
> the above commit guards against.
> 
> Fixes: c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled in DP-alt mode after the sink disconnects")

I don't see any problem of reconnecting the PHY across modesets. What
exactly is this change fixing?

> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_tc.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
> index 63191cae6fff..ddedd961a05d 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> @@ -2024,9 +2024,11 @@ void intel_tc_port_get_link(struct intel_digital_port *dig_port,
>  void intel_tc_port_put_link(struct intel_digital_port *dig_port)
>  {
>  	struct intel_tc_port *tc = to_tc_port(dig_port);
> +	bool sink_gone;
>  
>  	intel_tc_port_lock(dig_port);
>  	__intel_tc_port_put_link(tc);
> +	sink_gone = !tc->link_refcount && intel_tc_port_needs_reset(tc);
>  	intel_tc_port_unlock(dig_port);
>  
>  	/*
> @@ -2034,8 +2036,14 @@ void intel_tc_port_put_link(struct intel_digital_port *dig_port)
>  	 * that are active in DP-alt mode with their sink disconnected, until
>  	 * this port is disabled and its PHY gets disconnected. Make sure this
>  	 * happens in a timely manner by disconnecting the PHY synchronously.
> +	 *
> +	 * A port whose sink is still connected doesn't block anything, so
> +	 * leave its PHY to the delayed disconnect. A modeset enabling the port
> +	 * again right away then keeps the PHY connected, instead of resetting
> +	 * the TypeC mode, which some sinks take a long time to recover from.
>  	 */
> -	intel_tc_port_flush_work(dig_port);
> +	if (sink_gone)
> +		intel_tc_port_flush_work(dig_port);
>  }
>  
>  int intel_tc_port_init(struct intel_digital_port *dig_port, bool is_legacy)
> -- 
> 2.34.1
> 
