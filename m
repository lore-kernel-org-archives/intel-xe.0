Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF857606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 15:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Woz85J7X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6B2010E3E7;
	Tue,  1 Dec 2026 15:55:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2F0110E660
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 15:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796140501; x=1827676501;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=tTvHLYTiOVb1PEHtZZgXWYObtxFpnZVq34O9nIgAB00=;
 b=Woz85J7XJhcv7CI7CjjDy+Ml6Cpk5mnitJj85y9TMnwc1k5l518j8A6N
 1v2nJBR7SNBOjq0a+az8WFnj+7bBa4Tp3zHT1GsxYtgruO72t8DcqbBv3
 XoVYavuOPrEbyL1pBeTXi+9l+UBNnEgbJmiziMTgDEETMbmfZaCJljRtp
 LdXe5Byz+rTZSCi0YHqDZmPu1FBmkFUxIR5cusoU7gboRukDluadkb6DK
 Q4Q9D9X8rr4Ftq9r48qYgwxkgGvfxs1YDQsGrIslOdzBxJSFTPsRMDz+v
 56FopD9VaTuFMLG7k+tMFNAz4D/UH1kR91CFHmVmbhy4fjq8WoEVhOfpE w==;
X-CSE-ConnectionGUID: uoSGlnkdTjOgmkhb2Ymhxw==
X-CSE-MsgGUID: GI/BsbWOQz+Jm+ze7NQr3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5097783"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5097783"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:55:00 -0800
X-CSE-ConnectionGUID: 7N/l8+PkQdu4fd9rO1nr4g==
X-CSE-MsgGUID: 4FGX+HJ3Q++qogjjD3OCOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13666163"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:55:00 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 07:54:59 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 07:54:59 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.22) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 07:54:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iCZy+C3tKNw/+T5Pnk3bLqcUr5fg8D295LoYDtkgXX233zrKe9QJPBex1xo3XL3QxJ/0aUkFbKypz7v8LZKFsvvQerk+4yowRzPlPNO/shUnNv2YOvXKonE+RquOCO2j6b6qvPqbTLoG+pm7kiSYHlLS7MTIaAkvzcZRsghDPSg357+FdchTL+k+kPRMPMb3pYnI6G1qTTCamd642x2ijRRUoOHfJC3FcoclI1bH9Ex93/V2rW67Qi79yK5RY4KCsN4IGXdIuLYRwFb5xij+gpa3HoabNXd/mcC3ijD98y2w2Dnkmge0zuySF0n3YiqoCqvzYI28UCUNBFAZkqlAow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tTvHLYTiOVb1PEHtZZgXWYObtxFpnZVq34O9nIgAB00=;
 b=A3m0TJdWSG1QYEa3SrMcTDG6WHY3CYB0cQExWevfABkMEx3YDws0uBKjniZN+fTP3L7XcktNStmGQcX2vx56vpTtDtv/Nku8R3zVH6BIgGXOO9Bo5yZfbu/ZYVUsMIb+FX6soH+Sp96CrzQ8BnNpqux6vFmZpMovtEy4xfAZJBAN7BBLpFxJ7dQ2eGrUfh16sMy6QkkRL66r4aiR8eeZoQrk27NOUgJJzApB6H47jteygF2lV7/Wp8IXkk8OQBEl7Prl5TCev2uF5ElLmzN2RNbZ0zYU00ZpBSnlj9aUBwN7UnW+UsOl80xs+QSUTVTUlbJWk0wQ3Pa6oEwKNrllTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SJ5PPFC35D45AFD.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::853) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:54:56 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:54:56 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Sousa, 
 Gustavo" <gustavo.sousa@intel.com>, "Roper, Matthew D"
 <matthew.d.roper@intel.com>
Subject: Re: [PATCH 0/8] Set up for debug configfs group
Thread-Topic: [PATCH 0/8] Set up for debug configfs group
Thread-Index: AQHdgSH+tbINm0xdCU62CCSQSWp2MLdIMpAAgAAjyAA=
Date: Tue, 1 Dec 2026 15:54:56 +0000
Message-ID: <f7fec28d3aef802a14b042d78e35d9544575a77e.camel@intel.com>
References: <20261130232438.584409-10-stuart.summers@intel.com>
 <aw7PyosOv_iUaC8A@intel.com>
In-Reply-To: <aw7PyosOv_iUaC8A@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SJ5PPFC35D45AFD:EE_
x-ms-office365-filtering-correlation-id: 2ab8b3ef-945f-4cd7-befd-08df4fc3725a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|38070700021|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261009221227099003|261021123027099003|261102123227099003|261026121527099003|4143699003|22082099003|18002099003|6133799003;
x-microsoft-antispam-message-info: q7+jxjFXsIOqjaSxyl3+7ECsROIvaK3PIDIBTQcyf16jjmujzuzKbOxDtQcMsE5Y7FMJD0Qemghs1TPjDtJFtti1H6o6j7Usu1KcPdTOj3CX7eLeqQFbJZr0Qj7IBuCJ5RdpuKp6M0o6AZmhwL87WuJIU2At96XMz3qA1V6qTz6T9oy7aFth4PuJPMV7D4h9WfHUILtNAUD+MIy0cAzbmZcLil7rx+wXQie1+SWKW7R0RghhLXwSwhuHrxj4ScABbdXdoynCcxaPL4yjL0GsuSRktIom0ZfeXKqFN2twdVovP4vc7/w7QkI4dhXqywMEUst5MPbgmwUKPKrfTlQ63YbI1cpfRHlDMBEkH5OEWsWNLmjeIUnqUj+zfmVjvjkbhda76fOb7HBNIDJdIMkxAmFwBJK0BQH9JlsZvFu9o+PalMUcq0waiEEP7cYmKr2RjWTUMeM+n1+E82vJw4e7M9qRSExYS1xz6zh+FWU5rWIzRoy5Mo51AWxAUu00a3xiEpIUE9mW5RnpuOF/4k0c0nDnGZ8HrWJtYEZVwskJKAYAMt10qE1/EmwUne+MjRr09KCfvZ9jyga7e4RzgwKdvKq90gqIGQ/NAxDwz2Ie38XhetR1BCumbPsbB2TFnudLarcWgJsQnGtQgzOQxOJr6rCfZvbvHK1B51LmDumTYLk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261009221227099003)(261021123027099003)(261102123227099003)(261026121527099003)(4143699003)(22082099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cmJldjN6NFhFZktnSy9qRlc3YjJMdENtVEZJMG1TRmtCUjZtRmZMLzl6VXFr?=
 =?utf-8?B?RmdwbDZGMStIclZxd29uS0ZDMWlXTE9nSnJKS3RlNVpNK0xtY2VhaDYwc1lK?=
 =?utf-8?B?SVhQSXBGc1d4YmQwOEtkVzAzaU5JNVR4d0dqNW41SUV6Qys4N2xZQmFDUTMz?=
 =?utf-8?B?bGtaYTVUWklWSjhZRDc1OTFQQ09xMDl6M2Fad0loQ0hzUkpiZkF6dm81bFhT?=
 =?utf-8?B?bDZJNVd6R3B3Sm1xcW00bjdQMXZvMmtpMWw0ZTFUTVFlWDkrNWQ5OXlVV1pa?=
 =?utf-8?B?b0RRVXhEZ1dnTmJlUVlTYzZ1N1ZPZGpqaGtSYTRXbDFFYmJ2MFh6c1o1RDAz?=
 =?utf-8?B?MGFyQ1d3OU5pdENhWmVZUVJOSy9FSWdDc09rVCtPQ25sNGRpSms5dXM2a05v?=
 =?utf-8?B?aXUveWZNQkxidTd2bzlQTWQ5VHA1cFpyNE56aC9xNk5tQmdLQjBGaERwRDcr?=
 =?utf-8?B?Q0k5M0hwRWwwd2JhUytkbmtYaUl4SUczQndoMlNST2JEaXBTaTZpVFg4Qy8z?=
 =?utf-8?B?ZFJBRXgrQXpIR2NPRVZsNTVGcW5BY3BlMVozSzAzdSttNjlCb0VjRm9OK3VE?=
 =?utf-8?B?elZNY05iUjZjNG9EemUwTEhQZnpmd0ZVYURnWHkrQXJTdzI4MjU0ZXVCVDh0?=
 =?utf-8?B?RjRwMERPUy9GeU9uRlc5ek8yYnM5QnpUN1ZDTnBjTUo0ZmlrVm5TeThHNlRZ?=
 =?utf-8?B?enl0K1BWTlB6R1YrNVh6cWFFdjEzT0xyMnlmQTRPbCtCS2duRTdqY09rKy9o?=
 =?utf-8?B?Q0FKb1QrdHRqTHJOeTBDK3NtOE9XdUpXdUU4cGRIM2RsQm1YdzRLKzZPd1Jy?=
 =?utf-8?B?bEt1aElBYjNPcGIwSGdRZFJMSkM5ZVpCWlU4d3NleUUrQ3R4RzVIemFOSXRT?=
 =?utf-8?B?a0RkL3RuSGc1aTF4aE9INnZBeDlXbWdwbHNtZW9vdkdvRVBKdmNMMGRTWTcx?=
 =?utf-8?B?Q0NzYmo4eUZpTEVxVE9DdHVPWk5iT1NCdEVkQ0U2RGR0WXh6bE10TjhqM2xT?=
 =?utf-8?B?dDcvY0IxcW05S2YxeDBaRUFpeEtYYlczdVFvZDQvaHhJNlRzR2hGaWF4RUpy?=
 =?utf-8?B?MlMyV3pIQis5bDVhcnpSQUgzSlRSSy9pUjF6anRiUUVOUmFIdTJOYkhJZUhh?=
 =?utf-8?B?Zzlxbi9zMlR1ZzVma25EMGFQMm4yOW5nTndxR0dHSzlDVHRUVEtXVFd3cXRX?=
 =?utf-8?B?YTNMU2xqb2pIejI3OEpnODJlbS9iT3lGTnVYcnlzYjQyakVIci9OdDlqREJh?=
 =?utf-8?B?ejdyakJVMWg0emlFeE8rSE9YRVRjQ2lIV1JZQS9iTmpablhaN1FiZVR3WnQ0?=
 =?utf-8?B?Y0lGUlB3Z1drOTl1SkxhTDZaTHplVGRhNkxaK3BYNVNwcGYwVDU5MlB0WEty?=
 =?utf-8?B?QTNkU1pMbTgzWmkzZUJLeHNxNmQ1YytNbXl2U0dpS2ZFSUJrRmYwRWxpaUM0?=
 =?utf-8?B?aGJpek5mSmpMbWxQRnFyV2hvTVBoQWE2TzFaeEJaQXhXWW93KzdmNUpXbEdr?=
 =?utf-8?B?U09ZZVRMQ3doaWw0M2EySkNHSGlhR21wTTRzZkV3eGNiUXlwa0hrZ1lOTnlY?=
 =?utf-8?B?eEk5cDJGbzBBQXRvZFY0MGNRMFdBemNBUUdKMUErYmpEZTNoWURNYXZqQmgx?=
 =?utf-8?B?QU5QazJUV2oxNzFwY0UyVDlIY0gySDVHRDRCOE9DazhheWw0YlhobFBQY2lX?=
 =?utf-8?B?ajZZK1pRRkhjcWtqL01najdxN1pGRWdNZGZJOVNtZzFzdjE3RHFpamRZcFN4?=
 =?utf-8?B?aGNhZUhOVEhCV0xyWUFDMGVjb01XNGI0RElhaUhac0Z4UDhjbzcwZnZiZG5V?=
 =?utf-8?B?TlExdlJKNTRTZUtqSndZdEwyZkFTRWxBbm9yWmVNN0M3amQwWm1jZ0t3bnEz?=
 =?utf-8?B?NG1pc0Y4Mk95alo5dXFLT0pFZS91aVhIUEEwdldYSEFPeldZaXc0UVUvZ1lS?=
 =?utf-8?B?Z3hhQVQyOFVYcW9FZGFPTXZ6UXNybzVqaEhhazNCMkZsU0lwRmJjd2xhOVhz?=
 =?utf-8?B?SlBrY2hGVEFkT1pRa1pVdFJwaWY5V3B3MXcxWHZMNXNWVGgyVVlSWUh1VEc3?=
 =?utf-8?B?VXVjRUx0V3NLVlgrYksxN0RFQStHejNRR1RUbXJXMVhxbUVuOEtSd1FkSHF3?=
 =?utf-8?B?RGw5YlFpQldCNlhzQUxjZmxtTzRIN2dJeUdJRGVQc2lEekVpVEVPY2Zpc0do?=
 =?utf-8?B?aXNuem80MWlZeGxOOW9ZaGRLQ0xWdWdIUC9TME42WFEzUkVZVmV5cW9xTkJx?=
 =?utf-8?B?MURnZlNsT1lUdXg2bkZLRk9WdXNOYWdtYnh1K2wvVzlodFIreDAyZFhvSlFE?=
 =?utf-8?B?WUhZMEpsT3FVbXBjUUdnbU1XK3VVZnpZd0dxZ2dPeDFMRjNtczQ1ZkdLdis2?=
 =?utf-8?Q?rYdhOlH0w4PRhv0k=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BDBD4E401E29F54B9BF67F87714989AC@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Isy2ZQxe9Jhp1VvHEbW6ABbm8in2xEjThu7CGSFHXflHHg9DG07r0Uw1tSAeNsXYPgI+nZGqf/c/lQGBDh/h965AQMqwXzoltjy6j5wUBtz6+0ovdDb9+GtG28nmjJFPxY12CxY2MbvcMdwZVd29N3UlVdeiSWirC79PcGeyUS8v+wPp0l7EFJempw9Wr03LmVBXolWXb3b3ES262b8xDCKbslo62fMd4GXvQNDFK6A5nQPMYsG8nT7m4R0raAUN+mX8Up6ri9oj3w5RMth99s1KNF0h7WrM17b1QZThx925FMEyBEseKIPmOS3koMbwsMQS3iwfRNME+2e3eTLQ9Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ab8b3ef-945f-4cd7-befd-08df4fc3725a
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:54:56.5050 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gXbvkFg7UdYp2c8qDQKWJYjDX2QTAM3o7LndUManKfXadI2fyFBwvPgYzcfb+pfaP6heRafQ4HJOQURJCHCjOXQO/qcwvHG2gEams5WXRxU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFC35D45AFD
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

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA4OjQ2IC0wNTAwLCBSb2RyaWdvIFZpdmkgd3JvdGU6DQo+
IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDExOjI0OjM4UE0gKzAwMDAsIFN0dWFydCBTdW1tZXJz
IHdyb3RlOg0KPiA+IFNwbGl0dGluZyBvdXQgcGF0Y2hlcyBmcm9tIFsxXSB3aGljaCBoYXZlIGFs
cmVhZHkgYmVlbg0KPiA+IHJldmlld2VkIHRvIGdldCBDSSByZXN1bHRzIGFuZCBnZXQgdGhlc2Ug
bWVyZ2VkLiBJJ2xsDQo+ID4gc2VuZCBvdXQgYW4gdXBkYXRlZCBzZXJpZXMgd2l0aCB0aGUgcmVz
dCBvZiB0aGUgcGF0Y2hlcw0KPiA+IGFmdGVyLg0KPiA+IA0KPiA+IE5vdGUgdGhhdCBJIHJlbW92
ZWQgdGhlICJBc3Npc3RlZC1ieTogTExNIiBhdHRyaWJ1dGlvbg0KPiA+IHBlciBsYXRlc3QgcmVx
dWlyZW1lbnRzLiBJIGFsc28gbWFkZSBzb21lIG1pbm9yIGNoYW5nZXMNCj4gPiBhcm91bmQgdGhl
IHJlYmFzZSAtIG1vc3RseSBkcm9wcGluZyB0aGUgZmFsbGJhY2sgZnVuY3Rpb25zDQo+ID4gc2lu
Y2UgdGhvc2Ugd2VyZSByZW1vdmVkLiBUaGVyZSB3YXMgYWxzbyBhIG5ldyBmdW5jdGlvbg0KPiA+
IGFkZGVkIGZvciB0aGUgZGlzYWJsZSB2cmFtIHBhZ2Ugb2ZmbGluZSBjb25maWdmcywgc28gdGhh
dA0KPiA+IGZ1bmN0aW9uIHdhcyByZWJhc2VkIGluIHRvIHRoaXMgc2VyaWVzIGFzIHdlbGwuDQo+
ID4gDQo+ID4gRXZlcnl0aGluZyBoZXJlIGhhcyBhbiBSLUIgYWxyZWFkeS4NCj4gDQo+IHB1c2hl
ZCB0byBkcm0teGUtbmV4dC4gVGhhbmtzIGZvciB0aGUgcGF0Y2hlcw0KDQpUaGFua3MgZm9yIHRo
ZSBoZWxwIHdpdGggcmV2aWV3cyBoZXJlIFJvZHJpZ28hDQoNCj4gDQo+ID4gDQo+ID4gdjI6IFJl
YmFzZSBhbmQgYWRkIHRoZSBuZXcgZm9yY2Vfb2NvZGVfbG9hZCBlbnRyeSB0byB0aGUNCj4gPiDC
oMKgwqAgdmFyaW91cyByZWZhY3RvcnMNCj4gPiB2MzogRG9uJ3QgY2hlY2sgQ09ORklHRlNfRlMg
c2luY2UgdGhpcyBpcyBub3cgYWx3YXlzDQo+ID4gwqDCoMKgIHNlbGVjdGVkIGZvciB4ZQ0KPiA+
IA0KPiA+IFsxXTogaHR0cHM6Ly9wYXRjaHdvcmsuZnJlZWRlc2t0b3Aub3JnL3Nlcmllcy8xNjU4
NzkvI3JldjEwDQo+ID4gDQo+ID4gU3R1YXJ0IFN1bW1lcnMgKDgpOg0KPiA+IMKgIGRybS94ZTog
R3VhcmQgY29uZmlnZnMgYXR0cmlidXRlIHJlYWRzIGluIGdldHRlcnMNCj4gPiDCoCBkcm0veGUv
Y29uZmlnZnM6IEZpeCBvdXQtb2YtYm91bmRzIHJlYWQgaW4gcGFyc2Vfd2FfYmJfbGluZXMoKQ0K
PiA+IMKgIGRybS94ZS9jb25maWdmczogQ29weSB3YV9iYiBvdXQgdW5kZXIgdGhlIGNvbmZpZ2Zz
IGxvY2sNCj4gPiDCoCBkcm0veGU6IEludmVydCB2cmFtX3BhZ2Vfb2ZmbGluZSBjb25maWdmcyBh
dHRyaWJ1dGUNCj4gPiDCoCBkcm0veGU6IE1ha2Ugc3Vydml2YWJpbGl0eV9tb2RlIGNvbmZpZ2Zz
IGF0dHJpYnV0ZSBhIGJpdG1hcA0KPiA+IMKgIGRybS94ZTogU29ydCB4ZV9jb25maWdfZGV2aWNl
IGZpZWxkcw0KPiA+IMKgIGRybS94ZTogU3BsaXQgb3V0IGNvbmZpZ2ZzIGRhdGEgc3RydWN0dXJl
cw0KPiA+IMKgIGRybS94ZTogQWRkIGEgbmV3IGRlYnVnIGZvY3VzZWQgY29uZmlnZnMgZ3JvdXAN
Cj4gPiANCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS9NYWtlZmlsZcKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCB8wqDCoMKgIDEgKw0KPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX2Nv
bmZpZ2ZzLmPCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDEzNjQgKysrKysrKysrKy0tLS0tLQ0KPiA+
IC0tLS0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmcy5owqDCoMKgwqDCoMKg
wqDCoMKgwqAgfMKgwqAgMzcgKy0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdm
c19kZWJ1Zy5jwqDCoMKgwqAgfMKgwqAgMTQgKw0KPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hl
X2NvbmZpZ2ZzX2RlYnVnLmjCoMKgwqDCoCB8wqDCoCAxMyArDQo+ID4gwqBkcml2ZXJzL2dwdS9k
cm0veGUveGVfY29uZmlnZnNfdHlwZXMuaMKgwqDCoMKgIHzCoMKgIDU5ICsNCj4gPiDCoGRyaXZl
cnMvZ3B1L2RybS94ZS94ZV9scmMuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqDC
oCAzOCArLQ0KPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX3Jhcy5jwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIHzCoMKgIDE4ICstDQo+ID4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVf
cmFzLmjCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqDCoCAyICstDQo+ID4gwqBk
cml2ZXJzL2dwdS9kcm0veGUveGVfcmFzX3R5cGVzLmjCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqDC
oCA0ICstDQo+ID4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfc3Vydml2YWJpbGl0eV9tb2RlLmMg
fMKgwqDCoCA3ICstDQo+ID4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfdHRtX3ZyYW1fbWdyLmPC
oMKgwqDCoMKgwqAgfMKgwqDCoCAyICstDQo+ID4gwqAxMiBmaWxlcyBjaGFuZ2VkLCA4MzEgaW5z
ZXJ0aW9ucygrKSwgNzI4IGRlbGV0aW9ucygtKQ0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGRy
aXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1Zy5jDQo+ID4gwqBjcmVhdGUgbW9kZSAx
MDA2NDQgZHJpdmVycy9ncHUvZHJtL3hlL3hlX2NvbmZpZ2ZzX2RlYnVnLmgNCj4gPiDCoGNyZWF0
ZSBtb2RlIDEwMDY0NCBkcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnNfdHlwZXMuaA0KPiA+
IA0KPiA+IC0tIA0KPiA+IDIuNDMuMA0KPiA+IA0KDQo=
