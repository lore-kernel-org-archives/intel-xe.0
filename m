Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB4C606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 05:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noxbw8Jw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4338410E2B9;
	Thu,  3 Dec 2026 05:28:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A469310E2B9
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 05:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796275715; x=1827811715;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ZhImhGTlEgpfZowI7JOHf5hH+DV+TD4wVGu6J0UE/7o=;
 b=noxbw8JwOw+FjXNTV3LXIayyoWnCGmoLkNfkXqbcPdfZya2bRI83oNch
 8gM96EZ43xHDbqVHCuUChDQ8L/1XoiLNolYePIEmUR1T1um8xSLTqhraq
 NM/Tb4Y7DEsrszxjt4CJfEq3ajBa1YVwnOl6QdnvZWqr8o6ffBUlNhnk+
 Ami2I1ElWbXR/szBQha/A5Pl8LfZp8yxZELmzWdVnUJmICkIHxPcHIOW/
 zeDRwlyGxBoRng0i/Grdf9iBeQm4MsBlyrz1bc/u7ZuK/LW5p/rcMDd71
 9Cm/zY7uHJumadLSjLGhLAfW8X2riMLM4TRs5NwjaoLVcHISIsVF5w2qY w==;
X-CSE-ConnectionGUID: RKyDaN8PR1aRuQOaGJuHmQ==
X-CSE-MsgGUID: Qc+vsuBvQauLS1gs1A3nBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5265811"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5265811"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:28:35 -0800
X-CSE-ConnectionGUID: Mirp8TSKQumyrMBr9wSaWQ==
X-CSE-MsgGUID: OsrYh2vLRSmT9bA5S26ZiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13753795"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:28:34 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:28:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 21:28:33 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:28:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/iNihTHywLj618vFoJpPEI3zYmbAFp7FlbzGCodiNHvegJ6AU0DxrUZSR3JmNo01+2M1eN1oGxil4lhf1oi1FuuNarn62dS3zbkZPm6wbJ2BmuARPTw6Brk3gRKxq2U2l//TPPS6qFt1NEYHiSs3YnRehDoCT9UpFnfv8uDwQOvgmoAo0FS4fLDgMrwdRF1ZTZpVJjOmQ+mFkw/y7LxzPWHTcB8xyw5JAqVKSHbREup8mCSdhs0odIfdZxuLG68XL6vgzOapO0/dav1kqfL9iwWl4QwXZYst1tdz20g/jdd9nBzNybdXLyklUoglgzqC0dXeyCSo79D3wP0LVQl7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZhImhGTlEgpfZowI7JOHf5hH+DV+TD4wVGu6J0UE/7o=;
 b=Qfxb/48bTesh0VRFNnec3hKXTcMH4Hpg1iwHGIiz8tyJ53n/VqFY0DDyxXGaVAnGDY6EaN6OYU6L3CfByPHfiwouvqIoVYz9TtXKP4mGJ+pxJ1RT/hrl73zsKiUIFPmg3Qi1BaBQQcMl7I6z/BDOgJN+5yLBZSyARqW2giwtykIElpME84AYJ1KB3NEFc3DWEeXluxrCIeKxA1U6cYuqvc9P1aTMCQ42OflIwv1LYUalCVVSWc0sn+NRy+PG595LMJdbRRW+int+wY0BZUctD8zEO4la/qZU4G/UM+GzogZIYDOZFpzSMcwor0/yWbBd24bj0KhgSFvpJ9liNG9fVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH3PPF681F257FD.namprd11.prod.outlook.com (2603:10b6:518:1::d29) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 05:28:29 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 05:28:29 +0000
Message-ID: <dd8c3ac9-bcde-44cb-9888-3d5a44e4de75@intel.com>
Date: Thu, 3 Dec 2026 10:58:20 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-9-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261202115714.2320298-9-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0069.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::10) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH3PPF681F257FD:EE_
X-MS-Office365-Filtering-Correlation-Id: febdc7d5-8cec-4bef-87b4-08df50fe4374
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: NF/fgOG96+BoDbAaYqtKHUwa5fA0ARqAn23XNu6KSHyIKwnFFI6RWsb6QtG2LRTvmM0BGQi5ZwKDGyS7TiaNyDhkD/39541NUtU54vjsJn8+CpvdZMlJ1au8LGz1sTHSao39sZ9ubBYnCdsfnwsyBfPRBT0E7gKbn/KsAujr6igY1vGDTEnLkcu73KaS7Ny7zj8QHn1i5mff/xqe1VkK9COlfcKk5UArA3iadHEJY7QyYGVGtUdBqqGpJg41ZuDPYlGd3JD7ilEntPD5Ce2uVOsEe+zhaesj1VYdeqkhzdILwCpkxLbrz+i1p1Rp7swkjFp2Rk4k2bRgCQdsIcojP2G1SkxOT8MEogyzM6NhAnUj+lVCE8dxJI65zd9886GpFgXLWhkCnocN3Ito+QaBlHWYLAPW6/ZgCdrP79z64Fiv+Sr+x+cLDFjnz5r7bRhykbdfkhDWQYKdXyOm7TG9OwWhc74rVMqMzHQ/7S2wQ/d3Foa62tofSIBpOgjj0boMBjix8RwiVbKoFin5SBnPz3IObf4q/AEeG9agalhKgSu6Z2w+o4rJoLnQh+tcueWuEbHIvFaGbus1IP7a0zKykaTktdhYnk7MlnQb0BWYi/K1XCBiftrG1aWW1Xa1WI1PdQ5x4+8nv0YGNGXc6I4/07Le3+ocxX14EdO2UqqglFk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHpXck9FN1BYWjVUeXhVMllKem9BUG5qODBLczdYOVppUlZsVThMdVE1MHk2?=
 =?utf-8?B?QUxNQlo0bFhxR3NHY0tlKzgzL09LQlROanVjeDVEOE5MNEwrNGx2a09udlR3?=
 =?utf-8?B?ZmcybHRMTVppem15Z09WMXJ4LzlaQ0hVWU9kSXJWSWpqcnMwazl6Uzh6aUhB?=
 =?utf-8?B?djQ1OW1QdmdiYkhZZzdQWkZKSHBYdDBzUDN0RlNHVWRCaGVQRFQvcmprOTIw?=
 =?utf-8?B?WkF2ejZtZ1hQRWU0b3RYSWY4QUFIbm5UKzlNSy94VXNFM2pVaVJhYnk5dFpF?=
 =?utf-8?B?emFET2FqVG4xbzZ2ZlV2bktqdlRDQ1czdzRIZStsSVJNbGZwa253UU9Fbm1a?=
 =?utf-8?B?aUhyQ0lCbmN4RVVNdDI0ZXdDbXdKQm9ablR1NDNXc1pRTVUvUE9WaHdXZThV?=
 =?utf-8?B?STE5WDBRVkZZbWRTNWpSS05WSjhwTE5ycmVUT3RkNUVoSjA0YVVPdHIvLy8y?=
 =?utf-8?B?RncyUStmcitXUjBkaUtLa3h5N3N4dkw0YThGeGhqVGRvZTl2VFlSSWRsNWZn?=
 =?utf-8?B?TlFLcitQZkxpM0gyWHFLN05VZWw5VlhCcnMxK0kzc0xmM3dzWGFzQ1JvTmFi?=
 =?utf-8?B?TUlqK00yWUFEdElLOE5CU1lzUnVZOS9ueFUxVlV2VVNhalNxdUhpdWNCQWFS?=
 =?utf-8?B?dXo1ZS8rMk5DRE1oVk9Rd05PaGxQYThqNWsxM0lyVGxVVEU5TlRTZUJTNnFK?=
 =?utf-8?B?WmZCY3hicXN3VzQzZmZTN1M0TGl1M09VM00zSFRudWJTUnlNZFVEM0hZOHl2?=
 =?utf-8?B?NUFOVEM5NlU3UTZrZGRrV29lclIvdy9WKy96TDB4NFNxbWNYMWp0WWFFZlRL?=
 =?utf-8?B?a1VMUTRsOERTdHUxQzF1TXlqbzdXZ0kxaGNidDIrVm5ZTzhIN3k1aEZLWEJY?=
 =?utf-8?B?OW5HQVc1ZnpxZlZqMVdyTmxoOUpVaG91cyt4dzVrZ0kyVVExOExJejZYcG5a?=
 =?utf-8?B?Smt0MUZMQ3haVGFHdSt0aWtweXRzTnJJTEx1Y29pVnUxK3NLNlN0bHErME5s?=
 =?utf-8?B?U2xra3FYaWRPaDNTNXFrYTlXMnFndUZuVGhUSzhJa2xQdmpqT3g3MDNsQms0?=
 =?utf-8?B?NXMzMjkzRi9paVB0aDdVNURmWlY1TkEvMUR2dTFpRGFtejJhcEoxOUlLNjdm?=
 =?utf-8?B?QTZabXpHaGtZTm43ZkE3Ty93K3pvMXkzaUlMR0czbDhlOStYaUFrUW1aYlo2?=
 =?utf-8?B?dDNlTWhoK3duRm40dGQwWmh0VnBKak1JWUJBd2RYUlZtcU0rQVlRU1I0bFMv?=
 =?utf-8?B?cmlyV2RKL1lmcThoTVdPOCt4djdTMEVoaVFBL2lPVWppWHVESjVZajIveDZy?=
 =?utf-8?B?UmVVTkJHOFFxb0p0SHJSNk1tdDFzMUFYVndrazg3SDlSUUxoOW8vTlg2YzF1?=
 =?utf-8?B?QWZvdHFDZ3F1VjBHdlVEWnZnbEl4YVFaeWt1QXhxUjRsM1FrNmViNnZiTEVq?=
 =?utf-8?B?MDBkQXcvNkFHK1M3TUFSNEZsSis2K2trVGJWTVpqZXRFdncwZ0RrTG4rbHNU?=
 =?utf-8?B?TEZRVVN3SVlEMmZReStGTnZxWnp0TmRYYzF2MU5nMWV1UUtLdjhlOEZIeHFV?=
 =?utf-8?B?azN3UkYzNTcwUWx1YVhoai9WZURzS2JJelFrM3dLYTQxUVlSRWlLU3Q1aWdN?=
 =?utf-8?B?WkI5Qk1qbER4OE11N0tPR2YyRnhFL2RHOTR0Y1hpenVNZ2NYM0NvaVQ4KzJG?=
 =?utf-8?B?cUVKVGhSclhkSTA4R3JoeEdXQlE5dksydFh3N2VMY3N0SWVxZ3I3Wmxsb2tD?=
 =?utf-8?B?aUZQYzNRS2tyOWY2RDM0MU1OYTZYZENqL253U2c1NmFhYmxPcGJpM0JRQmNY?=
 =?utf-8?B?K2l0M0N1SzRiWHlsWTJqTHpEMzh0K0VtZzk1R0JTQWVZdFo3SE9KY3I4Wkdm?=
 =?utf-8?B?SUlCNEFIdGJjV0s2WStrV0pOQk54TW43clVsRE43QjVOcWZMVjhoQzc2UmJV?=
 =?utf-8?B?MHgrelQwSGNHbmtHWXp0NHQrcGNqU0FISE1SOEpyajY3Qkh0YXdzaFhkT3lw?=
 =?utf-8?B?VEowckIvQlhzM3hXZnhub2RhTTFLeGtJWUhwSHdtZUprcG02K0I3N3o0NCtQ?=
 =?utf-8?B?V3dxR291UmNDdDlJcnJvYUttaGV6TFdjYXM1Z1pqcGd4ZHozQ3UwaHREd0t1?=
 =?utf-8?B?bTJlYzRqZ09kdXV4NmNhWXJobnNhVUFRQlhrSkVPdkxBdUhOdjFYWnB4d3Zh?=
 =?utf-8?B?Rnl6aGRKMFdoOTkzdDRLQkVzRkZiU1lIWHJ6dXlLa2xRRkZ0b3RDSjRHRkty?=
 =?utf-8?B?cG5ES1l3aEdsUUNKTEsvWnd6UXdmaGMzWkRYdWtId2cyYzNGZDRrWkhZMS9J?=
 =?utf-8?B?Ui9wcVQwTmRuUzlMczdYU0lGNTVaQkx5YkxjU1hibmh6UU5ZN2VWQT09?=
X-Exchange-RoutingPolicyChecked: JBjn447eolby1U3k4rjRMOJ9xKEhMuZTsFUuc85KJfGmlg/f3DzMOw66LYW2wMufl0QBh8y2d+yoJ0wS7OXHLthJTy3j9633H8FGlbvJMC0VSPi9Fmoz88eJZ6ICyK8oIbMhsIHUTj4cHjRITBbGSKU+nvuuVS3s8MIZpNNb2kQ1h9m+93Arz97xQxnqC6hlEinV3TS6tSqsJXQ79tKwLNCTOyraPxbdyRESJE7Bk1Bq8Bf/kZ1uaDRtL/vI9pazrWamWj83kf7+4REpiZzLt1t2KTgzSi9EVgqkYsdcyT90CcJxdZN8FaKNKo4WB/7VZIDpqaIg8qJUTaSfHWIKmA==
X-MS-Exchange-CrossTenant-Network-Message-Id: febdc7d5-8cec-4bef-87b4-08df50fe4374
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:28:29.7644 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BjO89EAcxga9aGp8G1aa+IItACg4xOOjgQ5Ti8P9O1/Xady/yxHwEkNreZKn2wblxjj6XQlv/VZSwvSyHeXR1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF681F257FD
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 02-12-2026 17:27, Mallesh Koujalagi wrote:
> DB-ECC errors may be reported repeatedly for pages that firmware has
> already hard-offlined. These repeated reports are not actionable but
> still generate log messages and error events.
>
> Suppress reporting for such pages to reduce noise. Keep reporting when
> VRAM page offlining is disabled, as the page remains in use.
>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 30 ++++++++++++++++++++++++------
>   1 file changed, 24 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index fa23325fb691..b92295539499 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -398,6 +398,22 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
>   	return true;
>   }
>   
> +/* Check for a repeated DB-ECC error on an already hard-offlined page */
> +static bool is_recurrent_db_ecc(struct xe_device *xe, struct xe_ras_error_array *arr)
> +{
> +	struct xe_ras_memory_error *info = (void *)arr->details;
> +
> +	if (arr->counter.common.component != XE_RAS_COMP_DEVICE_MEMORY ||
> +	    info->category != XE_RAS_MEMORY_DB_ECC)
> +		return false;
> +
> +	/* Report all errors when page offlining is disabled */
> +	if (!xe_ras_get_enable_vram_page_offline(xe))
> +		return false;
> +
> +	return page_is_hard_offlined(xe, info->sw_address);
> +}
> +
>   /*
>    * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
>    * whether firmware is notified of the offline/remove action.
> @@ -880,13 +896,15 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			if (!ras_counter_is_valid(xe, &arr->counter))
>   				continue;
>   
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));
> +			if (!is_recurrent_db_ecc(xe, arr)) {
> +				xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> +					sev_to_str(severity));

All error components have their own logging. Downgrade the log to xe_dbg 
instead of another check

Thanks
Riana

>   
> -			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> -				sent |= BIT(component);
> -				ras_send_error_event(xe, severity, component);
> +				/* Send event once per component */
> +				if (!(sent & BIT(component))) {
> +					sent |= BIT(component);
> +					ras_send_error_event(xe, severity, component);
> +				}
>   			}
>   
>   			switch (component) {
