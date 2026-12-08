Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6B0606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nkKLaCWg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B7C710FA9F;
	Tue,  8 Dec 2026 13:45:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 217FF10FAAE
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 13:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796737533; x=1828273533;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FKyKYKpVS9lR8rkTawGEU6moVqlZDMfVYmZQ4E45P+Q=;
 b=nkKLaCWgpL+eeHnKWeRdmfBLd6yKd+ar7s4bfBjDCXpxiiHZ9lPVfwqL
 xbFCtUod4tz6iIHy3WbDcxcqawXMq+7kRlWfVNCTa9RvMJWY8QEHV+QW7
 9a8scUHjYNsI6XGDiIj4rBuZVUjKYNWK3MV9IDn5zw0PtW5JwfyNthOEF
 WmbQMRvauJi0IeQcnrV0wB08sxETcczud/pTA5zl9dQbRkdpYpLzWM0Vv
 JiU9t9fXQcEBq7/cFhyEcbyzQ4tWzEHtWmI5dkyGTMiuQ7lNGvzqRGhT6
 yTYX5S5krIJ5tORjv6DbJiL9MhgXzYjjhCTcDSilONtWq1vOSYvDep/mN w==;
X-CSE-ConnectionGUID: cIX5l2e5TyupYSm9QmVNnA==
X-CSE-MsgGUID: RUxRVwgRT8KMoumcjv/3cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5689340"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5689340"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:45:32 -0800
X-CSE-ConnectionGUID: iIyIPmVhR2i36Mdj/2GgGg==
X-CSE-MsgGUID: PuVEhlZdQuSI+cnLdsNfzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15383756"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:45:33 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:45:32 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:45:32 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.35)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:45:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ClMECim6i00I8p0bzhlyEb/B/qeLIsCBA4PNbSsRn2ZlRnK8W+4j3RqrWry018GHBc1oXuw7owI+ddN4qFmSfGV4RXGC5Xniz62uJiygiQnT2mBIRJBPMDiRMaOPVyyV73kiqfUlRbN6OdKYL4FalDcmN3Yr2vK9LbH7RWUb0vjUBNIaH38RAiW5+qGrSwo8WDJCFunzZ4EXu+fJ3zslnJl5HdSMUaLN/dXNX54XyJKf/4jjOz11360qKqHnGWotkLBvYVbf/T2JQ0Fl2aPJwrS3ur9KhKPlyKtLFptlXeBcyHc37wIXDJKe5J46buXAW1OnvT9la4WHVCmTeGIieA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKyKYKpVS9lR8rkTawGEU6moVqlZDMfVYmZQ4E45P+Q=;
 b=opx/LxP7VhHGduryCs1eCoNkty48S2CqC8roxiVVp3Y6iiKyBhAY3wnxboHL2cKXErl8gwMzsHSxWONyf38tvcVMWQuaXmUcMBtOrDzr/gfa6gutJaBwOCk1ua9VzcX7L2QcIHV/kI4V3p1aiAlxOjYYkAjEwzCGHJLHHGknlR0ajbr3KXetHo8jeYvC9qKpXhl7QIiBVBLcXSC0Ab0pBE68+lVXzIkuhSkqd0vALMJvVQ8pbvYWN9zX0YQROCW/CMtsZCcIMMohd+IwXFJ27QBd1iiz6eRrms7seSaY0XG6m/sDtzHuL7B7w/6CLLwOgE7UW7XH3Fy2nPxLbnQD2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CH3PR11MB8316.namprd11.prod.outlook.com
 (2603:10b6:610:17b::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 13:45:25 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:45:24 +0000
Message-ID: <4180b062-ac2f-4e93-9a18-ea616b01c7ba@intel.com>
Date: Tue, 8 Dec 2026 19:15:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/15] drm/xe/vsec: Add the PMT telemetry samples per GUID
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-24-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-24-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0P287CA0001.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:d9::6) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CH3PR11MB8316:EE_
X-MS-Office365-Filtering-Correlation-Id: 7bf66654-0c0a-41aa-11c3-08df5531824f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|56012099006|4143699003|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022115727099003|261026121527099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: s+0X0FDY/cAb8QZ3XBLfhCr8j81Ma0eOFCL59lbuIvGpufeM6NRtyK2jA5DrvpZaNDeguWWpagvIlwFq6Lqi6uIbQrdsIMBWHe2Wfw+zopbHoXDSLqlDhIs506OH9//ZmmZT0deuw/fiutxeWy1lnQD/yhkfZHeVzeyShgyUWX+9/gMT/fPCdYyLwl/uyWFczw7ATHcJPqEgzro3Qky4NK1nmw4QongWXbQXophl78ipzwTtz3uTFTStUTy4RHk2NjXmtrzztUowqtucHCsHb/ha7ykmU5ZEvgTug7VyL2buCtjsuXuWkwVeve0vzuTxAX7OAp0ShQJa7QOHIAiueJbgUMQpIxNalND5KZuBLv/4Ozz8yso6K3iUsUSSphQunwzeFtaxMtXA3OE11JLNo3QZBukbegG0f5W2h1FRWst8KkPbrWEG9bbcCM0aerUjHTNN4clZK9eJjXPcuGYvonZaAm31+onnRCm+xWWBXMFhrXVbDjIx41UKrcThTyjWZeg9W1JYG5HzzFAzJ/bhsbK9ymtVOdsttTLkOrnd48slyE5nWXwJKYVm50l53Ck2705380F/vdBCrqTWvI86DfVOIGl9ctnLVWbVEV4uKXOGoCzVmp9EBoYNckGpXfrNnEsSvBqp/188AozZxXe8kk53Xx3vcznM5rHAuR2VbMQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022115727099003)(261026121527099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UEFCK0hOT0NjdExBYy8zSVhlM1lLcWdnTkViRUxkTVpzQmF2dDZPMk1lczJj?=
 =?utf-8?B?U3RwZEluSXVpSVJ4b0RCMHBBU1VzOE1ZcitWb3dBRW1OQUVGK1dib3ZqUWJr?=
 =?utf-8?B?WURlQWZVbS9tc3hWNEdSK1Q4MnJTTGVGVGdjNWZWTGRNRFA1cCs2TWM3dDRC?=
 =?utf-8?B?djdOdlY1aEN3T2VnTkdpTHptZlhqOHVzYmRubzlVNENUS003N1pJQW5FeU16?=
 =?utf-8?B?d2xFUXV6cDNRRlI3djExVENFaTEvdW5ramFOVUluWERxZEJMSHplOGFlYlJC?=
 =?utf-8?B?bW5ZemNxMUdWOC9YUzF2Q2FyNTI3WFBkcmlSc2F4MlA1bXo2MkhPeHVXTFdj?=
 =?utf-8?B?S1c4eXpSTkh3VzQ2NWFKN0RCNGF0MjlCVUVWWkJwQkl2R0VJWlQvQWVaOWN5?=
 =?utf-8?B?MW1KdnVQWFN3WTdVb09IZ3NQR1ZRTHkwSnhBTGN5eGpFM2JiU1VWeEFRUzM1?=
 =?utf-8?B?T2RYYTJnb0lGRmJnajdUclR5Z0pWZEQwNnRJckhRa3VIZHQzb3JtNUx3ZmJE?=
 =?utf-8?B?amtEellHWEhSMEVpUkVSeXNiL2NGM0pQanBKWmRIeVdpOXhlWmxOZEJkR0x0?=
 =?utf-8?B?b2Jxc1ArNFNyNUI1SEtDUnVOaHdjdHhWemN0Mk42Wms3VmdpRnZYY24yRUp1?=
 =?utf-8?B?V0dHcC81ZUJaSGVUY09RMVR2VE9WNWlJVFlhaWtvTnJYQXhhK3hLQURIcVBz?=
 =?utf-8?B?ZVYyeDcyUm5FSXhzZ1pDcHh2aTg2VjdweGt2dG8vLzl4bC9uY2xka1NQMUlT?=
 =?utf-8?B?WU02Qm42NkdVRDY0REwvTmU4YWc2WlluY2JQdHBEQ2dZbWZuZUo5Tjl6Ylpa?=
 =?utf-8?B?VzVPQVpSalgvci8yU0dPa1Q1Wm5kRXA0L3I4cVl1d0FLUktPclgxczQzaXBm?=
 =?utf-8?B?N3llSThIYlJsd2ZML2VCYytkd0RSVW5MY1RNVHZtRHB2NTJMcFgyQWNvbmRZ?=
 =?utf-8?B?VFhZYWt6QkNpdGJWcjhFZCtuMjBsSG9pNFJUU0NKZkQ5WXgzbndUb3Q3NG1X?=
 =?utf-8?B?WEtwUDNZbnprcVdUKzg3Tm43TlJVV0NWYkF4MVlPemRtb05JajU1TVVrK0FB?=
 =?utf-8?B?NVUvN1dueVVrK0xEMHluelgyVjNYUUMrTVg0K0YvdFUwMFFtN05VeVRrYUFZ?=
 =?utf-8?B?K3Rsek9Ycmd5QitDQVBtT3loT2dKTWZ5dzA1RGlRblNVbUMwVHJ3YnVSWDBi?=
 =?utf-8?B?MjEzaytyYWtsQ1plb1VDQmozdXoycFM0NUJMOE1nLzVhRDhGWFdsMFh2Mm5K?=
 =?utf-8?B?c3RUSllFRzB0WmJCdmhGUndpWG5DVHBmUmQ1aG9RbXM5YUdOdUNUdVdmWWZ3?=
 =?utf-8?B?cDh3SzI0RDRUMk1QamJaNTNlOVZJSS9uekJMS2dVZkR3SlV6N1BIZVFLYlds?=
 =?utf-8?B?dDZPRDRaOUYrSHhQZEJtaW9xRVU0TG9XUDA5NklkN0tGM1VscHQ1cUNsbW9m?=
 =?utf-8?B?L0ZXL3F5ang1ZXdEVFJvVWgxTW9NNFFQSkRvbTVaQXUvZzE1YUpCR3hYb2Vm?=
 =?utf-8?B?eTAyTW02eHdXUnVRZmdsMGxZMHd2RDFtMFJHRi9qd0VUTGgvWGVWRGxuSnVt?=
 =?utf-8?B?WUp1Rkg2VDR1MWt5K2VpUEJ1eEp1eVIrNFNzT1pNMUwxbVFsN1lrZ0NBYW1j?=
 =?utf-8?B?UTlRcHBSYTV4UTB3Z0lyektyWURCM1RKcWNqQ1BvV2J5OHZwNGF2bzRzS1RV?=
 =?utf-8?B?elh4bnJXM0tsaEhlamdvaWVSbVNKaUpyNkcvT0ZFZ3dWdmRremZxSnJoNDV5?=
 =?utf-8?B?aUxNN0VGN1FOVlZQSnFYZ291NDk0aFpTbWxZMklmTFZ2VEx5dnpMVnc3b3pQ?=
 =?utf-8?B?K1paTmVuUTY4WEtXRitXaFhMRjRiaHZ2bThUWXdJNEJYekVwYnlKWStxL0Ez?=
 =?utf-8?B?QTQwcXMzOWJpcHRSdklsNHMvVGxVdkNXYzdlczZ1cFNxYmZmcXNRNWZydXc2?=
 =?utf-8?B?VXhDRmxNZ3YxbVZ6OWxpenFlNUxwenBKYzgyZ24yMG50RHdtVlRKaVlyeXpu?=
 =?utf-8?B?TjZyQkhCeFhsWThQQ0Z1NXlSRHJuZWdRVWl4bXg3K3pQS0hZS3FrV0R4MERa?=
 =?utf-8?B?ejRHNXBKajMzVkRGS2MvdkhaaC9MYVJzV3J5RVhXNE1mc1BudG5uSDFyUWNE?=
 =?utf-8?B?Y09CdEpqVlRIOXJBN1MybWxCVUx4T1I0UzlrR000dS95cllnZHFQSDRVVUg5?=
 =?utf-8?B?N2crd1EwMnhpRERMc2pyUlF6VVY0aG9TaCtxWk43akhZc2pFUHBNekJvV1ZK?=
 =?utf-8?B?L1ZpTjNNVThyS1cvVE0rNWptWW85VHZ2NFV6MEtTVVRFQTZiUklBb04wTnRH?=
 =?utf-8?B?T1pCV3lNazAvdm5pVzMwMGIzYWtHT3F2RWJ1MHFjK0RxUGJBVGJKdz09?=
X-Exchange-RoutingPolicyChecked: eRdeEJMCI9mvz1vakHUhx3p9MJcK1UeEDPtdt1+ggvyV4mCBiXSPW8xezh7X8UlyO5+T4Wa8L23dab/8g1HE0oWBjROoxtZs87O5CxSVoMlwmuro8Arof/meV3J2pGYa4x2Y+Bou7PCA85me04SyJw2bIDe1EfbsAoBg427Q5P9vissqu6/GlJU8W2F7Iy0RuhwtYEGQfAxC3TbgAZiesu4GNTvCDK7D/9ifqZaaQ+KEkROJM4PZsJJvYqrEw3d25BUPnqLaogiYfNIZJ5TgNxyZIgZGbbJh3ZB7gqgCH3ZRwncoC6YLBFRfEKqWKr+MFxa8B/jvky49nJTlNmT7JQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bf66654-0c0a-41aa-11c3-08df5531824f
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:45:24.1329 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Iwpg4NaL+mN4O94YoTLP/uw84nU/EAZVuaHv8tNYFWPKdsE0H/faFwcmBTqDKGpVjOX2BOIrhYa83ocg94ttjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8316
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
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04-12-2026 01:40, Rodrigo Vivi wrote:
> The definition of a PMT telemetry sample depends on the GUID of the

should this be offset ?

i.e. The offset of a PMT telemetry sample

> telemetry, like the Level Zero sysman keeps it, but xe reads its samples
> at fixed offsets on any GUID.
>
> Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
> definition, each with the samples xe reads from it, written as in the PMT
> definition: the sampleID of the SampleGroup, and the size, lsb and msb of
> the sample in it. For instance, the definition of the BMG PUNIT telemetry,
> GUID 0x1e2f8200, is in:
> https://github.com/intel/Intel-PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml
>
> A sample like FAN1_PWM, defined there as:
>
> 	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
> 		<TELC:sample name="FAN1_PWM" ...>
> 			<TELC:size>16</TELC:size>
> 			<TELC:lsb>0</TELC:lsb>
> 			<TELC:msb>15</TELC:msb>
>
> is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
> each GUID that has it as:
>
> 	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
>
> The size must match the lsb and msb, or the build fails.
>
> Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
> device. A GUID that is not listed uses the latest table of its platform.
> The samples are added with their users, at the offsets xe reads them
> today, and with a note where the PMT definition of a GUID has another
> sample there, so this does not change what is read.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vsec.c | 134 +++++++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_vsec.h |  13 ++++
>   2 files changed, 147 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index cb62179e48c9..136622c2501d 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -753,6 +753,140 @@ int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
>   	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
>   }
>   
> +/*
> + * PMT telemetry samples, as in the PMT definition of each GUID: the sampleID
> + * of the SampleGroup, and the size, lsb and msb of the sample in it. For
> + * instance, FAN1_PWM in the definition of the BMG PUNIT telemetry:
> + *
> + *	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
> + *		...
> + *		<TELC:sample name="FAN1_PWM" ...>
> + *			...
> + *			<TELC:size>16</TELC:size>
> + *			<TELC:lsb>0</TELC:lsb>
> + *			<TELC:msb>15</TELC:msb>
> + *
> + * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each GUID
> + * that has it:
> + *
> + *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
> + *
> + * A sample that a GUID does not have is left out, with size 0. A sample that
> + * is read where the definition of a GUID has another one notes it.
> + */
> +struct xe_pmt_sample_def {
> +	u16 sample_id;
> +	u8 size;
> +	u8 lsb;
> +};
> +
> +#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
> +	.sample_id = (_id),							\
> +	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)),	\
> +	.lsb = (_lsb),								\
> +}
Can you add the check if msb > 64 ?

BUILD_BUG_ON_ZERO((_msb) >= 64)
> +
> +/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +/* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +static const struct {
> +	u32 guid;
> +	const struct xe_pmt_sample_def *samples;
> +} xe_pmt_guids[] = {
> +	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
> +	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
> +	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
> +	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
> +	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
> +	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
> +	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
> +	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
> +};
> +
> +static const struct xe_pmt_sample_def *
> +xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
> +{
> +	const struct xe_pmt_sample_def *samples = NULL;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
> +		if (xe_pmt_guids[i].guid == guid) {
> +			samples = xe_pmt_guids[i].samples;
> +			break;
> +		}
> +	}
> +
> +	/* A GUID that is not listed uses the latest table of its platform */
> +	if (!samples) {
> +		switch (xe->info.platform) {
> +		case XE_BATTLEMAGE:
> +			samples = bmg_punit_rev3;
> +			break;
> +		case XE_CRESCENTISLAND:
> +			samples = cri_punit;
> +			break;
> +		default:
> +			return NULL;
Add a warn be added there, indicating unlisted GUID is using latest table.
> +		}
> +	}
> +
> +	return samples[sample].size ? &samples[sample] : NULL;
Add validation of enum xe_pmt_sample sample
> +}
> +
> +/**
> + * xe_pmt_read_sample - Read a PMT telemetry sample
> + * @xe: valid xe device
> + * @sample: sample to read
> + * @val: returned value of the sample
> + *
> + * Read @sample from the PUNIT telemetry, as defined for the GUID of the
> + * device.
> + *
> + * Return:
> + * * -ENODATA device is not active
> + * * -EINVAL unsupported platform
> + * * -ENOENT the telemetry of the device does not have @sample

please update kgdoc that, -ENOENT is also returnedadd unsupported platforms also

> + * * 0 success
> + * * or any error from xe_pmt_read()
> + */
> +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
> +{
> +	const struct xe_pmt_sample_def *def;
> +	u64 data;
> +	u32 guid;
> +	int ret;
> +
> +	ret = xe_pmt_get_telem_guid(xe, XE_PMT_PUNIT, 0, &guid);
> +	if (ret)
> +		return ret;
> +
> +	def = xe_pmt_sample_def(xe, guid, sample);
> +	if (!def)
> +		return -ENOENT;
> +
> +	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, def->sample_id * sizeof(u64), &data,
> +			  sizeof(data));
> +	if (ret != sizeof(data))
> +		return ret < 0 ? ret : -EIO;
> +
> +	*val = (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
> +
> +	return 0;
> +}
> +
>   /**
>    * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
>    * interface
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 14d57374678f..82f1ccacc89f 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -9,6 +9,18 @@
>   struct device;
>   struct xe_device;
>   
> +/**
> + * enum xe_pmt_sample - PMT telemetry samples read by xe
> + * @XE_PMT_SAMPLE_COUNT: number of samples
> + *
> + * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> + * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The samples are
> + * read with xe_pmt_read_sample().
> + */
> +enum xe_pmt_sample {
> +	XE_PMT_SAMPLE_COUNT,
> +};
> +
>   /**
>    * enum xe_pmt_record - PMT record a region belongs to
>    * @XE_PMT_PUNIT: PUNIT
> @@ -28,5 +40,6 @@ void xe_vsec_remove(struct xe_device *xe);
>   int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
>   int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
>   		u32 offset, u64 *data, u32 count);
> +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
>   
>   #endif
