Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520DA606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 19:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6yNi0eD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16F7A89070;
	Thu, 24 Dec 2026 19:17:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F88289070
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 19:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798139850; x=1829675850;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=Tp71BTlTOxyGti8MUiCXkv/qg9IdIXjS2mQp79x9des=;
 b=m6yNi0eDg6eJGgwWm24jeqGilN4OBF8RT6a9k+YSe6woS2aGlGa1SpYh
 7iIOSKGR8J876Atfukm/XXBSniVUpbgLuvl/KahsOZvqnMtbjd8Y7ZHMH
 PO25gpENSBp4Jp2bDA2K3JOS1XOB0BGehCFNjdMeX6HvQW0tWFH+B+5ZC
 d2dczGZJOZyF77jbSqQQFsnjCWNpSvBL5nWG95tTYkafyK4AJXUDr0vfB
 oy4vhbaUybccKlVBfjTJM2E8vKpMSLC6JtlvplOrxHuyNM4ojh9G56P98
 mA4fGJAzyFYItwrHNkaqMfbcL21Eiwk1EznktfEaKlDVN5+Eo1gNb9Lku w==;
X-CSE-ConnectionGUID: muRPoFgpQ0mgFf7715L4fQ==
X-CSE-MsgGUID: VPgq0kixTxOFYpvqpPAu5w==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7177798"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7177798"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:17:30 -0800
X-CSE-ConnectionGUID: X+MUNV20SdOJln6U2doJAg==
X-CSE-MsgGUID: 7XpoRtLZRMmYBdiA98jJiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="19758329"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:17:30 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:17:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 11:17:29 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.16) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:17:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZifIpckGd1R5pqvkYcEqrG70V/H9IolCtQxnHKyh2tEzlZHKlEels0YWY7nPMqVWgVfRudN7GqCYAyF0x1yoR8v0mUPz2N7CEuV94/iwi4d/0B92xQrlSBsFHc4KCV5F+76gusd6OBQNFiP5tvieaXt0WapN+LXG1qh3/PLWl5LDY/3eTP/KV4O+YHn4UFHZUqHhxvRkF3FZjq82q1i0bdQ2ckcpANmvYW9EiHx1tfWEXS7yyOJvVkmSitVBqQtCA538SDozCC1Rkc66z4I0xiqG5IJ9sJu3sww7ub2wNJHewCY9hneDxWJ+Xjo4GdrEsnN+P+GE3vP7e9S3oLfKPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tp71BTlTOxyGti8MUiCXkv/qg9IdIXjS2mQp79x9des=;
 b=SBLIcmNvUYsgmuszI7jC4ONrxqHDkk91iBD+atGxw3jgntJpjK3/5C62Om+4lu6MPRUmFq108ne0VuncboK70j6ifHgU4g5DhmP2jMuYvh1w4gpeWrdBTlXcwdNLg3Ru01CaOc9VIM+I/1lEy8ijfQiIyz+QEm6oPeJqt/natev60NnOx1ouSgwhxIG+jW1fsS4n9vB2gCR3Z7gTPk1hnfx4eDVqOPPm7NawpWl2zQfd8m8D8FFgyUkaR5hbRSIPDkCi7/EQymiZr7sYn6AYI5+CJOrCtsutMnyQGNDNUFf8JEd9czXUlobOpCydXNgiwmkZlo2BOmXWCdhtv7ouyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by MW5PR11MB5763.namprd11.prod.outlook.com (2603:10b6:303:19a::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:17:27 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:17:27 +0000
From: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: "Filipchuk, Julia" <julia.filipchuk@intel.com>
Subject: Re: [PATCH v5 7/7] drm/xe/gsc: define GSC for WCL
Thread-Topic: [PATCH v5 7/7] drm/xe/gsc: define GSC for WCL
Thread-Index: AQHdkzHyhiSixgCrL0G6Fq28Jv4YaLdskG4A
Date: Thu, 24 Dec 2026 19:17:27 +0000
Message-ID: <7829bf0eae9d31ed73a370ef0003905f49a5ccf7.camel@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-16-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-16-daniele.ceraolospurio@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|MW5PR11MB5763:EE_
x-ms-office365-filtering-correlation-id: 3b7772cc-7430-4f68-b267-08df61f28c2d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|261223233116899003|23010399003|10067099003|18002099003|22082099003|261009223027099003|261021121427099003|11063799006|4143699003|56012099006|261102123227099003|38070700021;
x-microsoft-antispam-message-info: gNgs62aHp/FqGqkUzIA0YKUIxIUvU953KiBR48aAmsQHM1EOi56waLvfDCoZnzfePnxQHf91GIbib0HhewFcspua9li6wqIyrwfv+Qasj+vAAyMca5w9+xbTqj+Qb0EeCBW6vtTfanoKpiGEgJ0btwkZY0bAeHDbV0rWcigW2RS1lzkgfJHA+VRKZ3adPVc9D+QgZHs6EZSOLWRu4jPXmRXdPy70bMiaP/ZoPRh1YgbWRYfCs9bCuFhMIJXxCRCxZoypdF8DWPdeUvF1jQjzczvWfHYoSw2MDuKVOR3gFqniIi05tZKk4S9exRjcgv9c3MpFpudg/rVAZWCPkQUptJlfXB8gUHD4vMpOa2qwKrRPC0g9CWs90dvdLhhoIhpx504AgYHQCwlJv6LrtM2L8sDpFOJGol7NJbNqEwXXaPwslMERiWmRF0XmSpjOOL7P3yF8ZnIadBQNRn7mBiBZ8DavMqFrZiRAU7a9t957MsL/ZKg7+sxhdaq/mXMLz+VkqjKBzAvHnkZ58cgFE3C1mIZTkTMQxRRQf1pS7TuVdXjkB13PwDHHUqjpC3KCevsonHjLT2XyU6vm5RyMac55ZemxB31OaD5+k7QDeNV79wFKu4NqZ5DkEnkpicQ6ds5oJ807dS3r8CQNzT2/G0rgCBiLbdFlhRN2iO6czQZmFqTmQ745F8ECsLVqa+R/iQ+opCmheAGyABHlGae1UKnikxJHbw4ZaaGg4qyVg/bKiyI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVWPR11MB9883.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(261223233116899003)(23010399003)(10067099003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(11063799006)(4143699003)(56012099006)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WVBDOHRuK0s4aVJqNjJpZGtXU3g0Qzk2MjdUTmlJS2s5ZHFaWm5GR3NpdkVP?=
 =?utf-8?B?VWJ5YTVEcTNPUzIrZWRFQVNhWFloR3loSWZrRFk1U1NtUTdaTmVLTzZFb2dj?=
 =?utf-8?B?TjZqbVdvZ3djZXlBRlYyOWx2LzlkWDVHalY1N2wzZGRFaFUzT0hrclBPTWFT?=
 =?utf-8?B?SThsTy9UelZad3dzVnN3OXlMQnJMcWRCLy9OU0ZaLzIvNlJSRjI3SUtjMkdD?=
 =?utf-8?B?NUJHMnFobUl5RUppMDRrbjV6ditwUFBQK2xYMFVWWUZCdlNNeUlyNlZKbm1u?=
 =?utf-8?B?Tk9IS08zVWxmMlRIcHZIdDZPcXNiM09uS2dwb2NBWkhld1hnRnhoMFo4NmdI?=
 =?utf-8?B?VzFmaklGbk1SZ3VxMHdIeWVxWTFXNnUvMlhIcGh4TDQ4TG1NSmJVRlRoN3Fq?=
 =?utf-8?B?S21iQ1hReUFHVEpzWUovcHlLZjY2bllmSXpFeGdzNUY0NUhSMlZGTjlPNG1S?=
 =?utf-8?B?ZnZCVTA3LzJWMVh1dUJhbTZ4WTZiTzBqZVZtYkVadHd0bU1mUTZrS2cyTUVE?=
 =?utf-8?B?cUUzM1pIQkhNcmRlZlhjWms3ZkNoL3dVTEUyM2ZYOE1RZ0xUOUIxWXZhazkz?=
 =?utf-8?B?ZjRGRmtaajQ2dHpIQUtkK0JiaGlMT1JMSG1IOCtWaXJmd0kraTQ5YnZrVzNS?=
 =?utf-8?B?Z0RIZFRCc1pITEhZa3poeW56d3VRbStRNlV1ZzZRR3RVZExsZ29heFNNNU1M?=
 =?utf-8?B?Y3JMdGMzZ2w0WWgvWlliT1N4VGtjeTdCbTNiZlphODA4R0JDcUYzRDhqTmt5?=
 =?utf-8?B?RFN3ZVU0ZGJLZURvYnB0N0h2aE5lS0gvTkpHTEVwR2MybUF5Z1JieEw1UlhJ?=
 =?utf-8?B?am9BdDRoQjJPTzEybUo1SkwyNEdZNG12TmRtR2JnZkpCYUJSMVVhU0J5aWs2?=
 =?utf-8?B?Vmp0eW1TRGd4SVhCcUlpOXIvSUp4bXc5ZG1jUHlxMndEMmdIYjBPcXduUVNw?=
 =?utf-8?B?eUN4Yi9iT2FYRW9ES1ppL21GVWEvUk9yOG5sZ25DWDgyM00xNitSdTNtQmdL?=
 =?utf-8?B?alQ1TFdIUmN4d2I3WTd4T0xPZ1F2M3p6Q1JkM1RReWJ6b21XMzlXNWJlMEJT?=
 =?utf-8?B?Q21oYTlrUEVUZTJreVNkWjJnckUzOG8xY1NSZm82QjZ1bGFXdFhBV0JTRFlT?=
 =?utf-8?B?S0hNKzlJMlZBcjRmOUNoQjhqUURGTWFTL3lDV0QxZklnQWFoa1REMGcwV2Yx?=
 =?utf-8?B?TzhnZ1ZKZ0x3NW9lUG4zK3pXRkVlZFF5RHRkRzVjSzlla2REblNRRDhrcjI2?=
 =?utf-8?B?MmpodW1mWmpaL2hyYUFMSzgyRzYvME9OY0grMmpNT29CTUdpdi9KeU1DWXNn?=
 =?utf-8?B?OU8wbTZQYUFMSmpQOFFEOTdBVVpaUExVQTJCb2NabjVPUExnS28xcU9IMkZ4?=
 =?utf-8?B?UTdMelJDckFjYnNkRU1sMmtUNjdBU1JEUEdPWE45NjgrSGo4VENTdFlwVDB2?=
 =?utf-8?B?eElOWVBwNkxtUzNNd01XSWRLQkt4cUpUQ2M2c0h3WCtaUlhVNWlzMHgzVk9D?=
 =?utf-8?B?OHo1L3pVdG5DSnU2dUFpbGtIWVJhbWpieUlyQVVDKzJ5SDVZR09laldEdlVs?=
 =?utf-8?B?aG1kd1g5b2lGR2tjRWtSa0RGcTRINkowaGRJRnlRN3VGRnZqQW1OYTVvR3lV?=
 =?utf-8?B?SElKQ080WTc3cWYxVzVIRmRLdGovRXdTUDNEZ2NYUXl4aDhXdW9JMGYxQTM2?=
 =?utf-8?B?c3B2WFVkM2FSbVdQbm1PR2xYWnpNdTBvSVRUR21hYm1Xa1ZMWW1Bdnd6TFNq?=
 =?utf-8?B?MEF3dGkzQlRJWGl3OENnRmhRanhRZ2p6TnFpeHF4enQxdjVhSU9MY2YrRVZZ?=
 =?utf-8?B?bGZ3b3pYN2FsNDA3KzArYWd6Z0JBdmlIbEpSakxscGRqeHJ4cFNVaXkxSjFx?=
 =?utf-8?B?SjlPdUxWUlIvU05DOGFSM3FIckNoWGZjSSs2eXYyWU1wbDlBZmJEdmxoR05a?=
 =?utf-8?B?TWJFNGxhdnZoTVcydzRrcmJjNFJqa0t3UWhxWTkyVDlYZ3hnemZDREdDVzJJ?=
 =?utf-8?B?blN5UDdPZUw3bTNodzFKSDA5SDZyTC81b0YzUXR4RzhCUkxqREt6L2FFenZq?=
 =?utf-8?B?TGlYaDRxZWNLZmJKV3h3R3AvaytxY3VPZTExWXowTGdTSktBRFR3NW5oY2Rv?=
 =?utf-8?B?T2dDc1FXWW5LeUE5a3dSZllqd2RFYzNyeEpPWFNNUTB6bDZSSElVdU04bTE5?=
 =?utf-8?B?NXhGUU5nbFJrR2NXSTEvSVNXWjR5SVJrR1NhamYrVFhDemZiQjhoWGFJcGZR?=
 =?utf-8?B?YnVyN1VMdnNtbTl2UWdQekdsUytpc1lBN295VU56Qk1SekRxVW9VYUZibWpt?=
 =?utf-8?B?UVFvVDZDdHk1QUU1dWF3b3gxQlhjRU14RDB3MHNTYWlBUXlDVVc3K0RjM1Rh?=
 =?utf-8?Q?pGIXB+S5++STbZ7FaWlxtV/wX1IBMdSgOKWmK?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C109BD0E8F6D7A4B9100E90D002473F2@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fAMBsUHxGjPxM6uuzGHHNuNAmvG71JFG8LXyUlJ+Pi/ZgYL3Waf9Eroy3SI9CP6Jabkf7gZDC6d8oUXBy5/ppf/DKnvCouhxT00W10NchB6qUYjbgCz8VYIQq9lrvet+kCitYPeN5j5X8rYJRF9BGRKUO57ZKjX7TeybenGG+5U3yZ08k/1blJlIUx+RMIXAvBeSqACBEUEBS392m1/H94MKJ+jdH6eIgfiWevz+SKwT1T8ghIGUqjR+QsSlnHb3Mp8sUindE5T0aNSq3iqH4n+8WCeW0TjKz3mJknH/luVDVMPeeYiF7JRl1MSQ8QhzWLPgwYy/dOC6JW/vJQ2jHA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b7772cc-7430-4f68-b267-08df61f28c2d
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:17:27.1648 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nT+x/uXWRgyot2EZsK7zP1KjHsNK6z00sXrZ9kYIECojFi1C31G8YFlzn4OpO9M+KFYJL95+IFJP1GE27RQZHq4vdZ4dm8ei2BSsyBRDFHG8tA8ZxHdR7lRuHZS/EZdc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5763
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
IHdyb3RlOg0KPiBUaGUgV0NMIEdTQyBoYXMgdGhlIHNhbWUgY29tcGF0aWJpbGl0eSB2ZXJzaW9u
IGFzIHRoZSBQVEwgb25lLiBUaGUgUFRMDQo+IEdTQyB3b3JrcyBvbiBXQ0wsIGJ1dCBub3QgdGhl
IG90aGVyIHdheSBhcm91bmQsIHNvIHRoZSBuZXcgZGVmaW5lIGlzDQo+IHJlc3RyaWN0ZWQgdG8g
dGhlIFdDTCBzdWJwbGF0Zm9ybSB3aGlsZSB0aGUgb2xkIG9uZSBpcyBsZWZ0IHdvcmtpbmcgb24N
Cj4gYWxsIFBUTCBhbmQgZGVyaXZhdGl2ZXMuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWxl
IENlcmFvbG8gU3B1cmlvIDxkYW5pZWxlLmNlcmFvbG9zcHVyaW9AaW50ZWwuY29tPg0KPiBDYzog
QWxhbiBQcmV2aW4gPGFsYW4ucHJldmluLnRlcmVzLmFsZXhpc0BpbnRlbC5jb20+DQo+IENjOiBK
dWxpYSBGaWxpcGNodWsgPGp1bGlhLmZpbGlwY2h1a0BpbnRlbC5jb20+DQo+IC0tLQ0KPiAgZHJp
dmVycy9ncHUvZHJtL3hlL3hlX3VjX2Z3LmMgfCAxICsNCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19m
dy5jIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3VjX2Z3LmMNCj4gaW5kZXggMTg5MTczYjE4ODZk
Li5kNmEyMmI3MDkzNDggMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19m
dy5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19mdy5jDQo+IEBAIC0xNTEsNiAr
MTUxLDcgQEAgc3RydWN0IGZ3X2Jsb2JzX2J5X3R5cGUgew0KPiAgI2RlZmluZSBYRV9HU0NfRklS
TVdBUkVfREVGUyhmd19kZWYsIG1ham9yX3ZlcikJCVwNCj4gIAlmd19kZWYoTk9WQUxBS0VfUCwJ
QU5ZLAkJCW1ham9yX3Zlcih4ZSwJbnZsLAkxMDgsIDEsIDApKQlcDQo+ICAJZndfZGVmKE5PVkFM
QUtFX1MsCUFOWSwJCQltYWpvcl92ZXIoeGUsCW52bCwJMTA4LCAxLCAwKSkJXA0KPiArCWZ3X2Rl
ZihQQU5USEVSTEFLRSwJUEFOVEhFUkxBS0VfV0NMLAltYWpvcl92ZXIoeGUsCXdjbCwJMTA1LCAx
LCAwKSkJXA0KPiAgCWZ3X2RlZihQQU5USEVSTEFLRSwJQU5ZLAkJCW1ham9yX3Zlcih4ZSwJcHRs
LAkxMDUsIDEsIDApKQlcDQo+ICAJZndfZGVmKExVTkFSTEFLRSwJQU5ZLAkJCW1ham9yX3Zlcih4
ZSwJbG5sLAkxMDQsIDEsIDApKQlcDQo+ICAJZndfZGVmKE1FVEVPUkxBS0UsCUFOWSwJCQltYWpv
cl92ZXIoaTkxNSwJbXRsLAkxMDIsIDEsIDApKQ0KDQpSZXZpZXdlZC1ieTogQWxhbiBQcmV2aW4g
PGFsYW4ucHJldmluLnRlcmVzLmFsZXhpc0BpbnRlbC5jb20+DQo=
