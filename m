Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61266606A336
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIcJnyAB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26CAF112F8D;
	Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CED84112F9D
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942332; x=1828478332;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=00CwT4N8gRDGj83jtT1+lRGIjMa9MetMr+p6DXbwbL8=;
 b=gIcJnyABo/RCvSoGFG0zDrKDHAfCuMbjdWXvMO/nS6pX0b7zclZStr0n
 mhyWdJS0DAfJoOLom96wRz59v7OE3DASGfl9KPeUb98w+YA8hoy0TPhwY
 ZuHtzaopFTjQWhgBPXHOy97z+P3er5EwTuQiP24IzqIg4s8WSMwta6MVO
 1wBOgheE3rB3Kg1drCMtEqGpwZ5dFYTDXGIg3Q09sEYd0u0uNqT8Qa0bv
 Y1+trwLSjCE8WWgtNBD6jW+tCxfnCtxxskWti+KjWK8f/4r886n1gfdyP
 dWAoXLSJXUTu7N5G+2tb8v7FCLB1OeYL/fBYmge8Mo9mYw7QtazJv56ij g==;
X-CSE-ConnectionGUID: 0YOygz9oSjKmLf2efsIbvg==
X-CSE-MsgGUID: GpKG+1zyQ16LjfRcru9OVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5873628"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5873628"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:48 -0800
X-CSE-ConnectionGUID: L/SRxj3dSXuwus1hvmgNFg==
X-CSE-MsgGUID: Jm3i38pFTeKtJfcWS3YLpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15615896"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:38:47 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.48) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfrnTBrfP7LR72DkJh0jAZcG5Yln2y8BVurnCxAmIyPPxbYNzwEYMnsHKoOYo/eLaw5nHz0jHf9hPR58pwfBvZGWpp5kyYx5seh8up3Ojp9vBwTFi311Ihgn59espFZ9wSzxxqMCJZoI/C2oVnJ44scZ60T18wLf+hA0VzRg2Nseu9kfF3Ejv80gqEf1UvSm7urr6w+s4oiQz+G8OndqYn0KwZCZvAgtgN2qRZQJAU7MEyv75yhkBeaZw1U3KuRbmpaCP61xmx5XEudRrLzFwsjiOI7oUb6yFD33qE51g24APslWcEEeRS8pUe6wUfpNP+4ejX6rB1Q1zL6A/gXKcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00CwT4N8gRDGj83jtT1+lRGIjMa9MetMr+p6DXbwbL8=;
 b=Nj03TU8DqoI3oI0tcpyK6ZlKW3g19Yc2P6puumvR6dBePgDlENdr3NlYsR+uZy5jztqGwUZ9K2crRPHATltR/qzjza9wTDf4rtEea/MqaiKlP89q4leFTqZsssl08Ehq0vPQ4tQAibJXLJcvtQtirtV0FSJ3ngxGWcll+kDjW1t2Yj0bBBMthu+chLIwbjsDFRdFxtUPBHA39A+nZvYFytx+14HBdfplOBXvbb+B5mw7PraWTC6ahiQSV59rAy6h4UKZGuuV1XHhRA7kTIUpjjE18B1pUiUs7cSeRpvlHWA3bzDeonjZzodi+2RE53TA7GwS243mbv6VPMrGjbSupw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:38:45 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:38:44 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 00/13] drm/xe: Read the PMT telemetry samples as defined
 per GUID
Date: Thu, 10 Dec 2026 17:37:34 -0500
Message-ID: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0021.namprd07.prod.outlook.com
 (2603:10b6:a03:505::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: ecb0053b-c37b-4a82-07ac-08df570e590f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: IjkNmT29vMvtD/xm1U4V8/xR1ygiFmz/z8Lxfoqeh9TbqPq3r93gHiGCZ/lAwqo3XnxoqZWuYr2dS/NlRM+/kdaMqGG2wRZL+vMGcOzkde2nTSYbYjgKwub0AzS4J69dCAE5Tc92uq6HwuNt7OLrF/OL74kMj5WPRZjaimpuQpi53srFSQ4RzCTx2NNj1CLYYUyckyAOiRd4PkodeRRpP6DJM1ojdNdOGm7RDJGnOaUYj74PD/iT4kVdelZqgsPgcJadMG5Fe6OVAbrJ7W5aUdlFglKYQRxKckrb4h6v9+h4FTnhXEpJM3PSUzSSjsgwYtBwlx1XjpaN/2bfrigURN9lfM+v3j9puuDzQmN60UkMEY1NK/2dZcY/OphyOQgBIVg521bZGxzs9/84+4pNmfmctgkmMK5H4F+cbJ9BhG7ywOqn4RZ+Qj75KdKThqt1IwbRsRTgbYwVxpJP5ADLST92PgM4BZ9sNI2gPE597MTPd5SoJwzV5YaH7Rr1gvlHm2OsKw04MrFEpRhcTMTnkXsSppAri8iezudG0LsAfPVXcLkGpxO1JxQv/LAlAg/VDjjrL7LvwR1n0+DwLoHOJ0yYm90jPwyJNvDsu2fjbeBuP5SrXvYp6Je1NmUvjw8IB+9cFHOxsAEqMxdFBk1u6xc1rfVrbEbaOFZoVBr4Bak=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jmu3NduYw3pytq8nEDlcxs1C24V+mlBI6pwxXRL2b82J4H0bRxdCNHmCo1a/?=
 =?us-ascii?Q?jC7oWKcJ4NKCWkdpjS25YSOAWCqR/unfjV0gBIR5vKoM6xkRSODy4eDJMLTA?=
 =?us-ascii?Q?JgsYg/06VpyIqAer5WpQ1ncNZpjXQOVK1rs5We80ERNOS2HltqvPH0/0PgbH?=
 =?us-ascii?Q?RJPqEKHUcSLBK9bYZD53bcqxsJeoQ3hGLg+wuOerzNNat+u/fbB9HyMPuYx3?=
 =?us-ascii?Q?wL7rSoKK2pHdn5q8p+O5wA/tw/37/aJikqwGZyJu07W4+fgjZaU2Ewg6IvCG?=
 =?us-ascii?Q?KV6EzweeElNIZwpn9KDjgEZEZITPZAaiNtiGGbfwAu4+mSZMLR4SW4c3L7CE?=
 =?us-ascii?Q?qzG2tFHc79Xph1ew3EuhlYyZL9/GOu2s1SxRwTnVaK/V1Hz3FPf/ikvTPDWY?=
 =?us-ascii?Q?56N7MWDZ76ICLN3VNYYr/iFmw5QBDsACb36wZ9bDVEB5Jl9S05iiqcdTyyKm?=
 =?us-ascii?Q?pQdB5BGHr4TRXjjqfJHOtM01qK4uVzYBuvUAqd++OglReFqDgDAuYFZ8RSnw?=
 =?us-ascii?Q?Pxq9Itb8yHn/UWOQgoBRk4uE0lfB5EdL3plRM4CQWZ93u1VHalE17Je+yd3L?=
 =?us-ascii?Q?sT1o6QyEqUZpnC4FS8uBdzUpjuTCLu1/UGlqwxpz8mN9BxsWPcSXHvOxYIa5?=
 =?us-ascii?Q?/kroc2TXpbAsdD1Xbd5rLr1Mg8wtS9mveKUsuIG1MBa4KrPhPlY+G+6CICrV?=
 =?us-ascii?Q?kQaaJvNN3TTru/zkX3bdmndDF6w8Ahm0kyc6aywRz2IzZ62C5hzdBHe0UOJK?=
 =?us-ascii?Q?UkuMr5Lfp3vT+X4JrsfBx0YdabZjhN/qaESOM1dfUXv6eEIpXo549PTgq9rJ?=
 =?us-ascii?Q?igia1OHDZ5DHsRpRgzwoYgOo4KQYEEWXivNIUeWyi+0VXumO0mT9IvIbVICd?=
 =?us-ascii?Q?5CMNrZ8CQVCuyDvAD92np6WzNpdNWwBAaD3G8y2xoDnZBVfCxpeoZYLqEnCL?=
 =?us-ascii?Q?A4g4VWXDU2oyHKXvhjQpJ4zKtWNqDKsvzJBO2o8AoN00ZAlC3BXzku1HQkl7?=
 =?us-ascii?Q?2It7EYhC2Z3jQk1vPBUQg1+N63mv86YOVV0xeahIJEP2R4VZTzFw2o+J/roU?=
 =?us-ascii?Q?WiZmKn7j54qo2VFtOlRSSlnHnlNzcvxT9+fverTWerG14K5OyBd2L+SaVISE?=
 =?us-ascii?Q?JCe7eGC3dQcaRIMH5g/Ko0otVb6Zq80c+TMDxehbABP02w7yMMS4HGoqyolO?=
 =?us-ascii?Q?vzyeycatd/V5pTjn1suzHxJPtUHO43RlpIUXGk/Fbxu1yyYGcv4gJbvLW65K?=
 =?us-ascii?Q?3wDELWXwdb945gTHz1zJxEdPuv4pifnweTBvQ6Wghtfu/Dozb/qT/5/N44b9?=
 =?us-ascii?Q?B5GjATjmaxf64Hl3vBP9Y46W1/KdI5GsdgGRXcWwcQf7THqA+97Wfp+htrCl?=
 =?us-ascii?Q?1dftwC/JwmXcDY3eujpyWnwakxIewN5CEHVQyS5I7DqrN9NXsHSiagRiVoO6?=
 =?us-ascii?Q?9Y0GMlOHXqfAlf/ZDdZNHES339qMgsnkNl8xtmrC3C8lm+d3rrgQel44SQLS?=
 =?us-ascii?Q?ThIaEVotsU8d9wpZdadLhIsxRXBAP7oWeGOZJmAEAtXc6g5AM0KQyy5RWDMQ?=
 =?us-ascii?Q?S9m0n7bLKuL5LXuF0k/ybdTPtOohv2xd1M9MPQPrvDPLLrdzBgu6xIfQVoxM?=
 =?us-ascii?Q?pc/c9tFBdEgqe5c4jHmCVgie9cnMxyd4S7uEuH8IvKoUByZMktm4bFLQMIDE?=
 =?us-ascii?Q?/D0rGHN0SyKg68feiRn/tQurAMA6cYcu+tDTels8i3J90w8VjZtbSxOhqhMa?=
 =?us-ascii?Q?aGBc4D/nhA=3D=3D?=
X-Exchange-RoutingPolicyChecked: bbfW4SP9OQT3N6ggYboEInfQa/IcF5UUzVS/kDq4ou/exSZxLSOW2slfIva1f/W9Lasg7qqzyzCV9rsT1tptkzeNtSQiNV4nCAYrg+IWfDod/B72tt2v5DlYMx4J93+7MlpfbGsWE//+GkR1P7RdRdWOUGyLG3ClvgpUkLyMFxlPgiSfQ2bgPBdngNdVVZYsshMdtax377un55YzyDyDRSSVi70BEhEcFl4zcOwJf0m216edEGhbnLamSyBgZBIDZesNDMEcRlhU6t8wZ24ZiDksZslZqaTfeihwl579/krPsNGmAYu6cP2/iFEw1AhInoMVgQk1avf5ZNgBK4odYQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ecb0053b-c37b-4a82-07ac-08df570e590f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:38:44.7123 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: POk/q0jpl4V4RYziWpnxeBznXGjJ+VG22aYN0S1Crt/iNHb8BfGavsM036IMdGTX0XXx3/edzkxDJxCfse0GuQ==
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMT telemetry users in xe read their samples at fixed offsets, after
getting the GUID of the PUNIT region by hand. The offsets are hard to get
from the PMT definitions, and the definition of a sample depends on the
GUID of the telemetry, which xe does not look at.

Patches 1-6 add xe_pmt_read() and move the users to it. Patches 7-11 add
the samples per PUNIT GUID and xe_pmt_read_sample(), with no functional
change. Patches 12-13 then read each sample as defined for its GUID, with
the behavior change in each commit message.

v3 (Rodrigo+LLM):
 - Read the samples with the GUID already found, and remove xe_pmt_read()
   (Sashiko).
 - Fixes tags, if/else for the record enums, drop unused includes
   (Sashiko, Karthik).
 - Drop the CRI residency patch until the CRI PMT definitions are public
   (Karthik).

v2 (Rodrigo+LLM):
 - Per-platform record enums, and wait for the firmware (Mike).
 - Doc and checks in the sample tables, debug logs for missing samples
   (Karthik).
 - Say that the offsets come from the aggregator XML (Karthik).
 - Drop the pcode version patch, to keep matching GfxFwInfo (Karthik).

Tested on BMG (GUID 0x1e2f8200). Not tested on CRI.

Thanks,
Rodrigo.

Rodrigo Vivi (13):
  drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
  drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
  drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
  drm/xe/pcode: Use xe_pmt_read() for the pcode version
  drm/xe/debugfs: Use xe_pmt_read() for the residencies
  drm/xe/vsec: Remove xe_vsec_get_guid()
  drm/xe/vsec: Add the PMT telemetry samples per GUID
  drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
  drm/xe/pcode: Read the pcode version as a PMT sample
  drm/xe/debugfs: Read the residencies as PMT samples
  drm/xe/vsec: Remove xe_pmt_read()
  drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has
    none
  drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry
    has it

 drivers/gpu/drm/xe/regs/xe_pmt.h     |  25 --
 drivers/gpu/drm/xe/xe_debugfs.c      |  42 ++--
 drivers/gpu/drm/xe/xe_device_types.h |   2 -
 drivers/gpu/drm/xe/xe_hwmon.c        |  53 ++---
 drivers/gpu/drm/xe/xe_pcode.c        |  17 +-
 drivers/gpu/drm/xe/xe_vsec.c         | 328 ++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_vsec.h         |  74 +++++-
 7 files changed, 393 insertions(+), 148 deletions(-)


base-commit: f360b5218783450630793ca7a462fdcff2dfd2e5
-- 
2.56.0

