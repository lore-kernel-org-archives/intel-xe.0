Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1C0606A338
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YP0UYSXk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72B1710E497;
	Tue,  8 Dec 2026 10:07:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97F9910F8EE
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724469; x=1828260469;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=G+szBzOCr16PFiYZhRdA44jPZIKk2Dc3XPkVDIqjBRY=;
 b=YP0UYSXkjogReh4qPg/akrCs939EeBIUin4Daoa6W5lVSftVjhOHYKFr
 f4xwYz2CimnYidTIOseUMlaTwR8rSMf/pww0GcdMQKguvNmOxNgR7qN9w
 ZwmltGHBk563HGCtisBWYg8xp7sX8hNFQvvzn0ZXsJcPnKXJUrzAIfc+p
 c3zNk5NNCtDo0JSUrO4lw6Qp7J+sb1xpjAG6Wwv7Ui8Q7fSBPZvRiKdjf
 01In4wlNNElYVIxLWN0qaFFSwBSQ7aBr0EC74G/dDB/eGORxGYTjlUSn6
 vF4TUcihwPHnUp2NrE9agDCzkmjK2uKMG9w3+khbMlxJnai6CVi8AZFLi A==;
X-CSE-ConnectionGUID: dB0IJfi5RY2+Ahrul5N7Dw==
X-CSE-MsgGUID: aXxd2WU+SGGZpcH2GEiezA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516775"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5516775"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:48 -0800
X-CSE-ConnectionGUID: XUQBLpFISr6RJAQzgQ3mNg==
X-CSE-MsgGUID: DUA9ChLDTz685nf1trUwmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187620"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:47 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.39) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xeTkHMJzmHsj9oDJEzzDxyk42vpoZc5+7HFHQEXsO4qOd1wYh3cksu8EKnmvyf9OyKUiucHeEDJ9hR7zXbCq5EuVSExS4IoG7Ou+s0VJvn/+MietphWnsaeVNyrVniNiqbqkty2F6szoLxJP3fEWLIAqeSf3yvbMqDWiEQNPGs/IslAgwc6q0LW4ez2rznxTg361SCFl3FKTwtKLArrNBHmLJy69dX/BAge60j3Ug1XUPfcmMdUDWrB46MG+sd++f4W0PoTmPCIJjZNv+yOtFmZuILF4ZSmBbQDvQwr4ogfXS175ma88XDtfMxTata83Zv9QHa7IzPA/RV47pix6LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G+szBzOCr16PFiYZhRdA44jPZIKk2Dc3XPkVDIqjBRY=;
 b=Axs+adS0O4swa9DNl/csXOKGlpuPtOl7vgZ+uPn+xaqN8MbqB6RhDR2Nqh7qQpihD+vNseRfQsR052P9scIFm5Hm+1kV+uyRfxmca65PYRL7tWuUeBosPQ2uoouYpyTPof5wLE6tnJ7xYs7sukzCsFA8UWS+X5NQWbUohs+yiTPIC1qD6jOaiOAy+GR3Nlk/HfMe3ENAtt8+kJk6BKV4NIamS7OEfRMIbQ2Ek65eIX1HH5lFkUgfsSuvSEHY1LMbp8nP5GVaa4g3UsKEltNIjWZ5+8bgXjH+lQQsCTDHky1oe9jxjIwPBdLZaOFCUXW3B2XV5q93B1hiMopJ2l8A/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW4PR11MB6691.namprd11.prod.outlook.com (2603:10b6:303:20f::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 10:07:44 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:43 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 04/12] drm/xe/pf: Enumerate provisioning modes
Date: Tue,  8 Dec 2026 11:07:07 +0100
Message-Id: <20261208100715.967706-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0194.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW4PR11MB6691:EE_
X-MS-Office365-Filtering-Correlation-Id: dabbf686-065d-4abb-9ddc-08df551319b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: iWEjkH0japNxhZlusMez+b/DPXxyTpLYWUeuRGNICh1MhLHxypCAsBzr7ynPjBEZ/jWczX2f+o/p3+MBj5vy7qGVAwYf9sBffsvzjq1FJnQxSIWkVIu8Ph6CHUpujaQ8lu88Rslpogjyj28rixhsmu0vb85cWJWg/ljI4EBn3u3m8oB/FVOB8fYNWG95VBR5A07SF/yghvkVkvM5Gtxf3hWvf04m1IA2jYnj882Evln/kJuNklWEVlY+ORvitUdv9HtUjZbyJBrXZ1R8hBDqCrxl22fsZbUdAI6f+tkjwy8THsMCyHA+RnnTSARsKNKD6aTmQYz3J7zuVE0GVAjEZjvIhmOnqLDUauMgVlXu6igkbiVkP3E6FplaLIe7OITfrMa6OdwG8i6GmYtbt/n2T+qYkQz7eyN+EFAJc5OxKXPoz9dHfzQXiqWvQ4QJckL7ZGwEfYexe4W1bvTl9Y4ReGyx7CSfTVXuU9t8FYbS59KTs39+NTTyyt4WhdMOa0c7SSgklWDlfcA8UebUC3FCkvC8/3I/0UXauW9g/acknmTvKEiLGvlKHAGePeFTbv50DNqqNXm6tVOBscFr30JhHpevjeNF8e/g3kksByShUsznDi/302z8D6Xw/M/Y3IPLpS2lykXn4yg9RVi4T6ZETwI7olLOVzVS4oOVZO50vqQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czhpaFk3SDltek1kUmtzZGZCMVpDZGpWVlBsbnQrTEk0RFl3ZWdSckVraXFT?=
 =?utf-8?B?eXQ1MjZ3ZEwyOUtGd1hXekhhNUJDN0Fzck92Y1hJM1NURHRRa0JRZFVCMXVH?=
 =?utf-8?B?N0FLd3NxV0tGbUo3TUswWS81Zlp2dHl3aS9UK2c1bXA3dWczN3U2bHdUdEZt?=
 =?utf-8?B?S1BOaDlPdGZzK1dUVVBlMkdwR3c0R0VZTTh5VE15WHZhSzF6c01ieWxQd3VR?=
 =?utf-8?B?NlpnVnBzRlNuMW0rQkxiNUsvNDEyVUo3QmhaVTVzT3hQNUxQN0s2TzZUejhs?=
 =?utf-8?B?R0JUWVJqQTFYeWI5ZEFtZDRhbzBhNVJCRG5Cam5Ld3FUZlpiZThCck5vNDdh?=
 =?utf-8?B?L0YzczkxY3kzam1QV1NqRUd3ekk3T21MT2VidE80Q3duZ1dvdEtaL3YvcjRS?=
 =?utf-8?B?L2pSME5jZG9XM3pQOEp0b2YxOENiekdrdllBdW50TFVOWWhkcUFjdzZXZDU4?=
 =?utf-8?B?UGJJMzVTZUR6Y3RNRDRLQjE1SzRhdVlzWnZZUUtWQVNDV0NwTnlKUE1yVkla?=
 =?utf-8?B?OVpKSnZuK3lOSXh5RVZrN0lsOGJQMGtJeU1TUkUyN0RscjVmcWNna1Jwa2I5?=
 =?utf-8?B?Qk96QXB4ZWpQYXozMWtsT1lzNDdiS3poeDZTMXYvcm5PVTNWeFViUjdnVysz?=
 =?utf-8?B?TUVlT1ZJTWh0c2hqR0Q2dzdUMUluTDJLVjBYbWsrZGU0YVVrR05zNzdUd09n?=
 =?utf-8?B?ZE0yWlhWOTRWay91MVRLZE01MFRpTm1hMzFqK0VIVStESlVsT2FSYk5SSkUr?=
 =?utf-8?B?REMxT1BKeUlNUWhndTdiNnFFUkVCeEpHQlhuemYzUDBYZ3kxZ2JDaGF6UWlX?=
 =?utf-8?B?WkRmWEtZVXd2cE9XTlZJZ2tnRzhMbEwyeWZYcEdPTURSR01HMkZzSTdrb2lS?=
 =?utf-8?B?dE5ING51SlMrWXBZSS9nVU13cHNSVEZQaEx6RUV6UXBzYmNjSm0wVGpMb2Fu?=
 =?utf-8?B?bGJxTW8xUWJJc0NZbEp6T1JMMDZQcHdpWWF2L0sreUU1OExJZlNieWdmZE0z?=
 =?utf-8?B?ZE9ZSHZNZDlYN1pTbHBVbER2d0hTVmtpM3J5cDgvWWZ4THIwd21JTjVEaWN0?=
 =?utf-8?B?TFdlenRnQlpqRUZuUktFKzkrQ1pVbDhCRVFlNW00Y3V5QnNvUnhJWkxodkg2?=
 =?utf-8?B?MUYxTWRwcjNJNEpXSk9wRjMyc0pHRU5MVUR3SjdvQkxWRXpzMHgwMGV3S3Rm?=
 =?utf-8?B?eDNYOVlkZ1h1bTVmYUNCSElZcHZPaUNyWG9NblhNWmp5TUxzWWNldk5CTXY4?=
 =?utf-8?B?WU9JejlMSHdmSFhvTFNCSzM2OTV3MG9BQkNwNUVrWDFBK0F0aTFYeWN4Tndy?=
 =?utf-8?B?Ykd2dkhwYUVIZTVWdnRhWkZ2UE1keDE2OUJnOUhZNEgvQVAxR2FZTjh6OCsr?=
 =?utf-8?B?OUtveHZNTUlROWtDUlRrc0xEVGdRd1NkTDlvc2pHSTdGaDJJVlNwQW9qMC9U?=
 =?utf-8?B?b0xwZGlpSGJHWmFwbFQ5SHNyWVJaa0dOM3FiNE5GZUF0WDEyUG9JTmZRYS9H?=
 =?utf-8?B?c1krV0ZETHVRTzlQdXlERjJEYUx5OXlSTktxZ29keEVwTTZYM0JERlRGSmUx?=
 =?utf-8?B?Mi9hZzdPdzN4ZFpRZkd3U08vYUxXRUd2Z2xKejBDMzRnWVZFN2RQU1MvaFIy?=
 =?utf-8?B?SEFXRTZoa05mY0YyQ29tdTMxMGdzODQ1MXR6S1l0ZzBIMUJFenVmUDZlRVJk?=
 =?utf-8?B?bU5DWldXVUN2V1pqR25RYTBVbnMzcEtKNytXQTZxT2JTT2w2czQxd3F5R3Jl?=
 =?utf-8?B?bVpRNXYzSk1xSzcvZHVNOHlVa3dYaGFhanpnOHhEREFwTE9pNVBvTFZNaUx4?=
 =?utf-8?B?MVhlak5mYWowSDA4cW5qSmxtQmw5NlhmK3ZLUHIzMGt3ZWg2UHlNa2JJTXI0?=
 =?utf-8?B?Z3h3aCtzcUM3dytESThwUXRTVXlVYytFOHFVa0l3M21rT090eW42RWU4ekpy?=
 =?utf-8?B?OWdROG11RVY2Qmx4WVc2ZXY5RndwRTIvVURJaTc1WGZYNmRseEwxQVFaOTBw?=
 =?utf-8?B?L3dNcUROT1RDUU9ScnJGZEN6M1NHWjdpMkhjRWRPOGNNUER4SHI3TjRYa1hm?=
 =?utf-8?B?MVE2eDZNeGlHYXkwOWpZa2NXUE9Tcmt3RUdqVlJFT2RWYXhIZllWZmtEZ1do?=
 =?utf-8?B?S3RuMmIzRnZiVFljbFltY2JRNXliZkxBU0Z2cHdCMCt2TC9wbFg1NU5vR0tw?=
 =?utf-8?B?K050UkZrMllEdDJVWXJWUWE0dDhQTEVWdlkzaTFiajZ1cmNHZ0RjQXFORWNE?=
 =?utf-8?B?TndRd25MdmozYzZ3bEhObnlkR2ZmeFZIcnVuM1ZNWkNiV1RUaU1xVGZZekVj?=
 =?utf-8?B?QzN2NmVlWkR2UlkxRkk4MjlkV2xMSitPQmhCTWFQMmZoZjZjbkYxK1FCQ0RL?=
 =?utf-8?Q?0z8rFZjZ9wHUkfPI=3D?=
X-Exchange-RoutingPolicyChecked: fzEECMp3QOikoPNonvUu+3fFim/hNlRyLKz5qqMRa4yM+DBUBK2bsG/GqN/IbbepGABRv43AJ0Cu3J2cRhbzKuOQv1YWMHCzq7pW1NlB6m+WFrXHFP2OcP8xaC8FRaCqUdsbLRHcHWRemVptC8//PuakJBla4CX3N29UfS6kEdkYChehooNbxYEIS6ZsIRLWNUuagfsJVLmbSfhc01XDK9wGw/rmOAgsN+MQtbgWPC2O1fnw8p/KBkts5EbVvEresjXJdfctTrewxvq8769B1ofkSk5Z5IdlAM3YsOzA3sqW/dE0ADtmS99uPg1auyaOeKeYwwVDoAnZQtSerb0ayQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: dabbf686-065d-4abb-9ddc-08df551319b6
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:43.5333 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L4XEO7AnuKe5cYYTXdulMMFxl5WJiL7Fh8gMB3YnHRdQxfNzbuv8CbexelEvIiFDapuk+4GXmlVgiGOMjJXNCkkriu4jVf+sRIehd1CB/jY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6691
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

We will want to expose the list of provisioning modes to the user,
together with the currently active mode. Add component level function
to avoid cross-component data access.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 59 ++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h |  1 +
 2 files changed, 60 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index b04b3a788152b..7645151b944e4 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -10,6 +10,7 @@
 #include "xe_lmtt.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_provision_types.h"
 #include "xe_sriov_printk.h"
@@ -224,6 +225,64 @@ int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provision
 	return pf_change_mode(xe, mode, __builtin_return_address(0));
 }
 
+static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t size)
+{
+	size_t count = 0;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	/* auto is always available */
+	if (count < size)
+		names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO);
+	count++;
+
+	/* custom is always available, as it can be selected explicitly */
+	if (count < size)
+		names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_CUSTOM);
+	count++;
+
+	count += xe_sriov_pf_profiles_enum_locked(xe, names ? names + count : NULL,
+						  size > count ? size - count : 0);
+
+	return count;
+}
+
+/**
+ * xe_sriov_pf_provision_query_modes() - Query available and active provisioning modes.
+ * @xe: the PF &xe_device
+ * @names: where to store the allocated array with the provisioning mode names
+ * @active: where to store the index of the active mode in the @names array
+ *
+ * The provisioning mode names include the names of the available VGPU profiles,
+ * which remain valid as long as the device is alive.
+ * The caller must release the @names array using kfree().
+ * This function can only be called on PF.
+ *
+ * Return: number of the provisioning modes in @names or a negative error code.
+ */
+int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active)
+{
+	const char *active_name;
+	const char **array;
+	size_t count;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	count = pf_enum_modes(xe, NULL, 0);
+	array = kcalloc(count, sizeof(*array), GFP_KERNEL);
+	if (!array)
+		return -ENOMEM;
+	pf_enum_modes(xe, array, count);
+
+	active_name = mode_to_string(xe->sriov.pf.provision.mode);
+
+	*active = match_string(array, count, active_name);
+	*names = array;
+	return count;
+}
+
 /**
  * xe_sriov_pf_provision_bulk_apply_eq() - Change execution quantum for all VFs and PF.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
index b15e4d7ad9404..19af49798515f 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
@@ -33,6 +33,7 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
 int xe_sriov_pf_reprovision_default(struct xe_device *xe);
 
 int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode);
+int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active);
 
 /**
  * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
-- 
2.34.1

