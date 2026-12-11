Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3598606A687
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XiEglHtk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 859C210E959;
	Fri, 11 Dec 2026 12:58:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84D9A10E959
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993907; x=1828529907;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ymwUCBykAcZH/t+SmQbl1PXJuzLGDH6vJO3nYmerWlc=;
 b=XiEglHtkb2nrszhYjnq/pCJrlbtAcIuPx76rytScI/LhxNdBZJVFjqAX
 wE+psY/R3P5KqpH71afjVC9BwOnIpLt9fYTi+x1d7pJ4zQHX7IUn+rohE
 AYcw4Zz1FkNnwN/yA1Emw0RG6oFTqWteSTubnFTGNhgw93HhzGPzzl3DO
 WORgHuGnzW6XKHgOI9OLiXzHM7V4pxYG+uejiokV4+l77xSvi1t7hLGRh
 6pCY7FSfspB8In9DvxkZOQAdGDsBwGX/3ix26G8nxtGrde3SvOw1ZGEwO
 6QAbaqwOljBbIXC3InsyjxvhUnYejRat37LecFJoheVcA4qZ0kg2czx1e g==;
X-CSE-ConnectionGUID: y5ZlBLsySfq0IBaWwCSznA==
X-CSE-MsgGUID: 1sZ/rCI/QCGDDV6gx+3EDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5919556"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5919556"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:25 -0800
X-CSE-ConnectionGUID: NK25g90/Tw+MWqAhPAIvwg==
X-CSE-MsgGUID: Q+pR8KOQTnG/ACKgmyiVIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16409436"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:25 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:24 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:58:24 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M7zniAAy1KwPTynRiyRGi7HbdvGxdSp7e9iqr/0mLozXJPSRtG/aGBF6cOiLoGM0CZPpaARgEoDystuhlcnXXUmUUk8B5NyG9RsFklyN+XMLAzHlP8dnnSClh0s3CwUDmbs8OUiIQXGxSik7p2ZXhJDQxtQzUnbc4wFU8hdNwznnSmmRMm6tine7z7ahGT85+TDzfXg6K4t8ZgTUr6Sr9NJu12icBeQxC8Wrs7DT9DYUsskpi7SLhhl5vOAeza9cq14hO8DMvb94NW5+0PaXb8ktOitspkc3xeLojIwYEza4wmJVm7NyjPzRAzrZ5cc9cQz/tJRHG4BCa4nHfJRuqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ymwUCBykAcZH/t+SmQbl1PXJuzLGDH6vJO3nYmerWlc=;
 b=ROq5Laz0lV/nufDc+nuOpDdEnacq6D4NkSYVVbRzb2NLhnYbwWR2mm9bWj17YnRNSbDsMSb+zgG5q8tN39HOK+KM07aoBR06nmFnqqsdKHMxsvmy6Puy+9zTU3hZ+DKNMlXGCtwrbV5gXGLo1ZdeGNxqb40hMbEbuajic4t6Jx6oEZ5IQrwPZnvphQmiKdiqGiu/oau1LE5JMl8OspSPZ6nXxw7lgt8V7N3ce2c4Zr5Sg8EgpSDIaaGL5G4y6O60pXWsW8DxarCiNqbCi0wfa7+SEij3ZK95I4+Q+5blRv27xaznVhzPbRF7Pa7XfS7nFDMow+b94EusJHs1aczTKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:58:21 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:58:21 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Subject: [PATCH v2 3/4] drm/xe/guc: Initialize GuC doorbells manager according
 to device mode
Date: Fri, 11 Dec 2026 13:57:47 +0100
Message-Id: <20261211125748.1342035-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR02CA0025.eurprd02.prod.outlook.com
 (2603:10a6:10:1d9::30) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 2368a08e-6274-4916-1575-08df57866eb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261021123027099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: C2PTn6HJGzg/5oN08mG1N6SIp5nTT7xm0A8/IQoOHUtjeZKnz8SLFnJFOlsFgseEM84D9VHvfoWhZ3Rm3/D/hdtRXjxN65QfEIP8mzTPsColjjLjawE2OPmgo9Sh+U+LcetLM3AmhEBrAUfj+uEbR0pTI7sDVaTaOaGqAMooZ85iy+WkZ/Q1RncBlnClP94DCZk3PcBBQjzriGlm7V04AkVP3yVbczU8y63bEwmS6Mhli2YOrt/NFQzWWYog4AQ+aBuXqvRrogT5Eb1AZzGAF+rQLMfgY9yfgv+yBX6+Kf8tZwsDcqAmbtjQVsOZ7Tfwuy0/ttx0VvOnUaRmA7dXT7MUVgHNOmNWvgxYWNDmTGAI5zpqIYQN7NgbpwjRwx4wkfx3Dpk1daFP65zCQm0g/UlRAt0yg0sA5puVgKgeNbDfcMjWINwDpTNwB7fCS/wZCRiu8K9tTmr4UEEks6R3Eq/o5DNaXI8plUJqE+E7S6+waTYRlF32BoRtsAyGuieTZMk1032vO7fSVKcQrRPcUfPTaQgqIhHLklgqGGT4GZ0MUtbQ65voI72XOiq0T7XaVES4U8IVUulLcMgKJPOE2jYTKpmbCTuPA2kO7fDJwYL7hhNh9tQsUapiJpqR+uksaBdW1pqkYTcCMB+Hg5jguoRC+lZcqcIjarOe0IcB6+c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L3FWeHFXV1EyTnVja0xibVhHWXgxMWo4WHRXcnErUUFGcGc0bWQxNWtPekRU?=
 =?utf-8?B?aWlIRXd5aDQzTjZiM2FXaXVrWnVyQXRpRXRFeGFnNHlBVmlmRkVyOHoxOUNi?=
 =?utf-8?B?SkpsUXlCYU5HUEVDcmxWRkk1WWN0c1dXd0NXM0lnQnREVmpJR3l4NUd3V2dr?=
 =?utf-8?B?QWE2WitNdlg5VWpacXhlRS8zNlRlaGx4RTI5dEkvN1RhNUdBdjBlMTV1MXEy?=
 =?utf-8?B?djY0QTg3RVJVRHc1S2lrdE9lcHAvVkNTaW5DUjRCVDlpT2VHb0MyRUdSNkVi?=
 =?utf-8?B?QjZkK3BoZCtjbVoyUm9aVWtsemFsTXFBa1dtbnI4NUN4MzFIbHJrWUFIbFox?=
 =?utf-8?B?ajFjUmNHUEl0a29WTTVBcE1wSVoyRCtyUWpDZ0ovaWtDcVJqUXU2WFJkTHY1?=
 =?utf-8?B?VmNVQTN3OGRyQ0JuTXFMeFQ4SW5oQVR3UjV2UmMvTnhxQ0FxQjRzZCtKelF3?=
 =?utf-8?B?eURtUGxXekhlU2l4QWxab3pPYlUzbzBQYTFGOEdrUHFOVzVmTCt1Z2dzMkpn?=
 =?utf-8?B?cS9ZL3hKay93Z3dTdFdlcE5IcVlpemVLMXN6d3dHb2toSndabVV0bFIrWVRl?=
 =?utf-8?B?cUZ3cXdVQlFXYy9YMDZBbVY5dTU2MW9GUWZyWGUvRUZMUmZTTFFXUmdaV0g5?=
 =?utf-8?B?a2NDSm9ETnZGQ1dLK2lTS0tpemRlS29TWEkzTkpsQjEvOVU4b0hORFFwZXd6?=
 =?utf-8?B?OHhUbzJIT1Y3T2JHLzV0dk5qbUx0S29qb3JqU3pKemxQRTZPSGloUERtaFRh?=
 =?utf-8?B?ejQzWjIrRDJQNVozSmdYZkVKbmxZL2NkUzVkeWZRNHVkTWNGRDZkS0xMK1Q0?=
 =?utf-8?B?NmVGMEF4bTJHVXJMZTFvQmtrMVRzd2tFSTQ2eE5iYTB6bDhrcENnaEI3MFR2?=
 =?utf-8?B?ZnBVMHpHZGJFYU9SWmxzcG04U0M4R2NIczY2aWJhaWZPMlhwcWdTSGlFTWNi?=
 =?utf-8?B?UGRXb2FibDF5ODYyWXdaVXp3OEhYV2FZWjNGb2FBM0xOSENqVkRvb2VTY1Na?=
 =?utf-8?B?dElIN1JLMUdxMzRTYS8rUGI1VFdGa2Z6YzhBaml6am9PMlFXS3FjV1dMbm5a?=
 =?utf-8?B?RXRPVWVyYkhUbEJ4TW5RQXM4aW03N25xYmpVb0hrRnBMdDV0eHFwZjY4VlJ1?=
 =?utf-8?B?akx0Q2ZWcC9kNzFaYTRzZTF4bjNuNm9XVG81RTd2QjE5dTRELy9sTXYvRFl2?=
 =?utf-8?B?bURHdGdUcGZGaFNGck9QeDFyUmQxcnhPaUg4bERraVNteEJKNStMZXcwSmQ1?=
 =?utf-8?B?cURneUh5MUNVeHlERHBrekxDRURFMFJUcVZWR3J3Ulh5YUFHRnRHUmpoMTdI?=
 =?utf-8?B?cnl2QnJ5TXVKNVhYZzJpZitMM1lla2JTT0V4T1psMldEZHd3Qmd3Wmp5SWNP?=
 =?utf-8?B?NnhhdjF1TkIvRjJULytJZWtKSkZNTVU0WlBvR0JOd05CU1h6aS9MVTA2WEtT?=
 =?utf-8?B?VEtvRVY3YUVwY2tJR283aWFJTGhhbU1kVUhIeEtvTFppRmJVSWJOYkVLSkRN?=
 =?utf-8?B?SFRma002U25UTlgrRG8yYWZ4WXVQUlE4YVpodjFybHRndVdqQVk2cEpIbE5x?=
 =?utf-8?B?RGxiUGR2aDBKQ2dzdVduMmFLV0Rrakcya0QzNjVBVHFpbmxLKzU4SVN5ZGxR?=
 =?utf-8?B?YVJ6MCtxbFB3aG5QNEdNV1pnNkNOMDBRMlJJUHJnWGFkZnVwd25qOE1SQkt5?=
 =?utf-8?B?TkttWW9mQ3hsZHVmendjQzJINTNmVTdxZ2x3N0k3TElVMTVodVBjMm1VV2J5?=
 =?utf-8?B?WHc5YVRBU2s3cm9JanR6Q3RZaHloL2NUYStzQWtTbmloVlI4UUh6dVlIZlBy?=
 =?utf-8?B?RUcvMmZPaTdMdXZVUUNrbXppUEZjdE5TVkx4SGRGRUc0bU96ZHAvVlpiRmtY?=
 =?utf-8?B?dlNXZFptb1hyc2RVRjlkNWk0ZkV6QmxRWFFqNzMzWk90MWFIYUY4czJqNVVB?=
 =?utf-8?B?UkoyQ1E0K2FCenM1WVJFOGFsUDNDMys2SnFMd0NnaXMzWGFWeDdXaDh5cDNz?=
 =?utf-8?B?c1hPZHhIQStoQUZFb2I5a2JxQWhodWw5QlZSOC9lcERNRmRhaHc2emVmanRz?=
 =?utf-8?B?QUwrUUY3cDQ1ak4rWDB1YXI1bm1Ic2I5cmI5Wms4WlU0cjJZVGp2TktiMDJJ?=
 =?utf-8?B?bmpjRXR4WEFabnNwYzlDM3FXNjAzNy9BR1ZsZFZTSlZ0TjQyNTBSRnZzZys0?=
 =?utf-8?B?My9PY2NQNUhuVkorTFc5YzY3RXowT25TbXdvUWh2NjNTK1U3QzUrREFnL3dD?=
 =?utf-8?B?bmxMZUJQYTl6N2EzUFpNSTBoSW92RW5iQ0dNOHBpQVZTZTdYdVJ4Y3ljR05C?=
 =?utf-8?B?THdxVk50eTdWc3JOd3pWTkY5UDM5YWZXbCt2aGpGU2Ewa0RzUERsMmlja2ZJ?=
 =?utf-8?Q?kfVZ8h7Kz/3BKAXY=3D?=
X-Exchange-RoutingPolicyChecked: VO/PQg9dZbOLy4TnMA0JaQ1xfjc8oxdWxJUgEU8jzYlJrwJ7B7cDIZPTE8XDj+/wVXbyDNMZxHoEGTdh97THS2ydKkk5rcRErG5OBkFGpm4SQRJ2OSE30NH948SXgK3kbCKXWdNGmDu4FCTWFbM2035S/OGSxaTsVIQw7i5sUVBeKHZMQt+uKC/KYmaO+L/7KVRKq5NOugqvhzRDFC95QNyFmLWzInTRBMg4iRhswckdDNWMwx3wIMh/45QcPRPdq2SsGmvH/cfjn/AycQtB0VK/S39LgiSTSwNDe7VqFBtT1eJma0F+brmQnbFcUW19aiclJByXne4srudQHQrtfw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2368a08e-6274-4916-1575-08df57866eb8
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:58:20.7691 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7YqmiIQ9Xwa3il8NJ8KdkQONgaix6aqvuUMPqz1a53S8n2oDQCwX81gydJIK1itwAzXFwNnGtQq4hAemU7sWLipATOtS9a0tmseNa5PAwrk=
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

Configure the GuC doorbells manager according to the device operating
mode. Use dedicated initialization paths for native and PF modes to
expose the appropriate usable and shareable GuC doorbells ranges.

The VF driver still does not need the GuC doorbells manager, so leave
it uninitialized there.

v2:
 - Move test_init_shared() to the PF KUnit suite.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 14 ++++++-
 drivers/gpu/drm/xe/xe_guc.c                   | 10 ++++-
 drivers/gpu/drm/xe/xe_guc_db_mgr.c            | 38 +++++++++++++++----
 drivers/gpu/drm/xe/xe_guc_db_mgr.h            | 12 +++++-
 4 files changed, 63 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
index 8af7c83711e3c..9e180227c6804 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
@@ -132,12 +132,23 @@ static void test_default(struct kunit *test)
 {
 	struct xe_guc_db_mgr *dbm = test->priv;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
 	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
 	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), 0);
 	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
 }
 
+static void test_init_shared(struct kunit *test)
+{
+	struct xe_guc_db_mgr *dbm = test->priv;
+
+	KUNIT_ASSERT_TRUE(test, IS_SRIOV_PF(dbm_to_xe(dbm)));
+	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init_shared(dbm), 0);
+	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
+}
+
 static const unsigned int guc_dbm_params[] = {
 	GUC_NUM_DOORBELLS / 64,
 	GUC_NUM_DOORBELLS / 32,
@@ -833,6 +844,7 @@ static struct kunit_suite guc_dbm_suite = {
 };
 
 static struct kunit_case guc_dbm_pf_test_cases[] = {
+	KUNIT_CASE(test_init_shared),
 	KUNIT_CASE_PARAM(test_range_spare, guc_dbm_gen_params),
 	KUNIT_CASE(test_limits),
 	KUNIT_CASE(test_overlap),
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 2201038774138..0e7c78092339f 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -890,6 +890,14 @@ static int vf_guc_init_post_hwconfig(struct xe_guc *guc)
 	return 0;
 }
 
+static int guc_db_mgr_init(struct xe_guc *guc)
+{
+	if (IS_SRIOV_PF(guc_to_xe(guc)))
+		return xe_guc_db_mgr_init_shared(&guc->dbm);
+	else
+		return xe_guc_db_mgr_init(&guc->dbm);
+}
+
 static u32 guc_additional_cache_size(struct xe_device *xe)
 {
 	if (IS_SRIOV_PF(xe) && xe_sriov_pf_migration_supported(xe))
@@ -952,7 +960,7 @@ int xe_guc_init_post_hwconfig(struct xe_guc *guc)
 	if (ret)
 		return ret;
 
-	ret = xe_guc_db_mgr_init(&guc->dbm, ~0);
+	ret = guc_db_mgr_init(guc);
 	if (ret)
 		return ret;
 
diff --git a/drivers/gpu/drm/xe/xe_guc_db_mgr.c b/drivers/gpu/drm/xe/xe_guc_db_mgr.c
index 57b775847ac17..7da37e838957b 100644
--- a/drivers/gpu/drm/xe/xe_guc_db_mgr.c
+++ b/drivers/gpu/drm/xe/xe_guc_db_mgr.c
@@ -134,22 +134,44 @@ static int dbm_init(struct xe_guc_db_mgr *dbm, unsigned int usable, unsigned int
 }
 
 /**
- * xe_guc_db_mgr_init() - Initialize GuC Doorbells Manager.
+ * xe_guc_db_mgr_init() - Initialize GuC Doorbells Manager for native.
  * @dbm: the &xe_guc_db_mgr to initialize
- * @count: number of doorbells to manage
  *
- * The bare-metal or PF driver can pass ~0 as &count to indicate that all
- * doorbells supported by the hardware are available for use.
+ * This function initializes the GuC Doorbells Manager to manage the full range
+ * of GuC doorbells (0..GUC_NUM_DOORBELLS - 1) for use by the driver.
+ * No GuC doorbells will be reserved for sharing with VFs.
+ *
+ * Can only be called when the device is not in SR-IOV mode.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm)
+{
+	dbm_assert(dbm, !IS_SRIOV(dbm_to_xe(dbm)));
+
+	return dbm_init(dbm, GUC_NUM_DOORBELLS, 0);
+}
+
+#ifdef CONFIG_PCI_IOV
+/**
+ * xe_guc_db_mgr_init_shared() - Initialize GuC Doorbells Manager for PF.
+ * @dbm: the &xe_guc_db_mgr to initialize
+ *
+ * This function initializes the GuC Doorbells Manager to manage the full range
+ * of GuC doorbells (0..GUC_NUM_DOORBELLS - 1) for use by the PF driver.
+ * All GuC doorbells will be shareable with VFs.
+ *
+ * Can only be called when the device is in SR-IOV PF mode.
  *
  * Return: 0 on success or a negative error code on failure.
  */
-int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm, unsigned int count)
+int xe_guc_db_mgr_init_shared(struct xe_guc_db_mgr *dbm)
 {
-	if (count == ~0)
-		count = GUC_NUM_DOORBELLS;
+	dbm_assert(dbm, IS_SRIOV_PF(dbm_to_xe(dbm)));
 
-	return dbm_init(dbm, count, 0);
+	return dbm_init(dbm, GUC_NUM_DOORBELLS, GUC_NUM_DOORBELLS);
 }
+#endif /* CONFIG_PCI_IOV */
 
 /**
  * xe_guc_db_mgr_max_shareable() - Get maximum number of shareable GuC doorbells.
diff --git a/drivers/gpu/drm/xe/xe_guc_db_mgr.h b/drivers/gpu/drm/xe/xe_guc_db_mgr.h
index 9b611a29b1a9b..ca62c6b86b273 100644
--- a/drivers/gpu/drm/xe/xe_guc_db_mgr.h
+++ b/drivers/gpu/drm/xe/xe_guc_db_mgr.h
@@ -6,10 +6,20 @@
 #ifndef _XE_GUC_DB_MGR_H_
 #define _XE_GUC_DB_MGR_H_
 
+#include <linux/errno.h>
+
 struct drm_printer;
 struct xe_guc_db_mgr;
 
-int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm, unsigned int count);
+int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm);
+#ifdef CONFIG_PCI_IOV
+int xe_guc_db_mgr_init_shared(struct xe_guc_db_mgr *dbm);
+#else
+static inline int xe_guc_db_mgr_init_shared(struct xe_guc_db_mgr *dbm)
+{
+	return -ENODEV;
+}
+#endif
 
 unsigned int xe_guc_db_mgr_max_shareable(struct xe_guc_db_mgr *dbm);
 
-- 
2.34.1

