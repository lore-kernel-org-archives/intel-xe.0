Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D99606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=htdZs+Pc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D4AD10ECBB;
	Wed,  9 Dec 2026 22:43:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA2C810E89F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856220; x=1828392220;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=EgJ77MFpO6ckh6pg8Krlf3sslMn84ZTKmsR5oXYggYQ=;
 b=htdZs+PcMlAYSBf2sC1dS5jkJLangcO8n7vafl4xDhx7tpkQyd7QyIHs
 pBZ6P7Kt5k5oawPT+Et+6zXrqtKvBPG1F0UoTN8kUgi7Xsb5D/bOPM8Ay
 W/HLAKjlGzbCBSMdIiUHQxu+xrIhvtgeO840n2WnMsHF7ZAjhCKqFJY0k
 2eWFzvQ0J+L6soauCpa6hNoa4L24Uyfg07R1tsuOJnEgmmAfmeizqx64I
 CZoR51lf3pkv2NW2L8gUlKZfDi/v7g89lRausydTtbgsOUvlFkLyz7rYl
 gHVzYugndITLUPV9pUnDkbvsLdLPmJrNpDPTI39n9g8D7BAZYjyEc+CAk A==;
X-CSE-ConnectionGUID: dQMwpxN4TfiF1TWK/hOAPA==
X-CSE-MsgGUID: icxyLBf9T7K7lUaYRy9haQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5753148"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753148"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:36 -0800
X-CSE-ConnectionGUID: YXOmz4vTSUG73UCUtlkv5Q==
X-CSE-MsgGUID: P9BzpN/BRXioYjZ6wPg6DA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285947"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.62)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DHDkghIzgmqkFdjs7Dtm5SGYNYBAnQ7OEc6JNHkbI32vfPBdPlUXoRBoUb3lHzSCspWDVBhKcF6lC/NWEhSgNTgEM6xEKWtzuBTxxn8ctd48rEzY7k3J7IDhgl/4aT0+yieIBHPruO5uflikg8mt79EtnJY0lm4x5vD5rth+OsYbvbmlVE/h0MTHCQJAdf9DNu7wC1/vz8YwFn5vjYoOuKhcp+y1Gt3vfnyqaJC02gxmdky57I38ZPJixXyIyQZ9cxr7DzpCFH6KrXh7Z7ytcbvX/JZRHxX1TBg9ud6zCjvgZoSIAY40EWBW/rDQXLQoFHtUCMVvpsrd79xtZYp7Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EgJ77MFpO6ckh6pg8Krlf3sslMn84ZTKmsR5oXYggYQ=;
 b=N35A7b9uD4VJJDMwp8osAXhqQl0brKql7XPhBvBVZtT2us+0YjFvYWKTeEN4yUy8F3OtysfvAtp8/KXO09HoPnIuV7Tgux/E0dd9l7d+p/u7NG5GJoeRhH8k9ImBRWIq+poxdDSen2zsxZBqKsAMpSozwipD6TJnBux3zBV829TxbJrVThMk4bO4iUWKNFNmUCywWEg0FHwb2q8IWkLd3JUUw23nMHLXy6FTVG2qq+2X3ZfC7zmBEdLAITZ15ei4ZAuHy0t4Rnm4HVRsbjhLEoCGs4BqIt11OSiZbFe6uLS/f6zrtRer1D2l4J46HnND1cLPxlIWJHi+btmEaf1uTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:27 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:27 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 12/14] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
Date: Wed,  9 Dec 2026 17:43:00 -0500
Message-ID: <20261209224247.164784-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0026.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::31) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: 677530b5-7699-4fa5-9ebf-08df5645d718
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|5023799004|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: +Y4LjQl6n3UjiIdWGnlkJ5tv9KSmmHWZs4cb7vnHctn57keawyqi8bA/ERV7DHf2SnZbXCgajc54Ewxgx85i+C6DwHeBDl/P0NZWe4KYIa5INEkc/9wS2mLRUkGQL6j26Rvwfqptz1FYxi4Ad14vCrliJCcKUEmEdMVxJZVhQkXuU0YZYav74he9EI0iMFDVxnt+zLXI7ed0sBsRgi7Sy0cs3z9iUUdV3b+ZLgq4/gXhPN1xsyAU8V1LxRiwrHfHhlFOOvOQpkfYenkiUdhTBTw6RjFK7XiPNip0vQ5Nu5H0vkvxq5GjJ3lMlaoxZjhNKHAUJeaE50V+itoRdeia5z33BJRjplX3Tf7bGD1RrJahP2fc7uRyFukJ6yq4lsadCNA4t7zdEOi/zv5hU0tjbo12I1mxzdKFbaDWNASwAQB4jxvrU6Tx7fu4ZSkTYcUo41HVg1hAVqU90svMCuhUTHyh0sBZjFYPxXQgx5lJy/HfeNyQDPXUrw1S+SXWaHQlnEylGjRAipMpq96hEuXoUNDLIiZWKXW/o+EeO4BR0QaP12D1qdiWXo43JO1oYU0AWpOXhVIztW2dgNPkpSuupE7FU7NiJJjOluNie3GnqMwl2K8NaeKobJPI5J694idgjUZ1AbK8YemZs8cwDTGsjF+YkEkDUe0TgxFfYPtIXaA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lXZfAl/knw/QtOVCwY0OL10BjAj2A/Ao79LMylWYXhXMTxjcUZSsKiXH2o2Z?=
 =?us-ascii?Q?IShnoR4Yf7vRbG2m6XTWorit4dx8Acgi7nbsXf6/dqEMo3STGBXNSA8Z6o2o?=
 =?us-ascii?Q?fSjK/vpDWQA8RiKdJdJHdhBZxTxIOB3nLTC+Bfa7I05q0tHta6ahQI2SlbNb?=
 =?us-ascii?Q?Df6SeuXW7S9jfVs6+l4vNaMBTEYNNmwQtNTQM5WnUaQPuvCaUCRW2okMOn6Q?=
 =?us-ascii?Q?d+ydaV+vCsHLavFmdt6pUGj3IvRrDY3lZvdfk9OeoKdIzXL1BBVpbHxKc2Uq?=
 =?us-ascii?Q?oNGNNYG7+Ru1XbkwCfd4pZHx1kkQJKVfKeGznGzTjSRZ62Z6e6P2Vy1CWFR0?=
 =?us-ascii?Q?uBseMXkklXGAu44iT0WgJanlab++pz1H+/q1qPHn0b9ZTloOHRa1X8LfbjR8?=
 =?us-ascii?Q?0o7tm8B1hAAywRZ/7f98/mxOw+5To1fn8JPtO1XS9XpMNPNYa1KMHkxBeRVM?=
 =?us-ascii?Q?gEbC9i7pni0yaUsASbLypobZGqtatO3CaGirPt8NNE12JXW0KKUR55gnIFV4?=
 =?us-ascii?Q?z/ZwX4Ms6jP4NggXX+Nrw+sPDR5EE1D3di8f1/2sJP+n4IS2hk0YvUblbcwa?=
 =?us-ascii?Q?rk8aAFbvLlouCWjLL9CsggJIG0t02qyfqEt2fId19aj5nC92pDBb0RIDA6n7?=
 =?us-ascii?Q?3Y3qR718q+ztThBRPAuRhbs+weol6FPkRHlXkmvIXmShyLFYSMWLsRvmMhUj?=
 =?us-ascii?Q?lHyb3L5wu7z7091rVI6ZHh2MXFyhtCpGzz1F8pmO6Ymzo1DnHdq6vHYwE1aO?=
 =?us-ascii?Q?d4OYfkXYwPOgCQHKc0e9jis06SMqQyKjN7a0kd7kwYV2tj/j+H8hUoK62OF7?=
 =?us-ascii?Q?5dpQwCCYjvs7khNYu9kx2btRCbiFUL9u6Ho03naE2LC1FN8pH4vtoxwibnbw?=
 =?us-ascii?Q?6//AxeueuKTpLmOhoLSlAabwuaSlGwWeVWX2f2SLFXcEIrh/m3mcjoShldOG?=
 =?us-ascii?Q?PjoILCR+Dln71jD/ond8psNQBmt7LuNk0mB3xqWXryTwQ5CjwX8p+uQGcryQ?=
 =?us-ascii?Q?KMvOBcqnzSoQh392B5l9sXqyEmKiJrMNmY1Mn6AOnjApd6r5R9P7D4VussY7?=
 =?us-ascii?Q?YCnwadvUkwEuQnC7e2QKi/4+6mP+1F12LFylr6i024ggDE0sXtqbgoK7JuVX?=
 =?us-ascii?Q?xjuK7sDOpA+xrBaff4J/pGzh+GGrF8NGOrRQXH0lX4fIwf97WRuETVHTsU0D?=
 =?us-ascii?Q?31S2iP1kTZR1M0EkjFFWv4y+C1fUFhg/yyE84Ew8NJaL8Z9+7FGKDaRjW/Pc?=
 =?us-ascii?Q?LcfsredgKbZSSHsTrNMNJIUL7ELu7HPCIjGemh58JKejoMPiOEbTC4zyQo1f?=
 =?us-ascii?Q?mvV6CCHAAMOKLCuYIJphdP8w91d+bWG/vHOiTV/EzYcv10yDypBl9UsYqn0s?=
 =?us-ascii?Q?OI4biEmetE8EX2DC3Vjcg0JgvPnAhLv8Hj6y5L59bEKVpgwnRMxvIb4vRTp0?=
 =?us-ascii?Q?FKHtH+m49EcaqEdSsmGx5RJKXI9VvdAGuRJKyRlxxmZDF/h5IKRrcoxdjm87?=
 =?us-ascii?Q?bagRv1++xQM9EmTUx4ZdLrBP6WxRRFM5Vwx/gkqSINpi64uPvnZc5tjPIWbT?=
 =?us-ascii?Q?HM6nEgpYSf1CgeEVF6Cge+ARPSY7G4nyMMmPNR1MzTHZJ+72Zp1cWTKNIvTK?=
 =?us-ascii?Q?8QhAipprvIm9BvGXyZclLGPU1vWq78vzbOKY2RilqTe6CS4ElwJq9aoZXkYz?=
 =?us-ascii?Q?O5RegaLGbgdG61qsqehs4c2tC7q2IxFnjBj7Y3iXbmGzjE+6n5S8ILNyoSFv?=
 =?us-ascii?Q?jW3cpAZc1Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: SEACI7K+bt0w3tc+Xc0yI1MfVIeQq6V99lDUItaCiImU5tCjpxOsc8MuUpmykRPFa2gVJqfgXsBpAa9pLQClRh+Ey+Hcr+Ycb/2ucmjOApWY+zPiTuMGGUAb3+Ib5Og3gPTIiRW9hcpBwrk0l7ArPcI6EgSefOzhZV7S2r/1tCZpks/giIT5ik0vwNfoeCFH3JaM+IR/t+HuesenURXuj55/98bkFTO6YPd7YaOi+5oi/l0JSK2AtPwFi0iDSPnOCLX9gDaUycrzE+01W2UwJNTViuoTFXQIE+ldHSKg1MfDWh7GQ4U0LCkXuenNxvgoCGWhT+d5LRMaDX8qKo6KWA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 677530b5-7699-4fa5-9ebf-08df5645d718
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:27.4239 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tm09pBcWp2JD/LO8KVsof1W7oUQRDErAWzyTjsQmFM1km+w809wYiNiZPDhfvFs+rBSozf+Reu7FwkDuBprACg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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

The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
energy samples: where the energy is read, it has ADM_FREQUENCY and other
ADM samples. The energy attributes are only hidden there because those
samples happen to read as 0 at probe, and would show them otherwise.

Leave the energy out of the definition of that telemetry, so the energy
read returns -ENOENT there, and do not warn about it.

Behavior change: on BMG with the first PUNIT telemetry, the energy
attributes are never shown, instead of being shown if the ADM samples
read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
where the energy is defined.

v2 (Rodrigo+LLM):
 - Log at debug level when the telemetry has no energy (Karthik).

Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
 drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 620e1c59c55b..062af6ba77bf 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -810,7 +810,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 					 XE_PMT_ACCUM_PACKAGE_ENERGY :
 					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
 		if (ret) {
-			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
+			if (ret == -ENOENT)
+				drm_dbg(&hwmon->xe->drm, "PMT telemetry of the device has no energy\n");
+			else
+				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
+					 ret);
 			*energy = 0;
 			return ret;
 		}
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 5a0abda55061..613fa03fd617 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -812,9 +812,6 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
-	/* Not in this revision, which has the ADM_* samples there */
-	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
-	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-- 
2.56.0

