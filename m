Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B39B606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bI6WHsa2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ECEB112A12;
	Wed, 16 Dec 2026 15:13:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EA42112A0F
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433987; x=1828969987;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=BsZ2giABQwi61LpdAklR0Vf4NqtOVw7L1oVBps1vc6U=;
 b=bI6WHsa2PmWiy3NPktwJSZ2hgHZI2Cd9Leb8EiCJpZ+2zWH1Lt55VYC7
 SteBvoF/Dg4ssJFvNFL/ZwnXLq8r7gCFkvRGz6AlB8D0vdK+/BxjXxDJd
 AFTGoyh3MIzh+0ywpYrEgljRsqxdOnrVr80vrtDNuQzTkayTcOleBBrbl
 sqNoLLaEcdNTVRwnY5BzR0BLzfFHaJpsvfvMeZIlTQ19oki11pwBkrVvL
 Js6OrVjhVUH87elcqR5H/PqFC3yhex6pCEOnEXRvi8TI0EffAKyNCkiIb
 etfqY1O91dOg1N/z7Ti2jKNeX/7Zz60CyVDRTyIepNG6sDjvGnHRsbWYE g==;
X-CSE-ConnectionGUID: kwxCUAeZTmGjkCE1yD/eFg==
X-CSE-MsgGUID: sAPF7ueaQcqNOGvvYa8WcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6547284"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6547284"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:05 -0800
X-CSE-ConnectionGUID: zi/BLUUASNmkG5JBxfq/GA==
X-CSE-MsgGUID: i3R3D9pnSUG0eDVo0ipk6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17231495"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:03 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.3) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgcWTMdZR6BBeOi+kpVthuPDtijYit/whm4umXu4gXy4wrFl/Wvo98J3dLHw2psNYVSuVhh+AFCoiKoLk6cv1iOLaVIP/qiwrLMP6q63GchvqRfVzgT9k44EljQStJOhVXITksGI7HIk1/tvtTPgjJ1EERwFr4BsZvmxNxXuLo4/GHNXdc6XfIsRe+S0N9BQjbPFV/dM7yMkLCNCbJbB8xuO12CSLjCX+xe+/Inx46HsUu8x9L6M/5b32I0+sun1qQFnecycUBg68ZmsrsLuD9cU3S2bglKquouetid2l2SriaUg5I3yxcsyN4WwtWoT8k2M6KuvkV51eCmaZ9sSZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BsZ2giABQwi61LpdAklR0Vf4NqtOVw7L1oVBps1vc6U=;
 b=J33dVgc45z4RsUv7/UHxaXjzIV6S0dcqdWP9cSTMolK9pllXgvzIOlsorymUSy7rj4FNMLuP1RNjkXunUtaJEcWX3DpVtXmXxsHspeRfpQ8baE5qh+Pi2JvbNvGSfXdybEuOoizhoUc6vFrjn2zuY8YIateggMrHhig1kCZz4b4R7j8QgOnaEgzSOC0iQ9kgg5HKqYG21qA0RE+MtrdDDg7R7AuEWJnonRjhv+lQyZGUQf/SFYr66vTJAAFQ9EfZld0qnrKg+O5d3oM9Sk96/GdNfo+10yFbLCkFWvS9LdYe9B0/JNtDMRE+7YK/HKvgo1ZAIQjShmJQCfx1IxSo5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:55 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:54 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 07/14] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Wed, 16 Dec 2026 10:12:28 -0500
Message-ID: <20261216151220.843098-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0186.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::11) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 93f5d6df-ed58-4b38-37c2-08df5b870e44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022115727099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: X9ReLZxC/mb6WArAjZhCmNiQhCarMiRleFWPyeEsnPmkjhRtJ0UE6YfknbtUe6NQF/JQ4DE4/fZX05eqv/tdU05VwB1DZAEA3FGQf0jT5RqLFS/ZRaRX7Pigf1WZ1eAqm2Eh2wd3gd2Rwk+H00wlRWlrACon4WFyHc2XOnBu2h+LUrp6vLP2NB9EihB417qnL/oPWl1HhJUPZ8NUsfv+TpNdzA8Q4RjDp28nAGapQl5GWd5QkP5F9iuabWMGp9zny39ZJgCnovZh+2r4i7/JNylim5JqxV30aJ1+v3Q5+2CHbxKiXQ/rCx4G4wFQLKhD4ViPbnrKG4SXvxBvSuhFIo8TJB4SHbhtZ8gDC95sM9g7VBZprYBL38j1lffsGPaxtkG3rppuG7jbhrM2DBeMV1SidzCqbUu/ZzoRytHfv5MUekU8//2A22cy/+dELb7esFDdS4YRhvWOdoIKyFI5Dm4/gTCxWLAY87h0sETs2LA8V/8cs1ugXiBa/AP8Be5G9ojcPYhYsOxElG0PEny9EKF2RMltVPeAamwehatusSOF+GsljA4FyNxxwXhOk/EY1pblrjGJs5jzeaYvDrF+8eebSUxSvxzQ/M+s4m1IyC6FMnByf3WZrlSpC68j3qjnOedY11X+lppXdfHv/X1D6vgSJimjGRnek/MeN2/ZN2w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nZVNJejRid/xyBGRQEOSoW3hWWQSeJ7s7e8b1q1b5oDUFqsbnt6/ix8UeUnM?=
 =?us-ascii?Q?plQ6h9hvOV/Y2Fh9cGJ5Lu1kAjFkXds/YY0NNvoc+O/qsGtenUKeRdj96hf2?=
 =?us-ascii?Q?FOxKFlqApp8sdMn4qN1JDiHQcKPU2b1gh7hgdBQGFKPjpVTD9995IhALdFME?=
 =?us-ascii?Q?o0tYj7xEDgUaxdtua6hQpZFuhCwr+vE9QZTNYUtd4oIuR88Pa6D+/ncyWZ+m?=
 =?us-ascii?Q?kLPUUXATclVjla4HbW7RbgAaoi9MjzY2iAYu6p+7JKdkaXFb64ELHwSsSzs+?=
 =?us-ascii?Q?8tJxjAQAbgD3DYFPm1LFvjCcQBKKueJP9CCk5kcl6tG2TETN2pN1hOyLU/Rw?=
 =?us-ascii?Q?NPtzr7Xps4f037ToNeaOUzm01vGzTjAD5k80qmlOg0ll0BxvitlMh/pQUfgb?=
 =?us-ascii?Q?08IdA0tUakVMVd4kDLyPg3YcLFDlPmgjK8HwddTevWkWQc/RXT+pIUQUeQL5?=
 =?us-ascii?Q?kpwovNdI+9t5EntSnhkrnzifgS2i3BCdJqqkEe4HCoSvl8vNHtg88YPibCKS?=
 =?us-ascii?Q?ipLhvIuJHWK9IGB/Os13zhBGgcNFMxGMybVXc3nXulW3OHZQttUSqN27Q1xz?=
 =?us-ascii?Q?0U23XDLK44HZkMEMSI2jAdEMvMl2DVZorIyKIYUmGEMB87ZJcT7N9FsZwdBG?=
 =?us-ascii?Q?jVZM10Fi5pf63h4z0ZpmVmPztrlosbDkyRcPETgz1VLNYcBPKrhCKvSWrHAY?=
 =?us-ascii?Q?5i+hZpXyQ1CjHk4tDOYPHrKt0nLFKF3FXOqsIHW5buWPBrx0OPNPQZ/w9/cJ?=
 =?us-ascii?Q?TFRP4jwR8/zkUKbtD3tQcq4gVs0kuQCHcNAGsKirL+gP6IjOy4ObYNlZdZKL?=
 =?us-ascii?Q?pM2aQfS+IE0FWWEzHvtJLnceMR9E+SMVcN6rxTuc/5HneDPfirBvQ3Iht1fL?=
 =?us-ascii?Q?0e08w6ozjJUcR+qbcSY6s6TLGsmV18Cn+ggdg+MM4sUjgXlFPw5yo8rjXqV5?=
 =?us-ascii?Q?WeMhhaxvs7JvOxFXrk3y20bp3qQeneOcDKyugbZ67j482pFluZhUEa2yDyJC?=
 =?us-ascii?Q?KMsjaMc6X9dNyq2U/7PdiZ0qTDkHACRhI3ObLY6HdKIPU2WF93Pv9w9E5ENP?=
 =?us-ascii?Q?rvkBVGoVVwic89v9F6eS+M5GQ+ORZWO2wECTjyRqX8y7nYwXHt/5Wr1VsRao?=
 =?us-ascii?Q?LEcVOORbPgr2HdliQda/Ts5lnyHp2xLVhYbhntw7x7qifXFtII2Yv5QQt1Ml?=
 =?us-ascii?Q?ZgFlEGuvRTinPI2hEe6AngVXoaXqUo2RUiMqbsS/yrL2/q36XH6pytGqsOOj?=
 =?us-ascii?Q?yi9CRVNJj3K2rMnYeg776N3/xMS6/xvy/Bny6kywZosxby7bpAEwqbq9HVES?=
 =?us-ascii?Q?4jIz7e6JNq9roupcgwdY5SPvUGoVlwdCKcd7zMCvD+D02PF9jgVv62TIWiNJ?=
 =?us-ascii?Q?PuO3uNHGz+Vc9yr/EHPZwJ+oMvWrOpzcoEDMrIyF0HgqwhnyG/kUTiD4rA29?=
 =?us-ascii?Q?PcfRstSwnNuUzb+MyVbet6U5DQkaIHwCUqYfB42Sq3HPiY93ysrYkJ28ZNYW?=
 =?us-ascii?Q?qB6v0nc98Xr7ymxcpwIyZLBB9pTG99gNVMZt7gXEugxCvPeu1znMIM0U/lgf?=
 =?us-ascii?Q?L77CD8Yujos1Y9jW+7i5fLAov19leJkoxCCgw3WxyOVEayaBGlN/rqKLlCDN?=
 =?us-ascii?Q?MuT46m0VwTvU0g62xhIgz7ohPjb3Nv/xHXtUf9mDGfhdTFXmE0EYzpAqK70l?=
 =?us-ascii?Q?NjGoRekB9zJLfiXvUrZhAIBfUihgjVHt0ZrGuIDwXuIXtSw/5reujPOJ4KpB?=
 =?us-ascii?Q?5Kt5uuSQBw=3D=3D?=
X-Exchange-RoutingPolicyChecked: iEZu/SIfCelBNYNsXJ44qJaKnZj9sx6lmblmHS7JelfBkExp8EEKBo5Azwh1qCkeaGaDOghOzd7ZD2o0ke5vDd6EgHui6pbpPbs0GguSrIr1AoXc2lCrT5q74428Q85ZdVogVytulkjw7/9h8wEU1DQ2yMtLCTQGvDhE/xek0wTprYO4Qsui5U/whR/5ZNd2u5jwlUf20lhN8y82VKbN0KtVE69j1WBQYzzRyS1/4nRRSQn5+HIqZlVFQDmg6pktPCzJgc71dkGTFvgCQYxxkQ+pdfCP6EcfHp8IBTnYGK2d4Sd3/RhZ+TLQY5Er5siKihzVy6rnz0lr4uDV1xo/ug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 93f5d6df-ed58-4b38-37c2-08df5b870e44
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:53.0915 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bGrfap+7Rnf70TIL2BEJ/MIbbst6wWyrdbQuV9ySBxxiAs0GWc8KdlJyOZEbFvF5NCqn/vjkVkICcWjJGVqQBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_vsec_get_guid() has no users left, as xe_pmt_read() finds the GUID in
the discovery entries. Remove it, with its cache and the PUNIT GUID
registers.

xe_pmt_telem_read() is now only used in xe_vsec.c, so make it static.

v4 (Rodrigo+LLM):
 - Make xe_pmt_telem_read() static (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 --
 drivers/gpu/drm/xe/xe_device_types.h |  2 -
 drivers/gpu/drm/xe/xe_vsec.c         | 63 +---------------------------
 drivers/gpu/drm/xe/xe_vsec.h         |  3 --
 4 files changed, 2 insertions(+), 69 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 2a55a10be37a..bf4c3959a91f 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,7 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-#define BMG_PUNIT_TELEMETRY_GUID	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
 /* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
 #define	ENERGY_PKG			REG_GENMASK64(31, 0)
@@ -30,8 +29,6 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-#define CRI_PUNIT_TELEMETRY_GUID	XE_REG(CRI_PMT_OFFSET + 0x4)
-
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 1d79486a89c8..eada9fb35e5a 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -508,8 +508,6 @@ struct xe_device {
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
 		u32 retry_count;
-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
-		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
 		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index e12a7a57d1b3..04a86c5c4bfe 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -377,8 +377,8 @@ static bool wait_for_fw(struct xe_device *xe)
  * * -EINVAL for unsupported PMT feature
  * * count   number of bytes read on success
  */
-int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset,
-		      u32 count)
+static int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset,
+			     u32 count)
 {
 	struct xe_device *xe = kdev_to_xe_device(dev);
 	u32 cap_type = FIELD_GET(GUID_CAP_TYPE, guid);
@@ -666,65 +666,6 @@ static void cri_late_bind_probe(struct xe_device *xe)
 	intel_vsec_register(dev, info);
 }
 
-/**
- * xe_vsec_get_guid - Get and cache the PUNIT guid value
- * @xe: valid xe device
- * @guid: returned guid
- *
- * Return:
- * * -ENODATA device is not active
- * * -EINVAL unsupported platform
- * * 0 success
- */
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
-{
-	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
-	int ret = 0;
-
-	xe_assert(xe, !IS_SRIOV_VF(xe));
-
-	if (!xe_pm_runtime_get_if_active(xe))
-		return -ENODATA;
-
-	mutex_lock(&xe->pmt.lock);
-
-	if (xe->pmt.punit_guid_cache) {
-		*guid = xe->pmt.punit_guid_cache;
-		goto unlock;
-	}
-
-	switch (xe->info.platform) {
-	case XE_BATTLEMAGE:
-		*guid = xe_mmio_read32(mmio, BMG_PUNIT_TELEMETRY_GUID);
-		break;
-
-	case XE_CRESCENTISLAND:
-		xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
-		*guid = xe_mmio_read32(mmio, CRI_PUNIT_TELEMETRY_GUID);
-		break;
-
-	default:
-		*guid = 0;
-		drm_err(&xe->drm, "Unsupported platform: %u\n", xe->info.platform);
-		ret = -EINVAL;
-		goto unlock;
-	}
-
-	/* the GUID is static, read once and cache for all requests */
-	if (*guid) {
-		xe->pmt.punit_guid_cache = *guid;
-	} else {
-		drm_err(&xe->drm, "Invalid GUID: 0x%x\n", *guid);
-		ret = -EINVAL;
-	}
-
-unlock:
-	mutex_unlock(&xe->pmt.lock);
-	xe_pm_runtime_put(xe);
-
-	return ret;
-}
-
 static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
 {
 	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index b780a6694ae6..830956800882 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 
-struct device;
 struct xe_device;
 
 #define XE_PMT_RECORD_MAX 3
@@ -43,8 +42,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

