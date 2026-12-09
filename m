Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB74B606A330
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 18:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DR4mT82/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91A0110EC43;
	Wed,  9 Dec 2026 18:11:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2227210EC43
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 18:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796839884; x=1828375884;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ApGWYpRCAcxjbDHaTMqKEeWF/lnyMCoERNAxtQeSSBc=;
 b=DR4mT82/UCZKE53j5o07KPVRgADF2/t6++X7JYItdJRGo+ww1Jk0TVdW
 ySPqbbQyPwRIsyMSFt+yJWzHFn2azaHcHXkCP1Nhw0xvQkyLxtNseqmUK
 BPTO4wvwZVkJt9c8wXrxb+ztFOeFt5MXR8zl6pjtESo/nSvLINxS5K/ns
 TYwS4dsgyFIKzK5FXkg+sOhmeRWcecIbT2NcuFJMzCInTM+KB3lKrxNx2
 OfqQdJEQVVKFB8AxbNXih3r9+YR57TVS3i2lw1cQYDX2Rh6j6zUZz/inY
 s/HhZm1nfQfvm7eK1cBnKYZnn54M1WkePcZnQqy5q8TIFrtCME7MH1UYW g==;
X-CSE-ConnectionGUID: TAOJ154BQb+a8vX0WrNY6Q==
X-CSE-MsgGUID: bDd78JPwSSGWS3D0dx7M5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5699570"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5699570"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:11:17 -0800
X-CSE-ConnectionGUID: 1R0ld/QTRaaPQHgjx0VOdA==
X-CSE-MsgGUID: H80AoAoBQ3WEfJrs9+FZPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15224505"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:11:16 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:11:15 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:11:15 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:11:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iWV4vhEfESD94tfEpSeTAvMhPRVr26Zk3/UNshV/6sCfKwpqoRDT20I70sqaIlkK3YBxRvDF5t2aSvRW80jH4U8jUoYwN3uSeE4dOSbs3j+0TosuGTcuxPyR6DlTpFv+nVXlNT+U2/TMWpZmn88fJrxf8tlmKZuwRAmO8kLm3lzeo/Og51HY85mlpCrthdfFfK6k8di4MQA3t5ru2Np+hWTZMoVAN0V6SGPovuFwV5+/7GvZZHSsQDWF4PTMLALb0R9D/RKtkZfLiQcKoDKWngJfhyRwsJYHGAXJkKMqzAFE3AzCsYeeX8BHaK2OFkMLRXD5LocsilEvWfEHN9WD8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ApGWYpRCAcxjbDHaTMqKEeWF/lnyMCoERNAxtQeSSBc=;
 b=T332ODs6Pi2gXxBiK/nmbOqTAiOKUvrYRGVfDBXosmLJl0a3Lgglt7G+WFG48jp8Mrxzxr/dxegCz68mBlqirvFeW3N+T97reIc8VXZw/r27LWzayAxm+ykUf//XvML9wN1XJ+qV2CXHGdhRBXFLjLOm1tTP4tMHj4yznSnB/Xw5Mjytati1pHiNIKBeER2og18O5/WDHhiWMk0+FXfvga1a0K7SBhuuKQdg9Kwq+Oa+oD1r7xSaOqg7esPh6WdbysAqTjJzGuAtj8pdjxPCmEH7eZhdt9B96HDtGRX6OaB9XuY3Mo6V6HZJH5MqNXFmtHxJeOBzVDd39Zgr0ROTUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SJ0PR11MB4847.namprd11.prod.outlook.com
 (2603:10b6:a03:2d9::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 18:11:13 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:11:13 +0000
Message-ID: <03675894-274f-44a9-8f6f-cd874cb1e415@intel.com>
Date: Wed, 9 Dec 2026 23:41:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/15] drm/xe/debugfs: Read the CRI residencies at their
 offsets
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-32-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-32-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0066.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::11) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SJ0PR11MB4847:EE_
X-MS-Office365-Filtering-Correlation-Id: e5789ed4-f7c8-4a48-ecd1-08df561fcf04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|261026140227099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|4143699003|11063799006|5023799004|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: vrYIs7a9iXGSH6R/vrmHOKN5d6LoFdrO3icS8Eo8UwmqIUSedM2UF9O58VcoyTEWTayo9Y9cFwCS10h2oRj63zfr3d0lWv4jHi0SUl4C8YiCxKFaHck6Jp4CFlGC25R0V9YgLmbcWzWcutnBkldiqD4k1LC5TCUGS71Rk1fPqxIzmRyCsHuVhhgo8LDhcVRK9jI+33yu5Rw4IK5Y9S8/dm5yMeC67Rvl2nPAycXgByx3H2fJ3CVuG1/bLbm8CEC0C2U4D8pr1tdbsO5H0DhbZ72RW3CuAQqJZI8+wkLmWINUBrZpbcEDZSA9f80VA9N/sOayDhgF9gNGpc5iq45f3SyvnOCJRf956CZ4+4FYRCyKzCFkpQugRrGo+I0UNMYP2qtIIrAIGO1FjHvgIZuhicPLeVpZRJoEleN+01rF6b/WuRTttZ0DL3iNbkjuLAotmj4LSEO4UTV7mKrhstjSiNFKQv+ZDTWo7hswRYpRcnf+y9QClzIPqFU4yasyDxgYiJmWejkz5jpg4tLhwdwhqKrlj7nR3V6NTbhwMC+tz6wUE3WKf8uA3NlO540PpZY3tVBpF7rQg/JQm5mc3yTN+N6oCeTUeiDAXR6eYhh2vd95u/JGEvXgK/XJBXgXugZyrPI+aI0CanrJn/M341S6BQVc1MgnCZeLI3a9wriLkZQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261026140227099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(4143699003)(11063799006)(5023799004)(18002099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SnpxVmJEYVpKdjlibEFZWTJMNFNnWFdsenZVeXRYTHFPTjMwaWRqcU1kSENh?=
 =?utf-8?B?SFJOc3pGdDkzVkNTRzUrc2x0MFJvTUd1UU9ZQzB1SDI3blZkbXdxWE1ONEN6?=
 =?utf-8?B?UWM0V2poVkQwU1ZuU0l3MHNpbWs3NVNRdFkvMGQ2MUJ2dWxlZXFQTEtoZURY?=
 =?utf-8?B?MWtyaStocFhyRnFQKzZOVEJ5VWpTZ1hRT05NbkFDNDdvVVpJZmhMZ0hINE9U?=
 =?utf-8?B?UGNaZW4waVBKblVtNVAwUEJiTndLZWpiNmJzc29vdXlld3VsdDNKL0x3WXZM?=
 =?utf-8?B?S2I2WDN3eGphZ2c3alpyWWdkc2RKOTdrWjVUeExiOEMrMGFTRmdWVXBLOWYw?=
 =?utf-8?B?cGZrTUlXdUp0cmdhVjRMcEJXdEQrREU4ZHRZTmdMdE1tVURFelNGVUtid0NF?=
 =?utf-8?B?NkZzUHlEdS9FL3o4bXR5RjJxd2cxRFdxWXJ3RzhwVVd3OXBCNW5WR1A5alRT?=
 =?utf-8?B?MCt5ZTNCUGdET3RWL2NmWHhCdFJSZHN3WldRN0JXT2FrMEZiTSs3S1pEZUNQ?=
 =?utf-8?B?SFc1c2haUzBZYlg4cy9sbHRvSnVNUXB0ZUVFTkpxdFlrZCtiVXd5ZC95MndY?=
 =?utf-8?B?WFhlallpRmdVVkxCdm1NeWdDRmlQWEhKQk9lSGFsMDlzS0EveGl5WWlDdURJ?=
 =?utf-8?B?NTdNcDhrVFFtbTY2RFpMNTR4WUorU1NSZy84TnM2QnowWTNHbEcvaldSZ0Mx?=
 =?utf-8?B?ZE5oejRxN241SG9ETThhbS8yK2ZtYnN2U0ZUcDhvZHJnWmUxWldiUklLQjc2?=
 =?utf-8?B?ajhWd3U3Nnp2VHYyRzhmY2U4QjZhUUZuY1E2d0FpK3l5WkU3SHlUQ01TUHll?=
 =?utf-8?B?cVRNa2R3QWlxMVhDTk45NDlyT2wvMDNFSnlJOVBOVGQyclVjUGNLWVRDckFM?=
 =?utf-8?B?WjhJa1pFdWtlSnhaK3daWWkzbjJnMWJMdkxZbDFHY1hUZWdGK3pCK2lYMzZG?=
 =?utf-8?B?OFhtR1g5WC9lMkYwc2ZmVG04NXhWMVhqZC80dDlxSXN1disrcTJPUnJMNDNm?=
 =?utf-8?B?OWFnRmN5dkZ5Tk9xYXZFQTR0NzBPVUpXYWU0QzJTQTYwY3pwT3VVWnV6Tzgv?=
 =?utf-8?B?M2dZUzFVNVlDOE1lRk43Um83eHVpblhVaWxaYlNyV0JrcGt6VFlsaEhxeUg4?=
 =?utf-8?B?LzVXNkRoeXo4VndXYkt1eWpIUlZpVm9tMXZIUjBLbE9Vdk8zRUpLVkN4UC9o?=
 =?utf-8?B?d0FEZG5COVY3dkRtUkZvK1hXdXRLdytPMW1mbWptZTZ3aDRKRklCcVkrRWxT?=
 =?utf-8?B?d0JzUWNrUW8zT1pzTVVmSEpRMXIwWU9STnQzUTJHYWc2V0c0Skd2RjYvRVpX?=
 =?utf-8?B?bE5VWEdNNWlDaGhUZVBCVVdFUERzcWNNYy80YU5Yb1JtaFVaend3US9JTEsx?=
 =?utf-8?B?T2o5NitxbmhSNk1KQzVBdUxVTXV1dFNpa3NzbmdNL2NWZWh1Rlc0TGV6Wmlu?=
 =?utf-8?B?L1JBTm5OMnY3YTA1b3lSR1Vxb3pDd1ZIcFNyTFhDcEhISTY1Qy9SWEY2TzhV?=
 =?utf-8?B?d0tQTjlPc0NPOE9PWU1VMFVyZlpnMkF6WlNSTlg1L0Z4KzEzZ0xGOTBQcGJS?=
 =?utf-8?B?ZDdaYi9TY1htUmhya2VDeDVma013QmdUdTZGc2FDV2sxUlVPeDUyWkRjNDlP?=
 =?utf-8?B?ZGUya3V5Ymo5WjEvMXgzdkZGeXhGZ21ubktHYWMxaEF6M3g0SCtwNGEwQTNt?=
 =?utf-8?B?UEM1RkpsTmNlL1AwNy9tRnRRTFFFS2FMczQybmlsWTM1R2FFL1lIVkk1YWEz?=
 =?utf-8?B?aVhFZFVrL2tISk0rNEw3eVRFQ3h5dFh1WFFJRzIzbmRRQkZaQm42dHJPaE9s?=
 =?utf-8?B?VzUrTmdhWFpUbnEyOVRwV01wMTBSdVdsTEdQdWVsSWRRL21SVDdwNXhZYWEv?=
 =?utf-8?B?aGF6TWtiNW16SFpOV2ZsV2NSZk9qY0pldkxLRTJHR1lqTkw3STk4MkNLS29C?=
 =?utf-8?B?N3k3enh0cHBjdzJHUkNVQXNBWWt6bFQ3OFdEWS9VTVV6SGZVT0UyTlJUdmtz?=
 =?utf-8?B?OGdZWjMyV01FczdsMy94ZWg4UzdFTGdtaTM0WjhLTnAzYmFYNUtEb0twcVNI?=
 =?utf-8?B?Q1B5UmFDSy9oUlJXVUN1b1lVbjNoVGVad3FXdS9jYVVmNk0wbUh2MVRrdUh1?=
 =?utf-8?B?Wk1xQzEzcWdYUStua2g2Vmo2U25KR29XMG1mbVM3Q2VoNW8yR21mRFdZTVhw?=
 =?utf-8?B?RlRZemdCRkpIZXV3Zmc3ZzZvMHBmaG1jMkJ1N2JVWS9WaWVvMUorNGtFWSs1?=
 =?utf-8?B?cFVZdGpnUzU1QWpwcTBldG9td1ZpWUhpUWxaelR6c2NRY2NLSUJsQjFQbmow?=
 =?utf-8?B?RFZkbm56bFRNMkZxSndZdW80VzRGYU01c29VdDZpSG9Bc0wvV09XQT09?=
X-Exchange-RoutingPolicyChecked: DxShzTzhKGZzKtAxX5MuFF1a6bhHmqPC91HcaY3Fni2cGPO804pyOLoTyh2QuhT//k9RVrMzgwwtDbYdhs4jVJY7H3DrGgz0hSpjgXXvzx8a2oS3HfVzlMZoPqLLJv8x5sfuFha810Abc/zEFpHWqKjP5nSoAc718dsiMIriscQm6Xw0yzPvA2wHDdSd0nxDXknObTLW83t+5FmZSH93KZaKlU6xCk4GhodqHNERwBvCkrxuSMN4gVar6GsHi2zealPfpo9ciG6TP4HtzW6QO7ymsDF7Zgm6qWS+IH0PCmtWlcklK9vnIKJHj9QwXQSd02WFDbewGk923Nk+3b6TBg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e5789ed4-f7c8-4a48-ecd1-08df561fcf04
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:11:13.0022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z52z19VurHvsokSoIjFhf2AwRXD7AGmkOZNV8xyDZJzYqR1Nt226eEmWVps1dYcZRLDQNZ/RNuSgMhI+r689IQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4847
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04-12-2026 01:40, Rodrigo Vivi wrote:
> The package and PCIe link residencies are read at the BMG offsets on CRI
> too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
> at other offsets, and most of the BMG ones are past its end.
>
> Define the CRI residencies at their offsets in the CRI PUNIT telemetry.
>
> Behavior change: on CRI, dgfx_pkg_residencies and
> dgfx_pcie_link_residencies show the residencies, instead of what was read
> at the BMG offsets. Nothing changes on BMG.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vsec.c | 22 ++++++++++------------
>   1 file changed, 10 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 485cdc625517..ad0e9d27c6b8 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -771,8 +771,7 @@ static int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 inst
>    *
>    *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
>    *
> - * A sample that a GUID does not have is left out, with size 0. A sample that
> - * is read where the definition of a GUID has another one notes it.
> + * A sample that a GUID does not have is left out, with size 0.
>    */
>   struct xe_pmt_sample_def {
>   	u16 sample_id;
> @@ -850,16 +849,15 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
>   	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
>   	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
> -	/* The BMG offsets, not the ones of this revision */
> -	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> -	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> -	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> -	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> -	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> -	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> -	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> -	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> -	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(102, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(103, 64, 0, 63),
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(86, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(104, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(105, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(90, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),

These offsets are not defined in 
https://github.com/intel/Intel-PMT/tree/main/xml
We may drop this patch until the corresponding definitions are available.

>   };
>   
>   static const struct {
