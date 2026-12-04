Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC46606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 16:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TmLMhJeq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 529571130F7;
	Fri,  4 Dec 2026 16:09:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 379121130F3;
 Fri,  4 Dec 2026 16:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796400557; x=1827936557;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=yrYiHNx4Bh67MaUS5DUGzasL/Me6OIHjEYU1aRg4DtE=;
 b=TmLMhJeqJ6bUUI4XFc6OjU/Jm9rmHyJEqr8GKxqR0bveXdcvegFwpPxo
 NFvwO80VAQsLwKsvUhVCJI/wvxiIDzNUgy38da9waMQbRhifeBReR5bDB
 fFPIA9webzuX1iMIu6e2nuPusmU4uL/tsYP+iD6j83ZyTft4ilZTLkAaJ
 /El0Wew2fb2jPR97WQWAlKUlVB11aSNu8axjT+pd5RjtCnLWWaJL+TFLN
 ENf61j4xdX4jMvCmGYzNu9BFHH073qbuGVP8RjvbTLa9DwiFRqvOenRQn
 /69QTUPg9+ErRn+CFmauvgtWZFkfC4XUWXPKkF0lG3xrFyaySizE6vuuC Q==;
X-CSE-ConnectionGUID: MbJceCe3RRW5K/z4cwpiTg==
X-CSE-MsgGUID: J8x0FYkTT5uzhLeCFbJS+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5489283"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5489283"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 08:09:17 -0800
X-CSE-ConnectionGUID: uvJ8QzCcSfuS7J7+EmcUzA==
X-CSE-MsgGUID: v/q9X2lTTve1RDt2eGUCHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14364375"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 08:09:16 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:09:16 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:09:16 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.52) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:09:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LOqrwz2o1IhwZFD1yE3JyR7VT3ZYuAtwt5V2fJoMl7sTXen5dZE1Tx716unKrlp0cSjQg0Xj2HpIAyCunmv/n+loaX+dgTyuu61AXpLTCck8Kx9Hq0o4IC3/qDOP5rehrtteb6+ir8COh07wxNWqce9VS7YRHFz9eL+xhLkr6FmRlByKyee1L6sGUTr1PRzzveOwJd2iziXxY12wO2kLnvDiW9niMqutHty+QUabRTRIcZut7idJGcL7Zq0EYl3qgvs+WimgVdCabPpZ00VlIoZqPLRI2kRnsS9I8Avpb2kc8YmKPvWZJYGo/mLy4GD7udy84CrR/2c3slDuQCpnIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yrYiHNx4Bh67MaUS5DUGzasL/Me6OIHjEYU1aRg4DtE=;
 b=xzo06qwZv2pC2zIuzI0jVt7t1+0D5CJRM/BeWlhv3Uhv3DjdU4u4rnvGUcMZ55vkDVE9xpA0zS39Jcrc8A6m8vdrbBSialIa/RTS/4cwdntxALbXHiA3lS2F5wTZ07PPqD74W27pPuBrO5bnSWMYs4h2uFjmr7aqHa392eQw7oYDZPoy+iPLlXEoSuRNQoCSGtYk9Va4J+dMb4PUd9UBSPVajM+UtHk4z+e6JGqhKXL3gkHvhtzdFUg6xepb4vksmJvyHNNfWzN9qCWenHDp0I/JmgrdxLBUuel25IFS6KJTOpG220YEkDidt3JBYi+6qVOtPkeXG74uAOzGU0Dhzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by IA4PR11MB9323.namprd11.prod.outlook.com (2603:10b6:208:565::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:09:09 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:09:09 +0000
Date: Fri, 4 Dec 2026 18:09:02 +0200
From: Imre Deak <imre.deak@intel.com>
To: Mika Kahola <mika.kahola@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2] drm/i915/display: Select AUX path before power-up
Message-ID: <axLlnt52Q8St9UJ2@ideak-desk.lan>
References: <20261204142043.1049728-1-mika.kahola@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204142043.1049728-1-mika.kahola@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV3PEPF0001DBC1.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6a4) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|IA4PR11MB9323:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b5febd3-386a-4273-f289-08df5220eda4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: LzP2oNc1AMObAr8YmStJ5qPqFrUCCrDjGaFU9p/hdvtifsM45PRwleN75OHAkeDC6q3MAnelQQZT2loE1IYC644vKks+VI19TGRhkTwCVksX4qezaxFK2wWWO0UcjNCjWqJ9LJnQdS+cj3U+oUB32MLhPltn9uJnJZQOETxrjS+AjkH5q22rxuiiCWXu4mSZszBIuy/n+KuoiYxyHKXx7XHuqXgK5BESuCUhfwSTWdLssLU7vpgew6w/vg7TWAN9Kg9LX1VQBeTkT3yuJKuz16mYS8pd9CDoMtw4l5EarpdEEcSnky54o/aq/JgcT6o9cW4I/3qSyR7y5fID1MrMeqVUfRKUq+OnZzgpMPGRo9Ynp6nk9/17DADEdgcqvXP5ut5O7ValRFF8pYbPPb04jugiFsNzCZtfTA0aCTiEypVOgXFd5+liSZ2WIWx7F8G12lkxD9fxYS1Jwzvf2Zi+LOG1shcb/IjnoJJTTPWcBQhfjEd65xjlDvcGaQJwMNcbYno7+Cry1sBLJVE0FRPAFfdNEmTCXU+5RR0I5iLDdSCB0SWHqucSuFrox9K1gdL7fGuE1iaGfoS4AdWivMOQ9M2NC8oibvKKnJ5P2gUgWhbUbfF6GTDrGmQtYZDpuzgVijOXkS84t+hwXYy7HuDHvb5FGT4enmAiAuP1kz9gtZA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?s2pHStqAt+CDq4RiY0D/YBobQGFBFWRTxiGBLQX/vdqVnkn2Jx6/kDjHanlU?=
 =?us-ascii?Q?2YFXJz68e3eVxxrzhj9dcYb/U0gsqWUxge4ej+tHyyvrRrMEQGHJHPbTNwQd?=
 =?us-ascii?Q?9+9riSXIIfvGD5le4mPrbOY7xO58UcWQsFb3IYWtY++MfR5eMamfiYKrlqDe?=
 =?us-ascii?Q?3EaKngMr+QBbzRXTdQWPtUvDjyXC5Dt8ocpOiSeuqecYugoUXweT4G9A81SY?=
 =?us-ascii?Q?txs/dZEAltGyflCQCLiLlDgzFAtieRSQDpv8ZTKVA+AacaC9G6FNpgJ4DMPk?=
 =?us-ascii?Q?W6o3PZXYIwqu9BghoY2jj7EOJ4kPRQ4Zq2gUO4UmMtVMN0lhGtt2XKx65BfV?=
 =?us-ascii?Q?NewrARdF1u3EU8oBaH/iQAXAj59+M7b/ffAaKzPF+NH9kDdne/VG/rvMAXZU?=
 =?us-ascii?Q?MTq3Z12xIK0jGHKurqMu9+L01//sr9ZJFS6xISDn+ybqqx7D89z6cQY+qiwq?=
 =?us-ascii?Q?UyLnUB+7pw07+D1JOoqY+5ulR+dlRbV6LK8fsKru7VRLTFpPy1eAaoigsW88?=
 =?us-ascii?Q?pPhyvV+QvJd3ofaGpFt7jO0fP+Grkr7YHN1JpwYvC2KR1+zjBI8Xt6hBb9Is?=
 =?us-ascii?Q?1NGjXcQJsXrzKAYNKL+scAJ7N1uNeaWA/MH1pGMt0MqLmgTt+6CQyBNPv86F?=
 =?us-ascii?Q?TFLY5+SxMaOXFzVsd7GXFis+dT6CrR+huxOykR9LU7ipFp+gzaXQdWapWZlP?=
 =?us-ascii?Q?sN2cLxrjZkkwLomQsW3UainQRxsBTF4dBcZSOe4ze9Yoi3FF86mdDlejZcE5?=
 =?us-ascii?Q?yJucyTHBY7hAgywEmaqv7lo112qWRBuQdUWKAYP/H76FG5XIJEcPdPs/oC32?=
 =?us-ascii?Q?ohrfeWVq4u4vztv7dhdpE6AXL3ccQ8FRYB2v8bBuueNb8eCI+amSvR6ekeyy?=
 =?us-ascii?Q?6jaW42SKOnp2vlpdmdgYajF5Pka6egNkUuaiLL9hLb9/EN2eWbtCbnS2iFDJ?=
 =?us-ascii?Q?BKyeqPpo5AkUROCDyv5VN2/6efGVzn9RHbSl84tkt+V8CPbWSz8QfKxTTKQB?=
 =?us-ascii?Q?sK0M66bRA5xMGMHcyotgIWSV2CVDpnT4PJxiHNlLircknxqVci5M8zLI5+Wy?=
 =?us-ascii?Q?zC7wQqUHf5bD+/RKNWJy3/N8O6ftIbrwdAiInfcr7Q7nfxmpCVwgI9xzCRaE?=
 =?us-ascii?Q?cUkvT3fxkJdMx2CH4JZ22g31tr1j8kh0/2b2TY/dl4RC07z58L7CpIB59EWo?=
 =?us-ascii?Q?CFyvZdWxK9unTxE8VdeU+X/WTMAwt8FSk7lh+hPtCmsHAek5ItWpekZNVGug?=
 =?us-ascii?Q?1quLd7EcxQt9BBhIZ8DTE+lkSG73OtP9mEtTIfpU4MVJPQ6TKEtTm/CbCgIM?=
 =?us-ascii?Q?+LrTf+3CNAGAWav02DjWlAzlA62VvVZyr6OO9C6k6XVeKbxv8q8jlCyM5MCJ?=
 =?us-ascii?Q?F4mcQhFU3/N9J2BPrbgZit0zQNjkaxnRZUBjkNeHa2E6XmoHsmpvnPWUzSxV?=
 =?us-ascii?Q?a6t0dBmUNeJcx9RTU5Un4uAtpg2j9UPQxdoLPbzcb7nwfAP96X/kBj1gTVcV?=
 =?us-ascii?Q?My89kzEDdFRqXYvGlProSAXDac/mwUoH1XnKdd6btKuNCx0J7sNYH3EAIqd5?=
 =?us-ascii?Q?0bTaoCi663OtVcqv0P/5S6UOJaFWvy3foZq5hkCmWTmYDchm6nbYzogJ1mst?=
 =?us-ascii?Q?WKXfmh3ZQ6KboqogSVmHoiOmQZ8bMTAMScxCw4EaWDcHS2rJYS8I9nfnmQBz?=
 =?us-ascii?Q?SK38//Lx/Nn522ARPu4/nky9ZdcaeS/IMLcLPtuN8WDZjbw/qu7y6HmaYzAO?=
 =?us-ascii?Q?2Xvubz6sIg=3D=3D?=
X-Exchange-RoutingPolicyChecked: WMSCTFm5u6woSUn3OJw8skTr+0dN87GrCNyCGu+FweJqg34MkXiu1/vzhG4D8O5Ean4e6Lx9XUeO7rpX/XENqyoZycnSJhhoXcrA3JUl9Y5aFqmWMOzoqdG2kt2jVFCFSH6EFlYaNWEq8NTFhUsuRBnpVO0jsWieTaKt2D6BiToptzyuK8TlclD2xEukEIt7jTc/XuJIVc/TS6UBrc1mm9/3hBxamrpZgfCaUVMydOX7vmNplUSUUfhN8UmQFbelTqNkhmRygQh9Hr2XHvp7tKhTAnKr40ehvjN+DJ5ZYi8UlMEluNU8yuwFHoEWwIXGNKKQh5c35hAdjIoS0DIX7w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b5febd3-386a-4273-f289-08df5220eda4
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:09:09.2200 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Njg11uYw4zaUME9B8P/38r7s95Xk0T8GqAcUY0pRiZhUbYfx9z+JU+OWAaT1UnUbeMJC8qcug33J+nt2CEGuBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9323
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 02:20:43PM +0000, Mika Kahola wrote:
> Select TBT/native AUX before requesting power on display version 20+.
> Clear it on AUX power-well disable. This patch updates the sequence
> according to a recent BSpec change to avoid following error.
> 
>  [drm] Timeout waiting for PHY G AUX channel power to be up
> 
> The timeout was only occurring during the first AUX power-up, since the
> AUX transfer left the TBT_IO bit on, so all subsequent power-ups would see
> that bit set.
> 
> BSpec: 65247, 68967
> 
> v2: Combine AUX selector and power request in one RMW (Imre)
> 
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>

Reviewed-by: Imre Deak <imre.deak@intel.com>

> ---
>  .../i915/display/intel_display_power_well.c   | 27 +++++++++++++------
>  1 file changed, 19 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display_power_well.c b/drivers/gpu/drm/i915/display/intel_display_power_well.c
> index cc91eafb30f8..044b819cf1ef 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_power_well.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_power_well.c
> @@ -1941,11 +1941,20 @@ static void xelpdp_aux_power_well_enable(struct intel_display *display,
>  					 struct i915_power_well *power_well)
>  {
>  	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
> +	struct intel_digital_port *dig_port = aux_ch_to_digital_port(display, aux_ch);
>  	enum phy phy = icl_aux_pw_to_phy(display, power_well);
> +	u32 clear_bits = XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
> +			 DP_AUX_CH_CTL_SEND_BUSY;
> +	u32 set_bits = XELPDP_DP_AUX_CH_CTL_POWER_REQUEST;
>  
>  	if (icl_aux_pw_is_tc_phy(display, power_well))
> -		icl_tc_port_assert_ref_held(display, power_well,
> -					    aux_ch_to_digital_port(display, aux_ch));
> +		icl_tc_port_assert_ref_held(display, power_well, dig_port);
> +
> +	if (DISPLAY_VER(display) >= 20) {
> +		clear_bits |= DP_AUX_CH_CTL_TBT_IO;
> +		if (dig_port && intel_tc_port_in_tbt_alt_mode(dig_port))
> +			set_bits |= DP_AUX_CH_CTL_TBT_IO;
> +	}
>  
>  	/*
>  	 * This is the same register the AUX engine is driven through, so
> @@ -1954,9 +1963,7 @@ static void xelpdp_aux_power_well_enable(struct intel_display *display,
>  	 * and trigger the transaction again.
>  	 */
>  	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
> -		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
> -		     DP_AUX_CH_CTL_SEND_BUSY,
> -		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST);
> +		     clear_bits, set_bits);
>  
>  	if (HAS_LT_PHY(display)) {
>  		if (intel_de_wait_for_set_ms(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
> @@ -1980,12 +1987,16 @@ static void xelpdp_aux_power_well_disable(struct intel_display *display,
>  {
>  	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
>  	enum phy phy = icl_aux_pw_to_phy(display, power_well);
> +	u32 clear_bits = XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
> +			 DP_AUX_CH_CTL_SEND_BUSY;
> +	u32 set_bits = 0;
> +
> +	if (DISPLAY_VER(display) >= 20)
> +		clear_bits |= DP_AUX_CH_CTL_TBT_IO;
>  
>  	/* don't write Send Busy back as 1, see the enable path */
>  	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
> -		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
> -		     DP_AUX_CH_CTL_SEND_BUSY,
> -		     0);
> +		     clear_bits, set_bits);
>  
>  	if (HAS_LT_PHY(display)) {
>  		if (intel_de_wait_for_clear_ms(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
> -- 
> 2.43.0
> 
