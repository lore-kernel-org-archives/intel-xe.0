Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1BE606A682
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DQRORiZH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A979A10E11A;
	Wed, 30 Dec 2026 09:26:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA31010E11A
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798622771; x=1830158771;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=yd1gpxjmQQcoDjc5ngoOO7BCIyw+euq+8ImaAR7i/AI=;
 b=DQRORiZHnW7wMUL6hfxrYgpUxVZJiGMGTz6HE1sEb0qESha04v9o2z8j
 j5ZLTCtDs6XDKTcnYpwWG2LkjYK3fxWCiQRmxx8LrfL5OO/fRygaTsJ8G
 U6VDPL2y1BODzPEuv4rvQRXPNkyBCpfx/S4OWLIsJ8nXSwCUic+GM2c8E
 UQoCzqpAo9woY4wM6FPG2/WswEsGvLxm0EHK8+W6LacJS4izkK5C73kxV
 utk3g4ObWc68BxrDCgsYNQla45xXLKlMCY9XrZKSFa6XUuTwUEPI3RcHK
 3V7fmUzwYizBIRRFPjeRufY/Hh0l4koaZ0AKcV19nJWVtv68MY828ovQC w==;
X-CSE-ConnectionGUID: /SXe71qGRxi7oAgDTQANfQ==
X-CSE-MsgGUID: Kz+gCy65S4WykIjyTTPv0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7613644"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7613644"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:26:11 -0800
X-CSE-ConnectionGUID: O5gTHEKlTbKDmobAX/XbDA==
X-CSE-MsgGUID: 266I2QLjST2Hkecr8tdi3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20317582"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:26:10 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:26:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:26:10 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.48) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:26:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y9seR6TwmnlriWJ2nl9XmPlQ7W27Fdl/PzNhxE1N0cE1rhcjP/6pFiriUx/AtY+zSpb3q55DBXUOvpF5mdT5x/cZyXq0eDxxVerzUKQi4j1sKap/bpR8bUkvNuRKGa4Z6KbZErxevF3DoC4aIjdLomqRKMymtyvCZvBp6mppTz7t8JDHU595q37bwc8BDw/ZitWsrouF0Q2wBS2N0X/KONJbWYekiaE3JWL+8MLaXEYW16iQ0P+HrjjZlq3gLv46uvzOiso3zG5/mW/mGnpIeESF3ZDr431RN+7A6+DaWXyOfB/9O676PLsQg/Oes2JKQmTWOzoL2l8bGvHW9ZLTrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yd1gpxjmQQcoDjc5ngoOO7BCIyw+euq+8ImaAR7i/AI=;
 b=awokFlyTtZUXEeDwQZinrNcHU9bLrhsi8y/ijFnA/jyctuF1tD94ovcEVuEi/IjA5lzLRiczy3srTlojap2uJ8SHgVvZglsza3cevcvjYHMWtfVaC2QJRN5DB9j38sv7z7UMH9VodYcaEdS7UIYSlbDYXCIeMWZPzbo8poq5Smc/4YKqjHOrbWQb8FB1uvTI8xLFpByS+6RnENWPV0RKOhE7wKc6YGgPS6mjRwdfBnGA317D03uQhNl94KFd1JbF/0X6z2OG/O8L+RNOtjTmG9jnI8486tHo1YzDh+tUfMBmBSGshd+tbKUI0O0JB84l2NJhXO7Pb8uH5Fzs4fL3kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB4838.namprd11.prod.outlook.com (2603:10b6:510:40::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:26:04 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:26:04 +0000
Date: Wed, 30 Dec 2026 10:25:58 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 08/11] drm/xe/vf: Query and register debug state capture
 buffer
Message-ID: <20261230092558.uvyqozhotfg4m6y2@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-21-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-21-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB4838:EE_
X-MS-Office365-Filtering-Correlation-Id: f21e16a4-c7b0-4ce5-4e31-08df6656ed5f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261022115727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: ZJee6zngj6Bqsw68ArFKk+9q/NQgQjoznBo7jZgY1YU175RhKWhGl1wK22/8kYRMorraI2ng92LL8edw2hz5fH2eBRFg02RJoiuqWvFqLXAJ3WuB0kFhYqKS6X2GZdlSVSW85jUWHu6dCvD8WSfocZYwEK2l2RTgpk+FbcMxgE/J7e4xucAgOGIyFcM6nz8pr0dpu1+cihfJ1smuSfCv5ziu+HAHYsAg2F7Q8I9tNjpLnDG+vR6+C1QkBDG9Pv9Lo46dIgyM6iz1Y5uUaiELlD0G8sxd8ngUaX1GrjTLI0eMwLiioF8kN5Fr+UlVeHMbrc1zVItkBfvMy9s5nDca9gOTrOEE1p23KH0e4o5SqtOBwcdHYg4eeyJM2js0bAHJzZhtw9WCdfU+5UPaRY05QSzw2LgmRxxtFo1vitnqoNzKRAahg0Y1NAmwRHZOXj6dEMh9dYBJFQdGD5zTkWYVEZTqpZOk7fdYTbkxRA1Jxj6+pBSHtjO69BtnLTzGQ0mk80H0djCSyieyuZRwXngDUNDQ4GBQ8EgWoCI/m4X4oBgk0xitG1dFHN8pAogNTB3Atypd79ceFJD5sAeXStc2ZBOITCLD6wIy3gVy3XmhleufaYQG0thSDqjkXXfmvgnm6dLxjW9/wSjfgqitksOuLwuBqExALwq81shnbPZWoRc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V25YMGJyeHV4bmlOOHNqSmZ0NjZ4ZXJhSUwwTDUwaU03SWVHcTJCcWRtR3pQ?=
 =?utf-8?B?bERxaTVlSHRJbmFoY0pqN2Fsb21ybFk5bjI1SFZwUUV0L2tzM1JjU043cUFW?=
 =?utf-8?B?VC83Um80UWdvbVBOemhrT1ZHU3pma2FNdUMxZXFBRFRFWU5XQnZJZmdqTEl1?=
 =?utf-8?B?Y28wcHdST0Z4RXFJL3paMko5YzJqTkNER0RVaHZSazEzR3FsUzdCUFRWOGgr?=
 =?utf-8?B?NVVhTEh2YmxqUyt5NXRIbkN2MVhGY0pmNkx5dHh2N1RRWUpCNkxaOFNBY2Jo?=
 =?utf-8?B?eHlweVpkenlwZThkVWpwZ2VNdGo1NlRpYk5XUjZQTVNpYlBYWXZVSlc3N3E3?=
 =?utf-8?B?VFpyQnhDZmtJckQvNHZudGp6WTU5bzNtd1NuL1ZybU10RVJiRDEzU2pqTW8z?=
 =?utf-8?B?SlcrQVc3U3pLR2VEb1U4a01OVDVHRm5UTEwvNHNLUEEreS81eElmdVd0blRw?=
 =?utf-8?B?aHNrdFJZeHFzQXZzUDA3aWNlcmhMYXlWd1dLNlpXQnlRWHBwMFpLZ3l5L2FN?=
 =?utf-8?B?U09kRy84Q1Bka2xLNHVFenJUQk1neDRIZFNHVXcreW5BOXhZdHd5S2xuL05C?=
 =?utf-8?B?SFQ1VHAvbWpxSE84QllTL3o2U1JrMlFSakFONmZUcDlhZlRlQVZUNHp1TVFI?=
 =?utf-8?B?RWV3WmxSRUZBQWNSM3pFOUt4aGtCcjNyMy9ycVN2dkJHenorYkpUNEorQTdC?=
 =?utf-8?B?QUUwSmJRdGkrTEoremEyQ1loYmhQQVVsb3lLVklsYjdLR0JuOTNUZFJ3R0dO?=
 =?utf-8?B?Z2lOOXpSZkpOUGJPQnFhY2U0WkdPakE0bTF2NGJiSy9nQmp0eG1JWlF2LzNZ?=
 =?utf-8?B?S3hWSHFrV2FmSko1MHNNM0FDKzBDWHRiUDdaU2NUNlpOc0xxVXBvY3JkNE9U?=
 =?utf-8?B?UDRpZnN4SDc0Snd6aUJiRy90TzE1dWJyanljY0ZheElyemkvd0JMdGxmM3Fa?=
 =?utf-8?B?M0NQaS9qSGpRckx6Wis0ZnRxQ0NiOFFxWGUwUDJvSmdyd0Vtbkp5OUM1dTk0?=
 =?utf-8?B?RURUR1BNa3l1OE1DejU0RUVOTkVPZ0p5UTBGbVUzaVNPVytON1ZweDB5K1NK?=
 =?utf-8?B?MHRzQWhoaU5Vb250MmFzejQ2Y2hzT1c5cnpxVzJJZ0RwZ3JyTEF4aHZ5V0RG?=
 =?utf-8?B?d3d1cXc0VTVnWE54Q2I3YWdxbGhwNTNyUGNJcmZqRHlqU2lTcFgxMEJGditi?=
 =?utf-8?B?dG43eEZHZDN0TDZHL2JSZzNiK2J0RllvNzkrNWl0UWxVZ1MyL1prVXBPbDEw?=
 =?utf-8?B?VE9kNjlTWUs2NUN6eE5DR3F3VEpRanRTYTVnQ1MrS2xiQ2d4TDFIQnBQaFls?=
 =?utf-8?B?RXY4NDBVYWd2WEVHT3czNVJkNXoxMkF3MWE3UXVRMnNHTEhRSVZ4WHlqQWNL?=
 =?utf-8?B?eUNjUStnRkE5cjlKVzhxdUorbU1RWWVBUGFoRXczL1Q1RXhiVkQwZ2FXY0FW?=
 =?utf-8?B?N0VZZDlLZmxCb2E5QlJ3SUlxMUo5M0doYWV6TjZLa1JoMFlOWmJ1TkIwc1Q1?=
 =?utf-8?B?MlBQRkwrdmdXbkkxU3Y1MDN5V3ZSbUJBSGtkck1Vdmt1c0I0V0ErRk9IYTRB?=
 =?utf-8?B?c0RrK0o3ZkRMWnM5Y2xrWGRTYktCTDRNc0RIWTZKZ2o3S2VjNjVnWGhRazZH?=
 =?utf-8?B?K0VMMG1Yc2w2cXVYWDFTODBZQjlMVFNwWFJKeEs3OG5Rc3htczdWUktyZGt6?=
 =?utf-8?B?OWFSVmRYUjhOdk9CY0JSY1JVdzU2bGZZeEdCanJYUi84ZjBJRzJGZnRhNFdh?=
 =?utf-8?B?K1REVGJIdXJGUjc2WkxKbGVPL21kYlllM3IzWmUwSkJrNDNTVVZUdGR2cm94?=
 =?utf-8?B?bExDVzloNk80OU9LdXdMd0syNDV5S2pSaUl0eUxqVjhxSnZJV3FqclBuRDND?=
 =?utf-8?B?aHh4WGlSSHZmbVRZTjV5TEhLVUYwUk15M2hLWXpYbWtkRnoremtQQm5RcGhT?=
 =?utf-8?B?T1c0aXNQNGU2Nm9YTWlLT3d1N2pJdDlmU1BnUWFORE9DZnR6SGsvRXFxTnZo?=
 =?utf-8?B?YXpUMi9CTENQaFpWU2Q4R28za01HM013MmlMSERHeTFTdGxTbytQZzBORmZw?=
 =?utf-8?B?ZlAwQzJqYzFhcHg5dk5LQ3Zvc2QweVRaZXIyTE1SamtTN3VvL3NnRW1WSVIz?=
 =?utf-8?B?K0lXdDlHSXQ2YjgwODh2T3NWMkptYXZuSWVaOGZjR2t3d2JsSmxhMjBVVDNB?=
 =?utf-8?B?QTYrZm9Yb2hLNEE4ZjBpNTNxSjR6OERKUTJ2RFMrd3hvWGhFT0NzUTN5cFMz?=
 =?utf-8?B?aTlrYkJxRFk4OXdnRC9hUkVDazZpU1dwUFNOckpRcXVzN1E1Z1AyS2djM3JO?=
 =?utf-8?B?d3VKcjMwVHNQSHNjUTdneGZzNE56K3BjUjJGV0E3K3RQOXdHdEYxaExCbGRN?=
 =?utf-8?Q?0p5zCVEy3l+PHM2w=3D?=
X-Exchange-RoutingPolicyChecked: C8AigIfYEuYZMVsbxuKcBuPmIKrPGmBP3jo0QrSzYnmiWIxnuboBNx8r5niS/Z3x0nx+mNcRfVmhCs1WJk5+HYga5AbIANSh3qnU5LDPl+CDaDxX5tulPqZAJZf7L0xN9qE2evem09Kg1GLb1ZaW6dbqrmsAclpgtB/g98PpPIZRpJW94IiEuVlAxLBodjyIRY/YNMju4xc83jZBr9RQJwH4NnpiSqL5UF4yO/4hmuSUlZzaFF4Pwj5cNprQlx1/4t/uzwUxC66yJThvvSz/RYoSl4uGdrFdoo2/QElh3oJA3elIVefBAFfU8Xb3enYBcSMOHrDFS+MVAeR5lkWFoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f21e16a4-c7b0-4ce5-4e31-08df6656ed5f
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:26:04.6579 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oRThiQ0FJ7sI083/B9QosMjprx2Z+ZuBpM54x5wTB66q/zLfeN3JfzhS2rJNKDM675cNgtssAp1kAtycWv7/LRzdMkRJ3tWyPbFrkmyD/IE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4838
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:54 +0530]:
> Query size of VF debug error capture buffer to be allocated from GuC
> during VF initialization and allocate buffer for the same. A zero size
> indicates that the PF did not enable the feature and so skip allocation.
> Register the BO with GuC if allocated.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Daniele, Sashiko).
> 
> V1 -> V2:
> - Merge Query and register of VF debug error capture into one commit,
> separating guc log registration (Daniel).
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.c       |  70 ++++++++++--
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |   3 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h |  15 +++
>  drivers/gpu/drm/xe/xe_guc.c               |   4 +
>  drivers/gpu/drm/xe/xe_guc_capture.c       | 125 +++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_guc_capture.h       |   2 +
>  drivers/gpu/drm/xe/xe_uc.c                |   3 +-
>  7 files changed, 210 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index 8a202845441e..c8934197ab56 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -27,6 +27,7 @@
>  #include "xe_gt_sriov_vf.h"
>  #include "xe_gt_sriov_vf_types.h"
>  #include "xe_guc.h"
> +#include "xe_guc_capture.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_log.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -1417,23 +1418,32 @@ static int vf_post_migration_fixups(struct xe_gt *gt)
>  static int vf_post_migration_debug_logs(struct xe_gt *gt)
>  {
>  	struct xe_guc_log *log = &gt->uc.guc.log;
> -	int err;
> -
> -	if (!log->bo)
> -		return 0;
> +	struct xe_guc *guc = &gt->uc.guc;
> +	int err = 0;
>  
>  	/*
>  	 * We do not need to worry about xe_guc_log_size(log) == 0 or
> -	 * xe_guc_log_size(log) != xe_bo_size(log->bo), as this is a mismatch
> +	 * xe_guc_log_size(log) != xe_bo_size(log->bo) as this is a mismatch
>  	 * of GuC configuration and GuC fails with INCOMPATIBLE_VF_IMAGE_CONFIG
> -	 * error during migration.
> -	 * So, we can just proceed with BO registration at this step.
> +	 * error during migration. So, we can just proceed with BO registration
> +	 * at this step.
>  	 */
>  
> -	err = xe_guc_log_vf_register(log);
> -	if (err)
> -		xe_gt_err(gt, "Failed to register VF GuC log buffer\n");
> +	if (xe_guc_log_vf_enabled(log)) {
> +		err = xe_guc_log_vf_register(log);
> +		if (err) {
> +			xe_gt_sriov_err(gt, "Failed to register VF GuC log buffer\n");
> +			goto out_err;
> +		}
> +	}
>  
> +	if (xe_guc_capture_vf_enabled(guc)) {
> +		err = xe_guc_capture_vf_register_error_state(guc);
> +		if (err)
> +			xe_gt_sriov_err(gt, "Failed to register VF error state capture buffer\n");
> +	}
> +
> +out_err:
>  	return err;
>  }
>  
> @@ -1773,3 +1783,43 @@ int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
>  				 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
>  				 addr);
>  }
> +
> +/**
> + * xe_gt_sriov_vf_guc_debug_state_capture_buff_size() - Get the size of the
> + * GuC debug state capture buffer.
> + * @gt: the &xe_gt
> + * @size: the &size of the GuC debug state capture buffer
> + *
> + * With size is zero means either it is not supported or not enabled by PF.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt, u32 *size)
> +{
> +	int key = GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY;
> +
> +	if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
> +		*size = 0;
> +		return 0;
> +	}
> +
> +	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
> +}
> +
> +/**
> + * xe_gt_sriov_vf_register_debug_state_capt_buff() - Register the GuC debug
> + * state capture buffer for VF
> + * @gt: the &xe_gt
> + * @addr: the address of the GuC debug state capture buffer
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt, u64 addr)
> +{
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, IS_ALIGNED(addr, SZ_64));
> +
> +	return xe_guc_self_cfg64(&gt->uc.guc,
> +				 GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY,
> +				 addr);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index f055f6d3d953..e77dc0fbad65 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -48,4 +48,7 @@ bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
>  int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
>  int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
>  
> +int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt,
> +						     u32 *size);
> +int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt, u64 addr);
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> index 466f0abd9c28..ee16d4bbfde1 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> @@ -11,6 +11,8 @@
>  #include <linux/workqueue.h>
>  #include "xe_uc_fw_types.h"
>  
> +struct xe_bo;
> +
>  /**
>   * struct xe_gt_sriov_vf_selfconfig - VF configuration data.
>   */
> @@ -83,6 +85,17 @@ struct xe_gt_sriov_vf_migration {
>  	bool ggtt_need_fixes;
>  };
>  
> +/**
> + * struct xe_gt_sriov_vf_debug_log - VF debug log data.
> + */
> +struct xe_gt_sriov_vf_debug_log {
> +	/** @capture: GuC capture configuration. */
> +	struct {
> +		/** @capture.bo: buffer object for GuC capture. */
> +		struct xe_bo *bo;
> +	} capture;
> +};
> +
>  /**
>   * struct xe_gt_sriov_vf - GT level VF virtualization data.
>   */
> @@ -97,6 +110,8 @@ struct xe_gt_sriov_vf {
>  	struct xe_gt_sriov_vf_runtime runtime;
>  	/** @migration: migration data for the VF. */
>  	struct xe_gt_sriov_vf_migration migration;
> +	/** @debug: debug configuration for VF */
> +	struct xe_gt_sriov_vf_debug_log debug;
>  };
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 83a3c761eaff..155e942fa986 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -813,6 +813,10 @@ static int xe_guc_init_vf(struct xe_guc *guc)
>  		goto out;
>  
>  	ret = xe_guc_log_init(&guc->log);
> +	if (ret)
> +		goto out;
> +
> +	ret = xe_guc_capture_init(guc);
>  out:
>  	return ret;
>  }
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index 08871f0fe451..66ecd665eeb1 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -14,12 +14,14 @@
>  #include "regs/xe_engine_regs.h"
>  #include "regs/xe_gt_regs.h"
>  
> +#include "xe_bo.h"
>  #include "xe_bo_types.h"
>  #include "xe_device.h"
>  #include "xe_exec_queue_types.h"
>  #include "xe_gt.h"
>  #include "xe_gt_mcr.h"
>  #include "xe_gt_printk.h"
> +#include "xe_gt_sriov_printk.h"
>  #include "xe_guc.h"
>  #include "xe_guc_capture.h"
>  #include "xe_guc_capture_types.h"
> @@ -2147,6 +2149,86 @@ void xe_guc_capture_steered_list_init(struct xe_guc *guc)
>  	guc_capture_create_prealloc_nodes(guc);
>  }
>  
> +static size_t xe_guc_capture_buff_size(struct xe_guc *guc)
> +{
> +	struct xe_gt *gt = guc_to_gt(guc);
> +	char size_str[10];
> +	u32 size;
> +	int err;
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return 0;
> +
> +	err = xe_gt_sriov_vf_guc_debug_state_capture_buff_size(gt, &size);
> +	if (err) {
> +		xe_gt_err(gt, "Failed to query error state capture buffer size!\n");
> +		size = 0;
> +		goto out;
> +	}
> +
> +	if (!size) {
> +		xe_gt_dbg(gt, "VF error state capture not enabled by PF\n");
> +		goto out;
> +	}
> +
> +	string_get_size(size, 1, STRING_UNITS_2, size_str, sizeof(size_str));
> +	xe_gt_sriov_info(gt, "VF error state capture size is %s\n", size_str);
> +out:
> +	return PAGE_ALIGN(size);
> +}
> +
> +static void vf_guc_fini_capture(void *arg)
> +{
> +	struct xe_guc *guc = arg;
> +	struct xe_gt *gt = guc_to_gt(guc);
> +
> +	gt->sriov.vf.debug.capture.bo = NULL;
> +}
> +
> +static int guc_capture_vf_init(struct xe_guc *guc, size_t size)
> +{
> +	struct xe_device *xe = guc_to_xe(guc);
> +	struct xe_gt *gt = guc_to_gt(guc);
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	struct xe_bo *bo;
> +	int err;
> +
> +	if (!IS_SRIOV_VF(xe))
> +		return 0;
> +
> +	if (gt->sriov.vf.debug.capture.bo)
> +		return 0;
> +
> +	if (!size)
> +		return -EINVAL;
> +
> +	bo = xe_managed_bo_create_pin_map(xe, tile, size,
> +					  XE_BO_FLAG_VRAM_IF_DGFX(tile) |
> +					  XE_BO_FLAG_GGTT |
> +					  XE_BO_FLAG_GGTT_INVALIDATE |
> +					  XE_BO_FLAG_PINNED_NORESTORE |
> +					  xe_guc_bo_wa_flags(gt));
> +	if (IS_ERR(bo)) {
> +		err = PTR_ERR(bo);
> +		goto out_err;
> +	}
> +
> +	xe_map_memset(xe, &bo->vmap, 0, 0, xe_bo_size(bo));
> +	gt->sriov.vf.debug.capture.bo = bo;
> +
> +	err = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_capture, guc);
> +	if (err)
> +		goto out_err;
> +
> +	guc_capture_create_prealloc_nodes(guc);
> +
> +	return 0;
> +
> +out_err:
> +	xe_gt_sriov_err(gt, "Failed to initialize guc capture for VF %d\n", err);
> +	return err;
> +}
> +
>  /*
>   * xe_guc_capture_init - Init for GuC register capture
>   * @guc: The GuC object
> @@ -2158,6 +2240,15 @@ void xe_guc_capture_steered_list_init(struct xe_guc *guc)
>   */
>  int xe_guc_capture_init(struct xe_guc *guc)
>  {
> +	size_t size = 0;
> +
> +	if (IS_SRIOV_VF(guc_to_xe(guc))) {
> +		size = xe_guc_capture_buff_size(guc);
> +
> +		if (!size)
> +			return 0;
> +	}
> +
>  	guc->capture = drmm_kzalloc(guc_to_drm(guc), sizeof(*guc->capture), GFP_KERNEL);
>  	if (!guc->capture)
>  		return -ENOMEM;
> @@ -2167,5 +2258,37 @@ int xe_guc_capture_init(struct xe_guc *guc)
>  	INIT_LIST_HEAD(&guc->capture->outlist);
>  	INIT_LIST_HEAD(&guc->capture->cachelist);
>  
> -	return 0;
> +	return guc_capture_vf_init(guc, size);
> +}
> +
> +/**
> + * xe_guc_capture_vf_enabled - Check if VF error state capture is enabled
> + * @guc: The GuC object
> + *
> + * Returns: true if VF error state capture is enabled, false otherwise.
> + */
> +bool xe_guc_capture_vf_enabled(struct xe_guc *guc)
> +{
> +	return IS_SRIOV_VF(guc_to_xe(guc)) &&
> +		guc_to_gt(guc)->sriov.vf.debug.capture.bo;
> +}
> +
> +/**
> + * xe_guc_capture_vf_register_error_state - Register GuC error state capture
> + * buffer of the VF.
> + * @guc: The GuC object
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_capture_vf_register_error_state(struct xe_guc *guc)
> +{
> +	struct xe_gt *gt = guc_to_gt(guc);
> +	struct xe_bo *bo = gt->sriov.vf.debug.capture.bo;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	if (!xe_guc_capture_vf_enabled(guc))
> +		return 0;
> +
> +	return xe_gt_sriov_vf_register_debug_state_capt_buff(gt, xe_bo_ggtt_addr(bo));
>  }
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
> index fcd4f1298536..12f6cd66cf91 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.h
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.h
> @@ -59,5 +59,7 @@ void xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q);
>  void xe_guc_capture_steered_list_init(struct xe_guc *guc);
>  void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
>  int xe_guc_capture_init(struct xe_guc *guc);
> +bool xe_guc_capture_vf_enabled(struct xe_guc *guc);
> +int xe_guc_capture_vf_register_error_state(struct xe_guc *guc);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index 9c2c5e5b5252..870010037660 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
> @@ -14,6 +14,7 @@
>  #include "xe_gt_printk.h"
>  #include "xe_gt_sriov_vf.h"
>  #include "xe_guc.h"
> +#include "xe_guc_capture.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_log.h"
>  #include "xe_guc_pc.h"
> @@ -303,7 +304,7 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>  	if (err)
>  		return err;
>  
> -	return 0;
> +	return xe_guc_capture_vf_register_error_state(&uc->guc);

This happens after submission is enabled and default LRCs are
recorded, so a hang there won't be captured. Can we register right
after xe_gt_sriov_vf_connect()?

Thanks,
Piotr

>  }
>  
>  /*
> -- 
> 2.53.0
> 

-- 
