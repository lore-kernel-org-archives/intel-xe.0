Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF60606A33F
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X3p1JBvU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30AEB10FA92;
	Tue,  1 Dec 2026 16:23:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7492010FA92
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142183; x=1827678183;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=v2uc/UQ53XRrbrxCkw/Ygdn1XFb+6nLDTdLntPMRI60=;
 b=X3p1JBvUWUlWI4cqEw4Ia6ndR4kY9TfPXu2etGSTPMpbJfq1Y1NWc7FJ
 +1GXPuf3zEluqdNR9BmmlwlIHzxKr/WB/0eapMF48f1hlwIqbbBX/k2B0
 QzVBazmn6n11DLT1bVeVwMw4geSAFjg0gh3OYENZutA5y7+1vn1jCWXHh
 /usNfhN6VMWHOJRkGVPQ8F6pi52+C4Zp2yFCxJLSYfFt+m1E1iuREk37g
 Q9F0YTqRPafZ8LOTsMsawzztvYGbCn1oJ8TxHRwI8ejkdKMJzJStxSvcm
 ArKDMRt1XcJ5yiC+pyxKDdSVB3MQZK1zgzcXk6bJire20AHqlYAdJxmpb Q==;
X-CSE-ConnectionGUID: BGxYrki4STm/Y0GDYF9JnQ==
X-CSE-MsgGUID: 30WPTlEfRUSkKOROcYxdtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4912912"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4912912"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:40 -0800
X-CSE-ConnectionGUID: 1KvIunIvTOyHTlWZUoer9w==
X-CSE-MsgGUID: XBOZP3xvSN6C/h1lj4VX+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13769817"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:22:38 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aUv8TSm7rFrEivJFa972cP4zAYXYK7FJ5Xzur1vN/OKnSq+rSavve4evrw/WeGCA4Zs9K4QWzVUjLhQIBIMFCQ0DKxxHewFil1mnLB2sW139Sx2CPgnipOBu6t7pFdEEU+/FR4wzswid1hD3AysBcGQ01za7r2+DuDK5BIvwv+Wrw6ZFfIMxA6rkyX8XXkds21D4ewckVcrKRYuQoJYMpuAK7iuoao/RjknoxGNhbUCXJqU4fp768t5i64bv1Hu0QO2stVIfbkxWDDxmOxkrjW6SP4k66v2Y9p63xaj7GV8eQa0/CWipfKlvUJ5sme2n2SJsppbzCabfxcvzEqVqUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v2uc/UQ53XRrbrxCkw/Ygdn1XFb+6nLDTdLntPMRI60=;
 b=sQtoVHvfxjv748frI3wf1ltyXUvMIQ2SALSKzV4eNgF7u1Q8p8WINovQRO4SmFqRXF3XOnuz/nOv3NF4xF8eK2AVnEi9lAEFb6qpVIbobymb5VD47XsNZdwlzq0W6hHNsXuj0JLKgNGbjt9sLOOAFWK7/WlEuAaxDerDvP9FokVCI6s1iWoUOSqtqxDEd9FMfUhKkC200LprHXo9GU+VN1tS8j2gbNajdFsoN/DNffSG3sjL2svbCj29l76dMqp3Y7ijI9feUjrHDmXw4mrwn995eyOMjHzZgpVyLRlHxl+YTThisADNLFfRT5Dq/ry5b+vyRDPZF0zg6I+efvPujg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPF56FDAD370.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 16:22:34 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:22:34 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 2/4] drm/xe/pf: Allow to configure execution quantum for
 range of VFs
Date: Tue,  1 Dec 2026 17:22:17 +0100
Message-Id: <20261201162219.22723-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201162219.22723-1-piotr.piorkowski@intel.com>
References: <20261201162219.22723-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008BD.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::68e) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPF56FDAD370:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ca07f54-a490-4a21-2e06-08df4fc74e74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: QyE/O0sS26Emfcpjvf4xtYgd82Vzguv4xrNy86VQauIckkvA0StI8g0oOtJurkToKzgTo1P5taeiAvf+tqDLJz12oAYEIKv1AucvGnaAIZIQv/QNMBJscJ/iP5NQggNFXe0OEJGq9AVKNJMtVBoFs9gxs/bdWBkerk5bj8pjmKHKYap71ZxE6lP1q6cXcSBnT1OmFxJVVUpu3DTE34E1jOYR/MZAjyZRlJlWEUZgJMIgkLe55Oufy2bSiLnZS9Y9jGSP37xxVxzDaIBGvvA6vdtRoft6zMEPm3nG18pJXXYu9TPyBd07bdK03bKsiWOXkw3LR+XaaYFcvS3uaF4UioXbP6rfMZsDWzPUQ7ohzasEAtt5l9KjyzHc5xQYz6jHVKGFIOHRi9uUyUCq7OIn2o7ZpSp1RW4D02nj87BDlAPIsmYqvab/IhvQ4296w8O7yX/v+0dFw319ylgf6+6Pr+hqrifcLq6+8zaboA+Aix30v9hZn5aQ4cxjieCNEaHzrxMEt4tJd9UQ9MmKta9rHMN+YSUIVo1BbkQyyHWShlj/5ZbTx62MkWIODtW4g16/ti30ivnyib1xnAqqhlMSLsfDL5mFaHo+1L8rkizSXpGlMnJAvqkc//wh++1D7I2PYrSrooCJtCQdXkBXG4jmJByjTAFZfkY2xMtWirIU7No=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWdsUzFiS0JPM3R6YmtIeHZMU2toWVNra3hSeVNlL2JiR3dobmkzSE9pc0M2?=
 =?utf-8?B?S0lMZHZoVzlSZHZ6V2RFYklRNVVZdDZCd0R5MXpKRFJxWGJFSXhvcWovd0w4?=
 =?utf-8?B?MU9rM29ZMDF3c2JXRlhIUTBqL1AzOE5BZCtLdzEwMFFkb3NTalZwVUFQdXBD?=
 =?utf-8?B?ZjhSTHdqT0haVFZjNm1iTU03dTNlcE9NaVl6aXpnbElRTUR3eElqd24yRVhj?=
 =?utf-8?B?R2FQZ0c2NnBib0IrNkt0bVNVNkhhcExITWgwYmQrR09wZUZzU2FERVNNRVlZ?=
 =?utf-8?B?c0JIUWVUN0d4eWJHckxXQ1E0N2JqM2ZqTjJMQ21EVUdFZFhoWEFSNEI4Sksw?=
 =?utf-8?B?TXhpSmlUNnZMNlVLNk1uSXUrNDZMUzAwYTlsTExuYzhiZVhKVW1nMGx3MDMr?=
 =?utf-8?B?QzY4UGhTNTBCNnBNRFlOWmphdm1mYlUwT0FiVm5CeEVnK2NheEpsQjhNakh3?=
 =?utf-8?B?OXVjTzkrKzlEOHR6ZSs3cHluZWxmclQ3QW1BK0VIVkxCYW1TaCtJTUgxQStD?=
 =?utf-8?B?eXVjUGVDaXorZGNvYy9vd0krRjE0T0h1SytXN3hGSHRZVnNyZjV5OGswTDV5?=
 =?utf-8?B?ZHFlUjFoQjNGdHZkZS9yVytRQkJsQkVUeUxFQkpFM2NYV2pMUHI1QkcrcUhO?=
 =?utf-8?B?MFdoeUFmbkx2bGdodHRaQmQ0QXN2eUU5N1Q2cHhXTThIdGlZc3U5dXRpV2lm?=
 =?utf-8?B?UkFQOTZYSHlCa2NTMXNsbU9YR3ZJZlJjSFE3Um9yS3UyUkZEaHRhQU1kbXZ5?=
 =?utf-8?B?MHZLMTVadXNOZ0lpeisxT2ExKy9Ma3RkQTR3MUI5dk1nY2JSb1B2VDBxa1Fz?=
 =?utf-8?B?enlVZnNNT0ZjWWhKdlJMUHpLTWJ1Z1BCN3JmcGlZSEljOUpKR2Y1NHpWYUpP?=
 =?utf-8?B?djljbkhpNUtOVndRL0hkellWU01kQzM1VUZOWUMzeEVyUFlYN1dvSFJzTVlU?=
 =?utf-8?B?VjdYQmtuaW9SSjlWVHRQZDduZUFvL1hjdWR6Z3VBbEM4WkU1MDRQZGlLRGRQ?=
 =?utf-8?B?Nldya05iWEFadmZBOEF6dTBIS1dSTUpxK1YraXJHZkFCTHlwY29pb1ZxZkJ0?=
 =?utf-8?B?azRvUmUxZFZCS0xtTFlkVlNvTHhCVUE4OTR3MHp2cnRITGJDeHJML0REWDZs?=
 =?utf-8?B?azJkekRPUk5pRzFwNitRQmhEbUhjNGdvQmlXSXI2WlpMVlJOektMUUdkNDB0?=
 =?utf-8?B?em85Q0pJVVNTaGE4UFRqKzdvQzk2cUVEYU53NTN2V29NSU5Pem5XR05Jd0pQ?=
 =?utf-8?B?TXBHcW4wbS9DQjNUYXhDK0JIVTJtdHBPZUlIWVBhdUh1b2duR0lTWTdnS2FJ?=
 =?utf-8?B?Rm41UkpJcXRFOVovK3J6UGlEdkc0d0RTbUN2SFpRWVpBc1dWeFBXWHovOEhR?=
 =?utf-8?B?L1FEK1cwdWVOYUFob28rWVFPWVlQN2g1TFM0bWdjVWFxMy9wT1pGSHpRc1lu?=
 =?utf-8?B?R2ZsUUt4VU5BNmExcXFtTGlqQjFpUUZQdlNiSURzakNGSHNMdGdydG8rL2Jo?=
 =?utf-8?B?eXlubk03SUNRL0JwdVlFMlRMT1I3KzhsSnp4L1J4UHBnYjIrZHdmOWV3U0s4?=
 =?utf-8?B?QVNST1VsZ3VnZVBLcWJ3VHBpTHJLTElnVWM5TXVCTTg1RmptWDVYNmxuNXJm?=
 =?utf-8?B?Rm1ma3Avc01hOEM3WHZGdG5YZEt2MTRjZXBZMnJPQWE5TmNZSlJWbEQwamlk?=
 =?utf-8?B?anExQkthZnNyb3VzTlJYL0NlRUxEUlZpRFRqRHdhamtLWklKUWFxQ2ZDeXR1?=
 =?utf-8?B?aTRQaFpqVkhuaTU4SkNjTnZDMkFndlZERWF3eXhVQUxzMjdCVXpzSURaVXdG?=
 =?utf-8?B?U0pxWVBKbmhvVithRXhvbHNCQ0g1RW81ZnRjOTFqTmZ0Tk84MXZ0Y3dvaVE1?=
 =?utf-8?B?d0Z5S1dSUlVDYzI3SW4wRkE0RklCOXB1QnQ1SUN4VDVpMDlFdWRCRlQ3ZVJt?=
 =?utf-8?B?VW1yajZ2cTJ0SUVxelBRcEJ6a3UyYXg0Uk1Nd1lGK0dzSEYyekhyK3JOY1pI?=
 =?utf-8?B?SEhvM2Jva1UyaVY5WkszdWxPNTNFS2g2YU9sTU5UR2FaWS9BcjFaR1JRZjUy?=
 =?utf-8?B?U0Q1UE1JYVVXVE9WNUZNN01Pakxzd3p0emUvdW5PY1MvRHduV0szVUNKN0JO?=
 =?utf-8?B?YklvV3R1UnQ4R3ljclhrUlp0dUlLZHhJYUhJUldldFVYNWJjZk42Q1JCc3RC?=
 =?utf-8?B?ZkFGUTF2NTl5TzhNWUxmQXUvWDlldk9scHZ0UUI0akJiSEpTUytDR2M1a3pl?=
 =?utf-8?B?d0g0UGVMNW5YazNLS0ZzZWlRZktvdUFmVHNOWUNZWkNLdUoyLzV1eWF1dXpX?=
 =?utf-8?B?Mktsa0NqZDVXRzNCNFREY0xxVGt3VDF4NWgxSTBEeGxaQjd6bitJVnlDMEsv?=
 =?utf-8?Q?UOZ7JigseOtieygA=3D?=
X-Exchange-RoutingPolicyChecked: VAx6VSje5XNrHkosE2lu4F3haL5l4ArhthTzYvxf5F+wZ06hxykKiUfXsBSXexiPmzPT/4V2vi7iC96KdYS0TJ8n93UdWcaMLXRUlUDoNKACueYtorwriYwDclYOwWByYc1VEYQ21a/KQGf8rn/UtgOlNsT8z0IKB7rE2My1Fc+WAxKuhmCq+BHJh6UhF8txScGJv3CV5Qt+eT3ACAWyZm7xfSXvyIOzaHsuf0A99DfqrHjCzANUaVSPeaFQsRbSJPogc5bbmPSZTgm2s1vJZDmHHYYqc3bB3n/xDwZJQ700QJHswzI7gsvYQ4Y1aAFuym9Pz3QVF8yHyJQMbeG1dw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ca07f54-a490-4a21-2e06-08df4fc74e74
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:22:34.4206 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SGc8GZ5cbUVfjKMG499IspMFYTCit9r5981+lqZ4MZ/8p9/vTNm4QGz+LHYGMVa+CYLtxpK9Egbwghdct7NWnfcLJZPXyWfuBat0g2Cp3uA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF56FDAD370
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

We already have a helper to configure execution quantum for the PF
and all VFs at once. Add a variant that configures only the given
range of VFs, as we will need it to provision VFs using the VGPU
profile, where only VFs defined by the profile shall be provisioned.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 22 ++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 4935936fff946..d84b5279d7ea2 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -2288,6 +2288,28 @@ int xe_gt_sriov_pf_config_bulk_set_exec_quantum_locked(struct xe_gt *gt, u32 exe
 	return pf_bulk_set_exec_quantum(gt, exec_quantum, PFID, 1 + totalvfs);
 }
 
+/**
+ * xe_gt_sriov_pf_config_bulk_set_vfs_exec_quantum_locked() - Configure EQ for many VFs.
+ * @gt: the &xe_gt to configure
+ * @vfid: starting VF identifier (can't be 0)
+ * @num_vfs: number of VFs to provision
+ * @exec_quantum: requested execution quantum in milliseconds (0 is infinity)
+ *
+ * This function can only be called on PF with the master mutex held.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_bulk_set_vfs_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid,
+							   unsigned int num_vfs, u32 exec_quantum)
+{
+	xe_gt_assert(gt, vfid);
+
+	if (!num_vfs)
+		return 0;
+
+	return pf_bulk_set_exec_quantum(gt, exec_quantum, vfid, num_vfs);
+}
+
 static int pf_provision_groups_exec_quantums(struct xe_gt *gt, unsigned int vfid,
 					     const u32 *exec_quantums, u32 count)
 {
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 0d45dc9672e7b..3927b5f4d46c4 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -58,6 +58,8 @@ u32 xe_gt_sriov_pf_config_get_exec_quantum_locked(struct xe_gt *gt, unsigned int
 int xe_gt_sriov_pf_config_set_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid,
 						  u32 exec_quantum);
 int xe_gt_sriov_pf_config_bulk_set_exec_quantum_locked(struct xe_gt *gt, u32 exec_quantum);
+int xe_gt_sriov_pf_config_bulk_set_vfs_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid,
+							   unsigned int num_vfs, u32 exec_quantum);
 
 void xe_gt_sriov_pf_config_get_groups_exec_quantums(struct xe_gt *gt, unsigned int vfid,
 						    u32 *exec_quantum, u32 max_count);
-- 
2.34.1

