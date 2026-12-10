Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BCF606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G3VXxPbC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6391112FA1;
	Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58A78112FAD
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942362; x=1828478362;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=xBo3mG53oEDZ+cNkN9MXMTr0rCrTEAJDsq5UYq4uIpE=;
 b=G3VXxPbC+2ozhzcqVKD6oW0PWiPLBOHXnBoyKDTKeSVU6iKVtRhmntlY
 Wrj+j0mMuEVC+ac4chPdI0GA1i3Q8VSgvv62ha12LgDb0Ivkfktspk1AU
 aTZL8t9OT995P2UXbpyEZHzouEyK82cz5GSFsCD4EKJCV6AVJYcKdDLLO
 HORaYLAljo/qf/vwMA5A8EcTr5gcmTlZsCbQLZoybWFhrKRLNoIkw/Yho
 EORpWOVz4gfBmVo4ET7ONXnlQHL70n2moK2yzuR9SXFW4z4usGvZpIaRh
 ifzS37xqomlqiGwkK4zWDBhD+4a7qV7wcfefGOY90D2MAlFwtmDm+FAq8 Q==;
X-CSE-ConnectionGUID: E/t3iXEeTsWRolYb99G8qA==
X-CSE-MsgGUID: mr9kNaPPRtW8ymGM/vIa8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5835560"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5835560"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:22 -0800
X-CSE-ConnectionGUID: fQ0ERWPuQfmA73OehLzzuw==
X-CSE-MsgGUID: 6wFp9kprTLa0g8+bUmQmgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16296592"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:22 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:21 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:21 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.68) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qzx4Y6h2gOC7ppldvcQ1BOJaeTCIshgMWZNX0HKkYhNL1t4HdDf06y5grvO8sUqD7mVZiGt39a+6tCV2JOQKEn2VoGwxZ7YuSSCv+VHs4K702W1YYLUbJLhD62ZldYYiRYX/fKkTLpJcNRY/WNiPhyYBvPINvRKNeFIUlJJy7GnWdBGoXPAMHVpmhM4v0Fp4fX++LQrrqejTFjovOXq+KDdpAObef8T5xZTyJxUitpVsjWTPIS2wJ+Y9u7Js25e276DJiwBQJfr0yF7WL8v0ay1p9gHg3KlVZ31Rwr6JPwisWk/CN5tvfI5lwAnPcuLItE8JEvv4BdYvydED34YMaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xBo3mG53oEDZ+cNkN9MXMTr0rCrTEAJDsq5UYq4uIpE=;
 b=bQnLvIo4iq/0CLUXC2+lYnsYGRGG+2btdM48ksLFb6lOgUF2/9jdY+VBOfd9lhsW1UJByFcB5P5s4Zefq64eOChLxY0uRL9sSKXoxaKj3NbEC2lv1AH2uIS1Hk4xwKMVBRJhrGLPVLHbOqLuhGqHZkVejiEKbwukES/IuGTYEwXsoLSiUZoAfuEiCkZQguabweyH/O4LhFnslHCT9wu1cI5rWwvbTdj4Ztl7TKX2paVdydVG1VnKUdNzwO6kdB/qH2fdCtz+eP7roFw0sc731pHMQBWTwr5zyAA8kTZ3jCsCnPBnvj0wzls0HJY6P0h95ytzKBE7+MneptORZkgPFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:19 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:18 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 13/13] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Thu, 10 Dec 2026 17:37:47 -0500
Message-ID: <20261210223733.1780862-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0039.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::7) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: a893a6a2-5b87-431f-7e7e-08df570e6cb3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|5023799004|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: Fiuc0CCnmwDWP5UJTHjzCjb103++78dUoRZL9zHP8AzNZQf+lAs6VYFVJGySHw2XUbBCEV0TJYeAUlRv4dTxXBSE3PB16Gx3nAV6hI3ce0HLs5ZSsHh4vWs99bPyJQuwgm0tXjBnEyF+ufjY5znClh2qnHBppEmLkNnTJd4/nR7d/RL7DBA0tXkz+SF14WILImtL3gXJGdrJWAZDipVXjZN0QaSk2zDeUOQVTpPprwhRQ4Rw1mMj07g5NCXC4QMtcvWZvBB8J5tVWOrUGDQLbJoZ0WMverw8egGAKAo6huT2TmpZHVWspX0U9FmM7+n7/uoE68Nu1zWsFeA5z0N3MNdgS+kFiW9FkCpN+jnBdnoWaUoDu3pNY2YGMlFKT2ElfbrS3cMJjtxgcsdxNvpXOJzTj9Ly1rtv00N/0MibRnZQZJxibbrUDs8mkLEocvVKsYZD2My8HvSYCk+MPMlF+R1cC6+FwDVy9D2lFC8SKpXIbeVl/1l4sHj/0vXP26vBcRz/9Wr+bGBJAeBpdMBMdjz+KfRUVRIipkzih4c2tpg9ibtYbtKbYxu+GJaScTJhMbcrMmSWx97VBLdCV1PIQ51Kp8Ts1fMiyg4Z5mc5Z0JCwlrpXDRBtqhZp4uUIXMZiOCwIaj6sXzZQS9PsH2J0Fu42L+Mzx1Ak4wjuQNfvsc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(5023799004)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?I7EUGILE+54lvcS7QTXqAtXKsuJtQZr1I3kQtKjERrJSFSmL1Fy/J6XOzgl5?=
 =?us-ascii?Q?ybwPbZ065tMGDooTorEMaht4ZimgOffkijmK9dKf2JJmWuN4o1E89O6jNOfp?=
 =?us-ascii?Q?5FCRhLWgUEzmAP+ocYUvY/DraRZVLXjF3Xi4an4H4QATHbqSEcheYdeFucgG?=
 =?us-ascii?Q?WUmattwitDFhqHzPVjQH7sMvp7rGnHlUyH14/C/rQe46njjJ2YiGm87sBkhb?=
 =?us-ascii?Q?s2PU2F9iwHc6Y/84AI4LTO741R0rvEN1W4TkdoCxYiFyoKNxRf85SWWPwW0z?=
 =?us-ascii?Q?JLvYSaS8t7S913txRiGrlCSXVxx1JT4liH9JzZ5ZgwHIFyOn85+E61fOZD9s?=
 =?us-ascii?Q?upnlPN1B8FrXvMmTwV15dDiqP+lfzYc4RI3ytIAPJI25prFG64Gv81H/UQFJ?=
 =?us-ascii?Q?jGtRC2bj/BOy4Avea8h1HgQVzjnFqXP2w5ariEa0kMjb0pejlr3+oUPNXugg?=
 =?us-ascii?Q?5MFT6Mb6aMQMjHN8v8Kmax5OIE2U7AL+DqK5eFQRfo5biGW6yV34blypXqga?=
 =?us-ascii?Q?wYRvmG/lrVObSLk/oNY2bHdvf3mwLl88vsftcYvvs0yZd4UPk0F5ktdPAIRR?=
 =?us-ascii?Q?mqp/k+9Tuxh6Ugl2b3wb2XeoqNEpwVArKHRQgBpzNuwm8GrRNne8gmNjMfdX?=
 =?us-ascii?Q?Uf51vx9xv4f7e4Jsq/mWYcvIllovFquQO96S8ClQYe9/JtGvI5gkgfES8mK5?=
 =?us-ascii?Q?R3xMTxw9i4xYONb+akpCqBAyCM/iX0/Ka4NTMch2mPfpihFX883zYhn3b/gw?=
 =?us-ascii?Q?+DDnck5ageQWDH6n4bxmHCmb/37G5Em7nGQAIC/DTZ8Q0L7l/FE9qcRpst1J?=
 =?us-ascii?Q?KJ6Iw42OPt/hWzW0AjBZDOBBUT6Dh6ADDTi5TrQ6qpB6SZrWcu7paAj7nMoe?=
 =?us-ascii?Q?nSvVF4209NN3geYu5Nor5bXXrAgP1+G1kJEJKkKlix33KdYbUdlU3XY/9urK?=
 =?us-ascii?Q?L1qRTAdL8qJqvObECq7xkrc2HgKJd5+2PSnbXvfokdcSvYlW5wo/n0CNlLuG?=
 =?us-ascii?Q?9S0AhRhgSWeSVt2T3PNgMSBoEROtRVsDJQCFS9dJccMarnmeIa11X+ZZc9hu?=
 =?us-ascii?Q?Y6BblTU0JHT8Qhfs8vdE6e5ZBPdAeXdCwqobXciDdqmMKQuvlzGu9LHQEvrB?=
 =?us-ascii?Q?jRkvkw1U87f598eRO+BlKLS2vn5+MA9nxszhVcfkX7lsyNHVdA9fQ5PbAzRe?=
 =?us-ascii?Q?rd4/9z9+Ir0YTE0KjswC9ZE3sNh55t7Fclgard5s/iGM31dpTzDbycEzxA0+?=
 =?us-ascii?Q?0y/wOmM/iYwnS7anRDBecTZhuoHjQd3Ua3pVwqlAfeCfGEUiOXTOWoA2BCMO?=
 =?us-ascii?Q?+FzU8B9jzUYJFO8D8iTpFo2qD9sRXP4IO1H9Ke2G3r1G8joI8+akBl1dGiUD?=
 =?us-ascii?Q?RANM0OAjyNVR5PqB9WxWSChWLMjVpwOd20NhLGTJqlCDI+jbj0epgeGvZzBq?=
 =?us-ascii?Q?Q2nEKm+knwIkTW7OSB2NomIivZK0O81Lgt1VK5lTWUiVZLLPcfo/wCtD82L/?=
 =?us-ascii?Q?q5QNFZFyEQraBEuQmy6lIh6/h60boEpsIk7OmzXj3j6CHSzjiY2f+7ZxOyf1?=
 =?us-ascii?Q?z8MREGCMZ8XJS+6C2Q+gqT1BONM/QaFwjOnhIi4wkV1TXkS/2Ek3R4Lr1pJR?=
 =?us-ascii?Q?Y/TlWk+vZVjWGZ5ljoGw1MFG/MiMOwwFfjVwk1/28f05feuVd/byXpA8yR9J?=
 =?us-ascii?Q?4Yn3UV2TlYmeZCYPMCVqjb+m1YMvCSEi5pdI8TBzVOsojuTy/mcTzfOLCBVZ?=
 =?us-ascii?Q?+Ssd4wpc4Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: iHO2TQi7UlUXBd5zwC1rwPdW4ZtJ4puath7iCkKPXROYE0BQkn6M++v/GhPR6JIdI6DII2xO8BQomkRIB4omP2+1QHXM3FyMSt9jTYEnmba8iakUVnyLBRAc5xWfukhcWT7canior3GgD8qhQM7pEEVGwaFXyifIYqP0qCIzjw5d7f+Icu6B+q8sdAUEUgLaONgNzzrd/2rLL0zktj524A6kc85+nA6KD+vVh2bcwSA7g//lE1ptyD5dpKv2x+xyCx4ntHDt8pWAsTRK9swFn21yjvedGg1TUC92LlEyK1YBrnEWDrBvMHf3iQzzwys8pMRUVEF1XU0PCTUtp0cPUw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a893a6a2-5b87-431f-7e7e-08df570e6cb3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:18.7079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bbFxK0fFN6jtLMlhhSSG55DJvA3V6ZetoyDCvo1a7cXrY80ZsIG9ISoW0xNsFqMB8PlpYUi/MQJF7BzHDMD/FA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7518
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

The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
read, the PMT telemetry has ADM_C6_RESIDENCY instead.

Leave the G7 residency out of the definition of the first two, and leave
out of the residencies in debugfs the ones the telemetry of the device
does not have.

Behavior change: on BMG with the first or second PUNIT telemetry,
dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
ADM C6 residency. Nothing changes with the third one.

v2 (Rodrigo+LLM):
 - Log at debug level the residencies the telemetry does not have
   (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency counter through debugfs")
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
 drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index c51b21a0d599..036f7ad20183 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -155,6 +155,10 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
 	int ret;
 
 	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret == -ENOENT) {
+		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry of the device\n", name);
+		return;
+	}
 	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index a1fde1e35ae4..d6c2c92d2d71 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -785,8 +785,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -806,8 +804,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
-- 
2.56.0

