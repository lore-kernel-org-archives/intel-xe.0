Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCED7606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XapwA0yd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D93210E99D;
	Fri, 11 Dec 2026 12:58:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6236410E96E
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993902; x=1828529902;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ZeshUvV86SR6iNt5qcGHMimO/H5VzJcHANJaBygL8Lk=;
 b=XapwA0ydqO1TEY19dUS8zZ+cCD8+fWSGTGj6DZennbeD6zCa56Clw2jZ
 z6QzAq5JI5HXAfcntb9DzI3HTr5SUGY+QNZb6gGEUMadbCesnbB/TeVKi
 ne6XcmGl0Vk8q4GI36KWQw8st0gP2EsG9WDcuGazoCbbO4hA/q0C7EW0C
 RyZ8xvGTkxn6I1qiMOTsnA22Kbg2pfOzXiSTTlG/l0ZHaoDjrJ2UB2VML
 XzSBIy6+VjOwq6vyxgf7Bi9yX7jIWrTEVM+OYmLPqI6fmfLX9e5QVEzno
 v5UYR/5hmI9zdRwLs3tGmu8ymMaO5PUiNY6+MGWAiP3B8kUI3c/brBoeN A==;
X-CSE-ConnectionGUID: 8LcqNqKYRNCx5ybyR5gLOw==
X-CSE-MsgGUID: ra8Wc5MtTR6uZRU8ZjgQfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5919554"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5919554"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:22 -0800
X-CSE-ConnectionGUID: rgQLhRziRpSEQkp2sDGN8w==
X-CSE-MsgGUID: NBDJ7fjdSRqRhYtLJoUpMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16409424"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:21 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:20 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:58:20 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.22) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCkSw8KW8dxQIfCtR5oetOYJjUvelDIemSJAYfiMTvJrF5VsJfiEruk+ArN2pj+/v5w5tPZW8DS3jsAtY5E3dc9PU8vCnzGxm94C4YoYKCtz1V3UCVP9KyaAhg7UHJIaPWZnojJ/3qIt0FV2l6stDS8N/HGPPwCnoPnjCZjN4jPiocI/wigIkdQpU1IiriUHMZdVgau/Z5v2y7hm180Q8dCQbBOlUy3bHcpoB/rZEeuHzHOMkWCmJKvNuK0A+ntFSc1+Jl+X+HFrNUsgwV1Vo+YbedmWdV/yAbuW4Z3IdhWZzGOw2R1eBwYhpdTISc74J4NwkMqCrL2VbPuljFBjMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZeshUvV86SR6iNt5qcGHMimO/H5VzJcHANJaBygL8Lk=;
 b=K3jGvUmxg2WxPtgCCKUy/XwDJh9lNFEV8ehlw0ap55D/sTl2oGyAak/a4IDawrnw7bhEWLh0aMT0mCNx5SG/mil+OhS9bU6lADU+51hkJ5Uxl/PZQ9gROYnyn0vADdWwMLRzSG9jKvWCxGYm5zmUU7u8ojKXXoNCUBTpY9uTOVN3230DmKBx410LOalPJbjiAvuWvXqTFnek1FLRI9182Nbic5nI/Kq+sDV1ySjqE/6bCrSkoKjjCa+s0AJaOywuUZjIZkL7JjAR+w+lS1eky2THmolUPpfd+q1IrRSrKk0khsmMUJSubMlVPvgE81Or+g23BTZ6rl/lKwjZ9QK1ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:58:12 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:58:11 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Subject: [PATCH v2 1/4] drm/xe/guc: Split GuC doorbells manager into usable
 and shareable pools
Date: Fri, 11 Dec 2026 13:57:45 +0100
Message-Id: <20261211125748.1342035-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0115.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::27) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 85f5a295-4fb6-4911-b2c9-08df57866949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261021123027099003|56012099006|261026121527099003|261022113327099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: tYT5NTD2EoGuRqyhnEKA1vhz+WtqmTTc5zWeB0eMxfRH5e6awJ6he5912/VyKGGz89mMUZ6I6nzhSpZbhgXCD0vAyO+5YhY9Ek2lQvXZE4XXO/8AByQO1hNahknHkDiCUt//qjpfpAF08lM5krT3Q8t3nc3CkayToiGFRn5AriB/N93pI0HWFvmdQGSUdy7laW8u8d950QoXFaqAReEnv+ETC0UCxC43kM2RG/SPHQeqArSW/d9bF7pu5SoztQWxzH8/vgUGhCNKCMCavRss3HMW2EpLghB25BiU2+OSEkhApGsdHvcVVprK2lk4UcvIzqEN4AcqCs/2J/4G9DkEGYLBy4Nn6k1DBrQa+K842QYD6UUt2uGnFeEuRR6eQN4IScinK23PUG6LELa+hATymxxNxwUTQw3ah+Pfk4+vsjIhk/KHjXvYOZphMbr88d2zj/JVWIwdRfsKyo9XjOzHqbJLj+oiL6f26Z5d4/7idDP92rURKDdzEa0B6Ze6+f3InksWQFq3YQE7bWirDZQk0cnTPYhlAOAqLHMByyzkrMOiFgMIcMFnwCEyva5mD2K3t3G5c4tMWK72JOQuG+e/a4xSIg9fy03ONway5GubwWp088JBNv3KjpffHXcaXULVS/0bza5/gnUCFcq/THCvwX6CBb0VN9jBYjMr2S2mCB0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(56012099006)(261026121527099003)(261022113327099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THJKcXFRdURreWRqSnZmMVNQeHZDZHZlMDNQYTk1cEwrM1QrWHNGMTVMUHN6?=
 =?utf-8?B?KzhuM3JBTEZIY2xtS0xBZjFEUldWRXlFRjh3aEI3aWg2U3dZVlphNkF2aXdM?=
 =?utf-8?B?RktVdVNZaEdHUWxpaklEalhEWHBUdStXK2xXRTA4b2xPd3d4Tk1jK0ZOUVpW?=
 =?utf-8?B?WUoyUGJGSkJ6VEgycjlPdnNESDhvbUNwUHAxQ21pU2JvUWZOdXZkV0ZzeWJ4?=
 =?utf-8?B?L0ZCb2FxMEZNT001cmZJQUEramRaQlRjK0FhNTJVQi9kdHpLSHM3OWE0ZUFF?=
 =?utf-8?B?WWs2SXFrQzV5Q0hxNFppNStKaUpJWXlNNngvY0xOY09kaDdERko4UkEyRUNw?=
 =?utf-8?B?YWhpR2xJL2JHYXZaVFZRR2U0NlJaemdNT2lQenlwTG9sM2FHbzRndDlmSFI0?=
 =?utf-8?B?V0tpbHF0MzdXU21Gc2ErVG5ZUy9VY3lma3hZZlgwZ3BEbUtKVGc1ZzN3T2JI?=
 =?utf-8?B?UUVVQjFiVktjdGNhNGtDVVdWNlhNMjl3YU4zSHVoZzZFWkVwZFpPUmd6b2lU?=
 =?utf-8?B?SE8vN1F3MWsvcDh4YzRpVUJBUVprWWorV2JtOXJNRW1FbnRHSUtxYjkrdXhD?=
 =?utf-8?B?MmZCUGEzdG5MVmRlU2MxMGNueG1HdnZFR1hTWlUxeklNREhjNThkakozcStH?=
 =?utf-8?B?Zm5lQ2wxR25FeExGQUhUTmFlcnltOXFMSkYzTU5LSkZVU25makNiL0FRT3Vs?=
 =?utf-8?B?ZUR5d3I0Z0xtY0xjckR3ZEJweWJCRGNCZER1QVZnRXozNXUyclIwZldFd2tm?=
 =?utf-8?B?YzlaSHh1VndnVTVvSStybXFic256eHYwKzJyVTVaZkE5OFQ4dDFucmF5L3or?=
 =?utf-8?B?ZWRWekF6UUN0RXY3SDNMUVlrNDRqZ3p0Qjd0cjVjUWFCWnI0c052SS9kTEc1?=
 =?utf-8?B?VUdqN3l6RjhXajgveTE0TG1MUEJSQmpaYU1Pd3hmYStOQXJUbkM0TkVIK0Zx?=
 =?utf-8?B?aTdnNGJUY1dhMk15dktCeXY0Y1VPbnhPdHgvOVVBRnJVdTVraWhzdXdzbmth?=
 =?utf-8?B?Ri9vMGNIYUdzeVk3YURVbCtKRVJSOUp5VklZWWFUOW9IL2g0Q2oySTgzREZx?=
 =?utf-8?B?YXJGR213Ri9yZS9QL0FnOVpLODhCWHhPU1cycng3WWp1aVMxRUJFWkZObWlB?=
 =?utf-8?B?dnBiUDVzd2dsNWM0SGcwbUloL2pwU2RSM0dlc0JIa3Q2Vm1uYkE1a3FjZHYv?=
 =?utf-8?B?QnMvaFZBa0diZUo3L281V0RISk9UN3V3QWtScVhRQWVjT1RobFZWK3VaZVUy?=
 =?utf-8?B?am9EMmQvSXRLU2JNSjFuelUwQ1JmMlg0bWpkUHk3NXk5clNac0loVG04VUlL?=
 =?utf-8?B?RkhsSWwvZ0JpaE9Ka1JtT1haK0NkN0c1NkRON2VSK2Q1VWtleUl4cW5QOWlw?=
 =?utf-8?B?VnFUM3pGQTI5UXd1OWtKNEYvaDRsS1ZkWGE3cmhuSTJzSG5VRFJJdkUyemJD?=
 =?utf-8?B?Z2EveDNGRkRHdHIzWTQ3d3hHRHMzaE03MHlCZThJN0xtSFJJK0l3dWxTZG14?=
 =?utf-8?B?ZGdMSE82STZFUkJ4MWpXdnZVeGxOZjFpYXJwSVNMZlVkZlM4NVRBSkNJeWtr?=
 =?utf-8?B?TXcxbEpEQU9sVUpGVlkzM2VWb1JWenNJU1NYcjJ2MVhGNC80TE5GSFVUUDUw?=
 =?utf-8?B?akZKUWFUWlpqQWVHSllwc0F1QzBWSHdnRk1CZEJjeDl0NmdkcWNlNHNyRGRR?=
 =?utf-8?B?ZWYrNUMxZ2RXOC90cUwrRzBYU3UwaVRvTUQ0c3JyOHhnayt4UExrRTVENzFS?=
 =?utf-8?B?NE52Q0I4c1FaYThReU5Td0hhVDh0dE9nSVduOFlVL1pTWWZ3Nytqd2NUZzJu?=
 =?utf-8?B?TGg2aHZkVkRuOER2a0xSS1BMb3lXc2NUSU9QWE83dXVMUWJMN1BCWGwrdDBM?=
 =?utf-8?B?Yko3VW1HOVhXYU5FN2hOUUZwUi80VWFoZzZDOTE2YmYvS3BvVGthZXVSaGt0?=
 =?utf-8?B?VmNFZE41ZDMySDk4eFhHWUJXQlVPWWhScnpsUDZjbEV3UWFRL0dWZTJVaVpO?=
 =?utf-8?B?SGN5d1ZoRVBUZjF4V1REQlp6NjA4R1JDNk5BaDZ5RExkT0RGOHIvNTNtNDl3?=
 =?utf-8?B?TmdXN29nUWZZRDhHUnJ6N0x5S1BmakEvYkY0L2M5TmpyS2FXSkVMcHZGSklP?=
 =?utf-8?B?bTB2R3BWeWNJOHJReWxjMFZzcDVyQ0syVVdmVW1nNlVIN3ZSY0dlSWpxR052?=
 =?utf-8?B?aFRPYVVIWk9oLzN4Nm5tTGpjQWRYQWFOOUc1bisyNml1b096K3FSYStFTzAw?=
 =?utf-8?B?VzB2OE1sQWRscUlwWFZMbVNvM1RoMXBMb2VnOFJlWTVuTWpQTHNQOVR6TG5l?=
 =?utf-8?B?T2RhVXRkTmJxazMvVUwzbUx5S1ZrNTNENFlDZ0JPV3FENDFvN1BvSG85UWxH?=
 =?utf-8?Q?Kv10LfO3YD57NMa0=3D?=
X-Exchange-RoutingPolicyChecked: H28haE/yVmfsFOBq9rsIFB7TLl+URh7PRlw19Yh9yoFS1IZjWBgZhwZe+9xEc67n8xAzco01uavAlzuL2m3zblmp3Yw1pmG5sCnYHQbMZAvomLOpYpnYUMpAHikRBN/oAGPhTeAII4RCf8OEGNnqqHsg+W6fWNsvYWA7/vHGnT6e75e2g8wK367wcsv68BiMAWVDnqpLB6Zidkm70KxmiMBGbVxF33hKcEBfClGo/z9uAizUswtJ5SyBh85OkmEyKDMYdADtHMW97LuWUw3YP1oWRKlBsQw7y6dJBJz07VSC0ogQP9aNcSmnZe1cctGKM9DP7gWbqrdacQm8Efr9uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 85f5a295-4fb6-4911-b2c9-08df57866949
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:58:11.7068 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sv3yuzEyI/1GPs1u0MsxpDw168x+8/mprXnuG9ZODdPRvi3SbxP2YBHdqFwb/lBezFlp4tY2fXy66XJXnu/HeKGM4F89lWEt/9YwauVs9JY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Modify the GuC doorbells manager so that it distinguishes between
usable doorbells, available for the PF, and shareable doorbells, which
can be provisioned to VFs. Both pools are represented as a single
bitmap and may overlap.

Let's replace the single-pool accounting model with separate usable and
shareable pools, add helpers for pool accounting and limits, add API to
reserve and release shareable doorbells, and update debug reporting.

For now, let's keep the current allocation behaviour by mapping both pools
onto the same doorbells space. This prepares the doorbells manager for
separate management of PF and VF doorbells in following changes.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c |  36 +-
 drivers/gpu/drm/xe/xe_guc_db_mgr.c            | 316 ++++++++++++++----
 drivers/gpu/drm/xe/xe_guc_db_mgr.h            |   7 +
 drivers/gpu/drm/xe/xe_guc_types.h             |   6 +-
 4 files changed, 283 insertions(+), 82 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
index a87a7b4b040a2..014f2dd6f3cc3 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
@@ -25,7 +25,7 @@ static void test_empty(struct kunit *test)
 	struct xe_guc_db_mgr *dbm = test->priv;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, 0), 0);
-	KUNIT_ASSERT_EQ(test, dbm->count, 0);
+	KUNIT_ASSERT_EQ(test, dbm_total(dbm), 0);
 
 	mutex_lock(dbm_mutex(dbm));
 	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
@@ -39,7 +39,7 @@ static void test_default(struct kunit *test)
 	struct xe_guc_db_mgr *dbm = test->priv;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_EQ(test, dbm->count, GUC_NUM_DOORBELLS);
+	KUNIT_ASSERT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
 }
 
 static const unsigned int guc_dbm_params[] = {
@@ -64,12 +64,12 @@ static void test_size(struct kunit *test)
 	int id;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
-	KUNIT_ASSERT_EQ(test, dbm->count, *p);
+	KUNIT_ASSERT_EQ(test, dbm_total(dbm), *p);
 
 	mutex_lock(dbm_mutex(dbm));
 	for (n = 0; n < *p; n++) {
 		KUNIT_EXPECT_GE(test, id = xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-		KUNIT_EXPECT_LT(test, id, dbm->count);
+		KUNIT_EXPECT_LT(test, id, dbm_total(dbm));
 	}
 	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
 	mutex_unlock(dbm_mutex(dbm));
@@ -116,17 +116,17 @@ static void test_range_overlap(struct kunit *test)
 	unsigned int n;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_LE(test, *p, dbm->count);
+	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
 
 	KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
-	for (n = 0; n < dbm->count - *p; n++) {
+	for (n = 0; n < dbm_total(dbm) - *p; n++) {
 		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
 		KUNIT_ASSERT_NE(test, id2, id1);
 		KUNIT_ASSERT_NE_MSG(test, id2 < id1, id2 > id1 + *p - 1,
 				    "id1=%d id2=%d", id1, id2);
 	}
 	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-	xe_guc_db_mgr_release_range(dbm, 0, dbm->count);
+	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
 
 	if (*p >= 1) {
 		KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
@@ -134,7 +134,7 @@ static void test_range_overlap(struct kunit *test)
 		KUNIT_ASSERT_NE(test, id2, id1);
 		KUNIT_ASSERT_NE_MSG(test, id1 < id2, id1 > id2 + *p - 2,
 				    "id1=%d id2=%d", id1, id2);
-		for (n = 0; n < dbm->count - *p; n++) {
+		for (n = 0; n < dbm_total(dbm) - *p; n++) {
 			KUNIT_ASSERT_GE(test, id3 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
 			KUNIT_ASSERT_NE(test, id3, id1);
 			KUNIT_ASSERT_NE(test, id3, id2);
@@ -142,7 +142,7 @@ static void test_range_overlap(struct kunit *test)
 					    "id3=%d id2=%d", id3, id2);
 		}
 		KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-		xe_guc_db_mgr_release_range(dbm, 0, dbm->count);
+		xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
 	}
 }
 
@@ -154,15 +154,15 @@ static void test_range_compact(struct kunit *test)
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
 	KUNIT_ASSERT_NE(test, *p, 0);
-	KUNIT_ASSERT_LE(test, *p, dbm->count);
-	if (dbm->count % *p)
+	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
+	if (dbm_total(dbm) % *p)
 		kunit_skip(test, "must be divisible");
 
 	KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
-	for (n = 1; n < dbm->count / *p; n++)
+	for (n = 1; n < dbm_total(dbm) / *p; n++)
 		KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
 	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-	xe_guc_db_mgr_release_range(dbm, 0, dbm->count);
+	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
 }
 
 static void test_range_spare(struct kunit *test)
@@ -172,12 +172,12 @@ static void test_range_spare(struct kunit *test)
 	int id;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_LE(test, *p, dbm->count);
+	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
 
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, *p, dbm->count), 0);
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, *p, dbm->count - *p + 1), 0);
-	KUNIT_ASSERT_EQ(test, id = xe_guc_db_mgr_reserve_range(dbm, *p, dbm->count - *p), 0);
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, dbm->count - *p), 0);
+	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, *p, dbm_total(dbm)), 0);
+	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, *p, dbm_total(dbm) - *p + 1), 0);
+	KUNIT_ASSERT_EQ(test, id = xe_guc_db_mgr_reserve_range(dbm, *p, dbm_total(dbm) - *p), 0);
+	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, dbm_total(dbm) - *p), 0);
 	xe_guc_db_mgr_release_range(dbm, id, *p);
 }
 
diff --git a/drivers/gpu/drm/xe/xe_guc_db_mgr.c b/drivers/gpu/drm/xe/xe_guc_db_mgr.c
index 6767e8076e6b4..57b775847ac17 100644
--- a/drivers/gpu/drm/xe/xe_guc_db_mgr.c
+++ b/drivers/gpu/drm/xe/xe_guc_db_mgr.c
@@ -48,6 +48,34 @@ static struct xe_device *dbm_to_xe(struct xe_guc_db_mgr *dbm)
 
 static void dbm_print_locked(struct xe_guc_db_mgr *dbm, struct drm_printer *p, int indent);
 
+static unsigned int dbm_total(struct xe_guc_db_mgr *dbm)
+{
+	if (dbm->usable > GUC_NUM_DOORBELLS - dbm->shareable)
+		return GUC_NUM_DOORBELLS;
+
+	return dbm->usable + dbm->shareable;
+}
+
+static unsigned int dbm_shareable_start(struct xe_guc_db_mgr *dbm)
+{
+	return dbm_total(dbm) - dbm->shareable;
+}
+
+static unsigned int dbm_used_usable(struct xe_guc_db_mgr *dbm)
+{
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	return bitmap_weight(dbm->bitmap, dbm->usable);
+}
+
+static unsigned int dbm_used_shareable(struct xe_guc_db_mgr *dbm)
+{
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	return bitmap_weight(dbm->bitmap, dbm_total(dbm)) -
+	       bitmap_weight(dbm->bitmap, dbm_shareable_start(dbm));
+}
+
 static void __fini_dbm(struct drm_device *drm, void *arg)
 {
 	struct xe_guc_db_mgr *dbm = arg;
@@ -55,22 +83,56 @@ static void __fini_dbm(struct drm_device *drm, void *arg)
 
 	mutex_lock(dbm_mutex(dbm));
 
-	weight = bitmap_weight(dbm->bitmap, dbm->count);
+	weight = bitmap_weight(dbm->bitmap, dbm_total(dbm));
 	if (weight) {
 		struct drm_printer p = xe_gt_info_printer(dbm_to_gt(dbm));
 
 		xe_gt_err(dbm_to_gt(dbm), "GuC doorbells manager unclean (%u/%u)\n",
-			  weight, dbm->count);
+			  weight, dbm_total(dbm));
 		dbm_print_locked(dbm, &p, 1);
 	}
 
 	bitmap_free(dbm->bitmap);
 	dbm->bitmap = NULL;
-	dbm->count = 0;
+	dbm->usable = 0;
+	dbm->shareable = 0;
 
 	mutex_unlock(dbm_mutex(dbm));
 }
 
+static int dbm_init(struct xe_guc_db_mgr *dbm, unsigned int usable, unsigned int shareable)
+{
+	bool overlap = usable > GUC_NUM_DOORBELLS - shareable;
+	unsigned int total;
+	int ret;
+
+	if (usable > GUC_NUM_DOORBELLS || shareable > GUC_NUM_DOORBELLS)
+		return -ERANGE;
+
+	dbm_assert(dbm, !dbm->bitmap);
+	dbm_assert(dbm, !shareable || IS_SRIOV_PF(dbm_to_xe(dbm)));
+	total = overlap ? GUC_NUM_DOORBELLS : usable + shareable;
+
+	if (!total)
+		goto done;
+
+	dbm->bitmap = bitmap_zalloc(total, GFP_KERNEL);
+	if (!dbm->bitmap)
+		return -ENOMEM;
+
+	dbm->usable = usable;
+	dbm->shareable = shareable;
+
+	ret = drmm_add_action_or_reset(&dbm_to_xe(dbm)->drm, __fini_dbm, dbm);
+	if (ret)
+		return ret;
+done:
+	xe_gt_dbg(dbm_to_gt(dbm), "using %u doorbell%s, %u doorbell%s shareable with VFs\n",
+		  dbm->usable, str_plural(dbm->usable),
+		  dbm->shareable, str_plural(dbm->shareable));
+	return 0;
+}
+
 /**
  * xe_guc_db_mgr_init() - Initialize GuC Doorbells Manager.
  * @dbm: the &xe_guc_db_mgr to initialize
@@ -79,60 +141,124 @@ static void __fini_dbm(struct drm_device *drm, void *arg)
  * The bare-metal or PF driver can pass ~0 as &count to indicate that all
  * doorbells supported by the hardware are available for use.
  *
- * Only VF's drivers will have to provide explicit number of doorbells IDs
- * that they can use.
- *
  * Return: 0 on success or a negative error code on failure.
  */
 int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm, unsigned int count)
 {
-	int ret;
-
 	if (count == ~0)
 		count = GUC_NUM_DOORBELLS;
 
-	dbm_assert(dbm, !dbm->bitmap);
-	dbm_assert(dbm, count <= GUC_NUM_DOORBELLS);
+	return dbm_init(dbm, count, 0);
+}
 
-	if (!count)
-		goto done;
+/**
+ * xe_guc_db_mgr_max_shareable() - Get maximum number of shareable GuC doorbells.
+ * @dbm: the &xe_guc_db_mgr to query
+ *
+ * Return: maximum number of GuC doorbells that can be shared with VFs.
+ */
+unsigned int xe_guc_db_mgr_max_shareable(struct xe_guc_db_mgr *dbm)
+{
+	return dbm->shareable;
+}
 
-	dbm->bitmap = bitmap_zalloc(count, GFP_KERNEL);
-	if (!dbm->bitmap)
-		return -ENOMEM;
-	dbm->count = count;
+static unsigned int dbm_find_last_zero_area_in_range(unsigned long *bitmap,
+						     unsigned int range_start,
+						     unsigned int range_end,
+						     unsigned int count)
+{
+	unsigned int found = range_end;
+	unsigned int rs, re;
 
-	ret = drmm_add_action_or_reset(&dbm_to_xe(dbm)->drm, __fini_dbm, dbm);
-	if (ret)
-		return ret;
-done:
-	xe_gt_dbg(dbm_to_gt(dbm), "using %u doorbell%s\n",
-		  dbm->count, str_plural(dbm->count));
-	return 0;
+	for_each_clear_bitrange(rs, re, bitmap, range_end) {
+		unsigned int start = max(rs, range_start);
+		unsigned int end = min(re, range_end);
+		unsigned int range;
+
+		if (start >= end)
+			continue;
+
+		range = end - start;
+		if (range < count)
+			continue;
+
+		found = start + (range - count);
+	}
+
+	return found;
+}
+
+static int dbm_check_quota(unsigned int used, unsigned int count,
+			   unsigned int spare, unsigned int limit)
+{
+	return used + count + spare > limit ? -EDQUOT : 0;
+}
+
+static int dbm_reserve_chunk_shareable_locked(struct xe_guc_db_mgr *dbm, unsigned int count,
+					      unsigned int spare)
+{
+	unsigned int shareable_start = dbm_shareable_start(dbm);
+	unsigned int total = dbm_total(dbm);
+	int id;
+
+	dbm_assert(dbm, count);
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	if (!dbm->shareable)
+		return -ENODATA;
+
+	if (shareable_start < dbm->usable)
+		id = dbm_find_last_zero_area_in_range(dbm->bitmap, shareable_start, total, count);
+	else
+		id = bitmap_find_next_zero_area(dbm->bitmap, total, shareable_start, count, 0);
+
+	if (id >= total)
+		return -ENOSPC;
+
+	/*
+	 * Spare is meaningful only for doorbells that are shared between usable
+	 * and shareable pools. Only doorbells taken from the overlapping part
+	 * reduce PF usable capacity, so a chunk located entirely in the
+	 * VF-exclusive part (or any chunk from non-overlapping pools) is never
+	 * limited by the spare.
+	 */
+	if (spare && id < dbm->usable) {
+		unsigned int need_overlap = min(id + count, dbm->usable) - id;
+		int err;
+
+		err = dbm_check_quota(dbm_used_usable(dbm), need_overlap, spare, dbm->usable);
+		if (err)
+			return err;
+	}
+
+	bitmap_set(dbm->bitmap, id, count);
+
+	return id;
 }
 
 static int dbm_reserve_chunk_locked(struct xe_guc_db_mgr *dbm,
 				    unsigned int count, unsigned int spare)
 {
-	unsigned int used;
+	unsigned int total = dbm_total(dbm);
 	int index;
 
 	dbm_assert(dbm, count);
 	dbm_assert(dbm, count <= GUC_NUM_DOORBELLS);
-	dbm_assert(dbm, dbm->count <= GUC_NUM_DOORBELLS);
 	lockdep_assert_held(dbm_mutex(dbm));
 
-	if (!dbm->count)
+	if (!total)
 		return -ENODATA;
 
 	if (spare) {
-		used = bitmap_weight(dbm->bitmap, dbm->count);
-		if (used + count + spare > dbm->count)
-			return -EDQUOT;
+		int err;
+
+		err = dbm_check_quota(bitmap_weight(dbm->bitmap, total), count, spare, total);
+		if (err)
+			return err;
 	}
 
-	index = bitmap_find_next_zero_area(dbm->bitmap, dbm->count, 0, count, 0);
-	if (index >= dbm->count)
+	index = bitmap_find_next_zero_area(dbm->bitmap, total, 0, count, 0);
+	if (index >= total)
 		return -ENOSPC;
 
 	bitmap_set(dbm->bitmap, index, count);
@@ -144,9 +270,8 @@ static void dbm_release_chunk_locked(struct xe_guc_db_mgr *dbm,
 				     unsigned int start, unsigned int count)
 {
 	dbm_assert(dbm, count);
-	dbm_assert(dbm, count <= GUC_NUM_DOORBELLS);
-	dbm_assert(dbm, dbm->count);
-	dbm_assert(dbm, dbm->count <= GUC_NUM_DOORBELLS);
+	dbm_assert(dbm, start < dbm_total(dbm));
+	dbm_assert(dbm, start + count - 1 < dbm_total(dbm));
 	lockdep_assert_held(dbm_mutex(dbm));
 
 	if (IS_ENABLED(CONFIG_DRM_XE_DEBUG)) {
@@ -158,6 +283,65 @@ static void dbm_release_chunk_locked(struct xe_guc_db_mgr *dbm,
 	bitmap_clear(dbm->bitmap, start, count);
 }
 
+static int dbm_release_chunk_in_range_locked(struct xe_guc_db_mgr *dbm,
+					     unsigned int start,
+					     unsigned int count,
+					     unsigned int range_start,
+					     unsigned int range_end)
+{
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	if (!count)
+		return -EINVAL;
+
+	if (start < range_start || start >= range_end)
+		return -ERANGE;
+
+	if (count > range_end - start)
+		return -ERANGE;
+
+	dbm_release_chunk_locked(dbm, start, count);
+
+	return 0;
+}
+
+/**
+ * xe_guc_db_mgr_reserve_shareable() - Reserve one or more shareable GuC doorbells for VFs.
+ * @dbm: the &xe_guc_db_mgr
+ * @count: number of shareable GuC doorbells to reserve (can't be 0)
+ * @spare: number of usable doorbells to keep available for the PF
+ *
+ * This function is dedicated for use by the PF driver, which expects the
+ * reserved range of doorbells to be contiguous.
+ *
+ * Return: starting ID of the allocated GuC doorbell range or
+ *         a negative error code on failure.
+ */
+int xe_guc_db_mgr_reserve_shareable(struct xe_guc_db_mgr *dbm, unsigned int count,
+				    unsigned int spare)
+{
+	guard(mutex)(dbm_mutex(dbm));
+
+	return dbm_reserve_chunk_shareable_locked(dbm, count, spare);
+}
+
+/**
+ * xe_guc_db_mgr_release_shareable() - Release one or more shareable GuC doorbells.
+ * @dbm: the &xe_guc_db_mgr
+ * @id: the first shareable GuC doorbell to release
+ * @count: number of shareable GuC doorbells to release
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_db_mgr_release_shareable(struct xe_guc_db_mgr *dbm, unsigned int id,
+				    unsigned int count)
+{
+	guard(mutex)(dbm_mutex(dbm));
+
+	return dbm_release_chunk_in_range_locked(dbm, id, count,
+						 dbm_shareable_start(dbm), dbm_total(dbm));
+}
+
 /**
  * xe_guc_db_mgr_reserve_id_locked() - Reserve a single GuC Doorbell ID.
  * @dbm: the &xe_guc_db_mgr
@@ -199,13 +383,9 @@ void xe_guc_db_mgr_release_id_locked(struct xe_guc_db_mgr *dbm, unsigned int id)
 int xe_guc_db_mgr_reserve_range(struct xe_guc_db_mgr *dbm,
 				unsigned int count, unsigned int spare)
 {
-	int ret;
-
-	mutex_lock(dbm_mutex(dbm));
-	ret = dbm_reserve_chunk_locked(dbm, count, spare);
-	mutex_unlock(dbm_mutex(dbm));
+	guard(mutex)(dbm_mutex(dbm));
 
-	return ret;
+	return dbm_reserve_chunk_locked(dbm, count, spare);
 }
 
 /**
@@ -217,35 +397,48 @@ int xe_guc_db_mgr_reserve_range(struct xe_guc_db_mgr *dbm,
 void xe_guc_db_mgr_release_range(struct xe_guc_db_mgr *dbm,
 				 unsigned int start, unsigned int count)
 {
-	mutex_lock(dbm_mutex(dbm));
+	guard(mutex)(dbm_mutex(dbm));
+
 	dbm_release_chunk_locked(dbm, start, count);
-	mutex_unlock(dbm_mutex(dbm));
 }
 
-static void dbm_print_locked(struct xe_guc_db_mgr *dbm, struct drm_printer *p, int indent)
+static void dbm_print_range_locked(struct xe_guc_db_mgr *dbm,
+				   struct drm_printer *p,
+				   int indent,
+				   const char *name,
+				   unsigned int range_start,
+				   unsigned int range_end,
+				   unsigned int used)
 {
 	unsigned int rs, re;
-	unsigned int total;
 
-	drm_printf_indent(p, indent, "count: %u\n", dbm->count);
-	if (!dbm->bitmap)
-		return;
+	lockdep_assert_held(dbm_mutex(dbm));
 
-	total = 0;
-	for_each_clear_bitrange(rs, re, dbm->bitmap, dbm->count) {
-		drm_printf_indent(p, indent, "available range: %u..%u (%u)\n",
-				  rs, re - 1, re - rs);
-		total += re - rs;
-	}
-	drm_printf_indent(p, indent, "available total: %u\n", total);
+	drm_printf_indent(p, indent, "%s count: %u\n", name, range_end - range_start);
+	for_each_set_bitrange(rs, re, dbm->bitmap, range_end) {
+		rs = max(rs, range_start);
+		re = min(re, range_end);
 
-	total = 0;
-	for_each_set_bitrange(rs, re, dbm->bitmap, dbm->count) {
-		drm_printf_indent(p, indent, "reserved range: %u..%u (%u)\n",
-				  rs, re - 1, re - rs);
-		total += re - rs;
+		if (rs < re)
+			drm_printf_indent(p, indent, "%s reserved range: %u..%u (%u)\n",
+					  name, rs, re - 1, re - rs);
 	}
-	drm_printf_indent(p, indent, "reserved total: %u\n", total);
+	drm_printf_indent(p, indent, "%s reserved total: %u\n", name, used);
+}
+
+static void dbm_print_locked(struct xe_guc_db_mgr *dbm, struct drm_printer *p, int indent)
+{
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	drm_printf_indent(p, indent, "count: %u\n", dbm_total(dbm));
+	if (!dbm->bitmap)
+		return;
+
+	dbm_print_range_locked(dbm, p, indent, "usable", 0, dbm->usable,
+			       dbm_used_usable(dbm));
+	dbm_print_range_locked(dbm, p, indent, "shareable",
+			       dbm_shareable_start(dbm), dbm_total(dbm),
+			       dbm_used_shareable(dbm));
 }
 
 /**
@@ -257,9 +450,8 @@ static void dbm_print_locked(struct xe_guc_db_mgr *dbm, struct drm_printer *p, i
 void xe_guc_db_mgr_print(struct xe_guc_db_mgr *dbm,
 			 struct drm_printer *p, int indent)
 {
-	mutex_lock(dbm_mutex(dbm));
+	guard(mutex)(dbm_mutex(dbm));
 	dbm_print_locked(dbm, p, indent);
-	mutex_unlock(dbm_mutex(dbm));
 }
 
 #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
diff --git a/drivers/gpu/drm/xe/xe_guc_db_mgr.h b/drivers/gpu/drm/xe/xe_guc_db_mgr.h
index c250fa0ca9d63..9b611a29b1a9b 100644
--- a/drivers/gpu/drm/xe/xe_guc_db_mgr.h
+++ b/drivers/gpu/drm/xe/xe_guc_db_mgr.h
@@ -11,6 +11,13 @@ struct xe_guc_db_mgr;
 
 int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm, unsigned int count);
 
+unsigned int xe_guc_db_mgr_max_shareable(struct xe_guc_db_mgr *dbm);
+
+int xe_guc_db_mgr_reserve_shareable(struct xe_guc_db_mgr *dbm, unsigned int count,
+				    unsigned int spare);
+int xe_guc_db_mgr_release_shareable(struct xe_guc_db_mgr *dbm, unsigned int id,
+				    unsigned int count);
+
 int xe_guc_db_mgr_reserve_id_locked(struct xe_guc_db_mgr *dbm);
 void xe_guc_db_mgr_release_id_locked(struct xe_guc_db_mgr *dbm, unsigned int id);
 
diff --git a/drivers/gpu/drm/xe/xe_guc_types.h b/drivers/gpu/drm/xe/xe_guc_types.h
index 6da43691e54c5..fa9e0bd296d66 100644
--- a/drivers/gpu/drm/xe/xe_guc_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_types.h
@@ -27,10 +27,12 @@
  * to protect its members.
  */
 struct xe_guc_db_mgr {
-	/** @count: number of doorbells to manage */
-	unsigned int count;
 	/** @bitmap: bitmap to track allocated doorbells */
 	unsigned long *bitmap;
+	/** @usable: number of doorbells available for the native or PF driver */
+	unsigned int usable;
+	/** @shareable: number of doorbells that can be shared with VFs */
+	unsigned int shareable;
 };
 
 /**
-- 
2.34.1

