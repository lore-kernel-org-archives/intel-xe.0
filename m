Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDC4606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dALgHnDm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5CEB112A13;
	Wed, 16 Dec 2026 15:13:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62533112A13
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433995; x=1828969995;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=f7JGNwz4SBz6okKV7y410TZvZ1KM1uYANKtvlZwvL80=;
 b=dALgHnDmBxRou2QFLYF4EEGd7lLFGpBRQCgXcMS4tFYbRPDQXgHtryBS
 pTTr/r991nlg+mudpPyd8K5p/hctLQ1gzPP7A2ET4ikkiEyCAC3lgVgV1
 Dmun5QNUX8KFzJJXIpPMJT7lQ9898DqAiM0D8HWG9CqGuKGj+pVMVbeEV
 WOdlTwesJhjvx13hXPVpa9606Yf2JVxszRLKKd922YwmTGk/siygOvJa+
 4I9SpnTJLmEmMZSMtJrkk3QW7TukbvKoVt//hRUTCd5uFetjImJrilxxt
 o66QAamNQcLr7efdHtIDybv8Iykifn1rWuLqa6NL3nqh8fIYTOjwLFVsX Q==;
X-CSE-ConnectionGUID: OjJ1xfuBSF6yfX0Dk6fPJQ==
X-CSE-MsgGUID: wuqro2wLRoGxS4zlB1EtdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524914"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524914"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:15 -0800
X-CSE-ConnectionGUID: TTIjyE3ZSF+owpI+pktcTA==
X-CSE-MsgGUID: YicCgaPuSA6IWxuZa7c9cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090697"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:13 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:13 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.66) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LjiPkppbockRqvsbSkI4jILeOTjRoSp3q+OSGNf/0KGTfsrSAp60oriUG5QhFyMfVVtXQhlTYxxkIDoOFbDtfTva/Iz0NvS6Rk0s9l2cOLA3YlwNYVYodaL3fAVHta5bIs0DKXudjkIm6LGTOXGCFYvx4mo/CBqA5A5zCO5/7KR/xEU77V4VW9toZoaa6IRlQQqzsxoc1yIU1ixH3i53mNmdHgsHrE2qsC+BZbLq8w5nszGdiyEb3rdaID7t3NJ7k7G6EvhqSG+005dqLh6nIBnPJ3q62VBURH5scIIpv65umP7NW4EJ7bPUevWcwwnpbJhqfIHwar6OEsuE5q+J7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f7JGNwz4SBz6okKV7y410TZvZ1KM1uYANKtvlZwvL80=;
 b=vM0j8zNCLSObnEvZXJzQBtCUmgOfNtJbFFt34X9I08kFkrpAvXzTAns0I0fO4BKc28K8GwVZzUtm8qdJFFjeXqy/btPKjzWpHJCiiN1Cw8zUHGzKI1HwgEormbNxpSEdvtz6H0r5O9krpiOc7EljtWPEUhMAXvi0rNi4L9Imcf1rmz3OGALDAe8I+2wkl5EEV8zd1gTxv3d40Gd2UwyBcnzlnWOMV2EyDvRrHYTYNyv5hz3v2fb0Tg9wJxjHX7pwjdL85zVTB/3FfVBm6Xq8bmrTdoWy4EsjBwMHCFD9yMychHvMG8px1y4ZTB6WCv1n8Bm9b6iNH1PlLSSPttQcJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:13:10 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:13:10 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 13/14] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
Date: Wed, 16 Dec 2026 10:12:34 -0500
Message-ID: <20261216151220.843098-29-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0064.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: d422fb5f-e365-4da4-9a42-08df5b87184b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: w24YmgQFy9jdK99B+nmyKxfj/R4jQlEcIHvZ+AQdDseoD+Kq+KE1icpG1Fkkdmbivf7CqtzEufvTfiFno5IgFDjhbSi/gtF2weMKnp4F0UT4ftMn7+P9R8lNqLgg+XyiikF3AfAYzvAwuaYSuR5OoXxfAM7YyR/RAmQCml2XxgRU7X6WBzW98lW3hxD4unMzVZ6I3uVXJ0F1FbTnWZUo3dKBeQdLGj1ysxf9g6mzhLI74GWWGknEtBhRmj7TJQ5n0unXvGwzeV1zGAQW5NE5+Nuoc361r4auAkzxCifpYyAiSZsRDS21lIHZRKVpvDgATVLJNwzmTCQhAAIgpZouyy19LZ8Ph9khow2wgImtPZnDjVrc7l6iHRK4FCfN9baIaC9ymOhA7fbzha61Ajm0BV3Oao/6STK6rNJeJA+47jGLnJjkx6piokqVV7rMtNclY9AdY6Q812mNlcIHgxL388IhZng+LqcH8acWU7NdqrEik7+dgIAIi7FoODumGNFlBeDDdcl1GI7c3mxr2xYwe/t2cNqwlTMGRz/nQIw0cKT+xuFcnDobh2uh1++hpF+uN8OSzq9nbYbYlSxXVCvlSBJRxiK5cqOTxYIhVe9TMyRMnZ6s1o8ZzdavOSgj9tLY/ycySjplLo0QsZ5trJeRrbNTpGtdH+gT471+xxlBlWs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1od42wy2l9nX/ubj7SRp6NVweL7b4dcNzLHf652fCJc+VmbR6DDSEYhbo4uV?=
 =?us-ascii?Q?cXyMJ5Xsewxl4iitFt2UUOUUgXljuBB7sKTWCGtP269DJxyJU6wAgISr8hnB?=
 =?us-ascii?Q?+23C//PzDqllhthzlQGwZqt6KTl10+aMOVmmfmRssd3TbN0NF5+2ilKeyB86?=
 =?us-ascii?Q?qkkIeEgccBwvdPDQQgM8YKMoC2PuSsyQ1lYE4rlCAU2cF6Ide7hhAlhQgI23?=
 =?us-ascii?Q?wIeehwRC1Z8ezWg+1ZkKanbXU0FWyB5gh2zOHTw9ptTj8pUYqPuDJIQgiAW9?=
 =?us-ascii?Q?DhSqCYMZFxkCmI6oPMCFPOAema793uA08BqHPYJbRU4mw5BhVjV/TFeohMMX?=
 =?us-ascii?Q?OVL7NvIHVg/H7i0QbJ4XXiAKSmB+jox5q/bZ/oRc7JuwraoQl99HUgiJSqOB?=
 =?us-ascii?Q?36yW2M2e8KtkDBiwHFID+KLXYx6K7M3NbnoaLE1cQjk9/p8//3NS36Rw6b2G?=
 =?us-ascii?Q?O384LKBsV0hbnpXfWJRpzTTv9AvBjNtSufRIxfuKJZMfuhJT5P2QZB0dBqGt?=
 =?us-ascii?Q?qZ4kJSHvsP5WJOmtlvurY2gKVNjPYlIMLjaKP2zrvD+MXRKSUYRkv5X7MfuK?=
 =?us-ascii?Q?qbY2xDBSu+WzTmAOT+1Snemn9J+GP0qnLaMqiaGSh3stAAlOLkDEuuUvKiij?=
 =?us-ascii?Q?39quYzXa92+WGCE7zDxDmmNMYXoSdSrjfegpdBI1Pna1t6TFd+io4H8VkFWq?=
 =?us-ascii?Q?BdMm9AYT6yzkpRzZDCp2ORmJ1V5kG5bT4fazwrOlMjOWaPnShaAIWLtvQjS7?=
 =?us-ascii?Q?wdJAqvwaeTxkeUz+yCBj7W9MkTPWRXqamQ78IWB2P6Za6yh2TKTYtc2tXmJY?=
 =?us-ascii?Q?X5z7PNWWZbToz+wLf8hjcP6SYYQF/Zf3CdOJjk6ni+kR3Aaz4Q6J7yuvdRYb?=
 =?us-ascii?Q?Q45e/KU3rCv6aIOR/RgvlRzznO0sTITOUAjKgikPfq0oYUDJC6v9pQxUfpV/?=
 =?us-ascii?Q?EoW1q0HHFuzXBHd0FnjXJB5Z7/l31fNZSt7z2qdVg8KRClf27U57oCIU8TjI?=
 =?us-ascii?Q?4GCGmXFtbSOXWR6z4NDGT3lhvQbPAQ1fC4J4+2j4M6jZBBODf9xKYCuy8Rrx?=
 =?us-ascii?Q?l+Rgb5Ff4+H5LqNv0XIf6W5PuO5uO49Jp5EJ/YabhlM27zTdBuCJS1J88kbK?=
 =?us-ascii?Q?o/yr4Blc18W4OScAtB/XWBB8/kxACM6m9auBVG6qFMoiI3kRbHLvCyjoGIyR?=
 =?us-ascii?Q?yttayfKcCUMyx/oiMNCZby+Cm4PtqBLT5pLh0NV0CkvS08SWMUwaARgjth9S?=
 =?us-ascii?Q?ly/giyV0o/xSsZoxdGAOq6WmabPyhi+wjsKgEg5mdP1v4s1GA8PJ5aNtfARl?=
 =?us-ascii?Q?qzAH9de6mFgpZ4LUe3fVwwYGgy55d1xg9r4J4aBx84/Xd2ruve21K5TK9dc0?=
 =?us-ascii?Q?AlYS6vhz2DKlA+uVXTMzi1SxhOBS6IVX4eRdAQ/03HLYSrpqwYHK1mhdn4cg?=
 =?us-ascii?Q?E03yyWKvH69ZXJbFbfsQGWwW9LMM8Qllj1PXp+hliXn2GaTdVm3KuGi6UlVx?=
 =?us-ascii?Q?mhNAVy49rSg3NuGue8X9z0Sa3DDagxXv7flD53TL/weX0Rp7UyyqD1Dg3NVm?=
 =?us-ascii?Q?DDOBsTigvrfXWwF3828rEX6Y1ml2e2ugkJtN9jSUaRC7f/T3STUa2o0jAxs5?=
 =?us-ascii?Q?MmKaVXOhj5jLIaXm860wywypmVN1ArXX0T0CJutY6XC0cUQXFIgAsR00cvmm?=
 =?us-ascii?Q?F79IxjwNwzIc38oa/pR16/Ad6Ju0PhGHg7voNw2vcXpcUJVjy8vEt9lKtPmK?=
 =?us-ascii?Q?af1+yH/peg=3D=3D?=
X-Exchange-RoutingPolicyChecked: XwhycUv3MxtooFNOuGtZcLh/d0ExonWmC0gRplu/VsHf1Fv+0FbyRRr/WyhkWvNZRE9iocaxo/vHS05oHGKhlR0Ee/E1GYEp/pXcqtsy/AKgyHrjd9RnJGnGlQdY6OMU9HFcUrt//SntvR/EYJKtn9gQUzic2uxTEFimIhs31OCZPmB67gqlOvqtQtQchioCNs3IQtNPA7HrUKKHEfQjIgdaGeqA0TUsrIrdhlTZjCHEdTFKjxx4oL4X6C1WPbBIRzbYGIYXY5lZzxVIFJhJcx5D5T80SzsqCSrL5GMucpiOCAqxIUUZillsIl2yv2MJTfey1ZxzLWebQgpTPgq0Hg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d422fb5f-e365-4da4-9a42-08df5b87184b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:13:10.0021 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hG4YaEyKekllvoTE3+C2pcQu7xD0cbjUQTcUkU3zeW/1e2awNzBNOPxZ0XhfuWjEtLS6XqChb4hVlNSsXClj/g==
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

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 0c5405d3aa4a ("drm/xe/hwmon: Read energy status from PMT")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
 drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 767c6b29e114..4fecb479a7e1 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -809,7 +809,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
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
index 867c43ebc317..81fd43d499d3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -819,9 +819,6 @@ struct xe_pmt_sample_def {
 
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

