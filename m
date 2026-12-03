Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06E0606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=meR3p4pd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABBFE112B93;
	Thu,  3 Dec 2026 20:10:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7653112B8F
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328650; x=1827864650;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=swvPNRP/LVLd2ZUG7cHrYiOt7wxfXCxlqigeYwv/0Iw=;
 b=meR3p4pdbaQSnzU/+sUIerbdkP+GGw7Jot0qneFszR6FmbhDguJoCEeO
 Fkj1nSYNMBrjHaOBOFVZipu5kano5T6jV94oYwI8ElZiETFVjCAyF5oVu
 26NE/eO+tmNhTZriBivYOPeVvetny7hC07Fr/sMQQ2oYBDZm/M/YbTgfo
 AXKQNAnZCq1+C8fmKr2E5fZ3ebdJYCbnew4mmhr/6PeyYvE9jXHoeogFg
 g028mIRtJ8bupWtF5F+TGZiciVZ+MxmVTjRbNqymGV1XHjpusJfg2kHwU
 ybXFru1mj3V/szZIGIxtwtcvRWDeao5ReenWGFrAxok0qVtVai27CEr/P A==;
X-CSE-ConnectionGUID: hfO7HD+HQ5a0XpjxLhf6xQ==
X-CSE-MsgGUID: wi5vw7BdQ568CjPCDmAXoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407332"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407332"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:49 -0800
X-CSE-ConnectionGUID: QaeX6zmBRHCm3N4GDvwHaw==
X-CSE-MsgGUID: TtrTnXMnRAuBx1yw1DSAeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724518"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:48 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lgCCk/kJ0ilEGN3/2zEDDfPe4dmIb/yDshFKd3H+Am8nCI/F9Nf581jqFg33tNSENrmTkycToUytAk4vg82BMGd4d4WNJRULNKkx+ecdi9+UUagcXtnuxL/NB+eCEuHNQ3H15Y/50iGR2lkml1rZkg0umFPKdGi3VbiLzzC533uOz7b+OdiCErhgehc5as9X7OifL2EY+Ww0xObesl6FeQ2uZ9q952Z+c809R/NSnjxW46R1tafV4wPvod+EIODNyEVOGtp4FD9o0uZ7+CQuYqH0bMoZatuyms2qyYjEWW6/4dc/U/VRfCcIeidyGVeVDpmUqumhRTL5QNtWy7Zv7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=swvPNRP/LVLd2ZUG7cHrYiOt7wxfXCxlqigeYwv/0Iw=;
 b=T4uDWd2797LZ7G9WFbVu02bkyUdJhTh7XPgibgWObV3TfMTPw1EzNf7k3A95PMRiBxn7M+VIPuWFU5W6VPdSzPc5yfbUN2HrJXbEBjOcBjgsA172Iyjp51KsnLym/SD8dNBzo7h1iF972AIurUUqCWdNrMmTAoKV5apewsScch/YUcpbU2KuLgGnYP8TRKckElSeNMZolG0C8FeiK+yY2n1h+wjbWMkqmO251HyNdaKQeM4c3lOAbqgfi+9ZqBweTH9ohzd8iTP8BoF3wIYKXiYidiPV1enKcPs0ErBjHV9f5SpOby4hjJQXdzuXUVL/cO+nbmKSdpDAHLfrs8Em0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:42 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 11/15] drm/xe/vsec: Make xe_pmt_read() static
Date: Thu,  3 Dec 2026 15:10:15 -0500
Message-ID: <20261203201003.2301159-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7PR17CA0025.namprd17.prod.outlook.com
 (2603:10b6:510:323::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 83c2c355-3396-43b5-9afd-08df517981e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: SjLpkNrkq0NTF6IeGHPRTVoZ5GH7KZAQVmtbqPeaBfn/mz8pKUvchhcGDliTvV4wFPzXELwrX+MasnRD7QC7RCOMdYTs8Ul8B1RID8V+L5g5uv0py2oyhVZjuDBg+HA+zm8+q+/mWjwKhJ/VOqwLBlWbTUoyj1q18NtbythoAy3T+MVmwhGN7KT0MYJ9zO4imLmTSaV8R/cN1gPwa/4DC0qL5s+2CkClIkmDixuzr+eyvE3uJBFENe6dhEUEFgUvVH/43+iqVpTCGdDVGEgH32agAB51yOeaJKKJx0QBuI3NGe9hkDg9kzpH/72roIkC+TpIF0E5jKwY/G9LVkZA8TH1dtTUtiVUuf2/2UgoYhp0LAqcpsEnyJVAwBhYnPTbKDxjD1lnB4sMIrhfVXomo4KTByPhUUCgaK8S72OipUdoEz/bBJritjykIxZI9LV36Zch6tICCgkvsijtCmchm2EGSbSf1LbzQaNg7GGgl8aw1bM0WBWz8hvobhRclNnQbK8C0gZi6j8HceqWeFlGUmAGCdpBemYhXddCTE92Pd/fWc37dtwqRbC6cA0b/dtXMeN1pcv1vu7QjYSHXLKHmNkMQ4LQJ7Tz6PdhCU9SizFVABDzpRq8YnJE8g+WgwX8++B++NvJHlzevtuVMBXFLaO2uLI/xwCLa5DgXvRxFqk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JUgUoR5Hz3SVneydj0jXtQyAmw5ohXBUwhT3Q4z896WTSmrvJ50F35Pt3v7k?=
 =?us-ascii?Q?vPM6XpQh8Bxalh7qkzvRQik56JDnTH/qYugxLKvRG7kRMaUqpC3lFcfxkAeW?=
 =?us-ascii?Q?hMDE6vrhaWxC7auOrtcE2HqD2ESYbNkSrS4LfqSDPGiAcZVjUlq5mvjz+Ytv?=
 =?us-ascii?Q?e1QXgZAGZwrAx09FIpdzyIKYpc7o8Bqyo6Mmx62FL4J7/sQ+6apRpyUilFET?=
 =?us-ascii?Q?taqZW7GukQpSHBsall1iH2fEFHeRX9Qxm709W6YSfUW3WR9tqAhd5gkC4uo+?=
 =?us-ascii?Q?Vd+2W0Rj41jleS1/B6CKqM5yVvTxeRqlJPLVIDoJwlMSQt+oIGFdT48o8lMf?=
 =?us-ascii?Q?uB69tUyTfxlYnwb47818Jdm7iQR99/uuHYlav7+1wGvbaD6MWo2JWdYHegIr?=
 =?us-ascii?Q?XSwC81T6LeOrDP/yxGY0758Vc78hLIfa3mikug9UV64Bm2PpOqS2IawIHSdO?=
 =?us-ascii?Q?xhp3NReXh46R70A6/rF/wNR5ONsAAslTyAdZB+PZyOt4G+03tCuip7f3QYPa?=
 =?us-ascii?Q?TYe76s449dx/Mglf7HqZabKiNehuTb3uria/4Tq2xzLo7roEHvaY5KNNhhOn?=
 =?us-ascii?Q?K2faP60H3IeKmLQRy7+IXovPdldl6pO+DiQIMdSrIoFNYXJDVoyfXAnG13ma?=
 =?us-ascii?Q?iEfWlnz0ik8aJlJHGMgUG1ql6IfnPzgl2VXgUIsgkw1LsKJb1l/EAegs7m1x?=
 =?us-ascii?Q?18sr+SlW4mL19UumVy/cLueAGwkXMa3M6HYJb9gPa6K6AeN2j0BhrOUhgN2u?=
 =?us-ascii?Q?I7FE5eh1KiujNSz9P4gEXLL5h52RVOKI/Z+jyVyIkF5GxNSX5R3RYhYRNPnp?=
 =?us-ascii?Q?6XQW9UWxQJcF2HFOxakTDgO681Bft+qJxIKfwOHjU6smPDGm6IQ/wlYA5sNW?=
 =?us-ascii?Q?QWNsl0YDrjpYCONO9RN9ZdiA9glkQYvQG10ekBRf7sUc68+t0OBMnPaxNUY2?=
 =?us-ascii?Q?lsdhE3FM4uZbOGLbhYjzgbvFYzGpiDlEufvTTzRK9YpokO9ZXzCaWfatreyg?=
 =?us-ascii?Q?+MBx/uCh1o2j+pDSCdULSkDKVZbvFRmAmaWdpzGm9X1rt4uEFbeVAqXBBhcv?=
 =?us-ascii?Q?M18PipPtI9m9NMLwpaV/0S1bo6TAGDDDw1JTnfwqezUT0JGobN4y5BwUwBcf?=
 =?us-ascii?Q?ZsN/cqpcnfdnxZpWJN/Am08KtRTftWOdNhh8SrdGvQ4lLPXT5WaerYjfmO64?=
 =?us-ascii?Q?iNXLW/3WuKI5km2dBOuJXelXXOOjqzza/ymMCk0ufkNChoVPxRgeXHJQTYGd?=
 =?us-ascii?Q?5vSM8AbXTPR1t8/xYBt+istyHnY492jdxuNigOdVDKSHv0k1PkjWJEux48+z?=
 =?us-ascii?Q?zb/a0Qt4dytaPnC8mP/jvEgNqRna4YejMqzJks8qI0rM5Tm2OkHdMS+GIkIR?=
 =?us-ascii?Q?fRN5eiNuYZsxk6DN8sPoF/yLm6fuRQXcdHR/kpVVZkmdYt81KQGITO+nfHnw?=
 =?us-ascii?Q?2t9oF3SuQzT9Rpg0jThx268FpMy+57aLu4aDKF85ZVd/8FCFLRbieCl6eYG8?=
 =?us-ascii?Q?wLVOBmIgWM4SAQulS35y11XXmF+tJx+ZfIZpyNC1PqY9moSGNRW5Mc7FIcOQ?=
 =?us-ascii?Q?l6zXXg+nShyhT2MXeSMRd0h5CtOAuoUp6/dfTmm6xt6M5sTNxN2HenbjEotL?=
 =?us-ascii?Q?3VKu18/0i9Sc2D8F62AsVHa5jeT+NdrWPI5HPrs0jF2x9/AmF0EjjgaBN545?=
 =?us-ascii?Q?OSmIPgUKaT6iPio+fEJJaVSQIi5qtFVnTBIluWO58gzu4OkTYkWMuriGw8yz?=
 =?us-ascii?Q?yZtYKnHYSw=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZdP1JEshutok1LRAecK6hR0KpvlsRN7YYP4MMXUA5Aoj0nAHOvmuoUarwAOHvrCGPAxG+494vtZWnc+pVhT4hvSJf49JRGsntAtzBpT4G44Ol2El3B5k1MwbEd088Or04jOPVwvZ/oP+r7MFigFswNjJSydNlT5E9QuxdrM/hq0s/am7elUu8VMnNBOlZGIBKJrT+OkOvAT/fkBLXFdN3EJadrYESpmY4gI0Cgr+WDf+/nZefnjjQPGHkhjWH8l0WPsnvK91dwTC4nuIFiPB4gQInmx3rFcLNkUoPFCXUqBlDTVCCTCOS0qbxSKMBbxkBl7J/MMcv+a16dUEQX2fyw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 83c2c355-3396-43b5-9afd-08df517981e3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:42.4263 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z6uSdQe3TCVFO7MSK/p9ILznI98MHcCc8JpCpgcHdJAMiMj9ei2lDpDWSBXADR6f/e2fZndN5DxGa7d8f6tMEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9231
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_pmt_read_sample() is now the only user of xe_pmt_read(), so make it
static.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 4 ++--
 drivers/gpu/drm/xe/xe_vsec.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 82b9f356bd7d..2d3e05527f30 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -740,8 +740,8 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, enum xe_pmt_record record
  * * count   number of bytes read on success
  * * or any error from xe_pmt_telem_read()
  */
-int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
-		u32 offset, u64 *data, u32 count)
+static int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
+		       u32 offset, u64 *data, u32 count)
 {
 	u32 guid;
 	int ret;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 1b595646f3bb..dea53a646bfd 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -68,8 +68,6 @@ enum xe_pmt_record {
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
-int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
-		u32 offset, u64 *data, u32 count);
 int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

