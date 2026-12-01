Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCEA606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 15:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqspTKi/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6527710FA49;
	Tue,  1 Dec 2026 15:55:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F85210E3E7
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 15:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140534; x=1827676534;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=dQ2+EDCunyz1Fyu9zGRsEqstkJrqMTeiwHQCf9GdLXs=;
 b=SqspTKi/zt9il6X6F3v/R7U1f4XOFH7jfqL1MqEz77VO3PBWFnK8cuxY
 bYN1UlhEVGPxfhFcLk6qBwMoHXwc1ENFkylFo0JM8EpcpyoTsshPR/sZI
 kLqA9gs78pZOeD0n2BbGYXksSYzvA1fzFSEDl6Q7pZHGX9TzTWPvkYT07
 Z4jhzaNst+VRLEyoR+m2f2g2qiK/nNO8Mzvhl6eXWsRYlhl4zRqsPnN+D
 836XMUxGYqKmRq18bC4fF9xBL1JVfIpx1tZNN+nDFm8/7nCwE3ygipw0f
 JjnacTN79M7sli1RGS2jSZQRCjIzcYDYLWYLyiLJx4AG56qsKcfrUdeLL Q==;
X-CSE-ConnectionGUID: oEvrh3vcSBCGF51rZj1w/w==
X-CSE-MsgGUID: VSSSDm91S16aoBJzIqjKFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5097823"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5097823"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:55:30 -0800
X-CSE-ConnectionGUID: mhiPYRqdQVSn/StdLu45/w==
X-CSE-MsgGUID: U6XqH+3dS8+dIR9WVcQ59w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13666274"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:55:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 07:55:29 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 07:55:29 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 07:55:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ULWQN5eI6f3bhylVm7ECugfILirPDs66aQdac1m28ZsayPfqmHDvefp9FDRrm7niEYZECHwtjOjfaaWZM2FZqlt87eszeFZogISD9N/VXVK5yTA4fSESA4Ze3rOLdv3eIV3lCcXdM5I2DZunMBqptyF0HyHjDuf+ibl4IFvRPBbIj42Bzdz3hWrScD/Kz+hwUXIpOisJf2glrC4jbF48Meu0neOnTlT1LmpAlfghdmshCeEr4iM3bvPTlDpkKRvGu2DxvBbmjjWLoh+8LMJaQ1KHpEDYXsY2fYWBpdzo1ABe20q1/2bdxG9A2fYYiLBzkPHu5WlIvytWEjs518fqUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dQ2+EDCunyz1Fyu9zGRsEqstkJrqMTeiwHQCf9GdLXs=;
 b=Frxn79N1e5s/K1EgM1eiyetg+FFzp8F2LbZlFZ2acoHBeM2G0uigGWnnNcU6afWBath2+q1gFJqkiHCZHEIh0mb/AAyRRxTdWavgKs1vYctDupNEP40jxZRi0M5wM3oPlMe1+5i2yyFfic4V+/3zaEtL95zKLr0uI9soXhNBQepAMtc5jv/1X3SnD/oFXnBhGlKB8ELwjzyw5QCH8nyZ2ViFoRYor62s6cIQmWHrDNqEMlqcWwZQ+Jbg2YbFBq6jTcBwVHJrgUO6tK3+eAEakKIk+j/7XRXUuJFvh6etWe+SEeY8FZyyh/7gLtGcIFxMdJTEUPfRVd/h/DE5copSlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by IA4PR11MB629737.namprd11.prod.outlook.com
 (2603:10b6:207:12b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:55:27 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:55:27 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Tauro, 
 Riana" <riana.tauro@intel.com>, "Vijay, Anoop C" <anoop.c.vijay@intel.com>
Subject: Re: [PATCH 0/2] Refactor to prepare for CRI media workaround
Thread-Topic: [PATCH 0/2] Refactor to prepare for CRI media workaround
Thread-Index: AQHdgRTxdJ7TR34crkqa8atSdlZx0bdIMxyAgAAje4A=
Date: Tue, 1 Dec 2026 15:55:27 +0000
Message-ID: <cabe31a97720ebfca5638821580de7a76576e00f.camel@intel.com>
References: <20261130215010.199139-4-stuart.summers@intel.com>
 <aw7QKcQkZemPcZH5@intel.com>
In-Reply-To: <aw7QKcQkZemPcZH5@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|IA4PR11MB629737:EE_
x-ms-office365-filtering-correlation-id: ab72dfbe-915d-4e34-9630-08df4fc384b7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: N2V2EQN8XDKVJlefQdtIjMGYa7NKBhJaG+WFrZyTZg4FGetmwZUBFtgqZwCghvPAvTyOHbVtwu5XhUorE3YRSSqt+jZMyECYtLW8toq/ksnJXPdjXNsE5QGznwaJT/dfYiioYZIwq4SjRP/PexRZj8ltw3xY4cWCruW613JGZjG9yqpOdfQjVAtcGEv7TSCIatUhK3fE5cqOolTrYcXQV0JwAYL9wqiD1lYwkevZ211ddDLA7YzhEZJpzLqEZ8nu18vmSO0T9OyFIwlbwyfMlqm7op943a4e27p3v83OrQeJIhwxz3DBHXnkSXodcmT7Iq07p+MYJSfGfe+e2roSl18/ZEc5/q0o2baxkNhE+U9L0Q5Fi358TtC80KhRoEsF32B1RckWwzPr8u0pjAI6Y1mBfcreqpLjs85C6CqVBNwqzjAVFs8VmDEhrt3Zkz8E+F4xl7XQ1AlF4bIyYIsSuYSFuBARxGXGE/3Tju8QCXwmUoJ3ZErZqJWgCqxizFSiMczUW9F94oLANltwg6eDQsTFhfba+LY97cOI+8qwsuNrvAVQS0Wv3S3KMTXUQzKUgt6t0qavcFLqPEnu2fgz/fvdLey8dnk0WEt+B8nFTQbNjhaKuYqNqHUOsSINUwXDA1yLXdyOeAt9BLao0BuedN1VKH6iuTd11yktWownIYk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M3FSUEhtQWNtR0trczZ4ZHpBbnNjMUI0MnR1cWdWeWZjOGRsdWpLc3RwK1ZZ?=
 =?utf-8?B?R2VrQmNPSGFvSW9TaUF2REJ2b2ozQWZYSFpqNlRWUm5JTmZHU3lKS2twZnB6?=
 =?utf-8?B?VEg3OWJER2ZuQWR2VFBrQk4vd0ZBTnFRZGNRNWVNekZOdno4Tk5zdGRFRS9P?=
 =?utf-8?B?SWtESWlZdjNLVktYLzg5T3BtRFpuS0MzdEhUMC9HR0xidWlRTjhxMFVKNzcv?=
 =?utf-8?B?RG1LMHdkVkRWWU11TEFrZ0hnYlgvRC9NYkJtRGJqTlhiajZzbmlrMFAwUzlH?=
 =?utf-8?B?RDM4ZDlNbmU1dE9ZVUU5ZU9hKzZBUTF4SWhuMHB4YjduWjA0dmY3T052djg2?=
 =?utf-8?B?ZlNDUTYxR1J4eSswSWJ3U2VUVkUwbitRUEo1WmtrVEcxamRvNVZDNE0vWk92?=
 =?utf-8?B?M0hRZWUwUnhYNGtXL0lEdDJNelduTmJGT0FNTXpLZ1prdUVxV1ZpTmJwSUM2?=
 =?utf-8?B?N3dSTGQrc3BkcStlWXZnYVdWSWdvWEF2NDJNMVREbktYajB6M1BqWWRJS3J6?=
 =?utf-8?B?MS9HdFpzdExyUFROSlgySTUwV1lLWG1pK2UwaXhhakJzRjViNnB3SEZlMHl5?=
 =?utf-8?B?a3J2alUyblp3OWl3ZkFRZXgwditPSXBxWE1pUW5qbjJDZTNYUnhTSWdKOEpP?=
 =?utf-8?B?ZWFlSXhQMFU3V2s0WkJHbW5XZ0FjSkoyYVZ5elNiMXJkRXA3SXU0SVQwR3VS?=
 =?utf-8?B?cEdWaHlKVk11a05tZFhNZkRaR2lidnlyYlJDTFZ0S1FHV1ZidklMQUpId3hr?=
 =?utf-8?B?K1VsVFN0R2ZpaVZVb21hK1l6alRoOFpXdndIV29IcDVBWmEvZ1NFWXR1WmtO?=
 =?utf-8?B?eDk2Z29BaFBGS0JZUlc5Zi9lR2NES3dZcUxrbk9LYlBQSHFHQkxhWnh0bTJa?=
 =?utf-8?B?eU92REdOZ2k4Q3RjeVZzQ3drNVF0Y01aMW81VlJrMFMyTXhIWU5qeSt6UFhi?=
 =?utf-8?B?VVhnRlhnTXRQZEVPZE16dkNYRU53U0hTNmEvbWs5VzEwOE5aNGZxR1R3WGFn?=
 =?utf-8?B?QldMekY0TFk2TXFUTkk3S0FWWW9aU1FKUFVnT0szZkVpUmJoaXBkdnk0dy9u?=
 =?utf-8?B?OXdkdSsvRnBRWFBtTEgrbVc2b3Z6c2pqUW5XNkpwSllXR29FQ2VYNGZFb0Nu?=
 =?utf-8?B?RUROZTBUSDZNYkFEYkFNNHlRa2hmLzNETEJpbndxbE9iS25aNjJaM0pZQU0z?=
 =?utf-8?B?Q3NCV2d5SWRma01YUkpGaldUaFJqNEdlVmhhZWpNa3RHM3ZUdVdZcDRtNFBP?=
 =?utf-8?B?cUpmajNQY1JxcHN6RzFwWUVaUkR4TTk3SkkvcGR0ZnU3TGZTVGVqMnlyNWpi?=
 =?utf-8?B?dEdyUThpZW5IRUkycStkdysydXVKTG5XNmh4NkZpbElGUXVYYkthRzFMbFB1?=
 =?utf-8?B?eFRhcWVCVW5vUWFRc2kwZkVqeTZXektPSzZJMC80L3JqT1g3UC9RaDBHVENJ?=
 =?utf-8?B?eFE5QU9SNVRJYU9XdHhyWWR4MnlYaUhHS0xWZWhtUEI4N0NwMXpuUXNzbWZS?=
 =?utf-8?B?UmlPU3hKY2h0QWNkSUpqT2JwaGNDQU4xaVpyVlo5QmdBYldYNDRxWlJXajZI?=
 =?utf-8?B?MzluV2d1VzdEd3VZcVJUbWhLMy9kNjFBTGxaQzhyaDNGS2QvL2V4b0VHUjRZ?=
 =?utf-8?B?SDJrQlk5aVNDS2Y5dUU0T1BSWG5TLzhEY0pFK3NkRUVsNU5CWnJyMDZPV1kv?=
 =?utf-8?B?T2prQmorcWNmM09SUHdVdWlZeUorNTVtLzhvcXd2NmZydEIyZHNjamRFZFpB?=
 =?utf-8?B?Y1dXSVIrTEZiZE9LbFJjQkxZMnlxVXV3VndOM0YvcTZLSHJxUkJwdisxazdo?=
 =?utf-8?B?b0ROejVacEMwT3BwNXBNMzh2QjdaSkJkUHhtZkNmZmRCUk9EbWFac3FmMmc4?=
 =?utf-8?B?SVB1aFdwSDNiRFpVZWt5dXpUYk5mWjlTUnVqRy9Lb0pneUdsMktLbzVVeFpy?=
 =?utf-8?B?UWtOSUR2TlJtVUxVRDg5Yis0djkyc1hkd2R4MFl0WkJZVlRZZDgyaS9PR3ZH?=
 =?utf-8?B?N2k5SlhwMGliVktscVpWOElvMHNJQnFGc0lHbzJHa0FKRmliSG9Fb2FWQmNY?=
 =?utf-8?B?TDBWeVd4L1pxcjNRbXpMVlZhNTBnTDdtU0prZEZqMEI2RmZ1Z3JSNWViU25w?=
 =?utf-8?B?K3dyYWFITFA1MlY0ODZiQnFwazl1TnBBMVBONXpZRGhtMnUwQzV4T2UwVEl3?=
 =?utf-8?B?WlQvTEt2WFJFS0RtZlZPbmkvWFJKYkpTRCs3Wllpa3NvT2xkZ1ZDSmxUQlp2?=
 =?utf-8?B?aFFaczAyVzFBTm1TeHlGN1dTSHlWSWNIL2U3YVRSU3cwRElXNnRTb0RlUU4v?=
 =?utf-8?B?ajdnaS9PM2hsL2l2ZG5wQmVXV3dCNjZHLzNzZDdYUWM3NEgyaGw0Wjl6N0th?=
 =?utf-8?Q?oJyABKzikvZnsJCI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <44005F242D76914C9C1ED22289AA1FF7@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MUyG+03czqSUa5nMXZ3yMyoyYUZFn/N7GxwiZdtThN5m3x9ksi1YL2yLd0R3VFqUDhjjRPo0Enepvy5H10N3pir2as7yB0PEfaMjw/PDL6wLgIq1UMvL3DyIh0VnioOA1Vo6Fl2cDxAP3XVSUNxIactoMdP78mxuMfTu/2JKjD/rp5fV3OvhlfgsrYlPyCSKNZ4kAYVXRfIRRpXnag3HIeEyvv5Pw/cooLK1kDf/XH49vfPkJO7AH8Krd8GMVujdelBixskxz8GPz0Ffnl9SfKNeIQvtMxxfEiOISAA0cZ2nm7qwgV2BVSwbo2OfO2+NxyNhknXDejki+lXrnwyS6Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab72dfbe-915d-4e34-9630-08df4fc384b7
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:55:27.3377 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Vx9C6s4DvoZYE/g4GUe1zrDC2gSn/qVotm7M03BWx4gteAps2ytnoz5bdb3VciO+JTWUEsaLTegvfOXrYBCe/8S5fpHOlHOHrkRJDB4TQi8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB629737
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA4OjQ4IC0wNTAwLCBSb2RyaWdvIFZpdmkgd3JvdGU6DQo+
IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDA5OjUwOjEwUE0gKzAwMDAsIFN0dWFydCBTdW1tZXJz
IHdyb3RlOg0KPiA+IFRoaXMgaXMgYSBjb250aW51YXRpb24gb2YgdGhlIG9yaWdpbmFsIHNlcmll
cyBwb3N0ZWQgaW4gWzFdLg0KPiA+IFRoZXNlIHBhdGNoZXMgYXJlIGluIHByZXBhcmF0aW9uIGZv
ciB0aGUgbGFyZ2VyIHNlcmllcyBbMl0uDQo+ID4gDQo+ID4gVGhlIGZpcnN0IHBhdGNoIG1vdmVz
IGZyb20gYSBkeW5hbWljIGFsbG9jYXRpb24gb2Ygc29tZSBvZiB0aGUNCj4gPiBzeXNjdHJsIGJ1
ZmZlcnMgdG8gc3RhdGljIGFsbG9jYXRpb24gdG8gYXZvaWQgcmUtYWxsb2NhdGlvbiBpbiB0aGUN
Cj4gPiByZXN1bWUgcGF0aC4gVGhlIHNlY29uZCBwYXRjaCBtb3ZlcyB0aGUgd29ya2Fyb3VuZCBp
bml0aWFsaXphdGlvbg0KPiA+IGEgbGl0dGxlIGVhcmxpZXIgaW4gdGhlIGRyaXZlciBmb3IgYW4g
ZWFzaWVyIGhvb2sgaGVyZS4NCj4gPiANCj4gPiBBbGwgb2YgdGhpcyB3YXMgZGV2ZWxvcGVkIGlu
IGNvbGxhYm9yYXRpb24gd2l0aCBDbGF1ZGUgT3B1cy4NCj4gPiANCj4gPiB2MjogRHJvcHBlZCB0
aGUgdGhpcmQgcGF0Y2ggZnJvbSB0aGUgb3JpZ2luYWwgc2VyaWVzIGZvciBub3cgLSBpZg0KPiA+
IMKgwqDCoCB0aGlzIHR1cm5zIG91dCB0byBiZSBuZWVkZWQgSSdsbCByZXBvc3Qgd2l0aCBiZXR0
ZXINCj4gPiBqdXN0aWZpY2F0aW9uLg0KPiA+IMKgwqDCoCBBbHNvIHJlbW92ZWQgdGhlIHNwdXJp
b3VzIGNvbW1lbnQgaW4gdGhlIGNvZGUgUm9kcmlnbyBjYWxsZWQNCj4gPiBvdXQuDQo+IA0KPiBU
aGFua3MsDQo+IHB1c2hlZCB0byBkcm0teGUtbmV4dA0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcg
aGVscCBSb2RyaWdvIQ0KDQotU3R1YXJ0DQoNCj4gDQo+ID4gDQo+ID4gWzFdOiBodHRwczovL3Bh
dGNod29yay5mcmVlZGVza3RvcC5vcmcvc2VyaWVzLzE3Nzc5Mi8NCj4gPiBbMl06IGh0dHBzOi8v
cGF0Y2h3b3JrLmZyZWVkZXNrdG9wLm9yZy9zZXJpZXMvMTc5MTczLw0KPiA+IA0KPiA+IFN0dWFy
dCBTdW1tZXJzICgyKToNCj4gPiDCoCBkcm0veGUvc3lzY3RybDogVXNlIHByZWFsbG9jYXRlZCBt
YWlsYm94IHN0YWdpbmcgYnVmZmVycw0KPiA+IMKgIGRybS94ZTogUHJvY2VzcyBkZXZpY2UgT09C
IHdvcmthcm91bmRzIGR1cmluZyBlYXJseSBpbmZvIGluaXQNCj4gPiANCj4gPiDCoGRyaXZlcnMv
Z3B1L2RybS94ZS94ZV9kZXZpY2UuY8KgwqDCoMKgwqDCoMKgwqDCoCB8wqAgMyAtLQ0KPiA+IMKg
ZHJpdmVycy9ncHUvZHJtL3hlL3hlX3BjaS5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCA5
ICsrKysNCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9zeXNjdHJsX21haWxib3guYyB8IDU2
ICsrKysrKysrKy0tLS0tLS0tLS0tLQ0KPiA+IC0tLS0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS94
ZS94ZV9zeXNjdHJsX3R5cGVzLmjCoMKgIHwgMTEgKysrKysNCj4gPiDCoDQgZmlsZXMgY2hhbmdl
ZCwgNDAgaW5zZXJ0aW9ucygrKSwgMzkgZGVsZXRpb25zKC0pDQo+ID4gDQo+ID4gLS0gDQo+ID4g
Mi40My4wDQo+ID4gDQoNCg==
