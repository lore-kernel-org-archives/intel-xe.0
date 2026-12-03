Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D17606A335
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ONm61k5W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A3FF112B8A;
	Thu,  3 Dec 2026 20:10:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 494E210E78B
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328650; x=1827864650;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fhVpcoS9iDW2kNbEqUD8NkGfoMiVJpS0UnSDB6sF3ww=;
 b=ONm61k5W9OV6esGe84xV5EEnH2cysHh4ivT9lu11UMA049b3CmKdntVC
 mULPa6i+uMWUCPKxf/LctOtDthaKc2nyFTHMits2qriQ7oX4ve6RAzHIn
 eA+cuR80yXLWAFBePT/aggZWN8wsJGCNHL11b8T7CaOEmZ+qubOF71Vm6
 21wINwaow5rFfoWIaa+Rzz8fBTuwiOQotmY0JbHH3kmAVlHx9LeWb1+Ym
 B0D8C1T/2H8UgwY19aqQDzTwhiNoxQ99gFFVMXmGJAhlhFFEyVmUYvaKn
 rpApgYQ4/44qVuVz1lb+SSiWcOQqxy1iGkqnBB9iTUgfrWssRjpO1Fhtt A==;
X-CSE-ConnectionGUID: WgrIPM+yQbKDDuQfZcjB4A==
X-CSE-MsgGUID: gpW2s8KWQKa3dt8ch58fjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407331"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407331"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:49 -0800
X-CSE-ConnectionGUID: DHp1nBU5S3y3O5dfi7Uvvw==
X-CSE-MsgGUID: 35uhmI8vQtSaA82UyZJFcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724517"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:48 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oILw0f+pdWN+8PoFBSQcVBW3koCpsNwqi7syE/ImZgSFZsdd3JSS6h4ejTj891shvd9tO0f80AfGsgPYOYi0xW8crte2LsDFoXJwAJJdFNdPKm4aKhVpqZPBmP62dZe+Ju6sK/ecI2PCMO3NpAFTBEHLal5f6TvxtS4RQHGfFdJz6FIAYwIeM3Ukjsbl0IwoGyh+lFMLMhuo6+HF8r2opk1vY61Pog5YNpZ86KdouYD7AQRkH5w46PKfom+Toil6yVTTOitb91PLcZykzzY+J0SrEhpeZAXYw7bWPZ6+9suLbIuVlrTKI2sVnXh3+ca7Ixq4acylcX/kuR2kiodRYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fhVpcoS9iDW2kNbEqUD8NkGfoMiVJpS0UnSDB6sF3ww=;
 b=ws/lPJlq75CvrY//LC1ZRexqqjTmEDXi6h/MOQ69dMbsDHr//V6+WdLacLY6zL1jKdYJqdeLAQVpBrIxPXj9/vVP+wA+0Cf5Tv6qqZX+xCxAxx4BoZHpLrEt5mfWdLrswKat5Y/YeatROVxVzDZvHFeKva6NNdStxKvycGAPIhbRtSHdhuOeoYIFx5VxSIaZvG8SOyKQI9igh96HrDbfGDdUa2//+0mm1Bep32ad60dyP1+705iDE+0UvujuOudZF3tr+8R3n7NkDrQGQsXGJ9DnEFXxdQ5exykL0mPK3Eme8YvQd04NMCupPi0bK8NUG0ItNKNHBmWoeGv9dR4m0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:45 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:45 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 12/15] drm/xe/hwmon: Do not read the BMG energy where the PMT
 telemetry has none
Date: Thu,  3 Dec 2026 15:10:16 -0500
Message-ID: <20261203201003.2301159-29-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P220CA0001.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 82a96a06-fb8f-4616-f2bc-08df5179839b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261026121527099003|261021121427099003|261009223027099003|5023799004|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 3UwQtpXMPmfNBQWSPPMiEeu8b/IG2mE8XjsviTPaX5YyEbw0mPQneJ1xPuFikhoRvKh6tBkjpFeFw+/T0FuZQcodF2ywPokzF1TUGTvHk20AxAM94d5IDw9CYweUawDCUB3D2pJ8Oj4yFeVMbrcmPLWrIVto/wmp0QVJB5tmCiyURNLNLZPK1UTTvTA3yfCDbgRAWyvnYCGPHhDyHkCPxga0EW/rJZpzHKhFuWiS5dnr04ZvbDR919yLiJjEIVSAkvSoFeC1bDWz8ZqvvvCMDLC5TmlxsuzfavcP2nU5ySr7N2cJaskCw02tyCCLu+RMMviaPOrMQcl+0uBWrCpWRZohZzCqHYE2vZRgBxOzhf5Fvs99suuYEAHyGOTC+Y7DtxgbZRDzc1muE5sgkrc7JJwNZchGnC4bYAjuTpOv+JlZUGhaZIeOGmjJHwyMWGUAUG8WoNbLJZv4Z73NYLqvCpez2BZTCHGTX5nDPLwOF2kEdwwpPwCWiOkMMSNVjv4HsP5FyShvCdz52CUDYBzoEafPf9K+w6YJuNYFh/W2mPQTfRL0qHEYo+X34odHXRhevjLu+lTMBhi4CPMliIRAko28QDG+32PGXd5ItD3V1EC+iYl1FGk4ITGUWOkVNu1Blwipb+3fPd6toZhvIlTlv9PuIrlzkHPucq8Pm+J55Og=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261021121427099003)(261009223027099003)(5023799004)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2y7uSZa3oe9R/ewLdRAj9U1a9THZUip+g30MyHdM1qf9yHFtrsNe7Ny5jKmw?=
 =?us-ascii?Q?zyJSiswb7DCbrAqof5sSdmUBVb/lrZiWkj4KkJ9eA7Gt+/JmYPTfDUAtUD4L?=
 =?us-ascii?Q?g5OXaVqCyQTFeWr9+E3m2GbXWrGWTYQmnu8ntZn2YDFWNE0Zgovy6pmkGZIn?=
 =?us-ascii?Q?ZuL35UEPoqaC3uapQitEaPoEXOTezvnDN3YJhtF0Gk9plZeH9iYWJtvNP6j5?=
 =?us-ascii?Q?lbs0G9L8NCEZF1oxblJbwnh1uwh9hPUe63OGj2D05M/v+ZFuzA7MY2EAUGVI?=
 =?us-ascii?Q?gKEgaSW8pEhn6ps9D4GTgS6qRKJYlNDERVlJu43XRXg2WUBFTL9JTlZv9lvu?=
 =?us-ascii?Q?kNAJ4sMfaXM9LIFfIO7nnODlPjMSBIFfZwH/1G3mwKot1lZ9IYfwC3Cg0pzC?=
 =?us-ascii?Q?pj7CjpBbaBwiDIDRyRS3wuSAmeeDI5oZLpzEm6uwvgCeNipFNomFeq/JSZuU?=
 =?us-ascii?Q?ixkUges0FSSb2HJRYalDtAeDVnZ9d+Ex5fVj39ZDdh8EN/jZhEkWCX2keg8K?=
 =?us-ascii?Q?2Acy8+q8EAqZqf3/GFjidjGmWOK9meRy7TPjbc4nD1davQy+2W+Q7KgPLTrr?=
 =?us-ascii?Q?INMDf0pVpBYxVZdGmr4GBPF0jw502wJ3WSkZXGbXNnLb/ZyZBbsytL29PyfP?=
 =?us-ascii?Q?yPp8l9aD9Zhn3xk8MM8DxspxSLxwdGwguH+cLt+ogxqJW6ZaBlla5FYeNON6?=
 =?us-ascii?Q?HbQlWTTa0+ex/wqIi99PQCFcpNYG/XGFOEt6S0W8JhO8Ai7gyCG0sE6JsfUc?=
 =?us-ascii?Q?+Hh92wnt0pPzOhSIDrcNZliEiJjy96/Js6KBuFooMvQi5cDPiTarvmwnt+l3?=
 =?us-ascii?Q?oAMOt218dQNY/bfn7hfJUFil4rbo97paHkO6bbfGqIDkW3WiX8bcRIT3Pkr9?=
 =?us-ascii?Q?HyzMgv98hMigRtniR1xhtZKmsKEZeHBVsp9Q1dIHvPUiuZD3Kd7vL2sHGAzF?=
 =?us-ascii?Q?OJ7ogrGG3JByvIMWy694WWNb8rs6M3xyjtlAgPhHGUlqjm8EqSkVFkZLwadT?=
 =?us-ascii?Q?dTRsCRb2vp0YixljOEO/dfL2gzROdog2XqcckJEeK4vJT5UXMlF0ky9cj/qG?=
 =?us-ascii?Q?uSQy9ssQ6Vjjn4xy8825jGX2cSG1IXZQYaO2elaPwcoNspPGbyJ5j3WdSHwx?=
 =?us-ascii?Q?Qx3wKbAKRUD3U9nxDTaTSvAbusQIDrsRUX90b1MNG7I+qYw1Pod2eHEg0/7h?=
 =?us-ascii?Q?8dzfy/J87IdF1yv6r1hO2EZtZvaC9S3XzJqKPtBJjiJ5fUdm9BePrZyzBaQo?=
 =?us-ascii?Q?GfZP6D1uPmc0GaiDtqdL39BgqWW2bAzk/Hu3LV/zzrcszzJnuXtwYvDFZ2s2?=
 =?us-ascii?Q?iKkh4Vg1nBwfcGNcm/+XAEdIlUtAzgqzHZ05Cni1ZwhxL7B2csezmrZBj5XC?=
 =?us-ascii?Q?RbmK2wcn4kK8vHJqwERI1pM7PTN/uXU0sxMn+dKAXoOiPznrSyxqRwa0ty70?=
 =?us-ascii?Q?imeVdRaogJvuwdWzgDuSni4G4uVZ1l5IjD+E2WqG8yu3MAmnktqkgBJAqcLh?=
 =?us-ascii?Q?5rWXuE9yx9+DgOb3x/RI2LBOuscT1l8n5k+hp4lyTP7jC5yMyRTE8BX7IuFz?=
 =?us-ascii?Q?346Z1+4fdEItm12IRrGP/lkJiDI+2g2LLI+BmNzT5jZis3XKAAOb6I+2WKLq?=
 =?us-ascii?Q?na/pOkjBphTIiNH7KsFrRrV1yeSuH23HAe/kePSQUxDWsD1ojSVTtINqPeZj?=
 =?us-ascii?Q?Rgz6Nr1nKbp3tHCNo8/frHH7X9S4yM34gJd9N06JP8e7jfeI0rxngHLzMCnx?=
 =?us-ascii?Q?yIoM3yaQ0g=3D=3D?=
X-Exchange-RoutingPolicyChecked: RbKRXBFith85p62Gdo7Y7H9BdTAk9hGIT3mCo6atCazhyT88p2DXKlhRw4bo8GgKZbJ2wQbJxu4YY3pO0U7u7cSi+l0Hed9ISTx+lKXAifDzaZQDjL4bcYZGItnIwHu+pS2k8Nt1EInuJOnjjjExiSy57pfW2Nagewg3YGlK36J54tPuGoJVkzv5qiusQ98bUbWWgaTQfcjMQEIHet3RmDIQUP8dL5srnHmgTkwc/M/X97uW0JJq3yFpkPG4IaXBnf0R3bs+gkqD3hvs5c7fJEAcjzjWXRWIVfpefNipjypWVNfMA//vs05KPcIrXMP91yn7M+O+9nxUn95PVqvAyA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 82a96a06-fb8f-4616-f2bc-08df5179839b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:45.3841 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Cu9bIYt5A8rVVV/TPj6rbczkG/RAgJ+oZojrBwrmtqtPjeGwjeAL7zQGYS15pKWXo3nWidWPW1BezjJi4TrgA==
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

Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 5 ++++-
 drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 620e1c59c55b..81d8305f4866 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -810,7 +810,10 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 					 XE_PMT_ACCUM_PACKAGE_ENERGY :
 					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
 		if (ret) {
-			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
+			/* -ENOENT: the PMT telemetry of the device has no energy */
+			if (ret != -ENOENT)
+				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
+					 ret);
 			*energy = 0;
 			return ret;
 		}
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 2d3e05527f30..119a8194548c 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -788,9 +788,6 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
-	/* Not in this revision, which has the ADM_* samples there */
-	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
-	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
-- 
2.56.0

