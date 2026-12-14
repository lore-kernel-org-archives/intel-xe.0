Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571C8606A69E
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ijo4rYq6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 077C810F474;
	Mon, 14 Dec 2026 11:21:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F29BB10F51F;
 Mon, 14 Dec 2026 11:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247304; x=1828783304;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=Jm+Run4+/dylryM5tQmy9R1zU3tyi06EboTABVtRKV4=;
 b=ijo4rYq6A5S1KrdwO5PlWboLZK5wuj8KBkyQoOZzWARD0L8oVcT6ti2E
 AiPhdE8eQBaS18+ffz9+Jhep0Vcwbjzgkb0VXJTopN7ExafhEEq+olhsj
 U81EtV4abqZPgqmHT8H4/O9lqAG+y2UY87nOS4FI9AxSiWmrEO8sPA6z+
 KyVTDbQck3rBHwr5lyH3om4iZH263sxwoc/35COlghHDWTm/4vdVurq3n
 OrN8B5rg63vYF5kxoSEHfYYw3hAbx3HQFnk9KOztg2JNo48rxluoSpdhd
 n7k3evzNwZLnJ6GurdAWgGhhY0aXfnJ1CYODaDat/76MoVoXELXYCykz0 A==;
X-CSE-ConnectionGUID: utc7fg58Q8eIPhCR+HAldA==
X-CSE-MsgGUID: uEA7QnOzR0iY3gOao6BK1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6299912"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6299912"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:21:44 -0800
X-CSE-ConnectionGUID: VRHAicp0Rxu7j2Bna+83QA==
X-CSE-MsgGUID: nNMOyR9KQpW0f72yx0iTOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16513677"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:21:43 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:21:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:21:42 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.26)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:21:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EFhWIH05ZYIGi1SvCINbFDHW7N3KXmzCxuAz7haqWeM+ZXwi8B8+I0HmxDEfu3Yjs0RMKnZpP0ZvcSTsR72TvB0kwJuFTEt5O5bqJrF4jKMKorfqVkXtuElkxPlRIkXFP6tYXsA2mly6/GC4TSKnqTzroZVuQo0pq7Gbo6UCjmpoG5AwfGCVWXq0My4m55ySV19eEJQMjSALwe5CXERwftLBYmHhYT0ThyK5vIxWxglI86tuMNXJsmFcqzgZk6ZF7pLPJVoz3vggYuHYC/0gXOasnJ6lGa4M5tHu9VkQG55L8tR5HY36sN43xAQNHhWt4h6rojm0ZhELj+nsaqieoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jm+Run4+/dylryM5tQmy9R1zU3tyi06EboTABVtRKV4=;
 b=mSLyRAdZk6H387x9k1A1OcRtW2/XypyYQ4MbajpJYIK2lOqQtxh061x/MiRPEQL+iAe77Efb3ZGAkf3xg9PTzL+KAPEw44F//IeZ9VQK+9dq2NIBF51sf/yqKavdjlJC/XRG29MPaVNH2bhJegQG3IY01gASWuEcUkUigMgGogWrXUp3gWg2Wm08XY+v0eUTTZ3KL2ZY79Wzys0Z7xZCgIa6911Z25CbdjpePphyEVQ98Nlcqg3tIO1hx/ILKyVI9uTH0M8UBXk4Xp9BsdCWeoymiGViTjk91kcEREEKEU3+GU8im+I4cGjXWeXUfgyHpzM0u+0wrLljirRP+dguCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 SA2PR11MB5164.namprd11.prod.outlook.com (2603:10b6:806:f9::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Mon, 14 Dec 2026 11:21:33 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:21:33 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "antiani100@gmail.com" <antiani100@gmail.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "jani.nikula@linux.intel.com"
 <jani.nikula@linux.intel.com>
Subject: Re: [PATCH] drm/i915/psr: Add quirk to ignore PSR setup time on Dell
 XPS 15 9520
Thread-Topic: [PATCH] drm/i915/psr: Add quirk to ignore PSR setup time on Dell
 XPS 15 9520
Thread-Index: AQHdfpw8s8vNJ96ttU+NUM0KqlRDg7dbQhgAgAE7NwA=
Date: Mon, 14 Dec 2026 11:21:33 +0000
Message-ID: <c55c3316fb6518b7a57d203acf42fbd9a159eb2e.camel@intel.com>
References: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
 <CAOE9uVYKYpocOvv2aNJZsR63dzCxM1Ke1xpvooTzQSj11QVWhA@mail.gmail.com>
In-Reply-To: <CAOE9uVYKYpocOvv2aNJZsR63dzCxM1Ke1xpvooTzQSj11QVWhA@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|SA2PR11MB5164:EE_
x-ms-office365-filtering-correlation-id: 0a28f519-1140-4391-a9d2-08df59d468b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|38070700021|22082099003|10067099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: LFAx3qw8klMao4J+wN0VWod2SggswYQ+WRQXP9kiOnd/XnBDRkx6fpsup/JkDc1YBcBoOPlPJh6ZV6IazIOFJG9tifpMWXHe6t0S9OHtstJdlPGxVdyZTJDi/OLSV6qZwrAuj/MM63EyujU5tczh8zcpll6w+RS/SzAKuvzHiufbsKt27TwyPSiAEi/wbAxQ4vHgTic5kJKXCjyxU2HAQbX5Bpsx/M2fOc/PEj6BxJsCmsjs0affvXBJmB9ZNocjCHpYxmHn0MoLPGvBfvG3xySA41yOLWeq8HQcAWWwO5QGo0cHJvozrQNz6C9ZEhjW9Qf+rkdqnzhXzIaxxEdh9yMR8tDmtCRX/2idT2JeSyOZakEDSjSPkoGIEIWsH1PrOxxZ6s+OsqSdsISAHcuAO+WPd2iY4ag8W1gfKxWny1ekeOrc2I5z5YMti+5L/KvdbysVeTIZTdWPu1bWIbKA0I81xFwic0h8bNALFFnex0cOBAwM8fNACCXPXEeY1Ios/kNJ7RuIX61iFsm4wb/x6mN3Vd1mw9u0VKFXm1HJMOt9/0zr+wTv1ijEVuwZL0txeuiGlwB1SfQA428kx680OKaW19rIMKZ4eqnViHouVAu5G4J01KzqmMlW/FY+NguveZ0B7bF1+zaT/qSMBHRoR6mfhmkvFthQRz0Td5Li0Hg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZnU0d29mTll4OHJLTXZOSzdPaEsvc3RzVEpqYnljRVdidDZqbHd4SEo3LzRY?=
 =?utf-8?B?R0hId3c3VWVKeUtxczRGdjBsREJQRkJOYlJ3MzRZTHkyYStoQTRGMEhqOG9s?=
 =?utf-8?B?QWxZNmlEa0xaWitmT01tZ2dwU1VIQWlrS00rMkExYzRidDYzQXZtTENFQmY4?=
 =?utf-8?B?Tkh4dnFHdGRyM1BPZTZRSEUvQVZ6bm9CbE96dU84akhkVWhJcWhWaGZaYWQv?=
 =?utf-8?B?NjY0b2NRa3RSdEJSS0I2ZllWMG5xL3VCVnRIeUNzcnF4YWhMNTFlMy9BWXZ2?=
 =?utf-8?B?RktPdnI5MXIvMENEY2UwbGR2VXJxRDdtZGNRMGJWQjExRFJYQnRvQVhYQU9O?=
 =?utf-8?B?UFphZWlJd2VoL2NkNjRFTkN0MWdwdHp2RmNRUHBzRkE5OVU3Tk9FOGZMaE03?=
 =?utf-8?B?a2N1ZC94MEw2ZE1yNDJJblBuL1kzN3FtcmpvOWhtVStEUlhFRW05bTNjSHpr?=
 =?utf-8?B?M25tTzY1ZFM4eElHakk4ZHdWRGU1LzVQOFNRSTN3dVVwVkdOQnJiWldaRy9M?=
 =?utf-8?B?SUVMVHBoYnZPb21YekFVUlFQVEZtZkl4SzhvNjZPZTlwS1BrMWVJaXIvUGxQ?=
 =?utf-8?B?eGNleGNGSXluUEIrd0xJK1pKWVlSRjRnVG1TYXFGMmRwd2N4Z1NyN3VVcU5G?=
 =?utf-8?B?SUtUTFZxOU85bUlpS3VJaDZIVzV5N1IrcEg1VUw4NWtDMm91czZORk1HMkxo?=
 =?utf-8?B?Nis1SU04eVl4TjA4QTNZc2ZGZzBhNlpMeTZtWFlUVVFtbVVwenl4SEdCd01C?=
 =?utf-8?B?RkRYdmIxRGVUek9ocHVtVnFKelJkRHc3YmhIeHp4cW5UYmFNTm8rS1lodG1D?=
 =?utf-8?B?V0FGM2F3M01DNEUwQk1TRVhqSmdnZHM1K1g2QnBseGx0RjhNWGVZTlpMd2FT?=
 =?utf-8?B?UEc2NnI0dXhoa0l5b1ExWWtGU3AzWmlNZ1d3Q0thRSsyUExtVVorenhvSjN6?=
 =?utf-8?B?ZzNyNnFycWU5S1cvVDJPUUx4dmFPOEVJMEp1MGdNc2x1SU9FbFdqZE41bDV4?=
 =?utf-8?B?UkNVdnBManMzZU43a1RRWEV4WVhXdzdpUWpPZG5BZEJYS1JOVjQ1ZGZCcDMz?=
 =?utf-8?B?SnQ3YVZiWDJjaXVGQXlWOU9xQmdUakhUbXBxbExMSmd1U3F4YWdYc3lSOXp2?=
 =?utf-8?B?YWVTcm1ndytleldtdXJPSXhtUWxHN2dvQ0VyV0I2K3A1MzlaQk40dkErbGY5?=
 =?utf-8?B?Ny9wSEFCcGlKQ09Ec1dBRXhGRWl0SGV5bFdiMnlvNVpVMnZuT2lPUXk0S2dN?=
 =?utf-8?B?QWdVZkpDM2toK1I3c2tPeElpZFlPVEVWNUpPOW9FMzJSOERZNXMxRFBJdWpK?=
 =?utf-8?B?SUtJZE1JRWZvdnRQbXdybmx2TDhmYmZueXRNOFIyMVBWV1dyS2hncGVrNXVH?=
 =?utf-8?B?QUU1dUtMWkRKRVd1MUF6bHlKYUZZRVpuTUlLQUtJYUpZd09VUGh2YXIvZzhL?=
 =?utf-8?B?QjhtNDk3WDYvZ2pGaWNPNlNGOFJUQ1B5UGRabVBtT2FXY1JqelhQQXpadzd4?=
 =?utf-8?B?TU1Ud1Jac1YxU2ZOTDNYZms0ZGZ6eWxqMWcxVW5kNkRqbFF1ejkyTDdYNVRW?=
 =?utf-8?B?Lysya2xkL3NJMEhJdEhVall5TjQ5alBadWF1aGlQSWp3ZzB5RGJZbU0vRHRa?=
 =?utf-8?B?dG1vdGpjOU9vcUszOUhSRnYvTFg2U1QxRFZTdTlRQXZYVHBvVDRGczZ5eG5O?=
 =?utf-8?B?WmdoVkZuekg5eUhUcWdmd2VLMFRmcnArcTlTcWxKVHRlcmd3SENYNTl3Mmw1?=
 =?utf-8?B?cFYvZnlNOGpmNjdNTTgvSWtWc3ZTTlVLVnRHUnM5TzdqSGFYQ3krN0d3czg1?=
 =?utf-8?B?ZHU1TTNkS09HaDVObGE3ZitENVQ0YmtsUkNNKytHSnlQTzc3bzdVcTF2U0Z3?=
 =?utf-8?B?eHhTQXAzMXNNaGdqd0VBNmRQN3YzRlp3UUxjSW10OHFtWWF2ZmlVaWs2RTgy?=
 =?utf-8?B?U293MDhHNHhKajk0VmIwQ3o2aE9obmdWcGEvNW5NTE1NSitoZllrV25GV2V1?=
 =?utf-8?B?WnNKNVNRa3dpcmdmRWRENllvNko2QURFRU1od05IUkVNVGFNS0tERVkyQXdJ?=
 =?utf-8?B?cytBZ3YzMzkrbGQ0QmwzcFF4TjlGcmE2cDlLbWlBRGRjTzhGUVozWjZIazFR?=
 =?utf-8?B?anI2SlhQZDhrU0xSVFJGeHdLa2JNZ0MrcjA5VzlrcmwxbGd3WG5PUFNZOGhM?=
 =?utf-8?B?U0JsSWlMS1BURWRHV0MyM1NyeW82TEJFTzIxemZxV1FybmFGK3h4azE5NmhB?=
 =?utf-8?B?bCtUdk5CLzJDM3NyWTJLVGlDTzdWejYwTm1uaTJqdyt5UEFsbzZPR05BbkFq?=
 =?utf-8?B?dCtwMWxOaUpkRlluUUVsR1k2TlZWUTB4Ykg2L0grVVFRZFluV1FXS0RieU5B?=
 =?utf-8?Q?E3S6NhqbtLjyKm5U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <270D5B34F9106F48A033791A950B80BA@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IPQvBgAYK6TgqKFaVtqfbU8An4y2I0SeL5GsouF7WbllhYZnm7vuhmLj9uwdAJy9IkbsPVwu9C1uj+zJrT5JTKFKv3YXLQftd3U7pTn4KOpL6wQW0nKPn+P5kGy6dLYykgLPFelFYeGkBJ+vQvLy6yxbM/2L9LPEVB8NSo/AmdxIJCi9raqZCN9o1E7UJNGx5geJopHbRA7kcipI8zqQ/QFEg7kOpgzPggIvOI87mFdweZSW2ZwQW2RHeDoYcwiG6IpG30XesFs9pFN0SqHkDlRHOOwnFgBCiVmeNsIDQ2b4ppwQELDTivbInpgdEhWpK3H49WrVJII+kJTuuKItIA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a28f519-1140-4391-a9d2-08df59d468b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 11:21:33.3905 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ac1TDYCl8PGCOc5a0ch0BbBuxHcn4VgHv7/q5mYEav+eR/9uJI7KemaoQ0RGjBR0Ydw9I22sngepWIL9EZR1O+GH0wmLVNs/tFM8/v84o30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5164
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCAyMDI2LTEyLTEzIGF0IDA4OjMzIC0wODAwLCBBbmkgQWdnYXJ3YWwgd3JvdGU6DQo+
IEhpLA0KPiANCj4gR2VudGxlIHBpbmcgb24gdGhpcyBvbmUsIG5vIHJ1c2guIEhhcHB5IHRvIHJl
d29yayBpdCBpZiBhIGRpZmZlcmVudA0KPiBhcHByb2FjaCBpcyBwcmVmZXJyZWQgKGUuZy4gbWF0
Y2hpbmcgb24gdGhlIHBhbmVsIEVESUQgaW5zdGVhZCBvZiB0aGUNCj4gUENJIHN1YnN5c3RlbSBJ
RCkuDQo+IA0KPiBUaGUgWGUuQ0kuRlVMTCBDSSBmYWlsdXJlcyAoeGVfcG11IG9uIFBUTCwga21z
X2hkbWlfYXVkaW9fYncgc2tpcCBvbg0KPiBCTUcpIGxvb2sgdW5yZWxhdGVkIHRvIG1lLCBzaW5j
ZSB0aGUgcXVpcmsgb25seSBtYXRjaGVzIDgwODY6NDZhNiAvDQo+IDEwMjg6MGIxOS4NCj4gDQo+
IENoZWVycywNCj4gQW5pIEFnZ2Fyd2FsDQo+IA0KPiANCj4gT24gRnJpLCBOb3YgMjcsIDIwMjYg
YXQgMTA6MjLigK9BTSBBbmkgQWdnYXJ3YWwgdmlhIEI0IFJlbGF5DQo+IDxkZXZudWxsK2FudGlh
bmkxMDAuZ21haWwuY29tQGtlcm5lbC5vcmc+IHdyb3RlOg0KPiA+IA0KPiA+IEZyb206IEFuaSBB
Z2dhcndhbCA8YW50aWFuaTEwMEBnbWFpbC5jb20+DQo+ID4gDQo+ID4gVGhlIFNhbXN1bmcgT0xF
RCBwYW5lbCAoRURJRCBTREMgMHg0MTRkLCBzaW5rIE9VSSBiYTo0MTo1OSkgaW4gdGhlDQo+ID4g
RGVsbCBYUFMgMTUgOTUyMCByZXBvcnRzIGEgUFNSIHNldHVwIHRpbWUgb2YgMzMwIHVzOiBEUENE
IDB4MDcxDQo+ID4gYml0cw0KPiA+IDM6MSBhcmUgMDAwYiwgdGhlIGRlZmF1bHQgZW5jb2Rpbmcu
IEl0cyBvbmx5IG1vZGUsIDM0NTZ4MjE2MEA2MA0KPiA+IHdpdGggYQ0KPiA+IDUyOC4xOSBNSHog
cGl4ZWwgY2xvY2ssIGh0b3RhbCA0MDE2IGFuZCB2dG90YWwgMjE5MiwgaGFzIGEgMzIgbGluZQ0K
PiA+IHZlcnRpY2FsIGJsYW5rIG9mIGFib3V0IDI0MyB1cy4gaW50ZWxfcHNyX2VudHJ5X3NldHVw
X2ZyYW1lcygpDQo+ID4gdGhlcmVmb3JlIHJlamVjdHMgUFNSIG9uIHRoaXMgZGlzcGxheSB2ZXJz
aW9uIDEzIChBREwtUCkgcGxhdGZvcm06DQo+ID4gDQo+ID4gwqAgUFNSIGNvbmRpdGlvbiBmYWls
ZWQ6IFBTUiBzZXR1cCB0aW1lICgzMzAgdXMpIHRvbyBsb25nDQo+ID4gDQo+ID4gc28gdGhlIHBh
bmVsIG5ldmVyIGdldHMgUFNSLCBEQzUvREM2IGFyZSBuZXZlciBlbnRlcmVkIGFuZCB0aGUNCj4g
PiBwYWNrYWdlDQo+ID4gZG9lcyBub3QgZ28gYmVsb3cgUEMzIHdpdGggdGhlIHBhbmVsIG9uLg0K
PiA+IA0KPiA+IEZvcmNpbmcgdGhlIGNoZWNrIHRvIHBhc3MgKGEgMjIwIHVzIHNldHVwIHRpbWUs
IHdoaWNoIGZpdHMgdGhlDQo+ID4gdmJsYW5rKQ0KPiA+IGxldHMgUFNSMSBlbmFibGUuIFRoZSBz
aW5rIGVudGVycyBzZWxmIHJlZnJlc2ggb24gYSBzdGF0aWMgc2NyZWVuLA0KPiA+IG5vDQo+ID4g
UFNSIGF1eCBvciBzaW5rIGVycm9ycyB3ZXJlIHNlZW4sIGFuZCBpZGxlIHBhY2thZ2UgQy1zdGF0
ZQ0KPiA+IHJlc2lkZW5jeQ0KPiA+IG1vdmVzIGZyb20gUEMyL1BDMyB0byBQQzYgYW5kIFBDOC4N
Cj4gPiANCj4gPiBCZWZvcmUgZGlzcGxheSB2ZXJzaW9uIDIwIHRoZSBzZXR1cCB0aW1lIGlzIG9u
bHkgY29tcGFyZWQgd2l0aCB0aGUNCj4gPiB2YmxhbmsgbGVuZ3RoIGFuZCBpcyBub3QgcHJvZ3Jh
bW1lZCBpbnRvIHRoZSBoYXJkd2FyZSwgc28gYWRkIGENCj4gPiBEUENEDQo+ID4gcXVpcmsgZm9y
IHRoaXMgbWFjaGluZSBhbmQgcGFuZWwgdGhhdCBza2lwcyB0aGUgY2hlY2suDQoNCkRvIHdlIGhh
dmUgc29tZSBzcGVjaWZpYyByZWFzb24gdG8gcXVlc3Rpb24gd2hhdCBpcyByZWFkIGZyb20gRFBD
RA0KMHgwNzE/IElmIG5vdCB0aGVuIEkgdGhpbmsgd2Ugc2hvdWxkIG5vdCB1c2UgdGhpcyBwYXRj
aC4gSXQgd29ya3Mgb24NCnlvdXIgc2V0dXAuIEl0IGlzIG5vdCBndWFyYW50ZWVkIHRvIHdvcmsg
b24gc29tZSBvdGhlciBzZXR1cCBldmVuIGlmDQp0aGUgZGV2aWNlIG1vZGVsIGlzIHNhbWUuICBQ
U1IgRW50cnkgU2V0dXAgRnJhbWVzIGNvbmZpZ3VyYXRpb24NCmF2YWlsYWJsZSBpbiBMTkwgaXMg
dGFyZ2V0ZWQgdG8gdGFja2xlIHRoaXMgcHJvYmxlbS4gSW4gZWFybGllcg0KcGxhdGZvcm1zIHdl
IGFyZSBqdXN0IGRpc2FibGluZyBQU1IgaW4gdGhpcyBzY2VuYXJpby4NCg0KQlIsDQpKb3VuaSBI
w7ZnYW5kZXINCg0KPiA+IA0KPiA+IENsb3NlczoNCj4gPiBodHRwczovL2dpdGxhYi5mcmVlZGVz
a3RvcC5vcmcvZHJtL2k5MTUva2VybmVsLy0vaXNzdWVzLzE3OTQzDQo+ID4gQ2M6IHN0YWJsZUB2
Z2VyLmtlcm5lbC5vcmcNCj4gPiBTaWduZWQtb2ZmLWJ5OiBBbmkgQWdnYXJ3YWwgPGFudGlhbmkx
MDBAZ21haWwuY29tPg0KPiA+IC0tLQ0KPiA+IFRlc3RlZCBvbiA2LjE4LjY0IHdpdGggdGhpcyBi
YWNrcG9ydGVkOyBidWlsZC10ZXN0ZWQgd2l0aCBXPTEgb24NCj4gPiBkcm0taW50ZWwtbmV4dC4N
Cj4gPiANCj4gPiBUaGlzIGlzIG15IGZpcnN0IHBhdGNoLCBwbGVhc2UgbGV0IG1lIGtub3cgaWYg
SSBuZWVkIHRvIGNoYW5nZQ0KPiA+IGFueXRoaW5nIQ0KPiA+IC0tLQ0KPiA+IMKgZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuY8KgwqDCoCB8wqAgOSArKysrKysrKysNCj4g
PiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmMgfCAxNiArKysr
KysrKysrKysrKysrDQo+ID4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1
aXJrcy5oIHzCoCAxICsNCj4gPiDCoDMgZmlsZXMgY2hhbmdlZCwgMjYgaW5zZXJ0aW9ucygrKQ0K
PiA+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVs
X3Bzci5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+
ID4gaW5kZXggNDM4Y2IxNTAyLi41YTdhMzViZmIgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gPiBAQCAtMTM0Nyw2ICsxMzQ3LDE1IEBAIHN0
YXRpYyBpbnQNCj4gPiBpbnRlbF9wc3JfZW50cnlfc2V0dXBfZnJhbWVzKHN0cnVjdCBpbnRlbF9k
cCAqaW50ZWxfZHAsDQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHJldHVybiAt
RVRJTUU7DQo+ID4gwqDCoMKgwqDCoMKgwqAgfQ0KPiA+IA0KPiA+ICvCoMKgwqDCoMKgwqAgLyoN
Cj4gPiArwqDCoMKgwqDCoMKgwqAgKiBCZWZvcmUgZGlzcGxheSB2ZXJzaW9uIDIwIHRoZSBzZXR1
cCB0aW1lIGlzIG9ubHkgY2hlY2tlZA0KPiA+IGFnYWluc3QNCj4gPiArwqDCoMKgwqDCoMKgwqAg
KiB0aGUgdmJsYW5rIGxlbmd0aCwgbmV2ZXIgcHJvZ3JhbW1lZCwgc28gYSBxdWlyayBjYW4gc2tp
cA0KPiA+IHRoZSBjaGVjaw0KPiA+ICvCoMKgwqDCoMKgwqDCoCAqIGZvciBwYW5lbHMgdGhhdCBy
ZXBvcnQgYSBzZXR1cCB0aW1lIHRoZXkgZG9uJ3QgbmVlZC4NCj4gPiArwqDCoMKgwqDCoMKgwqAg
Ki8NCj4gPiArwqDCoMKgwqDCoMKgIGlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA8IDIwICYmDQo+
ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgIGludGVsX2hhc19kcGNkX3F1aXJrKGludGVsX2RwLA0K
PiA+IFFVSVJLX0lHTk9SRV9QU1JfU0VUVVBfVElNRSkpDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgcmV0dXJuIDA7DQo+ID4gKw0KPiA+IMKgwqDCoMKgwqDCoMKgIGlmIChpbnRl
bF91c2Vjc190b19zY2FubGluZXMoYWRqdXN0ZWRfbW9kZSwgcHNyX3NldHVwX3RpbWUpDQo+ID4g
Pg0KPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgYWRqdXN0ZWRfbW9kZS0+Y3J0Y192dG90YWwg
LSBhZGp1c3RlZF9tb2RlLQ0KPiA+ID5jcnRjX3ZkaXNwbGF5IC0gMSkgew0KPiA+IMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBpZiAoRElTUExBWV9WRVIoZGlzcGxheSkgPj0gMjApIHsN
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9xdWly
a3MuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9xdWlya3MuYw0K
PiA+IGluZGV4IGVjM2E3OWM4Ny4uY2NlMjlhOWI2IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmMNCj4gPiArKysgYi9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1aXJrcy5jDQo+ID4gQEAgLTk0LDYgKzk0LDE0IEBA
IHN0YXRpYyB2b2lkDQo+ID4gcXVpcmtfZGlzYWJsZV9lZHBfcGFuZWxfcmVwbGF5KHN0cnVjdCBp
bnRlbF9kcCAqaW50ZWxfZHApDQo+ID4gwqDCoMKgwqDCoMKgwqAgZHJtX2luZm8oZGlzcGxheS0+
ZHJtLCAiQXBwbHlpbmcgZGlzYWJsZSBQYW5lbCBSZXBsYXkNCj4gPiBxdWlya1xuIik7DQo+ID4g
wqB9DQo+ID4gDQo+ID4gK3N0YXRpYyB2b2lkIHF1aXJrX2lnbm9yZV9wc3Jfc2V0dXBfdGltZShz
dHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwKQ0KPiA+ICt7DQo+ID4gK8KgwqDCoMKgwqDCoCBzdHJ1
Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoaW50ZWxfZHApOw0K
PiA+ICsNCj4gPiArwqDCoMKgwqDCoMKgIGludGVsX3NldF9kcGNkX3F1aXJrKGludGVsX2RwLA0K
PiA+IFFVSVJLX0lHTk9SRV9QU1JfU0VUVVBfVElNRSk7DQo+ID4gK8KgwqDCoMKgwqDCoCBkcm1f
aW5mbyhkaXNwbGF5LT5kcm0sICJBcHBseWluZyBpZ25vcmUgUFNSIHNldHVwIHRpbWUNCj4gPiBx
dWlya1xuIik7DQo+ID4gK30NCj4gPiArDQo+ID4gwqBzdGF0aWMgdm9pZCBxdWlya19kaXNhYmxl
X3BzcjIoc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkpDQo+ID4gwqB7DQo+ID4gwqDCoMKg
wqDCoMKgwqAgaW50ZWxfc2V0X3F1aXJrKGRpc3BsYXksIFFVSVJLX0RJU0FCTEVfUFNSMik7DQo+
ID4gQEAgLTMwMyw2ICszMTEsMTQgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBpbnRlbF9kcGNkX3F1
aXJrDQo+ID4gaW50ZWxfZHBjZF9xdWlya3NbXSA9IHsNCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgLnNpbmtfb3VpID0gU0lOS19PVUkoMHgwMCwgMHgyMiwgMHhiOSksDQo+ID4g
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC5ob29rID0gcXVpcmtfZGlzYWJsZV9lZHBf
cGFuZWxfcmVwbGF5LA0KPiA+IMKgwqDCoMKgwqDCoMKgIH0sDQo+ID4gK8KgwqDCoMKgwqDCoCAv
KiBEZWxsIFhQUyAxNSA5NTIwIHdpdGggdGhlIDMuNUsgT0xFRCBwYW5lbCAqLw0KPiA+ICvCoMKg
wqDCoMKgwqAgew0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC5kZXZpY2UgPSAw
eDQ2YTYsDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLnN1YnN5c3RlbV92ZW5k
b3IgPSAweDEwMjgsDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLnN1YnN5c3Rl
bV9kZXZpY2UgPSAweDBiMTksDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLnNp
bmtfb3VpID0gU0lOS19PVUkoMHhiYSwgMHg0MSwgMHg1OSksDQo+ID4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgLmhvb2sgPSBxdWlya19pZ25vcmVfcHNyX3NldHVwX3RpbWUsDQo+ID4g
K8KgwqDCoMKgwqDCoCB9LA0KPiA+IMKgwqDCoMKgwqDCoMKgIC8qIERlbGwgWFBTIDE2IERBMTYy
NjAgKi8NCj4gPiDCoMKgwqDCoMKgwqDCoCB7DQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIC5kZXZpY2UgPSBERVZJQ0VfSURfQU5ZLA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1aXJrcy5oDQo+ID4gYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1aXJrcy5oDQo+ID4gaW5kZXggYzY0ZDBmYzM5Li4xZDA1
ZmQ0MzkgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRl
bF9xdWlya3MuaA0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
cXVpcmtzLmgNCj4gPiBAQCAtMjUsNiArMjUsNyBAQCBlbnVtIGludGVsX3F1aXJrX2lkIHsNCj4g
PiDCoMKgwqDCoMKgwqDCoCBRVUlSS19ESVNBQkxFX1BTUjIsDQo+ID4gwqDCoMKgwqDCoMKgwqAg
UVVJUktfRU5BQkxFX0RQQ0RfQkFDS0xJR0hULA0KPiA+IMKgwqDCoMKgwqDCoMKgIFFVSVJLX0FM
TE9XX0VEUF9KT0lORVIsDQo+ID4gK8KgwqDCoMKgwqDCoCBRVUlSS19JR05PUkVfUFNSX1NFVFVQ
X1RJTUUsDQo+ID4gwqB9Ow0KPiA+IA0KPiA+IMKgdm9pZCBpbnRlbF9pbml0X3F1aXJrcyhzdHJ1
Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSk7DQo+ID4gDQo+ID4gLS0tDQo+ID4gYmFzZS1jb21t
aXQ6IGFjY2FjYzBlNWUxZjE0NDZhZjM2NTc3MGU4OGQzNDRiNzc4NmFjODINCj4gPiBjaGFuZ2Ut
aWQ6IDIwMjYxMTI0LXhwczk1MjAtcHNyLXNldHVwLXRpbWUtYzI0ZDM1MTJjZjJiDQo+ID4gDQo+
ID4gQmVzdCByZWdhcmRzLA0KPiA+IC0tDQo+ID4gQW5pIEFnZ2Fyd2FsIDxhbnRpYW5pMTAwQGdt
YWlsLmNvbT4NCj4gPiANCj4gPiANCg==
