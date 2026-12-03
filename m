Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196B9606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SP2sshCJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D422810E538;
	Thu,  3 Dec 2026 17:14:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B66810E538
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318079; x=1827854079;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=RyB1gcD4OKGadUeLTGVeVSz9kQ2y8tQzafXsz6wUrDU=;
 b=SP2sshCJXeQe5oW0u5q7nCvXh2dR4p2jhEYG4tyEto4NGWF0lrB2wCMg
 tMldsxYSe0QECUTN9bntb4yhjz4MOdXDHuDOyTtuH7fWzvwXAsnRGoJJU
 2TqEsa22tFEtKjZ5DLewQjf4wrQ9XvGsjHtZ1x6Xu/W1q/zbNgGGXmG1D
 MIsS/vwiIQJuDJx7p7d3Cr69PjZpQauBi1/4pwel1Qhdl9ctN5iqzX3q8
 bE14o7Ys8IWXu/eLn1nJB6tdr5Yt3QRqCg6Yqq/acyCy50CdB3MbsJGy5
 VR1JUWYnRf7DpoJhSGKxDgwPvzMYagFbUrrkxIOlcnuiAGwZt/SL7ZWGj A==;
X-CSE-ConnectionGUID: pHKsEqpbQkChB/UYctFoiQ==
X-CSE-MsgGUID: pELUQCcuTDSH+SVvJXAQfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5193012"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5193012"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:14:38 -0800
X-CSE-ConnectionGUID: 2nCXuZYNRPegI5oUbgrcVQ==
X-CSE-MsgGUID: Sttq76AvRMugfeZhAgVRdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13990571"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:14:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:14:37 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:14:37 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.43)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:14:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WfeNUiWKkwcTbgkUbVtFMxel6qyDYfehwzWhSmm95TXBbWZf6SXyro4hul50GuhHiarCtzayVq7+nVvH0krJfpQe7+XcFz4ycUAy2X74QvUqMI99IKj1RLS9mUFqoe60ERb8tkOeshLahs6500H4LIj9hWPV8qXanLYAsqhuPJU8hHahD1giU7SHhVh9L4j8f8f2OsH7gOiEeUBkIE8FkIt+h5YuI6xiiEubXCcJjwlikF/1bMaRo18VmmdlqlksK4gyr9VwgTq8q9iCgKQDbNufksWpzDmkBygwz2PC22P0SAqo5ejM+cjgKtJcVoBvzkrqo2wFuM46qTXXdpS/zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RyB1gcD4OKGadUeLTGVeVSz9kQ2y8tQzafXsz6wUrDU=;
 b=bUZsVMQxj/2lUWCW4Hegxman2EPuZe1PP5OOsffA+TjnB9ZsYbptsMyQ/tLwU40APfFhzZQGh1Exp8MjxKxqkmV0QmINPattDXIf/abFeYD8h/sS6X0tbIorcG4N4QAfEDlNWuBU0Hl4SK4UA3lh6AJa+NlY5yvj+G1/rQ9CZiqhztU0KqSaj0wq1zaw0uioZRj5Kvmxj+UU0YNL7gwv1eYz5rNZ0bTNZkZiTmCdVD5txZh18oenBuxsEElkbwYceiMXMlyUlDOPU6MUDmnHklPMOIx80n1nFXoA0jMbz2qo+MSropQV4eeC1ZS/HUYHr29Mz/Sh0lYew9Ln5UI4yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA1PR11MB6243.namprd11.prod.outlook.com (2603:10b6:208:3e7::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:14:29 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:14:29 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v1 1/5] drm/xe: Don't allow disabling multi-queue on PF
Date: Thu,  3 Dec 2026 18:13:51 +0100
Message-Id: <20261203171355.335807-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203171355.335807-1-piotr.piorkowski@intel.com>
References: <20261203171355.335807-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0345.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::16) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA1PR11MB6243:EE_
X-MS-Office365-Filtering-Correlation-Id: a22ad244-d8b4-4e9b-ff60-08df5160e3b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: pMygF7kll8Gx6wEQCvTUxPaMEjbf5J2d9KTZuEGXjlsSLT1DX4Xm32x7r2iWcWkMJD6tepEJuWIZnTbZSvGSjWfNBoP6OQe28XKISWWAfOCtsWYGr04FoUU1C/IFW3J+DGZl7kB4o53+ab0Jzhq0Y9JG56pZBMxWnQJ9GCUy5w0O7TF5m9slnCLg7QO5xEhv4eXUdbr6eLfgYhyU5WgObHSfs74mXRp2BgFyuoJSPAXZCZ8e6+vkZmxkjXYX+juMQ274ZVBx+u+s/Rwy/S3OoR9XTqtDzJxTeI+2CPBvXk/b9eWd1yYWSbnFRkgTa1DshT5SXwTKGnMU3biNnN7pzOD4HF3WVXLZKymKKEwkktzNHwF5Mn+2cyPxKlTIn+HKaIOsA5YGU2hV45OwxhM/Uf9Hy/vl1CZb4DGPXIDNAIK0kECQkADJHH0WJ3WhmSfm2qvNaK91m1JFVr/fwxL6cIqexhxPYcDhLbrMCm8DAEoQtyJW9zjmhNwt8mjGjGHa414Gd3o7AZasGkB2P6liJ84ZeSkyeBRdcJnghgHkddo41oiq9dCej+Z2poeaWoth1UjfpVXVeOor6tlNVRPOgLG+Alom382u/13iSaDRTsUshSaW6TiRg1UWdp6nyGYBzH6fcObHiGl2SRQ9Z+aUy57u0EIpk24bwIPz7FQxwLw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGpReDBYd2s5Tzhtdk0rSmxmb2ZjcWRnSnY1WS9lSllxVGpwNEw3OUUzUzlP?=
 =?utf-8?B?eHpJQUNFYlo1L01OaVd0MmRKRFVFa1R3OE0vZXczOGxlQWJpemZGSUs4MzA4?=
 =?utf-8?B?YUIvZHdFK0h6S3dEQkNYWTV5bWZtQmFub3pGQUxocVpBYlQ1c1cxRGxnWmhU?=
 =?utf-8?B?WTlIQ1ZHRkwrbHRQWFFJTi9DSjRTVGNwZEVUOW1OQTI3SWpmc0M3cm9pZWx6?=
 =?utf-8?B?ZEVNMStIQS9PUm5KelFQR2lQRHVzQ291eEhhTFpFQ0syUVppRytxd2hHZDgr?=
 =?utf-8?B?THlmOGYxcTNKS3U4NGpWaWl4b0xMNXJrdGZGcGZEb1pLT2ZERlR2am1JcG53?=
 =?utf-8?B?ckVvb0JZQXhqd01iTFcxQmFNdFh1S0V1alhhaThWUGZSRlg4Umd3Y3dWbnJr?=
 =?utf-8?B?amZ5WXFJMjBkR05zZk9aZTQ1aWNtak5sa3hTeWdRNm9LdGplRFlmMnptZW9v?=
 =?utf-8?B?NE00Tnc4LytOcEhNZlRGcGdjamlRbkp1OGtvQTRSdTNiTFloWnVHSU12S2Rm?=
 =?utf-8?B?NXg2L3BPTmhXWEJzUk1JeHAxZlRiMytQa2kyVXB0TTBOV0U2U25aZitXa1da?=
 =?utf-8?B?ZGU5SGlvMXo1MnFXM29TNGR2bUVHZ1A1WnplOXRYZ2VHYmRQV2UvVTJCSmlH?=
 =?utf-8?B?c2JmaUwvc1NGVjB4cmFyT1RweGJPb3g2N0xWSGlKYTI2VHMyWHpVR21tK3o4?=
 =?utf-8?B?L29CRXIzaFZpR01nQk8yWjBOb1J5WXhLSS9qaEtUNEtJTlU2OFJHUS9LRzZH?=
 =?utf-8?B?VFN0RUp3RndLNDFtUXpiWkI4ZWpRcEhVSVU1MTRPOGFFM25QcWFTMUFSdU01?=
 =?utf-8?B?aWxPS25iN3czUzVhdTZxdGZkTzhqWDNVMk9PK0c4ZEJKaFc5Mm9PUllFbUkw?=
 =?utf-8?B?VGlOK09PZmVFd0NrcDliUExLbTJJbzZYZ1pXbUdVZHBxcnc3SW00RkxGcWIz?=
 =?utf-8?B?K3g5cHp5aWZEaU9EbkdYbi9yenJvUXJLTU5YMTFlbUU3Y2VTTVZUanE1OVpr?=
 =?utf-8?B?clp0Y25aM2VwL2ZraW9ScTlxQWs0K0tuTWdTRlI3TWJxRUg1dlcxckFTVmhC?=
 =?utf-8?B?d29IdnJwMEN6Z2gvTXFiSTByRDhOTkJNZGdRcGl6N0d3ZnVEdVVabDhIdzRZ?=
 =?utf-8?B?cFA2OW9jQ3BLcmdkTVZxYUdwcThqZlNxWVZ0MEpSOExUMHg3ZGE4bUZ5U3Q0?=
 =?utf-8?B?SnRaTFJmbjB0QnpsWml0NS9UNlR1K21PdHB6RTUycnd4SkJoSGowS2xMRS9R?=
 =?utf-8?B?UmdsZkg0OWFXR1VLU0F2eUdHWnduSzhJbWplVE1RVWpoYkhxQzZLUFpwUGdl?=
 =?utf-8?B?REtnWGxybklqc2JMK0ZybUYrenZ2NXZmcFNBWm1JejhjU2FFakc1Tk9uK1Jy?=
 =?utf-8?B?UVNqOWsvVkFGRFV3SVUzVVdqRWN3RXJtcUZjRnBZWUU0VC9XZTRlL0xZR1FC?=
 =?utf-8?B?V2FPRFpEc1RxMnZuNDZ5U0M5SmQ3TThqK2hLQ0xFNVJkWnpLRVhXOVRSM2NX?=
 =?utf-8?B?OUN4S2M3WHBqNE1scnBPWHpaYmh5eFJmNjEvNThuZHNzc3ZsSVRncVpJdEtG?=
 =?utf-8?B?TFNZclY1cGl4bnA3Zk9wSWFleGRWUWZwS3g2S3NUNkY4cjFTangvUEZyOU5L?=
 =?utf-8?B?bndIRThSckoxYUtZT29OZElWUXpGazQ3MUFsOHd4TU5xditLQVR2T3ZpK25J?=
 =?utf-8?B?VkVlc1lOT0kwdmRmS01tRzVLNjdScnc0RUVtNGM0UUxCdHZKcnVnQTNueU5B?=
 =?utf-8?B?MjVpaURoeE1XU1lxQ2VkNTdzYmRsMmk3YXRzQ1VRMUxMS3FTLzExVDFHbUZ4?=
 =?utf-8?B?L0szRWdUKzc0SElwM2JsUVpXQXdOOGpxTHdMZmtFRGlnY1N1SnlsMFNDVUlu?=
 =?utf-8?B?NWNJVGwxejdlbU1XMGZLSFYwTFEzcG5QNURmODR4M2VaWXZ3TUpyUFYrVzZB?=
 =?utf-8?B?K1UyZEpkMEQ1YXBIM3RVT0xiNlVjK3lrRHRzQnhoOG8wVUxVaE9SSnRGOVk2?=
 =?utf-8?B?OThCc1FmT0FsRHpnek5BMnNIYXRSakIrWjhaUlNaUW0wQW8rNVpPSGtIbTNm?=
 =?utf-8?B?TGNWTVV5YmZtSWNlUzdXNUMzRlVvWm9IVndTQU82MGl1a1FKa3EzZFJSWFk3?=
 =?utf-8?B?RHE5N0RlWFo5dVNLdGxFL2ZtQ0VMeUhUTGZFdWJzZWlocmdlQllmR2RPQ1l0?=
 =?utf-8?B?b0FrUmJGN00xc1RjNS9MblpRdmorOXVRKzlEVHBUSGs3aU8vUDg1c1VjZVBC?=
 =?utf-8?B?V090bFdwYndzY1RtOFVmbThDMDVsT09yUmM1Z2NFWXVMMTNMOWVLaC96R0Jk?=
 =?utf-8?B?TTZOck84NTk3MEVGWHo4QmhIRnhLRDJ6T2FUeDB5SGhIdEdndXYzY0VGR3RS?=
 =?utf-8?Q?lRzopYI1mu4W/Tho=3D?=
X-Exchange-RoutingPolicyChecked: Bf24cEAhrIFACeV+fIgDewezmBa8JPuTkfg1VyxAbST3liBle6ZF4H5CRB3KRLGjmFUGDvGfE14vgX8zEmZZGr2QKCfSkcMU4o6/9hkDmSQzehGpnM/mPnN/w3iY+UaBQyCaHlnxWbAPQcnnc2wJ2PkbJZhmGHoATlmjyYN5Epha3AJGVsYm7r1a6joVqrFsDefKNYuhdAiL+uwA4vl2EtVu5w0RFI7Go2ncvJBBmDZoH0Ey2nbcB1TujNucoOOYlnTtZYZDDqbDfUmTmTyAZQhCKja30yYZpCntverXxaBMmOm2fuQpYOfsdeOdoVyMO6rTNbDj+G+Surqnwe1z4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: a22ad244-d8b4-4e9b-ff60-08df5160e3b4
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:14:29.0063 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q12ZbSHZ6TiDBDmD7///kmIXRXiX3T5i0Ah1X6PvD5C9VE87jg/tXhxJJRjAP2OzUGh/7iXoEjc2V702yt/0acEAhdKwF+H31vSbomjFX4M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6243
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

Multi-queue can be disabled via configfs. On an SR-IOV PF this also
disables it in the GuC, which is shared with the VFs. Each VF has its
own configfs setting and may still expect multi-queue to be available.
The PF also has to prepare the VF resources needed by multi-queue, like
the GGTT layout required by Wa_14028597154, and it skips that when
multi-queue is disabled on the PF.

Fail the probe if multi-queue is disabled on a PF that supports it and
tell the user to disable SR-IOV (sriov/max_vfs=0) first. Disabling
multi-queue on native and on a VF works as before.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c | 6 ++++++
 drivers/gpu/drm/xe/xe_pci.c      | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 3a05e1cd9dda..9ad07ee4f58e 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -139,6 +139,12 @@
  *
  *	# echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_multi_queue
  *
+ * Multi-queue can't be disabled on an SR-IOV PF, because the GuC is shared with
+ * the VFs and each VF decides on its own whether it uses multi-queue. Setting 0
+ * on a PF makes the probe fail. To disable multi-queue on such a device,
+ * disable SR-IOV first, e.g. with ``sriov/max_vfs`` set to 0, so the device
+ * runs as native.
+ *
  * This attribute can only be set before binding to the device.
  *
  * PSMI
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 0c6bc82d917b..1a457b3f8d25 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -931,6 +931,12 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 		!(GRAPHICS_VERx100(xe) == 3510 && xe->info.step.graphics < STEP_B0);
 	gt->info.multi_queue_engine_class_mask = graphics_desc->multi_queue_engine_class_mask;
 	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
+		/* GuC is shared with VFs and PF must prepare their multi-queue resources */
+		if (IS_SRIOV_PF(xe) && gt->info.multi_queue_engine_class_mask) {
+			xe_gt_err(gt, "Can't disable multi-queue in SR-IOV PF mode, disable SR-IOV first (sriov/max_vfs=0)!\n");
+			return ERR_PTR(-ENODEV);
+		}
+
 		xe_gt_info(gt, "Multi-queue disabled via configfs\n");
 		gt->info.multi_queue_engine_class_mask = 0;
 	}
-- 
2.34.1

