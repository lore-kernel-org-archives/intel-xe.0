Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BA0606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 08:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz4xwDzE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46EE010E165;
	Tue,  8 Dec 2026 08:53:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DC2F10E4A0;
 Tue,  8 Dec 2026 08:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796720019; x=1828256019;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Hd7eWhQHKvtUohePMREB9S/wol1BBtUjyqeTgL3ukzo=;
 b=Kz4xwDzEzc9G/Yp1xOeiyQfVeIkImWZ+wsxW2SOlXsL2RB8Bf8h4zPP3
 /vJ3JgS5i01Eb1OVVm1Jk5Mmu0M+B/QLapgcj2GuELvgYT1/bLKvh6Wwz
 y35bMhkO2gF3mOuIQ84+AliZd2Sn64rlKIZFE0g56oycDTE5xNJo0DbJ2
 jBd2HwZcHVQNvbhIJzraO6+qklBWc9jGiZ1W8lt6V+ueMHyLl6nZKpzal
 PZk8jMTYYc+ZBdI/i69EGORvCz2JKULKxdnqWseRVpNEi6QnNXEZ0F7cw
 90oww6A5mA8w+4/EkjNaVFQmy6/XoVai1Nqzi6t4XKIoywrcExR4JwjJV w==;
X-CSE-ConnectionGUID: IFuHkaZjQAOUqw90arM5Zw==
X-CSE-MsgGUID: IxMZdWazSnuqmFk4hNJ+Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="409499"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="409499"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:53:38 -0800
X-CSE-ConnectionGUID: gblvELTiQgq4R8RXGjNZGg==
X-CSE-MsgGUID: asfN9uWnSwqaoQ4X13rPGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15522980"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:53:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 00:53:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 00:53:37 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 00:53:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CopiDrcaislk+cXDQlOoPqzdrrxraMR4H3Ifni2EghkNUkNAwCKCKg05icjVtmPIOsvNO5tzrMl81c4A1orLTxWGfzVRK8sW6rGhv5WOkO3sqoCqLLBYXC4h4LlY6N6w48sZJLVvzp0ogC4RuPWt5VOQo0brOWlLFfknL+AWBpi+097DLXnv8h0Hq6YFD6doZX4Lhd4hn2SL4qgpR+QXC8IXznHB/fuJQ+nijAg+VR/NTIONSze8OR2DKZZ2noH7rlhXFEprtG2+9Dzh43hmkbsXVOiyywbeQBbZWPgj0vHztV2ZaIYnmYjWwm+IGAS2uTO0zq8iEGPS5CrnF2tZYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JVwM3X5yVjT1xDNSXC4E+zT3PdxSLvLJjwB2iaLSxKE=;
 b=B4ZYDxcseF3RjilcDEJRfbsCumnXf4N+x6kN7lD3klhDKxNYvF+TDN50rpWSptOBFK4wVgboRPaTikC0Q+nympY8k6NiVbDvfR8xnVIpEEUeD311AXFNx/D17AiKI4RUwCeJKLfc2vj5Cv0b4LFq13SjTZWPu1zRdHaNfn2TXnf/bABWFuWM1ah1OFrWnWFj004ghSDrRkzqG46Hj8v9IXOzBNLhsgt9f3b2QSkIROjKn3iHN2VcrV1U8b3UibX2IqehW2pMfmywUnaFhFkaBzcZ2y1hckwLzz4WhOvUC+4zAosJIiPifU6GQIvLfESY6vOzYza4vB4Q6GLCSmJavA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH7PR11MB6978.namprd11.prod.outlook.com
 (2603:10b6:510:206::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 08:53:33 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:53:33 +0000
Message-ID: <9268ae34-76ca-4883-a944-bbe0e96bf2c4@intel.com>
Date: Tue, 8 Dec 2026 14:23:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/18] drm/i915/display: Rename port sync master/slave
 to primary/secondary
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-2-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-2-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0227.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::8) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH7PR11MB6978:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b7a1cab-5d3a-462b-0b6b-08df5508bcfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|11063799006|4143699003|6133799003|261009223027099003|22082099003|10067099003|261026140227099003|261102123227099003|261028144727099003|56012099006|261021121427099003|261022075727099003|261026121527099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: bWTYEQO7VDdItkAXr/4YLp/Kb54uuRjACRFYzyMj6hPwYXtQSezSqEJItd/mJ19q1pLnbVLa59ODeZ5FINAPMVfrwFYHVoDZqJyv+W4Gy1f2HFSUQMlqQDfqNMO7pOxIv+4/PV///rsJ6YkZamjo+zKo89mVgjGGNBifH4tbHpB6WubNXxqrSOhYnp9pwMB8SYXC9lsuRVcgWRmeVaYjWncLMZg4Y0JcWLkUngzTkti3Q1gAwdwJzq6BUgJEWxGZuS7o9GbBNtNj3ucfEfvpC1FX9Te3KZdTP46TuQmsu22AsBShYwROpQ8joLj2bDWrmOWZSHeLy+3mojVdZ7+q8gPUExdgVs8TvwSUCxKVuOrcmsco/ESof1slV7U8aJ45MLQDpCXqsTDIQUaYRocOqaX5B5L+4MzITb1ApaWSS3O0vB2Jz98Somy9J11QmmTljdL1kYRrAn5xSHyPRdxsateqaZ1rOjvbGHkJkpng5pqmGbhVWmq5HiHM+iLJKKF9med7Jslct66Q9MjCyv0jtu/+aY834bepFfMq2J4bv3UkxCrbcOo/bOu9cjWknTUU/Wg4SgajTIFQbEozBLbIzdWLQppl6qWqlcb3CPPLAXRBeqmVSHCjC7OjheqSEkC3s6isHo6xQmN/CXerOFJob+MjEbXllguPgXOTh0pU7r8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(56012099006)(261021121427099003)(261022075727099003)(261026121527099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Uy9XeDlwYmxwZGN2MXRuVWdvUjQ2dFQ1ZXR6YVlJSDY0YmVwaGloamVGeFZK?=
 =?utf-8?B?ZURjWWU3eG8vK0hRYWRhdkQvMDN4WXU1M2p1U2lCN3hNWjJHVmgwd1BMcXlP?=
 =?utf-8?B?T0RxaXRoOU1MejQrQnJML3BPeG94K3lZUUp2WXlCTnFTVWJPUGZhUUl1b0pk?=
 =?utf-8?B?VnY1Ty81K2FFYXAzeWM5T1dXVmFNVHg5em9OWU5FaVFWZWlyaU1IdVU5RS9v?=
 =?utf-8?B?OEFVNERVbmcwbnBmWWs1bnIvUUxnbk5PcUpGSFFoeUUvM0YrWGt0UGZOU0xF?=
 =?utf-8?B?ZG4zT21KbGk4bzlxeDZXRmZVakZHK2RQdElhTVdrSFVobVRRb2NqMHUvYjZL?=
 =?utf-8?B?SHArNFMzOFVndks2Y3ZrblFMdmZDRXdhd2Jxd01vcGN0U09BWkpmM2xHWFdn?=
 =?utf-8?B?dDlidXRLL1lqUHpzUlcwbW1VMTV4ajdtQThNMWNjWVdEZGVwS3p2alJCVGJl?=
 =?utf-8?B?andVb2pBR2hkaThaS3JLYm5NV0dlOWh2N2R2ZkVvMUppWFJMbGlYSml1N2pl?=
 =?utf-8?B?dmNnekF6MElSd255QTBzK09xRlpSS0dtOG9HektzUmNRSDk3a1VnUVY3WXp5?=
 =?utf-8?B?MmxYU2pGWGI3cWNDMjVsNGdyVXNmZng1OTlIdXk2N09aV0xCbnA1ZStuSjZZ?=
 =?utf-8?B?UkFCSi80eWhTbVZQaXlIYjlzZXlnVUVjOWJCWjhMTWtwWUFoTnZlckpXaGxn?=
 =?utf-8?B?Y1RKaGhTNktYaHJmamZUUVVsbFBXNDJmWVk1L2sxVXA5OUd6eXBlQ21LdFZE?=
 =?utf-8?B?VW8zcmNvRzd2Z2toUnRCcUlRUk56b2FKNmx2TlRSKzhMa1VBVVN1c0ZYM2FL?=
 =?utf-8?B?WExuRFR3QlVwc1BydzlMUVl5QXVJNVNCU0g0Q1l0bzVaRnhGRTFERjQxSUpW?=
 =?utf-8?B?Nmk4dFFJS0dtNGZRcksvUnMrcDNwMWdPZlhHOXkxVWVNem5FMDZ2UG9oNTNh?=
 =?utf-8?B?WCszQ29pYXl4QmczenY1UFhBSHVpbm5WMk00THZMTzd2WTdOSm1zditWaDBO?=
 =?utf-8?B?ekZkb0luaWVESzdlMmVVc0ZjdUdLQWZBNFJ5QkdsbVU5MWFHNkFsQmtLbExn?=
 =?utf-8?B?M2Y2MkJxc1RtTHRmNEFqdWs5NENYUGl5VWNrREVHb01NZU1WVitsREQ3cmti?=
 =?utf-8?B?ZmNUSlR5SW8zbmlxSnM0d3JXMDQ2TytFZFErelYvWU1KRXEwc2srRjRlNmpU?=
 =?utf-8?B?Ny9vSzljb3dLQ0xYZnJGeW8vQ3dUUlN0MGJHZzQ3S2NLWjd2V0t1RXhuSFB2?=
 =?utf-8?B?WHBVRkZJOGRHZ2twOFdFVytWQlMwUktRN2FPa1JJQXE4amxSNnAwa2ptTEx5?=
 =?utf-8?B?SHEybFlBTXhSdjU4UmZ1QzV1bUszQzd2RTY5d0RMLzVKVkliSGxXZjhxTTJo?=
 =?utf-8?B?SzNwQW1XdzBzQ1dJdW9ud1ROaTBjSHBzVWVzRmZ5OFlwVFB6VGNMY0l6Rk5l?=
 =?utf-8?B?Vm5SalVleEg3ZHpQclpFV0Jwdk54Z0V0WXZ5bkJITGhnSDB0ZVFCYkhjRG9v?=
 =?utf-8?B?UVNUb3RYY05DbzZWeitKanBrU2ZSL3VSMzlGWjhkWXlaKzM0ME1OODhRaG81?=
 =?utf-8?B?dVJYTzJTaHh3bGU2R0tzMityNkhpL2dFbXZYc1lSdFVFSTM4bjU1REQ2Zmda?=
 =?utf-8?B?VklpQ29paTZPRytSZTh2Zi9tUTNQeTFGTHFKWUl6WXlOSGx0Z1NWVUdxU083?=
 =?utf-8?B?SkxlOFlta2E0ckZrSUZla2lkU2h4eHRyZlFudUYzNGRINE5zaXdKS1lFeEZx?=
 =?utf-8?B?cnJucFBCU3RpNlUwTmNGRWdMdHJOQm1oK01uMHVDbGlOd1E4ZklMcGhYTk9H?=
 =?utf-8?B?TDdMRTJkZW9QUGl5Q2JSV1pJdkR0RDZWaDRpSkkxdjV3T000TXFEKzZ3LzdB?=
 =?utf-8?B?VFAxVDcyd25yMVVIakdzMlEwTVBxbFFzQlg2ZUhQcDRtZjloMThPeDBXazMw?=
 =?utf-8?B?S3ZMYjFMQmpjRk1yeW81dzdKY0VnOElCY2RFU3lrRGFzYmhwNzdldlJLcXZz?=
 =?utf-8?B?Y0FmRHdjNlJTb3FyQlZySHNXekJGRHdmMjF0OVFaWE5wSUg3OGtqL1FScmhV?=
 =?utf-8?B?dTBCTFBDZWswZzNUdURIbVJHRG4wbHhNdElwSjhBd0lCeU9xekovMkxoRlRW?=
 =?utf-8?B?aWQ5TXkvcGlEc082ZnN5bEFyNUl3U1BjYTUzeHAzQmh4TDlHb3YvVllGWTNY?=
 =?utf-8?B?Tk9neHpFTjBjVzQ5OHZuMS83c1EvQ2ZlWnhtV2laK2xzSTZuYU52RkZNbDZk?=
 =?utf-8?B?OXJJY0lUN3dMeDh5MXB5b2dGM2w5OWR5Tkk2ZGxqL3VrUkcrK0JValdVWFlX?=
 =?utf-8?B?UXYyOW83VE5YYW5lTmIxVWhSaTEzcEtHT2FpcFVDY0xma1o5OWNRakVjTUp0?=
 =?utf-8?Q?3bZSVyYdOgsnn+Tc=3D?=
X-Exchange-RoutingPolicyChecked: d2pmgIncc6qYIMS+lgksheVgw60oLJa+N8c2nxO75s/DJj6wZs8BdQ0hJvjZ3MYpmxZbHqA/jLeNe1Ncermi0HlLyKNGWoV/Wgh966klG0plI6G9FXQW+eYay4uSioEnH7axeOtiskuq2gl18489kVq9HNHEa4PT/wmc44JowC6EY+ttAV2H+64V3O1zF7nk47nk+CLemiOVfp/kJtCrW+B5l4OtZT0jtF6VPI9rvDwY2P99qbVvM53UImK1KYRU/byB7CvsMCBVFK+u22Pzsl+6cV1jqSGtEzjklTJaLaMkvFsmUc1Qa8JUbk5Z2PJtFVPMG1YIFddwOa52LgXUAg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b7a1cab-5d3a-462b-0b6b-08df5508bcfc
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:53:33.0486 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dnknTV7jRiLba1a0XXEX89vtrxsDYgTnwry3TinXaT3/bG8DJecxoY0Y56IbxOerj9eekbT3OjEXEF4wsY1Xh91b31Uvf9jQ0nYDsYszqsw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6978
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
> Use primary/secondary for the transcoder sync state and its helpers,
> in line with the BSpec terminology. Pipelock is going to reuse the
> same state, so do the rename before building on top of it.
>
> No functional change.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_crtc.c     |  2 +-
>   .../drm/i915/display/intel_crtc_state_dump.c  |  6 +-
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 58 +++++++++----------
>   drivers/gpu/drm/i915/display/intel_display.c  | 45 +++++++-------
>   drivers/gpu/drm/i915/display/intel_display.h  |  4 +-
>   .../drm/i915/display/intel_display_types.h    |  8 +--
>   drivers/gpu/drm/i915/display/intel_dp.c       |  6 +-
>   .../drm/i915/display/intel_modeset_setup.c    | 57 +++++++++---------
>   8 files changed, 92 insertions(+), 94 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_crtc.c b/drivers/gpu/drm/i915/display/intel_crtc.c
> index 139c9dae536e..0cc2eb0dc736 100644
> --- a/drivers/gpu/drm/i915/display/intel_crtc.c
> +++ b/drivers/gpu/drm/i915/display/intel_crtc.c
> @@ -185,7 +185,7 @@ void intel_crtc_state_reset(struct intel_crtc_state *crtc_state,
>   	__drm_atomic_helper_crtc_state_init(&crtc_state->uapi, &crtc->base);
>   
>   	crtc_state->cpu_transcoder = INVALID_TRANSCODER;
> -	crtc_state->master_transcoder = INVALID_TRANSCODER;
> +	crtc_state->sync_primary_transcoder = INVALID_TRANSCODER;
>   	crtc_state->hsw_workaround_pipe = INVALID_PIPE;
>   	crtc_state->scaler_state.scaler_id = -1;
>   	crtc_state->mst_master_transcoder = INVALID_TRANSCODER;
> diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> index 57e64dda79c1..89103a298bae 100644
> --- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> +++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> @@ -213,9 +213,9 @@ void intel_crtc_state_dump(const struct intel_crtc_state *pipe_config,
>   	drm_printf(&p, "MST master transcoder: %s\n",
>   		   transcoder_name(pipe_config->mst_master_transcoder));
>   
> -	drm_printf(&p, "port sync: master transcoder: %s, slave transcoder bitmask = 0x%x\n",
> -		   transcoder_name(pipe_config->master_transcoder),
> -		   pipe_config->sync_mode_slaves_mask);
> +	drm_printf(&p, "transcoder sync: primary: %s, secondaries: 0x%x\n",
> +		   transcoder_name(pipe_config->sync_primary_transcoder),
> +		   pipe_config->sync_secondaries_mask);
>   
>   	drm_printf(&p, "joiner: %s, pipes: 0x%x\n",
>   		   intel_crtc_is_joiner_secondary(pipe_config) ? "secondary" :
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index e21c237b39f4..ffd76766e460 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -614,9 +614,9 @@ intel_ddi_transcoder_func_reg_val_get(struct intel_encoder *encoder,
>   	}
>   
>   	if (IS_DISPLAY_VER(display, 8, 10) &&
> -	    crtc_state->master_transcoder != INVALID_TRANSCODER) {
> +	    crtc_state->sync_primary_transcoder != INVALID_TRANSCODER) {
>   		u8 master_select =
> -			bdw_trans_port_sync_master_select(crtc_state->master_transcoder);
> +			bdw_trans_port_sync_master_select(crtc_state->sync_primary_transcoder);
>   
>   		temp |= TRANS_DDI_PORT_SYNC_ENABLE |
>   			TRANS_DDI_PORT_SYNC_MASTER_SELECT(master_select);
> @@ -632,12 +632,12 @@ void intel_ddi_enable_transcoder_func(struct intel_encoder *encoder,
>   	enum transcoder cpu_transcoder = crtc_state->cpu_transcoder;
>   
>   	if (DISPLAY_VER(display) >= 11) {
> -		enum transcoder master_transcoder = crtc_state->master_transcoder;
> +		enum transcoder primary_transcoder = crtc_state->sync_primary_transcoder;
>   		u32 ctl2 = 0;
>   
> -		if (master_transcoder != INVALID_TRANSCODER) {
> +		if (primary_transcoder != INVALID_TRANSCODER) {
>   			u8 master_select =
> -				bdw_trans_port_sync_master_select(master_transcoder);
> +				bdw_trans_port_sync_master_select(primary_transcoder);
>   
>   			ctl2 |= PORT_SYNC_MODE_ENABLE |
>   				PORT_SYNC_MODE_MASTER_SELECT(master_select);
> @@ -2739,7 +2739,7 @@ static void mtl_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   	intel_dp_start_link_train(state, intel_dp, crtc_state);
>   
>   	/* 6.n Set DP_TP_CTL link training to Normal */
> -	if (!is_trans_port_sync_mode(crtc_state))
> +	if (!intel_crtc_in_sync_group(crtc_state))
>   		intel_dp_stop_link_train(intel_dp, crtc_state);
>   
>   	/* 6.o Configure and enable FEC if needed */
> @@ -2889,7 +2889,7 @@ static void tgl_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   	intel_dp_start_link_train(state, intel_dp, crtc_state);
>   
>   	/* 7.k Set DP_TP_CTL link training to Normal */
> -	if (!is_trans_port_sync_mode(crtc_state))
> +	if (!intel_crtc_in_sync_group(crtc_state))
>   		intel_dp_stop_link_train(intel_dp, crtc_state);
>   
>   	/* 7.l Configure and enable FEC if needed */
> @@ -2962,7 +2962,7 @@ static void hsw_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   	intel_dp_sink_set_fec_ready(intel_dp, crtc_state, true);
>   	intel_dp_start_link_train(state, intel_dp, crtc_state);
>   	if ((port != PORT_A || DISPLAY_VER(display) >= 9) &&
> -	    !is_trans_port_sync_mode(crtc_state))
> +	    !intel_crtc_in_sync_group(crtc_state))
>   		intel_dp_stop_link_train(intel_dp, crtc_state);
>   
>   	intel_ddi_enable_fec(encoder, crtc_state);
> @@ -3354,27 +3354,27 @@ static void trans_port_sync_stop_link_train(struct intel_atomic_state *state,
>   	struct drm_connector *conn;
>   	int i;
>   
> -	if (!crtc_state->sync_mode_slaves_mask)
> +	if (!crtc_state->sync_secondaries_mask)
>   		return;
>   
>   	for_each_new_connector_in_state(&state->base, conn, conn_state, i) {
> -		struct intel_encoder *slave_encoder =
> +		struct intel_encoder *secondary_encoder =
>   			to_intel_encoder(conn_state->best_encoder);
> -		struct intel_crtc *slave_crtc = to_intel_crtc(conn_state->crtc);
> -		const struct intel_crtc_state *slave_crtc_state;
> +		struct intel_crtc *secondary_crtc = to_intel_crtc(conn_state->crtc);
> +		const struct intel_crtc_state *secondary_crtc_state;
>   
> -		if (!slave_crtc)
> +		if (!secondary_crtc)
>   			continue;
>   
> -		slave_crtc_state =
> -			intel_atomic_get_new_crtc_state(state, slave_crtc);
> +		secondary_crtc_state =
> +			intel_atomic_get_new_crtc_state(state, secondary_crtc);
>   
> -		if (slave_crtc_state->master_transcoder !=
> +		if (secondary_crtc_state->sync_primary_transcoder !=
>   		    crtc_state->cpu_transcoder)
>   			continue;
>   
> -		intel_dp_stop_link_train(enc_to_intel_dp(slave_encoder),
> -					 slave_crtc_state);
> +		intel_dp_stop_link_train(enc_to_intel_dp(secondary_encoder),
> +					 secondary_crtc_state);
>   	}
>   
>   	usleep_range(200, 400);
> @@ -3989,7 +3989,7 @@ static void bdw_get_trans_port_sync_config(struct intel_crtc_state *crtc_state)
>   		BIT(TRANSCODER_C) | BIT(TRANSCODER_D);
>   	enum transcoder cpu_transcoder;
>   
> -	crtc_state->master_transcoder =
> +	crtc_state->sync_primary_transcoder =
>   		bdw_transcoder_master_readout(display, crtc_state->cpu_transcoder);
>   
>   	for_each_cpu_transcoder_masked(display, cpu_transcoder, transcoders) {
> @@ -4005,14 +4005,14 @@ static void bdw_get_trans_port_sync_config(struct intel_crtc_state *crtc_state)
>   
>   		if (bdw_transcoder_master_readout(display, cpu_transcoder) ==
>   		    crtc_state->cpu_transcoder)
> -			crtc_state->sync_mode_slaves_mask |= BIT(cpu_transcoder);
> +			crtc_state->sync_secondaries_mask |= BIT(cpu_transcoder);
>   
>   		intel_display_power_put(display, power_domain, trans_wakeref);
>   	}
>   
>   	drm_WARN_ON(display->drm,
> -		    crtc_state->master_transcoder != INVALID_TRANSCODER &&
> -		    crtc_state->sync_mode_slaves_mask);
> +		    crtc_state->sync_primary_transcoder != INVALID_TRANSCODER &&
> +		    crtc_state->sync_secondaries_mask);
>   }
>   
>   static void intel_ddi_read_func_ctl_dvi(struct intel_encoder *encoder,
> @@ -4682,17 +4682,17 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   									connector->tile_group->id);
>   
>   	/*
> -	 * EDP Transcoders cannot be ensalved
> -	 * make them a master always when present
> +	 * EDP Transcoders cannot be secondaries
> +	 * make them the primary always when present
>   	 */
>   	if (port_sync_transcoders & BIT(TRANSCODER_EDP))
> -		crtc_state->master_transcoder = TRANSCODER_EDP;
> +		crtc_state->sync_primary_transcoder = TRANSCODER_EDP;
>   	else
> -		crtc_state->master_transcoder = ffs(port_sync_transcoders) - 1;
> +		crtc_state->sync_primary_transcoder = ffs(port_sync_transcoders) - 1;
>   
> -	if (crtc_state->master_transcoder == crtc_state->cpu_transcoder) {
> -		crtc_state->master_transcoder = INVALID_TRANSCODER;
> -		crtc_state->sync_mode_slaves_mask = port_sync_transcoders &
> +	if (crtc_state->sync_primary_transcoder == crtc_state->cpu_transcoder) {
> +		crtc_state->sync_primary_transcoder = INVALID_TRANSCODER;
> +		crtc_state->sync_secondaries_mask = port_sync_transcoders &
>   			~REG_BIT(crtc_state->cpu_transcoder);
>   	}
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 19caae633d29..2839e2e7965c 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -173,23 +173,20 @@ icl_wa_cursorclkgating(struct intel_display *display, enum pipe pipe,
>   		     enable ? CURSOR_GATING_DIS : 0);
>   }
>   
> -static bool
> -is_trans_port_sync_slave(const struct intel_crtc_state *crtc_state)
> +static bool intel_crtc_is_sync_secondary(const struct intel_crtc_state *crtc_state)
>   {
> -	return crtc_state->master_transcoder != INVALID_TRANSCODER;
> +	return crtc_state->sync_primary_transcoder != INVALID_TRANSCODER;
>   }
>   
> -bool
> -is_trans_port_sync_master(const struct intel_crtc_state *crtc_state)
> +bool intel_crtc_is_sync_primary(const struct intel_crtc_state *crtc_state)
>   {
> -	return crtc_state->sync_mode_slaves_mask != 0;
> +	return crtc_state->sync_secondaries_mask != 0;
>   }
>   
> -bool
> -is_trans_port_sync_mode(const struct intel_crtc_state *crtc_state)
> +bool intel_crtc_in_sync_group(const struct intel_crtc_state *crtc_state)
>   {
> -	return is_trans_port_sync_master(crtc_state) ||
> -		is_trans_port_sync_slave(crtc_state);
> +	return intel_crtc_is_sync_primary(crtc_state) ||
> +		intel_crtc_is_sync_secondary(crtc_state);
>   }
>   
>   /*
> @@ -5618,8 +5615,8 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
>   	}
>   	PIPE_CONF_CHECK_DP_VSC_SDP(vsc);
>   
> -	PIPE_CONF_CHECK_X(sync_mode_slaves_mask);
> -	PIPE_CONF_CHECK_I(master_transcoder);
> +	PIPE_CONF_CHECK_X(sync_secondaries_mask);
> +	PIPE_CONF_CHECK_I(sync_primary_transcoder);
>   	PIPE_CONF_CHECK_X(joiner_pipes);
>   
>   	PIPE_CONF_CHECK_BOOL(dsc.config.block_pred_enable);
> @@ -6707,11 +6704,11 @@ int intel_atomic_check(struct drm_device *dev,
>   				intel_crtc_flag_modeset(new_crtc_state);
>   		}
>   
> -		if (is_trans_port_sync_mode(new_crtc_state)) {
> -			u16 trans = new_crtc_state->sync_mode_slaves_mask;
> +		if (intel_crtc_in_sync_group(new_crtc_state)) {
> +			u16 trans = new_crtc_state->sync_secondaries_mask;
>   
> -			if (new_crtc_state->master_transcoder != INVALID_TRANSCODER)
> -				trans |= BIT(new_crtc_state->master_transcoder);
> +			if (new_crtc_state->sync_primary_transcoder != INVALID_TRANSCODER)
> +				trans |= BIT(new_crtc_state->sync_primary_transcoder);
>   
>   			if (intel_cpu_transcoders_need_modeset(state, trans))
>   				intel_crtc_flag_modeset(new_crtc_state);
> @@ -7178,7 +7175,7 @@ static void intel_commit_modeset_disables(struct intel_atomic_state *state)
>   		drm_vblank_work_flush_all(&crtc->base);
>   	}
>   
> -	/* Only disable port sync and MST slaves */
> +	/* Only disable port sync secondaries and MST slaves */
>   	for_each_old_intel_crtc_in_state(state, crtc, old_crtc_state) {
>   		if ((disable_pipes & BIT(crtc->pipe)) == 0)
>   			continue;
> @@ -7186,12 +7183,12 @@ static void intel_commit_modeset_disables(struct intel_atomic_state *state)
>   		if (intel_crtc_is_joiner_secondary(old_crtc_state))
>   			continue;
>   
> -		/* In case of Transcoder port Sync master slave CRTCs can be
> -		 * assigned in any order and we need to make sure that
> -		 * slave CRTCs are disabled first and then master CRTC since
> -		 * Slave vblanks are masked till Master Vblanks.
> +		/* In case of Transcoder port Sync primary and secondary CRTCs
> +		 * can be assigned in any order and we need to make sure that
> +		 * secondary CRTCs are disabled first and then the primary CRTC
> +		 * since secondary vblanks are masked till primary vblanks.
>   		 */
> -		if (!is_trans_port_sync_slave(old_crtc_state) &&
> +		if (!intel_crtc_is_sync_secondary(old_crtc_state) &&
>   		    !intel_dp_mst_is_slave_trans(old_crtc_state))
>   			continue;
>   
> @@ -7331,7 +7328,7 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>   			continue;
>   
>   		if (intel_dp_mst_is_slave_trans(new_crtc_state) ||
> -		    is_trans_port_sync_master(new_crtc_state))
> +		    intel_crtc_is_sync_primary(new_crtc_state))
>   			continue;
>   
>   		modeset_pipes &= ~intel_crtc_joined_pipe_mask(new_crtc_state);
> @@ -7341,7 +7338,7 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>   
>   	/*
>   	 * Then we enable all remaining pipes that depend on other
> -	 * pipes: MST slaves and port sync masters
> +	 * pipes: MST slaves and port sync primaries
>   	 */
>   	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
>   		enum pipe pipe = crtc->pipe;
> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
> index 8bb37dfe47fc..4b31eef229ce 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.h
> +++ b/drivers/gpu/drm/i915/display/intel_display.h
> @@ -364,8 +364,8 @@ enum drm_mode_status
>   intel_cpu_transcoder_mode_valid(struct intel_display *display,
>   				const struct drm_display_mode *mode);
>   enum phy intel_port_to_phy(struct intel_display *display, enum port port);
> -bool is_trans_port_sync_mode(const struct intel_crtc_state *state);
> -bool is_trans_port_sync_master(const struct intel_crtc_state *state);
> +bool intel_crtc_in_sync_group(const struct intel_crtc_state *state);
> +bool intel_crtc_is_sync_primary(const struct intel_crtc_state *state);
>   u8 intel_joiner_valid_primary_pipe_mask(struct intel_display *display, int num_joined_pipes);
>   u8 intel_crtc_joined_pipe_mask(const struct intel_crtc_state *crtc_state);
>   bool intel_crtc_is_joiner_secondary(const struct intel_crtc_state *crtc_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 514ca067e139..4e42c710ead4 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1389,11 +1389,11 @@ struct intel_crtc_state {
>   
>   	bool sdp_split_enable;
>   
> -	/* Pointer to master transcoder in case of tiled displays */
> -	enum transcoder master_transcoder;
> +	/* Primary transcoder this one is synced to, for tiled displays */
> +	enum transcoder sync_primary_transcoder;
>   
> -	/* Bitmask to indicate slaves attached */
> -	u16 sync_mode_slaves_mask;
> +	/* Bitmask of secondary transcoders synced to this one */
> +	u16 sync_secondaries_mask;
>   
>   	/* Only valid on TGL+ */
>   	enum transcoder mst_master_transcoder;
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index ef164a797618..1f8fbcf67b68 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -6963,9 +6963,9 @@ static int intel_modeset_synced_crtcs(struct intel_atomic_state *state,
>   	if (!old_crtc_state->hw.active)
>   		return 0;
>   
> -	transcoders = old_crtc_state->sync_mode_slaves_mask;
> -	if (old_crtc_state->master_transcoder != INVALID_TRANSCODER)
> -		transcoders |= BIT(old_crtc_state->master_transcoder);
> +	transcoders = old_crtc_state->sync_secondaries_mask;
> +	if (old_crtc_state->sync_primary_transcoder != INVALID_TRANSCODER)
> +		transcoders |= BIT(old_crtc_state->sync_primary_transcoder);
>   
>   	return intel_modeset_affected_transcoders(state,
>   						  transcoders);
> diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
> index 6aed88173770..4c594373829b 100644
> --- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
> +++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
> @@ -210,37 +210,38 @@ static u16 get_transcoder_pipes(struct intel_display *display,
>   }
>   
>   /*
> - * Return the port sync master and slave pipes linked to @crtc.
> + * Return the port sync primary and secondary pipes linked to @crtc.
>    * For joiner configs return only the joiner primary pipes.
>    */
>   static void get_portsync_pipes(struct intel_crtc *crtc,
> -			       u16 *master_pipe_mask, u16 *slave_pipes_mask)
> +			       u16 *primary_pipe_mask, u16 *secondary_pipes_mask)
>   {
>   	struct intel_display *display = to_intel_display(crtc);
>   	struct intel_crtc_state *crtc_state =
>   		to_intel_crtc_state(crtc->base.state);
> -	struct intel_crtc *master_crtc;
> -	struct intel_crtc_state *master_crtc_state;
> -	enum transcoder master_transcoder;
> +	struct intel_crtc *primary_crtc;
> +	struct intel_crtc_state *primary_crtc_state;
> +	enum transcoder primary_transcoder;
>   
> -	if (!is_trans_port_sync_mode(crtc_state)) {
> -		*master_pipe_mask = BIT(crtc->pipe);
> -		*slave_pipes_mask = 0;
> +	if (!intel_crtc_in_sync_group(crtc_state)) {
> +		*primary_pipe_mask = BIT(crtc->pipe);
> +		*secondary_pipes_mask = 0;
>   
>   		return;
>   	}
>   
> -	if (is_trans_port_sync_master(crtc_state))
> -		master_transcoder = crtc_state->cpu_transcoder;
> +	if (intel_crtc_is_sync_primary(crtc_state))
> +		primary_transcoder = crtc_state->cpu_transcoder;
>   	else
> -		master_transcoder = crtc_state->master_transcoder;
> +		primary_transcoder = crtc_state->sync_primary_transcoder;
>   
> -	*master_pipe_mask = get_transcoder_pipes(display, BIT(master_transcoder));
> -	drm_WARN_ON(display->drm, !is_power_of_2(*master_pipe_mask));
> +	*primary_pipe_mask = get_transcoder_pipes(display, BIT(primary_transcoder));
> +	drm_WARN_ON(display->drm, !is_power_of_2(*primary_pipe_mask));
>   
> -	master_crtc = intel_crtc_for_pipe(display, ffs(*master_pipe_mask) - 1);
> -	master_crtc_state = to_intel_crtc_state(master_crtc->base.state);
> -	*slave_pipes_mask = get_transcoder_pipes(display, master_crtc_state->sync_mode_slaves_mask);
> +	primary_crtc = intel_crtc_for_pipe(display, ffs(*primary_pipe_mask) - 1);
> +	primary_crtc_state = to_intel_crtc_state(primary_crtc->base.state);
> +	*secondary_pipes_mask = get_transcoder_pipes(display,
> +						     primary_crtc_state->sync_secondaries_mask);
>   }
>   
>   static u16 get_joiner_secondary_pipes(struct intel_display *display, u16 primary_pipes_mask)
> @@ -263,34 +264,34 @@ static void intel_crtc_disable_noatomic(struct intel_crtc *crtc,
>   {
>   	struct intel_display *display = to_intel_display(crtc);
>   	struct intel_crtc *temp_crtc;
> -	u16 portsync_master_mask;
> -	u16 portsync_slaves_mask;
> +	u16 portsync_primary_mask;
> +	u16 portsync_secondaries_mask;
>   	u16 joiner_secondaries_mask;
>   
>   	/* TODO: Add support for MST */
> -	get_portsync_pipes(crtc, &portsync_master_mask, &portsync_slaves_mask);
> +	get_portsync_pipes(crtc, &portsync_primary_mask, &portsync_secondaries_mask);
>   	joiner_secondaries_mask = get_joiner_secondary_pipes(display,
> -							     portsync_master_mask |
> -							     portsync_slaves_mask);
> +							     portsync_primary_mask |
> +							     portsync_secondaries_mask);
>   
>   	drm_WARN_ON(display->drm,
> -		    portsync_master_mask & portsync_slaves_mask ||
> -		    portsync_master_mask & joiner_secondaries_mask ||
> -		    portsync_slaves_mask & joiner_secondaries_mask);
> +		    portsync_primary_mask & portsync_secondaries_mask ||
> +		    portsync_primary_mask & joiner_secondaries_mask ||
> +		    portsync_secondaries_mask & joiner_secondaries_mask);
>   
>   	for_each_intel_crtc_in_pipe_mask(display, temp_crtc, joiner_secondaries_mask)
>   		intel_crtc_disable_noatomic_begin(temp_crtc, ctx);
>   
> -	for_each_intel_crtc_in_pipe_mask(display, temp_crtc, portsync_slaves_mask)
> +	for_each_intel_crtc_in_pipe_mask(display, temp_crtc, portsync_secondaries_mask)
>   		intel_crtc_disable_noatomic_begin(temp_crtc, ctx);
>   
> -	for_each_intel_crtc_in_pipe_mask(display, temp_crtc, portsync_master_mask)
> +	for_each_intel_crtc_in_pipe_mask(display, temp_crtc, portsync_primary_mask)
>   		intel_crtc_disable_noatomic_begin(temp_crtc, ctx);
>   
>   	for_each_intel_crtc_in_pipe_mask(display, temp_crtc,
>   					 joiner_secondaries_mask |
> -					 portsync_slaves_mask |
> -					 portsync_master_mask)
> +					 portsync_secondaries_mask |
> +					 portsync_primary_mask)
>   		intel_crtc_disable_noatomic_complete(temp_crtc);
>   }
>   
