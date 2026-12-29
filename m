Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5A3606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 05:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mrXqWBhl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1333610E4DC;
	Tue, 29 Dec 2026 05:56:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B66110E3EA;
 Tue, 29 Dec 2026 05:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798523756; x=1830059756;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Re7VTH+SN/ZwGsxIazSz9qQ++V8zLXXyEwyio1t+2eI=;
 b=mrXqWBhlTutQjyK46hKpWprbw6dS9Q8Jbdd4DlJlvxXAnpDpFt3pM053
 FJnC1rYI9IbHDmX4j8Cy9oKUXu1OUUxFqCx7g7seofzaosyvdDBwLaL/M
 1Zj/khOs0eVtWmSXeArq/0T2JdmK39RWpGKmz9marh437jkQYPgkivFyC
 HBNU63gcWQlVJ7JKe9S7YCKUxtpIfpOwkUamVNMKDqXctvXGKj9Z8MAA/
 0ZMIyR6udwKLzf5+lgdPBv0qmBB1BCDpUprRU9VczNtdLysloBvGRxMOW
 hWNoq4bw3i8nERgzTXHbnO1zWyvuYxA86e2wzYwRTKnfkj5IvNaOnE99o A==;
X-CSE-ConnectionGUID: sE5LGat6RSqlBUQ6YNsx4A==
X-CSE-MsgGUID: C3IRde09SaWwckqPx+vrzw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7392242"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7392242"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 21:55:55 -0800
X-CSE-ConnectionGUID: K6W1rF/NS16NO+PpYx1doA==
X-CSE-MsgGUID: TZAxC6VhTJGzk0+qMg+psw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20262595"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 21:55:55 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 21:55:54 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 21:55:54 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.56) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 21:55:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mIU2JTxalNpe+q43kcbOwzvKKW4dYR0DzYXFONlpC0/sg8TUj4ItDKsfLglg2SVzKDNDkibmKqRGIDL7SHtPG8rgs6iOhjh0opdsjcZUGqnEowlEgRTPCZDlG7wV2i2KobMa7ehUDvKbFG0F2L6AduWu/P5CV41WZw2uetvsFEm2dAH2upP/hkmjztYUBDcuF/bTKHG+5GciuzAjycLvfad32Hx9T0Eq2rAcofxpqhKBLAWcEoctNjI7TC8RRmD3ClrUGDgGsO7LEoN9JiOTxUDwTRp5RwwS5G3tRTrFoALTlRtJsS7vGWfOwha+mKsf4qUsYyBertlOhRDqdvgMsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Re7VTH+SN/ZwGsxIazSz9qQ++V8zLXXyEwyio1t+2eI=;
 b=Wtz54f6CIynTkILpu7HEIjtChxqQog4bGEANS+h4gTOMMwgTOphvcMFoLf6cAhJGmMc5nH3DNZIRbUPkZEpzEcphMU9s8gqyXt4x1SXySkgEBwAX6oRbJdx9kBzqm+zFjwsoExauRiTWWLy7UK5+JKR/W9eJaka4hqEaj2dYsMSFqFgqS2IcBtN0/Mv1S0JPnqMTDvzI18tCV+LWVT17yE7KkmjpQKrz1dfj40oKR6jHNqxH/6OVjA351bsu3ewMfarKkRgdz+xEB9oQ9q4Ug2hXDA1ehbk+qIvpHJ3cTVnJVOtr8RawdvzhsYgnObSAEmv04ynkRMHcIzH9rKSxFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS0PR11MB8017.namprd11.prod.outlook.com
 (2603:10b6:8:115::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 05:55:47 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 05:55:46 +0000
Message-ID: <ebe16d71-88aa-46ed-a024-2cfd93fa2d82@intel.com>
Date: Tue, 29 Dec 2026 11:25:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/16] drm/i915/dp: Add the MSA placement Data M/N WA
 computation
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-2-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-2-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0013.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS0PR11MB8017:EE_
X-MS-Office365-Filtering-Correlation-Id: 22d822c4-e3d2-45c7-b1c7-08df6570620f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|22082099003|18002099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261009221227099003|261102123227099003|6133799003|11063799006|56012099006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: +i95JILy72sXo9Z8u5ImdCJYM1XB6d6dz9fU8AeLmBVVtbe5s8scKpy/ebG7UHg/VRTHndwNZ3gitEr2YOwrNnOcU0jjGEVgk4xlmCaveBFfibkpRiGCWRK36dXi9fRD3q3hwd/fACeAN4J/S7zeTsIhfPwHyuWKyDFN1de6tBH1IOvLkHIjBJpfWDmQsUIMI0R5J36UVwcf3K4e2wW45sjkF6XB01a8qS77uMNjby7Dv0L1y20Qvw1wG/IBJ6h/dtfnjrQt8diiZi+gkTPA+SavAh0Q0JehfQsQAFSy+P/GyVjppC97bGLUM7b1ZFAoFzZ3IXMGMPPUrTF9xwgRndge9fkbcL/MkpMs2u8J8tzSLSwe/f5qncPZjiUcmsKZqxh1pgwmDMMpSWxnZEmW39dUA1UkS6es0gbbj6sVQLXfvpQ+6aglqGWVtQ9xzMIIkVTxpWswk0u0YP39IxtiFu1rQzX/0dhfMjBfPq22CsMFEyGXcK3D9vkKLCnzaWc+N5HxwZDGSdO7vRL4V4czxfElbOo9M/auf8hwpR6cMTAs/w9btMay7JhBKRmtS6V7JmfKiKaaxGD/5Y+mqjVjJB37pV0oHT0nN80VseS5fKQAyRUklXssc0mq5wMA4al0uafo/8rO5pTg2LhrcpuAnsQ9oGTaC1ErGbW8kpLYIYk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261009221227099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cEdTVjRLOUF2eHEvcXFZeGpkNGVuZU9YZ0ZQb2tpMGZMcnlTSEp0aElRNlVV?=
 =?utf-8?B?NWFrSVBVWFR3UDc0U3B2OHBaZWVIcFdtSElrNXJoamhKNzlBakdrYVFTWWY1?=
 =?utf-8?B?QlZ6SFYvUlVEamtaZFBtY3gxOFV5QUx0OEZqMGM0aHNkdmd6VGF6eHZKaS9O?=
 =?utf-8?B?dWsvcVNhbGJ0UXYrLzltOGUyUWROcWU0T1JrYUdkT3BvWFlEUXYvdkVrL0Z0?=
 =?utf-8?B?MWRYeEJkNTQ0N0cyNlBaeklDc0tSMnYyNEg0KzNKVWdHM2xUSkg2S1ova3lr?=
 =?utf-8?B?b2UrbXRKVGVaeGJyY20xdlJ6YURHZEdMd25CM1dqekR0eWxBcUp2bTlEcVlT?=
 =?utf-8?B?QzFXVUIyM3Bhc2hSNURmVEd6UkUweFlKdEhpUHVYZXgvZ1c5bHRpelNyRVpC?=
 =?utf-8?B?MzB5d1ZyampJakNTejdLc05WVllNRU5mNkQzQlVzdndFVGNyaUQ3MVVFejc4?=
 =?utf-8?B?blU3ZGZTRktpRmVIdjU2WFlsZGRPSUk0SXdrN3FNbDdNRFFMenc0V3ZEQ3R6?=
 =?utf-8?B?eldoajdWOXpGRHd2WDFYbHc0TjVIQW5uOU4rNFlOdUd3RGs0M2JsU1ErZTVG?=
 =?utf-8?B?YzYzOHJzOUl2S3FQM0diV3UxWlhLbjNMUmVERkxBV3pEUi9LTWVpRWJrQmJp?=
 =?utf-8?B?U2tmamRtYzdQSVJ6M0YwRkt0K1lSSnljNTFtY3h1MDZYMHhqTy8xbTZOMWRG?=
 =?utf-8?B?MFA2dXhvNVlMdmF0NWQ2d3VDSHpFU0JwQ2NRdHBnaGxlZGthT1c3ckIxUWYr?=
 =?utf-8?B?a1Z2bHd6Sks0SHNYMURhbXBlVUF3MVpDbS91UkxCRmtpZWdHb2xQYVRrbXpM?=
 =?utf-8?B?NEJnQXg4c1BRV3FIb0JweUdEdW8zaGxlMExhdHJFSkFnM2JYT3A0QkZVUkhB?=
 =?utf-8?B?RW9kdzdzYkM1VlN0K3FrRkk1YTB1OW5aMTE4b1ZESU1iVGxUMktFRXpkWVNh?=
 =?utf-8?B?bEhoenp1U3FpaktKMmRrak13K0xBejhsbGtzYzFxaGJ0cHY2a3NUZkRPaVVZ?=
 =?utf-8?B?bi9mNU53ZEFTOFlDTjNZaUV6by96WDZsSnVzckE5dUhLM3ovdmsvcnpjajk1?=
 =?utf-8?B?Z3Q0c05ZMzRTbFVXcDlBQVVCbXk3VHdUWlJPMU0wb00rOVFlazUwZ3lOd2ti?=
 =?utf-8?B?aXNCU3dERnNXUmZKNDBpbWU0T2c4TFFLTmZOYlhJc0VVa1pQYlJPVnEvYUpw?=
 =?utf-8?B?ZDRJWk40QlpXenRZUjF6cTZsMXFiSWJMOUN2b1VBc0ErNWhwQ3lza25lUTU0?=
 =?utf-8?B?TklTUm53am9teDFiS1oweFQzclphZy93SUsxYjV1OTNia2ZXbExZOWR0VGZ0?=
 =?utf-8?B?ekEwenJGdEZ1cTA0djE2RllPc0dZaW9pYkJSc2JMV1k5bGJESE5TUjFyNXpr?=
 =?utf-8?B?U2FNY3ptSlNsQ2tkSVMvR0NBMTZpQ1k3bTdUV29qYnZXNnYxcjdRaWtDTTdo?=
 =?utf-8?B?MkRLMytXaExUSjBwdDBqODZXVkdWUmQ2WSs1UHQ3Z2E0ZnFORWZyNmVsRit3?=
 =?utf-8?B?TnJqYk9DajA4bTdJcmt1eU8vQVlETHB4cmdsdW56VTZDV3RCU0lmWjZEbjd6?=
 =?utf-8?B?Tkpaa1pmRm0zUjdrWmYwS2VTQ3RoWDArVm5Jb2RqbS9uVytqV0VaYzVCNlFj?=
 =?utf-8?B?cnBqbEZpZzVHVUVqSWRCcWUxa2UzQ3M0RmVLYW1sOC9XOXgyZ0FidGZUVWxD?=
 =?utf-8?B?Z2N3WFNxRkdlcXZGV2pJckFRcjlrZTBrVGlWZGsyTXYvTTZSOEtEaEYwYThD?=
 =?utf-8?B?a3hNU3dibll2Q2xEbEFiNE1sZjA3d3R0aTZTK1BXSWJLS1JubG1USWJhNFRE?=
 =?utf-8?B?OS9ubGRieEpmMkZpYVoyaUpJZ04xQ21ySlFESjE5ZGgzbHVGZ241dGlRWW9a?=
 =?utf-8?B?MWViZ21ocW43TWd6N1htYmxFZUZPU0ZsaHpmbXU5Y3ZmNlU5NkttTSsxODNI?=
 =?utf-8?B?aWwyclJENjlpZjRiZjAxYWRwU3lTWWtsRnovK1VqNzdVSEp0VGpHcU1pWXBZ?=
 =?utf-8?B?aTRBUUt3eFo0aEc0UkNFV3hhRFVGZlZybllIUmlOV1VSRFIrb29HbjE4cGF6?=
 =?utf-8?B?L0psbzF4aFpqWE1ieHUxYVBNK21EN1RGSzdJSDZSN3ViQXJiUDhGM0pmY2dR?=
 =?utf-8?B?RUJ0VmpmRmdhN3NoZWd0RU9TODlQc1NQQWFRK05rd2V2UHltbnZWZ1MrQTRC?=
 =?utf-8?B?djdEb1JQYXBlK3hGVmIyM1FXSWM4QW1jWEdaaDBib1hlUHBVMldPdkRUVk9W?=
 =?utf-8?B?NlVKc0tIL0x0TG4xb1cya3hOVDV6SDlORi8zZ0FPOWZRQVQ1bUY1aXN4YTVz?=
 =?utf-8?B?UDRFd1E5VVpUbmNaVWd6RjhPaHB3aUtZWnBlNEVxSlV1ZVJGR3RmeWZzVnlY?=
 =?utf-8?Q?Cg8L8HSxJZGwMEkg=3D?=
X-Exchange-RoutingPolicyChecked: kgojW04vMQWtrjSTPlTYtJvjsp25FeMnTZG6NDf9XoVzFpSB8Ix05hWN68v/HsmWyaG1Iyi2wyIeYwE209IjTa4xqXqzXYD8ZpiLmqSxqtb0EQ122CxImRrBaIxqkmMlJ/ecBoYHnYXZuKMeT0A5ghTDLC8PoQg5icq7P/9AmiWqQtp0A22yt7q4X5le5g8fWiO3gZJgUr6rvW9Imwrrrbf8SoSxok31JesMy12niiDeSMWBGSOLamBd5Ibg5zDzwxoA+WR8TL9ppuIjpr5XWKZF0onjEx/wRdSy6+G9NqhatlYnFVuFb0ZIDJDmDhUDcvo5Y0Pya02hMysvpFND4Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 22d822c4-e3d2-45c7-b1c7-08df6570620f
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 05:55:46.9297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2VCvkTFpM+UcJ+6WhwIKvzUNVyMDPF8xsGObHmYfRsCq/TWVyOjFhUBHlNeM7MGn8//RZrLnkkRQR9lcB2HxKV4T2S0/kzm9EnrBNJJT1pw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8017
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Some legacy TCONs can't handle an Audio SDP followed immediately by the
> MSA. With the pixel based timing generator the active data, paced by the
> Data M/N, ends before the end of line of the timing generator, paced by
> the Link M/N. This leaves a window in which an SDP can be inserted right
> before the MSA.
>
> Bspec describes a workaround adjusting the Data M/N so that either there
> is no such window, or there is a gap between the Audio SDP and the MSA:
>
> - Find the end of line of the timing and data DDAs in the last TU.
> - Shift the data end of line right, towards the timing end of line or
>    into the next TU, by lowering the Data M.
> - If H. Blank can't support basic audio after that, shift the data end
>    of line left instead, by raising the Data M. This requires the Data M/N
>    ratio not to exceed 1.0, and the Audio Hblank Early programming to be
>    adjusted, which needs an H. Active larger than 512 pixels.
>
> Add a helper computing the adjusted Data M/N for a given link
> configuration, based on the bits transmitted per active line, and
> tracking in the link M/N state whether the end of line was shifted left.
> Unlike intel_link_compute_m_n(), which rounds the Data M down, round it
> up in all cases, following the Bspec CEILING in the fixed N math and its
> recommendation to round M up. The helper will be used by follow-up
> changes.
>
> Bspec: 68922
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>   .../drm/i915/display/intel_crtc_state_dump.c  |   5 +-
>   .../drm/i915/display/intel_display_types.h    |   5 +
>   drivers/gpu/drm/i915/display/intel_dp.c       | 444 ++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_dp.h       |   4 +
>   4 files changed, 456 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> index 57e64dda79c1..708b07075bcb 100644
> --- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> +++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> @@ -37,11 +37,12 @@ intel_dump_m_n_config(struct drm_printer *p,
>   		      const struct intel_link_m_n *m_n)
>   {
>   	drm_printf(p,
> -		   "%s: lanes: %i; data_m: %u, data_n: %u, link_m: %u, link_n: %u, tu: %u, bypass_m_n_ratio_limit: %s\n",
> +		   "%s: lanes: %i; data_m: %u, data_n: %u, link_m: %u, link_n: %u, tu: %u, bypass_m_n_ratio_limit: %s, msa_wa_shift_left: %s\n",
>   		   id, lane_count,
>   		   m_n->data_m, m_n->data_n,
>   		   m_n->link_m, m_n->link_n, m_n->tu,
> -		   str_yes_no(m_n->bypass_m_n_ratio_limit));
> +		   str_yes_no(m_n->bypass_m_n_ratio_limit),
> +		   str_yes_no(m_n->msa_wa_shift_left));
>   }
>   
>   static void
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 514ca067e139..d1d775314d6d 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -977,6 +977,11 @@ struct intel_link_m_n {
>   	u32 link_n;
>   	/* Wa_14021768792 for linkm/n ratio > 10 */
>   	bool bypass_m_n_ratio_limit;
> +	/*
> +	 * Wa_14027342164: Data end of line shifted left, requiring the
> +	 * Audio Hblank Early adjustment. Computed only, not read out.
> +	 */
> +	bool msa_wa_shift_left;
>   };
>   
>   struct intel_csc_matrix {
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index bc7d86d83cc9..e9ce38152455 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -30,6 +30,7 @@
>   #include <linux/iopoll.h>
>   #include <linux/log2.h>
>   #include <linux/math.h>
> +#include <linux/math64.h>
>   #include <linux/notifier.h>
>   #include <linux/seq_buf.h>
>   #include <linux/slab.h>
> @@ -1385,6 +1386,449 @@ void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
>   		    m_n_ratio, max_m_n_ratio);
>   }
>   
> +/*
> + * Wa_14027342164: MSA placement Data M/N workaround
> + *
> + * Some legacy TCONs can't handle an Audio SDP followed immediately by the
> + * MSA. With the pixel based timing generator the active data (Data M/N)
> + * ends before the end of line of the timing generator (Link M/N), leaving
> + * a window in which an SDP can be inserted right before the MSA. Adjust the
> + * Data M/N so that there is either no such window, or there is a gap between
> + * the Audio SDP and the MSA. See Bspec 68922 "Calculating Data M and Data N
> + * to Avoid Back-to-Back SDP followed by MSA in SST". The first line of each
> + * formula chain below is the Bspec's, the following lines are rearrangements.
> + *
> + * Notation:
> + *   L     = 8 * lanes, the bits carried per link symbol clock on all lanes
> + *           (bits_per_clk)
> + *   M, N  = the Data M/N, N being MSA_WA_DATA_N
> + *   Alloc = 64 * M / N, the number of data slots in each TU
> + *   shift = the symbol clocks the data end of line is moved by
> + *   _xN   = scaled by N, _q16 = scaled by 2^16, to stay in integer math
> + *   guard band = 2 symbol clocks, added to the shift right, to Total_Clks_Reqd
> + *           before the shift left (on top of the 2 it already includes for the gap
> + *           after the Audio SDP), and to the shift left case 2
> + *
> + * Where the line ends
> + *
> + * A TU is 64 link symbol clocks. The first Alloc of them, the data region,
> + * carry data and the rest, the idle part, don't. A line's bits fill whole TUs
> + * and a last, partly filled one. In the last TU, T_DDA_eol is where the timing
> + * generator ends the line, where the MSA goes out, and D_DDA_eol is where the
> + * data ends, always before T_DDA_eol:
> + *
> + *   |dddddddddddddddddddddddddd........|    d: data slot, .: idle slot
> + *            D       T
> + *
> + *   Total_TUs = active_bits / (Alloc * L)
> + *             = active_bits * N / (64 * L * M)          substitute Alloc, multiply by N / N
> + *             = tu_alloc_num_xN / tu_alloc_den_xN       tu_alloc_num_xN = active_bits * N,
> + *                                                       tu_alloc_den_xN = 64 * L * M
> + *
> + *   tu_alloc_num_xN = full_tus * tu_alloc_den_xN + rem_xN
> + *                                                       integer division: the whole TUs and the
> + *                                                       line's bits in the last TU
> + *   Total_TUs = full_tus + rem_xN / tu_alloc_den_xN     divide by tu_alloc_den_xN
> + *
> + *   Last_Partial_TU = Total_TUs - FLOOR(Total_TUs)
> + *                   = rem_xN / tu_alloc_den_xN          FLOOR(Total_TUs) = full_tus
> + *
> + * E.g. Total_TUs = 40.5: full_tus = 40, Last_Partial_TU = 0.5. If rem_xN is 0 the
> + * last TU is full: Last_Partial_TU = 1, so rem_xN = tu_alloc_den_xN.
> + *
> + *   T_DDA_eol = Last_Partial_TU * 64
> + *             = rem_xN / (L * M)                        substitute Last_Partial_TU,
> + *                                                       tu_alloc_den_xN
> + *   D_DDA_eol = T_DDA_eol * M / N
> + *             = rem_xN / (L * N)                        substitute T_DDA_eol
> + *   Alloc     = 64 * M / N
> + *             = tu_alloc_den_xN / (L * N)               64 * M = tu_alloc_den_xN / L
> + *
> + * Shift right (WA_Delay_Right)
> + *
> + * Move the data end of line later, so that no SDP can precede the MSA. It has to
> + * land on a data slot at or after T_DDA_eol, plus a guard band of 2 clocks.
> + *
> + * Case 1: T_DDA_eol < Alloc                             T_DDA_eol in the data region: move the
> + *                                                       data end up to it
> + *   rem_xN * N < tu_alloc_den_xN * M                    substitute, cross-multiply
> + *     shift = T_DDA_eol - D_DDA_eol
> + *           = rem_xN * (N - M) / (L * M * N)            substitute, common denominator
> + *
> + * Case 2: otherwise                                     T_DDA_eol in the idle part: move the data
> + *                                                       end to the end of the data region
> + *     shift = Alloc - D_DDA_eol
> + *           = (tu_alloc_den_xN - rem_xN) / (L * N)      substitute
> + *
> + * The shift is rounded up, then shift += 2. In case 2 the guard band carries the
> + * data end from the end of the data region into the next TU. The shift is applied
> + * on the line's bits, new_bits = active_bits - shift * L (WA_Adjusted_BPP): a
> + * smaller Data M spreads the same bits over a bit more link time, moving the data
> + * end later.
> + *
> + * Audio check
> + *
> + * The shifted data end uses up H. Blank past T_DDA_eol. The new Data M, for the
> + * shifted bits, gives the new end of line for the original active_bits, with
> + * New_D_DDA_eol = new_rem_xN / (L * N) in the new last TU. Original_Clks_in_HBLNK
> + * are the clocks in H. Blank.
> + *
> + * Total_Clks_Reqd, the clocks H. Blank has to hold, is for basic audio (48 kHz, up to 2
> + * samples), the BS symbols and the FEC symbols (with FEC), plus a 2 clock gap after the
> + * Audio SDP. Higher audio rates are not accounted for.
> + *
> + *   Total_Clks_Reqd = Basic_Audio + BS_Symbols + FEC + 2
> + *
> + * The lost clocks:
> + *
> + * Case 1: new_full_tus == full_tus                      the data end stayed in the last TU: the
> + *                                                       clocks lost are its distance past
> + *                                                       T_DDA_eol
> + *     Clks_Lost_in_HBLNK = New_D_DDA_eol - T_DDA_eol
> + *
> + * Case 2: new_full_tus == full_tus + 1                  the data end moved to the next TU: the
> + *                                                       clocks lost are the rest of the TU after
> + *                                                       T_DDA_eol plus its distance into the next
> + *                                                       TU
> + *     Clks_Lost_in_HBLNK = (64 - T_DDA_eol) + New_D_DDA_eol
> + *
> + * Clks_Remaining_in_HBLNK > Total_Clks_Reqd             what is left of H. Blank exceeds the
> + *                                                       audio's needs: the shift right is enough
> + *   Original_Clks_in_HBLNK - Clks_Lost_in_HBLNK > Total_Clks_Reqd
> + *                                                       substitute Clks_Remaining_in_HBLNK
> + *   hblank_clks_q16 > lost_q16 + (clks_reqd << 16)      move Clks_Lost_in_HBLNK, in Q16
> + *
> + * Shift left (WA_Delay_Left)
> + *
> + * If the audio does not fit, move the data end of line earlier instead, and
> + * adjust the Audio Hblank Early programming accordingly.
> + * Total_Clks_Reqd is first increased by 2, to keep a gap between the SDP and the
> + * MSA. No data can end in a TU's idle part and it carries no data, so it doesn't
> + * count in the shift.
> + *
> + * Case 1: Total_Clks_Reqd < D_DDA_eol                   stays in the last TU: move the data end
> + *                                                       left by the required clocks
> + *   Total_Clks_Reqd * L * N < rem_xN                    substitute D_DDA_eol, multiply by L * N
> + *     shift = Total_Clks_Reqd
> + *
> + * Case 2: Total_Clks_Reqd - D_DDA_eol < 64 - Alloc      reaches the previous idle part: move the
> + *                                                       data end to the end of the previous data
> + *                                                       region, plus the guard band
> + *   Total_Clks_Reqd * L * N < rem_xN + 64 * (L * N - L * M)
> + *                                                       substitute D_DDA_eol, Alloc,
> + *                                                       tu_alloc_den_xN, multiply by L * N
> + *     shift = D_DDA_eol + 2
> + *           = rem_xN / (L * N) + 2                      substitute D_DDA_eol
> + *
> + * Case 3: otherwise                                     reaches the previous data region: move the
> + *                                                       data end there
> + *     shift = Total_Clks_Reqd - (64 - Alloc)
> + *           = (Total_Clks_Reqd * N - 64 * N + 64 * M) / N
> + *                                                       substitute Alloc, common denominator
> + *
> + * The shift is rounded up. It is applied on the line's bits, new_bits =
> + * active_bits + shift * L, which gives a larger Data M, moving the data end
> + * earlier.
> + */
> +#define MSA_WA_TU_SIZE		64ULL
> +#define MSA_WA_DATA_N		0x800000ULL
> +#define MSA_WA_FRAC_SHIFT	16
> +/* Bspec Ovrhd_Symbol, the overhead symbols of a DSC line, in bits */
> +#define MSA_WA_DSC_OVRHD_BITS	(4 * 8)
> +
> +/* Where the line ends for a Data M, see msa_wa_end_of_line() */
> +struct intel_dp_msa_wa_eol {
> +	u64 m;		/* the Data M */
> +	u64 full_tus;	/* the number of whole TUs of the line */
> +	u64 rem_xN;	/* the line's bits in the last TU, scaled by N */
> +};
> +
> +/*
> + * Data M for a fixed Data N (Bspec fixed N math, without the SSC term), rounded
> + * up, also when recomputing it for the WA shifts.
> + *
> + * TODO: Account for the Bspec SSC efficiency. It is taken as 1 here, as in the
> + * regular 8b/10b SST Data M/N computation, i.e. the link is assumed to be
> + * spread-free.
> + */
> +static u64 msa_wa_data_m(u64 hactive, u64 pixel_clock, int link_rate,
> +			 u64 lane_count, bool fec_enable, u64 active_bits)
> +{
> +	/* 8b/10b FEC overhead 2.4% */
> +	u64 efficiency_x1000 = fec_enable ? 976 : 1000;
> +
> +	return mul_u64_u64_div_u64_roundup(pixel_clock * active_bits * 1000,
> +					   MSA_WA_DATA_N,
> +					   hactive * intel_dp_link_symbol_clock(link_rate) *
> +					   lane_count * 8 * efficiency_x1000);
> +}
> +
> +/*
> + * Link symbol clocks required in H. Blank for basic audio, BS and FEC symbols,
> + * plus a gap after the Audio SDP (the Bspec Total_Clks_Reqd).
> + */
> +static int msa_wa_hblank_clks_reqd(int htotal, int pixel_clock,
> +				   int lane_count, bool fec_enable)
> +{
> +	int samples, packets, clks;
> +
> +	/* 48000 / (Vtotal * Refresh_Rate) = 48 * htotal / pixel_clock, pixel clock in kHz */
> +	samples = DIV_ROUND_UP(48 * htotal, pixel_clock);
> +	packets = DIV_ROUND_UP(samples + 1, 2);
> +
> +	clks = (packets * 20 + 16) / lane_count;	/* basic audio */
> +	clks += 4 + 3 * (4 / lane_count);		/* BS symbols */
> +	if (fec_enable)
> +		clks += lane_count == 1 ? 13 : 7;	/* FEC symbols */

For the FEC overhead, Bspec doesn't seem to check whether FEC is 
enabled, the overhead based on the lane count is always counted.

I think we should add this overhead only if FEC is enabled, but it would 
be good to check once.


> +
> +	/* ensure there will be a gap after the Audio SDP */
> +	return clks + 2;
> +}
> +
> +/*
> + * Bits transmitted per active line, the Bspec "Hactive * bpp_with_Hblank_Increment"
> + * term for an 8b/10b SST stream: accounts for the H. Active padding without DSC
> + * and for the chunk padding, EOC and overhead symbols with DSC.
> + */
> +static int intel_dp_msa_wa_active_bits(int hactive, int bpp_x16, int lane_count,
> +				       int dsc_slice_count)
> +{
> +	int bits_per_clk = 8 * lane_count;
> +	int padded_hactive = ALIGN(hactive, 4);
> +	int symbol_cycles;
> +
> +	if (!dsc_slice_count)
> +		return fxp_q4_to_int_roundup(padded_hactive * bpp_x16);
> +
> +	symbol_cycles = drm_dp_link_symbol_cycles(lane_count, hactive, dsc_slice_count,
> +						  bpp_x16, 8, false);
> +
> +	return symbol_cycles * bits_per_clk + MSA_WA_DSC_OVRHD_BITS;
> +}
> +
> +static u64 msa_wa_tu_alloc_bits_xN(u64 m, u64 bits_per_clk)
> +{
> +	return MSA_WA_TU_SIZE * bits_per_clk * m;
> +}
> +
> +/*
> + * Where the line ends for the given Data M: fills @eol with the Data M, the
> + * number of whole TUs of the line and the line's bits in the last TU, scaled
> + * by N.
> + */
> +static void msa_wa_end_of_line(struct intel_dp_msa_wa_eol *eol,
> +			       u64 active_bits, u64 m, u64 bits_per_clk)
> +{
> +	u64 tu_alloc_den_xN = msa_wa_tu_alloc_bits_xN(m, bits_per_clk);
> +	u64 rem_xN;
> +
> +	eol->m = m;
> +	eol->full_tus = div64_u64_rem(active_bits * MSA_WA_DATA_N, tu_alloc_den_xN, &rem_xN);
> +
> +	/* The last TU is full */
> +	if (!rem_xN)
> +		rem_xN = tu_alloc_den_xN;
> +
> +	eol->rem_xN = rem_xN;

In case rem_xN is 0, i.e. no partial TU, we store a full TU worth of 
bits as the remainder, but full_tus is not reduced.

I think full_tus should be reduced by 1.

Lets say, If the line is exactly K TUs, the total should be:

K - 1 full TUs + the last TU bits (a full TU), i.e. K.


With the suggested change, after the shift right we get:
K - 1 + 1 full TUs + the shifted partial TU, i.e. K + 1, so new_full_tus 
== full_tus + 1, and the clocks lost are (64 - T) + New_D.

Without the fix, the old line is counted as K full TUs + the last TU, 
i.e. K + 1, so after the shift right new_full_tus == full_tus.

With this, the special case in msa_wa_hblank_clks_lost_q16() sees the 
new data end before T in the same TU, counts all of H. Blank as lost, 
and we end up with a shift left where Bspec would shift right.


> +}
> +
> +/* Shift right: the symbol clocks to move the data end of line later by */
> +static u64 msa_wa_shift_right(const struct intel_dp_msa_wa_eol *eol, u64 bits_per_clk)
> +{
> +	const u64 n = MSA_WA_DATA_N;
> +	const u64 m = eol->m, rem_xN = eol->rem_xN;
> +	u64 bits_per_clk_xN = bits_per_clk * n;
> +	u64 tu_alloc_den_xN = msa_wa_tu_alloc_bits_xN(m, bits_per_clk);
> +	u64 shift;
> +
> +	if (rem_xN * n < m * tu_alloc_den_xN) {
> +		/* Shift right: Case 1 */
> +		shift = DIV64_U64_ROUND_UP(rem_xN * (n - m), bits_per_clk_xN * m);
> +	} else {
> +		/* Shift right: Case 2 */
> +		shift = DIV64_U64_ROUND_UP(tu_alloc_den_xN - rem_xN, bits_per_clk_xN);
> +	}
> +
> +	return shift + 2;

As per Bspec, we need to account for BS_Symbol_Shift for the different 
lane counts (x4: 0, x2: 2, x1: 4), i.e.

WA_Delay_Right + 2 + BS_Symbol_Shift.


> +}
> +
> +/* The symbol clocks of H. Blank used up by the shifted data end of line, in Q16 */
> +static u64 msa_wa_hblank_clks_lost_q16(const struct intel_dp_msa_wa_eol *eol,
> +				       const struct intel_dp_msa_wa_eol *new_eol,
> +				       u64 bits_per_clk, u64 hblank_clks_q16)
> +{
> +	const u64 m = eol->m, full_tus = eol->full_tus, rem_xN = eol->rem_xN;
> +	const u64 new_full_tus = new_eol->full_tus, new_rem_xN = new_eol->rem_xN;
> +	/* Round conservatively: T_DDA_eol down, New_D_DDA_eol up */
> +	u64 t_eol_q16 = div64_u64(rem_xN << MSA_WA_FRAC_SHIFT, bits_per_clk * m);
> +	u64 new_d_eol_q16 = DIV64_U64_ROUND_UP(new_rem_xN << MSA_WA_FRAC_SHIFT,
> +					       bits_per_clk * MSA_WA_DATA_N);
> +
> +	/* Audio check: Case 1 */
> +	if (new_full_tus == full_tus) {
> +		/*
> +		 * A line ending exactly on a TU boundary has a full last TU, with
> +		 * T_DDA_eol at its end (Last_Partial_TU = 1). The shifted data end
> +		 * spills into a new TU, but new_full_tus doesn't count it, as the
> +		 * Bspec TU counting counts the full TU both in full_tus and as the
> +		 * partial TU. The data end, a few clocks into the new TU, then
> +		 * looks like it is in the last TU before T_DDA_eol, which a shift
> +		 * right can't do otherwise. The clocks lost can't be trusted then,
> +		 * so force a shift left, by counting all of H. Blank as lost: it
> +		 * doesn't depend on them and is the conservative choice.
> +		 */
> +		if (new_d_eol_q16 < t_eol_q16)
> +			return hblank_clks_q16;

As mentioned above, with suggested change, full_tus reduced by 1 in 
msa_wa_end_of_line() for a full last TU, the shifted data end is 
correctly seen in the next TU, so this special case isn't needed.

Bspec also ends up with a shift right for such lines, so all good.


> +
> +		return new_d_eol_q16 - t_eol_q16;
> +	}
> +
> +	/* Audio check: Case 2 */
> +	if (new_full_tus == full_tus + 1)
> +		return (MSA_WA_TU_SIZE << MSA_WA_FRAC_SHIFT) - t_eol_q16 + new_d_eol_q16;

Hmm this open-coded shift seems to be used in multiple places.

Perhaps add a helper to convert to Q16, similar to fxp_q4_from_int(), 
for readability.


> +
> +	/* Moved by more than a TU, not expected: all of H. Blank counts as lost */
> +	return hblank_clks_q16;
> +}
> +
> +/* The symbol clocks in H. Blank (Original_Clks_in_HBLNK), in Q16, rounded down */
> +static u64 msa_wa_hblank_clks_q16(int hactive, int htotal, int pixel_clock, int link_rate)
> +{
> +	u64 hblank = htotal - hactive;
> +
> +	return div_u64(hblank * intel_dp_link_symbol_clock(link_rate) << MSA_WA_FRAC_SHIFT,
> +		       pixel_clock);
> +}
> +
> +/* Does H. Blank still hold the audio after the shift right? */
> +static bool msa_wa_audio_fits(const struct intel_dp_msa_wa_eol *eol,
> +			      const struct intel_dp_msa_wa_eol *new_eol,
> +			      u64 bits_per_clk, u64 hblank_clks_q16, u64 clks_reqd)
> +{
> +	u64 lost_q16 = msa_wa_hblank_clks_lost_q16(eol, new_eol, bits_per_clk, hblank_clks_q16);
> +
> +	return hblank_clks_q16 > lost_q16 + (clks_reqd << MSA_WA_FRAC_SHIFT);
> +}
> +
> +/*
> + * Shift left: the symbol clocks to move the data end of line earlier by, if the
> + * audio does not fit
> + */
> +static u64 msa_wa_shift_left(const struct intel_dp_msa_wa_eol *eol, u64 bits_per_clk, u64 clks_reqd)
> +{
> +	const u64 n = MSA_WA_DATA_N;
> +	const u64 m = eol->m, rem_xN = eol->rem_xN;
> +	u64 bits_per_clk_xN = bits_per_clk * n;
> +
> +	/* A guard band to ensure a gap between the SDP and the MSA */
> +	clks_reqd += 2;
> +
> +	/* Shift left: Case 1 */
> +	if (clks_reqd * bits_per_clk_xN < rem_xN)
> +		return clks_reqd;
> +
> +	/* Shift left: Case 2 */
> +	if (clks_reqd * bits_per_clk_xN <
> +	    rem_xN + MSA_WA_TU_SIZE * (bits_per_clk_xN - bits_per_clk * m))
> +		return DIV64_U64_ROUND_UP(rem_xN, bits_per_clk_xN) + 2;
> +
> +	/* Shift left: Case 3 */
> +	return DIV64_U64_ROUND_UP(clks_reqd * n + MSA_WA_TU_SIZE * m -
> +				  MSA_WA_TU_SIZE * n, n);
> +}
> +
> +static int __intel_dp_msa_wa_compute_m_n(int hactive, int htotal, int pixel_clock,
> +					 int link_rate, int lane_count, int active_bits,
> +					 bool fec_enable, struct intel_link_m_n *m_n)
> +{
> +	const u64 n = MSA_WA_DATA_N;
> +	u64 bits_per_clk = 8 * lane_count;

Can this be a macro/helper, i.e. 8 bits per symbol * lane_count?


> +	u64 active, m, new_m, hblank_clks_q16, clks_reqd, shift;
> +	struct intel_dp_msa_wa_eol eol, new_eol;
> +
> +	if (!hactive || htotal <= hactive || !pixel_clock || !lane_count ||
> +	    active_bits <= 0)
> +		return -EINVAL;
> +
> +	active = active_bits;

lets just say u64 active_bits from start?


> +
> +	m = msa_wa_data_m(hactive, pixel_clock, link_rate, lane_count, fec_enable, active);
> +	if (!m || m > n)
> +		return -ERANGE;
> +
> +	msa_wa_end_of_line(&eol, active, m, bits_per_clk);
> +
> +	/*
> +	 * Shift right. The Bspec WA_Adjusted_BPP is applied on the bits: the new
> +	 * Data M is computed for the line with the shifted bits removed.
> +	 */
> +	shift = msa_wa_shift_right(&eol, bits_per_clk);
> +
> +	/*
> +	 * Not expected for any real mode: the shift is a few tens of clocks at
> +	 * most. Don't let the unsigned subtraction below wrap for a line too
> +	 * short to carry it.
> +	 */
> +	if (shift * bits_per_clk >= active)
> +		return -EINVAL;
> +
> +	new_m = msa_wa_data_m(hactive, pixel_clock, link_rate, lane_count, fec_enable,
> +			      active - shift * bits_per_clk);
> +
> +	/* Check that H. Blank can still support audio */
> +	msa_wa_end_of_line(&new_eol, active, new_m, bits_per_clk);
> +	hblank_clks_q16 = msa_wa_hblank_clks_q16(hactive, htotal, pixel_clock, link_rate);
> +	clks_reqd = msa_wa_hblank_clks_reqd(htotal, pixel_clock, lane_count, fec_enable);
> +
> +	if (msa_wa_audio_fits(&eol, &new_eol, bits_per_clk, hblank_clks_q16, clks_reqd)) {
> +		m_n->msa_wa_shift_left = false;
> +		goto out;
> +	}
> +
> +	/* Shift left, the shifted bits are added to the line instead */
> +	shift = msa_wa_shift_left(&eol, bits_per_clk, clks_reqd);
> +	new_m = msa_wa_data_m(hactive, pixel_clock, link_rate, lane_count, fec_enable,
> +			      active + shift * bits_per_clk);
> +
> +	/* The shift left might make the Data M/N ratio exceed 1.0, reject */
> +	if (new_m > n)
> +		return -ERANGE;
> +
> +	/* The 128 pixel x4 Audio Hblank Early must be within H. Active, reject if not */
> +	if (hactive <= 128 * 4)
> +		return -ERANGE;

Hmm, so the Hblank Early can't be tuned to the left shift, and I think 
128 * 4 is the earliest signal we can program for the Audio SDP.

Is this the reason it's chosen? Also, can hactive be equal to 128 * 4?

I think this belongs to patch#7 where we actually enable the early 
signalling of hblank due to the WA.



> +
> +	m_n->msa_wa_shift_left = true;
> +out:
> +	m_n->data_m = new_m;
> +	m_n->data_n = n;
> +
> +	return 0;
> +}
> +
> +/*
> + * Compute the MSA placement WA Data M/N for the given link configuration and
> + * link bpp, updating also msa_wa_shift_left in @m_n on success. Returns
> + * -ERANGE if the adjusted Data M/N ratio exceeds 1.0 or the WA's Audio Hblank
> + * Early programming isn't possible, -EINVAL for invalid parameters.
> + */
> +int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
> +				int link_rate, int lane_count, int link_bpp_x16,
> +				bool dsc, struct intel_link_m_n *m_n)
> +{
> +	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	int dsc_slice_count = dsc ? intel_dsc_line_slice_count(&crtc_state->dsc.slice_config) : 0;
> +	int active_bits = intel_dp_msa_wa_active_bits(adjusted_mode->crtc_hdisplay,
> +						      link_bpp_x16, lane_count,
> +						      dsc_slice_count);

I think lets just use active_bits everywhere. Right now its active in 
some places.


> +
> +	return __intel_dp_msa_wa_compute_m_n(adjusted_mode->crtc_hdisplay,
> +					     adjusted_mode->crtc_htotal,
> +					     adjusted_mode->crtc_clock,
> +					     link_rate, lane_count, active_bits,
> +					     crtc_state->fec_enable, m_n);
> +}
> +
>   static int intel_dp_mso_pixel_clock(struct intel_dp *intel_dp, int pixel_clock)
>   {
>   	if (!intel_dp->mso_link_count)
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 92794612c0bc..3265d8424b30 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -252,4 +252,8 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp);
>   void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
>   			      struct intel_link_m_n *m_n);
>   
> +int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
> +				int link_rate, int lane_count, int link_bpp_x16,
> +				bool dsc, struct intel_link_m_n *m_n);

As also discussed offline, IMO the WA code should move to a separate 
file, preferably e.g. a new intel_m_n.c, which could also hold the M/N 
helpers used by the encoders.

That might require some cleanup so that existing m_n related functions 
can be moved there, even before we start with this WA.


Regards,

Ankit

> +
>   #endif /* __INTEL_DP_H__ */
