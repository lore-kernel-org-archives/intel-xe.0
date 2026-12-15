Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2B4606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Drs57Jkf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0D0F10E756;
	Tue, 15 Dec 2026 03:35:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48D2110EC01
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305749; x=1828841749;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=DQdAQuJdy2Fo/eRW9On/VpP2inJseUYKO5uPBFh+wTA=;
 b=Drs57JkfR3jegt/mWG/9bTy//LDDRQzsL9NZYxIM8MyCUs1p/hSiZFgy
 kFbN3BmElu0zY/WD8+ore61kHwEetQEB1ubC/vfdUg1hXOXoiyzkFhsaj
 dOdpj6MoFoNfhWgyto0VIi7P3RpPj/HPvTI8ZIlM/lcj/bZjOl1skQcG6
 gL70GqLQywXZm1JikQ4ntNQY26D8JR1vHjaNCX7israsNPKNBrZKW7Noc
 I0FSYOAALh/Hnm7Sfl8uBdXt7uVvuF2LxSNighx2lDGG02nu5SnZNe0h7
 h141WRzzykh05sBDmqmm/DL4MyeI2JMFSvNVUotHh0twrZ5LnEjUBZ1Dw Q==;
X-CSE-ConnectionGUID: 2VyHV36DRRSaOzL4CTOtwA==
X-CSE-MsgGUID: 8K2tQmjwQf6lo1DhV6mObg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6366205"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6366205"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:48 -0800
X-CSE-ConnectionGUID: CfvPsEmORbav8fXxO8rlCQ==
X-CSE-MsgGUID: duvl10jATSWzIyYVtOs0cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="18833062"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:47 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.69) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOTkwbJLZEOPz9GAQREGzYaaJCNsq4Ysu8TqOFrT1I9hUCJ62o21yLxhF7JRsasD79gxZc9HsMbUpGe8brYlpsEONY2OK4Ckh453smKf4Hh/gCWFnDjsPoTsrMjALFXZ6hBgY86rgGgHHkPAnXBmeHpDxagJIggh5U61olB5wcs2zFj/EW6y0NrH3RAXd87745TjWJNs/y1xZCI5IP2BlTFqT0i94e5mr9dnjkTbxrdoZshskwPCJKyAAXoRYYiQGaJju01MV1aOWpLZcRfWytAcVA1tuXJEV4SPQ1Hoel3uY0KvVewYezCJVdTQ0ayZP31J9Sfdva6H+PtwHyeqag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DQdAQuJdy2Fo/eRW9On/VpP2inJseUYKO5uPBFh+wTA=;
 b=u5qXP0BdSjz2ZBHdmKjCka6IBM11SVnpCvIChY2rwvhQSQvl25PRkmPbAJrMIYnP5+bBAkPfNjDKdtvJRP0VwtHopWK6Jy0Qqvo1MePkUMeMzGpAgFdlkzK3xiwx+38cEg0GBGAkDWf/zEBW5Jx2hAafXCCkLnOsdIzQcTGWpOHfBVS9VOUJY3+J/OC0aKauAKc2MiigtW2gS6SNwS6N5OyxKWqQVJsxubv/FmJY4uzxmjGae+LVHauNOeFGfcHk4DQxVRq4ZU2Rnv8OjtbcL5g1wb9DGUlrGRCVgNAtz7aq8KjmBlhjc7IDVTSQnj8sriSS/dqN8vpwOIWC8Ai/rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:44 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:44 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 03/14] drm/xe/vsec: Cache the telemetry GUID of each PMT
 record
Date: Mon, 14 Dec 2026 22:35:36 -0500
Message-ID: <20261215033532.2970763-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0005.namprd04.prod.outlook.com
 (2603:10b6:a03:217::10) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: f59ea5cf-67cf-44c1-dbb6-08df5a5c8045
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info: 9vGXTE5egc5+HRO0UDLVYbjskgckVoVIO471chXBdhNNyVzkD2pFanS9ZW7oZM5/Dt7P4xBOgSy1aZ4IOLyivJvOFcuZU9XC5JI9z0XVNwKQms8nQHY3pDPFdWWlENCDIRNxQBWdXa4Je5F/SqAGmXmQiuYBjN/Pu0WNqMxqEAHhpxO6F4+QaSdraSb1GmmuhleWhFvn9ACJ7hImitGJ9YDNj7iFCbQUqRaPipXhAlJNuHCNuJ1iXD0OUHSccZskFc8EXezCsGOcHuRdbht5jWRyXdufrQ8sh8BRkR15YcmjjTHPBy/xnXoe/jFwg5v7/wTA7MJRrUh+V+XjS3WYC+TUhgPyWY0LIPvos/6lJozN3W4Zr2uXNW8SlPoXXbiX63FtkOOiCsMP/qE/ZKTf7pp2RyVG9Hur5FhfpZD8w7TWczJyr+RsXSvbEDmZqPg7qoRyKa8lKWsovcIUWzB/QeKOEUXXD3/acdBzCXGQbyWEblUoctDcCP/IyBoMC5JPQfIT/QdVFzC9I6asFjHfrV2vo8zBrnb4aqQxZ6+xkliP0fNxCeV0SJYH+VJyvV38wzYBtDQVa06xLjlZ0L5TsZOd1BqjaIdJbJJP0rtHowXoEJLOJWKQXAy8MDKRRWXxEhsz+NAyIOX6oO3a6/KAHPk8Y1XSRy0BBNexOZLzUzA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vi+/FA3BtfFa8xgWzxotwnLKOaIbayDsivFkGcOh9nfBmXpy1bIBhnweY3XV?=
 =?us-ascii?Q?vJeXITtgkCmlGw79BDEaENA3MEp1/vhmcGJKnHESiB6pr2NBPKMWQioLb0gW?=
 =?us-ascii?Q?isO5YePxnKA1tn2vSzamDl3+LHucmr2G08avH/dE1/Yf1mqMtTsK5GjIpWye?=
 =?us-ascii?Q?d3bHO8HN+7jYxc7AzQsVW8Hq3Ud2MAEgWkKFqjJ6wS6bFRlRQu1JlZ1F5eCc?=
 =?us-ascii?Q?L1pfIfvviQM0E8EuC6HU0uACj9WNGFSOuGNvGDriGc8YqTOhJO+/ZbGWyAsJ?=
 =?us-ascii?Q?jt4Maw0GP+ED7LdMtCUwfDD64jirOjSEmdKbsAvXen79rE+MW1rQnglly2wH?=
 =?us-ascii?Q?7DYUS3VnvAETskqTKgLyZKfF5g96NJY20x1uvJ81J8G3KMBG9SMIEJ/EuwyI?=
 =?us-ascii?Q?QN+gwuV8aib/zCRu2caM5TBhxuCB2VZDh0amRTSQadzp8MGDwrlNDSNpfyAX?=
 =?us-ascii?Q?bkC0/Hx8wxS8yreWgbPgx8nk2VxMDF+luWB/Ru1JP3PNfP8YrUg2yKissqAc?=
 =?us-ascii?Q?Wve36epYhZ0ghmuUokpqHdsq4vSC66ojUHiwtZ9vGDs5pT9TABMa0YtPdxom?=
 =?us-ascii?Q?G6GzZYjAL6si8FL8+5lbCtcD+29lTPD6+/+0m9BVaavwdJ0dCelA0ocEMUNx?=
 =?us-ascii?Q?6yvLTsNkZ8mn/W8Tgjv1sCcEOtMOSUrnIO3SrN3kc5w+zjTidrZXf751w185?=
 =?us-ascii?Q?LDYyTcV5k2vQ7Crds9wHyTSNZHYqiKG+bFAKqUGi4O18SRp8e5U4pkp2/1NF?=
 =?us-ascii?Q?0HC8kWHgeq6aem/jMo2kz7v3suuYMXJL+tJEaAGmD6NnG1ZTu3QndYLPBh2r?=
 =?us-ascii?Q?jt4IK+1GBleSvG/a/M3qVY/rlhqGc9yZ280B8vMcxj6uyF0ehTJNc4A43m+/?=
 =?us-ascii?Q?mnW96hgtnAMmgsHFOqSmHv4bw70GCHn6qYJqGzaC0eCmGzyt7KA4NpW/jPoj?=
 =?us-ascii?Q?uVxdNXuXcjnql84yW02O4phnVR1AVdU8Ci/pzDYyhuq0d9vRbxNc0JtOmc0l?=
 =?us-ascii?Q?QGpxIpGx4Ppz9J9bYAEA4D9qWo73dDQHqI1fOrXbkrSMx9b4u5P8tlJI4xA0?=
 =?us-ascii?Q?BzV/9Q/xvOHmmCFwosXoOEyvDLC2KlfJ7iGRCMfAIVDoA+I0/JmaJ/K0PzKl?=
 =?us-ascii?Q?3KYTsEm4aCx/RX5qOBjd5EgQAwmgfecRBHGH24G0ijgJK9ubZseM5qJuQcKe?=
 =?us-ascii?Q?UuDiQJ7jC1hE6W7XKizKVyXkyMpV7vMkrjgsGQJ0t+Sdlb7LgpGmchPbivcz?=
 =?us-ascii?Q?pJ9+XI0f1SnYhn89AZ/MfVDyLabA22DlY9jTf1Ppmjoh3X40x+jiwhxQ3H/7?=
 =?us-ascii?Q?U5TEqTRLE7W1f8BGUBPu1QMU0G+4OZdBJA/631RiRqhe8xWZ25qcPOnDnWIo?=
 =?us-ascii?Q?/QrpUuapVMWR9ITNtr/k9RHg1BGDL2CnBqk31kyZaMzfLYq60jxK0Lm6lsVt?=
 =?us-ascii?Q?dsqczl1JZWjTkG8sxfefY++TUsOgPUbge004EQ6y2AOLbToh4tBfYn9elIaU?=
 =?us-ascii?Q?yLx3Y9qqyL3QOtRbHoscz7iwpHAYKjfKHIIJilyTj/vOqlCxEdtt8g6ihknw?=
 =?us-ascii?Q?4Kd2u8QjpOKIi3KzcWkUHCSHVmrJ41jsyMIYMtL+OTki0IKVCdfoaSvErTED?=
 =?us-ascii?Q?/9ApviKmdRJaCnUD7G5DnH6Jyxns+NFVe0qbooce9Uj4v+/foZzKLuZG409C?=
 =?us-ascii?Q?zB18/HnnisRhcuDTEPcawWNyByPoX5bcc/4EIFtrWwH0mH6CCBapuegfcoQF?=
 =?us-ascii?Q?4iFEuQ/9Wg=3D=3D?=
X-Exchange-RoutingPolicyChecked: FzHPn9xe2wIfmb8+x1/GiW914fncxIaimV65iESUe5RPIjnEQb5K6m9Sa29POK+Yf5wmlAQK8XH+L4pEOn1uVdJIFY728BsmLsNf+c+p+p28Un17sCmgbhNK5sVrNFVPH/s7l8ZEuYLqXea8u2henqLqmUQY3dRlZIPHCeAUYrEY5xO7R16sZ6v+2JXUmnQzmmrNVxnIaj1TVKA27GxPvWbmL90sZF/D+h/AI8Qd0MrY8wbLyJOiPc+fFbwvczZJmAPMI8tuWquh1JtWAt6kpuxv/fsrB148ZUydLc0/2TF5ZTQ4QaVTb9/E2Fm+MW6tRPZxy4KoUhuFITb7CYn4Vg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f59ea5cf-67cf-44c1-dbb6-08df5a5c8045
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:44.7522 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iwEIskpIkhLoCpPTZHM3c/JPhS9JREy82NIEaeyLb2AMYTxqoPJn3p+XwBXALtlvEpq/fQliLEp8ZSugUwErbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6822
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_pmt_read() looks up the GUID of the region in the PMT discovery
entries on every read, waiting for the firmware each time, while
xe_vsec_get_guid() cached the PUNIT GUID.

The GUIDs do not change, so keep the GUID of each record once it is
found, and return it before waking the device or waiting for the
firmware. xe_vsec_get_guid() and its PUNIT GUID cache go away later in
the series, once its users move to xe_pmt_read().

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_device_types.h |  2 ++
 drivers/gpu/drm/xe/xe_vsec.c         | 12 ++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 62ca5c645179..487099ce27e7 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -511,6 +511,8 @@ struct xe_device {
 		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
+		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
+		u32 telem_guid[3];
 	} pmt;
 
 	/** @soc_remapper: SoC remapper object */
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 48b76b7cf053..6c0304419071 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -767,6 +767,17 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 		return -EINVAL;
 	}
 
+	static_assert(ARRAY_SIZE(xe->pmt.telem_guid) > XE_PMT_BMG_OOBMSM_1);
+	static_assert(ARRAY_SIZE(xe->pmt.telem_guid) > XE_PMT_CRI_GFSP);
+
+	/* The GUIDs do not change, so look them up only once */
+	scoped_guard(mutex, &xe->pmt.lock) {
+		if (xe->pmt.telem_guid[record]) {
+			*guid = xe->pmt.telem_guid[record];
+			return 0;
+		}
+	}
+
 	if (!xe_pm_runtime_get_if_active(xe))
 		return -ENODATA;
 
@@ -787,6 +798,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 			if (FIELD_GET(GUID_CAP_TYPE, val) == TELEMETRY &&
 			    FIELD_GET(GUID_RECORD_ID, val) == record_id &&
 			    xe_guid_instance(xe, val) == instance) {
+				xe->pmt.telem_guid[record] = val;
 				*guid = val;
 				ret = 0;
 				break;
-- 
2.56.0

