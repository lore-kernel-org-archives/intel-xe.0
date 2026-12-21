Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A58B606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h+aLREyp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C7FB10F494;
	Mon, 21 Dec 2026 09:17:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F248F10F450;
 Mon, 21 Dec 2026 09:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797844617; x=1829380617;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=YCGCyS7HnqD/w989IiDxk0z/RrIik5/SnnGqCAwJyrk=;
 b=h+aLREypX/+y1vL5aloAi4NetDVOYnoUzJyp+FhvpxDEbOMFwSmSefeT
 xkp2zhTUEUKO6hJ5NaqXNOeYJaj3mG7X/TO6NOGYthfjn4c3besboV7sg
 jXFX9RKWJjzGb8EVgT8wQ5QQKkVSImB9gWv9QBd6FN9MMpe8EUqiQ73u9
 A+wCFNqhDw9Gj2n+HUcQxr9oP6pJ8GG64Kdtejx6gekKb1Cjw9gsW8BEW
 dRB5oN5vo263dkTblnoE7yXCjihEk6o0JTQ3OVze0LCrSr0W9ciaMz9Xm
 lUVjiPDlT6IbCGtM4rXw7YuYyKWLirzNodywqreU8WUqn1Kl/Q44d4I02 g==;
X-CSE-ConnectionGUID: Ms8+O+n4SOOZ1hH1DUfkqw==
X-CSE-MsgGUID: 5+eyeWBSSW+J0ZO2zw8weQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6920134"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6920134"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:16:56 -0800
X-CSE-ConnectionGUID: oEMO67yiRS6ObwLfNiPBng==
X-CSE-MsgGUID: ZoHlEM/SSrmfS5FLga3rxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18582724"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:16:56 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:16:56 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:16:56 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:16:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QFYPt+3wqE+KmszPXIFM0uxzthkCbGZYhf8mF8qPkNbMy8Cfu+Dd1J250w0m/Dd/CDRkAhvE9ecdLztF6ZBlvYfqyEDKCTbMKbGjnT1F9GsdOMAz5dL8h9egDAqb/el0dC82itjZKRwPAPU6HHZSqOzRbtuOaULJntPqZ6JZe4uUJ8R0iuEhePkPSEUsCnlRYMUH1uSjqjLHf/fQnQw9mJdkX3VxUobvNrS0o1h+tIirZnVY82pnaA5IyWb1cya9Fh89w8z7TRr/VPyPNuP9zjjp3oGdu4ldePH4OS9qus4w7c+rorN7gMgl+/UKdKqXOhATFDEHkW3sCf3BJtrwWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YCGCyS7HnqD/w989IiDxk0z/RrIik5/SnnGqCAwJyrk=;
 b=maZv41XNk09xQnTkXP/8OrIEISbl6S/WSaZw5L957HN2p3eo+GOgTHSU+qIHCDmM5U1GhAgfsLbM+wN91FXt3BF1e6tcOfEsMoS5lbOQ9w1qf1LTSE0UpakIkOjsbg7S70f2r+HuIcAkU/jUOMwcnqTghp67BWvsGAqEhAkTfkFBqiSQusb9V4cC1eghI52vRcHam2vr3sE+pw0w90k3d8U+UX41ThrGXwKCuZ6F9WFofBkDd0C/X96Z6o2HhFOlDR0D7j7dsEO363HkqT9xbCgDfFSSRF9b7LfH5KP+fmC5OpNSN3cF3YJuHmXPhEwWbHaZO9k9W42G4todcsPh/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CY8PR11MB7777.namprd11.prod.outlook.com (2603:10b6:930:71::14)
 by CHAPR11MB9680.namprd11.prod.outlook.com (2603:10b6:610:300::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 09:16:48 +0000
Received: from CY8PR11MB7777.namprd11.prod.outlook.com
 ([fe80::5a6:cd7:969c:fa41]) by CY8PR11MB7777.namprd11.prod.outlook.com
 ([fe80::5a6:cd7:969c:fa41%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:16:47 +0000
From: "Govindapillai, Vinod" <vinod.govindapillai@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Lankhorst, Maarten" <maarten.lankhorst@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "jani.nikula@linux.intel.com" <jani.nikula@linux.intel.com>
CC: "Shankar, Uma" <uma.shankar@intel.com>, "Chen, Antony"
 <antony.chen@intel.com>, "Syrjala, Ville" <ville.syrjala@intel.com>
Subject: Re: [PATCH] drm/xe: Share frontbuffer tracking per BO
Thread-Topic: [PATCH] drm/xe: Share frontbuffer tracking per BO
Thread-Index: AQHdjIgb7n0KUigAP0aXKeUCGzt1s7deBzUAgAVYxYCAA971gA==
Date: Mon, 21 Dec 2026 09:16:47 +0000
Message-ID: <7087e5fedf71c34a56a1b4e1b38b39de44f9972d.camel@intel.com>
References: <20261215113255.446291-1-vinod.govindapillai@intel.com>
 <3efbc473e3614c4326905808780bf720a3444113@intel.com>
 <a8846352-92e9-4102-97f6-dc13865c9b8b@intel.com>
In-Reply-To: <a8846352-92e9-4102-97f6-dc13865c9b8b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR11MB7777:EE_|CHAPR11MB9680:EE_
x-ms-office365-filtering-correlation-id: 378638a8-1ba3-4305-9745-08df5f4323e3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|376014|23010399003|366016|38070700021|4143699003|11063799006|56012099006|22082099003|18002099003|6133799003|10067099003|261022113327099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
x-microsoft-antispam-message-info: +jBrKZW9oTWgPPMjbbupeEfAfdjNd49Oq9hpej6VQWH+NwKX/XW7OF9J1AS6eV0QDrm5XuOXQXIXjETPI43/QRe736yrXoEwMZJKbYi7NrEmqGNQWLzBck3MMNvzc4EQoNjQk+txx/oxVnVHag20OGHu3IrRz13TNKiwe1Fsy13Z8bQQmmw7XGzNiZChsYjB1Bwm31Xca3MwMm24cDwAgKXuaCYWj/7MWZbffdPldv9g48x8S6gO8mo+wADyLHpMz+sxd/exD5hL8iauDKw+LhJ59+M/Zq6Kez1TyeLUPSA2WICAVsrq9kVuDXEsUk1yQRZYxD49mYEqKrdpxL9UGujR08nWX966VzJ4VMEttLOO0YV+/ADSEAqKuE76UDR1XMNkX8j3xiDfiqE3PtSv56mC1IP5XAR+Tg2PYLl4QMD1KJmVMIM9pjBTdzReLs/CF42VTHv91naJ8P4l/j81MfLSroq89PYXLPai2Njb05zU28nmSbF2zo+wRTxw7M3HRjNF78zu0rLt9pofNQ+Mb7JtU84gwO+uJW3jhIOyqp6r4s2xtkvSimwq0Aww0Z7BuudqBs7fxzP4gvWJ4KvYDbEgGAHJJisQHrU377OLT1QU7+WZt/VtSqbsqG1GFRlLPyFaT6PK9Uwk+cJ4Gesl+dGU0yBhgqYZW8/r22K+8dU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR11MB7777.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(376014)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022113327099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cXlKdTRuZzdGaWh5VlNXbjJaYm4zVkI0alFac1BXdjJrY0IvUGlDeVhhREdp?=
 =?utf-8?B?T0R3VHYxZkRmTUU0VUJodkNNdmdzd3RqVDNaamIwOTN0aGpQd3FFZC9lMSt6?=
 =?utf-8?B?bmpPbTM5L3EwcUg3dGFXNzdxS0VNR3ZIS1lxREtxeXJZUEtySGdaYTRUUTd1?=
 =?utf-8?B?NHJ1Rlp3Tk9PaUtvYk13V1dLNkM0ZE9BRGl1NWQzdXNpbEtmQ1BkZ1Zualh6?=
 =?utf-8?B?ZHJNWG52dXpadVVPVU5iUUdVUWFWSGFvK0c1alE4eHQ0cGpjcVJ6REc3S2d6?=
 =?utf-8?B?cjU1SkllWkFnUDlEd1NOL0xoLzBKVHArb2tiNjBpa0N2MmtTVDJzSmFqdXVt?=
 =?utf-8?B?aEk4cUJ0RHI5eC95UEZPZUczbWNYcXIwL1dVS05sMUkrLytyUjFJTlhmc1dF?=
 =?utf-8?B?b0NyalQybGFnVXY2b1c1cWhmSE51b1RYcjl3NTA0OFJjZWpBY0RjVDF5NEVw?=
 =?utf-8?B?VENCK3ZmZ3JYdUl5VVRWMVNYR2EyK3NkZHNsaStKN2dGVjRTUWdzbUFrbHBW?=
 =?utf-8?B?UXVNZGZYY0Z4ai9hVnBRQmxHOGRnanduWXJZd09lNlRKY1ljQU9DNTIveUVv?=
 =?utf-8?B?QjFCdE9XdFcyb1hVbFQ3UlRDbkxRQXRJckRhZWhTUUswaEV4ZVBXZWdpQWVD?=
 =?utf-8?B?RVRxNDNVSzBTcVpLVU52c29oZ2M0L2k2MkRGckVWQ0hZc1VCUzVaQXd1bFlK?=
 =?utf-8?B?R0Y5ZlNoZkphQTVVWUxjMDA2bVpEVDM5WG80dVU4VDBqM0VwM0dabTR5UHNK?=
 =?utf-8?B?ZVJoVkZEb1FhUEU0TDZvdjlLSkRJWlVCTnE0WitBOGFycWFoR0xmS2RMdGhw?=
 =?utf-8?B?NE1JcUI4SnR0V3NxMzNKWktWOUl2L1p0SmJFY3ltSXEwUHNlN0I3a2JRU1li?=
 =?utf-8?B?YjBPWXp0U1dHNGc3NGJtdExUS0VzempKajQ3cHV6TFpkb05KNFhLQitTSHc1?=
 =?utf-8?B?eS9Fb2FabDdWUTE4T2Y5SVlTUDd2a3daREx3cDNuTFdkV0VubUQ3M3JRQWZv?=
 =?utf-8?B?Vk9UM2JTTkdXbWZPNDVkOGw0L3AzZkJuMTEzMVJsMGNtNkI0c1BqNE5oOWtP?=
 =?utf-8?B?SnhHcmVNSnMrb3pKZ2tOREpSQ1VTWFk0Y3ZodnAxa01IRExhQk56KzFDY3VU?=
 =?utf-8?B?NE1USElMZ1RIZlduRC9lREtKeFM4c00xRGw3UXZ1YnkyTVZiSnRFUk1mR005?=
 =?utf-8?B?SXptemhSelJVVTJjck0rbUpITm9nSHhZMVdteHQ5c1ZJb1FUSUdGUmY4Q2c3?=
 =?utf-8?B?dllSczZiREc3Q21OY3RkeW1YdjNxRXBZclBCRnFIbHFQUnJEUGNXUDk0Tnd1?=
 =?utf-8?B?TklkNG5qUjkwQnlac1oya3ZWem9CanRSRXYzbjhITEJzMWZyRTUxSjhBYjYv?=
 =?utf-8?B?SWkxck9VQ0oxOUsyT1BGWGhJUFpza0ROMGIvTkdnRmZEb1lpb0ppdlVGNjQr?=
 =?utf-8?B?cC8zM1gwUkNlZWVjZVhDR1hyNUgyaklDZ2pIb3dSU2ljK2kyNmNTd0dsN0Fu?=
 =?utf-8?B?OWxHbG1GNjl0Z3l4LzdMSVpOb0ZXZGtNVVUxYzljY2lKQ24zbnFYNDhQYkdm?=
 =?utf-8?B?R2dlejB4VW45RHZhYUhwS2krT1czSzVteUI0N2FYTzFaQzQ3N0RyeUFpcDBn?=
 =?utf-8?B?QnpSa3VocHliVmVRVUhtWVhlSFlEVkRoSk02ZVNqa1dURTVJSVIrVnFhWk5k?=
 =?utf-8?B?d3E2OEJ5dTQwcEJIcDlUY0xHNnVLVGFrM1FlMXJlVCtmc1c0Y21yb2ZIbFpE?=
 =?utf-8?B?eTFPOHJTRm52RlVMMlFXSmk3ZmoyNkt3eWlXTjZEWllhQ2FGRmZxWW1CSTds?=
 =?utf-8?B?NjVZZnlkMHdhMFFWMTM2dENYVFdXalNZZWNkNnU3MzNXbi84R0NnL0tzc1oy?=
 =?utf-8?B?Y2N2SVFkYzdRZmczY0UwejdlRzc5SnBQT1ZHZ0ZIbE5PaEtoSXpsTXJDT0lX?=
 =?utf-8?B?Q3NHTjJKR2phZHVPdDZVN3FwdzFpek50VW1QU0t2aGlOb1U0d0N0NUY2ekta?=
 =?utf-8?B?M05xTXQ2YWdScmhvUVRXVlRaVFlqYWRyRjlSM3VHcHJyNVVCTVRIWUtKMnBB?=
 =?utf-8?B?UTFzNFJzRVl2dGpOQlNNcXZaNk0yY0FoNitITURBWnlmc2RmVUlwcW1uYUdn?=
 =?utf-8?B?Wnc1elJpOUl3bUhBcXR6SXBKWXRjRzZjZXpDeEk2bW90blJoNFFhUWhBWHhR?=
 =?utf-8?B?QkFtY25GOUtZT21QSUZUaVdhOEZOeit2bXlTakd6UlFPK0N1WGFWL0t3RzBw?=
 =?utf-8?B?MFJEQytGWWI0M2F2ZHdKTDEyQ3QyamROSTJvTW5zcmxqdU9sYTNKZEI2SkND?=
 =?utf-8?B?SFJCVGt5K29QWTB2L3hTWWp3ZStIdjNvVFJOeENLQUlFVUZNMWM5bDZPZWFa?=
 =?utf-8?Q?I0i4bYmmqILHfKRDA+/Rao9Dw7oaWUi2HnFQrgsvNJTsv?=
x-ms-exchange-antispam-messagedata-1: z5XTaHjEBR3DRHVt714mT7SgoXpT2In2J44=
Content-Type: text/plain; charset="utf-8"
Content-ID: <74BC86419282C64397DEEEDA1B944328@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: biGs+5EHZcmeSFt687TkCYG/w03HtTgHM79WwUDQlQXsnUM2HJZxkJl2ct1mIG0g1A3SsLfX0r8vZ+l0HuuqADlvmu0rvUpLNGghmWYWuYny/fLgBqtM9gpCmVvsyR7m79dzopmkbgOvA9Glo5bPKYeO37DpkfvHVCDatECgXyC5cRcu6/JrqYUpbS8WQ7HQbydivddSZbJqd4yi8zgMFRKRp4abBIRLZA8BBIW1D47pTPawqlM+kIk8doCIHfeXfZ3IJ3OF3nPDN2mUNJtT/xZmW3gRAsZWMJeVRK73WvVyVbnPM0YvQz7TjC61l01Qp25N++ftinwkbmISafZYqw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7777.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 378638a8-1ba3-4305-9745-08df5f4323e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:16:47.9437 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B0Uc46gc3bBbJ0MCD421ngFV4OL3hMemOiOItQIjz+jW/imWjlsNtsUkwvxvLa3Red+EfXarj5VHGjT89e3utjNGdiyt5tjgIwlyAPaqbig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9680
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFhcnRlbg0KDQpBY2NvcmRpbmcgdG8gQW50b255IGlzc3VlIGlzIG9ic2VydmVkIG9ubHkg
d2l0aCBYMTEsIHdvcmtzIGluIHdheWxhbmQuDQpBbnRvbnkgdmVyaWZpZWQgdGhpcyBwYXRjaCBv
biB0aGUgWDExLiBJc3N1c2UgaXMgbm90IHNlZW4gd2hlbiBGQkMgaXMNCm9mZiBhcyB3ZWxsLg0K
DQpNdWx0aXBsZSBmcmFtZWJ1ZmZlcnMgYXJlIGNyZWF0ZWQgd2l0aCBzYW1lIEJPIGFuZCBmcm9t
IHRoZSBsb2dzIEkgY2FuDQpzZWUgdGhhdCBkaXJ0eUZCIGlzIGluZGVlZCBnZXR0aW5nIGNhbGxl
ZCBvbiB0aG9zZSBGQnMuIEJ1dCBpbg0KeGVfZnJvbnRidWZmZXJfZ2V0KCkgZm9yIGVhY2ggbmV3
IEZCLCBhIG5ldyBmcm9udCBidWZmZXIgb2JqZWN0IGlzDQpjcmVhdGVkLiBTbyBvbiBzdWJzZXF1
ZW50IGRpcnR5RkIgY2FsbHMgdGhlc2UgZnJvbnQgYnVmZmVyIGJpdHMgYXJlIDANCmFuZCBpbnRl
bF91c2VyX2ZyYW1lYnVmZmVyX2RpcnR5KCkgcmV0dXJuIGltbWVkaWF0ZWx5IGFuZCBsZWFkcyB0
byBGQkMNCmlzIG5ldmVyIG51a2VkIGFuZCBDRkIgcmVtYWlucyBzdGFsZS4gDQoNClRoaXMgaXMg
aG93IGk5MTUgaXMgaGFuZGxpbmcgdGhpcy4gU28gdGhvdWdodCB0aGUgc2FtZSBhcHBsaWVzIGhl
cmUuDQoNCkJSDQpWaW5vZA0KDQpPbiBGcmksIDIwMjYtMTItMTggYXQgMjM6MDkgKzAxMDAsIE1h
YXJ0ZW4gTGFua2hvcnN0IHdyb3RlOg0KPiBIZXksDQo+IA0KPiBJZiB0aGlzIHB0Y2ggZml4ZXMg
dGhpbmdzLCBpdCBzZWVtcyBtb3JlIGxpa2UgYSB1c2Vyc3BhY2UgcHJvYmxlbS4NCj4gQXJlIG11
bHRpcGxlIGZyYW1lYnVmZmVycyBjcmVhdGVkIGZvciB0aGUgc2FtZSBCTz8gV2h5Pw0KPiBBQW5k
IGlmIHRoZSBjb21wb3NpdG9yIGRvZXMgY3JlYXRlIG11bHRpcGxlIGZyYW1lYnVmZmVycywNCj4g
d2h5IGFyZSBub3QgYWxsIGZyYW1lYnVmZmVycyBpbnZhbGlkYXRlZCBieSB1c2Vyc3BhY2UgaW4g
dGhhdCBjYXNlPw0KPiANCj4gVGhlIGtlcm5lbCBpcyBjb3JyZWN0IGhlcmUsIGlmIHRoZSBwYXRj
aCBleHBvc2VzIGEgcHJvYmxlbSwgaXQncw0KPiBjYXVzZWQgYnkgbWlzYmVoYXZpbmcgdXNlcnNw
YWNlLg0KPiANCj4ga2luZCByZWdhcmRzLA0KPiB+TWFhcnRlbiBMYW5raG9yc3QNCj4gDQo+IE9u
IDEyLzE1LzI2IDEzOjMwLCBKYW5pIE5pa3VsYSB3cm90ZToNCj4gPiBPbiBUdWUsIDE1IERlYyAy
MDI2LCBWaW5vZCBHb3ZpbmRhcGlsbGFpDQo+ID4gPHZpbm9kLmdvdmluZGFwaWxsYWlAaW50ZWwu
Y29tPiB3cm90ZToNCj4gPiA+IE11bHRpcGxlIGZyYW1lYnVmZmVycyBjYW4gcmVmZXJlbmNlIHRo
ZSBzYW1lIFhFIGJ1ZmZlciBvYmplY3QuDQo+ID4gPiBUcmFjaw0KPiA+ID4gZnJvbnRidWZmZXIg
cGxhbmUgYml0cyBvbiB0aGUgQk8gcmF0aGVyIHRoYW4gc2VwYXJhdGVseSBmb3IgZWFjaA0KPiA+
ID4gZnJhbWVidWZmZXIsIHNvIERJUlRZRkIgbm90aWZpY2F0aW9ucyByZWFjaCBGQkMgYW5kIFBT
Ug0KPiA+ID4gY29ycmVjdGx5Lg0KPiA+ID4gDQo+ID4gPiBDbG9zZXM6DQo+ID4gPiBodHRwczov
L2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvZHJtL3hlL2tlcm5lbC8tL2lzc3Vlcy84MjgyDQo+ID4g
PiBTdWdnZXN0ZWQtYnk6IFVtYSBTaGFua2FyIDx1bWEuc2hhbmthckBpbnRlbC5jb20+DQo+ID4g
PiBTaWduZWQtb2ZmLWJ5OiBWaW5vZCBHb3ZpbmRhcGlsbGFpDQo+ID4gPiA8dmlub2QuZ292aW5k
YXBpbGxhaUBpbnRlbC5jb20+DQo+ID4gPiAtLS0NCj4gPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hl
L2Rpc3BsYXkveGVfZGlzcGxheS5jwqDCoMKgwqAgfMKgIDIgKw0KPiA+ID4gwqBkcml2ZXJzL2dw
dS9kcm0veGUvZGlzcGxheS94ZV9mcm9udGJ1ZmZlci5jIHwgNDQNCj4gPiA+ICsrKysrKysrKysr
KysrKysrKystLQ0KPiA+ID4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfYm9fdHlwZXMuaMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgfMKgIDMgKysNCj4gPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hl
X2RldmljZV90eXBlcy5owqDCoMKgwqDCoMKgwqAgfMKgIDQgKysNCj4gPiA+IMKgNCBmaWxlcyBj
aGFuZ2VkLCA1MCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPiA+ID4gDQo+ID4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5jDQo+ID4g
PiBiL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hlX2Rpc3BsYXkuYw0KPiA+ID4gaW5kZXgg
OWY0NTJhMTMxN2Y4Yi4uMDEyMThkN2ZhZWQwMiAxMDA2NDQNCj4gPiA+IC0tLSBhL2RyaXZlcnMv
Z3B1L2RybS94ZS9kaXNwbGF5L3hlX2Rpc3BsYXkuYw0KPiA+ID4gKysrIGIvZHJpdmVycy9ncHUv
ZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5jDQo+ID4gPiBAQCAtNTAzLDYgKzUwMyw4IEBAIGlu
dCB4ZV9kaXNwbGF5X3Byb2JlKHN0cnVjdCB4ZV9kZXZpY2UgKnhlKQ0KPiA+ID4gwqAJaWYgKCF4
ZS0+aW5mby5wcm9iZV9kaXNwbGF5KQ0KPiA+ID4gwqAJCWdvdG8gbm9fZGlzcGxheTsNCj4gPiA+
IMKgDQo+ID4gPiArCXNwaW5fbG9ja19pbml0KCZ4ZS0+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4g
PiArDQo+ID4gPiDCoAlkaXNwbGF5ID0gaW50ZWxfZGlzcGxheV9kZXZpY2VfcHJvYmUocGRldiwg
JnBhcmVudCk7DQo+ID4gPiDCoAlpZiAoSVNfRVJSKGRpc3BsYXkpKQ0KPiA+ID4gwqAJCXJldHVy
biBQVFJfRVJSKGRpc3BsYXkpOw0KPiA+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94
ZS9kaXNwbGF5L3hlX2Zyb250YnVmZmVyLmMNCj4gPiA+IGIvZHJpdmVycy9ncHUvZHJtL3hlL2Rp
c3BsYXkveGVfZnJvbnRidWZmZXIuYw0KPiA+ID4gaW5kZXggMTEzZmMwMTdlZTk0OC4uNzRjZDRi
NmRkMjk3MCAxMDA2NDQNCj4gPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hl
X2Zyb250YnVmZmVyLmMNCj4gPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hl
X2Zyb250YnVmZmVyLmMNCj4gPiA+IEBAIC0xLDEwICsxLDEzIEBADQo+ID4gPiDCoC8vIFNQRFgt
TGljZW5zZS1JZGVudGlmaWVyOiBNSVQNCj4gPiA+IMKgLyogQ29weXJpZ2h0IMKpIDIwMjYgSW50
ZWwgQ29ycG9yYXRpb24gKi8NCj4gPiA+IMKgDQo+ID4gPiArI2luY2x1ZGUgPGxpbnV4L3NwaW5s
b2NrLmg+DQo+ID4gPiArDQo+ID4gPiDCoCNpbmNsdWRlIDxkcm0vZHJtX2dlbS5oPg0KPiA+ID4g
wqAjaW5jbHVkZSA8ZHJtL2ludGVsL2Rpc3BsYXlfcGFyZW50X2ludGVyZmFjZS5oPg0KPiA+ID4g
wqANCj4gPiA+IMKgI2luY2x1ZGUgImludGVsX2Zyb250YnVmZmVyLmgiDQo+ID4gPiArI2luY2x1
ZGUgInhlX2JvLmgiDQo+ID4gPiDCoCNpbmNsdWRlICJ4ZV9mcm9udGJ1ZmZlci5oIg0KPiA+ID4g
wqANCj4gPiA+IMKgc3RydWN0IHhlX2Zyb250YnVmZmVyIHsNCj4gPiA+IEBAIC0xNSw3ICsxOCwx
OCBAQCBzdHJ1Y3QgeGVfZnJvbnRidWZmZXIgew0KPiA+ID4gwqANCj4gPiA+IMKgc3RhdGljIHN0
cnVjdCBpbnRlbF9mcm9udGJ1ZmZlciAqeGVfZnJvbnRidWZmZXJfZ2V0KHN0cnVjdA0KPiA+ID4g
ZHJtX2dlbV9vYmplY3QgKm9iaikNCj4gPiA+IMKgew0KPiA+ID4gLQlzdHJ1Y3QgeGVfZnJvbnRi
dWZmZXIgKmZyb250Ow0KPiA+ID4gKwlzdHJ1Y3QgeGVfYm8gKmJvID0gZ2VtX3RvX3hlX2JvKG9i
aik7DQo+ID4gPiArCXN0cnVjdCB4ZV9kZXZpY2UgKnhlID0geGVfYm9fZGV2aWNlKGJvKTsNCj4g
PiA+ICsJc3RydWN0IHhlX2Zyb250YnVmZmVyICpmcm9udCwgKmN1cjsNCj4gPiA+ICsNCj4gPiA+
ICsJc3Bpbl9sb2NrKCZ4ZS0+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gPiArCWN1ciA9IGJvLT5m
cm9udGJ1ZmZlcjsNCj4gPiA+ICsJaWYgKGN1cikNCj4gPiA+ICsJCWtyZWZfZ2V0KCZjdXItPnJl
Zik7DQo+ID4gPiArCXNwaW5fdW5sb2NrKCZ4ZS0+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gPiAr
DQo+ID4gPiArCWlmIChjdXIpDQo+ID4gPiArCQlyZXR1cm4gJmN1ci0+YmFzZTsNCj4gPiA+IMKg
DQo+ID4gPiDCoAlmcm9udCA9IGttYWxsb2Nfb2JqKCpmcm9udCk7DQo+ID4gPiDCoAlpZiAoIWZy
b250KQ0KPiA+ID4gQEAgLTI4LDcgKzQyLDIzIEBAIHN0YXRpYyBzdHJ1Y3QgaW50ZWxfZnJvbnRi
dWZmZXINCj4gPiA+ICp4ZV9mcm9udGJ1ZmZlcl9nZXQoc3RydWN0IGRybV9nZW1fb2JqZWN0ICpv
YmopDQo+ID4gPiDCoAlkcm1fZ2VtX29iamVjdF9nZXQob2JqKTsNCj4gPiA+IMKgCWZyb250LT5v
YmogPSBvYmo7DQo+ID4gPiDCoA0KPiA+ID4gLQlyZXR1cm4gJmZyb250LT5iYXNlOw0KPiA+ID4g
KwlzcGluX2xvY2soJnhlLT5mcm9udGJ1ZmZlcl9sb2NrKTsNCj4gPiA+ICsJY3VyID0gYm8tPmZy
b250YnVmZmVyOw0KPiA+ID4gKwlpZiAoY3VyKSB7DQo+ID4gPiArCQlrcmVmX2dldCgmY3VyLT5y
ZWYpOw0KPiA+ID4gKwl9IGVsc2Ugew0KPiA+ID4gKwkJY3VyID0gZnJvbnQ7DQo+ID4gPiArCQli
by0+ZnJvbnRidWZmZXIgPSBjdXI7DQo+ID4gPiArCX0NCj4gPiA+ICsJc3Bpbl91bmxvY2soJnhl
LT5mcm9udGJ1ZmZlcl9sb2NrKTsNCj4gPiA+ICsNCj4gPiA+ICsJaWYgKGN1ciAhPSBmcm9udCkg
ew0KPiA+ID4gKwkJaW50ZWxfZnJvbnRidWZmZXJfZmluaSgmZnJvbnQtPmJhc2UpOw0KPiA+ID4g
KwkJZHJtX2dlbV9vYmplY3RfcHV0KGZyb250LT5vYmopOw0KPiA+ID4gKwkJa2ZyZWUoZnJvbnQp
Ow0KPiA+ID4gKwl9DQo+ID4gPiArDQo+ID4gPiArCXJldHVybiAmY3VyLT5iYXNlOw0KPiA+ID4g
wqB9DQo+ID4gPiDCoA0KPiA+ID4gwqBzdGF0aWMgdm9pZCB4ZV9mcm9udGJ1ZmZlcl9yZWYoc3Ry
dWN0IGludGVsX2Zyb250YnVmZmVyICpfZnJvbnQpDQo+ID4gPiBAQCAtNDAsOSArNzAsMTUgQEAg
c3RhdGljIHZvaWQgeGVfZnJvbnRidWZmZXJfcmVmKHN0cnVjdA0KPiA+ID4gaW50ZWxfZnJvbnRi
dWZmZXIgKl9mcm9udCkNCj4gPiA+IMKgfQ0KPiA+ID4gwqANCj4gPiA+IMKgc3RhdGljIHZvaWQg
ZnJvbnRidWZmZXJfcmVsZWFzZShzdHJ1Y3Qga3JlZiAqcmVmKQ0KPiA+ID4gKwlfX3JlbGVhc2Vz
KCZ4ZS0+ZnJvbnRidWZmZXJfbG9jaykNCj4gPiA+IMKgew0KPiA+ID4gwqAJc3RydWN0IHhlX2Zy
b250YnVmZmVyICpmcm9udCA9DQo+ID4gPiDCoAkJY29udGFpbmVyX29mKHJlZiwgdHlwZW9mKCpm
cm9udCksIHJlZik7DQo+ID4gPiArCXN0cnVjdCB4ZV9ibyAqYm8gPSBnZW1fdG9feGVfYm8oZnJv
bnQtPm9iaik7DQo+ID4gPiArCXN0cnVjdCB4ZV9kZXZpY2UgKnhlID0geGVfYm9fZGV2aWNlKGJv
KTsNCj4gPiA+ICsNCj4gPiA+ICsJYm8tPmZyb250YnVmZmVyID0gTlVMTDsNCj4gPiA+ICsJc3Bp
bl91bmxvY2soJnhlLT5mcm9udGJ1ZmZlcl9sb2NrKTsNCj4gPiA+IMKgDQo+ID4gPiDCoAlpbnRl
bF9mcm9udGJ1ZmZlcl9maW5pKCZmcm9udC0+YmFzZSk7DQo+ID4gPiDCoA0KPiA+ID4gQEAgLTU1
LDggKzkxLDEwIEBAIHN0YXRpYyB2b2lkIHhlX2Zyb250YnVmZmVyX3B1dChzdHJ1Y3QNCj4gPiA+
IGludGVsX2Zyb250YnVmZmVyICpfZnJvbnQpDQo+ID4gPiDCoHsNCj4gPiA+IMKgCXN0cnVjdCB4
ZV9mcm9udGJ1ZmZlciAqZnJvbnQgPQ0KPiA+ID4gwqAJCWNvbnRhaW5lcl9vZihfZnJvbnQsIHR5
cGVvZigqZnJvbnQpLCBiYXNlKTsNCj4gPiA+ICsJc3RydWN0IHhlX2JvICpibyA9IGdlbV90b194
ZV9ibyhmcm9udC0+b2JqKTsNCj4gPiA+ICsJc3RydWN0IHhlX2RldmljZSAqeGUgPSB4ZV9ib19k
ZXZpY2UoYm8pOw0KPiA+ID4gwqANCj4gPiA+IC0Ja3JlZl9wdXQoJmZyb250LT5yZWYsIGZyb250
YnVmZmVyX3JlbGVhc2UpOw0KPiA+ID4gKwlrcmVmX3B1dF9sb2NrKCZmcm9udC0+cmVmLCBmcm9u
dGJ1ZmZlcl9yZWxlYXNlLCAmeGUtDQo+ID4gPiA+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gPiDC
oH0NCj4gPiA+IMKgDQo+ID4gPiDCoHN0YXRpYyB2b2lkIHhlX2Zyb250YnVmZmVyX2ZsdXNoX2Zv
cl9kaXNwbGF5KHN0cnVjdA0KPiA+ID4gaW50ZWxfZnJvbnRidWZmZXIgKmZyb250KQ0KPiA+ID4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9ib190eXBlcy5oDQo+ID4gPiBiL2Ry
aXZlcnMvZ3B1L2RybS94ZS94ZV9ib190eXBlcy5oDQo+ID4gPiBpbmRleCBiZWFlMjVkM2FkNGJl
Li40NmZmZWViMTg0NTA4IDEwMDY0NA0KPiA+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3hlL3hl
X2JvX3R5cGVzLmgNCj4gPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9ib190eXBlcy5o
DQo+ID4gPiBAQCAtMjEsNiArMjEsNyBAQCBzdHJ1Y3QgeGVfZGV2aWNlOw0KPiA+ID4gwqBzdHJ1
Y3QgeGVfbWVtX3Bvb2xfbm9kZTsNCj4gPiA+IMKgc3RydWN0IHhlX3ZtOw0KPiA+ID4gwqBzdHJ1
Y3QgeGVfZXhlY19xdWV1ZTsNCj4gPiA+ICtzdHJ1Y3QgeGVfZnJvbnRidWZmZXI7DQo+ID4gPiDC
oA0KPiA+ID4gwqAjZGVmaW5lIFhFX0JPX01BWF9QTEFDRU1FTlRTCTMNCj4gPiA+IMKgDQo+ID4g
PiBAQCAtMzksNiArNDAsOCBAQCBzdHJ1Y3QgeGVfZXhlY19xdWV1ZTsNCj4gPiA+IMKgc3RydWN0
IHhlX2JvIHsNCj4gPiA+IMKgCS8qKiBAdHRtOiBUVE0gYmFzZSBidWZmZXIgb2JqZWN0ICovDQo+
ID4gPiDCoAlzdHJ1Y3QgdHRtX2J1ZmZlcl9vYmplY3QgdHRtOw0KPiA+ID4gKwkvKiogQGZyb250
YnVmZmVyOiBTaGFyZWQgZGlzcGxheSBmcm9udGJ1ZmZlciwgcHJvdGVjdGVkDQo+ID4gPiBieSB4
ZV9mcm9udGJ1ZmZlcl9sb2NrICovDQo+ID4gPiArCXN0cnVjdCB4ZV9mcm9udGJ1ZmZlciAqZnJv
bnRidWZmZXI7DQo+ID4gPiDCoAkvKiogQGJhY2t1cF9vYmo6IFRoZSBiYWNrdXAgb2JqZWN0IHdo
ZW4gcGlubmVkIGFuZA0KPiA+ID4gc3VzcGVuZGVkICh2cmFtIG9ubHkpICovDQo+ID4gPiDCoAlz
dHJ1Y3QgeGVfYm8gKmJhY2t1cF9vYmo7DQo+ID4gPiDCoAkvKiogQHBhcmVudF9vYmo6IFJlZiB0
byBwYXJlbnQgYm8gaWYgdGhpcyBhIGJhY2t1cF9vYmoNCj4gPiA+ICovDQo+ID4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2RldmljZV90eXBlcy5oDQo+ID4gPiBiL2RyaXZl
cnMvZ3B1L2RybS94ZS94ZV9kZXZpY2VfdHlwZXMuaA0KPiA+ID4gaW5kZXggYjE2NzRhOWU2Yzhj
Mi4uZjQ1ZTNkM2NiYTcwZSAxMDA2NDQNCj4gPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9kZXZpY2VfdHlwZXMuaA0KPiA+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2Rldmlj
ZV90eXBlcy5oDQo+ID4gPiBAQCAtNyw2ICs3LDcgQEANCj4gPiA+IMKgI2RlZmluZSBfWEVfREVW
SUNFX1RZUEVTX0hfDQo+ID4gPiDCoA0KPiA+ID4gwqAjaW5jbHVkZSA8bGludXgvcGNpLmg+DQo+
ID4gPiArI2luY2x1ZGUgPGxpbnV4L3NwaW5sb2NrX3R5cGVzLmg+DQo+ID4gPiDCoCNpbmNsdWRl
IDxsaW51eC93b3JrcXVldWUuaD4NCj4gPiA+IMKgDQo+ID4gPiDCoCNpbmNsdWRlIDxkcm0vZHJt
X2RldmljZS5oPg0KPiA+ID4gQEAgLTk5LDYgKzEwMCw5IEBAIHN0cnVjdCB4ZV9kZXZpY2Ugew0K
PiA+ID4gwqAjaWYgSVNfRU5BQkxFRChDT05GSUdfRFJNX1hFX0RJU1BMQVkpDQo+ID4gPiDCoAkv
KiogQGRpc3BsYXk6IGRpc3BsYXkgZGV2aWNlIGRhdGEsIG11c3QgYmUgcGxhY2VkIGFmdGVyDQo+
ID4gPiBkcm0gZGV2aWNlIG1lbWJlciAqLw0KPiA+ID4gwqAJc3RydWN0IGludGVsX2Rpc3BsYXkg
KmRpc3BsYXk7DQo+ID4gPiArDQo+ID4gPiArCS8qKiBAZnJvbnRidWZmZXJfbG9jazogUHJvdGVj
dHMgQk8gZnJvbnRidWZmZXIgbG9va3VwDQo+ID4gPiBhbmQgbGlmZXRpbWUuICovDQo+ID4gPiAr
CXNwaW5sb2NrX3QgZnJvbnRidWZmZXJfbG9jazsNCj4gPiBXaXRob3V0IGxvb2tpbmcgaW50byB0
aGUgcHJvYmxlbSBvciB0aGUgc29sdXRpb24gKmF0IGFsbCosIHRoZSBjb2RlDQo+ID4gc21lbGwg
Zm9yIHRoaXMgbGluZSBpcyBiYWQuDQo+ID4gDQo+ID4gV2UndmUgd29ya2VkIHNvIGhhcmQgdG8g
bWluaW1pemUgYWxsIGRpc3BsYXktcmVsYXRlZCBzdHVmZiB0byB0aGUNCj4gPiBvbmUNCj4gPiBw
b2ludGVyIGFib3ZlLCBhbmQgYWRkaW5nIG1vcmUgZmVlbHMgbGlrZSBhIHNtYWxsIGRlZmVhdC4g
VGhpcw0KPiA+IHN0aWNrcw0KPiA+IG91dCBsaWtlIGEgc29yZSB0aHVtYi4NCj4gPiANCj4gPiAN
Cj4gPiBCUiwNCj4gPiBKYW5pLg0KPiA+IA0KPiA+ID4gwqAjZW5kaWYNCj4gPiA+IMKgDQo+ID4g
PiDCoAkvKiogQGRldmNvcmVkdW1wOiBkZXZpY2UgY29yZWR1bXAgKi8NCj4gDQoNCg==
