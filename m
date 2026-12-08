Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA65F606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgWGOBfs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72FFE10F8EE;
	Tue,  8 Dec 2026 10:08:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FFA210F8F6
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724482; x=1828260482;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fK2E2DjeWgmDBf1BdaK5e99NUkgCuTYDpY6AEfEX0Bk=;
 b=EgWGOBfsLv75vH3n37DzcZ97ZAEFEFQY76ePkziRrW1Oo6AihB6vIB+e
 XFn76TmNYI0j8lUUBMWS7MxzjIzGwSGtO5CKCLAZlGEbH94F5mjst7jp5
 N9cfctsWOUv9jmmAtSxz+bFmgqveApX+4JK4kG/SHJBW4e6/uCqzvrvgE
 Rb4JpuJ0juR2kEKjT+KmjvYILC3iZORMpMZI1yWDq2db2t3Gwk2NnHkb5
 KkX1TC/WQ4uVSa+aPXJN5fpymgZie3+uCPFZ1M0PO8AxWxkXUIoQiiYq7
 NZ3PpsQTNTXiS3cZHE4cezzK5X1Td+rz1JIOmokvj/3MDBBlPNeoNyvB5 A==;
X-CSE-ConnectionGUID: BM0aoukfS6yHT7+4G6Cjsg==
X-CSE-MsgGUID: KvSjNT4QRryVMS4mplrMcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516787"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5516787"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:02 -0800
X-CSE-ConnectionGUID: tIMzcPykTQ6zxvEGSFgZMA==
X-CSE-MsgGUID: WjjDUyywQQege+diaTTvWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187651"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:08:01 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.6) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YWW6TWKV025oIi5XOgz62RMS8b7edV0CLuyS5WUV7j0sJaSGx3qK5U9Aezr0bALnztaOATGfu11NaW9rDdxhKRiBqc/2ND7bOj+tELre/b/VRCtbtQ5clyYsptNzsmp+1+ElsCsbyrhcaPvccVLRJ0WOjqlraxufWn7tTahwOXgm3BMMA47GhOFK3j7AtwTwJY8mQUem12fAyKSDh5c5qwjjSmq/BfEqXjIYKHEG2v30wJSPy7ssmQj5CH++oc61Ln1GGzkSI3n3XIKiDjN2NyTVkwdPPo03583VnOC76JdqmVxcMq9pnfXTXbctUvRnM7jRVGR/Kpgmc+t/dgjWBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fK2E2DjeWgmDBf1BdaK5e99NUkgCuTYDpY6AEfEX0Bk=;
 b=ltQrA+sK+BgZrwlIHgfw70CNnWhqHCtovzAJ1J0ldqn6oyKPfJoUb0vZ5kk/fg29MdqLk+43fEoV1IOCeKCqbBVCjGsvo/UIIaBB9+dmxxGO9NhHjt4w+7kyb9ax4CxZnsDR1aKNqHo+PoDp090Ui1HO9NranT2Abe6pnZSRqVsz67K++XPknXg60khxFkenQ8YgxiTPctiwCEoz4EF22y8RTswGrUyvNCFx3Z7eMPJXLFOWvaR+1vjRl4aYkPeAwsuj5H3xVvuOfyjkUfNxzbAOx1UPx9H1ITvNV8dg+v7UeOcVxmt3UyMOLqNf5ea8/ToM2yQX8gp1SGrGSy/pag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:59 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:59 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 08/12] drm/xe/guc: Update KLV helpers with driver KLVs
Date: Tue,  8 Dec 2026 11:07:11 +0100
Message-Id: <20261208100715.967706-9-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZP195CA0001.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::29) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ae11cb4-9c60-4edf-50be-08df5513234f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: RvS593Kc/9YgonjTybGbqkc4JZS51Fli/tkFflT+gb1uxGH3UOpb+VwnTKL0q+r/brfMzTMR2BstVPF/VGKmbwBFm0NSdqMVCkryViGn4MEOwCsz+0A6bRiqKrzy1G4vptds46Z28dClbMgnZoZ0Kub1Kcd3d3pTUIXyn+YSEe+c1mMuwB1wSMBIJ9bw6dyIb3CF2OruhBvjQ7Zh7LH5rRR0IQKWBEybRMDPk/hi4Rqon1JmLSRnv8B0YBacwX14HQEdTa0dt6SDNwFci68i+rGpPZYuRZPe4Wc23ShPSv09+l/oM7wjpg8riPcesgOZCmrX1xCS2338+qyaMsiPD8bglfa4WRqceArmXJvOb60t9whYhK6ZpTAxXtwx2H6ubDRZ9Y/uwB5cQhOydFwrn+Yezj+eFyXebi+dU+k9zZmpdDEbKpU8uD4of5GdmEEIzTj/6dDKUnKXmTdP5ODf8hO7FevgpZDYcRMMUP+Nv/y2VQr4pXTs6PFoBe1yX/kl0dNShRNeY9MFRccJZuy5qhsB+VM3ApAWzjhzrQKewYFp/Q4k3qOBTT/wFyCFpAjL67Nib8ZIpSl7bHs86ncnfD2Oo2zFP0E+QiJWlO0zxMi/BI9JCSt+JELR0xGJvjRU3L4MRI4JfPg/E2A1y8kJ7RJhE/QWPGVWUje1UgQP0sY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1hOeVFIZEVzRXcxcTdFb1puSGNHdHR2Z2JyWFNzTFBwczZ3bVlWUkxyQWlU?=
 =?utf-8?B?d2x4YTMyZlNkTUdjTGdhQzRqQ2IvSlJIc1hMaGQ2STlOTVpaNXV6NUhFamt2?=
 =?utf-8?B?dTY4QjRKNk1kUVhIVFFNZG5wNTl3TW1kRlhxMERQMHY5TVMvWFBXbTRNNURF?=
 =?utf-8?B?VDd1c01XVVRkc1NlYnQrcEl1SXRQOU5ibjdIcTAxYVFkdmFKZWJXbXc0TWZ1?=
 =?utf-8?B?NTlibGZYSjlPYkF6elNpd1YzRVRiOTh0NC8rRWFMTVVQN3QrczM1Y0lBNC92?=
 =?utf-8?B?UVZSMnNhYndSSGlsV0lOdThlT3NRZkZkR0t5Z01wUlBKNm5OeEtvMTR1akdB?=
 =?utf-8?B?MExrdFZNa1l6SWcvaGZuUGVsWjQ5VkhVN3pQNG5QMnVJbzBYOEQxVTZoTHpo?=
 =?utf-8?B?RnZnQndLbXM0Vkxza2JmTE1qWm45cEd3UVhCditlRS80NGJvTHpDWGk3R0Fa?=
 =?utf-8?B?eFI0V3htOXZ6Y0kyLzQzS2I0YmMrSlJIU2l3LzQwR3FnR0RpSk1MczFrQWFN?=
 =?utf-8?B?OTdHUytOZFZEb2xYSE5HcVBNVi8zRXAvL1B2amY3bVlycWpUZUlnYktSZCtF?=
 =?utf-8?B?UVRoenlQeGE3b2ZtU0UzckZNdEJ4eEhUV2NNZms4K0JmYkZGRWJ3RUZkRkRW?=
 =?utf-8?B?T05uUTdJQVd0RkhaSW0zZC9GT2s4TDNOYnNsd2RpMDhHZ3FKYUd3QzJaaTZL?=
 =?utf-8?B?dzRnQkVyZXpBNW1Bemx3VElnVjdPcWRWbGdUNkxGV1VCK3drdUxtVzhGZEFt?=
 =?utf-8?B?NUZWM1ltL0Zhc1UzRG1oWWNyd2VhS1NDM29rMWpnZUVDT000WlRNdExRR05i?=
 =?utf-8?B?aUtRUVdlZkhGL1BJalE4YTF4cHo1NVgxalg5SllZWUc4QWx2MldhMkNiZTZD?=
 =?utf-8?B?ZGhJOXZYb0JINW1tallua0NmVCt4WktnaW1oZFdCaytaL3orNXU2MGlySGl3?=
 =?utf-8?B?SmlDUjdKQm9vU1hIWTVxY3dCMjNFdktGSitTc2I2SUJxRElpMU5SaDZEUWVz?=
 =?utf-8?B?UmtyTHVPd1RWZnJOcEtmakQwRzJIcXNud01peTVXV1c5emU5WjFPT29MZXcv?=
 =?utf-8?B?dWY4KzV5dHNlemE4ckRzK3UyOWRSeTlvM3ZGRGtBU2dtanFibCtKMURUbGRk?=
 =?utf-8?B?K0xNT2tnblR4OUVCU0RmUURxbnNQVklxQi9KSDhDUEdLZmh6eC9JbkV5TTgz?=
 =?utf-8?B?UlJhWFY1cE1aSVNSK0xWTzlzQStiaUlwSlVzWE9NSUczTXNJK25iVzVFWXFY?=
 =?utf-8?B?R3BuWmFFdWcyQ1lLRnFYcVhBcUtERnNUTHJuSXRIWHVyZjE1a3N2SERITkhF?=
 =?utf-8?B?ZUIvN0FjM3FpZUNGaDFaSCt3MHVVYWYxTGFzakM3cGI4cStzVWt4NG9hTFhp?=
 =?utf-8?B?UHc5eDZIZ2pEQWhicCt0MVI1cnZTZkZCS2RaY1hkaThENWcwZ1lERUNEKzFX?=
 =?utf-8?B?ZDVYcmNBMSsvaUR0WVpQL3diZ1NLYWR4eXZhekVleHpjbjRPMkJGYmhjUU9p?=
 =?utf-8?B?bFZsbERKcU1yd1F1eHovaHVyV2EyYTlZckU0R3BPNDFVSmh1NjBUL292V0cr?=
 =?utf-8?B?Um9tUnNBUTlTWngyNGZVazY0WU1ibnAwcU95U1FRQ1lJQVJweGNONXhnaE53?=
 =?utf-8?B?cFo4ZnZsUWd6MHYyVlV5SFErNjZaNlZiclFjN2NKT29LUllydEoyUExhUVB2?=
 =?utf-8?B?d2d4UDAvNW56eFNsczR5WHMwcUFzTUtxK2Z6TjlaNEk0UUFLRDdURVNTd211?=
 =?utf-8?B?ZXdrV1FaWDhtZmhYSGZqeVJqMEloVGt0LzM2Y3ZlSk1MbngyM2dvVGVNd3J3?=
 =?utf-8?B?TXdGcGIxMjFXeUJmeGN2Qm00NkFIdHRzZ3lxcXpZUk0xUnQzSE5mNmkyS2ha?=
 =?utf-8?B?UFhTYjNiSWo5Y2RPVTRYMTI0djZqS1FwRXJSa0F4OGEwYldjbGxlTy9BUVNG?=
 =?utf-8?B?T3hoYkVyai9oUldmVThJK3I2S2YxeXREbnFFd0FVY1orcjJWQ09NcU1rOWhZ?=
 =?utf-8?B?SjFGYmJjT05EYm1NeWJITUNRUzl1OFZhMVFVOGhPRkVjWjRXWHVCV0Y3YWxR?=
 =?utf-8?B?RWxWTEo0Zlh3Rzc0QTN5UksrNHhMbGs0ajlmbUVRaWhSOXZ2eFNZblh6RUNa?=
 =?utf-8?B?UkRFSjhVa2JBTlI1MXhqSEFxZi9SMkc5Z3gvQkdDYzRqTStBcGN3K3hLWEJQ?=
 =?utf-8?B?enN3TDRwdTdkN1lESUhzaWNjZ0VyZTRWQXM4MG9ncDAvU1ZqSlBCL3FoQmNJ?=
 =?utf-8?B?cVpLWG9VeUJVNWVSRW9OWkRSZ2xsUHM3YnYrV1FJTEVINHVqTDBlNFVVdktH?=
 =?utf-8?B?Q1p5di9sMzlBcTZiOUlkbFY2SWNFRi9BdEhTU0IxMlRObHdaZnE3cTc0eGxa?=
 =?utf-8?Q?uVQaFlx/X+AG0qHs=3D?=
X-Exchange-RoutingPolicyChecked: I6U+qZGEyhkbndFgDMqNisGWE/Jh8kOzSVXCHBKDu5x/6zuuIsNGDvjZZrwj+f9U8QXpDTWLu+HP7UeCY6g1OOtzpaTHEOW2eRx4PKK0Wo0bBjNsEw0PD9JlCvhkZjeNr1oJLNj6AvsDuUlQ3GN83WQA3p6wSoBPgmwJ/L1WTxBAkPFg6caOLl3X6gVrWDuGFpNJCoo9Yng9fx26N853KwqDZRTf4kDE4rQ9jff9oKQr8KEcGTPaiGAtU+M56aiPYKDG75YvLQFT7aEQEt9n0UhcVEGBdVZGFVcDFFteSgQcHMjDHVD9QAqesjys8TTP9on6rozjzekGuHfO6RkYeA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ae11cb4-9c60-4edf-50be-08df5513234f
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:59.7186 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e9iLdy5g5Ur7v5BSYacBvhMpH2sfzRAFiqvNqF1SZXxkJBENIXLIKg5CUl/OIdzBt3OEhJCqKCeIehabPpFMbv/C7QSx7ZWKyZfMy01h01o=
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

Add recently added KLVs to the xe_guc_klv_key_to_string() helper.
Also treat the VGPU profile KLVs as group keys, so their content is
printed recursively. Since printed KLVs may come from the user, limit
the depth of such recursion to not exhaust the kernel stack.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 .../drm/xe/tests/xe_guc_klv_helpers_kunit.c   | 19 ++++
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       | 90 ++++++++++++++-----
 2 files changed, 86 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c b/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
index 4f7c81c9ebb8d..35ac759792d4d 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
@@ -707,8 +707,27 @@ static void test_print(struct kunit *test)
 	xe_guc_klv_print(klvs, ARRAY_SIZE(klvs), &p);
 }
 
+static void test_print_nested(struct kunit *test)
+{
+	struct drm_printer p = drm_kunit_printer();
+	const unsigned int depth = 1000;
+	unsigned int n;
+	u32 *klvs;
+
+	klvs = kunit_kcalloc(test, depth, sizeof(u32), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, klvs);
+
+	/* deeply nested groups must not exhaust the stack */
+	for (n = 0; n < depth; n++)
+		klvs[n] = PREP_GUC_KLV(TEST_GROUP_KEY, depth - n - 1);
+
+	kunit_activate_static_stub(test, is_group_key, fake_is_group_key);
+	xe_guc_klv_print(klvs, depth, &p);
+}
+
 static struct kunit_case guc_klv_helpers_test_cases[] = {
 	KUNIT_CASE(test_count),
+	KUNIT_CASE(test_print_nested),
 	KUNIT_CASE(test_encode_u32),
 	KUNIT_CASE(test_encode_u64),
 	KUNIT_CASE(test_encode_string),
diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
index dafb5b74e4509..055ff12206458 100644
--- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
+++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
@@ -17,7 +17,15 @@
 static bool is_group_key(u16 key)
 {
 	KUNIT_STATIC_STUB_REDIRECT(is_group_key, key);
-	return false;
+
+	switch (key) {
+	case XE_KLV_VGPU_PROFILE_KEY:
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		return true;
+	default:
+		return false;
+	}
 }
 
 static bool is_reserved_key(u16 key)
@@ -92,6 +100,24 @@ const char *xe_guc_klv_key_to_string(u16 key)
 	case MIGRATION_KLV_DEVICE_REVID_KEY:
 		return "migration_revid";
 
+	/* VGPU profile KLVs */
+	case XE_KLV_VGPU_PROFILE_KEY:
+		return "vgpu_profile";
+	case XE_KLV_VGPU_NAME_ID_KEY:
+		return "vgpu_name_id";
+	case XE_KLV_VGPU_NUM_VFS_KEY:
+		return "vgpu_num_vfs";
+	case XE_KLV_VGPU_DESCRIPTION_KEY:
+		return "vgpu_description";
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+		return "vgpu_pf_config";
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		return "vgpu_vf_config";
+	case XE_KLV_VGPU_BLOB_VERSION_KEY:
+		return "vgpu_blob_version";
+	case XE_KLV_VGPU_DEVIDS_KEY:
+		return "vgpu_devids";
+
 	default:
 		if (is_reserved_key(key))
 			return "(reserved)";
@@ -99,27 +125,25 @@ const char *xe_guc_klv_key_to_string(u16 key)
 	}
 }
 
-/**
- * xe_guc_klv_print_one() - Print single `GuC KLV`_.
- * @key: KLV key
- * @len: KLV length (in u32 dwords) of the KLV @value
- * @value: KLV value (as array of @len u32 dwords)
- * @p: the &drm_printer
- *
- * The buffer may contain more than one KLV.
- */
-void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p)
+/* KLVs to print may come from the user, don't let nested groups exhaust the stack */
+#define KLV_PRINT_MAX_DEPTH	4
+
+static void klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p,
+		      unsigned int depth);
+
+static void klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p,
+			  unsigned int depth)
 {
 	const char *name = xe_guc_klv_key_to_string(key);
 
-	if (is_group_key(key)) {
+	if (is_group_key(key) && depth < KLV_PRINT_MAX_DEPTH) {
 		struct drm_printer gp = drm_line_printer(p, name, 0);
 
 		drm_printf(p, "{ key %#06x : group %u dwords } # %s\n",
 			   key, len, name);
 
 		/* print group recursively */
-		xe_guc_klv_print(value, len, &gp);
+		klv_print(value, len, &gp, depth + 1);
 		return;
 	}
 
@@ -143,15 +167,8 @@ void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer
 	}
 }
 
-/**
- * xe_guc_klv_print - Print content of the buffer with `GuC KLV`_.
- * @klvs: the buffer with KLVs
- * @num_dwords: number of dwords (u32) available in the buffer
- * @p: the &drm_printer
- *
- * The buffer may contain more than one KLV.
- */
-void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
+static void klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p,
+		      unsigned int depth)
 {
 	while (num_dwords >= GUC_KLV_LEN_MIN) {
 		u32 key = FIELD_GET(GUC_KLV_0_KEY, klvs[0]);
@@ -168,7 +185,7 @@ void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
 			return;
 		}
 
-		xe_guc_klv_print_one(key, len, klvs, p);
+		klv_print_one(key, len, klvs, p, depth);
 
 		klvs += len;
 		num_dwords -= len;
@@ -178,6 +195,33 @@ void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
 	BUILD_BUG_ON(GUC_KLV_LEN_MIN > 1);
 }
 
+/**
+ * xe_guc_klv_print_one() - Print single `GuC KLV`_.
+ * @key: KLV key
+ * @len: KLV length (in u32 dwords) of the KLV @value
+ * @value: KLV value (as array of @len u32 dwords)
+ * @p: the &drm_printer
+ *
+ * The buffer may contain more than one KLV.
+ */
+void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p)
+{
+	klv_print_one(key, len, value, p, 0);
+}
+
+/**
+ * xe_guc_klv_print - Print content of the buffer with `GuC KLV`_.
+ * @klvs: the buffer with KLVs
+ * @num_dwords: number of dwords (u32) available in the buffer
+ * @p: the &drm_printer
+ *
+ * The buffer may contain more than one KLV.
+ */
+void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
+{
+	klv_print(klvs, num_dwords, p, 0);
+}
+
 /**
  * xe_guc_klv_count - Count KLVs present in the buffer.
  * @klvs: the buffer with KLVs
-- 
2.34.1

