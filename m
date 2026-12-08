Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F88606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MraAfpwq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1F1A10F8F8;
	Tue,  8 Dec 2026 10:08:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DF8B10F8F1
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724495; x=1828260495;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=9rE8VexxMznzTU/3KfdJjAAO73BEQKn4atHQr35w32E=;
 b=MraAfpwq58qfGunq0SkVxNZgjhdATDwFkiotkF33WT1HC8zpkmpaqTHh
 lAOEh0sOevrli4ev8k1adm+7qAkWIoesAOmz5uIPWuNSdzryQC8OdE4Xm
 VpqwWt/W2ED2U4iIuZu8/yx31Zl8JIOXDuI6qjxByk4tYtTPRJYf88h0w
 st2aDjT4P0WWO0jHs9HmrcR4AOToGLvv3C1SrkolZjqQFdjelpN7tIlus
 j51B+q+wwde5QWwj2x7ybYDUSxvgUYCV3IY4P6HAB8SUoJ7DTypW4rcmw
 jG7d/+5SFOiHCqVw88OJkNAFjgfsNqAtwKFysNmUtL7ByXKAtY38aEmO+ Q==;
X-CSE-ConnectionGUID: ZQVwD+JOQkKGeLy8hnDgyA==
X-CSE-MsgGUID: PJHLV590TcKZgx205dGn2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516806"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5516806"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:14 -0800
X-CSE-ConnectionGUID: Mdk5AOBORH6kTt8kXTGURA==
X-CSE-MsgGUID: Rfy2m0OlTmqsrhG7ZODOfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187721"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:08:13 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.9) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcsDwNLy3joRnzXQY2AuzVlvqbpyRcqZSVGhwQJh67tAfb+Dh33apKilzddnhkZ5f8v6YMu+KNRzSg23A4HXZpgzU8lbIFzEuL6pWlYGOwqyNRgw+wPrEKDB0FgfWJjZ8PhWSZpVi/fogUj6ui0QdvEueA7GShj4G6puX9W4ABVz48X9K1VWCkhlOVk8/XUpju5uJdcqV2sJkpdTN67jZSJ6EPlj6EGWSGUnKiYXo6zkzJimfsuoKTgdg5N2YKMTqO2xFJHFK3tFwTW3Pq3srNbb4J0tt63a0O4ClNB+W/+gj4466GYrITwX4Z1chA77gu4hpLeNcly2v4i+QYxE+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9rE8VexxMznzTU/3KfdJjAAO73BEQKn4atHQr35w32E=;
 b=ZlKhyBTebNdnKm8PB9cLKE5/Qw5JNX+JvgIJMylO8DqFa8/SkvVNckgtmrQnI+enCKW77/vdrZZrZ+3EMneq20+L14dZutfMbeXsS428wJuUX4WeVHcwOH6BREGDCtltxErF9dZxYFKiYGynx0o0UeoX/CzrehR7XBdU9bLczy5NcuXAvDoQ80wpXr+Gd02+kH0TW0sav92J3EHrKSKDYLXNo9543v3Um1p0eGNkFd7WuYrDHFRARnqqV+5MULOYebeLcDDrw1LtbNzmN0UVOuDBG0mJqrD2FJWo7vF+CjlzHPJ1zHAS4WDJRBye8kZiIuqd2EtVy3chesdkNEo+Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:08:12 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:08:12 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 11/12] drm/xe/pf: Allow to select VGPU profile using debugfs
Date: Tue,  8 Dec 2026 11:07:14 +0100
Message-Id: <20261208100715.967706-12-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR06CA0015.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ed6ea48-0214-48ad-6f0a-08df55132aa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: oA0HPSBKQFFtJazTgg3/PoNuR/PuZo310IB/0efDEpvQ4mbVCHDxIW1BzZvbkhMfE0OvdCszLE4Hfh2Kc4a0rJTmldQwWLKXZqBa8qy9cbCKfLy7dDpO7GJblkwJ8ZouJVn4g6AikrIG1PGArwL+ar0/rmWIhl88L7NS6n5ABucg9+Ecr690JVpGXcbsngqWEFmF326d2oZE18LtgmBUBtrlWQxf3sxRIGWlrWx6okjoLLXVxMvkPVeSs7il/ZY5fXZ1Jdna+l7OGDZoP3Ih1LTdBf8V1WC6A0KE6MtzRB2SfQJz0ZAiAWRkMh1EPDGTO5fFJ+MGP3/9BSj0E3qHabjlixCuxetESn8renNP20jRI4fuPcuPkaYUlhGdYlVBl/tI2nnQHiwc70NSm1t4CMi0gp2dni74ggzN7fBVsi4s3oVOPjGdgN12LgusPtAzMCFZsMia1gduRSYMvRK1S6RDeXqU7aey+JBzFLn/VP81iezZbc2sKtqumyrakGjdzoImaFP91RZ9ZE37++XUvrR3nwheWq1fUuNNLOvh4KEulJKK3fgDWk5gi2tx20ojw2KHhF3rYvcBrgRvY4NRlMAIL0ty2Ad/EWkz96xjsSBosvnppKUTfF+OzTHDAUl4DCsBUX92ZehDTHGGxzQdat12TqlOZ4mxKP3lhmTBeAE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0c1YmhmM2YzUzdoWTJwZ3lEeURBSkdlQ0gxOFNwbTZud0MrY2NUWSt5cWE0?=
 =?utf-8?B?OWgyT3daVklSYUI3SkRLL0piVnZGRzdZMjRQWXRRR25ISFJVR3FVb2piS2J5?=
 =?utf-8?B?SlEzb2NKUnJ4b3I5a1JhbFBWekg4WG9lekhzT3QxNG56OTg4dVBLSHR1OFQ2?=
 =?utf-8?B?Nit4S0dibGdPMGVXc1FyU3R4eEdDUVdJZlloWHlwR2FPTG9iQjRzU2ZlQUNq?=
 =?utf-8?B?Y21Lek5lWFFrcjZna1JXUkNVMi90UEtnWVBtTkxsR01ZV3Z2bEYzaUd4V1o2?=
 =?utf-8?B?RDFzQ0FIQ3FGNVNibllGRFEzMWx3NUJvQWlINmNqQ3FwblpjNnNEZjY2SWJL?=
 =?utf-8?B?M2I0SEFtSllqUjc5b0FKTGk0QzlYNVFuOC9LQ1dpbWlKNkNteUdzNi9qdTFa?=
 =?utf-8?B?TFZaZXFGL2JPcFliUzZJMXFoT1hVS01qM245dFV0d0wrQnBxYmpyeU5HK3U1?=
 =?utf-8?B?VVZTUG0xcVRlQlV6a0FYODV3Sm13QVROOGpoN0dya05UY2hKcmtxbjNUak1Q?=
 =?utf-8?B?bVVvVFpPZFBtZUVCZ2VDU0lRS2paelYvT2VrZkpEb2JQYXpaMUtrcW8yc0gv?=
 =?utf-8?B?ZW1BeVY5RlBMV2w0UnJqNndjNTVWdkY5WlI5ZnFLVmlrcVJZM2F2aXNrdnNE?=
 =?utf-8?B?K2w1WGJnS2dzRis0N25WSG5KanAwMkFxTld5d1gyRUhOZUllZk9RV0RyY3ky?=
 =?utf-8?B?T2ZsNjEwMXNUaDNyWGxFYm52Zlg5L3dhcDhYeEtrcWQvWFpOTGI0cmJBMHdN?=
 =?utf-8?B?R1VQd1Uxdytnc3dMY2hMZVkrc1JiSnppT29aT3BOMlIwN3B3ZTJ5Qis1YWZK?=
 =?utf-8?B?WExPMGY3MmJKVDhucmR6VU8zOENlOUhnWnhTdHdvdWtWQ3gyZHJ3RDgyZ0pK?=
 =?utf-8?B?NGRKUXNvS2NXdmJZM1VLTzdtVTNuSTVrQmFZdWFuNHBNaytPd05oSWNOZmxC?=
 =?utf-8?B?MjFTbHNycGVMT25qTHRrRzhzZVhnaWlmc1JwcWVCY3RKREtkTGNOYzFqZENv?=
 =?utf-8?B?ZjdReXBoL2tRNXI3NThtN09zYXdZNVJaVmp1NnY5eGs2VW5BSEVpd2NkUWcv?=
 =?utf-8?B?cHZWL2l6Y1ZZN2x3Qy9Sc0xBdWY0QU5SU3FiN25lZVE3ZDFxbzdxNkFqVW5v?=
 =?utf-8?B?eEV1WExodHFQZmw0UzJDZjdIWE1STUNlRzZnR2VWMUV5Y0RNL3dtUkZGUm9F?=
 =?utf-8?B?YkRCejZpZUF2dVJaNE41VW9LbUViNUpwOFQ2MWxyMDF5QW01bVR4d2g5Q3Zo?=
 =?utf-8?B?eE5MSlJoOWlzQXJMLzdJMTE3Y3h6QmU5WG5SZWpvMXlubzdEZ2xaNmk2REl4?=
 =?utf-8?B?L0xUMnF3dXMwblNBa2VWRkNMR3FZSmVWcGtldzY3TGtzNm9CRURGWWI2bkhw?=
 =?utf-8?B?SnRzN3cwUjA0K1Y2aVB4NjJWRnlOZEdNTEFsVFFwSGhpblhBclVheDlYMWtJ?=
 =?utf-8?B?TE9HSG1Vd0xpcW02cmZnQkVmdUhQSklXamF3WDdtUjVnQWl2MDcvZzVaV21J?=
 =?utf-8?B?WlNIWkJLMFNkbmFjbHhyOGpUZ0pQTFNQSnlKSHV1K3dyYmlKTGpnVEZMdGdh?=
 =?utf-8?B?V2lIOWwrTUZpMnRRaFg5TFRrb2swd09SR2FXeWJMa2VPQk9RZnQrUE9EODhw?=
 =?utf-8?B?ZUVhSU9tbU9vZ2pLS2FwY1hkTjlPdlhNY2R6NDhFQnBvY2xycnpwNVRDWXlM?=
 =?utf-8?B?NlVrZFljKzdlWFBxanJyVjA3SkZnV21LZFBZYnF0dUxxWlJVSzJtMS9HY2tX?=
 =?utf-8?B?dy9BUWtnOHFhUG4zQXo4MmxRdHptS1VvY2gzK2dOdExnWnRPWG4rUVBLQ1RH?=
 =?utf-8?B?NmpGYnBUVWFGRzByYWkyaUhhclVzZTllcStuanZzMllJSUVUVHVucmFqODU1?=
 =?utf-8?B?eWUvT1MyU1lPL1dMSDE0M0pMNkhJL25LaE54NUVyN0ZxdEIrZDdMZTBxOXZJ?=
 =?utf-8?B?NmZ1S0VqMTliaEQ0bCtac2NRUk51Z1Znd3pmMlgzc081YVlaRUVRK3YwdCt1?=
 =?utf-8?B?ZFZkSTMrZmZMbzRLZXJzVEFnaWh1TzZld3RIOWpYSUVmOGlrSnUvRFBvd1hF?=
 =?utf-8?B?ZnBhV3h3Ti9qUFZkVnB4NXBETnFBU0x6OU4vY1ZjbmZDbTBNQ2RSZzZJUjV6?=
 =?utf-8?B?dGs4VzE3dlVhMDRtbko4dk5RR1dLMWxDVmVsOVZIWmxzUytZUy8zbDJ4NW91?=
 =?utf-8?B?VVQwQmJDQ25CanF3OHVEU3FtMUlPem9zKzFub05WYkVJOUFCU1ZRTExaMStk?=
 =?utf-8?B?MktEYWprbzlra0d3ZmIweVk3SDVWTHJnWU8rM24rRVBBdlhyVHRXWk16V0Jz?=
 =?utf-8?B?aWE2WkRXaXJkanhlTUJIMSttVlVoTjJ5elVyUnRLVzIwNTFGdFEvMTNPdHNE?=
 =?utf-8?Q?0l65y2a25zlBclEE=3D?=
X-Exchange-RoutingPolicyChecked: L1W416z8JR6DQ35HNvZlOedpjk2jb4n/OfU91FhdYV8lyVJmNKiz2OThhW6i7uypY3d/NjOII0z/LbWCw9doH3Ny0CFqnIvc6b34R4fqjWxC0F4FNnjJf3Y090DOyoXpJhVSRQNefiBH8DBz0LcTgqi4HjssIg/yXmh5Jgl3fmTtlqY82O322O0uWvh1I/aKzQm3OGxrbcLc1XDhoYeX6O4otkV67RdUq1igxj75o956LrA5BhsqU2jIwGkVTqxNVxt4iMACjFYTetyd9v6nTGjbfb8dZLjOF+pTOYOibia5aXQqbjE66RWevUfv26fQ1Nt6lOVmvjLyDlkF6X4CGg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ed6ea48-0214-48ad-6f0a-08df55132aa4
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:08:12.0917 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xTHMt0bXp3YFMN47+tNyEtdusAAVMdeNT7LhAt5VSZ29rxutM3G1Y1xzlDJ58luEM0FVOIjT5aUzaBCyPghg1N51ObTx0C8jfF3T7ycto4o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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

With all pieces in place, we can now allow to view and select the
VGPU profiles using the debug/dri/BDF/sriov/provisioning_mode file.

When read, this file will display the current and available modes,
including predefined VGPU profile names. The currently active mode
will be enclosed in square brackets, like:

    [auto] custom VGPU_1 VGPU_2

Writes to this file will switch the mode or select the VGPU profile.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 82 ++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
index f583501e48310..26a4b3d7b7723 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
@@ -20,6 +20,23 @@
 #include "xe_sriov_printk.h"
 #include "xe_tile_sriov_pf_debugfs.h"
 
+static void emit_choice(struct drm_printer *p, int choice,
+			const char * const *array, unsigned int count)
+{
+	unsigned int n;
+
+	for (n = 0; n < count; n++) {
+		bool chosen = choice >= 0 && n == (unsigned int)choice;
+
+		drm_printf(p, "%s%s%s%s",
+			   n ? " " : "",
+			   chosen ? "[" : "",
+			   array[n],
+			   chosen ? "]" : "");
+	}
+	drm_puts(p, "\n");
+}
+
 /*
  *      /sys/kernel/debug/dri/BDF/
  *      ├── sriov		# d_inode->i_private = (xe_device*)
@@ -348,6 +365,70 @@ static const struct file_operations profiles_import_fops = {
 	.release	= profiles_import_release,
 };
 
+/*
+ *      /sys/kernel/debug/dri/BDF/
+ *      ├── sriov
+ *      :   ├── provisioning_mode	[auto] custom VGPU_1 VGPU_2
+ */
+
+static int provisioning_mode_show(struct seq_file *s, void *unused)
+{
+	struct drm_printer p = drm_seq_file_printer(s);
+	struct xe_device *xe = s->private;
+	const char **modes;
+	int count, active;
+
+	count = xe_sriov_pf_provision_query_modes(xe, &modes, &active);
+	if (count < 0)
+		return count;
+
+	emit_choice(&p, active, modes, count);
+	kfree(modes);
+	return 0;
+}
+
+static ssize_t provisioning_mode_write(struct file *file, const char __user *userbuf,
+				       size_t count, loff_t *ppos)
+{
+	struct dentry *dent = file_dentry(file);
+	struct xe_device *xe = extract_xe(dent);
+	char buf[XE_SRIOV_PF_PROFILE_NAME_SIZE + 1];
+	int ret;
+
+	if (*ppos)
+		return -ESPIPE;
+
+	/* don't let a truncated name match another profile */
+	if (count >= sizeof(buf))
+		return -EINVAL;
+
+	ret = simple_write_to_buffer(buf, sizeof(buf) - 1, ppos, userbuf, count);
+	if (ret < 0)
+		return ret;
+	if (ret != count)
+		return -EFAULT;
+	buf[ret] = '\0';
+
+	guard(xe_pm_runtime)(xe);
+
+	ret = xe_sriov_pf_wait_ready(xe);
+	if (ret)
+		return ret;
+
+	if (sysfs_streq("", buf))
+		ret = -EINVAL;
+	else if (sysfs_streq("auto", buf))
+		ret = xe_sriov_pf_provision_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO);
+	else if (sysfs_streq("custom", buf))
+		ret = xe_sriov_pf_provision_set_custom_mode(xe);
+	else
+		ret = xe_sriov_pf_reconfigure(xe, buf);
+
+	return ret ?: count;
+}
+
+DEFINE_SHOW_STORE_ATTRIBUTE(provisioning_mode);
+
 static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 {
 	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
@@ -357,6 +438,7 @@ static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
 	/* the full debugfs proxy doesn't support the .flush, which does the import */
 	debugfs_create_file_unsafe("profiles_import", 0200, dent, xe, &profiles_import_fops);
+	debugfs_create_file("provisioning_mode", 0600, dent, xe, &provisioning_mode_fops);
 }
 
 static int simple_show(struct seq_file *m, void *data)
-- 
2.34.1

