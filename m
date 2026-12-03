Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C980606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4bkRGuc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1173310E3EF;
	Thu,  3 Dec 2026 07:44:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E64410E3EF
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796283855; x=1827819855;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=dNlcrJOQguXWBA/nH9Fi/BAHfMgMjkU9spWiAPDQR+0=;
 b=j4bkRGucee4+8/50bW2wO67NAfgaKmUn8Akc7N6CLTI9sPmHshHsSueS
 QklchT55ZQ5eYhHzzXiruAItN+75u/c5ss2yjFqSrA7OTdIU9FCgNqiMM
 s8QZFu+SXndCgyhIgcQ5G6Yr+5f268NwErTGTqEa9OwYU/S3h+Vt5AstI
 gBSQmdyhXP7GIw3NCJ2xIMnTlV8pjKy8UBovTKbGHIpxjH6Rt73q3Rwzj
 zTXTL092QfBCrVeLJDm2QQZVb/1UuArwRfW4AkmnT7yBgmZaUizGYQLuQ
 RaWpuoAYTMNFhpvFPAIh2dNxcgVR/Ed+7pYgpri3k2DhfmwreRpYqLf6N Q==;
X-CSE-ConnectionGUID: otFZZ+PdT36ZWq6jSdPE9w==
X-CSE-MsgGUID: UTmiYMfKQ6G4n3jP49kDcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5148638"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5148638"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:44:14 -0800
X-CSE-ConnectionGUID: KE9yAX17SSWFQ8WR+9CFpw==
X-CSE-MsgGUID: Ki7W8s94SICX9EDMbz/Jqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14065970"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:44:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:44:13 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:44:13 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.25) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:44:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JbMxaJv281RVaqskBQReMScw4KhDEsJ5x93R6NrBiJ/1FkndQxO+sw0nIJP0jpQ4IVdSfl5MowpfuFFyUCFgvLnlwj9Pc3slFG+zgWI4COjf9D6QDafgcp3yBxC4XLIlEHuDvUN3+19ftdmCD2mXuYDusFsp1rfgzBm5PbKo3sMO94zoHhLEY0mNyVz88N7lGZtxk5mU3AiTqHT3Bhmc6leNhbowjH8YDQaHgn9CJKGlXQcBnMc6aFcp6dBZcy0KjwlOw1GN/nWyijWjgYabcRSUNAdn62N3sDWI0SmGZzb+B1KrlWxl5cjSvXcSwCJRvq9p4cBqPlHBWTyraCe8UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dNlcrJOQguXWBA/nH9Fi/BAHfMgMjkU9spWiAPDQR+0=;
 b=DSJI0KhMUdSDBHZiyz5QhswoH5kqUyncWsG55TR/P96vMsKqbK1QU9xrKE4ihwHKC4UA3SCn+I7dGRIwJ0FkHYMlJa8zK0KhSjd/cTMcJ3A7trbN/PjTs1msL6ZNDBH9dXhcFjKNqkNivPy4arWQwHZsGG5uioSh22VnFMUOqcSI/Ttq+Lf9rNLouLPFaiPct3dTEh9NuJMoMScc1uJ6exUXnjxtGbGdkiWdlnpBfAfOdmkKKpxz5Jb96Fm8nqx8j3DJ9JOmdjUomI1PpspxdsubQRNrR120sDeRomNSzKaj7MuBb2CVtG5naY+GfB+3YCSC/dxbyo7QxEM3ZFY7vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SA2PR11MB5178.namprd11.prod.outlook.com (2603:10b6:806:fa::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Thu, 3 Dec 2026 07:44:10 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 07:44:10 +0000
Message-ID: <820a4151-e6cf-4445-8c17-451358ee88db@intel.com>
Date: Thu, 3 Dec 2026 13:14:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/4] drm/xe/ras: Downgrade repeated page removal
 message to debug
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
 <d1aaa557-2b1e-4f84-b03a-63e905cdd948@intel.com>
 <b56a2a4d-030f-4bbc-bded-fa9e834609f2@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <b56a2a4d-030f-4bbc-bded-fa9e834609f2@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0031.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::16) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SA2PR11MB5178:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b568a8d-874b-4d34-aa76-08df5111379b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: o4Rq51LeNupretfK8yFVUGuewAudIWqKEE0YGl/kEYTz4oJ+5UY8bHoWyLDayoM86ZzgdnWWY2Rxxb1ESSIETPFftQr/TSKCVnLVL/4bKoqOd2J9i7oEoZDKtZRVBUJ7QtFnyY7RuTeUELuhirLlgEnH/Z6q30oh/gUV1oNbz18PVhppLfdmnKPE+cmnZ8uYy4gpbVhS0DY0xyfCeXIfO9Cr6XlR12fKZfjjKm42Vu48PrRy6muDm8ATwh5bXcO71FmO8rasouSO9eMEKmOGM2HvRztEWMQSh9dBhtVo2oXccxd85C3xDt3WeWXd9UL2aIZuPaKj62U+TKzoJaPWiRlqx7MaP/kxPU+6EhuRWFtBU7w/spQIJnM9ekpitSr5eRZeQDAfgV0AvzDUwTMdA82A9jjzSF5jguXqD1gNVwFH3os2hl3mzng+fmWb5E3vjD7gQLvnE6W60jiegNvP+xyRQjZVNZ8o/TKSruVUUYRZ0h1k/Q1iEY9/TEOSumpSAwte4+2AO82aNwmbN/0CFB7cIb5sv8D1jKgjzaVhKB4Qf0QighkPxO9PecqhR1ukkcNWNwTWnnsI2h/kuUPB2O4QuxTAOIxmRg6kEEvdyt6xGinWXu51G7/msyVZkPVrXmrI3jHTrJPQBdGT6uueWOU0ieYa17hJPc7Thtc5bFk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFJPaFN1cDhuTEFLcU8yQmdjcEtEWnJsTEZTd0dlbkJXdFJxL3dLT09DN3ht?=
 =?utf-8?B?MGk1MndkSTA4dzF3dE15NGcyVHdHMjQ4b1pkNCsxS1A3c1JOVkxtYmwyMmdI?=
 =?utf-8?B?VzJIQ2RvOWRyckV0ekV1Q1VNd09XV2VaNTFLTDVsSWJGNmcrZDNXNC84S091?=
 =?utf-8?B?RXVyS2NJYy9BU01Sd3NmM0pmdWJvSEROM0QwWGhIcS9XcnhZQWtVUGppSzJl?=
 =?utf-8?B?TlVwR0NLZTk3UVB3SEFxd1F2L3NZcjVXeWJXb1NYYUFEeUNKTmVrWjZ6a0ho?=
 =?utf-8?B?TUZrbmFiWXBkOFdmYmZscXNJbUZzNmRFMjFkK25mc2VCb1dRN1lHYlg4ZTYx?=
 =?utf-8?B?d3BEL0RxUG5jWG5Vd2NlcktwY093Q2FWdng0WEFWdHR0bXkzQ1Vma1U5Z2J5?=
 =?utf-8?B?SzViaFR6L3lqeDJoYnBtL2lGNjNCL0RlSWN6RW5pZ2F6c1ptMldGeTE5ZytT?=
 =?utf-8?B?RkVWb3ovME15OXRlLzBSdTFyZU11SVo5Z2kyZHN5NHFPRlVnT2xlSGxld2Fr?=
 =?utf-8?B?RzRDM1pXQm4yeEYrWHFTNWZoZElndmx5ZllZaGc4TEZhRzNYUVNsME5kWGtq?=
 =?utf-8?B?SnkvMXRnOUY2MDJCZzJVSFNEQnE1eFlMbi95NVZiNmVhUnRCcWJsREhOMHBn?=
 =?utf-8?B?ZDVCb014NGlzb3JlLzRKZnBhUkNkUi9aeFk0M0I4MGFIR1NvaUx4NkI1aUpG?=
 =?utf-8?B?bCs2U1ZTTzZ1WTJSbmVsdEt4c3hYTHdMTVBqWjFQUElHbVZrMXdnVjNJZVJG?=
 =?utf-8?B?M1ZkbHBWZk5HdVZiZ21aUmlyWml2RDN6RDNlNlk0YkprWEVjQjRzbGl3c3B1?=
 =?utf-8?B?djJOeWJ0Y3BMckZjYmNiQmlxckFKOUJpdWR0Q0h5OGNuMVRPM3pkaXNZNTFY?=
 =?utf-8?B?TklNWWFSb2VJd21aUWRVUlROTGViOHY3WkZNanE2STNSUDZCL2Q3c01QVm9j?=
 =?utf-8?B?dHNEREZxTUNmRTBCNU8yWGU0b0xzdUFXUXBEYm1KTU5GMy95b0p6bEQ0NTM2?=
 =?utf-8?B?Vm5iN2k0bS94Q0hTcFljYzlJYjZlRVV3VWxUYzc1SXlpaTRlRjNZSm4yZEds?=
 =?utf-8?B?bHRaRi8zTEl3T2ZnK1dDQS9EVWlTYVB6YmtGVW9tNzQwY1YxWG82UldVMllQ?=
 =?utf-8?B?NjRYK0hMVTBIM1FuWGwzdGRCc0I1MHBTTWt5L3grOGFDa3B3MHNDK0RaczFz?=
 =?utf-8?B?dnpjbE1vMzdnaFFmOEhGZHZ2dWMzMGZobHBGMVVqeVBvdzl0TVpvNFYzT21l?=
 =?utf-8?B?dHVBdTFPbWNZRVdGa0ZhZS9zemRWY2UwUUhQbG1wUkhjQWc5dUxqS2QxTTJD?=
 =?utf-8?B?NVpsS3AzaXUrNnZpSzEyelRuS3c2SUZjV05scHNlb0l5V0xnU1FBT0V4M2I2?=
 =?utf-8?B?WTlHdjNKUDJkVEc0TFBnTUR4Tm5aWHRzdDZta2ovekJPNzB3SUFCblpzbkRH?=
 =?utf-8?B?UkRCT2ZlRTU1SlgxRHBIMWh4OTRTamZITUhjNjh5eTRJN0NtNHVKZWhpb1hk?=
 =?utf-8?B?UFJNSm5BQnNHVWRQeEhvTTdTckJjYVBRY2FWaDNCSXY5U0xVWHFlL0tUTjNX?=
 =?utf-8?B?WHFrb0tNY29DQzBxajBMK0c5UDFBWkx3TlJ4ZTdVaklPb29qaXZRaDZiVTVH?=
 =?utf-8?B?U0J0ZWNTZ3cwaTRBQm1PR1ppSE5xYk0zNjJ6eTd3dVFpZ3M1TVJFQzY1MnNT?=
 =?utf-8?B?RnRXU29tN0lZTmhtV1N3N0JwZDFWL0Vmbmk5Z0lXbkJRbWlESzltUTlPSkwr?=
 =?utf-8?B?VDlucDFwVzNpa1EvdWE4R1hsTUF3czRKQWYvNUVRcFEzc3J4RDB2dnVkOVEw?=
 =?utf-8?B?QXRyZHRsallNZ3U2RytySDRMZU95ZXl2Y1ZoWkw2WUlOK284MTRudlZnWjhu?=
 =?utf-8?B?dk1WT0wyZ1lFZHNTdnliY0xzclFPdDFmS0xDMksyRytyM2pBUG1rRWgxYXdJ?=
 =?utf-8?B?dmg4NnZVMlMvS0pmaUpHSUFIbmhDbnFDd2ZwVXNGMCtYOVNvcTdsaXl5SjVh?=
 =?utf-8?B?MGlCS0hRcDBYSGFlYk1TYkNNZ21sRkhaL2lEKzFkaVpUQ0NwS3QzUmVlblI2?=
 =?utf-8?B?cUpray9tZzhzZ0tNNmRXM2x2cWx2My8veFgzYm1qODB2NWIrQ08xV0hXQlFo?=
 =?utf-8?B?K0FHRGIvUUluck1MSkhONUFaZVlJWVRWNDV4NDhpYUpueFRzVVBRM0xrWDRE?=
 =?utf-8?B?MWx1alBrdklyZ29KbE9RWDlBSHZyOW9pcmVkd0xIZmJlTGt4NkdaM3JJNEJS?=
 =?utf-8?B?QTJMQzdQdGEzYTdRckFBbVZnWGdQOU9HQXgyRHVIcHlZZFZJcGFTSmx4UDdi?=
 =?utf-8?B?NFZ1ME14L1Rwd0NqZFk2bHdDUXlBNnAxSG9BQ1p5K0NWM1dCeUZtZz09?=
X-Exchange-RoutingPolicyChecked: P4BSNoJVOQjCtoXwGx7zQF8DhYhDXCjeOtVtWseMVec2EGMS+QKck1Ga9L5Tyqx6Ne/ynnAERN/kyPQaZ9w/0OXHi2waDFCOc4uPZOzNrGdj8/vKBycR0i9qR2YCsKR1hpx1qMqmlz/uS6TgHG6iWATMDsb09ckoSzxm1dhmCuqRy4yjAaQL5prBBHnMpeh0etYRcyvcQUCD9ISiru5GJ4AEeMFZ2a7HIqvacpwI9BGa0eOyBLZxautGv8N33amoKp4KtOswz1/VvC7pIOV+Odx5QrI9wvMBes+r+9O0ig/ZrEMwV1UsZAw8TZbLWD02dcDn75g3NoFIG86Cqo+xbA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b568a8d-874b-4d34-aa76-08df5111379b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:44:10.3827 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wdKdCJS6UDEgRebcaVWY+ZpJXTx1OrIJU5rD52TQuwCRdNwyDVTvILpliYHKjSQlbQy7TELtMZJ+xNte74OWuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5178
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


On 03-12-2026 12:23, Mallesh, Koujalagi wrote:
>
> On 03-12-2026 10:57 am, Tauro, Riana wrote:
>>
>> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>>> Repeated errors on pages already hard-offlined by firmware only trigger
>>> removal from the offline queue. Log these events at debug level to
>>> avoid unnecessary dmesg noise.
>>>
>>> Keep info-level logging for other page removals.
>>>
>>> Cc: Raag Jadav <raag.jadav@intel.com>
>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>> ---
>>>   drivers/gpu/drm/xe/xe_ras.c | 3 +++
>>>   1 file changed, 3 insertions(+)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>> index 6bce682c32d0..fa23325fb691 100644
>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>> @@ -307,6 +307,9 @@ static int send_page_offline_cmd(struct 
>>> xe_device *xe, u64 page_address,
>>>           if (ret)
>>>               xe_err(xe, "[RAS]: Failed to store offlined page 
>>> 0x%llx: %d\n",
>>>                      page_address, ret);
>>> +    } else if (page_is_hard_offlined(xe, page_address)) {
>>> +        xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, 
>>> removed from queue\n",
>>> +               page_address);
>>
>> What is the issue with info log?  Without any logs, it will be tough 
>> to debug any issues here
>
> The message is not removed, only changed from info to debug level, so 
> it is still available when we debug.

debug logs are not always enabled in user systems. This is anyway not 
treated as error log, only info.
If there is an error in handling this error , how would we know which 
action was given to firmware

Riana

>
> The reason to reduce noise in dmesg, since Firmware can repeatedly 
> report an already hard-offlined page.
>
> and each repeat emit another info message to dmesg which is not 
> required (not carry any additional info, unnecessary noise).
>
>
> Thanks,
>
> -/Mallesh
>
>>
>> Riana
>>
>>>       } else {
>>>           xe_info(xe, "[RAS]: Page address 0x%llx removed from 
>>> queue\n", page_address);
>>>       }
