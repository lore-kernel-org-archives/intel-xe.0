Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144AC606A33F
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 19:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WvKrZQWo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0D2310F36D;
	Thu, 24 Dec 2026 19:23:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BBA110F36D
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 19:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798140218; x=1829676218;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=CPWELEqaU5PF61VsjO9gm/alXuW0fWOQRBPnFqaCcgQ=;
 b=WvKrZQWoQh/UvyxIRRaw+FXLyUJ1Ejhni48gmzxeys16iEfC/yh7n9vN
 Qolcn7Cgnc0+maZTXh8Zkl/KVO/qWpHlqlroh/TmVq3wHEPCv9dJwTmFx
 3KOZJPP9Dmz0rpUWxzd8TiwO4EupcgaZyMKQcL8W78HPZmE8rprvkF9dh
 Vatgaka3MhzwAzlOPB/e0BZRkkXCL4xzO6QJfOSnTI5mSAnQ9YUO4itJL
 lCibt0TdDuoY+7Vo2Wc39Qe27latBV/f+WEmJKBfhi5+J7UArTMFKpfYq
 6OFEpmSqkrkUlqzEhr5S8dc6TxHwGM1sI9VdcqlDS3NhstXnAdcjGUCY0 g==;
X-CSE-ConnectionGUID: c+NqdEvDRsSh22/Zan1/Nw==
X-CSE-MsgGUID: GBG9ahydQcKEUQ6idxWo0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7178119"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7178119"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:23:37 -0800
X-CSE-ConnectionGUID: 4NdYiun2R62KivB+J3MJvw==
X-CSE-MsgGUID: Coc2LqAfSCeWWCvCi0lKYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="19759051"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:23:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:23:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 11:23:36 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:23:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=coj+8i3di9P6D0VevmJWgifWvMqGxetDu+Mkq+opEEpAIHaH+fzwJ83OaA4PNuwbsFupqqWxwdc7AHbsjBNMkdLWj5ghKenK56fPpTf3qmeC93cJ69Oi3pci8uCvf7u3aJk6O9pfNitWUnIqoxPc6lCCDU/uP1WircS1yhohcp1nnMh2NwY9C/MPQ3diB2nabGAsNBP8P/zo2rWodG1IV5YzE7+N2OYN8GNulaXoPoqYULkl82uf93fGYmEjzxgOW3raYLcLHWHxBHlkluIoyt+oWguwJvHtm2X2J5eFI//rJ2rrU54MViSWfDGYQfoNiRZ2QxI1BbOo8/yk1MPKlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPWELEqaU5PF61VsjO9gm/alXuW0fWOQRBPnFqaCcgQ=;
 b=YgX6pj/Xyeg83iU563gH91H5HMfqTETLjpxRVQ6cfuE7guvqQTUH+ZitcWkrkAtQ4+rIDP47QaFal32r6LzcChNj1W65DNf2w+NtC4cQKSHYc5TcHJpkokQjh2CH1rZG665oNVWsPqzmMzPJZewVErDTTc2kQs9yF8pYp41v9YWcpEl/TC2npLiwI1Oo0vEJGsKkQ1Z1xdtPPakLyt/rOT9UZJ4TiG0wIIVYT4sjc0dYg5nOjtjId0QgtGd0O3mLrLMv/ichu4ZMUS75d9oG8dOFru08DhY2+Tx2zXoDKdxYDONTHhNCcK1ihO00PrxQtAy7JHhkkrx3dxGvB9pzyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by CH3PR11MB7914.namprd11.prod.outlook.com (2603:10b6:610:12c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:23:31 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:23:31 +0000
From: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: "Filipchuk, Julia" <julia.filipchuk@intel.com>
Subject: Re: [PATCH v5 6/7] drm/xe/uc: Support fetching different FW files
 per-subplatform
Thread-Topic: [PATCH v5 6/7] drm/xe/uc: Support fetching different FW files
 per-subplatform
Thread-Index: AQHdkzHwyHzKvVXSP0WEW0k031in7bdskiAA
Date: Thu, 24 Dec 2026 19:23:31 +0000
Message-ID: <b37533959fbd8c4e04b78c375b1f464213eaed8e.camel@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-15-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-15-daniele.ceraolospurio@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|CH3PR11MB7914:EE_
x-ms-office365-filtering-correlation-id: 371014b9-0b36-433d-2111-08df61f3657f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|261223233116899003|376014|366016|261021123027099003|261102123227099003|38070700021|56012099006|4143699003|11063799006|261021121427099003|10067099003|261009223027099003|18002099003|22082099003;
x-microsoft-antispam-message-info: ZCraImoFU3clbVBVkxwvP56fMsjh+uzjyq9X2IAaapFQVeosIj/WpYWe2Y17USgCFsFlvakNdtIGnn4RXbaeMQvFI4x1NalOdho5ieCjxZVFbbMrMc238w4BHDFqQ5WDHwo22oGlkz6jVWA4u6oZsPFDW57Y098pXAh6EavSEcLjiw366LkcMHSehhEjedwWy0jJq5qmEw6Lpj9tjzYlSl4f7R8Xy+ZSq/ooZWAlRjMOUxGH1b2L82SLylg+MDGQm2+GlkLxBfCrG0Iw0A7QvxmPV5khc2d4Ykm4cYekJvXJDtzALtGk6LEU6nOtGFWUsuXqU85oNIkrkoLxjag+y6/X4S0iEG8xHpr6f2vmm/OHBPlRjAvftS0POaOiG1dB1BY2MlEjPoZD6VTSJ79TrZ+NzM4o8DIErMup/4AGtRb/dKXXGvhp8aEYrOj65W0pCuANZhJtuTNiOLy/+Ztncc1vozCDhxz890YA4hi8Nj76aVcE1Y7zZogWER5OHE8/0wDQIn7PaUKJMypCXNIiAVxhQEediv9C4brlqd5TEtK1hvrD9J9zf5HTv/wV4n/sA+NmkHpwvD4JbXEdg5omZpJrkVNyblbeZNcZdWKazTWl4R4in8Nd5cFiHfKdHWlvp0Rq54bwMfHapZZJqSAFQjMnC6kmLefUJewhtpqsPRGy9npcn6KFCybzGCL9vBANrhHd01yqmJF+vqvi+nLw8oaBH7F65n7Flb0uoubo8Hk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVWPR11MB9883.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(261223233116899003)(376014)(366016)(261021123027099003)(261102123227099003)(38070700021)(56012099006)(4143699003)(11063799006)(261021121427099003)(10067099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VU41UnhmRERqYVYwajZMeXEvVzBFN0RZVCtBbFd0VEY4ZWVJMVBuNE1KUFFE?=
 =?utf-8?B?c2MyenIwc0xDUlFySHYvWDdVTURBaEZlV1dxeDFBTk5WZ3MreVBPUGZmc1lu?=
 =?utf-8?B?SElsdk9Nb2tLUDIzMndna2xlWXc5N2k0ZDZxMkMzYWxVcUN2a1gyNjV4MERt?=
 =?utf-8?B?dWtWZWw3RVpKZEF6ejBHT2E1WGtyMTFrRXZvMllxWXJDOUg2bm5zSnBYeWpp?=
 =?utf-8?B?QXFDUnJlT1oyelpsTHpSN0RYRGVSb215RzBMTlF4TWRZaFluM0VSZDY1QTFQ?=
 =?utf-8?B?bnJKN3ZERmtnV2syekIzWVMvOE9iOG5qSGZ0Zi91VEZ0VDlXeDdWdEp6dVJM?=
 =?utf-8?B?MHdXU1pLdnZ5WFNtYXdiVHphd0Vhei9nRWhBZjg4N1BkeDBrSk1FbUt4NHF5?=
 =?utf-8?B?VHNTYjU4U2NsS0x1clZxc25ZdXpGdGFPdHhlK1BBdG43SVZmLzBFTEwzOTlD?=
 =?utf-8?B?bG5DMU9taXpZYzljNXFaNzZIMnRmNFI1SzFGcE0yYkpuSzJuL1d1T1BHVjIx?=
 =?utf-8?B?YkZCR3VJOHdBRVRHaUF1ZVU1dmZuNDFKdDQ1YS9FUlEwQlJoTFZhbVZ6RElm?=
 =?utf-8?B?UDhzUHJEbStsdzhtNFJ4d3lvRVpkSGUwYWduV3Nibm9ZWEtIZW5FRkRacjJj?=
 =?utf-8?B?WUVEd2JUVlUrbFBVb2haalRvNnBZY29GaDUwNDF5UlRjL3Q4eXlqWDluK0xH?=
 =?utf-8?B?RExIQmlTWkJGYkxSc25jWTdmYVIvWGYzbWRTWlZnS3ppNjFIRS9aWEs0MmNG?=
 =?utf-8?B?TlFsWjVGVnpETVZXWnV2aUdsQW9sOFBNc2ZSVDRHSVo1ejNuUmVXdVBpaE1Z?=
 =?utf-8?B?TUVBQW15Nk1QSGN5RlpOaGgxRFN2alNZL29zZjBSTjBjWmRCdnNjWlRteVlP?=
 =?utf-8?B?YzJobUk0VHR5cXlyK29kajY0bHhXU1RRQzN6UEdoZ2xJVFpxUkthYzk2amUw?=
 =?utf-8?B?UnRJZmJ6bElSdldMaVczVFhNVlpKeCtmSEdBcXZ1d25CT3ZtUFc1S0RsMXdP?=
 =?utf-8?B?M1dpVkYyS3lialZuSk03cmt1UTZmT2ZrV0dpSEhtYy9TbUJCZGlud0Zqck9B?=
 =?utf-8?B?bjFZTEk0V3dDOGlWaGhTSUE2d2hKSjJNc3ljZThOUzZ5QmYrMGhHSEFNWEwy?=
 =?utf-8?B?andnSmpPTHlOOER3NXZZZUFBaXN2cHgxa2JPbGRKZVVUOWtTdTh1ZHl3UlJh?=
 =?utf-8?B?M0dUTzVON2tLSjZwdW45Ulg0NjFKZzlHKzJNazZlMzcwY083T3Y0QlV2N2Fy?=
 =?utf-8?B?ZXFBVU1uVG44OFYvcytTdUN3cmd3S3JmQ2ZoeTI4TDhTMWZSazRZOGROcU1J?=
 =?utf-8?B?RXEvVCtmSjZiTmxINTNjR3BERXpvendocnF5Z0N1YzBucG42Unp1aXFjbGMz?=
 =?utf-8?B?NVBqLy9UbTNWSmxDNEpNZGxQaEE3SElidWx6QjZmZUp1ZUpSRmhrUEdDM2wv?=
 =?utf-8?B?RWFuc1lySU1EclY4NWkvWWlSQWI3TDFKWTI0bzI4d0x0SnZXb0wwTVZ2aUww?=
 =?utf-8?B?NnRuczJrcTAzSTRseHk5VnJBREtmeXppRVZ3VlNQZFZwOURWUjNnRDFSdnhn?=
 =?utf-8?B?R2tOVVR6YlFGdjg2U1lpeGNCOUE4WU5NY28wN2IrMGhKclp1U2ZCS1FqM3Vp?=
 =?utf-8?B?U29uazFleDYrRFF5cXRSVy9zWkhpUzVaVFVXVEZGdjZHcmxwWTQ4MFlMVm9l?=
 =?utf-8?B?MW1ZMVgyaHJBZFRWenRTV0xwdzJ3cnU1Rld6aWpCUjZ5a1NaMlB5ajQ2Sjln?=
 =?utf-8?B?RTV0Q1pQTkRKeG9aOFdmbnI4QTh6dVhsYkZocW5Ednlyc2hXN0hWeWxCVWNl?=
 =?utf-8?B?M1lxb09SUG96MjJ4Y2hpMmx4UGZETXl1YXFqWHFZak1FYU4yUjFmOElhNVd3?=
 =?utf-8?B?anpxZjA2bmZPS2tKdTdVTFpTdGlBcXJUTUE0WFhLL2MrK2YxUFFDOE1GMzZ3?=
 =?utf-8?B?ME1hUkh5THJpWmJLN1F4NFpNZjg4bnVrVnpOaGlxMXVRVktQMk5IT0ZNQlhD?=
 =?utf-8?B?MGRqWjlNR3pWNHhHczBLQ3FQZEpmQSs5aXN6a1EyVC9PNENlYVFmM0NLckE0?=
 =?utf-8?B?ZmRVeGlZRytmYWxCVCtqWnR4UFp3aVhpUWZJR0c3T1ZxVWE2aitzM1JVK3M2?=
 =?utf-8?B?NGlXcUJWb1BFSlIxWWxYRzhMVUl6U3F4SW1ITXhwWFdTV3c2RThYTmpncVpa?=
 =?utf-8?B?Uk5RR244YWRQUzI1REg1Nnh0TzBYNENaUFFEYmd6cWp0NXpvakFEbmY1TzZ0?=
 =?utf-8?B?c1hxZkpPakN3NTZBb0RlZjBLb2JQeUd1aldtOS9CelpqdDlFem5BTjdTWGhV?=
 =?utf-8?B?M0ZnNTNKQm9FZW9aY1RVbVlZVlFWdDVScnJma0x5TTcwV0U0NE8yeCtTNlFK?=
 =?utf-8?Q?St7WFxjKptrL4KPd/Y88+6RYPYIBQfUK2Px2T?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <45710C78759DC5448264CC330BF54AD7@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YFcyfHSsd015qyYS9OUPcDY9iuky2BAOLeItnBECDxqaYJOCXZEXeTIoC+H1bZFZtomgWoxr3R76SV8Skwt+vk3TdBJCmCDV7GSl+aNySM92mUc5BOKkhBJ7/6bdNXeWIAj2xF4p5aJ9XqHvd4Gdi5R6sDH/BBfwKTFo+FIrJ91jLaU4FvFoSCOP1lAKsbrzKFy3vXXxcrJBiN2rHcM8rVqOCE2Ca4qim8rjA0t2W8SXB9C7shPEzG5In1eNvJNdQzCcO+taSc2+rXFrCWxOzwvDHPZ2f2v04MnY5ioyqfl51Vw/Dj1s7vcxa7fgpCXWnUhmlA95E4Jf/QcpodVq8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 371014b9-0b36-433d-2111-08df61f3657f
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:23:31.6767 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QASjMTaiSnrFLdxTa7+wTOHO8VtY4FQh4T0foQvqAPiE53CSMvsA1i1UUjyjn99bD0d4H1w5b5mZaj/gzheMaf89ZbHzaTtmQ7y0wYJxdt1yTVEt5jC9s6zB3CVSOLzh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7914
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTIzIGF0IDIzOjAzICswMDAwLCBEYW5pZWxlIENlcmFvbG8gU3B1cmlv
IHdyb3RlOg0KPiBXQ0wgaXMgYSBQVEwgc3VicGxhdGZvcm0gd2l0aCBhIGRpZmZlcmVudCBHU0Mg
RlcsIHNvIHdlIG5lZWQgdG8gYmUgYWJsZQ0KPiB0byBkaWZmZXJlbnRpYXRlIGJldHdlZW4gdGhl
IDIgcGxhdGZvcm1zIGF0IGZldGNoIHRpbWUuDQo+IEZvciBub3cgd2Ugb25seSBzdXBwb3J0IGEg
RlcgYmVpbmcgdXNlZCBvbiBlaXRoZXIgYSBzcGVjaWZpYyBzdWJwbGF0Zm9ybQ0KPiBvciBhbGwg
b2YgdGhlbSBzaW5jZSB0aGF0J3MgdGhlIG9ubHkgdXNlLWNhc2Ugd2UgaGF2ZSwgYnV0IHdlIGNh
biBleHRlbmQNCj4gdGhpcyBpbiB0aGUgZnV0dXJlIGlmIG5lZWRlZC4NCj4gT25seSB0aGUgR1ND
IG1hY3JvcyBoYXZlIGJlZW4gbW9kaWZpZWQgZm9yIG5vdyB0byBhY2NlcHQgYSBzdWJwbGF0Zm9y
bQ0KPiBwYXJhbWV0ZXIuIFNpbmNlIHRoZSBuZXh0IHBhdGNoIHdpbGwgYWRkIGEgbmV3IEdTQyBk
ZWZpbmUgdGhhdCB3aWxsDQo+IHJlcXVpcmUgdG8gYWRkIGFuIGV4dHJhIHRhYiBiZWZvcmUgdGhl
IHZlcnNpb24sIHdlIGFkZCB0aGF0IHRhYiBoZXJlDQo+IHNpbmNlIHdlJ3JlIG1vZGlmeWluZyB0
aG9zZSBsaW5lcyBhbnl3YXkuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWxlIENlcmFvbG8g
U3B1cmlvIDxkYW5pZWxlLmNlcmFvbG9zcHVyaW9AaW50ZWwuY29tPg0KPiBDYzogQWxhbiBQcmV2
aW4gPGFsYW4ucHJldmluLnRlcmVzLmFsZXhpc0BpbnRlbC5jb20+DQo+IENjOiBKdWxpYSBGaWxp
cGNodWsgPGp1bGlhLmZpbGlwY2h1a0BpbnRlbC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9ncHUv
ZHJtL3hlL3hlX3VjX2Z3LmMgfCAyOSArKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLQ0KPiAg
MSBmaWxlIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pDQo+IA0KYWxh
bjpzbmlwDQphbGFuOiBQYXRjaCBsb29rcyBnb29kIC0gb25seSB0cml2aWFsIGRpZmZlcmVuY2Ug
ZnJvbSB0aGUgbGFzdCByZXYgcmV2aWV3Lg0KUmV2aWV3ZWQtYnk6IEFsYW4gUHJldmluIDxhbGFu
LnByZXZpbi50ZXJlcy5hbGV4aXNAaW50ZWwuY29tPg0KDQo=
