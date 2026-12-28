Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D77F606A69F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pjy6BtlN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D53810EEB2;
	Mon, 28 Dec 2026 13:15:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAC0510EE77
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463679; x=1829999679;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=rOy8/E3opHh1w4UwOWukd2gKNavdh3l+8tv817s/jWw=;
 b=Pjy6BtlN3sdDHFzCw00tl5vQsydUQ1I5CxfKbQhy4nMTjS2u93hykrJB
 9AUUpAJBDjqb13nsDRV/tMxI+1GoYY5wYRTxHvDoOAPz9pfD8Nvp2vhca
 oIW7xNUnogMEts2tC4F5t6Hi5ULrE11+zLlmWrUTEJhMnDxHP4ngOey4E
 ze/H81j3TEsCFcQhoNNRRL56nc0hYV8A2t1Nm9mXM5OVtil/dSsDIUisD
 jZOGvBmZ0WYHZ2VDLm1WfiLPXXsvUpejsa4lUx1NFxa6ZuEdzq+470r9z
 dR80JX1mHL71foyHud9UntSZHhr52dKK6m49Ef7sC8ugyDcwP/6R3iABf Q==;
X-CSE-ConnectionGUID: vMtFTq1yRC6/hNCVTIckiw==
X-CSE-MsgGUID: 3EnNjecGSPmN+K19Hy/sIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7367638"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7367638"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:39 -0800
X-CSE-ConnectionGUID: ColZhgn+QF2h1ASbYIqcOQ==
X-CSE-MsgGUID: Nz0SEgUUSAiNYqlvWN00dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="11808146"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:39 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:39 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.11)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fpR26e5WFu7i0CAr382tb4cq71cZnvXNjNMdSRilK9Wh2gKZtLBRT6wlIMAjNfCKV3NdtNgqe4P3ajKyDak97hpjBlLfYL3OUvh5LiOWPsLIfCNTN6yhZ2MCaVmL0Sd/NYLZxeVLrzQ0CmaNWZUo1i5YolMAf5GJSFLLPkBMi9gqhIe2STQPpjicldkrUUl+3xiWXNEk5b0j9UFsk/zvHZeBmrxo5CBSHbSaV5+Qfy8n3Cpzq7u/zyhs7cEzn6KdBKghbsoFmFR/mke/+B+y0kyj2WbyLnKgIx23rWncSfw9DBZ5RbdvTcvIAQ6C+/VFcFntnbbP2kOef1vsskxMYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rOy8/E3opHh1w4UwOWukd2gKNavdh3l+8tv817s/jWw=;
 b=jjws8jBDus9xI0i/rONe2p1DAMe/P+aamZJZOU+FpjbCCBRGpW2ZJxl4TT4bAmz/+nZ9ZahaWxzO7ugD+gOMbk87FXQ513oDO9FQJFG4DDQIjg3kswfEiGgmmOwvSz3lKMtU/Iy/7k/r5p0MvGVG1AQtu5HIL9uvVWNw3DrQl6qsnt8nIXsX8c29mKH04zE/63IWbAzcFVmQUCw7YhHfUKCOagmuDYciI8Ax26CpZMtzG9ulI1VzIr6dKLsFvIAbM3TJvNUEvOl5zJPyFXfrbCNsjN+i1nZfpPKmL+Yplyl8hTSNv5yxi7EWaHo18mpWZhuvyo4B4HzqSD0oEigrJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:37 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:36 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v7 3/8] drm/xe: Define VRAM regions and pools
Date: Mon, 28 Dec 2026 14:14:13 +0100
Message-Id: <20261228131418.1910719-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7PR01CA0032.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::8) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a04c587-07f3-4709-38e2-08df64e485b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: pdbv/q5RPSap2WuWBaVrEBnWIAGYdo5byUVIbIksOEgtOziuM//firlaZJRIe9u7fsK+9G10395NqqQNQ/d8doJrhdjdB3uT/VJ8U3UcQiK5zGtmLYe1Re2GHcMRxV6oefrervtyXsm4C4i/UmdH037q64cjPcSFMdaoWOeJ5qCu78wVO8Hc8TOnYS3cvpTegQs4pZ/dnzLZxuU2KlKbGN9KDgdylc4A4+by7RwYZLt+OA+MLOI2yx7MQQgxSMbTCwTfOkszj44Dqbl/VVNPjc+jAOPsYSZs9yt4pNEHAigyUehgioEMAy6sLAO8LdzW8GCAV7rKROL3bUcVhp5QR4y6be/0T22dS5wZlZfnAi8tmxwBeMep5Dg6oatn6PJVBz5pPsZX+9U9EG2+LBemcYdewZYiN37Uu4XmOpstffUzq9MwUH/aNKxpdPfHpSNi4BG9Is9mfvHPfrMgBI8g9QsnYIKD7nXFhlqbS+DHWlu+qcV2b+CMU3i6nGl7iO81FPsWW0nslZfvAoDRRmZWxknWstx2S/tpYwEqoGWJFi08zaRWXNSj0IQOuw/xdaAurg9eHP92kvQw265k4PEXraF0032Fl0gPVn9stuLftuieugYA/8sAzhooQEDvwYi57ItVlM7xhOZZxzt6/ePLCDQ8we/y9T2FToCHKZwtRNk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2dmczhCemtTcGRHUnB6aUQyaDZUM2tHSjl4VzNRaVRrWlN2Ny8rOTNxMTZ2?=
 =?utf-8?B?a1ZDNVhWZE1OVW44Y2M0cUlEcDd0cTUxaHBxUDN3ejdSU1pNZGY2U0lSd1Yx?=
 =?utf-8?B?MmYxY21yVU0yWkhvMVI5UkppcE9ML21LZ1VKdHVOVmNKdFBMejJYNEFMdWlu?=
 =?utf-8?B?MFlhUkZ4ZU8rKy9KY3pIRkxUakRZa2pKY3hRcnNPSVBVOGkxTXpWSEpad2k4?=
 =?utf-8?B?MEdxOVNhZlBHWk43blAyK3NuNmVicmJjQ3FCejZBbmZIb3p3eW9OYTJWbFRM?=
 =?utf-8?B?NTRXOEVhbXNoMktoZ005dmtFTDIwNGhtTDJuc3dqQndSdWVQYzJ4N3BmTjAr?=
 =?utf-8?B?aVdzT2V5MHZlOGhHSnB0V1d3RG51MUpUdkdJZlozS1VJRGp4WWRIMEtlYkgy?=
 =?utf-8?B?YXd3SGJVckpvbVJ6U1VpWmtPTWxaMm0xQ1NiZmZYNHBrSFdyeTR2WXU4Z3FO?=
 =?utf-8?B?c2daeGFwdHphYUNkbFZkNXRkSXZJL3c5QWIva2RyOURPNlRMWmd2VDFWWVc1?=
 =?utf-8?B?NkVKMVM2NkExZGVMSGttbUZZY013NC9NK0NYTjhGOG1sTUdSVGFoM3F2WHhI?=
 =?utf-8?B?cmZFSWI0Z0JZY09FMGdyUmRQUmRtSHN3ci9uendSMGlKb3krRjI2cFUydDJ1?=
 =?utf-8?B?NFVGb3cvMnYrd2NScUN1UTlNL1VsZ3NOQmxtQkZVS3JrWm5sRXZVY1dXNXRR?=
 =?utf-8?B?RmMva1BQOU9TQ09MVGlENG82dnJKSVVrNzlHR0FuYWlQellaeWhDOXhlYWQy?=
 =?utf-8?B?OTM4a2xpVU1XUkNDMmg1VlVZVkhDUDBIbEoyQ1pua2dlTDFYbklKNzVUUExn?=
 =?utf-8?B?Q3ZZdnBoY0V1RVA0RDBOd09OZkVWRW5zZVd2R25HUEw3UWVwRmpkc21lOUg2?=
 =?utf-8?B?Wlh3Tzg0RTVMblFhZjBnc2F5MTBEcCtBVG54TWlhS2wxSHVPWmI2M25JanNM?=
 =?utf-8?B?Q2o3d0xFdVk0d0FMUlNTSjdPd2tkdnpyVjZmVkhVM3FCditQWUw1T3ZKekpI?=
 =?utf-8?B?SE52ZkF4OW5hR3RuaW93UzRIUFNCdmhlMVNBcWt2Mzhta296TkhoV3FxZ0RT?=
 =?utf-8?B?bHJjSnlmWW9Nc2t5K0RpdXQ0UWFud2JDTUNXam56VWNsS2RMYXJ0QVlrQUN0?=
 =?utf-8?B?Q09XRVMvNVFneUVFRHFOQitkRzhuTGxXSXFsSkpJYXc1a1hBUGtrM2dTNFR6?=
 =?utf-8?B?K1QwRXdNZzFpdU9EMHRSUFpFczJkVkNoSTU2eGJndFl2R2Q2UnhlWjFlR2c0?=
 =?utf-8?B?d3ArYkgzdmIrSjlNU05ld0pTSHZRSWNQMXpkc2MyN0ZpWGwzR3dqVnNLd2pv?=
 =?utf-8?B?TEpUd3Z0cnhRRHFqUG8wU1VEbmU3bWhBVUFBYUFoQ0ZsUFNFRTA2ZVY5a0NC?=
 =?utf-8?B?TUpoaENoNFpxV2VzZnVhR29XdzBNVzQrNkNiOHMyZklZZGdhTjhwUFhmREZO?=
 =?utf-8?B?a0pyVlErVmhmZHhWVlBlTzR2YVVsRE1HMFptUzM4c3NyS0ZDekRscWFJRlpS?=
 =?utf-8?B?T1Z1OEh6NWxHVUJQamVkMTRiT3g5RnlTcVVCWEdnM01RL0Z1eVZEMDZ2L1ZQ?=
 =?utf-8?B?YmZkVU9kTTZpenUzc0pTMjU2S2d5cm9xUy83enR1bWJHQ2o5TmI5Qk0yYXRU?=
 =?utf-8?B?VEJNdGh0OVdnNVRSclRxZzBPd3VSbmpXZEVqd1NDMkpRRWttUk5NWXFTMDhq?=
 =?utf-8?B?UWVWT1ZBSFhXbHNuKzVhOGdwVVJkTDV2TFNtSHYwajJ3UE4xcWZhbW9lN3NJ?=
 =?utf-8?B?d1RWQzBhbkdQSkxUMm9nY0UyWHA2NmpNYzJMNlJ2MDNndDk3NjBuclh5RDZK?=
 =?utf-8?B?aEhwQ1NYL3RwNXNKeHFLa1UwV1JjZFVvMW4wV3dUTE9GeG1CTkVwa3MrMGMv?=
 =?utf-8?B?ZXRuTm1FRHBLeXdzdHAxNHpsd0xydEdzVzJZSXQ5cGYyRiszMVV2d2MxSERU?=
 =?utf-8?B?Q0N1NitJeEYxdlhycExWQVYrTmpaa0pvV3NBMml5TzN4N0FTQUVUeTV0UkJj?=
 =?utf-8?B?ZjlhWU56OWV3Ulc3RWxDRlBrM0lMNFVySFIvL3h4SzQzTFF4RHNlNFZmTWVY?=
 =?utf-8?B?QmJGWE5BWXludUhjWFRDK2krRSt0K1BNdkVDL0dIV21qMnZmUDh5OUZvZGhT?=
 =?utf-8?B?Y0JoQkVoUEVjck1nRUU1Z3UvN1lpQ0gzd29ZZ1AyNFFHN0xpNXAxM1JiK0E1?=
 =?utf-8?B?ejJQWXZyVmVOMWJSZmJMeFJHdDJtZGpPODR6ZGs2MU5tMmdJeFdsdE84UHJQ?=
 =?utf-8?B?SlY3UmJNVTRJcFF0c0hLVGVKYWxZTVJUNklIRFVCSkJYdjk0Q2hDa1ZnbWps?=
 =?utf-8?B?dGtwUTd3cW9sU25QN1NCeVh3R09RZmVlTjQ3QlFOZzVySFhkeVNpQTNhS0U3?=
 =?utf-8?Q?A2PTmM82rFE87MeQ=3D?=
X-Exchange-RoutingPolicyChecked: Ag8RzxyswZKH8zKszHsFi5jiC2itrfsVbX/WVcWQUgkl2Fdet+DRJhNYBJcc+afdpKQwrhTDZ5p/1EZdSmKGCM2xQwqsgNEa1ZKMO5di28praVF6elMqks1/Ej7V69C0fkbNbaZQHLZJbHh+exNRLdv0jJbaOFZuKWcrpsPG7N8San2FP1ycqyF+T75v0RkDuku4tMNff9AEy8HIaVEA2umlwlXxTXCC4wiOta3T05tGiixacjGAXGvxpj94luh7Gz5N6/V4kZiQfpA61FbQ+PoFWrI2a0vyi26CnwwzxArjXLUjB7O6jdACLOrxckrFBz1or7nxTUCmFH1jXnsZeA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a04c587-07f3-4709-38e2-08df64e485b4
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:36.9176 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4t0+rorTUu2jj0SLggHaQ7g8A6rw/xrMnQncnQ4MNS1UKiH4qLmoaTeQgyj3aYEbi0szdZ4obyNUuniG86l3mF4K+xN39yydk5PbtN19EbQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

struct xe_vram_region currently describes both the physical VRAM range
(DPA, BAR mapping, TTM manager) and the target that BO allocation paths
ask for. Allocations carry no intended use, so there is no way to keep
part of a tile's VRAM for kernel-only allocations such as page tables
and LRCs, or for VRAM provisioned to VFs.

Add struct xe_vram_pool, a stateless allocation handle that ties an
intended use (general or kernel-only) to the region and manager zone
backing it. The split of a region stays in the manager zones only.

Also add enum xe_vram_binding to tell the device-level aggregate region
from the tile0 region, as both use id 0, and add a DOC section
describing how regions, zones and pools relate. Hook it up in xe_mm.rst.

v5:
 - Make the pool a small handle, drop the pool array from the region and
   keep the split in the manager zones only (Matthew Auld).
 - Reword the documentation (Matthew Auld).
 - Drop the claim that a pool can be backed by a region of its own, BO
   placement does not support that.
 - Include the DOC section in xe_mm.rst.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 Documentation/gpu/xe/xe_mm.rst     |   6 ++
 drivers/gpu/drm/xe/xe_vram_types.h | 142 ++++++++++++++++++++++++++++-
 2 files changed, 147 insertions(+), 1 deletion(-)

diff --git a/Documentation/gpu/xe/xe_mm.rst b/Documentation/gpu/xe/xe_mm.rst
index 95864a4502dd9..0a1b83486d92f 100644
--- a/Documentation/gpu/xe/xe_mm.rst
+++ b/Documentation/gpu/xe/xe_mm.rst
@@ -22,6 +22,12 @@ GGTT Internal API
 .. kernel-doc:: drivers/gpu/drm/xe/xe_ggtt.c
    :internal:
 
+VRAM
+====
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_vram_types.h
+   :doc: VRAM regions, pools and zones
+
 Pagetable building
 ==================
 
diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_vram_types.h
index 646e3c12ae9f7..311c0180c7570 100644
--- a/drivers/gpu/drm/xe/xe_vram_types.h
+++ b/drivers/gpu/drm/xe/xe_vram_types.h
@@ -15,6 +15,144 @@
 struct xe_device;
 struct xe_migrate;
 
+/**
+ * enum xe_vram_binding - VRAM region binding types
+ * @XE_VRAM_BINDING_NONE: no binding assigned, default value of a zeroed region
+ * @XE_VRAM_BINDING_DEVICE: device-level region aggregating all tile VRAM regions
+ * @XE_VRAM_BINDING_TILE: VRAM region bound to a tile
+ */
+enum xe_vram_binding {
+	XE_VRAM_BINDING_NONE = 0,
+	XE_VRAM_BINDING_DEVICE,
+	XE_VRAM_BINDING_TILE,
+};
+
+/**
+ * enum xe_vram_pool_type - Intended use of a VRAM pool
+ * @XE_VRAM_POOL_GENERAL: general use, available to userspace
+ * @XE_VRAM_POOL_KERNEL: kernel only, never exposed to userspace
+ */
+enum xe_vram_pool_type {
+	XE_VRAM_POOL_GENERAL = 0,
+	XE_VRAM_POOL_KERNEL,
+};
+
+/**
+ * DOC: VRAM regions, pools and zones
+ *
+ * VRAM is described by three objects:
+ *
+ * - struct xe_vram_region: a physically contiguous range of VRAM with its
+ *   DPA range, BAR mapping and TTM resource manager.
+ * - struct xe_ttm_vram_mgr_zone: a non-overlapping part of a region, backed
+ *   by a separate buddy allocator.
+ * - struct xe_vram_pool: the handle used to allocate VRAM. It carries the
+ *   intended use (general or kernel-only) and points to the region and zone
+ *   backing it, so allocation paths never deal with regions or zones
+ *   directly.
+ *
+ * Regions
+ * -------
+ *
+ * A VRAM region is the physical representation of a piece of VRAM. It holds
+ * the hardware properties of that memory: its DPA range, the part mapped
+ * through the VRAM BAR and its usable size. It also owns the TTM placement
+ * and resource manager, so TTM sees every region as a separate memory type.
+ *
+ * Each tile has at least one VRAM region. A region is identified by the
+ * (binding, id) pair. For tile regions the id is the tile id, which the uAPI
+ * relies on.
+ *
+ * The device-level aggregate region only sums up the tile regions for
+ * reporting. It has no resource manager and no zones, and nothing is ever
+ * allocated from it::
+ *
+ *         xe_vram_region "device" (VRAM region id 0, binding DEVICE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm:   unused, no resource manager                          |
+ *         | zones: none, nothing is allocated from this region          |
+ *         | size:  total VRAM of all tiles                              |
+ *         `-------------------------------------------------------------'
+ *
+ * Zones
+ * -----
+ *
+ * The VRAM manager of a region holds its zone layout. An allocation is
+ * always served by a single zone and never crosses a zone boundary.
+ *
+ * By default a tile region has a single zone, zones[0], spanning the whole
+ * usable range. zones[0] always backs the general pool. Before the manager
+ * is initialized, a dedicated zone can be carved out of zones[0]. It takes
+ * the next free index, and zones[0] is shrunk by the same size.
+ *
+ * Buddy offsets are zone relative, so a zone can only use 1G pages if it
+ * starts at a 1G aligned offset. A dedicated zone is therefore carved out
+ * of the top of the region, so zones[0] keeps starting at 0.
+ *
+ * The VRAM BAR maps a region from its bottom, so on small BAR only the
+ * bottom of the region is CPU visible. A zone is a single range, and only
+ * zones[0] may cross the end of the CPU visible range. On small BAR a
+ * dedicated zone is therefore carved out of the bottom of the region and
+ * has to fit in the CPU visible range, leaving some of it to zones[0].
+ *
+ * Example of a region split on small BAR for a CPU visible kernel pool and
+ * of a region with the default layout::
+ *
+ *         xe_vram_region "tile0" (VRAM region id 0, binding TILE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
+ *         | .---------------------------------------------------------. |
+ *         | |  zones[1]                 |  zones[0]                   | |
+ *         | |  offset 0                 |  offset zone_size           | |
+ *         | |  size   zone_size         |  size   usable - zone_size  | |
+ *         | |  own buddy allocator      |  own buddy allocator        | |
+ *         | `---------------------------------------------------------' |
+ *         `-------------------------------------------------------------'
+ *                  ^                               ^
+ *                  |                               |
+ *             kernel pool                     general pool
+ *
+ *         xe_vram_region "tile1" (VRAM region id 1, binding TILE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
+ *         | .---------------------------------------------------------. |
+ *         | |  zones[0]                                               | |
+ *         | |  offset 0                                               | |
+ *         | |  size   whole usable range                              | |
+ *         | |  own buddy allocator                                    | |
+ *         | `---------------------------------------------------------' |
+ *         `-------------------------------------------------------------'
+ *                                     ^
+ *                                     |
+ *                                general pool
+ *
+ * Pools
+ * -----
+ *
+ * BO placement takes the pools from the tile (&xe_tile.mem.vram and
+ * &xe_tile.mem.kernel_vram) and turns them into a TTM placement restricted
+ * to the pool's zone.
+ *
+ * A full zone never spills into another zone or another region, otherwise
+ * the reservation would be meaningless. Until a dedicated kernel zone is
+ * carved out, &xe_tile.mem.kernel_vram simply points to the general pool.
+ */
+
+/**
+ * struct xe_vram_pool - VRAM allocation handle
+ *
+ * Stateless handle tying an intended use to the VRAM region and zone that
+ * back it. See the DOC above.
+ */
+struct xe_vram_pool {
+	/** @region: VRAM region serving this pool */
+	struct xe_vram_region *region;
+	/** @zone: zone of the @region manager serving this pool */
+	struct xe_ttm_vram_mgr_zone *zone;
+	/** @type: what allocations from this pool are for */
+	enum xe_vram_pool_type type;
+};
+
 /**
  * struct xe_vram_region - memory region structure
  * This is used to describe a memory region in xe
@@ -26,9 +164,11 @@ struct xe_vram_region {
 	/**
 	 * @id: VRAM region instance id
 	 *
-	 * The value should be unique for VRAM region.
+	 * The pair (@binding, @id) must uniquely identify a VRAM region.
 	 */
 	u8 id;
+	/** @binding: VRAM region instance binding */
+	enum xe_vram_binding binding;
 	/** @io_start: IO start address of this VRAM instance */
 	resource_size_t io_start;
 	/**
-- 
2.34.1

