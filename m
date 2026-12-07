Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752B5606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lyyaomap
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BF3010F62E;
	Mon,  7 Dec 2026 19:25:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7436310F605;
 Mon,  7 Dec 2026 19:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671501; x=1828207501;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=oLXkhcApcEwZd46NOXixQ9NtJkxpSmjxVvdx/6z053k=;
 b=LyyaomapqmAvCB5F3ivv1TdgLK0cdFjlMUuUGP5U4BOsQmDyMowdRHHG
 /uQD8OgIaGiUx1kS0PlzdunjpX0Lj0Pn7uRB1FQrAKJ+KIOc0Ph72Rrki
 Uu0mbUc9r86Nnl5KHtEYFLO62+pBzXnzU6yrSCjaQS8i+8WOAKV/2UFxZ
 qm/dOasGVO/FziyUdkTiI+RoNfojEsjI0X8M7Dp6RaepYpCquSz5evPDG
 NfWehBQ5hHPo5HyeKWxE6L3ZPo9CEp47YLAzleQS9YQskKUCBD96nKZhr
 Y559PJ4yLzc+CMRt+R9eLrFj51PID/eIrp6lPsslTfVCutOANFnOpvVV5 g==;
X-CSE-ConnectionGUID: 3GNiWsAmTF+zk++1MYKjdg==
X-CSE-MsgGUID: PioUl2KoTu+jDllFjZFnow==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514157"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514157"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:25:01 -0800
X-CSE-ConnectionGUID: TLdsb3/CT+Kc0Rww/I5qaA==
X-CSE-MsgGUID: P7sY6ZVvQcS7BsDfDruYIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898194"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:25:00 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:59 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:59 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vgAoPfYxSyvsSWP1Xs7bF8rKkjJ85v9m8Y7oqWg84oRFTL/YSiW9JlNsVdNnlvMV70Db6bbkb3E7j0EGg27qMvu6FTLhxCpH/jd4fzSQ4IUj7wRV2VrxGnRltRS1au2cl2uePqB96GNSkFvtgZbBos3LK6pvzdM2YKZoEKc2rcy57va2FXvjUdQMVAnzTrJBU78/cgc4PkxVNog5Yl7uXKJYkqAi23acx3gsjkQ3M4rQpRAOFJSMFv9zdMEppCtNWD4fyu6WWjB/szzjGlwdIOfpVElADmO81rsoTjzJq4lHuyNB/fI+q/XpxdFA9CSbwKCEHiUC4Gis2/fwHz+h5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oLXkhcApcEwZd46NOXixQ9NtJkxpSmjxVvdx/6z053k=;
 b=omZWrMBs9RTNH9Z2TxrD3Dh6X1awz8nYRu51v0eO5PabtfKx2uK18yPr2QUsa768S1W2NmQAazJ2R2HvstsToK5D2+e62F0MBlSRE1s6hX8iXCurt5RtSdLBqZZAd/3ENETHZKv6LKhCh+pXnu8UkpfgtmHfOrA4fwkhE+jiz6jYqMtCBNp+jz0j1MSSmxzeXJZHyx08DCjtekINU/KHk+CmB8hbrb5OSv9RYKNW/LogS+SoO9LumvLvl3OODlVOA7WANcoRRulOhvCZy4xh8XUf8IIBSeQHYOeQKH6QKr2nKH3ICp9wd8C8mpICsMqs2bw6VpIbEod185ohE+mLsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SJ0PR11MB4912.namprd11.prod.outlook.com (2603:10b6:a03:2ae::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:49 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:49 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 10/13] drm/i915/ddi_mgr: Keep AUX access consistent with
 DDI pool routes
Date: Mon,  7 Dec 2026 21:24:12 +0200
Message-ID: <20261207192418.1584765-11-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SJ0PR11MB4912:EE_
X-MS-Office365-Filtering-Correlation-Id: 33d53a2c-fc9d-4ce1-268b-08df5497c25f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Y52vMdkIo4jcyQTYxsFUitoWZs9HcM45Y8APHGub9nKMXPm8sbAEzT1WunXzLQKCVOZK/mSZNAE2O5gcO9TYSxm3z+eQ5jSHeBEI833AadUiMa/xb07G6dYyW2Ylcies2CsYKKwexab3/bfxRuHndkADa8XcL+KFZ/jmYjvo1QRmQ+ZEigEcZ3MOEcPLKYlSUiAKwDEHSH2mfoE6sKIycWbwMkcEXAR7ESl6BGnM5x36xvDn2ZKkiSlh3R2BBN9yfVaqwZ7lyxbZ7fuxwcrHwQjR8ilRK7WVZxUbVsUY4eZcCQW43n8wZhMNwwryWqSkujiExhToaPmMbEmEeS0m23DcHCcIRSDORsryo1VcgosF+lgmEmi7mELfnEkIxrjnsgrfgIuRHyGNvjbzL0kR0WssLNZXssCVyuO+ehMZ1zB0b3oymK2D671m4eyovRYlkdKC8xt4ZiwnG5L6Fi5+gjHK7AQnzj55DS3eXx9lgLVHeh24tIvqNHzRxnDLIQqKtS5ScYEG/s24A95V/UwMLBmS9hEevLYC8UlMhSooKXnvLt9tBYk3SY42JS+oW48mSuzg9S2X8vNdOwyn9fmWysUkI8t/LC/GYJwZmYkOMh7q/s7bXnW4/ZAydN2ImJtzlBnCsQK+dDYKHkGFnlCLLJNMVXfZL+dMGYD4PwJDRZk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9GyQKr/Ht5fPVflQ7WUGb0CoCJmV+GYV+hduYtnO2Obud46AjV0d2KM5+5J0?=
 =?us-ascii?Q?Av3QkoUqv7ttLaweiQzzE7aUKeH3ayAvrAnNr2HINYDFn2DjPYWXQrk64TjB?=
 =?us-ascii?Q?KQxx2bGtaVDil1ZOV2mrrAFwqQ2uwcgPGF1QTifwtwYfgMp0BWaOsBYNtXgg?=
 =?us-ascii?Q?5wSiXHrccFZgjbwdhqLE7WG6PCS6nuNT9Xi1SkO/rMQ0Fit9lViYpMtUQ4HK?=
 =?us-ascii?Q?xJ5iahPq0OElkUNcOwCub2buAl1eCHGRUkwraOGZ8ywgx5i+wYFLAmUBaHQJ?=
 =?us-ascii?Q?XHGmaHAjJCxSmoWgwO1fj7VPksqr0gy0RctXnScMRbQHmmaa2a4w1J6rztsY?=
 =?us-ascii?Q?WcQ4aV4idNDvw9iiEeJDfJjChv1lpHstQ0n0g5BROc7LBx+KD7Ban0CCG4vM?=
 =?us-ascii?Q?IYOI+PH3rOzjKGWNCkf8acVLbTHw7b/LlZfUjG2+TaUgfwq9wTzOdI1MubLn?=
 =?us-ascii?Q?j/IzBAVCkHT9Av3t5hAyfb4i+y8bPeIRojPKuSW/DbYe+zymEnPTRS/N2En3?=
 =?us-ascii?Q?+sp9aUiG3gOVIj5goOWlg8b7VviJKaHyEFlZB8TtPmdSoK8IM2B2ANV5zvJ6?=
 =?us-ascii?Q?XISDYimIY376wUpgvejZCjmOgR6cJF5K/a1L/LEhT/0CFh6e3QADwuCz11V8?=
 =?us-ascii?Q?bx6Cx32WFPkb63LMIqPiW2Emt8d13a8z/YhmOH1euAdZ46D+AwywpshAgEe0?=
 =?us-ascii?Q?tsdVlAtqrsD/7EICqgfY+NRCV1o66IgRW1WgDPHEmP2+vvEY2E5k8CZBI0zK?=
 =?us-ascii?Q?c6p03NrVQX/acOZHdDzYczBnwBCzYlHLWS6Qq0uhZCJJY8/z62Iiz9ErvnM5?=
 =?us-ascii?Q?6AZ3onP51/BFvj6LpUbiZWlONeGu3Rj9uXBZeRu0fQyj8FrKjxM6TONG1iHq?=
 =?us-ascii?Q?16qQO83s+TN9cl9LyUkYL2c/xIkb+5GZWTtzFbq0jTi3BYkrffeOUu0HjOtl?=
 =?us-ascii?Q?WCGj8Is6ZNSzLxno17fEx6KTyfz5MCmz2SoBhGIIuE5dEsurPWByroK4dn0N?=
 =?us-ascii?Q?A1bWErRt42OOwVkEtQIn6GhC0TmgloUZKh5s5FEYwjgQvGU3ZA2MRQ0jHobC?=
 =?us-ascii?Q?8CsTPo7ps/kDdWyxLJYaFnno+PZ1T/bN6vg9gg59ZhvPM1dW9holaJGNbLdI?=
 =?us-ascii?Q?qTrmYjgDYKGrr+bz7r/zwoyRbTtXDwmAeyNe7uPtjx4xtKnF2Uu7pC/Rdnya?=
 =?us-ascii?Q?ySm/G1l2px0AfOAyAVthLhYuEjWgv8hT/njsT2N6yerD30JRLznZcSsLr+WP?=
 =?us-ascii?Q?ftGpwHkQaO8v8yT5SU+ebjLPO3bFi3S8Sj8Ta24l3uXUI+Baerax1GAf8aff?=
 =?us-ascii?Q?JOf/7Jo3jBsj90umXQuIIjkxSvYVuibgZafb8efLf3zglJnTOdo2FrE9YxSm?=
 =?us-ascii?Q?oAdgLNH4onpr2mvSRFvEOOvDNWySAmDb4O2TvNHEgEISFz69cvRyPKe+U/z+?=
 =?us-ascii?Q?cyxd1kt8vyfnMW6JVirHqdGtwHwcsrRqf2zbk47F6gkfNbGQSYGGjZG48k9l?=
 =?us-ascii?Q?h2wXQx0p20T/fi/UtizYYA0wRVDUf22OIeL3xnQ6o7FrcsaqyKEIPfev0frD?=
 =?us-ascii?Q?vbcjiboZ/NBNio6qk29J4e+TyJuv7PRy4fBzsGicB+5b+DRTEoCgt0f9rWps?=
 =?us-ascii?Q?5z6/kKaUJ5G+Nd5Av1Ez8VuoHVmf9WPt5HJxcLeD2jKkQUZ6v3GL1gwOklgZ?=
 =?us-ascii?Q?nVZtYN7JdICDgJnxM3hhnmYaOzg6viGCEj8/SwXU+9atoNoHOBlYRG0P0bI+?=
 =?us-ascii?Q?TyQHxDeOxw=3D=3D?=
X-Exchange-RoutingPolicyChecked: S12XNb8oJDufulgDKNHvldGtNaxeY6mL5wTH0lL/6rB/DO1vVxVauKuAwajR/FoHMvsts3HbOElYjRMDLqNL1ralXbj6vkNT2239b8r9z7HxD6fcjnAefAxNSO9ls9xC1ELLMTqMJ4OsTQnbdTim6tOGTXf+FroBxV6EFyGyCLxF2gZ447Mv5vbuAP8Wj35UadHPJgNDkzGVnOs2Zk8P02ukciMncG7hu7mbv1thFW0KgYHdU2z0rFI/8oYZb2sHNaW/lKtCO247hLeGus+0YTzACE6wg+6MfEN/sfoFkyAyP2EvdMABZh9jiI1ltHNiHo7HqZ6B8Ubh0KWxqqR8dA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 33d53a2c-fc9d-4ce1-268b-08df5497c25f
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:49.0940 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eLKniUQwAT3FyVmTGzFoVlodMseuGXwxw63BDmIQNjRNta4LSqc2xfOQV9AkCGQhER7VDzjtDOLcPtFwsoDTyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4912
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select the AUX channel from the VBT entry for the encoder's fixed DDI.
The other VBT parameters follow the physical port through
encoder->devdata. Preserve the DDI's VBT AUX assignment and the existing
platform-default fallback when no channel is specified.

Reject AUX transfers when an encoder's DDI serves a legacy PHY whose
VBT entry has no DP support, such as an HDMI-only port. The DP connector
registered for possible alt-mode use must not issue AUX transfers to
that legacy port.

v2:
- Drop the redundant pool membership check in the AUX availability
  helper.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c |  6 ++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h |  1 +
 drivers/gpu/drm/i915/display/intel_dp_aux.c  | 15 ++++++++++++++-
 3 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index 9c9e3ad6d0027..3792ca9394f2e 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -223,6 +223,12 @@ intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
 	return intel_bios_encoder_data_lookup(display, ddi);
 }
 
+bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
+{
+	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
+		intel_bios_encoder_supports_dp(encoder->devdata);
+}
+
 static struct intel_digital_port *connector_dig_port(struct intel_connector *connector)
 {
 	if (intel_attached_encoder(connector))
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index 887075e019770..db10d0e8b3a97 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -19,6 +19,7 @@ bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
 bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder);
 bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder);
+bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder);
 bool intel_ddi_mgr_connector_available(struct intel_connector *connector);
 u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi);
 const struct intel_bios_encoder_data *
diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux.c b/drivers/gpu/drm/i915/display/intel_dp_aux.c
index 71bcb26240ffa..7d7bbf063be3a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux.c
@@ -5,6 +5,7 @@
 
 #include <drm/drm_print.h>
 
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display_jiffies.h"
 #include "intel_display_types.h"
@@ -549,6 +550,9 @@ intel_dp_aux_transfer(struct drm_dp_aux *aux, struct drm_dp_aux_msg *msg)
 	u32 flags = intel_dp_aux_xfer_flags(msg);
 	int ret;
 
+	if (!intel_ddi_mgr_aux_available(&dp_to_dig_port(intel_dp)->base))
+		return -ENXIO;
+
 	intel_dp_aux_header(txbuf, msg);
 
 	switch (msg->request & ~DP_AUX_I2C_MOT) {
@@ -933,12 +937,21 @@ get_encoder_by_aux_ch(struct intel_encoder *encoder,
 enum aux_ch intel_dp_aux_ch(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
+	const struct intel_bios_encoder_data *devdata = encoder->devdata;
 	struct intel_encoder *other;
 	const char *source;
 	enum aux_ch aux_ch;
 	char buf[AUX_CH_NAME_BUFSIZE];
 
-	aux_ch = intel_bios_dp_aux_ch(encoder->devdata);
+	/*
+	 * VBT parameters come from the PHY-specific encoder->devdata, except
+	 * for the AUX channel, which is tied to the fixed DDI. Use the VBT
+	 * entry for encoder->port to select the AUX channel.
+	 */
+	if (intel_ddi_mgr_is_pool_ddi(display, encoder->port))
+		devdata = intel_bios_encoder_data_lookup(display, encoder->port);
+
+	aux_ch = intel_bios_dp_aux_ch(devdata);
 	source = "VBT";
 
 	if (aux_ch == AUX_CH_NONE) {
-- 
2.49.1

