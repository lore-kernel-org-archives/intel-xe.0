Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEDB606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 17:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W2P5/F1t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D4D910E23E;
	Mon, 14 Dec 2026 17:22:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41CEE10E23E
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 17:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797268921; x=1828804921;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=C6CwGzHrCwefemMskBXT21Z9DbMmAruRhvhMTXiWuIY=;
 b=W2P5/F1t8z84Z7LdcuD1/xVh9xyYS369ChjmJTgvZmwK23CIAdBI5dWO
 JOl3EinSfsuiHZAxM6YUg3/hAv40AantBPRyZqEqLFHN/WfSN0P2Nb0mR
 TWt/gNRQDRvIBxpaFzpSbIwEVuBmlTmyMQZs7raqEtARkuQeqW5tr/xPH
 Tl/MV4uibPVYrX5o5nvO4bQG8l0vz+F2TS0bfBdPP183rFwgeP+43DNgc
 46OR1lLuZ+J2tOuYdFkcRnZz8Wq3ayb/ZdHSWB95BckTUOYcGbi8MiBJ0
 HZ8Qwf5tTr+57MqaMbwYsEI5nMqlfZcdU0eqN36ZJ+durczuT+RAcfbP6 A==;
X-CSE-ConnectionGUID: I4mVPIs+Th6+MqxD6A9ffA==
X-CSE-MsgGUID: bTqa0ukMQMiBIuFcpfH/BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6156692"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6156692"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:22:01 -0800
X-CSE-ConnectionGUID: nzvYRDscQ5iBYqe8Hqch1Q==
X-CSE-MsgGUID: VG0oRJXqSNqggY8L3qsGzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16903680"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:22:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:22:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 09:22:00 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:21:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V/lXc6JIPNfXixJl0NJkn9RRn8RPQFGBA+GguyP+md1VYY2mUDf8CW9gU7lxpCmE+tuTapFNS6ZjhIUals23s94oZzncLI2qPkp24rir39l4eIq+HJk0KH/aTZBW6omv/wBe/8SEbTtRNzxpe6isyoTKsuS54a/n1rbp0+PiP2SEOalj3gkV15YR3aVZkSCfY4sRY8dDsKDL3xKHeOcqEh+elcfQIv0yTfJL10pMnFNlAioSeMWUlJqJddG2q7xslB8NHU35gIR4EkoGsyveDtYUF7R5yyx93DeLWTUEjMlb8mvzMp72B+V4Th98i+iNLNlwS6YwYOt8f6Aeuj5p9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C6CwGzHrCwefemMskBXT21Z9DbMmAruRhvhMTXiWuIY=;
 b=Jx4Qk5MhytkopepiiCoxX4QivNeuQK9T/eo/t0Tzkxbjb0wByu1lGoUCrIRYL6ujd5/AB1ZRFtvFGNJrfJsQMflGRrCC/mWRp34ADRCWrxqhXV0UXec16rZkndVUfncgdTK4h6xLy3EC5mmnIIciYAPaayeb+AAZaJhjwXJQeTVgB5va2m1+ZbpdjlJPv/SNBR7vqyCWjRUwDmg+s7UfMAYcgR8FxXa5GefjfiV4HS0KWWDu0UoYq1NRi6xdUI6eE4NzQdlI4hyzgG3GXn883WOd8NyW95MbJ9ztQ91RoicJGQBts3c3oXCfXrCZnzyEbVgtvgsJgcj8W6CF/mrK1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA4PR11MB076721.namprd11.prod.outlook.com
 (2603:10b6:207:10c::20) by PH8PR11MB6681.namprd11.prod.outlook.com
 (2603:10b6:510:1c4::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 17:21:54 +0000
Received: from IA4PR11MB076721.namprd11.prod.outlook.com
 ([fe80::6885:46f5:de56:478b]) by IA4PR11MB076721.namprd11.prod.outlook.com
 ([fe80::6885:46f5:de56:478b%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:21:54 +0000
Message-ID: <054cf7ed-9753-4c8e-b89a-26057d2e173a@intel.com>
Date: Mon, 14 Dec 2026 22:51:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/13] drm/xe/debugfs: Read the residencies as PMT
 samples
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>,
 Soham Purkait <soham.purkait@intel.com>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
 <20261210223733.1780862-25-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261210223733.1780862-25-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0333.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::18) To IA4PR11MB076721.namprd11.prod.outlook.com
 (2603:10b6:207:10c::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR11MB076721:EE_|PH8PR11MB6681:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e237499-23d8-41f2-e701-08df5a06bf86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: DyEDQPVVdmucJ4sEamzg2kjrgPqoXKcnqgmy8SGG/SWQVPaXt/tkB5KUQE54CZ824uoLThlkE0wu0m7dDu4uFv8WnB8MPtL5gr2egh7vVaBF/0e7Lkz7+S+CHHJfrPG0MzrHzHoSLkhhTCotbiABL0oDpkpbrUVbe2SNWTEYsR5RXqp1fBW4N5CmtxsPTTQco9vHKxnwKqdkbbzsyptzU5k9fRzQvQ2N8w3s7eWaXaF6gL9sW4aUeBR0nbmqj6euAV1t/QhVKsOUhBFXuEjMceMNF8xmpZY3fYvSOi00mk2cWXk1pNsZYIFa/DcPkzUw8efA5YEmD+CNDCGlhiQBBTujytBY3dZJlWrd5ONo0KwloNvQlZymRIkD6INlIMvQ5loAyb5MXVFCebQkPjzppoKUqKHvooGVUIQ2Lm1pVAZ2mbFyKLjtcg/3AX0t1cfbCwlAUdXdv29JE3uPKi5CpsxD+MH7VCsl3LiUO0dx6odWtcXUkdI0guZEcGY6MKPgA0yB2gImIq5sHBA65t5NeArRjprq7JfFx2g3KKPoGDfzXkv2mZSQQRdIYt87U6/fJX8Uudy6ylrdJ0GBiol3YjovcCv9p+RmnhHkylwrarUleIh71qhZ6J1wn7odGLG4kT2lgFwCX2pdKSCML/gSEBiJvdo//B+M9+sZbRFm8dU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA4PR11MB076721.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0lTR202eko5emZSUXlGei9FTDIxL3E0TC9GVkNrN09hNDc5dTlRaU1MeEc2?=
 =?utf-8?B?SytZalNvRTJkWWR5SGRUT0JZRnA0c1d2a3JOYTlzUExMTHZrL1VUVEZJbzc5?=
 =?utf-8?B?UnJ1cEtBNUhMTXZpc3FJV1hEczlyYjdKNVhxMmRqS3VqaTZmMi90ckhrbEdw?=
 =?utf-8?B?bmJ4UVlXNlppWFBuY1dBaUF0dDZHekhwa01TOUt6RnZRcUxrY2luaFJkZHVu?=
 =?utf-8?B?cnRhUjhlTVIrZWxTUkpkUjQzYmRuQjkxaWlYay9hbGJ1bVpzci8ySFR1NWFE?=
 =?utf-8?B?QkphcGYyeUUzM1VjbXJZL09iL0dGMnoydTVQYlp6R3RiNS8za2hmd1hCUkZx?=
 =?utf-8?B?THFINTZIWnBOMVpMdWkyWThyR1dhUGJzYkNBN2g0bFRwcHUxcXYxd2pVUGQ5?=
 =?utf-8?B?R2RDeXpIMXVtSDJvWTJYOGF6Mzk0aU11RWJ2dlNyQnVJSng5M3JERUhKamdG?=
 =?utf-8?B?YWEwcGp6MG1mVkhCaURTeEhrR3hVTWtUS3FtMm5WVlUwZTdQSDJQdzRLa2lS?=
 =?utf-8?B?cWJ5VW9FMXd1alcvbGpSeXdYQ3k0M1FtaTVNRnVsb1lwMExDYWxQN1pFZkdW?=
 =?utf-8?B?NmFLamtxaG05R3BpaVdxM0c2V2hnWXhSdHFPZmNwSE9kRkYzblNkY2JETk45?=
 =?utf-8?B?SXc5RlZMTUJ0N2FxcmhQZ1E3cVFUcE1nc3F3d1R2dFA2SUN3TE5OaVBUbU1x?=
 =?utf-8?B?OEplNGUrSlEvZlF2VEFIalVLZ3R4Um9UWE9QeXNmNnF6bE96Y04zblphN1ZN?=
 =?utf-8?B?TVM5U1h3cVN5emxpaWpGSGRiMWcyTFhvWEFWR3QxSWtmUzRldFBQWEdIWENK?=
 =?utf-8?B?OXBMU0FicjV3Mk8vbHU2eGxvdXdVaEN2SHhMbTF6eTlrQ1o2OFVMTk9tSmR2?=
 =?utf-8?B?SmJEWjlXVkk1NkhtMjVVZ1RzYjFDRWEwQjRxQVlLWHlTYTFWRmdCV1ppTTJQ?=
 =?utf-8?B?c0RQeUhQNkZyazdScVhLakE3cUsrUm9ubjV1OHBwWkR1UkljemVTUWFGb3hO?=
 =?utf-8?B?TmhCNGRGNTJ2ZXBtM0luUWZkRHJBdlRYMDFPd213cnNYUlk5MGRSZEhRaEd1?=
 =?utf-8?B?eDU5R3pONlNDMVAxeWkzWVM2Zmwvb2dFV2V4NVhkSjhOUEtWWHl5ckI1VmFl?=
 =?utf-8?B?dXRvWHFSOThscmlXTHVmRWROUUZ6Z0NMWTZvNG9iZ1JPT1c3dkxkQUcxSnRs?=
 =?utf-8?B?UHg0UGNaUWxYci8zWHo2RVcyQTI4NzZOUytIazVURHJLNlR3cldtelMxVmVE?=
 =?utf-8?B?aXlRbnBMbXg1ZGFvak5Xam1tUkJjdmRHTmExMEQyMUJQMDlNUGpQYzZ5dGZi?=
 =?utf-8?B?VGxZOWIvdTR3dlk2VEh2UElHSFZJOTN4MDV3Y3ljSHd6U05rRk52UUZ3VUlU?=
 =?utf-8?B?VG5udDl2WlMwQ0RnMXIrdU14TnBrUklINytUby9YZElBZGoxTVE0MVQxSkJO?=
 =?utf-8?B?bWIvdmE1ckZYdmtRUDBmRmJWMU1udnl0TFFid3drUGEyQklaOVRSU09pRUo5?=
 =?utf-8?B?T2VnL0dxelRVTlRnUCt2T2RGbkZnYzhLbnVNRFl6b3BDQngrc2JWckgyRUVM?=
 =?utf-8?B?TWUwSmJ6NGpGbmp0aFlyM1dNYzh0QmxIZkhNRnNsVzZKNUpWTmZOK3hQQU5G?=
 =?utf-8?B?LzBrWm9KUlI5QzJTMGJhNjBlOHJTRVZSZVBzZWVsMzVUYXVkZ2FGNytVcGVi?=
 =?utf-8?B?M0toOGdldXI3M1RpVGhReGZuZ0JKV1dXU0U0dDZ1VDIvTVJtR3ZibE12V2VZ?=
 =?utf-8?B?bm5GMGFWUlBISitQdEY4cjY3SkE1QUQwdlVkSGg1aitia2QzY1plaSt0ZFFo?=
 =?utf-8?B?RjdraTFpajVsQWlwTW15bVBqZklrYndTOFBJSEE2R0Q3Z2ZURk1DdHRicGNX?=
 =?utf-8?B?RGxUN1FnTXh5SURERFJOYUNRS0xwRHRjRjVCSnV0emkveDFBRWk4T1pXcjF3?=
 =?utf-8?B?eHdSUGFTVC96WDB0c3lnUEFIMkxWR1diUitKNnRzSWtnYm5yd1p2R1BaR25s?=
 =?utf-8?B?N0k1cysxTHVyQWdoeENuZHlHb3ZLY3dJYjlyM3VOd3ZhL1V0S3pCaWt5cS9G?=
 =?utf-8?B?T0UxbHFiUUNpU094QVdMd0ZjanU1UjBaYTFGNjZxdHBmbWV2d0c2dXgvYlZn?=
 =?utf-8?B?dVVpa0hZN1V6d3IrcjMreVJFUy9Vb0pFRjMrb0sxRGpYMXNaQmtGRWlLVi9T?=
 =?utf-8?B?L1NIRmhKOTAzQ0dlb2hDRnlVTVdDMW1nQ2VQdjVRSURVanZiU0E3SkJkQ3Rr?=
 =?utf-8?B?TWdKTEtWNStOckFyWGxCZFpabmJPSnNtUCtWRWVqRzNRZTBxdFhUNlV3YjNB?=
 =?utf-8?B?NGd6YkRUVmdhVEI5cHM2bkVaa2RMWWMvL1FaZ2Rnb1FINEs1aEtjdz09?=
X-Exchange-RoutingPolicyChecked: asR6mqReQGGXwtr/QPdxRN4ZV2xJMIz2Y+0UoakPzifjsQSiJvShDZtEZLT3prFLcGMnDlG+14TdZO2CCap+VcecfhAl+q3RkitBS2HVu9fH0xBf+DVhW4JbXAGUxoaoTQqfkSBprgn+4yFAZ9Fh3A5RuyeVAb1rVmGRrqP2slHqALk5QjN9A8b5UOac3lrIoA9fuHixC08Osv1YhyCGXb+7ztg+5s7jMNXv9wGLXouMPqp9foKFpZm3SQJGfzPhd89AOE0nz7uaAQJ/7vE4DD4KLOk5AOU3ud9yapO2X+ypkOoNzgSLS2t1GOjmqZfg2pMdwHrTq880h7KOrKszEQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e237499-23d8-41f2-e701-08df5a06bf86
X-MS-Exchange-CrossTenant-AuthSource: IA4PR11MB076721.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:21:54.0298 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bb499FdDDYMdfspRxVOHCXvDkfIytaiztQ8IxAca40HEVCL9qo/a8NF5bcl91QrhKhVzf4nMAp9pgQ/NRRJC3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6681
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11-12-2026 04:07, Rodrigo Vivi wrote:
> Read the package and PCIe link residencies with xe_pmt_read_sample()
> instead of reading them at fixed offsets. Add their definitions to the
> PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.
>
> No functional change.
>
> v3 (Rodrigo+LLM):
>   - Drop the include of regs/xe_pmt.h, not used anymore.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
>   drivers/gpu/drm/xe/xe_debugfs.c  | 41 +++++++++++++-------------------
>   drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_vsec.h     | 18 ++++++++++++++
>   4 files changed, 74 insertions(+), 36 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
> index b9e2edb38a50..a736146edf90 100644
> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> @@ -17,16 +17,4 @@
>   /* for CRI discovery and telemetry are in an indexed window */
>   #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
>   
> -/* PMT telemetry sample offsets, see xe_pmt_read() */
> -#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
> -#define BMG_G2_RESIDENCY_OFFSET		(0x530)
> -#define BMG_G6_RESIDENCY_OFFSET		(0x538)
> -#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
> -#define BMG_G8_RESIDENCY_OFFSET		(0x540)
> -#define BMG_G10_RESIDENCY_OFFSET		(0x548)
> -
> -#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
> -#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
> -#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
> -
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index 25c3f6dcb666..c51b21a0d599 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -15,7 +15,6 @@
>   #include <drm/drm_file.h>
>   #include <drm/drm_print.h>
>   
> -#include "regs/xe_pmt.h"
>   #include "xe_bo.h"
>   #include "xe_device.h"
>   #include "xe_force_wake.h"
> @@ -149,20 +148,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
>   	}
>   }
>   
> -static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
> -				   struct drm_printer *p)
> +static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
> +				   const char *name, struct drm_printer *p)
>   {
>   	u64 residency = 0;
> -	u32 record;
>   	int ret;
>   
> -	if (xe->info.platform == XE_CRESCENTISLAND)
> -		record = XE_PMT_CRI_PUNIT;
> -	else
> -		record = XE_PMT_BMG_PUNIT;
> -
> -	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
> -	if (ret != sizeof(residency)) {
> +	ret = xe_pmt_read_sample(xe, sample, &residency);
> +	if (ret) {
>   		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
>   		return;
>   	}
> @@ -307,19 +300,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
>   	guard(xe_pm_runtime)(xe);
>   
>   	static const struct {
> -		u32 offset;
> +		enum xe_pmt_sample sample;
>   		const char *name;
>   	} residencies[] = {
> -		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
> -		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
> -		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
> -		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
> -		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
> -		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
> +		{XE_PMT_G2_RESIDENCY, "Package G2"},
> +		{XE_PMT_G6_RESIDENCY, "Package G6"},
> +		{XE_PMT_G7_RESIDENCY, "Package G7"},
> +		{XE_PMT_G8_RESIDENCY, "Package G8"},
> +		{XE_PMT_G10_RESIDENCY, "Package G10"},
> +		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
>   	};
>   
>   	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
> -		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
> +		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
>   
>   	return 0;
>   }
> @@ -334,16 +327,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
>   	guard(xe_pm_runtime)(xe);
>   
>   	static const struct {
> -		u32 offset;
> +		enum xe_pmt_sample sample;
>   		const char *name;
>   	} residencies[] = {
> -		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
> -		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
> -		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
> +		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
> +		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
> +		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
>   	};
>   
>   	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
> -		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
> +		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
>   
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 6c8850774a56..1c75dc173c60 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	/* ADM_C6_RESIDENCY in this revision */
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
> @@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	/* ADM_C6_RESIDENCY in this revision */
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
> @@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	/* The BMG offsets, not the ones of this revision */
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   static const struct {
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index f99d6f4a2213..14ebfd0b7bf3 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -17,6 +17,15 @@ struct xe_device;
>    * @XE_PMT_FAN2_PWM: PWM of fan 2
>    * @XE_PMT_FAN3_PWM: PWM of fan 3
>    * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
> + * @XE_PMT_G2_RESIDENCY: package G2 residency
> + * @XE_PMT_G6_RESIDENCY: package G6 residency
> + * @XE_PMT_G7_RESIDENCY: package G7 residency
> + * @XE_PMT_G8_RESIDENCY: package G8 residency
> + * @XE_PMT_G10_RESIDENCY: package G10 residency
> + * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
> + * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
> + * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
> + * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
>    * @XE_PMT_SAMPLE_COUNT: number of samples
>    *
>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -30,6 +39,15 @@ enum xe_pmt_sample {
>   	XE_PMT_FAN2_PWM,
>   	XE_PMT_FAN3_PWM,
>   	XE_PMT_PUNIT_VERSION,
> +	XE_PMT_G2_RESIDENCY,
> +	XE_PMT_G6_RESIDENCY,
> +	XE_PMT_G7_RESIDENCY,
> +	XE_PMT_G8_RESIDENCY,
> +	XE_PMT_G10_RESIDENCY,
> +	XE_PMT_MODS_RESIDENCY,
> +	XE_PMT_PCIE_LINK_L0_RESIDENCY,
> +	XE_PMT_PCIE_LINK_L1_RESIDENCY,
> +	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
>   	XE_PMT_SAMPLE_COUNT,
>   };
>   
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
