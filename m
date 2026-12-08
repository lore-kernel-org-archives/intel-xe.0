Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8783606A333
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b2Gu5vNt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2BEF10F896;
	Tue,  8 Dec 2026 09:30:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF18410F896;
 Tue,  8 Dec 2026 09:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796722207; x=1828258207;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=R7b/wRecZD4Zecf4Fht7CjcfhZ4eu1TsV6w7BLdnVFo=;
 b=b2Gu5vNtmsN87OCaZ0pn669FiZA3VLXR4vIEc8L3hL4UK8i2IghQ1cG4
 aN7eymsrPVtR/4J6TYxNjhgoCC6eRXLnhZL8PIetiLOIAVlXhj9jCt0gv
 LFZQ6QErsPS3XclEVJ8xOWvx/Fqg/9neHgffp0xzbVjFHOcf9rItLVQVc
 gll+rBcYGopYWB3Q8OtKjiRmpWvKE9GTBfnjjiOBH3dzEYLmbqm6t9bau
 +0fE/NuyCtwLjX3aLA46T8FMZrPCjLrqz4XbT0MdMT4QVBV7mKEQEKGPw
 KebW9nb2J1QqWUndQTwJJ3dRUQWZRBKkF1732/aaiPZX8PY6tbDJiW3f5 Q==;
X-CSE-ConnectionGUID: tIo/PpcNQpyuBKX7c2cb6Q==
X-CSE-MsgGUID: p6R0ao9FTuafYMXpEjqkbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5679554"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679554"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:30:05 -0800
X-CSE-ConnectionGUID: nQ0jKL9gQbq3/KDxlFoZbw==
X-CSE-MsgGUID: kq/cwC92R+yPYy1JpRGX1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15454772"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:30:06 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:30:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:30:05 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.63) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:30:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=awQ9EWBWZoH3aJdja9UNAjIlbTpAclsfbZc74HaR/EfgESjnSZGkaGDHZN5+3AIefxndzh0b2PV/XTASGfVmCzLryaOwd2dP8G9Yw55f+1ZAUOopc2nXoMsvCGAFSwssuSk2xWdmLcM47vJ1bh41CZ6jJd3lpJR2iD0fi6ZB4RT6BzpY05nrX6pXVUyrN3Tdq4bKJ5S7Ai+vajjcvnYpESuFY/8h4FAeOop1OGdQlzz2kylGHUnaJRuEt9xv/tTo7aFKvY1ZIpnI3+q7LAUAv0yL8Vpgwv0peqwzO8zbtK57yWK8+K0Rx/44jPnXNmSaj4Q/ZQ8dOgWKr+xWrk8gng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R7b/wRecZD4Zecf4Fht7CjcfhZ4eu1TsV6w7BLdnVFo=;
 b=KQfSlAVMiOTK3+iTRuQ8eSYbSl9hlKKiuGoK/EtCKL5i4sC+HA+hpao177RXzeKuvLcs+yO89A1fCTGWCEgAuUOxP811m4xYXe+AL1p7/1huySDMi91oGkiWMNBGLEf14kbB5Silof70uFa5+tAfWIyPtoTfQXj1ltg6rAq1ky9ItkEcuv6LwmNR8DnSs9tVPelslf/QmMJleCwv8hyYZjJfriWQzhOzRxSWATaHC+Nr/HFML830z32amdamR3TGlyqHkwqpbSgRD9mSKtIU44eEG6JaAluTRnyAtUDXvXJlKJq7J0oeTuB5KxghFyMDjyp/7D2Pyd1lMzZZgL1Zjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7726.namprd11.prod.outlook.com
 (2603:10b6:208:3f4::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:29:57 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:29:57 +0000
Message-ID: <adbee282-3d1d-48db-9ee6-35601e23aa40@intel.com>
Date: Tue, 8 Dec 2026 14:59:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/18] drm/i915/ddi: Rename the port sync transcoders
 to transcoder_mask
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-12-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-12-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0026.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::7) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7726:EE_
X-MS-Office365-Filtering-Correlation-Id: 27d3c01d-9776-45ba-2a4f-08df550dd2e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Rg+f0zIoAGwAjyns6yW1FMuhZw7ti5X+tYC74bwuscUasGRBd1OktCB1DxWjwaPSasQD8+u9vjzzeJqJsRsE7U9OzBZWxMOyPrsU5Ar5N1G2qE3HXyE7rmYc98hPvbgC6EOzBfg+LJKf4mBd/xFazCput331RnjBKeRPPxlzCtfhSnf/rVk8naI70R1MW5UQt0HdhqBj6lZ7QXE7FSfmx0NreelVTDgRog8GVV01XLDRRP4iVFMLMW3e54NTEd9AQJkuhvJuvV9okie81L6ds7MVYdBseHEpJ9S4+MKvUe2DCj+YTItlcHABVoZOAZ5z+clsc2tC5i6YVPaVl7BcP/ellU4HS6FBW5zoUWKB6W4yaRfaHlenm1sf8YYSwJm1ARLuO9NJ8cAQ2f41M8FoNYOxfPsezQF+FruthN8YE88+iBLF4FH2roUOBilQyFjsJr3xGk9mY92964jZsTbNO+R9qC0UGTJGIuThl44bt/ndrBU/qNWntgYQ1qz9A0jpNAT+bCrb5LrOgC0KmCZho5hyzuSeWQYnntqz94XqGWSPWo9xaud6b8mRUI9eel1jQksZbTazozgyOIRoGg5YHLawlIodVK8ssYDbfoebPVUINFjEMBcHN4IghGNvDWs6cxlhyl7zDs842O7hPDia/Qqxe8Tty32up8Ob+7ykMos=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cS82bG10Z0VsNEtQMmM2MHh5M2NTK0dRWnlzdjdhZmU5K29pUVpXWitiRUI1?=
 =?utf-8?B?eWlZeVNBY3JPWUxyQWlkbUI3OTZmaDJuaUxOTjJ2NGx4US9jSVA4eWJQcWxN?=
 =?utf-8?B?OG00NEcvME5uYzZUU1hnWjV3bHdhR1NwTHo5aXhkUy9iRFNiMm50T3IrSkFt?=
 =?utf-8?B?V0JRSmdORHJyMXV6UW1TNEkzcHRmVGNvTFVod2dkQU12UW80WVhpOW81eTBz?=
 =?utf-8?B?WG41eDNBN1c1MWxaQUNvcXN4cVFueVJUS01jVjlEZlNQclZFcmllUTBLMzBV?=
 =?utf-8?B?TWgrUTljMDBYVHBzZDYxYU1RTCtJTUNQY1ZGamIxdWFsamdLTjFJSzNsdHJK?=
 =?utf-8?B?RWNoc0pUVURRQlhrUEpZZU1RY0d0R1pxZWxlWVd0MzE2SzhkWWtsNUtDVXVW?=
 =?utf-8?B?WElmMU5jbTFyVTNiOW1XT1o4ek85NEtLdW5WVkFKS3JyQUFhUW1VSWdFK2xL?=
 =?utf-8?B?MVBtVUZBUzBoa0xLc0RrSld6TDNEZENZb1lsMWFqRmo1Q2x4Ymxxd3ZIMFFW?=
 =?utf-8?B?Wlg3S2lTaEhmVkRZaVVKeFhwa2FZTHByL2NPZlFEWFFTNDR2UUxUUjJkY0Vn?=
 =?utf-8?B?KzJMazhxaUhxL1ByWlJzbXVjZzZOVk5GVjJVUndiWk1rQUttWXJXakdDdlRi?=
 =?utf-8?B?UGM2d2V1OXpxWjBweE9vU0JyNkMwSk9TclNCZGpCNURWN0dVdkxiODRIRVpi?=
 =?utf-8?B?UEs0dUU2RUVHZ3dRQ2tPR2VlSkh4eHhaRWVnZmJXSDRzQ2ZPNkM5SkJoVUdo?=
 =?utf-8?B?T1krdU5oQTdOZVozTjlRMkoybEZNZlVNNEhqaXJ3UFVjdUpMdTdyeVN0T1E1?=
 =?utf-8?B?SkxacXhSL2dFaysvVjlEdjlHRHZ5MktWTTFHeDN3YWJqSld3MFFwY1I4TDh3?=
 =?utf-8?B?MnhwNWxGMWN1eGFJME1LMVpNaVhYZm8rWlljRjA5RlZ0NllWZVc5eSttWWZH?=
 =?utf-8?B?TklXNmRmTlA2M3IybzhiL3JEZlRkY1ozREFJTXJGSHRvSVRZaForZjcwZEtv?=
 =?utf-8?B?bW1FNVJ0ZkJRckpNL3BhaWNycmI4UTg4b3lsbDZkU2VLaFRQbWlxU2U5bDdD?=
 =?utf-8?B?bnA0bXAzc2RuRHoycDVXY1YwL3duSjJIcENsbndYL1d1dU8xTis0b0ZRY0pC?=
 =?utf-8?B?Z2w4NEFEL09LaFdrNW5zbTh2NEIrZlg3TFM0dHdXQmlhRVJmc3dIbjYzTll6?=
 =?utf-8?B?dUM5QnJZM3kxWXZ3WERjMWFNOG9ZYU5DT2NiSDBDOGNBRjJDcEhJSzE5RjRh?=
 =?utf-8?B?akVzNmpKQkppV1dFeG1VUk83YnpZZ0p2RlZHYmN0U2JYaW03czBHWkMrc3Jj?=
 =?utf-8?B?SFZhMTBSdTl4SDVqRjNnSkdtcGNLd2VBYU1nS0doa2c1a1ZwSzUwVzJvWitt?=
 =?utf-8?B?dk5yQlUzQTcxUVY2Q2UrRy9SNnVmMnlMam1TVUZkVDFLSzQyTEQ4T1pSMnZk?=
 =?utf-8?B?UzFZMFhMbnhGRnhqQmUwbURqY3JoV20yWGhNalNQelpNQXZzYk5QQmxUUS9W?=
 =?utf-8?B?QUJDQjcwQUlSMFZyK2Z3NVJvVXZUNVpSS0xUdjBISWZBbHJCOXptTW0ya281?=
 =?utf-8?B?ZjEzc3pNTUJDYW9kalJLUDlOQUJSSmlNOWFDTldwNjhrZDB0WTdrM25KVzA4?=
 =?utf-8?B?S1JnbThVYXgvNzFJaGUrdHQzS0oyS0hSUmd5SU1xeTd5ZzlweFpBMURJaGhj?=
 =?utf-8?B?UWVtakZTb2xJZUQ2NGtJZllVRFB5L1c5TUV0cGxBWEh1cE1pRmt0S0xnZU02?=
 =?utf-8?B?a2Q5QW4zaGRZUEExOHcxRmVNY0R2WmhVaHJwbnhJZWtaSUJIZjZGRk1rZU92?=
 =?utf-8?B?cnpjZnd3Z0I1NmJZRXlQOUdaR1BZZ3Z6ZUN5UTJXRWN4M3pJV3Zyb0hxTE5n?=
 =?utf-8?B?S2JyZi9FbDB5VlR1eEp5MU9XRG43SEJ5V2RkcUs3MnhOSERTUE1wS1p2ck1h?=
 =?utf-8?B?b2g2L2pYSXUwa3dGSnFDd0RCYS9VWXpqSkRqUi9YcUpvU1ZiYXFYV2xkendi?=
 =?utf-8?B?clZuWURWb0JKUldRSWRJQjJPdUNsWXphSnZVdVlOaVUzZ3pTVmpZeTFTREw0?=
 =?utf-8?B?eHE1ajU1Q1dPL0ZJNWpydEJPdFZxRkxvQjJIVXU4NWF6d3pYVGp1VUs2UzJx?=
 =?utf-8?B?MjRFazdtZjVubExuUFlzc2I1U0d0TC9iL20zK0tBaThCYWVRcXNQR21DOEFQ?=
 =?utf-8?B?WEU5blpBaExFU0lMOUF4LzZSelYyZlRWTUg3VVZhMGhZd2ZkNjZEeUw2MjJu?=
 =?utf-8?B?ZzNXajh6WFhRbFVqRDlvNnF4OVNXNjVPVE1nZ2lUU01vdU5qSnd4di8yMlov?=
 =?utf-8?B?akZ4YjVGNWt2NFB4d1ppR1g1S205dVBvM0E0bWY2eEhRdUlvbCtiNWJ4aGNl?=
 =?utf-8?Q?9FO6qIvx+pOfjJTs=3D?=
X-Exchange-RoutingPolicyChecked: hosVRJLcTch0yN8zXrw8T6KHIx9d8aTzlCLlQRZgIZvmh8hpW1280OaKpUe9mZHgT5rgUx9ijGgFeBrHzO5yMFa7AejEE5Z5QC1gkiX6uQucYFgcZ2+ZVNCQKW48wD9O6oYEbd+nKsF35JGaC61Pg4XSm1OHcwuk+jzrBk46VYuBV3oELuadeuoaV14cyKr+xyXxleY4/uzb4P41IrePFFfMGIbINkCVnjY30HPNBsbd/CN0O5Mnwx46d1wCH3v/Za/ZwEYy4++zcTVlL4W5UcvYLwjnn+7U2PsTgx8DoepusHBrLk3/JdXR2+sH347mhrtqj6FA5Q/KPFkxJInc9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 27d3c01d-9776-45ba-2a4f-08df550dd2e6
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:29:57.4226 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FVNqApVBDbrP21vdNzIF6PztQx7FS+9hkCbGSzbtsYB4/FomsQBvztI24Acu/m/YCm2gMn/c2sFJ0DNuKw4LWNR5ew3jWcEKxPom0FB80vc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7726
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
> intel_ddi_port_sync_transcoders() returns a bitmask of transcoders.
> Rename it to intel_ddi_port_sync_transcoder_mask(), and the variables
> holding the mask to match.
>
> No functional change.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_ddi.c | 23 ++++++++++++-----------
>   1 file changed, 12 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index aae78c99beaf..30c6ba2c186a 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4653,15 +4653,15 @@ static bool crtcs_port_sync_compatible(const struct intel_crtc_state *crtc_state
>   }
>   
>   static u16
> -intel_ddi_port_sync_transcoders(const struct intel_crtc_state *ref_crtc_state,
> -				int tile_group_id)
> +intel_ddi_port_sync_transcoder_mask(const struct intel_crtc_state *ref_crtc_state,
> +				    int tile_group_id)
>   {
>   	struct intel_display *display = to_intel_display(ref_crtc_state);
>   	struct drm_connector *connector;
>   	const struct drm_connector_state *conn_state;
>   	struct intel_atomic_state *state =
>   		to_intel_atomic_state(ref_crtc_state->uapi.state);
> -	u16 transcoders = 0;
> +	u16 transcoder_mask = 0;
>   	int i;
>   
>   	/*
> @@ -4692,10 +4692,10 @@ intel_ddi_port_sync_transcoders(const struct intel_crtc_state *ref_crtc_state,
>   		if (!crtcs_port_sync_compatible(ref_crtc_state,
>   						crtc_state))
>   			continue;
> -		transcoders |= BIT(crtc_state->cpu_transcoder);
> +		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>   	}
>   
> -	return transcoders;
> +	return transcoder_mask;
>   }
>   
>   static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
> @@ -4705,7 +4705,7 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   {
>   	struct intel_display *display = to_intel_display(encoder);
>   	struct drm_connector *connector = conn_state->connector;
> -	u16 port_sync_transcoders = 0;
> +	u16 port_sync_transcoder_mask = 0;
>   	int ret = 0;
>   
>   	if (intel_crtc_has_dp_encoder(crtc_state))
> @@ -4719,21 +4719,22 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   		    crtc_state->uapi.crtc->base.id, crtc_state->uapi.crtc->name);
>   
>   	if (connector->has_tile)
> -		port_sync_transcoders = intel_ddi_port_sync_transcoders(crtc_state,
> -									connector->tile_group->id);
> +		port_sync_transcoder_mask =
> +			intel_ddi_port_sync_transcoder_mask(crtc_state,
> +							    connector->tile_group->id);
>   
>   	/*
>   	 * EDP Transcoders cannot be secondaries
>   	 * make them the primary always when present
>   	 */
> -	if (port_sync_transcoders & BIT(TRANSCODER_EDP))
> +	if (port_sync_transcoder_mask & BIT(TRANSCODER_EDP))
>   		crtc_state->sync_primary_transcoder = TRANSCODER_EDP;
>   	else
> -		crtc_state->sync_primary_transcoder = ffs(port_sync_transcoders) - 1;
> +		crtc_state->sync_primary_transcoder = ffs(port_sync_transcoder_mask) - 1;
>   
>   	if (crtc_state->sync_primary_transcoder == crtc_state->cpu_transcoder) {
>   		crtc_state->sync_primary_transcoder = INVALID_TRANSCODER;
> -		crtc_state->sync_secondaries_mask = port_sync_transcoders &
> +		crtc_state->sync_secondaries_mask = port_sync_transcoder_mask &
>   			~REG_BIT(crtc_state->cpu_transcoder);
>   	}
>   
