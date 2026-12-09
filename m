Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07458606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YjOfyec3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD23510ECC1;
	Wed,  9 Dec 2026 22:43:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B674310E217
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856198; x=1828392198;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=OYQUhb7j92HCCUV2t9e40Auo11TdGeXE72b2TkdI1cM=;
 b=YjOfyec3QYRPKy6DPUn8usakotyPI/vyTyK6YEvLuv8bnKPSeYQ1ylDl
 xlG6IEE9XSjBhw/5en5O4h2RrnemHLdOLBh9ZOb0gSMdIJxN2l3BVzszY
 1E8NbMQBYIjxEM6sm+UHjL5llFwjQR3I0QOIB3FhSEXz9/SlxXUlRdI6q
 iQg6biOsIePcAJv1qiAPGjH+PMVIGJ8i5EkZEv4YEOdVLPG0sBFUo0L4m
 bcvRFmiz+DVPkE9tgT3dLvcHXbqN4LX7Oe1JqVpGkgKxsxT5ValWD0iNc
 AlPjvOTeS6PEsPIBxTwqZ9QplTnvrTtNHE8ndcx/RTU5lErzWswYICJo1 A==;
X-CSE-ConnectionGUID: YGefcCl7RXqg/ayUAloY8w==
X-CSE-MsgGUID: jw+IG8T0RPij3c7n1Nkblw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5746895"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746895"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:17 -0800
X-CSE-ConnectionGUID: kpFJalLSRsC1M+8GZD7llA==
X-CSE-MsgGUID: 3W5irFUaTAie+xsnSees8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15939265"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:17 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:17 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:16 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.19)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y5NVOmKAN5nNtT2K9hBXDsytkUuBm5L7ne7DQe9ynoR+uNBesof/mVaVYprt7kH1m6ERSTwH+WC6VwWEQe9mgb9npQKUBpIMoPLBFogB5OnguC24dPIQn3K2ZtGj7limPs4dYEFxux7lT6wsgcrfZUkw3PJCrZOSouFQs88YO40Lx/7u0Piu0HOqmCJlsQUaV2GrPpSlaeeSRMSrBH6Ir7DN3p3RZKa78DNJ2ZWynxX6kEjk3e1iW6TKItG0KBhWXU5GV0iYKwQBtllnUAJh1j2dBporhC+0nSnZrh9Qu+qLvPgy+WbKIJu4wr30NjEMvoeemtXbdNiSD5iT/SYHPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OYQUhb7j92HCCUV2t9e40Auo11TdGeXE72b2TkdI1cM=;
 b=IYqwTXVx7KFDdNdFGJy7HAbxOzIfeXRntSjGMxoAOgtiBmt+RUbZ/sBBQMQVOmUpI3md4AIk09kXOmxWFABG7I0c/DbjPBGIkT8HrwtFJnqpdxX1E7IxtCgp7nTyF0weCP7d5T5vOcxHBdakoV4HG6KXiv5yGGIOT1Dnk4FphpDkmON6+oBstn7FXPMdHYb3VPawIhbONYqH33flDp/nmb7N1Fg0MsptZaUHmlAUOifY8DzR8+hSA7nrcHsVOye/4ryKAxAmKztlr92DPzE/KW6Jgbcuho9KfBO6GCAD1jB/R8Rg32ev6eqKduPLOiy3MwqnyWZBZvJBYnvQOUApSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:12 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:12 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 07/14] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Wed,  9 Dec 2026 17:42:55 -0500
Message-ID: <20261209224247.164784-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0042.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::18) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: 8669a730-4f57-468b-6d43-08df5645cd9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261022115727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: C10hw1TRQ/RG5m9a1JMmT45dl79eQOrby65w7Ol3kLpTl5XelSHbrBsK49uR2PCaKhBzOEZ+eydgspX0bLoH6byy3qlQRsrncYXHWQfQAierPKyjpxeVLyRlpmx9PNDeIR4qcMo4ViZpINpGebowTa4PqxXOXnAVkWGAWTd1uuVxQRj3NT5ADrPlrAKOeSqVRQAY6IWj64koc0YY5INwksrDIGEQad6p91X24zyBprskrnmfUeScXRRulNafd2+OamFeVut6mIpXUuQgxROk6EPcPcvAqq1eqca4HY+W4KBGZxyOuGu11Wn/JpJN9xRnH4f9slABohnQQIzXRc/eBhlCHXk2y2l+NptrLKOXbggY0CfZPvpA1BOeZID2N8pFV95sYVN4L5nK92U80JWMxMjzCM17JZ0r5d4A4rdf55X9cv+s033j6uMnTQmtM+xOR/Wh4YnFoW+iK5iusolYE3msGUyaDwXF9P/9wEUnFEwHmaDXhDrUyu0HZmlcDj2DUaB++ZnlYqvn41tGh4hX8wH7vxTIiSZmt038+Xd+yTKHbLdPjD3OwtXr6rM6tcp4ADd22cGz8CixBRHXhG5wgk6nSHfItDRjZd605VKNrMws4b+2HHSoE1Caa9eznp6o
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261022115727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?r9Xew1T4q45pSdii4/uuUR213jMQsGTSP+tnxCZPdUWUs4ySgOnR3NIGfizj?=
 =?us-ascii?Q?GAe/ZBNZKybhGxPyITyru9NyzlpqhF5m0Y13H/s+7HfHiULnuSZWvhEBwzM5?=
 =?us-ascii?Q?Adj2i9pf/D1KpqI3pRy2Oe/5YuEgEWsfpGDBVQ60llMbJ/Gpio/VZ5EF8/sC?=
 =?us-ascii?Q?oE//ZtJIVwHDHOnbKhm1EKdKLsVD/XJMYL4FGFWuErQTeuUGEsfL8AUseFns?=
 =?us-ascii?Q?ER0YjX/4lcCzURcPNm1cGkQoSwOU4Xu3Zzdb8CI3MIkI4kSY3/T+h2TNGb05?=
 =?us-ascii?Q?RhJxYQ0lZKkenbPQaaQDiqB7YEROZq9RPNVAUtJahvpDsndIyA8gtFCzVvTQ?=
 =?us-ascii?Q?3BJlsoe9Gk1LlxLyW3XW9VwwT0Nr/iHwKA+6fNtFX2uDrwSGfUJIpQVBd5mg?=
 =?us-ascii?Q?MPQw16Z1WBOwjUeAvrQD+rU9U0TEC2SRHm09A1bS0rb3wdwn6x9WVE0SQFXs?=
 =?us-ascii?Q?UMkLfOS+Qhow/OT6dUjwKjDSeIFYQgIALs8bPJRx8CRAD6dc86yoNkd3KwVJ?=
 =?us-ascii?Q?CVtHGOZyEmUc4ZRNpMgy5mvBzHJmAFDziSx7iYIWuBJhQ/3plLXwbYNZbZeH?=
 =?us-ascii?Q?dKa6jTCLovSt565Z3x/AKwe2a+obXTyjAqWg6Kk16vF80+SeA5146ehyhVmN?=
 =?us-ascii?Q?uc1rtrlS2B23hnhEeuuNtqzUhQZNNBH4bstHuZ28iXu9eyMJJhNZeOutC1Kl?=
 =?us-ascii?Q?wx/Db60tJIay5MLMkzBt1enJfXJEgvBrTvJJJrkN7cHIvkIidnXxW6bt7Rmv?=
 =?us-ascii?Q?J0bPWgV1hcIB0x+JPKjwxKzaFreXHtss/r66uiGDZJalEutdM3CssatOiXzU?=
 =?us-ascii?Q?9yUHQFJWtzNErej8R/WJfgg48ZrBmVZZLt3b42/WXINc09FoofxDMoEIxFEP?=
 =?us-ascii?Q?En20FM89GJ8e7LeR26ize+I5Ztw2+kLHoQJ398l/IpkYHJUBtVXwDJuoe2kX?=
 =?us-ascii?Q?FULh4DI1Dj9qwXjAXbAwVbXNApABRXtY7QbIimpPP4S4AH6O3HTrj9x+VwpY?=
 =?us-ascii?Q?M6SE9h7dX0fC7IUbiYt4hhXFzXhHXRZ08BPoil4KRbHRgcnbIC7j5xv/1TOV?=
 =?us-ascii?Q?k+R0aKAKA7wxSyLWxqICnp4YwzI1HgZ8LRaIIl5/PydaJUkCQKpa1nipzQbD?=
 =?us-ascii?Q?JXmkqhHQRlqRK+RMr473aV3LA0EwFJCXbwOAKfYIy43FC03Ednfq5nawTo8S?=
 =?us-ascii?Q?wX4Us3fwwLfhYwZ1EGG3zwRdMaOsXiKUxYNFngvWZuHhaBXql/99R0+As5AU?=
 =?us-ascii?Q?5nUQIPJRgSATvEcq08DDBtbuTQPr9hYCuQmZgW7uRARRAJcCcQJn3DtEl9tu?=
 =?us-ascii?Q?SlSqjgIxjCrgtKUVCoXXALzzqLZ2b6fpB57PAt2yepgLSBcqvEMjYGV/D260?=
 =?us-ascii?Q?wqX/1Il8VdhIyULJAz825Bj0NsRlO1lRZCjeScbmwsM8+KFXvM1CynN88AfH?=
 =?us-ascii?Q?rKp8NOLy2mtB3ifP+KaHZT5BMpG2TrM/SHY3PE7gVDMNKB/3kDpSg4bNh22n?=
 =?us-ascii?Q?ylm/26a4VEF/M1GDEEx6RMIp8g63Y+wlXkysHXWBui2157LFRt9xNpFFW8GW?=
 =?us-ascii?Q?Y+VJyTU1AP/eqHEXRri9gl7fTGJCe4qid5+2WTMHvJmMhuwpmYQml1Cj0f2s?=
 =?us-ascii?Q?Pcy60K8zfXOAOMd2/MV0tkTjziJvBoAQg9zJU4M4KsF9ZdozYRzMOyQbXitU?=
 =?us-ascii?Q?5bSJsA0KzOo8n8U89tydK52mxcuTgFbVbUatfbIUu0oVDJxxun03OLsspIF1?=
 =?us-ascii?Q?V9hN6FzKHA=3D=3D?=
X-Exchange-RoutingPolicyChecked: SqSKarfRMKqUNWsiDQlb84UH/jTiOcpaChhvrlooW6IX0BgtqMf8UmTvDZEZgX3jWW/+q0P8srmughOTX4wwDTuAZPGJEsJt0Xb+GBBjgaTVMTu+GGhIKS3FTJ2F9ATs2u76990rI1frIFAjJTMPIIm2gZPcqqWAPDKshkTx1ALfBHLKqyJLkc51zMELExOYtcplYR6hXaEBbBm14zXrBke8+brMljXv0gRxlHIv8eVQqDSIZ0VqGOyKkzJPHpQnLXWKUOLAhXye5dzEn6GzylPeDfBeNcLCRLM55YNRU8v+M1Lv/G8RYKT9OIEzTHhOEHDgYWUOVECjOy+EBzOLSA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8669a730-4f57-468b-6d43-08df5645cd9e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:11.6174 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AM6I3uOFgJK0DlCbI8RluQubuYVHsWMcRFHcWnfQBcdhIkKN2CTCft2Aya8ahiZwUK+7+SnniBXnQrPZ+NyVpg==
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The offset of a PMT telemetry sample, its bits, and whether it is there
at all depend on the GUID of the telemetry, like the Level Zero sysman
keeps it, but xe reads its samples at fixed offsets on any GUID.

Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
definition, each with the samples xe reads from it, written as in the PMT
definition: the sampleID of the SampleGroup, and the size, lsb and msb of
the sample in it. For instance, the definition of the BMG PUNIT telemetry,
GUID 0x1e2f8200, is in:
https://github.com/intel/Intel-PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml

A sample like FAN1_PWM, defined there as:

	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
		<TELC:sample name="FAN1_PWM" ...>
			<TELC:size>16</TELC:size>
			<TELC:lsb>0</TELC:lsb>
			<TELC:msb>15</TELC:msb>

is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
each GUID that has it as:

	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),

The size must match the lsb and msb, or the build fails.

Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
device. A GUID that is not listed uses the latest table of its platform.
The samples are added with their users, at the offsets xe reads them
today, and with a note where the PMT definition of a GUID has another
sample there, so this does not change what is read.

v2 (Rodrigo+LLM):
 - Say that the offset, the bits and the presence of a sample depend on
   the GUID (Karthik).
 - Check that the msb fits in the sample, check the sample, and warn when
   a GUID is not listed (Karthik).
 - Fix the BMG G21 and G31 paths, and document -EINVAL and -ENOENT
   (Karthik).
 - Say that the sampleID comes from the aggregator XML, not from the
   interface one (Karthik).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 146 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h |  13 ++++
 2 files changed, 159 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index e558f635bbf5..49005d5de67b 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -774,6 +774,152 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 cou
 	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
 }
 
+/*
+ * PMT telemetry samples, as in the aggregator XML of the PMT definition of
+ * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
+ * sample in it. The sampleID of a sample in the aggregator interface XML is
+ * another number, not used here. For instance, FAN1_PWM in the definition of
+ * the BMG PUNIT telemetry:
+ *
+ *	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
+ *		...
+ *		<TELC:sample name="FAN1_PWM" ...>
+ *			...
+ *			<TELC:size>16</TELC:size>
+ *			<TELC:lsb>0</TELC:lsb>
+ *			<TELC:msb>15</TELC:msb>
+ *
+ * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each GUID
+ * that has it:
+ *
+ *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
+ *
+ * A sample that a GUID does not have is left out, with size 0. A sample that
+ * is read where the definition of a GUID has another one notes it.
+ */
+struct xe_pmt_sample_def {
+	u16 sample_id;
+	u8 size;
+	u8 lsb;
+};
+
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}
+
+/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
+static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+};
+
+static const struct {
+	u32 guid;
+	const struct xe_pmt_sample_def *samples;
+} xe_pmt_guids[] = {
+	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
+	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
+	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
+	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
+	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
+	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
+	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
+	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
+};
+
+static const struct xe_pmt_sample_def *
+xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
+{
+	const struct xe_pmt_sample_def *samples = NULL;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
+		if (xe_pmt_guids[i].guid == guid) {
+			samples = xe_pmt_guids[i].samples;
+			break;
+		}
+	}
+
+	/* A GUID that is not listed uses the latest table of its platform */
+	if (!samples) {
+		switch (xe->info.platform) {
+		case XE_BATTLEMAGE:
+			samples = bmg_punit_rev3;
+			break;
+		case XE_CRESCENTISLAND:
+			samples = cri_punit;
+			break;
+		default:
+			return NULL;
+		}
+
+		drm_warn_once(&xe->drm,
+			      "PMT telemetry GUID 0x%08x is not listed, using the latest definition\n",
+			      guid);
+	}
+
+	return samples[sample].size ? &samples[sample] : NULL;
+}
+
+/**
+ * xe_pmt_read_sample - Read a PMT telemetry sample
+ * @xe: valid xe device
+ * @sample: sample to read
+ * @val: returned value of the sample
+ *
+ * Read @sample from the PUNIT telemetry, as defined for the GUID of the
+ * device.
+ *
+ * Return:
+ * * -ENODATA device is not active
+ * * -EINVAL unsupported platform, or invalid @sample
+ * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
+ *   have @sample
+ * * 0 success
+ * * or any error from xe_pmt_read()
+ */
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
+{
+	u32 record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT :
+							       XE_PMT_BMG_PUNIT;
+	const struct xe_pmt_sample_def *def;
+	u64 data;
+	u32 guid;
+	int ret;
+
+	if (sample >= XE_PMT_SAMPLE_COUNT)
+		return -EINVAL;
+
+	ret = xe_pmt_get_telem_guid(xe, record, &guid);
+	if (ret)
+		return ret;
+
+	def = xe_pmt_sample_def(xe, guid, sample);
+	if (!def)
+		return -ENOENT;
+
+	ret = xe_pmt_read(xe, record, def->sample_id * sizeof(u64), &data, sizeof(data));
+	if (ret != sizeof(data))
+		return ret < 0 ? ret : -EIO;
+
+	*val = (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
+
+	return 0;
+}
+
 /**
  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
  * interface
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 534adfb99c8a..8a1fd9bc48b2 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,18 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_SAMPLE_COUNT: number of samples
+ *
+ * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
+ * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The samples are
+ * read with xe_pmt_read_sample().
+ */
+enum xe_pmt_sample {
+	XE_PMT_SAMPLE_COUNT,
+};
+
 /**
  * enum xe_pmt_bmg_record - PMT records of BMG
  * @XE_PMT_BMG_PUNIT: PUNIT
@@ -43,5 +55,6 @@ void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

