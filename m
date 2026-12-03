Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4609F606A330
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ixLGKO3E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1044610E4BE;
	Thu,  3 Dec 2026 18:14:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A94E610E4BE
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321678; x=1827857678;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=4LjWsZrtk8OZlDgHW9Jg0k0MDkZhxZuLCHcumIly2vc=;
 b=ixLGKO3EP28HpXe0eZLKeSU7uhmJl1a6QU/ZJx5JqCAIoAMyRO52gTrf
 kRafSKMbNYls/OUgd6S3wSyx6p3+Czi2KlFMH/W6u5oaWWZnojDx8Do8Q
 K8wvLbXao8OnKdApX8vgdH0QLWwJ/NWMFp3rFFKMFK39dw0356EdQaDKb
 8CxtoTpiDq6qZdhghBI8CFRT/gVMf8izW8zSFn18MvC702lYDSOSnHUEQ
 x4e5K5dP4E4kXiJNWF3LWJs09pghG3kKZ0z5s8ssJoywU4mBW/jn8vseI
 +lzccDPigDCLH/IOImbO/E714LMi6vxby4zwN0Klx5dBbrb0BA182km4A A==;
X-CSE-ConnectionGUID: aly87cWgQz+3gFixwBRIGQ==
X-CSE-MsgGUID: H+BEy3yFQoOQFaZPP3SZTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5148339"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5148339"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:26 -0800
X-CSE-ConnectionGUID: Ge7HTxq8QOiny/4sN3iPDQ==
X-CSE-MsgGUID: savbGuJaTW2cfrXipMnuhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13877012"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:25 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:14:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.31)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yoA9CxLN/d3br24OShGkRlYMvHgFRyKordMLq6uEfiB2pidLvSkosikMk1qckRjCFoFz+QcTOJdrXOp/xpsRVPTivTvHLTq+l1NdCE9MqPls2jUXIpHH3OyyfS223pPqLOwk+SppeXMfFhFzW5gcsiy3a/nObCx8li87xFeCJ3LgNmqb0tWXcaW/orZJV6yKV7dusfc33Ps/1B+zlbN1JEDvq690WUtfRGKG5TRw4wgfU/Dg1h/HwW+fJk8MRgnuKN5cvlj3Q9X1wxtPYVO+66IJPgvMD1gIrXwHhYJWhU5E6DN22sg3pQvBecPnFFfmpwSdbs8oNnIM2C+99QMHUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4LjWsZrtk8OZlDgHW9Jg0k0MDkZhxZuLCHcumIly2vc=;
 b=GM0QfBHsFn0F4mPJlpP3ssbH1YMAvjWky+TGTUENuhhp+dPL1keXqPVz7tJlEk4w5FABWO5QveCqon980+ksc5kH7tnhHC+drJompy3NSpnhgN0nySRQneRXfHTq44Y3otYlPURMqiTtQXhkV87i4jXip2Gpeps/IdmMghjx9R2ZrGkOUXl3Bxs0VFDPmlSRwOAzvJWSl6OjVMJ+kNh+Qgp7R1NpbIkZ8feHJdVAEcB6o3nvBzb4ThpXTy4/MeOW0h/EJHOMINliJPfX2FxRSPP/kHfKf+itBnicGlGXu/lIEGkxD6y9/vZ1uX1QDa3tXAMFKaymRB4D6W0fQHE+8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB6624.namprd11.prod.outlook.com (2603:10b6:a03:47a::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:14:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:14:16 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 0/5] Apply Wa_14028597154 to SR-IOV VF
Date: Thu,  3 Dec 2026 19:14:03 +0100
Message-Id: <20261203181408.362175-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0006.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::13) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB6624:EE_
X-MS-Office365-Filtering-Correlation-Id: 7902d942-2e6d-4e3d-2f01-08df51693dd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|56012099006|10067099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: LLLYQC1AUd9D4w+BOJaYJceli3x2iIwqnSc/V/4KUHVcTW3ArxYiG/yAEhjDTThOypFKg4BVhm/6hrhvNhe1rJe4ivX5rmu8cHkGbJK71igUXsd6TksD18P/SWSMP6d7Q2iIZ6Uxr2IJp1pgPo10UHhA/UtwbtiDtVocTdlysDxEEu5AzrEmubiNcUUFjmIwwJ+eyrvy+psnEvAwgRtiwiyMQxXMevNCUyTYo7Swh0tKhIKVCN1KDFWkGXaTSOSipqIqvbXQIpiMqQBVJq0j9YPuVvYnzNuQ2OBcdPxE+2Dj0CBevuvEPFEzhfxTmf7bP3Ow/MFDvrZKMKc29+ppuKxBPPtaHtWuCP9g1T0vWIbl/w3ueTDnU6iB6KVfy59x9Fm0dXXxJM8CpuQlHmjuNoRIR74YIfXPBii4uwIwVIbG8vBSYNGPmdKPNtciRxy+CfjiezL3JjWeNR82OQ81VhYZZIvFoDpE6O29Lf7Kjbm82SotWsOjJno3lQmliNeMtv++ppGDwhq7uNIYZhU583g4EYJYG6jU5LBlck7YlHoFfPL3wERU7K15IJU9fhgQsW0BJAuAxTeER/MiTzbNsnpmjheumNQHzPuIJmrDPf1SizqoQ28RkwOJBcsEa6gz3iNGH2kIvGrRqrm7jCL4S4Jo2PDpkpgWmCaJ0E7egJ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(56012099006)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eS9tT1B2Wml2RXdDcFFtWFlNTTZwY3k2SEdTU29Td3lkanhhaTkzM1FScG9V?=
 =?utf-8?B?T1BxV1g5cUdJS0I0MURsUGY2aXZHREJhMU42NkZscmhySTdIdE1oRTRxRGFU?=
 =?utf-8?B?dVZhTy9TbXJ6VDJHQUZlQ3pSR3RyVkJVNmJnK0R1d29HcVdBa0hQL2tUSTh2?=
 =?utf-8?B?eExqOE5mZlNRUzBtN3k5Y0gvK3BPSFBiY1Q3U3dnc2JtS2diSlQrQllyMFRo?=
 =?utf-8?B?MXh1N1JmbW9WcnoySXp0L1N5Y1RnOUorZUtrSnNMQnlrWUpxTURpS29MY3VZ?=
 =?utf-8?B?THVpbklCK2psc2ZJSGJMb3R6MngxSVhBaGpqUjdUVDVTb3M5bmxXL1FJbEVi?=
 =?utf-8?B?REk0cVlFS21QbHZYUGhMeW9JbWJMZnI2akRpVUV0eEpBQzkvQzFCTkx2UTEx?=
 =?utf-8?B?OS82Y1hVSWtBdDE3N1NlVmpiVXpCVjE1YVNpTzVnTVZ5TTIyZ3NueXV6UHpi?=
 =?utf-8?B?dFRFS0RIWXR4b3ZDeE9ZNHBDWXd0Ri8vdkVIaC9RYXYrRXZlcUx6cmFzMElB?=
 =?utf-8?B?cVpQNCtqZTNXaFdFM1Q1WGpERXNBc2Q1Q0hDSXhKblVGUzlQOE9MdkZIK3pG?=
 =?utf-8?B?cWdPWDFiRVlNaFR1SkVJTzRER2Fjdkhld0dEMmhsWnNCOTV1NGlwR3k3cEw4?=
 =?utf-8?B?TXhGOHkyYVVLdlU3d3R0VmpZUUlPMHIzWlhJZEhWcnRvWFV2bU83TTFXYmxF?=
 =?utf-8?B?N1pJb3Z3Q0V0cHN3TlNqcU8rbndROC81S09OWnY2a1pUOE5nVENDUERoOFhB?=
 =?utf-8?B?cVQvcTdaOWxLbjhKWVdXVURkSm5HMEFHTzZ1a0oyYmovZzNKT0JxWFRUV3Q4?=
 =?utf-8?B?YjNra0lIdmdweUZtN1FnRjR0OE1uSU1wZm0yOTN1TUtiUExUSEVyREpHZ1FU?=
 =?utf-8?B?K0MxVFczRUFrc2NCUVAvalB5WG5qb3k1d0ttS2JtSFRVbjZPU1RNeG8yTEE5?=
 =?utf-8?B?SzR4RVg4eGFkSit3bGM0d0E1c3hYZ0l4dGkxVEdEQjRHcTFBWHlHa05td0hD?=
 =?utf-8?B?Qm9BUUxaMzJYdW8wWWVPdHA0TWhQcDJRSmppbUpXV2gyWDZsZS9ESG1VcWNY?=
 =?utf-8?B?azNNWW9YVE56NU83MWVKMmVvdmMrdXdXQklla1hKd1ZuMXJoaU5vL3ZoQ2da?=
 =?utf-8?B?bUdic3NMK0p3emU1bVhmT3JITjVUdUlvRzNhY1IxcElHUnZzdmZmSEJiSjdO?=
 =?utf-8?B?bndmSERiUkorTHpXdFFJbkpPb0R0MUhtcG11RXMxMnFhdEhmZyszbFdBajAw?=
 =?utf-8?B?UTdObStoSXl6aHd3blFoRzR4VlZyWGlWdndiSHMySU1GU2pJb1FEdmZCSEhT?=
 =?utf-8?B?TXN1T211S1N3c09LRDRxSGxDRFl0UE12bHZQN1pHcEw5dXpncndrYUpNN1dB?=
 =?utf-8?B?SlFqUHdnM3JjZ0tybU5QS24xUjV4ZmJmSENXbWk1SWVMbno1NjRIY2tYMEk1?=
 =?utf-8?B?UFVNYjRCN1BhQlZlZzNHME5HaXlIdVd6RUdLZno4SEsxVmdnVSsxTjJPcGhl?=
 =?utf-8?B?cmRyWEFDOUxPd1FWazBVSlRjdE5aUTgwQlBhOTZBNS9xalFOcGVQR2h5Tnoy?=
 =?utf-8?B?R3RhM1p2blB3Y1RZUUtLY2ExMnI5VlM4VWppNngvcDNyTTBrdmtqVEFwMEda?=
 =?utf-8?B?TzJHdTJ6ODRYR1ltVEltemErczRGV2dyaHUzb09LNWVick5FdHhnZTROeS9W?=
 =?utf-8?B?S3BMa0pSMG8wOENNdUJJRE9Fdm55ZjYwM25pVlNrdk4yVzc5djV6QmxteDN0?=
 =?utf-8?B?TXRJR3dLTkpsS00wMWh1T1pzSkN2UTY0OE12TDUzQWg3RTNHTmx5cnpzSHVG?=
 =?utf-8?B?RlhuSGV3djAzS0lsSjlBUWRPSDUzMkhvWWhaTkNTZDFwYnF6bTlLd1h0alRo?=
 =?utf-8?B?TlFDcERXYkR2R1lpVU1yNWVmTlpUYVNqeFlLdFNmdlVLMnRndXBieExMelJl?=
 =?utf-8?B?bHNleXBYeHkzN1Z5b1UwUWFvUDVvTlNPNW94N1BPMlBLeHA4VUd4dFh6S3Jk?=
 =?utf-8?B?VHJ6a1RoR2JjMThMNGdlMCtDNDdES0NreXA4aTA5S3BlY2h5bDFiOFQ3OEVU?=
 =?utf-8?B?ekg1d1Z0K3Y3cUVpS21Za3NYRUZObVRWMkhIMnRjYjZzTjl1aG1QWVViSXkx?=
 =?utf-8?B?OGZVZHdQTDB1bEU2OHZuSFVPb05jbkFwbzhDZkVKSlY4S2thL1VhWDdNYm44?=
 =?utf-8?B?U25rRlQ3Y2JPYi9DV1lQdDc4Q0IxK2Frcm8rcWU3eW9ieUNONUVNSWNTZFRR?=
 =?utf-8?B?MGdmbzhKOUo5aDVxaWdrV0hyQlZ2STk4b29tRitlTHB4dUg4bmlDdHR1Y0I2?=
 =?utf-8?B?RkE1TXU1OUpQVkRvMC9DWVBJdVRQVHJBTW1VVFVUa2dQRUxqeVpnbzN4OVp6?=
 =?utf-8?Q?v6kfNb11iLuLvKvA=3D?=
X-Exchange-RoutingPolicyChecked: EbQYbZKDo6KlSVkoXkLxqgo+Dhwlo3y0BUR6AsBbo7YpU0ZioXOqYWxsuGc02hA78zVbzz/N+s3CTm1Nd42fGm2wuwku5uj+AYDb8ezsPwIcFpbWq6MwKDWBqCyqtkAxF4R9oi0XU50Pm/APb9u7+JQ9x4NNZD7M10e/fz25FRcpWS9R8vE6tYzY7Rs7lrSBlpQa7xORb6MJtp+t8JlMnuL/XEOsRH+Hx1fj+86Yt3C7kaebawG42ysuQ9HttitR/pU88nqNd2QQ4H4UYQoFneGfW7HqmXY1HOaGTMWtdHKkuuGfC/PsAnybtuGXt21jLbmeDytwTjLW6DeBQIZ8bw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7902d942-2e6d-4e3d-2f01-08df51693dd7
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:14:16.2429 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lKbSF5EgELXnI9sIih0yS9dMDCnSY/Yh/WvfoVSteA9yEX4siyRE/1SkfRk/iXuzRNZZruKWJ6LJsG8uD0zlf8n0Q90rK4qOzPw243yszlc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6624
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Wa_14028597154 requires the low-4MB GGTT PTE matching each 4MB chunk of
GGTT (addr >> 10), plus the following page, to be backed by a dummy page
of the function owning that chunk. The WA is currently applied only on
native, this series extends it to SR-IOV PF and VF.

Patch 1 makes the probe fail if multi-queue is disabled via configfs on
an SR-IOV PF. The GuC is shared with the VFs and the PF has to prepare
the VF resources needed by multi-queue, so multi-queue can only be
disabled after SR-IOV is disabled (sriov/max_vfs=0).

Patches 2-3 make the shareable GGTT allocations align the GGTT address
instead of the drm_mm offset, which differ by ggtt->start (the WOPCM
size), and add a KUnit test for it. This is needed to provision VF GGTT
ranges with an alignment that ggtt->start does not satisfy.

Patch 4 is the PF side. When the WA is active, VF GGTT ranges are
provisioned 4MB aligned, in whole 4MB chunks and of at least 8MB. The
matching low-4MB PTEs are assigned to the VF together with its range
and returned to the PF dummy page on release. The 4MB chunk below a VF
range is kept free of PF allocations.

Patch 5 is the VF side. The VF maps its own dummy page into the low-4MB
PTEs matching its GGTT range at probe, on resume and after migration,
verifies that the PTEs were written and fails the probe if they were not
or if the provisioned range can't be used with the WA.

v1 -> v2:
 - Fix build without CONFIG_PCI_IOV in the PF patch (CI)

Piotr Piórkowski (3):
  drm/xe: Don't allow disabling multi-queue on PF
  drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
  drm/xe/tests: Test shareable GGTT alignment by GGTT address

Varun Gupta (2):
  drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
  drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF

 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c   |  24 ++
 drivers/gpu/drm/xe/xe_configfs.c           |   6 +
 drivers/gpu/drm/xe/xe_ggtt.c               | 370 ++++++++++++++++++---
 drivers/gpu/drm/xe/xe_ggtt.h               |   3 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  19 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c        |  12 +-
 drivers/gpu/drm/xe/xe_pci.c                |   6 +
 7 files changed, 394 insertions(+), 46 deletions(-)

-- 
2.34.1

