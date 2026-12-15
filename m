Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0334A606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e5hArNFv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB31410ED27;
	Tue, 15 Dec 2026 03:36:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5EE910ED27
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305759; x=1828841759;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=hUmPp2GU8GghSf8oGl/bW6GTKfoSPi4UyCBDQYY/5nM=;
 b=e5hArNFvGXtl0YyjBA1KhEXV5ir/kTedUKjqptHwRNjMFkQaClclBtzL
 lqVU+jVOy0CFP3bGyYBPE+HO2hlEBF5KOjrYH9XHwQa4r5139tqT140Px
 h09V+tP8qq37Zb06oLPNThoxie6KPY6JfFNA3BvrN76A2JH8fYpYMJXKK
 sLYC8wBl2uqQIqgUyeIBtHisUTXVzKcw3N15nc2ihpOc7Hg7D29RMMy1k
 OJmtS1sTigzmQG7A22wkTXpA/mbwUip6T/+Rcf6gPmSRIvlpB8Zn+AdrY
 lcOZ/EYbcUZ/0Dqkbd4eK+eFjLQ76V7nIezLjrH5TS1ot0LE8cjzVTmfb Q==;
X-CSE-ConnectionGUID: zXgL6Yz3QXarMgRjKfGvnA==
X-CSE-MsgGUID: ZEcbTgssQzy1I6n06cHoGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6296404"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6296404"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:59 -0800
X-CSE-ConnectionGUID: 9txSrjB/QcqFYTf0FXPXHg==
X-CSE-MsgGUID: 25bInSdNSsyl+3k1wh+dMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16760858"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:58 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:57 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.48) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mp00w4R6LYM9Lqw80ZrunLGWlLn8xvn5S3j82qTKFI0PTxuPW9maFWLdJaHoY8dNfrk61K22DMVklnzFC/vJzR9I8qiotywiAsVQgc8686q3xnaFycZEPMjA1982sH2jJt9avapBF/W0I+dJtg8qbJRxSU/4GZW2aM+92LtMsA76ECvFkLUSTiMK4NZTc5410VPH9qxhXOjoEQzimKYmE0ZYeeV0TxWObnIIKcklbdancli+wgCRLNwK4iY7f8kqThuCikqSGImUQD5hMn9CFIrhA8q/eanIzmo8ZobZieymXSu1VFQT3ErxomeeVhtDYl5ksMnD8KEpeudnjCDE+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hUmPp2GU8GghSf8oGl/bW6GTKfoSPi4UyCBDQYY/5nM=;
 b=Znq4r/eftlkzezd2YdpcSCGh0Wz2X2wtAMLlj+f9yUNIXFkH/EYo71tJiI03OlT/sQpHn5/P7S2FeCGcGgTCLkXRTcy+/Y6E1HQmWKJzgbvh9O7bigFXnSvrdYYtS6Gy/nY6YSCryx6G+Fv+VOtqwRgchnhJht+4SkVbXpdT1bf+IyHpJLOOOYnAoRIb0AlAd1BVYu1NSCzZk9tl7UAQvVpQe1X/bkuAsSxf6KHoM830CCYMg14nCyhv0+LYGs/vtCYyqfHE3L/mHGdkUTmDsuhn5tvAKsA3XnXeyBGm4bA+rGOfCorXYLG9FsxSYELtjH74srb13Eh6gunQDAFUWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:55 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:55 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 07/14] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Mon, 14 Dec 2026 22:35:40 -0500
Message-ID: <20261215033532.2970763-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0014.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::24) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a523386-1728-432b-815e-08df5a5c869f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261022115727099003|261021121427099003|261026140227099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info: EXenOYCLBIIT3dPWMRVqLVlN7aVL1Am6ipF31AAvS/jPXfRYdbavrY2qvO7UANFFUcDvlfGPZe33kVqC7cBE2eZ5q6U2s9g2TH/+FZhSBTaIbV/R9Y2fOwqa0IQ8xMu2zJ1+mTLdK3WRQWlqRq5+RmSUBIAu9O1pTmXUakqqLGKEhpnpGzo9AFgH0gd+RpnpopO/tjNIRhDfULiP8eqfKbRH6NP05ezAmbBQXvzDB4QalMjv5LsDIwqXt3SnPmJ+N9qixPE1MoNhXISygtXKyqhys2ZneC8dxY3mRPXRqxDrRuOd5sNb+Bn49sgEwLp3sX4vLgyxRg7vvsICrLN9X9MtDZSz6Fve3wfIApnaFbtkcZRd01PRGR9dEkbVlv11W9e7fUqI5SzlRlfK7oWe7CsdfTE2tEOW+0zJXMwrcyOe/fsWwis7iE4qt+0C/mUSN4pfMEHHe6seMrHy8XJVVIVsVr4sLqBJJEG3c82GSJdhcNz+BPl+eYu1kx1N86J/mXVstrwzvw95BqKBA6XA5ZPSspn7ex3YlUR66vCM5sLi2CdN+im7sSJ67VgMrGe/dq+vqSdBYEbrDxn+u9xjbglS6+Fe7em2AGktMcJHILNhXDrZ8fyav4N0c7oKtUaq8p/OWv7PV/bSDItSlq2J40xMLMVzzP+eugZyHy1qUnk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022115727099003)(261021121427099003)(261026140227099003)(261026121527099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?27dK7Tfj8Z7PxB3nQT3N9+vh09OymzaYBtueM2xxvdjZECg7dgKluYF6Iu/7?=
 =?us-ascii?Q?XnAwKnsfUWul0NPRu56rq8zzZEwfe0igUrhgX9JeKFYypech2RriW/CTzTH6?=
 =?us-ascii?Q?41ntzMMOlllxJlXVMatrIZXTR4rAu3LcyFKmrGlrHlYcKJm1bYr9MFKFWMN6?=
 =?us-ascii?Q?U3w2d+D3XIxiwMVx6gFWMuiCRNd/vjW4sSf261If5M78/GFvt9s/FnMul7lN?=
 =?us-ascii?Q?M2deoTEdOQRC3K284UY86qUMdGYssiQeXEqkw/nKVqW5In9fwlKudMdScqwz?=
 =?us-ascii?Q?Ki/0CDhO/qVj0U2e+jtSEA/c4AzGD+WNlx7g1/V6RCTh55BFpQ9xy2/r+mgp?=
 =?us-ascii?Q?y8uH9kefA6IXkuJvqYv06sogZWlhvSvIG3CjLvMZX9doGnGxQ0X8cUoY9NFo?=
 =?us-ascii?Q?sS4eTCg3wtqz7YKYG/+O3uRZc2VFhKykYM5pycfGjMMCZN/q3rE3QX7rtZjc?=
 =?us-ascii?Q?6l5FqFLcXeMAbB+Ggvl0yFqDSVOBI2gIYvbw+9b+22/vVLptFcw8V8yQ+dtd?=
 =?us-ascii?Q?P9PymIpt4oxcxEB4Hr3j3WSFs1ckX+Andglu1aBI1HFpfXhNhNEJFc57q5ya?=
 =?us-ascii?Q?MHgQft1g2IS14FODTT1NgWIGf+it+AyfnIn+FTef6FU0Ni8c4XWzQFBw3Rnz?=
 =?us-ascii?Q?q18PZHTTu3qzPDZRmxOGXEaF8z5xzWEn9783wrfIbvmzTAS/eQt8QeflBIZG?=
 =?us-ascii?Q?hrGF2334iAn+1B5L0+QaLD0HfUgFCWeC/g2k+4DXLzg+NzoRlK1r1XYZpjNp?=
 =?us-ascii?Q?nYMHB5EvFUlGQ1ZgoJ+JZpfv9r/BPqi5w0cawTofLgyU5bJjJ8DLCJJEWB6G?=
 =?us-ascii?Q?zbvgiJR3vqixB+Gi8xyvgucr++Kuk8WPRGzGsV8ZZfgtWcHI1sRAZ13NLcmt?=
 =?us-ascii?Q?/mtwrSoeVDWbJwxEGcEZw9e6yltu507kRjDxrsA0hGUY72fdsrIaDQ6u/+rK?=
 =?us-ascii?Q?6zO7E3uugqmfLcVd5bcIeUcDCVfLfSb7PLV89mvZGZU7h35yxKevL83TiCR4?=
 =?us-ascii?Q?J/5wiRe78qp2nQd2lGdE10UWl6hKkZEOFBJ16OuC4r9xzYRI7XombTUfH3Xl?=
 =?us-ascii?Q?Hc0mVEhjB45KlQuH/J4TBedSQv3wrqCkgjb5K1EiRo+enwarzflFu2P1Xdmn?=
 =?us-ascii?Q?IlVf+0ZbQKZDkvi9ol+TNAzb8WPpkcXQz5HH+q5Q0gll+5xUuFxlUZtyIUGt?=
 =?us-ascii?Q?QqZ7XKwz1Lk5DSE+jneCXDk6DKV9WjuHJLeDFvk8FiJi65agkQv+pftYS2ag?=
 =?us-ascii?Q?oZfIYIutUX6qdN08QY8Er9ap3xIQxLO74ff9G+Q0qd4whVIZPXeIHcYH05A8?=
 =?us-ascii?Q?EJrtIm7X7R1rr30NRueI/e0vdZLlah3cC/+PdKRecU+Dfbo4IFjX7E3d2Tb0?=
 =?us-ascii?Q?2KRaUw89ikRufg2fbBKuQ85yA3IGWwYwLP07Gb+fUzK1nGuYnOcutrlrE1Sq?=
 =?us-ascii?Q?TvgRaC4ixwOX6aHBvf6BbUFx/ssn/v2ALsZZG6X7ubMjuASFR9iXZjaPPFBl?=
 =?us-ascii?Q?D5aoQbym5oU4mTBd1TYmp10C8BdlRtHcUnS1STMaSsxOKWQLmiELzz0R+Ia/?=
 =?us-ascii?Q?+56nzla2YgO5EyGyj9gTmP8Ez4moVLrXgDxPq5eWOC6DH7ladMDwvKB/gK/s?=
 =?us-ascii?Q?jagBCTAlCRcI0GubUx6TqxC9hjbXbeQkZR44YWZ/FakHaVrQcJSPU/mFRiu0?=
 =?us-ascii?Q?lYcNiS4vrLDdo/fWHPf9QOumgqSD/GUXpjALsUfezXI0i+d5VQTyFQ3PB/H3?=
 =?us-ascii?Q?2cD+mnYT8A=3D=3D?=
X-Exchange-RoutingPolicyChecked: QzwJlGiABOyPL3NB9f/FrvjLOzn/dSznUso8sqicpIs1zJtVg7aCcBjiFy/ieP8Epd7ma5gqByh2CXDIM4MPgFCu31sv6qNcY+HiXEYaKB61b4atyRaT+LryjQ4xhW6UA3/1z6rHWder99BO1s8EdaAjwSBO/BGcm3keK2AsxhPmEuOWjfQNwWP3sY9EtntdVE7Key5frzdEZ7zhKmNm8rksuFeyWbeDV3bTsPhYwtgtLrLEXeckXJKBuBo/WtDmrcZ2FwY4iMIENw85Cy9mZoKNK1cfDtNGhmgszuLX+dOOXQuPpc03V4k/m16Z25Y/JeY6DKwyt6qN1HFhppQGyA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a523386-1728-432b-815e-08df5a5c869f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:55.4075 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EiC32kZOFz45ESLMdmATUUKbPblO98Ln9qDzZlEIFzbOR3jfYYC7Sa4xoycJ0yHxpOsw1y8ebGms0IRyEgVUNw==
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
index 487099ce27e7..8ddc69c5d818 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -507,8 +507,6 @@ struct xe_device {
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
 		u32 retry_count;
-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
-		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
 		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 6c0304419071..3519ac33103e 100644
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
index 36f343aa384a..d7e44061c0f5 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 
-struct device;
 struct xe_device;
 
 /**
@@ -41,8 +40,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

