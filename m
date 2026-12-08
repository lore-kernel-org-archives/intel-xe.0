Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74060606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZHx3GDKv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39A9C10F8DD;
	Tue,  8 Dec 2026 10:07:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3135110F8DD
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724454; x=1828260454;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=JB2YhUm7J05FyZMuXnK2NIyu+TtIiGzQJWtZJroCPqE=;
 b=ZHx3GDKvz0q9fu9TFZzq+eNbIv5yawcvscBSMja9LszGmE6htGX12/kU
 Hy+D/Incik0Pu219MmklvbB0ERnGVdv1Rg/M+14noO45g8yqaBkqsZwRz
 lxJO3NjEEaruRWlOAqx7H/mIDlyGuJh7xYvco7S22ju+Lbg3XotirgSt5
 5lSwwOB/TqYQYL7wHQ1HuCf6DjNdM5vMxEwqJOF8vv/424sHCyCaHs4ky
 5m5ozHX98qCMAOfyfIM9ncCesRvGLsbImw3VYUj9/evjaWvVEgJZ9Ebef
 a0kNlJ/Vwm9tdmPssbR7Wh8qTjgIwBw/s86vTJMYUmtTe7WIyQgMjmauC w==;
X-CSE-ConnectionGUID: iCMwGzYPSSanRpv+StgC5g==
X-CSE-MsgGUID: JX9Ejzi9QviR3bYiTTDjlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5668999"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5668999"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:34 -0800
X-CSE-ConnectionGUID: 0y/4hLkZRfmAdlfU/cubkw==
X-CSE-MsgGUID: ItUSyek8SrCwpLqTwRrYcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15235265"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:34 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:33 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:33 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.24) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cvRyXeR6R1Ir4csrBbhwmQbm+5jNQL0HdJT8Tp9bge64i5908aewbGmxWrRqs0wRTytBy+6kfgfIFIOVIHXGDnw5PsbGbyDmdwASGokOVg8X6QkY+Ad9sjimB4f6YHCC03GO19WcBrqu6HuX/eoWtUb52SxAxoWatRY0cmGNQfTilcH95jz3/HmTyOLO9K0d9Wp0UU91xoJbZ59wVAm8XN+0G5K35mBpYOiAXg+tRhzpVEYHigd9SjAXpNApMZhXkPkZZFFQG2kUHRKf8FcxI9gBSBa+lDIcLaYkELtwpppw8Orr9N9AnVHHkd31gAZ+AFUhur6+WKSENU59YOwAWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JB2YhUm7J05FyZMuXnK2NIyu+TtIiGzQJWtZJroCPqE=;
 b=RyVV6j+IMJZM/d3cb0VWxPRwP2jYfbaX28naqt7Web4jQN8Axf5THnmfVQrK8pqWeMICQy6XGMW5vmvFRZBom5ZXm+wS8LrwKZKtq5YdPNtR6VchAT9MAIEUi/J1eZaXJwLeVCpbYI5m0iYhDpIxA+WDfK6pwlusIIoS6lnkCiEIjfCozK69sj3jMs1G5vG+sVYEoD4BBYq5t47JthCNoqog6hcVMOF6EVuLOKPJOw5xAmJOs2NW0FgdOhFkb/MSdSHE5Vyq7wQ/QkWcgagTicyCKWN5C+QAEvM00U7YX5X8WKPVAh5zHxBSiMXGjbiB6EG33o7oGSwnQuLUUq3Wnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:31 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:31 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 01/12] drm/xe/pf: Introduce VGPU Profile
Date: Tue,  8 Dec 2026 11:07:04 +0100
Message-Id: <20261208100715.967706-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR01CA0001.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::6) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 2dba05ce-560a-4a8f-b09c-08df5513129b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009221227099003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: RzXkAii5yBX/RCbYD7PqNvgFZPjUl3klbe8EakL8PdZ3GgmsKgI2Z7+FikcwmGMoTLthFmTLoF/XKeLknCsTw4OAPgkWb01Cx1pMBd1I821HtfBECWAjjAvjVeoRqyEWm+tL0du2sChsye7cz9h5GP/FnmUXJUpsRii+4jBeKD1BZGuu9ihzlFnJklMhaha/7D29ZXbrxb9uMGV3tGUTtCsQz38W98gp3JEVH17/vdNKDDbtiDJOSrePH1ikEA+Y7zaw0/JOVXHt3nJsGFWmCEVlCVzlEMBDjYJVC7bRev/iGchuiaFY3u/PDj0RLUhaQiTKG3IfPXOKywuH0Ent8TCqKwyCxS6ELIyNAV6tS+/sLDHNMo3euaSy/cVOmML+80Kkt8C1/zJXtVLZItZge/vvSuSuYuC1OaRLgJAQEPue5xzyyEU9/qX2B66+/xJW+5M0yYdIaW2ugGzI+8MaY2fduvCEHlDKGDWIbNC+5V7z2J1jkoVgC+JEyZM7FMflzPlvt4YkKHLGt86SHCtphjYKsfakgl9dErF40kGiXjRvnuoyazh5w+OTjXxqUzcHR/Hisz3TOVp00kSNVXzaU5MqaqcVrPYDqGujoIj77eh/QejlNz1Guliaodf+Yg2dHpTxMx3dr7joq3lv47a6C51psqxA9wjHxE5CDPy/9t0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THFzUnZLVEJzcnR6eFhlYWtHeVlnODZTSXcvSU5PSHUvcmd5VS9LUGRGdXRp?=
 =?utf-8?B?elBCTDdDb3ZwMUhiazVRQ01xTFpDRnRuWjZLeGxrM0ZJYlI0VVMzd0lFaGdS?=
 =?utf-8?B?ZVl0VVpzMnhhQUVTcmg2a0R0RWlhR0d5Q29yRUJCdy94d3Yrb2JtS0Y1OVIw?=
 =?utf-8?B?ODRmN09NTG44UEhyVlVvbEFPMWI2QXFjREZZTkJNc1VxYWRnZzk2TnUrRW5v?=
 =?utf-8?B?aHd4dzdjWHFseVlNbzd3T3BaMTMrOEVUeTFMQlJyWVBlc2Mrd1RvM3dyeUdz?=
 =?utf-8?B?YkR6c3VwVDlSR3BwSjRrd1lwVUx0UGEwc0NRbGs4K0h3TkNBVTArTjBXbExT?=
 =?utf-8?B?QUJndEhkc3dKSXhDWExjU0VqSzNHWUhLQnNzWEFQN3JnU1RDakptd1BZdGhT?=
 =?utf-8?B?Ry9henFIZFNhSDh1cys4U2U0TnExNTNxa0s4OUhFMHpucDFRUURxOTJBemNx?=
 =?utf-8?B?UGNtb0hYbER1QWRsUWhiT24wM25YYjRld29QZElsUy9yc0VDMEVkZThURG1C?=
 =?utf-8?B?OU1EUDBlUTlWLzVhOWRxNTJGOUUyZUc0SmR3N3AwZ3hXN1NWeVZvZFRCSDVm?=
 =?utf-8?B?WG9WRG1hczJzWTFKWW9XQzJuaUlXL0ZzaGU1YTY2Tlc5YTIzeXlJOTBLVXFR?=
 =?utf-8?B?emdTZXVOb0hTcTYvdXpoQXczNlBWVU84QlZFY0l6S3paT0hHSmZDUzFCNHYx?=
 =?utf-8?B?MEg0UVBEWVY4TUNzT010S1hxem10SjBOOUdHdi9peTFLZCtLc1JDZ3JrTzRr?=
 =?utf-8?B?T3FWZjgvcTN5VUErc3BjSkpuMmdqTkxmbmVFcnJnMjhkT0FWZndDRVZVRTNL?=
 =?utf-8?B?RHB2NTBDcENVeXY5djJyNTZqcjhaKytTK3ZMeXhHbTA1ampIbjJyUG83Vmdr?=
 =?utf-8?B?MUhLbldNWndtVy9vS0hiM0NCUkd2bFFxMTBXNE9YdHdaZlNmWGtkQkVhYzVS?=
 =?utf-8?B?UjRleFpyY0YwaXl6SzQrZ01NNjVVOUI1NW5yY3FQMGRmaVJEU1RjSDE1WmlK?=
 =?utf-8?B?dzIwd2hvMUhyOHRRVWNFY2JqMks2SHU4REJMbFNCc3dISmxJbHNyVmtvZ0kr?=
 =?utf-8?B?U2Jrc3NvWnR0U3dvbEVrWHdGVzhNRlUvVm44V1ZMVGpHbktqUUZXazBxVEc0?=
 =?utf-8?B?UndYVVBOTXphS2UyRy9hYkhjWFBVTlhCYzZjRkR5L2FSbWZscElRSkx1TmhG?=
 =?utf-8?B?cVpka0lvRlJ2Zmdsb2dKV1dTTXpRUjlMWXFkR0NDTUJMREtPejZ0d0J0SzBl?=
 =?utf-8?B?SWVDQS9UVFJabGdKcjFNcTV3aGxvOUJoUW5KZHlIRWx6MkpHendtcWh3MHpn?=
 =?utf-8?B?SWtSOTdRejkzWVlycWs4MC9Nd3hVSDBqVHAvVldWMUtZU2tTanpBUjdVUmkw?=
 =?utf-8?B?c05WRXJZeU55emQ2cjRhbUE2QTM0TC8vZWlnS21PYTlYTjlqTEcvNkhvZlRW?=
 =?utf-8?B?S0tnd2VsWURGZFdGSjN2N3A5UVAybzA4eThjRU9UWFBYVXJMWUJJRGlmUXQ4?=
 =?utf-8?B?cEZNNjhJRmRZb2RvN2tEalJKYlVEU3p5Ui81b3JxZmRmSDRvVDhIMXYyY1RX?=
 =?utf-8?B?NmhOMkQ0VWdtbUtGdWw5VVlqaFFnb3ZnUmdzV3FTREgwU1VkNGhLWnh6MVRF?=
 =?utf-8?B?QWh3YUhua3lzRi9KNXlUM29wdDJaa3l6aFlNcHRQa2xvMWlJcnNhcGptUUc5?=
 =?utf-8?B?cTNDL2dwRUU3RERkZzR0RFJLb1JaZ3U1VFRWQ25Pb0IySi9LckJaSCtwUmxT?=
 =?utf-8?B?WVRzbnI1TGFLTzRiTmEyMWNTamJ5WlRSZ0RsVXNDVnhvaDduaVBnalhTdGVS?=
 =?utf-8?B?bSthL3Q2VU9zaFozaWoyQmt5aVJNNHlleHRsQUdZWFJiU3dqdFhzbTh4U2dK?=
 =?utf-8?B?elRKaWhGSTdPVC90Y0g2NFE3MkIwd1BWNi9kRlBMUDhhOUM1aDZQNEFNTEUv?=
 =?utf-8?B?bzFpOU5DUUlNV1B6YVpWSFhjTzBLT0J1MC9kVWRNQ2tYMjhPa0M1MzlqY0RY?=
 =?utf-8?B?eTY0R1ZRN09wbFVGZld6ZFVNV0JtTVhGM3gyckVoYWdWRzVoYzZUNGJ4dGxt?=
 =?utf-8?B?MHlDTnpIN2twVGI3MWNnbk1Tb2pMSUtsUThJeDZrMk9ibWJoSVFzOC9SNmkr?=
 =?utf-8?B?ZHFyMzR6ZWszN1VFRVpHZGNZN2MvVlF6YjE4WkFuTldTRE1LUDhVWHdkM3Bs?=
 =?utf-8?B?eUNwdUtjRHAwRmJubTdjMjIzZjRqSnlPamQraGg3a0Y4MXVuMjNHR3VuTDR3?=
 =?utf-8?B?d2tZTEV4d2g1dTlYNk9lWDVPakVMVEpZSEhjaGd3cmZjTTI3RVBCZEp3OUha?=
 =?utf-8?B?R2JtaDdsbU5PVHdFbWUzSkhrR01zMHBrc0dYQVVpTGdWWFlLWWFFc2wyeVRI?=
 =?utf-8?Q?NPPst28PYMbrhWK4=3D?=
X-Exchange-RoutingPolicyChecked: NOTWAgVo9h49xu8w1DqItrSYeGfsiQM+Vr5YQs6FNYQkGtn/tDm4rtyMcHWByemkvbg3apLoITPAme9gG6W+QZLNPOualjqhNQSTxT6/xBdvjRXY30i3xFRF8L4zz9TOSVD2Dj+wI1wecHCHhiAPN7lIZv8fyM9eGT0CI2umKckoGOcdoyzGEFoDpS2pEhpa+uzUKsnV75YaYn4iQr/GJS7GZUI4B0fT7IxIczzwgch+DfDNOi2zE5+8sI+9EMWWPV2UzNwEoYtTT03xrDsVRwCGH6ZxujLoIbW51w42GE6WJuDisnxGRllqnkwkY/NQsRCfUDJslSM08iZnFvwT2A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dba05ce-560a-4a8f-b09c-08df5513129b
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:31.6293 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Wahs26ZGuj+0Q1XvpqlTzzqIZyzwzGfWJC1F/5/SVTTvST5AP2NYPMxC5WixQAKFUtnATUg3aJ9gfNBxM9t5yu3DB7szu0NDAlPKfmitF8=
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

The VGPU Profile declares the possible usage of the underlying SR-IOV
capable hardware for the specific workloads that would meet expected
performance. Start adding necessary functions and structures to allow
management of those VGPU profiles. Actual VGPU Profile definitions will
be provided later.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/xe_sriov_pf.c              |   5 +
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     | 224 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |  22 ++
 .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |  73 ++++++
 drivers/gpu/drm/xe/xe_sriov_pf_types.h        |   4 +
 6 files changed, 329 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356cc..658b21df45fb8 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -200,6 +200,7 @@ xe-$(CONFIG_PCI_IOV) += \
 	xe_sriov_pf_control.o \
 	xe_sriov_pf_debugfs.o \
 	xe_sriov_pf_migration.o \
+	xe_sriov_pf_profiles.o \
 	xe_sriov_pf_provision.o \
 	xe_sriov_pf_service.o \
 	xe_sriov_pf_sysfs.o \
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.c b/drivers/gpu/drm/xe/xe_sriov_pf.c
index ce0db26203ec7..d87aeea406864 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf.c
@@ -16,6 +16,7 @@
 #include "xe_sriov_pf.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_migration.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_service.h"
 #include "xe_sriov_pf_sysfs.h"
 #include "xe_sriov_printk.h"
@@ -106,6 +107,10 @@ int xe_sriov_pf_init_early(struct xe_device *xe)
 	if (err)
 		return err;
 
+	err = xe_sriov_pf_profiles_init(xe);
+	if (err)
+		return err;
+
 	xe_guard_init(&xe->sriov.pf.guard_vfs_enabling, "vfs_enabling");
 
 	xe_sriov_pf_service_init(xe);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
new file mode 100644
index 0000000000000..60df62f299bcf
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -0,0 +1,224 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <drm/drm_managed.h>
+
+#include "xe_assert.h"
+#include "xe_device.h"
+#include "xe_sriov.h"
+#include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_profiles.h"
+#include "xe_sriov_printk.h"
+
+/**
+ * DOC: VGPU Profile
+ *
+ * The VGPU Profile declares the possible usage of the underlying SR-IOV capable
+ * hardware for the specific workloads that would meet expected performance.
+ *
+ * The definition of each VGPU Profile includes at least:
+ *
+ *  * name of the profile
+ *  * number of supported VFs
+ *  * configuration details for the PF
+ *  * configuration details for each VF
+ *
+ * While most of the PF and VFs configuration tuning could be done manually
+ * using already exposed sriov_admin sysfs attributes, some of the parameters
+ * might be either assigned by the PF in suboptimal way or are not available
+ * over the sysfs at all, but require debugfs tweaks instead.
+ *
+ * The VGPU PF configuration includes, if applicable:
+ *
+ *  * execution quantum,
+ *  * preemption timeout,
+ *  * scheduling priority.
+ *
+ * Similarly, the VGPU VFs configuration includes, if applicable:
+ *
+ *  * execution quantum,
+ *  * preemption timeout,
+ *  * scheduling priority,
+ *  * GGTT size (on each tile),
+ *  * VRAM size (total, split evenly between tiles),
+ *  * GuC context and doorbells.
+ *
+ * Each VGPU Profile definition is associated with one or more PCI device IDs
+ * of the PF, so only profiles compatible with the given device can be selected.
+ */
+
+static void vgpu_profile_fini(struct xe_vgpu_profile *profile)
+{
+	kfree(profile->name);
+	kfree(profile->desc);
+	kfree(profile->devids);
+	list_del(&profile->link);
+}
+
+static void vgpu_profile_free(struct xe_vgpu_profile *profile)
+{
+	vgpu_profile_fini(profile);
+	kfree(profile);
+}
+
+static struct xe_vgpu_profile *find_profile(const struct list_head *head, const char *name)
+{
+	struct xe_vgpu_profile *profile;
+
+	list_for_each_entry(profile, head, link) {
+		if (sysfs_streq(name, profile->name))
+			return profile;
+	}
+
+	return NULL;
+}
+
+static void delete_profiles(struct list_head *head)
+{
+	struct xe_vgpu_profile *profile, *next;
+
+	list_for_each_entry_safe(profile, next, head, link)
+		vgpu_profile_free(profile);
+}
+
+static unsigned int pf_num_profiles(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
+}
+
+static void pf_delete_profiles(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	delete_profiles(&xe->sriov.pf.profiles.profiles);
+
+	xe_assert(xe, !pf_num_profiles(xe));
+}
+
+static void action_pf_profiles_fini(struct drm_device *drm, void *arg)
+{
+	struct xe_device *xe = arg;
+
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	pf_delete_profiles(xe);
+}
+
+/**
+ * xe_sriov_pf_profiles_init() - Initialize VGPU Profile Manager.
+ * @xe: the PF &xe_device
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_sriov_pf_profiles_init(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	INIT_LIST_HEAD(&xe->sriov.pf.profiles.profiles);
+
+	return drmm_add_action_or_reset(&xe->drm, action_pf_profiles_fini, xe);
+}
+
+/**
+ * xe_sriov_pf_profiles_enum_locked() - Enumerate available VGPU profiles.
+ * @xe: the PF &xe_device
+ * @names: array where to store VGPU profile names
+ * @size: size of the @names array
+ *
+ * Only up to @size names will be stored in the @names array.
+ * Note: The caller must hold the master PF mutex.
+ *
+ * Return: number of the available VGPU profiles.
+ */
+size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size)
+{
+	const struct list_head *head = &xe->sriov.pf.profiles.profiles;
+	struct xe_vgpu_profile *profile;
+	size_t ret = 0;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	list_for_each_entry(profile, head, link) {
+		if (ret < size)
+			names[ret] = profile->name;
+		ret++;
+	}
+
+	return ret;
+}
+
+/**
+ * xe_sriov_pf_profiles_find_locked() - Find the VGPU profile.
+ * @xe: the PF &xe_device
+ * @name: name of the VGPU profile to find
+ *
+ * Note: The caller must hold the master PF mutex.
+ *
+ * Return: the VGPU Profile definition or NULL if not found.
+ */
+const struct xe_vgpu_profile *xe_sriov_pf_profiles_find_locked(struct xe_device *xe,
+							       const char *name)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	return find_profile(&xe->sriov.pf.profiles.profiles, name);
+}
+
+static void vgpu_profile_print(const struct xe_vgpu_profile *profile,
+			       struct drm_printer *p)
+{
+	unsigned int n;
+
+	drm_printf(p, "Name: %s\n", profile->name);
+	drm_printf(p, "Description: %s\n",
+		   profile->desc && *profile->desc ? profile->desc : "(none)");
+	drm_puts(p, "Device IDs:");
+	for (n = 0; n < profile->num_devids; n++)
+		drm_printf(p, " %#06x", profile->devids[n]);
+	drm_puts(p, "\n");
+	drm_printf(p, "Number of VFs: %u\n", profile->num_vfs);
+	drm_printf(p, "PF configuration: EQ %u%s, PT %u%s, PRIORITY %u%s\n",
+		   profile->pf.eq, xe_sriov_pf_exec_quantum_unit(profile->pf.eq),
+		   profile->pf.pt, xe_sriov_pf_preempt_timeout_unit(profile->pf.pt),
+		   profile->pf.priority, xe_sriov_pf_sched_priority_unit(profile->pf.priority));
+	drm_printf(p, "VF configuration: EQ %u%s, PT %u%s, PRIORITY %u%s\n",
+		   profile->vf.eq, xe_sriov_pf_exec_quantum_unit(profile->vf.eq),
+		   profile->vf.pt, xe_sriov_pf_preempt_timeout_unit(profile->vf.pt),
+		   profile->vf.priority, xe_sriov_pf_sched_priority_unit(profile->vf.priority));
+	drm_printf(p, "VF resources: CTXs %u, DBs %u, GGTT %llu%s, VRAM %llu%s\n",
+		   profile->vf.num_ctxs,
+		   profile->vf.num_dbs,
+		   profile->vf.ggtt_size / SZ_1K,
+		   profile->vf.ggtt_size ? "KiB per tile" : "(invalid)",
+		   profile->vf.vram_size / SZ_1M,
+		   profile->vf.vram_size ? "MiB total" : "(none)");
+}
+
+/**
+ * xe_sriov_pf_profiles_print() - Print details about available profiles.
+ * @xe: the PF &xe_device
+ * @p: the &drm_printer
+ *
+ * This function is for PF use only.
+ */
+void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p)
+{
+	const struct list_head *head = &xe->sriov.pf.profiles.profiles;
+	struct xe_vgpu_profile *profile;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	drm_printf(p, "Number of profiles: %u\n", pf_num_profiles(xe));
+	list_for_each_entry(profile, head, link) {
+		drm_puts(p, "----\n");
+		vgpu_profile_print(profile, p);
+	}
+}
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
new file mode 100644
index 0000000000000..680c584f9ff4d
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_SRIOV_PF_PROFILES_H_
+#define _XE_SRIOV_PF_PROFILES_H_
+
+#include <linux/types.h>
+
+struct drm_printer;
+struct xe_device;
+struct xe_vgpu_profile;
+
+int xe_sriov_pf_profiles_init(struct xe_device *xe);
+void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
+
+size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size);
+const struct xe_vgpu_profile *xe_sriov_pf_profiles_find_locked(struct xe_device *xe,
+							       const char *name);
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
new file mode 100644
index 0000000000000..77cdcf85e5222
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
@@ -0,0 +1,73 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_SRIOV_PF_PROFILES_TYPES_H_
+#define _XE_SRIOV_PF_PROFILES_TYPES_H_
+
+#include <linux/types.h>
+
+/**
+ * struct xe_vgpu_profile - VGPU Profile definition
+ */
+struct xe_vgpu_profile {
+	/** @name: short name of the profile, can't contain spaces */
+	char *name;
+
+	/** @desc: full description of this profile */
+	char *desc;
+
+	/** @devids: PCI device IDs of the PF for which this profile is applicable */
+	u16 *devids;
+
+	/** @num_devids: number of entries in @devids */
+	unsigned int num_devids;
+
+	/** @num_vfs: number of VFs supported by this profile */
+	u16 num_vfs;
+
+	/** @pf: VGPU PF config */
+	struct xe_vgpu_pf_config {
+		/** @pf.eq: PF execution quantum */
+		u32 eq;
+		/** @pf.pt: PF preemption timeout */
+		u32 pt;
+		/** @pf.priority: PF scheduling priority */
+		u32 priority;
+	} pf;
+
+	/** @vf: VGPU VFs config */
+	struct xe_vgpu_vf_config {
+		/** @vf.eq: execution quantum assigned for each VF */
+		u32 eq;
+		/** @vf.pt: preemption timeout assigned for each VF */
+		u32 pt;
+		/** @vf.priority: scheduling priority assigned for each VF */
+		u32 priority;
+		/** @vf.ggtt_size: GGTT size assigned per VF on each tile */
+		u64 ggtt_size;
+		/**
+		 * @vf.vram_size: total VRAM size (if applicable) assigned per VF,
+		 * split evenly between tiles
+		 */
+		u64 vram_size;
+		/** @vf.num_ctxs: number of GuC context IDs assigned per VF */
+		u32 num_ctxs;
+		/** @vf.num_dbs: number of GuC doorbells IDs assigned per VF */
+		u32 num_dbs;
+	} vf;
+
+	/** @link: list link */
+	struct list_head link;
+};
+
+/**
+ * struct xe_sriov_pf_profiles - PF VGPU profiles management
+ */
+struct xe_sriov_pf_profiles {
+	/** @profiles: list of known VGPU profiles */
+	struct list_head profiles;
+};
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_types.h
index b0253e1ae5da4..b9a780ea4960d 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_types.h
@@ -11,6 +11,7 @@
 
 #include "xe_guard.h"
 #include "xe_sriov_pf_migration_types.h"
+#include "xe_sriov_pf_profiles_types.h"
 #include "xe_sriov_pf_provision_types.h"
 #include "xe_sriov_pf_service_types.h"
 
@@ -48,6 +49,9 @@ struct xe_device_pf {
 	/** @master_lock: protects all VFs configurations across GTs */
 	struct mutex master_lock;
 
+	/** @profiles: VGPU profiles management. */
+	struct xe_sriov_pf_profiles profiles;
+
 	/** @provision: device level provisioning data. */
 	struct xe_sriov_pf_provision provision;
 
-- 
2.34.1

