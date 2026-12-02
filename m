Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988F3606A32C
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVFG7mwj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6105E1125BE;
	Wed,  2 Dec 2026 22:39:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75A1B1125BE;
 Wed,  2 Dec 2026 22:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796251162; x=1827787162;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=13QPIoR6R/qnPH0C0oCQn41ND07pugGtMlC92dq1zHc=;
 b=UVFG7mwjTz0UQ2Vb6ssKJxkPC1sYkLMglsZbw0M0wFR0KfV0CnVRxQmc
 hCXOfDwAZjq5FyTwtLueeGkTkJMFkBqUYNW+RxOi3iP4oF018GcI8kaAI
 9SOEhJ1Hfpu1eaeS0wLNI+24+y+ApDL1eZan5OpEsJs6T6ZbHuuMiE2DG
 nNyAqp/O8psRZf6Y0Z0XDLODq4RJmWQts3Q8l3JdOFd6mhvHAH7odY1Fs
 67wLCxaDsHJEaOxus4y4VzyV8THq/7eRGlFyW2PrixSTwQvkIEAvUzVOz
 jG7zemY+ENMaIq18Oc7XRBYI4EO+9sHmHBRjBJi6BUJSTEuAKmLl7BAAZ g==;
X-CSE-ConnectionGUID: 9jk6ElCARkSOGw2nsE5q7A==
X-CSE-MsgGUID: G9lTMgs8Rw2Pcy9hFNmqSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5097426"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5097426"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:13 -0800
X-CSE-ConnectionGUID: OIN0LYavR5aDWoydWHuqVQ==
X-CSE-MsgGUID: 4AlaOy2tTwO9PzPp77mfig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14215996"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:39:12 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.36)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BOUXt9V2CRjfhy1GZyl3S/RRKfUpl4a4X2fQlor4llG+mNxjlYojlAfluHwoH8YCn/DLWqjhkAfwfwGWu3MVGyJs0FyNt8NVRjlw+/tgqMGsodDlqaGStNNdDSOzKdcZ1cOTuwodF4E16AAlR+1W+l2GRRit4ikdjPqm3PxfHNRQrOD/OXDyhcJNI+rmlNdXf2Z0Dlp/5blY2UOnjKX4mg4xG7h6/fVVlTTocLZcKj7rBlacrGk94i2OnZFOu3e1HOdDa20zFu9+aE/jXfLilW5bAQqRCKS38JJiJk0TQpo2PQBSfbKq2+0iSmXl7kdU2UKd5lhE6gFr2pDUuKg3vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=13QPIoR6R/qnPH0C0oCQn41ND07pugGtMlC92dq1zHc=;
 b=KZr0zvD5LGLatXiQ8GBm907cmmfcNmS4Oi6NXnjy/L/o3RozpFr66Nb2q2GL4JF+buDeYK7piJ/Zy0MUfWqzarvgjvC5RTWg76HntNUF1frhtbZ1ipxAf7aagTKbzWAsCXStdZVc4XwTLybe25VYDjQ0AfK+f/0HhxyE8GL4qAyLzZFxZobFBz57QMUsC8FdVx8bGVyVSaBFHA1xX+/UqCCEdyhvdbYwWl+en2/02iHlZissv5yFOuW7Vk52+3KFw3uD2A6CnaS10TCLGRLQojb6vISfRPJWQ399YOQMmNNMhNoEVpWqwSJwhxwTeqLPhucHoaF/GdYLAmLnvZhqmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:39:10 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:39:10 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 3/3] tests/intel/xe_pat: Use MI_SEMAPHORE_WAIT_64 when
 needed
Date: Wed,  2 Dec 2026 17:39:00 -0500
Message-ID: <20261202223856.1032200-8-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0185.namprd05.prod.outlook.com
 (2603:10b6:a03:330::10) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: 59711989-9881-4709-4b81-08df50c514cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: La7DB867TaKiVgRKdw/sNuKM2mB6XkokBreYt5bwyTgoSqdLDAZGNvtkfve9dQXQzZdHKDTjlA0Fz1o1khr15aVL2RMcDQes/j4YqwxLfhIu6pzcc1HxTf98fGIYJ61UcfXy032ROCTEq8NhITtk9JgH9Yk1Bc9Sxyk6mMkcRPrZ4Q1RwOiIE5EDbCViRIoxRecpXkYUe+0dIWDg+fwRZbO1iKdRdr4QsOVsSadRYAQ11P1GgnuBsjhubVbzfTg0KwiYF6+bKYfZilDge0YNz86m+wa1eNOKCreCvm1aoi5LPDjOQJ0m/LYoAVC519SG80/bDHZ0urGpz4feTpUvgUyfxw26s7YOeEH+rNtyn/xxGM81m7YO9QfMGjb49u5XcmcHVo+GLpgpVOEjluy2TfLM1rs7vdAupcmheKCRV6KfLUbU799Y/3sfLUWVrZzYR2vSdnu1DHzMHjurUwda351HnX7U5jJoLTUbENReIdxDTqt7I9lsW+oOYxgBTbodBTgpYAJWkRblkfLVFz0/JHVePrtfsbxgTq1Dka0ZdywQUjr8JtQxdwEwrmyDtDJ7prMiPLgRFM+NjMA4pJWrJIfMwW5KQ42l7jh3ByQTFe4bC4PnlLkWKT7VSPeHD8uEJAOLruR9repjcwFpT4VeKeFNsq8DRhubuntapzRUTtM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?av3p49A86euAkN/Z775EP/B4+5zNIbj7vYQ5fEGnhmTNnELyzFUkn0Z0w6Nf?=
 =?us-ascii?Q?CA+gwV0u6JtYC6XbagXoycThnm7idmKLD/uxumfyaF3F7iwBYVOfQpa/LKDc?=
 =?us-ascii?Q?MqxzoiXDV/OeMul/U81yWwhstKgvzeCV/XANuSt2p/cEkSjypSOA6EYU2MYh?=
 =?us-ascii?Q?UyCihe5uZqXMgnpq2f19IzlyjpTvl1GpyhihmNZoc4mHmiisEqf0Dgk/wG00?=
 =?us-ascii?Q?3NoAsJzlGnW9Ilnnimq3RT4sd9a3CANSnG9XEM654mhC3SgA3fkLk1vdF94A?=
 =?us-ascii?Q?yXfAzGUvrynSXHrviF/NEfTta+paiv3ncQ2uynyQnfh/73WAr8SmcgkK1ztD?=
 =?us-ascii?Q?MUY4Qk/LoTBqYSaDqOas5By2DJaWymeIcu50XauOCP2CUP1AxM/aer/Fa5/U?=
 =?us-ascii?Q?7DFmMmmoA3yjXlb6csPcfKVJwX/rNc/4+PcHhSqm6EzflBXbuM938M3Qh73J?=
 =?us-ascii?Q?p+VXZCmC98PfTs7ok1E2EswJMo3Z9CUm1TCWGLkKmS07HRVX/Q/qs6bgbgtu?=
 =?us-ascii?Q?utRxTGrtd22Xs8ZkxA8ukDdlvJGIbatbg5HGE4UeaWAIKa/gc9YIUinGfT/7?=
 =?us-ascii?Q?hMZpwwH7dfEVV2JajguEMW0VUDoVnzR2er9nYsl4RNRsmHzOXGCbE7rOMsRt?=
 =?us-ascii?Q?rpS+ct1+lqxqbk+agWV/2BoFYUkKYwUfIt+tG67TemGklDqu/QCyZ2Kx3O6L?=
 =?us-ascii?Q?TPTEjYpHDi+SbMcvHCWc7pk5nC90VOcE0+0z4sc2TPCV1fgFlrOMfWrxtxGe?=
 =?us-ascii?Q?mnxV2yiAb8LGf0SA4UFwLclTP1eVBG0+bht/+1YGB85PMoJIkudAGJr/C3bL?=
 =?us-ascii?Q?u4Pg6wstuMsKnE+5G1AQlT6hF9eiXowvvHL+g7fGoIIyNF9lVunNnuUx/Z2L?=
 =?us-ascii?Q?ZCrnwn4xa8qNTbENRUqVQ095UAI5nLtCOxf7IcWWd/CxORS3C+MlbDBhqXb2?=
 =?us-ascii?Q?ygM6Yq3arpqx+26A47yq02ldNyNDO/QdxXCn2QxaE6yGp/eSdxv7x9YLdles?=
 =?us-ascii?Q?75LevegIOAnlnNPu04Vm/RDjuNh90jY6YHA52WVetMFraNNaUB/V2XBoJKwQ?=
 =?us-ascii?Q?uC+5XgcDTKX0ZlRS0hkENE6XMKYKC+hJ5knpRw7Emr8apqEwFEoGcBVp607p?=
 =?us-ascii?Q?Elrnk9e4KLVus2ksL8UiGbAVhUF2Mt9VzXyj1FsHPCxCDKsusQICVa5FQEVc?=
 =?us-ascii?Q?L2I6b6ruNtqMy5DwuQisTVWcUZsHY9gbMWytFKzkLoJZzc2g/DvDr9TUxAh1?=
 =?us-ascii?Q?Bx0ZqieldRlggY5qWX9viPjmXyU0gCy53TA38a2PgoET2oSYw/nCfcdTNngJ?=
 =?us-ascii?Q?vNuKAPOb2zzVmPhhuaFIuIzqj3w+kcl2y7rhanbO5feH83ueD97hgyZkNTmP?=
 =?us-ascii?Q?wbC6tYeSMg4Z66pNGBd0WNOQWjgjYPxuR8Ol2dM8sYr+j+vZx+w9LtsjCcQl?=
 =?us-ascii?Q?6RcveZQR3H4hSKHu6C/TZM+xZtZP9j6qvgECzNNNVTO4Yvu3qfV/RLb16oFA?=
 =?us-ascii?Q?yhav0ZZzTiiSX0wMi6YXtkhdRnpwMir/sYNrsTH7GnhZzuw8r5Ix796KgrwL?=
 =?us-ascii?Q?H53FcrARaY2ALtGA0jAmwlJnlEJhVuk8fWmZGw9E8/+7LVwSnsMahlif0UVR?=
 =?us-ascii?Q?2VB2CBHGgPGMIXsYURT3Wx7k1eTZkZrpHKqRdfDJ6M55liUw1EvOpxPQgwx9?=
 =?us-ascii?Q?2YLBOybA1yNqQqDVIMTM2XbYys9VE4+L8uzDQUduk+rjpchI2d38sP5CDJNz?=
 =?us-ascii?Q?iwKTv3qsDg=3D=3D?=
X-Exchange-RoutingPolicyChecked: FYZesJuO8N4ZSMKQtBrpnxHUimxn1FT+xUt2ghUep//TbxMBCkKmyitenEVwwiPV2gUEE41J5hMbfiKJ+COTkr2s3jouMp7gdU7DUD7ITDOYmXBzfcdPULp5VK1tBx8ySjTeWpeRcULSQmiYj/FtcDSDo3P4fUALYk/N95BV6ZJJzl0/ZAmjkDIuOuqa3lz5RAozyoY+/SxZDiiij1WHx4JcC+HNSVvIr8drifpsr9ccsXloFoaESXb+tEPbzrIG2dgj0TfyVv5PxRAPc+vXxPfbzlMxr0OrMQNs9H5pJitYsnXkv1n1rtGH3L8wFXHLasg9IZXxagSacHW8RmfZRg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 59711989-9881-4709-4b81-08df50c514cd
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:39:09.9142 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aJbJ9cGrhWMc3SCviLaYaqDqw8/aOmb3hkVm6/9wTNDp6PFyk1HnyZo1VS28Sd1hMK2kxJwTV2/EZt3HFMej6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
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

Use xe_emit_semaphore_wait() for the wait on the CPU counter, so it is
MI_SEMAPHORE_WAIT_64 on the platforms that need it.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tests/intel/xe_pat.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/tests/intel/xe_pat.c b/tests/intel/xe_pat.c
index 6c3432f90..d81f3b3f5 100644
--- a/tests/intel/xe_pat.c
+++ b/tests/intel/xe_pat.c
@@ -1796,12 +1796,8 @@ static void __false_sharing(int fd, const struct fs_pat_entry *fs_entry)
 	batch[i++] = READY_VAL;
 
 	/* Unblock after cpu started to spin */
-	batch[i++] = MI_SEMAPHORE_WAIT_CMD | MI_SEMAPHORE_POLL |
-		     MI_SEMAPHORE_SAD_NEQ_SDD | 3;
-	batch[i++] = 0;
-	batch[i++] = addr + CPUDW_INC;
-	batch[i++] = addr >> 32;
-	batch[i++] = 0;
+	i += xe_emit_semaphore_wait(&batch[i], xe_has_sem64(fd), MI_SEMAPHORE_SAD_NEQ_SDD,
+				    true, 0, addr + CPUDW_INC);
 
 	loop_addr = i;
 	batch[i++] = MI_STORE_DWORD_IMM_GEN4;
-- 
2.56.0

