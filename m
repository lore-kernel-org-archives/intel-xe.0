Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B840606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aR1HgFC3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9799C10F619;
	Mon,  7 Dec 2026 19:25:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 381CA10F607;
 Mon,  7 Dec 2026 19:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671491; x=1828207491;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=uj1U975tMU4bG5m7Qr3OdkBIxE9Jf43AC26Sa8dLybM=;
 b=aR1HgFC3zw+i8hZtxx9srzYCmTkFaNXM1mtuSh7GISLS5VjTrkOg9BYL
 C6pqr1qOpzyQF3qBdkv2tOI6c142dyb3MTTwFEr8PNUmkxFIH7VubLYBU
 FTcLQMluTXHvw1+J6+fviVwRrdFEu79snUYknY5ixZJgbtv7745lGi4eo
 L27S1qDaACSW0PwwYIbcD5ALBfDqBdXUzLIxYVhWRvFQvzfsyFFFmGdjH
 spCZxA6WV7tiiaNxoQC1jR0bVVOSvi0p0zIVOTUDvhg7299w9hIiN2tIR
 pyTeVEZssJ9H5+cUcwcPemalQhlTUj70kuw+P3vD1ZYjXvO43SZs+4kX2 Q==;
X-CSE-ConnectionGUID: KazZYgVlT/WPaN5pTBzMSA==
X-CSE-MsgGUID: GevdyRppQQi/a0oD5/ch3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482971"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5482971"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:50 -0800
X-CSE-ConnectionGUID: zJVICb8WRbiAIKXXb21uKQ==
X-CSE-MsgGUID: A22juEeFT4qOo6t1AqpJcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898158"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:50 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:49 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hNe5Ii5rI0CwvrxB4auN7k8HZ0dX8Cx/3y4P9d1aNKxxorv3PYI4syLWGeykssjlD7w1ur9R3hAwQtX8iJSDQmX3UKFYjIpz+/yrZ3o/VKww03TRrnXWcK4rf1DXRKqP7Km3mI72a7dvKCBevzP0tyoRsWs8EprT3yUNdoF3J2/V7Vz49OTWNoqHAlX8iKx/XmzB+3wjqa3etk9WcuVRmBP23CeAIa0V/puXppPzGi7nStiO4Me9c/tNWplG5uANIatTMqxU2qqAlykL3W/IoyYwBhWLsmzmBc9wpwULI9Kq7f73GjwfRCnDfLInnhBt/n4ZPr8upr9oZHsSLJxjyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uj1U975tMU4bG5m7Qr3OdkBIxE9Jf43AC26Sa8dLybM=;
 b=uYc0wII2r7oaw3+m7Cb1Q472P+LNCytV4q0cnW4MNBv6fesV7965DEMyIFZc4d/OMsrKM12DsE2WOE+hABk6e6x1mrpjLoGsBfIfd+93+Vqf94WMWtV5pSDZeCCTCCdJVV7fziJDWOwHmK31myzJtsc4q/FYMQeYBJrAvuuvcSayUgMvdj+NTL0fnP7GYOJIprFS3T+BSY5PN6zF1+aIUmpqRw7CmBRd5LkMFHmBIxGHN8ipf7HJNW8C47LXDHKIGnvG/a8kH1wVIAnWKc4w5uLPP9jKt4JJ54fD1oKA1dkIu2djEx22BrNJKR2b3KiIA7Bw7waRKpI35x0myDrJWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:40 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:40 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 05/13] drm/i915/gmbus: Extract a helper for Type-C DDC pin
 mapping
Date: Mon,  7 Dec 2026 21:24:07 +0200
Message-ID: <20261207192418.1584765-6-imre.deak@intel.com>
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: afcab443-b08d-4394-8545-08df5497bd41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: RoGzX5f8rKrt1Jr8eBy/ArFEBbsqcUyFWO+kB5+rPGhAt2tWszamMm8+T4ryarAUu4HTuKGFw2g61INRVJKDJDaoZbP1ieSihcsc6iOnuX7pvkK+CxHbvHXpVrLqKOS7Y1ZAyfsIbCTlwaLAbX0X7dbMOdrSl/+2Idlw7900jG9fnO0C4QxKCX0+dloHtAI7DH0mHuTswE0FLZ304IzsOAmYRxhcfdEap2qFaAismWVFcaVsQgEIXI+Bw5/6qqxp91ySzaSn9MKs1h7411MvFdT8tOoALqBiwXSW3vvSUF6suO2v/W7CyV3rYnZ73LrAGEgb/FhlhGUjAdkIh4KjiuO7iHsmftGWe0JgbuCmD4FV87xQpj4ClsEPY1Pcvrm3wpszTc2Ivmo8vq/hxdbz6KfpWIL/rHGEu36SKXDqi9F8ISWtpEm8gAwm+axKk3NzhEaJ/tRwugLXEoOZjAz5t1w8eXENsw6XpJl2C7kanGWjth4SiodXdFuaNixnKUQ3FopIPvXD8Ew75IpsmlI734p5OUwR7GAQ9NfZICkTLqwL9nuLnjHn7zTjqcjhQ87lYOfj6iIsuNNickA0QrgH6y+XNhsLRDsRrfADmU+XMdsAcXdCx5mJglHd1okW7tM/Yfh+EpPHjKSsXWB9zQflZZCSstyipIrCptuR59DFRLo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pshfUMyCoVclKoO7ugG7l3Xw8G3+C1K7hGfc1Dd9F85snWZ3rt57aZnTEOhJ?=
 =?us-ascii?Q?E11ixjPWn48ufWo08/qpUcfptmexwCoznWE+MIXzTOqusreOTbMWRxa0fA88?=
 =?us-ascii?Q?cd5baD4HIJqaOISTqLi0tF4EUp8ugA53Pxn3mGAiacvypbAS2XKUDTsprsYY?=
 =?us-ascii?Q?JwSKp7EkBXmmGnItGk614jk2/Uush3VjyWtrP2mPbsnRiPEkZNZ8xMo6Eb7O?=
 =?us-ascii?Q?UtJjQt2lpcmlmNIryaer+6rOppL0zuqrk+licFOp1onDfhUaLCwvaPiyCe/G?=
 =?us-ascii?Q?Y+k6aU/35Ww6tF1jM/gQMI9ueqntteoztDnVc+VXeUDKG0Kjp1aPAJcMGCt9?=
 =?us-ascii?Q?aCK96tu+s8FFH89b3ink81Tx5jhnsrsukN7CVr0GdGeniRjCwAP+J7TqrBWC?=
 =?us-ascii?Q?BEDg5mpBDdoLP3h5F5ejdte5CfXy/OkAZRRBqCk7p2yFfs1qT4kVUbsNFRSN?=
 =?us-ascii?Q?8do6WV0gmGxtMucsqLI8Br2/TjSrRXzyGtm0CvalMjKSB6b1hxUCkEaZnEiU?=
 =?us-ascii?Q?7pbCihuN2YxV85ufPEfwNXU4LcVuvP5KoSzdAl4HKXnmqW2grzwUfeArEPar?=
 =?us-ascii?Q?WERpHdy9hQeVNLoNbe4P2KxwUAgSAh9DWt/rzAeiRf98w/vH0yQ+ldQIgbtl?=
 =?us-ascii?Q?muSC+1GB5zHg6OQlT+YfRhnkIXlCYwPNS4P9SsjuzT1Z6CT1u1/gMXuOVLbW?=
 =?us-ascii?Q?h1uzUGV8bv1HFOgfuPuf+xLZU8I1v1qB3c8X6Gr/wq5CQC0tGhTRIzzWcCtz?=
 =?us-ascii?Q?PaBqdocGnywJ3RwgXXwRWw+r9cGpQPkY6ad/vTlR6egqoXrhb7Ntf8MCpVhm?=
 =?us-ascii?Q?eFCYBagaYGhD+hwiPfAbnYCG4h9X2V5k8vdKMghFCJ3OVhWqm/J1LqcNIKYt?=
 =?us-ascii?Q?g4HPK4UOvh4SpxOKnkGjY+kEpSoEVw/orPPHfECZWqqxCYVjy57teYR/E1d5?=
 =?us-ascii?Q?oPa8p54JlztvzJWeIXBYvbL8LgqlxIglJG0LTxOLWH/+rAA2cmnyimVpH/rc?=
 =?us-ascii?Q?6kBv7AdLHHbdI/R6VvobfHfTjEYgKaVsOOuHGa2VU8Lpp0Iae9VoZHj3eHEU?=
 =?us-ascii?Q?771NEvTqhNXkhQwHFkDEIHu0jPIDNubGzcWiFeNiULbQD2AwFd+3+bgCH+L3?=
 =?us-ascii?Q?O2QaLTkYZ5loKHnVCFjPKfKDjh6+W2CTNkMri8Qk2hqGmdg+PDadTmUKEWgF?=
 =?us-ascii?Q?LcugKzVdTUp5nqOL925pfTOku+Fn8FKVRgSCdxugyhrAqzqnjCKN6vpL84vg?=
 =?us-ascii?Q?OOp+HSKJ3lZPcgnV7PDIt8ZStSloU2CBoB+E0UGgWYSzxigOukNSQcq2Lkqv?=
 =?us-ascii?Q?z75VTIujWxRtTZB++d/6W0VU4RcgY/55ZKz95g1QjKKcFMJj/HECpZmy+jQx?=
 =?us-ascii?Q?LBeJ01qrrwiG/8upFfpaJV1qX3MaMSu2qi858/nOXUOJg3A1cxL9vRx7NntU?=
 =?us-ascii?Q?VJzhlKrw9/JWucGgR/Zm1JJUwmnQw75kSrM+l1fVCoYc6WcPkA+wIU9gA647?=
 =?us-ascii?Q?VV+Q3/zkS14NBV5LQiIddEKGLaLfgR6YvqcimHTb2JvB56CG948LlPvWL59e?=
 =?us-ascii?Q?ENky0oxXCWLFVoNgCKamiGEU4Ln2rV8O+glR0OD8/gu3e6NmtkrZF+pe9E3j?=
 =?us-ascii?Q?x44eJ2J4RL7X6S13O9oGkLS97Frt84DYw7NPP/7VqdMeDbiP4dQyzWe52/4o?=
 =?us-ascii?Q?2y9tHS1WtRfxYis9r3T5sXWqLDRHowIh/elMZfj2i7JrSp/E/s5cs+w4W++8?=
 =?us-ascii?Q?uzBFIAa/CQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: PfMU8PdeuFToKwp3UkXXHk7ffLXhwrWhaCqbM93R12AgT79ZNLeJ+Zk+9QwDvxO4d7gfz9lIWae74fpyluBy8y/8MzObjiIhasXGzDAQecg1sGzyDMlpU6ZtKSWkNjmdlth4HXBMtMGtkXAp3egZvbnl/T1Z4BQAA/q4evdL2R0+33DvEQg48/0YtISD0VQZl0jNbVIfNMeG/TJhSduMDlpSZr05khKfAgNqekrQuUBzi346QXJpHWf/ffHoHLoRsNkVDvP8gPfItD0ql3goQXz0z3gHXBEF6ggXWaejyOiO01uHT5eQtMv+guiS589ak+DUsxQya3nmro3/sWmcGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: afcab443-b08d-4394-8545-08df5497bd41
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:40.5361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C/hO9d5FU/ymem5ZULcfVACj29DXZh4/WaOFYVoveQkFebP1wHQdmWt8embwndjK8D+VgMPXXQmqGkb4XctrPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the Type-C port to GMBUS pin conversion and use it for the ICL+
HDMI default. The DDI manager will also need this mapping before output
setup, when the encoders do not exist yet.

The regular NVL+ HDMI default mapping does not use this helper yet;
that will be fixed in a follow-up series. This is unlikely to cause
problems in practice, as VBTs tend to specify the DDC pins explicitly.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_gmbus.c | 5 +++++
 drivers/gpu/drm/i915/display/intel_gmbus.h | 2 ++
 drivers/gpu/drm/i915/display/intel_hdmi.c  | 2 +-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_gmbus.c b/drivers/gpu/drm/i915/display/intel_gmbus.c
index 990e5cd14863f..4df518884f0e5 100644
--- a/drivers/gpu/drm/i915/display/intel_gmbus.c
+++ b/drivers/gpu/drm/i915/display/intel_gmbus.c
@@ -202,6 +202,11 @@ static const struct gmbus_pin *get_gmbus_pin(struct intel_display *display,
 	return &pins[pin];
 }
 
+u8 intel_gmbus_tc_port_to_pin(enum tc_port tc_port)
+{
+	return GMBUS_PIN_9_TC1 + tc_port - TC_PORT_1;
+}
+
 bool intel_gmbus_is_valid_pin(struct intel_display *display, unsigned int pin)
 {
 	return get_gmbus_pin(display, pin);
diff --git a/drivers/gpu/drm/i915/display/intel_gmbus.h b/drivers/gpu/drm/i915/display/intel_gmbus.h
index 5c03100ce46b0..6f05456388329 100644
--- a/drivers/gpu/drm/i915/display/intel_gmbus.h
+++ b/drivers/gpu/drm/i915/display/intel_gmbus.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 
 struct i2c_adapter;
+enum tc_port;
 struct intel_connector;
 struct intel_display;
 
@@ -37,6 +38,7 @@ struct intel_display;
 
 int intel_gmbus_setup(struct intel_display *display);
 void intel_gmbus_teardown(struct intel_display *display);
+u8 intel_gmbus_tc_port_to_pin(enum tc_port tc_port);
 bool intel_gmbus_is_valid_pin(struct intel_display *display, unsigned int pin);
 int intel_gmbus_output_aksv(struct i2c_adapter *adapter);
 
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index 26aafaaa0e51a..977dba7073adf 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -2890,7 +2890,7 @@ static u8 icl_encoder_to_ddc_pin(struct intel_encoder *encoder)
 	if (intel_encoder_is_combo(encoder))
 		return GMBUS_PIN_1 + port;
 	else if (intel_encoder_is_tc(encoder))
-		return GMBUS_PIN_9_TC1 + intel_encoder_to_tc(encoder);
+		return intel_gmbus_tc_port_to_pin(intel_encoder_to_tc(encoder));
 
 	drm_WARN(display->drm, 1, "Unknown port:%c\n", port_name(port));
 	return GMBUS_PIN_2;
-- 
2.49.1

