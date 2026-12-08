Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB45B606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHDHGkn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A13B10F856;
	Tue,  8 Dec 2026 09:06:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F6BE10F878;
 Tue,  8 Dec 2026 09:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796720773; x=1828256773;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=OxS9NCigCdv4ktEwVoYnvI0K/0wD7l5DNeHFBOR4F28=;
 b=lHDHGkn4F+P2y2TSDRt4udwEm/pCxM16h7t4pg2gycCyoenjUlXIxXR/
 1v60rrbMVUHofref/bv8NLH21qH/4q5Q/Rrj09iQCD8B5ZCChyjEUkYTg
 pztytrMeyszUbAasM+qGuePM4UsC7F4o4SdgpCZNrt1eunbwwtQ2nbOCa
 0L3sBANGNRph/ecTSBZPC2QXtucgLFckS1tXkWkn+zMLFjAymlRIlbXeQ
 KSRKGgIo4GPYvv3CP5yjYO1slneSQ824ywNPiwlaicZtXY1/BokOevrNU
 Y50A1jc6q+h23Vu22WGfX2L4hYL9eKtxcLM40nmyeYzMhGwPugpFjaM26 g==;
X-CSE-ConnectionGUID: Do7xjF1jSCq+otxM1sK0Mw==
X-CSE-MsgGUID: wxrXrWqcSzymHW2VPu+RpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5676452"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5676452"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:06:11 -0800
X-CSE-ConnectionGUID: ZRQwDygCS/2Ohc0GoZhmvg==
X-CSE-MsgGUID: D7Rl6oxPSdWbD/H/GnHhNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14936171"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:06:10 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:06:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:06:10 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.38) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:06:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QckuCBR7OyoRRFX1Q9hTLOeIVqum6JYPU6oPHZAL020UluRXembrfISaSqHN1jYrF2uKyoR/X9YU8owc82JEnT+Tt9cnx6cKhe1ohOAkrkbFCe/gGD/82zQLhu7mAZR/ctTKnyqWJJgLVS69ht0M/XXQ26wtiposuhtUNQbmFRV/2vxYIKegbMU1agDEOJNtVIt++2/s3/Y1HKj8wGhbaPbM2Ke0p33n+4NZY79h3XtmFN56ES9YVcLWzctTp851vtzteXo7HfWyR+GrsllMMb9+qwyFmDgWMIMRJ4mrHIJfv4X6GsWbdSY2yzNdvFpQflkCcrhdZK13NTu1UjN4oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxS9NCigCdv4ktEwVoYnvI0K/0wD7l5DNeHFBOR4F28=;
 b=p+yVGyCzjMFA6PdehUtGsg+GU9OEkhuqNch8Zo8y6orembgOSjkv4xkUTVn9B0JDaVeGHjGoc55jYrhH4dMOTsTKoBq8sRjQB+ffNDJ8mtlrus/paqp8iwNCXTRv68/f9a12oY6QveztTgUR00tcm2t3dld2ku4F/M/5Dpsb5+sBxs3rDDrwcWHG3C86Yf6V2CN+ZrJ90Yv0x81j/Cgql1helQcq8ehgYMzbZl1asyaYuEUGGBKc1fP1ZtVa59ZGY0+Ospb69v7QyUHGeU/hf2USoVFp1a0hNX2vM1rRaBi95A0L3nCl03GtYB/v5ThtpGib7MKu1ZPA46yHtqMrdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CY8PR11MB7290.namprd11.prod.outlook.com
 (2603:10b6:930:9a::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 09:06:07 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:06:07 +0000
Message-ID: <4fcd71cf-46cd-4475-8948-58ae7d12ef5e@intel.com>
Date: Tue, 8 Dec 2026 14:36:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/18] drm/i915/display: Add HAS_PIPELOCK()
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-3-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-3-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0025.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::13) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CY8PR11MB7290:EE_
X-MS-Office365-Filtering-Correlation-Id: 3084c968-da85-4eb2-a4ef-08df550a7e9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|56012099006|261021121427099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: hfcHsWZK82KEzG9jNETIjiRsC6No1rxRBwRVNusbuQHPK9wp4bpzDBMz1bo5Sal3ao4Hw8dIE+4/lQtp5n1mr01PUT7ffHi5HUR3aMAlGdOSzouzvQbbefqLcevKlEYQd3atTLZWBDV2N1utGv521DaH7h+6QE6ntvNQPnFb0ZcpvSaIkdV6p/wXi6mYTt8OSkTwvPJloCG7QUyZTenA3UMp6TLhLA6J7GmAOnKMWJqh9GVOOTN6l0p1PKF69UdTI+FpS0CrHxDan801Pz2F78Ma+d0DX31gX16uGM0FE4sjdoAaH8weJr99nPlZ8eHLbApORkJ5myDibHDwE1hlUwBWxQIx3wLsjAUzcaWoIMVU9jkb/OzkoD7fw3DSdgVKvaDkjh7f3eFVhsCaqBfDYi4hjG5JUI0RrljxYFxKHADhg0tLjKIqFnx+9AUSi7RskfRCFLmCuoYEzzlYJ+J/ueIZHiodb0TYoiX1gx2yNvyyj9i2t7kqx95M1PENXBtkDGh0sMM+cklWGYzUkuH/rttAzu8hzvqQpHyHRI8s2FzyHQL016iwAeD9QA1I81VQLrfYWpKakoo0gMDepBdJh7u3aXAsZpxkl0nrEbdg1kLo4+Z4UKdNLQ7Cgm8DKIVQH09OzPHYOuAjytAAPE5wrruwNGtHwtppOciFOPNSDbM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STVHRUF1TlNCZnRYektwbitvY0t2M3lPSEt0Q2UvVE9XOHFvaXl2aXEwck1j?=
 =?utf-8?B?NmJ3QkhvNEN6azVuUVRSVXJzWitSdEdwV2d5a3VVYTdoSk9GbHdaZ1M1czhN?=
 =?utf-8?B?aU9aTFg3Q2VIbDNibGZVRTJNNitGeTN2RER2b1Z2QUZERzVsYW9Kc1NraG9S?=
 =?utf-8?B?aHNQei9LMW5LRS84c1Z5N21DY29WRXZJU2F3K21mbzRJbWRnVkt1N2N6dHRr?=
 =?utf-8?B?MFVUL3UvVXNwQ3dLZ09tODhUZERPdC9MU3p1amc2SzdwWUJ5N3dZWFJWQ1NQ?=
 =?utf-8?B?RE5aaEk5K1NTNW5OU0tVMjl6MjErVm5vck9VMXM5YStBK0d2Ulg0NHJXY3kx?=
 =?utf-8?B?K2FMSnBtU0c1L0xiNHlib3BiaHdjSUQ3RzArMXVMV1g3T2ltTWZzUiszWVZy?=
 =?utf-8?B?YjFnRUhHM3RBNjd4a0FvWG8vVlBScFJVcGNvSmlsMVNuWlpTSDBGUmhBdU9O?=
 =?utf-8?B?ZjJJYkxxV0tEbjFXaXJsSUVCRFlDOEcyeWRnMVhKUlFscmgzWno0TEFUTXRs?=
 =?utf-8?B?OGkyRlVvWFlWU09yK3dxRGlLTkZ2SmRKYmgyYzN5S3I1TVRCbVFOelRBVlVm?=
 =?utf-8?B?THhVYXVrcTB2TDdtQmc0WjRqSWpVN0RUWXFBempBbnNiaWxZbDJqRG9hTUMv?=
 =?utf-8?B?OWxiOTU0WWwzOUtjWFhNbForTnNBYnl3eXVtbjBKQ3U0QlBjOW9ucEtwdVpX?=
 =?utf-8?B?Y3JWdW5MbXQ5SUZHMkg4WjdVL0xYM0JMOTdlU2hCYndmV3llYVMyWkxJOWY2?=
 =?utf-8?B?Q1ZXdkY5QXFPc2VwdTZ5WTJidWsxRjlCVFN6cGtFV3RKTkNHU25tbE1qK2ls?=
 =?utf-8?B?UllyYk1EcWYwa3NiTDJSTnNESmJLdDZ1OW5KOG44N2FpYkVsVUt0cDg0Zm94?=
 =?utf-8?B?UExsRzJ3Z1dNaDdzVzVFd0pkNlhnVzc2Rkw4M2hhU1VVdW5rQzEzRzRiOFp5?=
 =?utf-8?B?RzBycHZyYmdQTmZjRU9KSlh4dUR0Zy83SUF2MkpmcndPektUTmx1L3llZEN1?=
 =?utf-8?B?ZW94aFFvZGNKSUJKUmdDMFMwbHNWa1VtSUppcDI4a0l5SEFRbUNQZ2ZSSy9U?=
 =?utf-8?B?Wm8wSW5oaW9ldkpNMHd5MlhrUVJGWkdJd20yaHlJK0tKNGtlMHFtckYyTVlp?=
 =?utf-8?B?MFZZMWd5dm5Va3UxMXpkMUREVXNiR0tkQ1hrZXAyd3FhK1gveEg0RXA4MzNL?=
 =?utf-8?B?U0FzOFVrcDlZYjJlOS9FckI3Q1NGSUt6aFl1bGw5clRUdVRwaklvS3VlMFlU?=
 =?utf-8?B?L2tZUi8yWU9HUzNEazNTcXRMY0xFRmVWYmZjUGh5cHpvdmtDWTUyUDh5S0dB?=
 =?utf-8?B?TTNyUzFOMzNJdlg3Mm84ZldVYnN2VlU4OXBlbE52WU9ZMEJONm95bUdJOHg3?=
 =?utf-8?B?eUExNHdqejJKMUZIb2Zwc0FGOTNMT3BYMjc4VFpCVExnamtwdE5SM1ozaHcx?=
 =?utf-8?B?cTZvc3ZPaVYwNE8zNVUrMG5EUzVZQjFFeVFFaW83TityYlVGNDQ2c2NhZ3Y2?=
 =?utf-8?B?TldUSFF0emZZUHBRWk1Ia2ROcVBDcUFnaDlieDQ4V0k2MUh1Q2cvZkZHZ25S?=
 =?utf-8?B?NVhVVzBLaFlTM3FGWDIzeXluMVU1MmZja3ZYU1NnY2JlbU93aTkzREVUNXIy?=
 =?utf-8?B?S2k4aWZVNHJxUTNIaitjNytaTTQrOFNVUTBGTGsxVnhyZVU4MWowOEFpamgy?=
 =?utf-8?B?T01EUmk1UDc0UlB3UHhxZmRzUVNQcFhDdTRUTWQxN2ZtVURoeTFtQkNXTzAz?=
 =?utf-8?B?eFk4QjA0NkJ1c2tLc0ozb1ZUcGxxUDMvekUxbEFmWlZJODR4MWdBbXdZUm9L?=
 =?utf-8?B?WEFZUTFYazNmeVBlWkxyOTE4QXRIbmJ2WEJ4VFY1dlMzQitiOEJaaGF0dEZR?=
 =?utf-8?B?cXNmZHJCS2JnUHB1ckpaalFMbDVuNTVDUkphMnUwZXRTcWNyMnFuTm91bjA0?=
 =?utf-8?B?QU5YUmhZQ0JGZ3RxOUtQdGx4Zk5YU1hzMS9iVDg5TFJhbnJjN0FURnRQMmRo?=
 =?utf-8?B?UERUVk5uT1hXYzEyQndJTGZzWEwwRS8rZ3ZqV3NZQWwzMkl1enZ5L1c2NG12?=
 =?utf-8?B?NmFCeGpscnR5SFVoQ1YyTGNjSWVJUTBZU3hSUHhkdGRmZFJNSUkzdVRDNzgz?=
 =?utf-8?B?U0kvNE9GNG00Y1FFRWtRa2RVMUtjS1M2SGo0WkpaVmRndVlMeG9iMzhEa04y?=
 =?utf-8?B?a0VxS0QvRWVaK1I5NWxBdm9GaVZIWUlkUWoxU1JSd3JwbTc1TE90V0p2MkUw?=
 =?utf-8?B?NVdpL2tPbS9DamxleFpJREZWc2xHN0VhcWwrZTNUVGw1S2dld04veHZjSFNV?=
 =?utf-8?B?YzhkdHBoYmpucmptcFFZN2E2d0k4MFlvaHhzMmFnVlJhT3JxYnp5UUdiQWVI?=
 =?utf-8?Q?zpYlKm3nCgUlK4CA=3D?=
X-Exchange-RoutingPolicyChecked: TTWLWefbdbDT4LbsiLW/W5PMt5l2Ss4AmmStqF3NkXW6n3XlQo8/k5oJjivLnKt+ypS4cbjvSBH8n+wA/IdZ+VZylzeqTaMcfB8XprgniuUgBenVmEbyDKjctdN+L8XFrk1pLQMDVUAkBBp3RHAo5gU4Vz7thO9XvT4Wq4VeVHu9Pfe2MHNgz2OsTIXmdcgt6QJlCRH3LgXoXXTuu6rxzOaMA0yuIPaT/5sAyrwCwUBnivqaltgt+pddiunERisPCoLdyknQCKZlyST+r8BvLmoVo6PIYGGOeuY8iNMyYsrySz+9VSUe1jsxYc8IL9xxk+YzKhRAB5AqSu+hbMJOQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3084c968-da85-4eb2-a4ef-08df550a7e9d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:06:07.5210 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZRwI/5t//CCvIovxUzDDf5EqAn/2LuaJ5az/K4JtGRSW9Dj3d3JuUZ2frVy3+n3xCOSaCPPZV8lkVSIMGUsXJxOYaE05AUTFOwAwFksQRC4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7290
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Starting with NVL, port sync is gone and transcoders are synchronized
> with pipelock instead. Add a macro to check for it.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_display_device.h | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
> index 4f82520ef960..c6a5409e2db0 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_device.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_device.h
> @@ -193,6 +193,7 @@ struct intel_display_platforms {
>   #define HAS_OVERLAY(__display)		(DISPLAY_INFO(__display)->has_overlay)
>   #define HAS_PEAK_BW_THRESHOLD(__display)	(DISPLAY_VER(__display) >= 30)
>   #define HAS_PIPEDMC(__display)		(DISPLAY_VER(__display) >= 12)
> +#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
>   #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
>   #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
>   #define HAS_PSR(__display)		(DISPLAY_INFO(__display)->has_psr)
