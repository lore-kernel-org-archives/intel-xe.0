Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763A3606A32E
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 09:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fiSvmrmC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32C9010E2B4;
	Mon, 30 Nov 2026 09:14:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A29DC10E2B4
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 09:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030091; x=1827566091;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=sGSuqu/9uI2huDET4d4rKuRgTH3BuLUtPar+RVArS0c=;
 b=fiSvmrmCWhm01boDBUP7qzGyiznaH/WuRf7DfWpmamme8x6iGSaUR2SH
 OJpOYN/Z+LL9im/ULyh2Kad//Wad31sUeWHHRN+j2BrWdmAVQRDPtfnqp
 zGUMoyPz4/0Nd3FSCK+ad/So9fJmJ4YB+/JnRaNjM7Y78+H5n/nXD0HrN
 zl+MZcDzetwv4IXQ3f7mGPBC32UwM8Rzjfh8FadQ7ZDR/S+wfFqXvJ1u2
 1CAnhzmNjYinoLHEI8l9OB2IBecxt/PubTLj9s5PvmimVrT98hZP3PJlT
 kQTZ5GhZdcwHWNyCyCld54cfejV8PaAR4PTOjknDOruh2N+JCaRLXzwyj g==;
X-CSE-ConnectionGUID: piT0Rt+CQ1ahIB0/BCe72g==
X-CSE-MsgGUID: tKSuSD2HQ/i4Qlz3I9Hpdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4901913"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4901913"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:14:51 -0800
X-CSE-ConnectionGUID: 40s0ks43Qhqqq8GP5Ez8sg==
X-CSE-MsgGUID: Wo53iHASRga38rQlL9y7OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12919015"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:14:51 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:14:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:14:49 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:14:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kz8EF93wwAXhfriQIZf+FgsXWbKS+smUeG4opnd+XmUV8MA/ZIrwHf1ziwaFouO7XIwKsG5xYiHe/ZnM4udGfR8EhvIHd8mIps54Zi8mEmu8Df9qh7D5//BRNmO+5AW92i07pUdmkpAYCDpUwQJ19iizv0uDm2ImHKyN9MMz3PX6BfsZNagGpIMCqQ2xKazx0IzMEWgsfpaV9o2oZkEKJRYjuNPMgNrrtshLC9ON8jdsC2tMebWt/faDaKu0lnD2mBQeLl4uETVoojaJXv5xuVIoPJzWWE6dVYimb7SvuJj5cg18un+bYXhpYJzVsTaaOW5t1QOnL0ipf+7iOodrhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGSuqu/9uI2huDET4d4rKuRgTH3BuLUtPar+RVArS0c=;
 b=cOYyvnvKtR72Ea3UNXMUuuNCLe619mjkk1w22KBtA0wUQMXx3Od39taocSXom82dJJYf7SMOoevzP+8hJhTRWxS9UE8PYJObIGce+7MM+Ez+rDI2nbDA4b99wkf6GyAMqapyifqQWEaM9aEIMd1dD0S2Tm3RTErPza2VKb4fXKC+jF+wyv2/mvgMlw4aAxI+vtbVVO1C0t8b3Q1+nmYZh+dIPJEhkvB9P5iGYnW/D90cPyt85j09MhTAtDubDa0VrAlOZP2kfOkJebsvic3kKpBGRTsm0jVnxpdSxA3OinmdUYmCy444Ak4o1gDIQsYii53Rdwd1dA/MiYsewIz9cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by SJ5PPF8AFAE74CF.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::841) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:14:46 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:14:45 +0000
Message-ID: <158dae12-29ea-4b74-be54-48bbe4d35aff@intel.com>
Date: Mon, 30 Nov 2026 14:44:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3 1/3] drm/xe/vram: add decay-based reinstatement of
 soft-offlined VRAM pages
To: Tejas Upadhyay <tejas.upadhyay@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <himal.prasad.ghimiray@intel.com>, <matthew.brost@intel.com>
References: <20261126104552.3890797-5-tejas.upadhyay@intel.com>
 <20261126104552.3890797-6-tejas.upadhyay@intel.com>
Content-Language: en-US
From: "Yadav, Arvind" <arvind.yadav@intel.com>
In-Reply-To: <20261126104552.3890797-6-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0036.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17a::7) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|SJ5PPF8AFAE74CF:EE_
X-MS-Office365-Filtering-Correlation-Id: ca51b5bd-3a47-481c-0912-08df4ec2603d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: CV6YdtqIYrQaIkvsL2NJNskLvbV2PIekwPXB6EQPh+k3ayA5II97dZE5D5RIkG6JmR0VyiJTiSHfX9xyIx51Qen+y/cts9K33W2MK0HJjUwUvNOvqFmhQOCNG7rsuXMJA2Eh1BrLveS/h6beiqDEQrDiAoMvrzyc9eDQ+uh0QE3dzNwc3luxSK8nBztZE6rhB8y1CNJO8M0qUlwK4el4H7zfZ9x7AawMiE8IfeZA3fY8gJvbtmIUWOzQavUJEA0R0IQjYCrpfHjTE2osGwOorZt8hwIeA3b7Nus6fm2gNqqYv66nRNm0JsfzRGuny8aP0I1JCq+aRnzBKiar1TuFk0tSSBiZtjtkTpZLAH31lTfiayJDdyGmhh9GhSd3EVbtsUrWsuqWcDT+C7vRlF19qi9u9wluWtkaa3iNnLREEfaCQVZPo56vIgMuyPdhgrt0pNHSoqlvufs46pMx74BnC1zaFZxO2JHEZ7Jk+QfMK09IRJPI8JFTXX1o8MtNsiFwc+TRhvfpA0vVHQkNeCsHukhqJj/t7C6sFBaMaURz98sVRc7aIXq2uTG6YFHs95RQGu8ZasyCw3D5GsIFBd0Qg79rbuOlEJw+ogq+qLyCo3U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR11MB5709.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEo1Q2plWkxIN2toMUQyY3ZyeCtrbERuaWJZVTF0WWVJUG10ODFXTmNubkFn?=
 =?utf-8?B?Qks3dUNvRmY2UjZhd1l4clBBZFVFNXRyQjV1U1hLcnV3SWlpQlNtZGFvWGlB?=
 =?utf-8?B?dU5kUWJ2WlVvN1lGYlNUaTMxaEtrekxMYytzcjdaemdzRzBRRkhhK0xra1lB?=
 =?utf-8?B?cHRMaklBU0RiYkEyUzRUVXVEWHI3Y3Q5elZIRzBOcnZ4cjFuRGZuOUlLU3g1?=
 =?utf-8?B?TmZvRWtVbXUwdndqRE1QYmhiS3ZxcjQ2SUNUZGJHdHZCYmd5TncxS2M2TmUy?=
 =?utf-8?B?K2hMMmI1RVQ5VHBxVFluc3U1N3pWckFaWDlPSnU5ZVY3S09GS2w4UFFMbm1i?=
 =?utf-8?B?M2tteUVOT2xxVXRMZFFqdHR5MnRSYXRjTmVwc0RJN1doeFZTT0x4dTBKUno5?=
 =?utf-8?B?VEVoTzhXYzBFRm1MTVpPQ3JxWWw4amZIcEhGbk5DOUNaZWh1a2Z3QWVQL0lG?=
 =?utf-8?B?T2hsQ2R2U1h1Z3IvSFlXMmwxc1NwTmlzRHdVc0RYdkpTOU1DOWJ3NHFld05C?=
 =?utf-8?B?UzZvZ3ZGdkptUU1MSGF4bXMwOGR2aXRTQk43UG9lUTRBVTUxM2Z0NWJDTXJ0?=
 =?utf-8?B?Qk1LNWtwS2lFbThoaFBpdUozVXdMN004Qk4rQklkZ2RodE9DanJWaklKdVl1?=
 =?utf-8?B?eU4wT0xnMmpXc1dkd1AzR2h1RmdqME8wM3N0VG15QlJSVTFvTWNMSHdoeXlN?=
 =?utf-8?B?ZW51RW1wWDVjS1c1NnVuN1FhbEJ4Q2luVFpmSlk3NUpFYXhwRWVOcnBXME9z?=
 =?utf-8?B?bU9aZk1pc0w2L1M4a0FYdnNld0tBd3F3ZThDZStzKzd5U3hKWjA0SlhXamVa?=
 =?utf-8?B?QlNhTEhySG9sZStvRzlRTzUrdmtTSUdiakU0VHJPWVg3cFlUMS9qU2VsUjNR?=
 =?utf-8?B?clNZWHM3NUcybnZ4ODZ1a1FpeVRtOUh6RUhoUUpYUENsUTI2QjJ6UWFwNE4z?=
 =?utf-8?B?WEJxMVAyWW5BQnhiTEJ4bHJLYTMxMzRqdHd6K2hxRDRLdm93SmYwaUp6cHlj?=
 =?utf-8?B?eElLQXVtZTgwZWJDZ3FoWWcxSUdwd0hwb3Uzb2NBSkx1ZnlMZ1ltOEpkZVdG?=
 =?utf-8?B?c1ZhWGgyMVdtZEZxWGYrWXlzVnFtMnhZNmpINTc3Ym1vck0yNzFURkRhWmhw?=
 =?utf-8?B?WFBzREF4b09CekZxUUJlUEUrak0yNGtzSEd3cEVtUWk4K1dDWnZYOFFJNkxa?=
 =?utf-8?B?Q0kzNlI4STc5MXpFQjFMVE5XaEg5RXFDczV5VFpWS3JiOG8vQ3Azdkh6ZGpZ?=
 =?utf-8?B?SVhVWUZ2cHBwK1lRQnhvdUUxQlVWYWIyZHhMSFNzUm9rYzFJMmczNzY4djJN?=
 =?utf-8?B?WmZzOGd6MElPMFhqNW1ZdnRTUVNBVHhTYk53OWczR0kvZjlUTGxvQ2ttNDJh?=
 =?utf-8?B?U3JkUU4xVS9NQnRIM1VYSVMwRkNLSmJqZFI2a1BaVXZkVXE4c0dXK0pPWnN3?=
 =?utf-8?B?L0Zudm9VRmhiMWV3ZFpVR3R0bGxvVkY3QXowdGJ2bzFzUENuek5GQW1qWGZy?=
 =?utf-8?B?djJydEJ4RkFuTkNvQWp0R0xpR2dhL2duUDlZZ0ZWMkZTYjZqZTFoRmF6am1h?=
 =?utf-8?B?UHc3Mi8zVEN0QVJkdFRZTlV0NlpPTSt5K3FZcGNMdnl1cFYwTU9vYUkvSTVl?=
 =?utf-8?B?a2dkWGZLbmZyUE5qWkhYMmM1VnkxR1VmNXJ6Y1JhcWZuOEUwMHFuYUZ1Z1gw?=
 =?utf-8?B?Q2J0R3BCd1E2dlZGcEJjRnBraW1UY2RSc2J3aXRRYmN6dFNnckVuaVFkaFpE?=
 =?utf-8?B?aEhHU3VTd2l3UGxQSUtsSkg0U3N6Y0g3QkZsM0J5VUQ3dVF6b0FsZmJiOW53?=
 =?utf-8?B?WWRwQXRvZE0zRFdUclZhM0ZaLzc1R3FSN3g1MXk3R0F1dm9QWXVob3FSUEQr?=
 =?utf-8?B?L3hReWYwTXVXYk5aeDc0a2tTeWd1dm4vVllqWmJ2N1Ayd24yOTdsK0Q0V1lQ?=
 =?utf-8?B?a2Z5UVFyUGZmTXg4QmtNRWJHaSt3c2ZBdmJGZ1N1RE00cEVyZmFPSXdKanFt?=
 =?utf-8?B?UGtWL3luVmZQSVNWZGE5MEpURVVmTmRYSDg3ZzZGbzMrdkNtcDhvYjV2cEQ2?=
 =?utf-8?B?emZ6OFlzc3ZHWi9sSkN6NW5RKytMTTNZcHdNTjE1ekNOQ0xXdlgxRFFHRnVT?=
 =?utf-8?B?a0JNYUdnY0hzNEExU2piakY2VTZPVGFNUS9aL0o2NHBKWTg1ZkZ4ZjFROEJi?=
 =?utf-8?B?Vmo4ZlRhU1E1L3RaQWJidEZKWkFCV2t3SWNkNG1JN3pVMXRlS2tublFvMVU4?=
 =?utf-8?B?cEFkZFhtT1NNeU51TGN0anh1VTdmL3JTQWZ3SjlhcjJ3bmVBcXE0OWs3Zi9r?=
 =?utf-8?B?YXJXWk9oQS80ZXB0OTZ2TmVlY29ObVV4NXNPT3VGRU1qb2FMMUc2Zz09?=
X-Exchange-RoutingPolicyChecked: JRowUIxl6qeUQbvV4Kra9qjFN9a8BapgecP4y6A9uWOVWSsfpIah1DX3qxhLn5yk6H7InmiTgFfv5vHmu/Pz9blndoJqD9p1Fvc+3xZhBMFCOxOE0dFtC7BO0+jenM+7uJatayWWghOelCj1LfXmJMblBX1JhN+j1RWGYlwYukUnCnVApMsq9goG1da8qvXiNt/7Ov/OQRWDiGHydlby1OMdx5vRE15RnasRJHHt4PBE2npif2DlNWBDZE6XYa2Jftf4ZROg/vBKh7TjYDhUYfOFxUd7H8VaEol0Y633wQAicaUTbpan7AVc5AMduqfn9FW+miu4v7vTFuXydE8fEA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ca51b5bd-3a47-481c-0912-08df4ec2603d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:14:45.9061 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o14eqQBWlEfoE5RY19uCZ2f1F+kXlDPDBLWEaqzOa8ZvwncmHsdM18JA8lUyv0xq0EGlCIrPvMyDgTmX8jQp3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8AFAE74CF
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


On 26-11-2026 16:15, Tejas Upadhyay wrote:
> The existing bad-page flow soft-offlines a VRAM page on the first HW
> report and promotes it to a permanent (hard) retirement on the second
> report at the same address. Once soft-offlined a page stays offline
> forever, which over-punishes transient DBE errors: a single hit caused
> by a one-off environmental disturbance keeps the page reserved until
> the next reboot / probe.
>
> This change adds a per VRAM-manager decay timer so that a SOFT-offlined
> page is automatically reinstated after the configured decay window
> (default 24 hours) of no further reports at that address. HARD-offlined
> pages continue to be permanent.
>
> Also adds the xe_page_offline_mode enum (SOFT/HARD) and per-entry mode
> tracking with SOFT->HARD promotion on second hit at the same address.
>
> Configuration via configfs bad_page_decay_secs (default 86400, 0 disables).
>
> IGT coverage:
> https://patchwork.freedesktop.org/patch/765064/
>
> v3:
> - Arm decay_gc_work when a queued (previously busy) page is promoted
>    to offlined in xe_ttm_vram_retry_queued_pages(), not just on the
>    immediate-offline path (review comment).
> - Also promote queued_pages entries SOFT->HARD on a repeat fault,
>    mirroring the offlined_pages promotion (review comment).
> - Fix xe_ttm_vram_decay_gc_period() so the 60s floor clamp can never
>    push the poll period above the configured decay interval itself
>    (review comment).


LGTM.
Reviewed-by: Arvind Yadav <arvind.yadav@intel.com>

>
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_configfs.c           | 55 +++++++++++++++
>   drivers/gpu/drm/xe/xe_configfs.h           |  1 +
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c       | 80 +++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 16 +++++
>   4 files changed, 150 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 801b22fe3c36..7133e69d790e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -313,6 +313,7 @@ struct xe_config_group_device {
>   		bool enable_psmi;
>   		bool enable_multi_queue;
>   		bool disable_vram_page_offline;
> +		u32 bad_page_decay_secs;
>   		struct {
>   			unsigned int max_vfs;
>   			bool admin_only_pf;
> @@ -336,6 +337,7 @@ static const struct xe_config_device device_defaults = {
>   	.enable_psmi = false,
>   	.enable_multi_queue = true,
>   	.disable_vram_page_offline = false,
> +	.bad_page_decay_secs = 24 * 60 * 60,
>   	.sriov = {
>   		.max_vfs = XE_DEFAULT_MAX_VFS,
>   		.admin_only_pf = XE_DEFAULT_ADMIN_ONLY_PF,
> @@ -737,6 +739,36 @@ static ssize_t disable_vram_page_offline_store(struct config_item *item,
>   	return len;
>   }
>   
> +static ssize_t bad_page_decay_secs_show(struct config_item *item, char *page)
> +{
> +	struct xe_config_group_device *dev = to_xe_config_group_device(item);
> +
> +	return sprintf(page, "%u\n", dev->config.bad_page_decay_secs);
> +}
> +
> +static ssize_t bad_page_decay_secs_store(struct config_item *item,
> +					 const char *page, size_t len)
> +{
> +	struct xe_config_group_device *dev = to_xe_config_group_device(item);
> +	u32 val;
> +	int ret;
> +
> +	ret = kstrtou32(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	if (val > jiffies_to_msecs(MAX_JIFFY_OFFSET) / 1000)
> +		return -EINVAL;
> +
> +	guard(mutex)(&dev->lock);
> +	if (is_bound(dev))
> +		return -EBUSY;
> +
> +	dev->config.bad_page_decay_secs = val;
> +
> +	return len;
> +}
> +
>   static bool wa_bb_read_advance(bool dereference, char **p,
>   			       const char *append, size_t len,
>   			       size_t *max_size)
> @@ -978,6 +1010,7 @@ CONFIGFS_ATTR(, enable_multi_queue);
>   CONFIGFS_ATTR(, migrate_ulls_period_ms);
>   CONFIGFS_ATTR(, enable_psmi);
>   CONFIGFS_ATTR(, disable_vram_page_offline);
> +CONFIGFS_ATTR(, bad_page_decay_secs);
>   CONFIGFS_ATTR(, engines_allowed);
>   CONFIGFS_ATTR(, gt_types_allowed);
>   CONFIGFS_ATTR(, survivability_mode);
> @@ -990,6 +1023,7 @@ static struct configfs_attribute *xe_config_device_attrs[] = {
>   	&attr_migrate_ulls_period_ms,
>   	&attr_enable_psmi,
>   	&attr_disable_vram_page_offline,
> +	&attr_bad_page_decay_secs,
>   	&attr_engines_allowed,
>   	&attr_gt_types_allowed,
>   	&attr_survivability_mode,
> @@ -1279,6 +1313,7 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
>   	PRI_CUSTOM_ATTR("%d", enable_multi_queue);
>   	PRI_CUSTOM_ATTR("%d", enable_psmi);
>   	PRI_CUSTOM_ATTR("%d", disable_vram_page_offline);
> +	PRI_CUSTOM_ATTR("%u", bad_page_decay_secs);
>   	PRI_CUSTOM_ATTR("%d", survivability_mode);
>   	PRI_CUSTOM_ATTR("%d", force_ocode_load);
>   	PRI_CUSTOM_ATTR("%u", sriov.admin_only_pf);
> @@ -1485,6 +1520,26 @@ bool xe_configfs_get_disable_vram_page_offline(struct pci_dev *pdev)
>   	return ret;
>   }
>   
> +/**
> + * xe_configfs_get_bad_page_decay_secs - get configfs bad_page_decay_secs setting
> + * @pdev: pci device
> + *
> + * Return: bad_page_decay_secs setting in configfs
> + */
> +u32 xe_configfs_get_bad_page_decay_secs(struct pci_dev *pdev)
> +{
> +	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
> +	u32 ret;
> +
> +	if (!dev)
> +		return device_defaults.bad_page_decay_secs;
> +
> +	ret = dev->config.bad_page_decay_secs;
> +	config_group_put(&dev->group);
> +
> +	return ret;
> +}
> +
>   /**
>    * xe_configfs_get_ctx_restore_mid_bb - get configfs ctx_restore_mid_bb setting
>    * @pdev: pci device
> diff --git a/drivers/gpu/drm/xe/xe_configfs.h b/drivers/gpu/drm/xe/xe_configfs.h
> index 3f0d68bfb9c9..5dd0d1d71fd6 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.h
> +++ b/drivers/gpu/drm/xe/xe_configfs.h
> @@ -26,6 +26,7 @@ bool xe_configfs_get_psmi_enabled(struct pci_dev *pdev);
>   bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
>   u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
>   bool xe_configfs_get_disable_vram_page_offline(struct pci_dev *pdev);
> +u32 xe_configfs_get_bad_page_decay_secs(struct pci_dev *pdev);
>   u32 xe_configfs_get_ctx_restore_mid_bb(struct pci_dev *pdev,
>   				       enum xe_engine_class class,
>   				       const u32 **cs);
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 36d47de8b11b..30c3fe00c0f3 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -229,6 +229,8 @@ static void xe_ttm_vram_buddy_free(struct xe_ttm_vram_mgr *mgr,
>    *
>    * Called with @mgr->lock held.
>    */
> +static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
> +
>   static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
>   {
>   	struct xe_ttm_vram_offline_resource *pos, *n;
> @@ -247,6 +249,11 @@ static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
>   		list_del(&pos->queued_link);
>   		++mgr->n_offlined_pages;
>   		list_add(&pos->offlined_link, &mgr->offlined_pages);
> +
> +		if (pos->mode == XE_PAGE_OFFLINE_SOFT && mgr->decay_interval_jiffies &&
> +		    !delayed_work_pending(&mgr->decay_gc_work))
> +			schedule_delayed_work(&mgr->decay_gc_work,
> +					      xe_ttm_vram_decay_gc_period(mgr));
>   	}
>   }
>   
> @@ -355,6 +362,54 @@ static const struct ttm_resource_manager_func xe_ttm_vram_mgr_func = {
>   	.debug	= xe_ttm_vram_mgr_debug
>   };
>   
> +static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr)
> +{
> +	unsigned long decay = mgr->decay_interval_jiffies;
> +	unsigned long period = decay / 8;
> +	unsigned long floor = msecs_to_jiffies(60 * 1000);
> +
> +	/* Never poll less often than the configured decay itself. */
> +	if (period < floor)
> +		period = min(floor, decay);
> +	return period;
> +}
> +
> +static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
> +{
> +	struct xe_ttm_vram_mgr *mgr = container_of(to_delayed_work(work),
> +						   struct xe_ttm_vram_mgr,
> +						   decay_gc_work);
> +	struct xe_ttm_vram_offline_resource *pos, *n;
> +	struct xe_device *xe = ttm_to_xe_device(mgr->manager.bdev);
> +	unsigned long now = jiffies;
> +	unsigned long decay;
> +
> +	mutex_lock(&mgr->lock);
> +	decay = mgr->decay_interval_jiffies;
> +	if (!decay)
> +		goto reschedule;
> +
> +	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
> +		if (pos->mode != XE_PAGE_OFFLINE_SOFT)
> +			continue;
> +		if (!time_after(now, pos->last_seen + decay))
> +			continue;
> +
> +		list_del(&pos->offlined_link);
> +		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
> +		--mgr->n_offlined_pages;
> +		drm_info(&xe->drm,
> +			 "decay: reinstated soft-offlined page 0x%llx\n",
> +			 pos->addr);
> +		kfree(pos);
> +	}
> +
> +reschedule:
> +	schedule_delayed_work(&mgr->decay_gc_work,
> +			      xe_ttm_vram_decay_gc_period(mgr));
> +	mutex_unlock(&mgr->lock);
> +}
> +
>   static const struct dmem_cgroup_ops xe_ttm_vram_mgr_dmem_ops;
>   
>   static int xe_ttm_vram_mgr_dmem_reclaim(struct dmem_cgroup_pool_state *pool,
> @@ -415,6 +470,8 @@ static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
>   	struct xe_ttm_vram_mgr *mgr = arg;
>   	struct ttm_resource_manager *man = &mgr->manager;
>   
> +	cancel_delayed_work_sync(&mgr->decay_gc_work);
> +
>   	mutex_lock(&mgr->lock);
>   	xe_ttm_vram_free_bad_pages(mgr);
>   	mutex_unlock(&mgr->lock);
> @@ -438,6 +495,7 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
>   	struct ttm_resource_manager *man = &mgr->manager;
>   	struct dmem_cgroup_region *cg;
>   	const char *name;
> +	u32 decay_secs;
>   	int err;
>   
>   	man->func = &xe_ttm_vram_mgr_func;
> @@ -447,6 +505,9 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
>   		return err;
>   	INIT_LIST_HEAD(&mgr->offlined_pages);
>   	INIT_LIST_HEAD(&mgr->queued_pages);
> +	INIT_DELAYED_WORK(&mgr->decay_gc_work, xe_ttm_vram_decay_gc_worker);
> +	decay_secs = xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
> +	mgr->decay_interval_jiffies = secs_to_jiffies(decay_secs);
>   	mgr->default_page_size = default_page_size;
>   	mgr->visible_size = io_size;
>   	mgr->visible_avail = io_size;
> @@ -725,13 +786,21 @@ static bool xe_ttm_vram_page_already_processed(struct xe_ttm_vram_mgr *mgr,
>   	lockdep_assert_held(&mgr->lock);
>   
>   	list_for_each_entry(pos, &mgr->offlined_pages, offlined_link) {
> -		if (pos->addr == addr)
> +		if (pos->addr == addr) {
> +			if (pos->mode == XE_PAGE_OFFLINE_SOFT)
> +				pos->mode = XE_PAGE_OFFLINE_HARD;
> +			pos->last_seen = jiffies;
>   			return true;
> +		}
>   	}
>   
>   	list_for_each_entry(pos, &mgr->queued_pages, queued_link) {
> -		if (pos->addr == addr)
> +		if (pos->addr == addr) {
> +			if (pos->mode == XE_PAGE_OFFLINE_SOFT)
> +				pos->mode = XE_PAGE_OFFLINE_HARD;
> +			pos->last_seen = jiffies;
>   			return true;
> +		}
>   	}
>   
>   	return false;
> @@ -804,6 +873,8 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   		INIT_LIST_HEAD(&nentry->blocks);
>   		nentry->status = XE_PAGE_RESERVE_PENDING;
>   		nentry->addr = addr;
> +		nentry->mode = XE_PAGE_OFFLINE_SOFT;
> +		nentry->last_seen = jiffies;
>   
>   		if (block) {
>   			pbo = xe_ttm_vram_block_owner_get(xe, block);
> @@ -843,6 +914,11 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>   			}
>   			++vram_mgr->n_offlined_pages;
>   			list_add(&nentry->offlined_link, &vram_mgr->offlined_pages);
> +			if (vram_mgr->decay_interval_jiffies &&
> +			    !delayed_work_pending(&vram_mgr->decay_gc_work)) {
> +				schedule_delayed_work(&vram_mgr->decay_gc_work,
> +						      xe_ttm_vram_decay_gc_period(vram_mgr));
> +			}
>   			return ret;
>   		}
>   	}
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> index 4a2cd27a5b61..0a6d8f8c2aa8 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> @@ -7,8 +7,16 @@
>   #define _XE_TTM_VRAM_MGR_TYPES_H_
>   
>   #include <linux/gpu_buddy.h>
> +#include <linux/workqueue.h>
>   #include <drm/ttm/ttm_device.h>
>   
> +#define XE_BAD_PAGE_DECAY_SECS_DEFAULT	(24 * 60 * 60)
> +
> +enum xe_page_offline_mode {
> +	XE_PAGE_OFFLINE_SOFT = 0,
> +	XE_PAGE_OFFLINE_HARD,
> +};
> +
>   /**
>    * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
>    *
> @@ -37,6 +45,10 @@ struct xe_ttm_vram_mgr {
>   	struct mutex lock;
>   	/** @mem_type: The TTM memory type */
>   	u32 mem_type;
> +	/** @decay_gc_work: reinstates expired soft-offlined pages */
> +	struct delayed_work decay_gc_work;
> +	/** @decay_interval_jiffies: soft-offline decay interval */
> +	unsigned long decay_interval_jiffies;
>   };
>   
>   /**
> @@ -79,6 +91,10 @@ struct xe_ttm_vram_offline_resource {
>   	u64 addr;
>   	/** @status: buddy reservation status */
>   	enum xe_page_reserve_status status;
> +	/** @mode: soft or hard offline mode */
> +	enum xe_page_offline_mode mode;
> +	/** @last_seen: most recent hardware report time */
> +	unsigned long last_seen;
>   };
>   
>   #endif
