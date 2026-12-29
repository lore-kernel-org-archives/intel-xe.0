Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E7C606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 14:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AS363CgM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 274D010E6A6;
	Tue, 29 Dec 2026 14:35:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8646710E6A6
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 14:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798554921; x=1830090921;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Wbf9wiEFFPcrWS7U5SPNIzH8aiQsEpwKSaJMuRJlMMg=;
 b=AS363CgMGyoiRIU/QA8sJgxrUiIeUhv/r+I6z75dhYfvwGIXk/dPa3A/
 XbBt2BP4dZ4PZYRJZ3iNsuw5lKZ9cWVS1XVAjCG/m+08R+KeEg/uILLjs
 3qv+ITqSg+koA7BASriixZWC4wwwFWqXw7Y9f4r83UatrALOkpjdDJewG
 BYt464fmZ9sNA9JnxD6YGt1AvrnxMdtN7qDO6dkCOWWB3bV5Q5i1Ku/Ok
 dAY+I2qlgWGmhWyeklBJlsRjiHvQ0lVY3c6jh1rhxwQuKafmi9WoIw3TX
 SeVepCgQlx05EBmvJZuxRO+uK1qkUbYjr7uALxugtjGIOhHB6POWlg+Pd w==;
X-CSE-ConnectionGUID: 5iODFQcTT4uxwZ1wxnhLug==
X-CSE-MsgGUID: TG2RNVt9QbW3b+SZ2zfoVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7340175"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7340175"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:35:21 -0800
X-CSE-ConnectionGUID: /CEDAgPoT3Ck4BjmPEnDng==
X-CSE-MsgGUID: 2+QCFzTsQy+tQBNuwBqwiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20327931"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:35:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:35:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 06:35:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.48)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:35:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=va++60kU+zncV0l5NT2jYY/JIlWyY5n28nEezl7WbanC+RndZh0je6jpv/YjH1jsR2HrSFaeOw9ePZbdWemb2FIwmPWRPrY2xQDUNHpa2mjFECMwjMRpYFJnLnK7JKgg12JKbvGriMSV1VMSBR806OpljtgFL1OHA1GYlBqepogJbWMX5WsQ8sDxbRhQ4Ly1gDspH1Nb5Hagp+c9m9LfM4pEiGtdSEFWsAgaZ2Zlz3l5N1oujjB3fkvt7PEBiBOAr2pteYSn1wf2ueel3CykMaVocHpz+fH2ToumpcVPXfyxlCMhKyyfs1Gox9On0esUL0s/sGriNXQxoK35NDHVpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wbf9wiEFFPcrWS7U5SPNIzH8aiQsEpwKSaJMuRJlMMg=;
 b=FHyW77ckYg9mXJhTatKotgG9VSaKh3tWehGV2Yj2upuiG9HSs2ufqWq6bohX0RU/egMy2lDHr9d9ESFJwP9/Qs6h4FbtOKBNyhSN85oMRmY9FptXCpkzprU4XzUEE8kx0K7AadpbYnmXwOnHW8H8RdfLhsHSKh/BZYaZ5oNZL+NFUjtKTeQ9nfzrQnHoI+iVb8ZmXR/C7mHJxNJ1peaGr34SiqVHKxRctYB7quYDFR+ZalERUTJt1cr1soR+NRlBH6EUTcGk+s5bnLOaXRE1E9o0JMiURrGZV7a8AbNUhOlCvSzoEU/HOsp2nKGzYcy4ZEVqoYJ5sUBamavXC/heIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB9609.namprd11.prod.outlook.com (2603:10b6:510:3b0::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 14:35:14 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 14:35:14 +0000
Date: Tue, 29 Dec 2026 15:35:10 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>
Subject: Re: [RFC v3 02/11] drm/xe/guc: Add GuC actions and KLV definitions
 for VF debug logs
Message-ID: <20261229143510.fj7jwn7kppncgznd@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-15-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-15-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: DB3PR06CA0015.eurprd06.prod.outlook.com (2603:10a6:8:1::37)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB9609:EE_
X-MS-Office365-Filtering-Correlation-Id: 93aa653d-32e8-4ee1-16ab-08df65b8f3a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|5023799004|11063799006|56012099006|4143699003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: v6+UR2Ep9rGih0hLzszECaMiWgUME+1w5T6/0dHzcV5rtEIQD8Wd7Obqz+2y+SxEz2pe4RgVivZHqQcCD3nWAV9oYcka6VUiZ5+7N1ObTeHaHegmehrIZLpLJvgHw00WqSrSqGc9rqNHecfxBkLv753Chmu9T/gXPp3sQZ219nqL5f8Q2P4uRKCBghJL+rG7xcoPIa3i8LH0IpUmCdz7GQH/KSSX6cSMC2aWsiXu96SfxUJ1QycXhpDq1u/QoDY+F20ol1ua7HyQjia/WCDs5izxXKnUDiaHzK8zJ0t1DuKUW4wxb2dJdGLiSCB2jDj1wuwXD+WQ9zISzU32sFFZklkBTBxzdbHBitUKpGH4zVWnLDwi7Fky0nuiytmp4Gmugs3AOhKlGtgXt5kKgbwPoFZoTEwZ/NSf1S7HEB2zmzTG5HWVoAXgOJjINqJresFbkJ1EdKdJRgSX5OSb0YNsJstwFeJqoJK2X3LZ/Ut6KJjchoglrD3bwuecwm76TWaKYB73tqDUZsyQ1wDoK+ke6CT9sBe/N3QaqChtQe9IOuwtpcvxUfjsU2YSznvd/xwxV6FmoFZ787vV0fkz2R7N+iqUEwHhgcEhqijAG+bS4mSVa2clLgtr1yccIb8tjP/2UOaRVUDGKprcglOemXADLvvaKH/8zxnThx1yuQvpdwQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckVpVlJ5eUpCbzdjY0FSVjROL2Y2VmxCOGtYVWYwOHRhMnFvb2NrdXZ6STE3?=
 =?utf-8?B?OFNJOVdGUzNDQnlXYVVCM1lTMFhhYmNONndLdkt1eGRLZmRodUhTOTJkaHVR?=
 =?utf-8?B?eWFJdFdkVjZJK1VmUC9zeE9GdVBzVlpFcGdyUHp0SHBrMzVZQ05IYk5ETFZS?=
 =?utf-8?B?d1E2c0kzUjVGSEF1WXNWaVQyeXo1R04xNzZmTHl6MWFvRGFKTFBmVUcwY3JG?=
 =?utf-8?B?UG9KaSs5d3BSejhna0JLMXdJRUNPUzNDNEVabUdyRzhxejVEVlhYeEFvNzk0?=
 =?utf-8?B?aHk1T29BRUEwMmlKdkV4RFZXTGU1c05TQ0xmYVRCUnFjeXJJYnVhTU9xcEVn?=
 =?utf-8?B?NkdZbmdNZCtzYkVmOE5uOExNUnhQRHAzVEtyeno2eFFpT2NSY2k0b3UzMVlJ?=
 =?utf-8?B?UnFISlpLMFkrKzZITXhSSGp0ejM3V09FUWpFa2hGOHl6YUN5ZGlvSStQZHhI?=
 =?utf-8?B?TzdLbHFFK1lMMHdEYXAzUGV4WFV6ekZmRVhhdy95UkVWOUxDNlQyd0NVWlZN?=
 =?utf-8?B?ajhJTkJZcnZZU09hSW1EVnZwc2x1Q3RnV3BFanM3cUF4L0c3VjRySXNLTUNt?=
 =?utf-8?B?ay9zMGtIU0dQaTJGcFMzVGdxbjh1bDlyMzZLTVVaSDAybTdBTjdiQ25LVWdW?=
 =?utf-8?B?Nk1yeGtUV0V3MzdzbE1ZN1FQM1RHMGRGeCt6b25ETEswckFsY2p3Q29qOFVH?=
 =?utf-8?B?b1Q2TmNibDRITnBUQy96RVpYMlIycGdpa2hlODBwdmVMelUyNEV4d1hNSEJJ?=
 =?utf-8?B?bVAyazNkZXEzM3g1QXVjR0JYTUhFMXBiQWJ4dlk3NG4waXB4NHR3L1dMdDdk?=
 =?utf-8?B?OHlOOFFTb0x2b1RIb3RRS1BYSFJzUlkyck9SWUtIY3ZDcEpPa3NWUmdsTzg5?=
 =?utf-8?B?enpHTkVyeHVFYjdFak8zeDZiNkhscFVPSFVVY2J5bWtXOGtPZWhCdnpaYmcx?=
 =?utf-8?B?Q3FnTDB0bVVBaForT3JQTnBMemV5ZXNXSndmUDhxOHY2NFR1bHNScUpUZ2xF?=
 =?utf-8?B?WUFXblluN0ltMFBzN1huckNRRnQvWnNYRzFLL3daVkF0eExGRGx4UGZWMCsz?=
 =?utf-8?B?V3FMeEMyMmVES0lLTEFyVEZzK3doZ0hnQ2J5QnhFMzdLbjhBU2VNQzJ1NS9v?=
 =?utf-8?B?bElPNUs4RDRSR1B2ZUlkSmUrRm9HV0JPRUJ0WVQ5N2NwSXNnY09lZXVuRTJi?=
 =?utf-8?B?bStHcHlubmd4NGFiVUZpUjF1QVJ3K0FJZG1GMytjU2NKS1ZKYzE3Q1ZYV2xD?=
 =?utf-8?B?OFRqYndPcjU0dlpDN1N5dXE1NUlvNFBFVXdwa3h3cUcxR1I5K0hnNHU2L3Jx?=
 =?utf-8?B?NkwxczgvNE05NEtpUmdHS3ZrRU9VUk40bk5jOG5HSzVSQ2JlQmNzamNLZXNx?=
 =?utf-8?B?dGF2c0gwbGl5TFZaK1ZtanJaemRxUEt5YTRDS1VrdHQ3MTFZK2VGVEx1QW5L?=
 =?utf-8?B?MjNPNlVDWnFNWmtGK1kvaEFBSEJ2SHJIR1dwZnZEYWsydHJ2RWVvMUdyUkZY?=
 =?utf-8?B?YWJYcHhUdThBVzk2cGd5a0VIbExoS2c4RU8vYjh1TC9KbmpUR0hkeld4Tito?=
 =?utf-8?B?QlpYbVJhWEIyR3k4NnduNmp5b25hd1VrNlNEb0hnY24vVDhvT1ltclNCNWJN?=
 =?utf-8?B?bUhUSStac09EK1NiM3hnb2trY3Awa2t0NWtVYWFheWdYYzY1T04wL0JIYytZ?=
 =?utf-8?B?VEpsOHljZG1UQytnYXpPVGNSZldYTWR4cFZaZ1ZYRFBEOXF4aUVlK2p2aGll?=
 =?utf-8?B?KzVlZG1XbXl3VFp6WGFQT082SUVIUzdFaFAvTm8vSG9Ld0FFcVVjZURDaWNp?=
 =?utf-8?B?MXhncVhaWm1VemprKzBMU2NsQ203Q3ZaQ29zUlZIQTYwcXRVZFpySTlpYmNK?=
 =?utf-8?B?c0owV05sMjFhOWJXbDJZeXBMb0VJblVSMXpheERONnlmQ0EvdXd2dzB1SmVL?=
 =?utf-8?B?OW1SaWN2ZFl0Wmx5V3RmQ2VWNTNYNUIzeUVod3RFNFlRSnY1N0twQUdETmdp?=
 =?utf-8?B?eWFHTEhZb0pDKzlmNWtKQkk2ZW0vUXFLdmdOd2FIK3JJTUV2QmNnR2FHZnFO?=
 =?utf-8?B?WUpUNzVCd3d5QVNyVjc4czFRY1VaWWc4YXZlTS9EazgzMG9ZdHROYjhmY1N3?=
 =?utf-8?B?OUdKblNCUFoyeVN2YmxwbVZqbjI3SHoxVkdLUHR2RDhzRFZlYURGcmhDaE1i?=
 =?utf-8?B?NVVMalZ4Y1ZmUHFGSE1DUVlrWXBhYW85RFUrOHo1b2lQWm1RVU16eGNodjdB?=
 =?utf-8?B?V0ZDeGQ2aDZ6blZCRWZPdTFsOXh4eTRUV1pXT0pxdVl2L0FXQVJ0WW5HakNn?=
 =?utf-8?B?SGsrL1U2OUZCeHN5d0V2WGxqNjRrMlltUWtaTzJoSzlGRHE3cGszUk1IUGlV?=
 =?utf-8?Q?iKj/LuqSCJsxMRTg=3D?=
X-Exchange-RoutingPolicyChecked: nHIaj+tP/ETgUtHk7Ol1Rf0A1/tKutMKQOpWmIyD42amLwLIto/ukaNeYccUACXvoQvnvCIv93s3JDlDGLl21gvLFZzsCyUy6IrCsSoXvSoDELmDAS0UwLCorHmhqnZoA+Qjj5aJiwlHPunB+kzbdBRa6VBKvVsze5byiDkaSRvT0YuxSi3KTHZqr0bjv6W+xapv+kcj5rxFGzM7o7L/QGoil0H8BRA3IJ78lk76Z5ptbqAEdo+R6/GfFioSXYU1p7a/anTmoSyWPBNTO2QfDwuVKCY4rwo1r10dXDxSCKU4RaKrl9y2VuD+uPLvKxGXxBzwyXDgYQm8+3ewFD4Jew==
X-MS-Exchange-CrossTenant-Network-Message-Id: 93aa653d-32e8-4ee1-16ab-08df65b8f3a0
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:35:14.7622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vwsVkIG5WBwmT3YsaCtbmCDgPCvpALy8ZEi7NJ7fYXcqb1OcL0/elcfaAqZ4VDdKsLqtPmOaLiVtfWW+cX/KKz8iKETAbTzB9AjVIoEwsrQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9609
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:48 +0530]:
> Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
> be given access to its own GuC log and debug state capture buffers.
> Add the GuC ABI definitions required to support this.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Sashiko, Daniele).
> 
> V1 -> V2:
> - Moved new guc action to guc_actions_sriov_abi.h file (Sashiko).
> - Added new case entries in xe_guc_klv_key_to_string() (Sashiko).
> ---
>  .../gpu/drm/xe/abi/guc_actions_sriov_abi.h    | 134 ++++++++++++++++++
>  drivers/gpu/drm/xe/abi/guc_klvs_abi.h         |  54 +++++++
>  drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |   8 ++
>  3 files changed, 196 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> index d9f21202e1a9..b65188a9f0ee 100644
> --- a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> @@ -703,4 +703,138 @@
>  #define VF2GUC_RESFIX_START_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
>  #define VF2GUC_RESFIX_START_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0
>  
> +/**
> + * DOC: GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS
> + *
> + * This action is used by VF to request GuC logs from the GuC firmware.
> + *
> + * This message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                  |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 15:0  | ACTION = _`GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS` = 0x5511      |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = MBZ                                                  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS			0x5511u
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_REQUEST_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_REQUEST_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0
> +
> +/**
> + * DOC: GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO
> + *
> + * This action is used by VF to request GuC logs from the GuC firmware via MMIO.
> + *
> + * This message must be sent as `MMIO HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                  |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 15:0  | ACTION = _`GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO` = 0x5512 |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = MBZ                                                  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO		0x5512u
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_REQUEST_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_REQUEST_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_RESPONSE_MSG_0_MBZ	GUC_HXG_RESPONSE_MSG_0_DATA0
> +
> +/**
> + * DOC: GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY
> + *
> + * GuC notifies the VF that GuC logs are ready.
> + *
> + * This G2H message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                  |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY` = 0x5513  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY			0x5513u
> +
> +#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_LEN			GUC_HXG_EVENT_MSG_MIN_LEN
> +#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_0_MBZ			GUC_HXG_EVENT_MSG_0_DATA0
> +
> +/**
> + * DOC: GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE
> + *
> + * GuC notifies the VF that debug state capture is ready.
> + *
> + * This G2H message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + *  +---+-------+-----------------------------------------------------------------------+
> + *  |   | Bits  | Description                                                           |
> + *  +===+=======+=======================================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                          |
> + *  |   +-------+-----------------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                            |
> + *  |   +-------+-----------------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                           |
> + *  |   +-------+-----------------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE` = 0x5514     |
> + *  +---+-------+-----------------------------------------------------------------------+
> + *  | 1 |  31:8 | DATA1 = MBZ                                                           |
> + *  |   +-------+-----------------------------------------------------------------------|
> + *  |   |  7:0  | DATA1 = Capture Status                                                |
> + *  +---+-------+-----------------------------------------------------------------------+

The separator line ends with '|' instead of '+', this breaks the rST grid
table (htmldocs warning). Also both rows are named DATA1 - make it
"MBZ" / "STATUS".


> + */
> +#define GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE		0x5514u
> +
> +#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_LEN		(GUC_HXG_EVENT_MSG_MIN_LEN + 1u)
> +#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_0_MBZ		GUC_HXG_EVENT_MSG_0_DATA0
> +

Please also define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_1_MBZ and
..._MSG_1_STATUS (GENMASK(7, 0)).

Thanks,
Piotr

>  #endif
> diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> index d6fa69f154b3..a75bfa5c831c 100644
> --- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> @@ -59,6 +59,22 @@
>   *      Paging engine logical instances are guaranteed to be dense starting at
>   *      index 0.
>   *      Requires GuC ABI 1.36+
> + *
> + * _`GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE` : 0x3004
> + *	Reports the required GuC log buffer size in bytes that a VF must allocate
> + *	for its GuC log buffer. VF should query this KLV before registering the
> + *	log buffer address to determine the correct allocation size. A returned
> + *	value of 0 indicates that GuC log access has not been enabled for the VF.
> + *	Requires GuC ABI 1.48+
> + *
> + * _`GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE` : 0x3005
> + *	Reports the required debug state capture buffer size in bytes that a VF
> + *	must allocate for its debug state capture buffer. VF should query this
> + *	KLV before registering the debug state capture buffer address to determine
> + *	the correct allocation size.
> + *	A returned value of 0 indicates that access to debug state capture is not
> + *	available because debug state capture has not been enabled for the VF.
> + *	Requires GuC ABI 1.48+
>   */
>  
>  #define GUC_KLV_GLOBAL_CFG_GMD_ID_KEY			0x3000u
> @@ -70,6 +86,12 @@
>  #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY	0x3003u
>  #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_LEN	1u
>  
> +#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY		0x3004u
> +#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_LEN		1u
> +
> +#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY	0x3005u
> +#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_LEN	1u
> +
>  /**
>   * DOC: GuC Self Config KLVs
>   *
> @@ -106,6 +128,14 @@
>   * _GUC_KLV_SELF_CFG_G2H_CTB_SIZE : 0x0907
>   *      Refers to size of G2H `CT Buffer`_ in bytes.
>   *      Should be a multiple of 4K.
> + *
> + * _`GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR` : 0x090B
> + *	Refers to the 64-bit Global Gfx address of the VF's GuC log buffer. Must
> + *	be 64-byte aligned and registered by VF.
> + *
> + * _`GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR` : 0x090C
> + *	Refers to the 64-bit Global Gfx address of the VF's debug state capture
> + *	buffer. Must be 64-byte aligned.
>   */
>  
>  #define GUC_KLV_SELF_CFG_MEMIRQ_STATUS_ADDR_KEY		0x0900
> @@ -132,6 +162,12 @@
>  #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_KEY		0x0907
>  #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_LEN		1u
>  
> +#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY	0x090B
> +#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_LEN	2u
> +
> +#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY	0x090C
> +#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_LEN	2u
> +
>  /*
>   * Per context scheduling policy update keys.
>   */
> @@ -318,6 +354,18 @@ enum  {
>   *      :0: no doorbells (default)
>   *      :1-255: number of doorbells (Gen12)
>   *
> + * _`GUC_KLV_VF_CFG_GUC_LOG_ENABLE` : 0x0600
> + *	This KLV is configured only by PF to enable GuC log access for a specific
> + *	VF during provisioning. When set, GuC log access is enabled for this VF
> + *	and when cleared, GuC log access is disabled by default.
> + *
> + * _`GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE` : 0x0601
> + *	This KLV is configured only by PF to enable debug state capture for a
> + *	specific VF during provisioning. When set, debug state capture is enabled
> + *	for this VF and when cleared, debug state capture is disabled by default.
> + *	This KLV is independent of GUC_KLV_VF_CFG_GUC_LOG_ENABLE and does not
> + *	enable or disable GuC log access.
> + *
>   * _`GUC_KLV_VF_CFG_EXEC_QUANTUM` : 0x8A01
>   *      This config sets the VFs-execution-quantum in milliseconds.
>   *      GUC will attempt to obey the maximum values as much as HW is capable
> @@ -470,6 +518,12 @@ enum  {
>  #define GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY	0x0006
>  #define GUC_KLV_VF_CFG_NUM_DOORBELLS_LEN	1u
>  
> +#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY		0x0600u
> +#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN		1u
> +
> +#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY	0x0601u
> +#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN	1u
> +
>  #define GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY		0x8a01
>  #define GUC_KLV_VF_CFG_EXEC_QUANTUM_LEN		1u
>  #define GUC_KLV_VF_CFG_EXEC_QUANTUM_MAX_VALUE	100000u
> diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> index 055ff1220645..664699b0ea0b 100644
> --- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> +++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> @@ -47,6 +47,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
>  		return "group_scheduling_available";
>  	case GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY:
>  		return "num_paging_engine_instances";
> +	case GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY:
> +		return "guc_log_buff_size";
> +	case GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY:
> +		return "guc_debug_capture_buff_size";
>  	/* VGT POLICY keys */
>  	case GUC_KLV_VGT_POLICY_SCHED_IF_IDLE_KEY:
>  		return "sched_if_idle";
> @@ -83,6 +87,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
>  		return "sched_groups_exec_quantum";
>  	case GUC_KLV_VF_CFG_ENGINE_GROUP_PREEMPT_TIMEOUT_KEY:
>  		return "sched_groups_preempt_timeout";
> +	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
> +		return "guc_log_enable";
> +	case GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY:
> +		return "debug_state_capture_enable";
>  
>  	/* VF CFG threshold keys */
>  #define define_threshold_key_to_string_case(TAG, NAME, ...)	\
> -- 
> 2.53.0
> 

-- 
