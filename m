Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD552606A324
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iXwIH40S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A704110FA55;
	Mon, 14 Dec 2026 20:30:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BE9410FA55
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280243; x=1828816243;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=5mUyHEjIIbBVOzQnqtGHs+R2y7dJY9JUxQvTElhZBX4=;
 b=iXwIH40SfVDaUSpoIaTdzwB8dNSuQqtrqpvw1P2ePaqtcPJIiQ/Lxgky
 MCjCPT61VSbwbgcFOado6vf2a1Bmu+jNs3F1BGGPvIvD70N9AraEoh/Uo
 cEPjlkeENXpdYFhhGeEVaDbpc9PDRDrFnF3/7Kv0O5e4eaqKZx2OCyaw8
 pnQlJYg6HsPNWGUeFVkM192Q555d3q7CiT2CXiK2WqbQzl4rREXB/5yUz
 AE1KehAyV3z5tgXQe/uZ5Co131e7bOrAtPnCL/B0sT2iTrJ6hGqcDl32z
 GX1o4a+4JvQlJkU2x8O9g6+S9ktYLi8AME3IYUaD9iWHDsnN+nI1wI/Qk w==;
X-CSE-ConnectionGUID: 9sndXDeyQJasMIOFU3tSgQ==
X-CSE-MsgGUID: SSlVr1kXQ7KDq3QW3FvdCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351388"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351388"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:43 -0800
X-CSE-ConnectionGUID: bk2JPB4YRy+0MNFVF+eBPQ==
X-CSE-MsgGUID: ZrHXJRmoQYq7smBd980Qug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479021"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:43 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:41 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:41 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.42)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5FDQXxzOJF+l2aJonx2E9u0iBD2fpDSUEKaOvovjiuWD76entnMzactR1wcSuq7w4h5VfYxtFfpWpdj2hl+ahYcBSV1wgxyrUQFYto5ySdV+NTbZA+4lCO78u9/k+yiCIKLLCI3Ss2V2jHGsBpvxXwmyuc6stDjpZ24mRfaTS4CLK07ZNfnLy6HrzS+C3zAM1B37m5lA+V0ilevAmh1Hv3BwAm3WVB5io3Oqn3ZvCLwkk/JIsNvJNNXZV9MWQ6o5n3mv1uy1DB6qQX1H/rFAAKeOHQAjlfugNervsUwFyHKKvgzbSwRCJ+wmHl8IIa+4O1tllLynT9abW6rc356Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5mUyHEjIIbBVOzQnqtGHs+R2y7dJY9JUxQvTElhZBX4=;
 b=YKvu/GGCPHoWjpN9H+auni7VR1uYOU7Ek5CMUzjZYiRCn5Bp2i18zAHjKD4YP+YPlVcU3uQE7Iqz1tlgpVxH4VTkaRlxbJhFttMKoZUT6iedCJKsYSfWJel/QI35ycX6IOxkuQNLEtdXJdxkSBeiQi8M11rRt0FHTEwq7Bs3SXS8Z4Yb7aEmp72ODEQkTvq9U8uKoDT5xzgS6zAENenJNcqbdtfx+nK9yln7SFnIRYcfxaAeQk8bCMm/D+u/CknTkm+s8Au93K4G+vVPv+7cQL5Pcc3Zhh0TSu8PwEtGLASvsP/9sCz719TGyHPl3miToVe2o+h6qeq6zX3qZ6o0Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CH3PR11MB015790.namprd11.prod.outlook.com (2603:10b6:610:349::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 20:30:33 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:33 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 00/13] drm/xe: Read the PMT telemetry samples as defined
 per GUID
Date: Mon, 14 Dec 2026 15:28:06 -0500
Message-ID: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0166.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CH3PR11MB015790:EE_
X-MS-Office365-Filtering-Correlation-Id: 6495271a-904c-4b71-2c68-08df5a211a24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|18002099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: o2HcBe7cXhJk3+zaVvPLgXuPmCLrxXjWA1ZltVuLyunaTFALScKJHqoGxqX5ReZENdjyTTh4ThVgt+Zhye8rXAuia1FusRTjvmqsaLVADI7D++XP107d2hBM/WAO9pUp2ZuKpKc+MA4ZKYDGR7U8ESbU6HsT34sjV5GtxErzz3xfSXFy7xD+B9O+fHA3eHmvv0O+wZhqjR/CMY8FfDIqmemnnOUnYfKgBodnNTNhfggiHxv6wf6CfW60laeJLDAZ1rmxH/G7OAQVHIH7qbSATbIgt37IyxSpUdmThamOE5tI5eY6lqINo2hldcrx6tj6n0rhJQPPWcYZTjQY6jEVpJ+7vD99stebYQtjtrecndDdYb0gWLGTbajZrtFmvkaVyIkfjsNLwyMr5YYUcwylEOVp0r/SrunMjC5U/CcdBww2tpOwO3IVvWjyjE2R+6c4wcSKX8hYbIBL2m1ZhOmK53X42wCRPkBpmQcLtPeirJz2XMCCpPSi5MU3Kxlg26uwzJeyxGl7fUXvMFppNFeF1u5yUKeCNhzdGpR9747w5FAlHOX1WzymtnDEtAZ1o5Qm3/CfkQdHnCV/0nOxwavBgfBddqbuqlvmsU8Vycg/9/ydn4UIMN4XFDsbqMN7DPCPS8K1Jdp9wxzalth98htKPrLI/SfDMj0pBe94SaZ06K4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wDdNDt89XY772tTaZv7BvkKbXVqt+7CS8ExbqKW7FTfXu6xfjKxzNx/WTdF/?=
 =?us-ascii?Q?+qxm3URt0gXhH4KLdWR1CyGW4zqPECI1YnFFKGjHYYin8UpfXCdcG/KMUWfu?=
 =?us-ascii?Q?6Fdt7xeEL4YH52IebQ2EqRyJzqSTx3abLT6oYHiXLumE0yckcVfeishvP6Em?=
 =?us-ascii?Q?2kwzWyES0ovxa9KzvElTSoRl6AyxiPdpWASP3lRUkf09fqvWjiNTKddAQW3G?=
 =?us-ascii?Q?Qt12EuSVCHrzYt1JpACcAbTdDEyxI69R+OR5XjF23RTORUwCCM8uXNIv4hEF?=
 =?us-ascii?Q?uayQy7WxXpRSkQYna+Fhn3RIgVUj87h9fMZpjE3VVewYQL1+SqMnbM7s20gJ?=
 =?us-ascii?Q?bmNQvsrUe9hQWRXfvnOBiOFXV9PIuTqNz0acGDvm/FbFb5TejaIDB0j03n5O?=
 =?us-ascii?Q?Nndvqpf0NxeEEi/Rg37YnzXVeC1XI463vsrHl+bYY5oWY3hYRnmCw3hzdmao?=
 =?us-ascii?Q?RE7ieWm0gxDVjHLqFtB29IeepYdo/+zfZRGamRY2sJgLfyHxuBmqhCZqQz5z?=
 =?us-ascii?Q?eFBYtXx3xwUEsm5uXvc/qKEOvLmvJn+f3536OZh4c4wYpqLav2EnibPfZPi0?=
 =?us-ascii?Q?87PapUCOpIlbtVgy2pkUT9zRYRD3hCjY02f5OpQ+uhQBcvR8efB/JAlv+Qbc?=
 =?us-ascii?Q?L5D/nNeD4R4cjeingWDn/JfqQovfwb+i5tT1eiYWCN71xGQwxOZu+oZOC5Fb?=
 =?us-ascii?Q?YpcLrzgitS9lq9piMig/U73c8Www7tw6uuYF1chNuJWUtqY08de9QAj1Aoym?=
 =?us-ascii?Q?GGbwZEYFeoHhb1N8cta2q+9fppwvSKPoBsQmgLAMz6Ypba0/LpVXAyw/7L/G?=
 =?us-ascii?Q?uKEjx5WjZzS3rn5SyRO/oA8iG4JPSbWYGtLZmqBoj+sMFcV+W06bnNO26Rlc?=
 =?us-ascii?Q?UMjveqaHB7bX0ELfGS1KSkH6vY0XFfUNmVWB2rvdUjH8g7aeOEQbA/PF1P/j?=
 =?us-ascii?Q?28ygtnYYZqtCDb8IQ/Fn8fIFE+9ww1q0mL9D2riCQE/W6zygw9KCZ6pWyksd?=
 =?us-ascii?Q?pW43Dhlo4SLlCKS/NPkZ6hCsyUxONmA0JQiEr7ZaGFeWrbNOgDGEwb7CtIIa?=
 =?us-ascii?Q?TRw+JG0tjrh6lpDT4xV4pVfOSh3pqmnkg27+J6SStdsHSK0jSDM6fydVNY6g?=
 =?us-ascii?Q?X0TtmX37kdaJ6kyynPAE8B0KIrfDxbkebIFAWLSXrtWL9jgni7U/c1a38OwI?=
 =?us-ascii?Q?7foYQLwnxK+I0aOjdg+xPVOEHnhcAnNIljzUXFl2tqNkiW2JKm8AeV9wvoqy?=
 =?us-ascii?Q?vtzTCikKJkGwPODgGz9jjCyiqVOICvyMa1Oqg6f2g8iGG9/2pa02wuh1KAE0?=
 =?us-ascii?Q?9qV9gm0fW/UiVyLpzVENAH0RdZ4j6n6WwRsvslm1hUnXGq6+5JpgqC4CANMF?=
 =?us-ascii?Q?xNcCYsXx6rELcleaXuyBY4NS8Ey4GbaF7K+8j7/+gGgDE/8lnKi0HFqUVvnx?=
 =?us-ascii?Q?8zR0K+dzvRRjGtu/Oe8ngsXWQknnzcaRtMzRQTy6HQJ5nccuRDMCfO5HSl34?=
 =?us-ascii?Q?9FrJpgHvFEFAAJm1mUcvWFGxER5H15CdAFR+OuWYYQF2cOZpXuR4LhP0WCV1?=
 =?us-ascii?Q?Pwk+F24PBFZ8vFcYxZMF/TeIzW/pz+uoDdqeNhRnfC98so4q3mFgnlQ9GxX8?=
 =?us-ascii?Q?xWx6mgx5VS2je0KbdBhdSFvPrB8xMGg/MR0XTD2N47BXBdGoH1zKY2xBYFJr?=
 =?us-ascii?Q?pvsLEQ0QFbs7G20Yr6fXBHPVVlQIqAGl8vsYQKWwbV3LuO+kuUZk9VvaFIOZ?=
 =?us-ascii?Q?zqFuYTj/HQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: eMTsrHSRwTDKg/RWLhdTXHfs2Yx6ZNn8kNezyOCFTkBaLi/EM7kgheoenUB3maJ2nA2fNj3zzTMUB6Z2B+mDg9HtGOs9lqGF5vfxLu0+NrlbdJYIwhAB7lnDiI1buP/Ieo7ZNyV5flXfHF4e43kAwt4AcURcZqqY4/8OjmtMb2vLsM378kavzjWcJnSsMfEfMugTrHjv4jsT/HaXcZe52V5U6Hv0yAkoTuH/bMBitU+gaiyg6TMlK8F/YX+dwzi45sS5q62pf/YJcCk0s0dmaAZUQg5PsiG5NIR7MGwKjDh/KLi+9y+gOz/jy0RgSipVSVSV3PuuAQAtzDNJgtbqyQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6495271a-904c-4b71-2c68-08df5a211a24
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:33.1832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Lt13hzWl6UqbESzmI7/6ou07M/dA2ADFlq1+0lld/SKKoMqvivbF/GbAKBle7Y7ODNcEgUobu+i/oFV1wsFmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB015790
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v4 (Rodrigo+LLM):
 - Make xe_pmt_telem_read() static (Sashiko).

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
 drivers/gpu/drm/xe/xe_vsec.c         | 332 ++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_vsec.h         |  76 +++++-
 7 files changed, 395 insertions(+), 152 deletions(-)


base-commit: f360b5218783450630793ca7a462fdcff2dfd2e5
-- 
2.56.0

