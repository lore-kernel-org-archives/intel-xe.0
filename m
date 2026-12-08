Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0075606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BebwmMEC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B635810FA2F;
	Tue,  8 Dec 2026 12:09:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92E9B10FA2F
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731770; x=1828267770;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=jQirAEQEfvpRZefSQCPVv+joq+rhZZrk26G3q9VKKAw=;
 b=BebwmMECWfvaW8YrSqHdOobmAypZpzw1fTigpiUC7a/4OF/fTCcn+Sd+
 tAHUQCDZFGNebwQ/BXqnT/fvs2tau/G/5XnAsTFEt434q0t1Vo5dBrfzi
 9KNHmIYI/4irqyf5pcW51woNizZqUHsdQezFMz9QsTu/PDQzCwzzm9HQ+
 27xvSemNMirlQeAD0E1DwnsWPw015lnMAHfCg556JriLDhxDLdkD+wv+X
 0PayObVeNE/PZGZzug8MnygCuLjXq7OQd1/E/Zvw7CogolIrNWtTyGxlK
 85BCzfZK4fMfLvxLOrTslJO+qBqwF1n14R2j2b1jNZjNfjQmSgC3jeIsL Q==;
X-CSE-ConnectionGUID: egKRB4x7Qry+XpT/qLxAzA==
X-CSE-MsgGUID: rGWd09zgTYawHbiP42TMjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5596877"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5596877"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:29 -0800
X-CSE-ConnectionGUID: l8zcDBmhQzOKvxahRXyRFA==
X-CSE-MsgGUID: 4Nu3i42ISFyv7ogTSb2qzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14906259"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:28 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:09:28 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.70)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNijn8uW/7kt1uwSPC4oQft8anyDEC2HKPep5D6CCp/SXoNKRB2qjDD57sHptFpJCaKeQO3O7fULR0Om6nt4zYsQFFFHdiB1RRp3Xutbf+RpPGlSE7wqyglX0dBBq5aGmIVo2NiXiZv4Pu8KZtFcAZXCDSBmEC87LomAiaZpFuoqqGwQDyET0hiWOm4tD4aw5KlHsfP7SmEC3KG4uUwUOy1egY7ZowtARx+JKrf8x3owjIyR/ZR2laA9nxbPCyN8PNvzp1kxE2yRM04GU6CS/jXAXJdEIZtsnrlSD0RNGsXoMC27FvQ9cPJXdGcB65oUoivyUfdcU8f57v4EuHjuBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jQirAEQEfvpRZefSQCPVv+joq+rhZZrk26G3q9VKKAw=;
 b=VJYVuAFfufCJnmBQaGlc8oUg7SjVLhpYzWnQuEdxCfEGVe0K2jYHn8Jf20BembpK4QXLNo/2Qhsuj7K+t8tE3YNiJy+9ZRefyrdCqscX+brCw9PgSCfFM5/zeU92onyfBlZW6GxvxpMRGXHWIziwYmrkqKEfYHvG6EPdKfwXpo04vNnE3GlzsEbznjX1/m9vYJ4Sn36r8UN7EGmSXLnbMRF+6Rk8dTyFHmqiogL79rSXqJuyJrya9CfWo7R7Dfo060AbKyzlIaWZC0e5gnsx8tO2x7DdbG0fiMSKZrugCsU4TtCNajewOQbULpH3xu3PAvR2GAZhDoIdkE1kk1YI9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:09:22 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:09:22 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v6 8/8] drm/xe/kunit: Test VRAM pool allocation
Date: Tue,  8 Dec 2026 13:08:38 +0100
Message-Id: <20261208120838.1094716-9-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008B4.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::68a) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: 10b36e1c-718d-4c30-809b-08df55241835
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261102130727099003|261026121527099003|261022113327099003|261022115727099003|261022075727099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: GOB+01MRJNCmnp2f4DWMtOdc1PuJZKWbNI9UjyYgprBH4XdVSl2Z8F8OUNwu6YUN+sRHEelz3/u4mM/TKkOugQmEb7uumowGzKg9B2wR0GfRnVyCOgmwv0DyiUKpAIAMPQ69QK8GhV1f3ccLhguZK5tTXK4ui7Z8cVdSKYZ6X+9H59jGNzF8PK22HcY7oIhBr54EZBkiYVqbVX4RHhj3+qVWTWxfGnghM3bSJUkcOQLyJD4MH2xbmP8VlIsQaR1xBpeSyopMtIiJj4bPR7w2JeNRJgOQHzIDQ5S0K4bA/Oyy/TtCntcKuoqW+k+Y6gqlGfASZNToJTwdsKYVexktt02A2G8e/K9kUX+z+mNc0U0zSz38jSO/Pyk9KttqRm+cHHexmcA5NatmWN+zH2ABqBEfVZtNV4GQutWhnbJLlY8tXZUphsnanSjvphzusxtQbt8FWkTktEbXjgXg9EWVVg2RxbMsy6WI5ETPLEa0HhIUfGiBJ/XLcFTrgOxAHsaqoZrc8rKECxeSjeywGRXyuG1nPnwh5lOHp9r2g+4uOa21IXQa0t2B39CHp5yO9TGq3jn79twVMCqyoONcmxfX9+aLuIdP2VrNoFN1Yi5ssgSynSCINE7P2n2NfV96TDO0pjjKaus3G5miSH/TA3L+I9McTFNChxeTg5ryk0C+bHQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261102130727099003)(261026121527099003)(261022113327099003)(261022115727099003)(261022075727099003)(261009223027099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z1c1elVDV0FWSFB6dXZ2MkZMR3ErK3pHNVI4dk82di9RMzY3Wk5IRS84TU1k?=
 =?utf-8?B?Y2Fld1ZYcUdzYVp1ZXpJSXZnekhhOTE1TXNkcHI2MysxdVNTNGJDN0l1M0Fs?=
 =?utf-8?B?YWdCenNPQmp0bm11VWpITHQwVW1aNStKYXNXakFKOUZpbytaaW9icUlZemFT?=
 =?utf-8?B?L3NqUWNLcGI4L01CbWFORlEzNWw2VnFPUHRkblREaEdTUEplRVJ3SDRyMlJM?=
 =?utf-8?B?dHdUSUtDMmYxL2dpUHFhM0hCV2RVQ2prbTZwdjQyNTdTazlpYU5DSDdhK3Ja?=
 =?utf-8?B?S1R0SHRoOVhZNzc2emhTMXo1dE9PSFVSZFM2Mi9xQWhFSDZBMUFBVEp1NWph?=
 =?utf-8?B?RStwMlNQTENTdDZQYmJ4UEZyMDhtanozNTgxcUpOZjVkTDkyQzNGcU0zaGZV?=
 =?utf-8?B?S1dCeENwUytub0tHRHFDWlJkT3BKSzlEN1BRcjBkN1FjS1lldjlsalZtNzBN?=
 =?utf-8?B?dnAwQ1lWdmxDSzRTVy94TFVWdTRYVmdwY3phY3I1NDZFSGV1RzE2em9yWW8r?=
 =?utf-8?B?VUVncE5qOU45bWtVd2xGMWY2ZE1xelpCOXB1eGlxOHBWU2MvaFlHZW1UNkNR?=
 =?utf-8?B?L2dRVXhWNGtLYzhoRHF1emNuVU5qa2dnUHRiZGVTKytIQ2oxUUZwZFlSd1k5?=
 =?utf-8?B?dWtGSUpKNkJ1bEt5MXJrUlc2VTRqaHl5MU9XME9VdXZJL2w2RlJQK3l6bEE1?=
 =?utf-8?B?S3Z5THl1cTdGUEt4VXlxRWJ2N0pkcmdxY3pZSkl6NEZjTDNqcE05b1VVbGVO?=
 =?utf-8?B?NDNoRnAzZGU5b2lYazNwanBSUW5nSktaS2YwbWROcHRGeVA4V01IZjVZZ1Nw?=
 =?utf-8?B?aXAvM2Z1OFdNNTlGOTIyZzNaOHVmVVBaWENNdlgxbXJrQXd2U0ZKRjEyWlRI?=
 =?utf-8?B?VFhUcjAyeGdlZHhMcWRoVmV4S0NhdHJSQ3ZjeERKQTUxMEFvalEySjJZZTgx?=
 =?utf-8?B?eE5mcDVWdFlSWVdnVTZXSWw5OTNwYUFoK1NVZnY3OFVsaWFsQ1lJeFJzZ3gv?=
 =?utf-8?B?QVpYQW9FaWZoR0ZUT1ozNGVRMHVON1o2TUx0eDVocFlOV2xQY1pMUk1yeDNq?=
 =?utf-8?B?bGFhaGJocmV0ZFBhVzZWdVBvT1JRREJSYWFPNG12M21ybDQzQmE5RmJlY3dn?=
 =?utf-8?B?aVRta2x3eTEyalFjSDRMWnpLMlRoZE5QbG1Cc3lMMVBqU1JvTnd5TzlPcE9B?=
 =?utf-8?B?eS84WjVrMHk4a1cxUVd4NGtzN0o0bVJsR2QzQ0FHbFkwWXpRbkw5ZVIwM2tq?=
 =?utf-8?B?MWo3aVNvYTN3azZmOHJXUjJFWU1sYmdsNlRmMjVjRlR6YmRqSmdqVHJGay9R?=
 =?utf-8?B?MDI1WXQ5SFIxS1RPY3lDWWpRNHl3Y3ZEVDhqUU9ON0huODNjWlZhekxXTDNC?=
 =?utf-8?B?Z0RFdUl6bDkwMytJblVibmVyd2wrREFSL3QybjRRQmVlbkhoK05oc0FOUDFW?=
 =?utf-8?B?TlQyWFpmRU14OS9DeDNtQTR0d09VUmdwLy9FV3hoRVd0bVJMYjdJaS9LSzNR?=
 =?utf-8?B?aVkrdjZTUlZLeVRBWkxpS3R5SnBjSjRsTUhhbmRJM3FPVUNhdC9YeUhHa1lR?=
 =?utf-8?B?WGNyWjF6NTlqY1VCZDdsbXVPazZUVGZqT1ExRDJVVFRJUUxzclFCQ3E4c2xq?=
 =?utf-8?B?UWxVTk9iREk0Tk9FMW9WUWxiUHB0ZkY0cVRhMTdyOGJXWDVabFFVSlBpb09V?=
 =?utf-8?B?OWJmU1gyMmtqZGVhWkxCR0tFYzVaVS9BZXd1bmVXL2ZKendxQXNXcSsvOWlE?=
 =?utf-8?B?aDd6YlpHUnJGeFBFUS9PU3pEbXVXQmVFNjBvMmNPb3NzcDdBVkpWbSt5eG5G?=
 =?utf-8?B?bWM0eXVnSFF3VEQrQlhGMTJoS1oyUHlJMnRNZU5QVXp5YTArTFZsejhqMUFw?=
 =?utf-8?B?aERpUlA2Zkw4R25SNHZ0YVVIV3lUdDRtNHl4VkdZL1hrcDhxRVk3b1VoQkhI?=
 =?utf-8?B?dU1MdEFKRW1XQkN3aXdWWFowNkVIcUNEcEhaRXJFYzFaSkxWQ3RUYkRPMXhH?=
 =?utf-8?B?VG9aaXg5NUI2dUNuV0hZUy9jaWd3M2VjcDkwOEw5QUpWY1BnS0FEV3FDOTI5?=
 =?utf-8?B?ZW9VNElDNE5JL0hOd3lBN1ZQd3RMdHUzaUthY08wR05ab1IvUGNBMHQ2MjN5?=
 =?utf-8?B?VGNQZm9pRTlyaWpxWU1NSXljUXp6aTRLVlVPTzM5anJwQ0pQUmZtRGlaMVF3?=
 =?utf-8?B?Vk5IZ0lnbVVCcWxFSHd3b0JwLzN1dldWL1pEM0RQRWdrMWhsTkpWUmF3a1Nk?=
 =?utf-8?B?ZDZ1L1BNMnBTbFhRWW1pSkU1YldYMFBJUzlNWWZpdU9UWDRzazk1ZlNXWTF0?=
 =?utf-8?B?SHAvUnJBUzI5cU5ZQTZ2Uk1ZZ2RLWENvUHZSTFk3Y05RUTlrcjM2MlRKV3FS?=
 =?utf-8?Q?/ci3mTkSCecI4Lhc=3D?=
X-Exchange-RoutingPolicyChecked: DnvjGOLM33oQBhBE2g5aCgFQkIV8IaPNBoTfllxPdQIaCqdOT8cXXMR1G8ztYDHjqdx0gLNCKFtv3Ra5KPsGPAGnPBirWLDfWfPXoTAbRgJzW3DlnbhjaOg1EKSf7uQqhjTyZL3Z0Ws0bMSLJwE7l35GH+dAI8rMkShXPxL44Ok3fX3waFOvBaCWs3IuZd2z3ilwzblb2E21zXC+0M5/IPMwfHcebKcuogCveT0KGSOO97nE3zfMcDFljvuBn24KVJDQ9MDnYuM4HDG3vTwN+EDRiXNeF83acEwBIA+ZgkBOJCJGBdvsX6LebLNsGBW0tDjehpaUspldtVtYJgW7CQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 10b36e1c-718d-4c30-809b-08df55241835
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:09:22.5124 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qsNoiZAdeTOEBZVzx7ETY1kM9ashMP+Qw9aNY9SEudNANelDHMqBf3ge06uJ+7lxjxcvvb1bWbRvqroO7IHbx+r5DeHJMbT5bTRxxYYKpBU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add KUnit coverage for the VRAM pools of a tile: the default general
pool and the kernel pool aliasing it, carving out dedicated pools up to
XE_TTM_VRAM_MGR_MAX_ZONES, also on small BAR, rejecting invalid pools,
and fpfn/lpfn clamping in xe_vram_pool_place().

v2:
 - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
   that the suite is not built into xe.ko when the KUnit tests are
   modular (Sashiko).
v5:
 - Follow the move of the zone layout to the VRAM manager, finding the
   zone of an address is now tested with the manager (Matthew Auld).
 - Rename the test file to tests/xe_vram_kunit.c.
 - Test carving pools on a small BAR and the rejection of invalid pool
   purposes.
 - Keep the fake device data static and include the test headers with
   the tests/ prefix.
v6:
 - Expect the new pool at the top of the region, unless on small BAR
   (Sashiko).

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_vram_kunit.c | 204 +++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vram.c             |   4 +
 2 files changed, 208 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_vram_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_vram_kunit.c b/drivers/gpu/drm/xe/tests/xe_vram_kunit.c
new file mode 100644
index 0000000000000..c023915f54acc
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_vram_kunit.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "tests/xe_kunit_helpers.h"
+#include "tests/xe_pci_test.h"
+
+static int xe_vram_test_init(struct kunit *test)
+{
+	/* test->priv is restored to this pointer when the test ends */
+	static struct xe_pci_fake_data fake = {
+		.platform = XE_BATTLEMAGE,
+		.graphics_verx100 = 2001,
+	};
+
+	test->priv = &fake;
+	xe_kunit_helper_xe_device_test_init(test);
+
+	return 0;
+}
+
+static struct xe_vram_pool *tile_pool(struct kunit *test, struct xe_device *xe)
+{
+	struct xe_vram_region *vram = xe_vram_region_alloc_tile(xe, 0);
+	struct xe_vram_pool *pool;
+
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	vram->usable_size = SZ_64M;
+	vram->io_size = SZ_64M;
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, SZ_64M);
+	pool = xe_vram_region_alloc_general_pool(vram);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+
+	return pool;
+}
+
+static void general_pool(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+
+	KUNIT_EXPECT_EQ(test, general->purpose, XE_VRAM_POOL_GENERAL);
+	KUNIT_EXPECT_PTR_EQ(test, general->zone, &general->region->ttm.zones[0]);
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(general), (resource_size_t)SZ_64M);
+}
+
+static void kernel_pool_defaults_to_general(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_tile *tile = &xe->tiles[0];
+
+	tile->mem.vram = general;
+	tile->mem.kernel_vram = NULL;
+
+	KUNIT_ASSERT_EQ(test, xe_vram_tile_alloc_kernel(tile), 0);
+	KUNIT_EXPECT_PTR_EQ(test, tile->mem.kernel_vram, tile->mem.vram);
+}
+
+static void pool_create(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *kernel;
+
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, 0));
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_1M));
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_64M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+
+	kernel = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, kernel);
+	KUNIT_EXPECT_EQ(test, kernel->purpose, XE_VRAM_POOL_KERNEL);
+	KUNIT_EXPECT_PTR_EQ(test, kernel->zone, &vram->ttm.zones[1]);
+	KUNIT_EXPECT_EQ(test, kernel->zone->offset, (u64)(SZ_64M - SZ_8M));
+	KUNIT_EXPECT_EQ(test, kernel->zone->size, (u64)SZ_8M);
+
+	/* Without small BAR, the general pool keeps zone 0 starting at 0 */
+	KUNIT_EXPECT_PTR_EQ(test, general->zone, &vram->ttm.zones[0]);
+	KUNIT_EXPECT_EQ(test, general->zone->offset, 0ull);
+	KUNIT_EXPECT_EQ(test, general->zone->size, (u64)(SZ_64M - SZ_8M));
+
+	/* Both pools use the same region, manager and placement */
+	KUNIT_EXPECT_PTR_EQ(test, kernel->region, vram);
+	KUNIT_EXPECT_PTR_EQ(test, general->region, vram);
+	KUNIT_EXPECT_EQ(test, vram->placement, (u32)XE_PL_VRAM0);
+
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(kernel), (resource_size_t)SZ_8M);
+	KUNIT_EXPECT_EQ(test, xe_vram_pool_usable_size(general),
+			(resource_size_t)(SZ_64M - SZ_8M));
+}
+
+static void pool_create_invalid(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+
+	/* The general pool always exists */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_GENERAL, SZ_8M));
+	/* Unknown purpose */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, (enum xe_vram_pool_purpose)2,
+						    SZ_8M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+}
+
+static void pool_create_small_bar(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *pool;
+
+	vram->io_size = SZ_16M;
+
+	/* A new pool has to leave CPU visible VRAM to the general pool */
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_16M));
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, 1u);
+
+	/* On small BAR, the new pool is carved out of the CPU visible bottom */
+	pool = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, pool);
+	KUNIT_EXPECT_EQ(test, pool->zone->offset, 0ull);
+	KUNIT_EXPECT_EQ(test, general->zone->offset, (u64)SZ_8M);
+}
+
+static void pool_limit(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	unsigned int i;
+
+	for (i = 1; i < XE_TTM_VRAM_MGR_MAX_ZONES; i++)
+		KUNIT_ASSERT_NOT_NULL(test,
+				      xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_2M));
+
+	KUNIT_EXPECT_EQ(test, vram->ttm.num_zones, XE_TTM_VRAM_MGR_MAX_ZONES);
+	KUNIT_EXPECT_NULL(test, xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_2M));
+}
+
+static void pool_place(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_vram_pool *general = tile_pool(test, xe);
+	struct xe_vram_region *vram = general->region;
+	struct xe_vram_pool *kernel;
+	struct ttm_place place = {};
+
+	/* A pool spanning the whole region only sets the memory type */
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.mem_type, (u32)XE_PL_VRAM0);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, 0u);
+
+	/* On small BAR, so the new pool is at the bottom, below the general one */
+	vram->io_size = SZ_16M;
+	kernel = xe_vram_pool_create(vram, XE_VRAM_POOL_KERNEL, SZ_8M);
+	KUNIT_ASSERT_NOT_NULL(test, kernel);
+
+	place = (struct ttm_place) {};
+	xe_vram_pool_place(kernel, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_8M >> PAGE_SHIFT);
+
+	place = (struct ttm_place) {};
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, SZ_8M >> PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_64M >> PAGE_SHIFT);
+
+	/* A range set by the caller, e.g. the CPU visible one, is clamped, never widened */
+	place = (struct ttm_place) { .lpfn = SZ_4M >> PAGE_SHIFT };
+	xe_vram_pool_place(kernel, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, 0u);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_4M >> PAGE_SHIFT);
+
+	place = (struct ttm_place) { .lpfn = SZ_32M >> PAGE_SHIFT };
+	xe_vram_pool_place(general, &place);
+	KUNIT_EXPECT_EQ(test, place.fpfn, SZ_8M >> PAGE_SHIFT);
+	KUNIT_EXPECT_EQ(test, place.lpfn, SZ_32M >> PAGE_SHIFT);
+}
+
+static struct kunit_case xe_vram_tests[] = {
+	KUNIT_CASE(general_pool),
+	KUNIT_CASE(kernel_pool_defaults_to_general),
+	KUNIT_CASE(pool_create),
+	KUNIT_CASE(pool_create_invalid),
+	KUNIT_CASE(pool_create_small_bar),
+	KUNIT_CASE(pool_limit),
+	KUNIT_CASE(pool_place),
+	{}
+};
+
+static struct kunit_suite xe_vram_test_suite = {
+	.name = "xe_vram",
+	.test_cases = xe_vram_tests,
+	.init = xe_vram_test_init,
+};
+
+kunit_test_suite(xe_vram_test_suite);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index a74cf941495f9..f3cb4530ef58e 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -664,6 +664,10 @@ resource_size_t xe_vram_region_actual_physical_size(const struct xe_vram_region
 }
 EXPORT_SYMBOL_IF_KUNIT(xe_vram_region_actual_physical_size);
 
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_vram_kunit.c"
+#endif
+
 #if IS_ENABLED(CONFIG_DRM_XE_DEBUG_MEM)
 static void memtest_bo_cleanup(void *arg)
 {
-- 
2.34.1

