Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDE3606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZWHLoSOR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E678B10E118;
	Tue,  8 Dec 2026 13:37:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C363B10E059;
 Tue,  8 Dec 2026 13:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796737074; x=1828273074;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=1aOJ0AwHmpUGx+XftPpfMpZKDwEfmS55F+A33UbuE6s=;
 b=ZWHLoSOR7R/oNmys+x3TF1+kPLHCKNsHpMNg9P8FUE9NmcuqNWBosfnv
 NnAsHMxb+5A3toBqn6UYZFBqaFtEtm8UjcwnjS5429pWCR4UXTjbUXuY6
 PDmP+JWUHWqUCIiZc8uXMT1GVoGc/qbAus4LljVtHyfF7m3V0ipwyRvQl
 T/ww5VsYzRBfGB59EFvzuJcY6we61XQA1m0m5jnVJE7sd6g5lBsstVn8H
 7lS7+T8WDPkD15uXWl1cKQ8dNIEL/doeyY6MgQetO9G+45SnYcIwLb+MA
 cQk0B6TWs/im6BD6Ic42TvIKTrwd3AZhx68cEe5nQlBIQRe7LXj2uQN0p Q==;
X-CSE-ConnectionGUID: pSbCQrpXR32vj2apc6aimA==
X-CSE-MsgGUID: 9ypMQiRJQyCMsqNb2vYn1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5546099"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5546099"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:37:53 -0800
X-CSE-ConnectionGUID: Oq9gwSkaQ+C46G8U439X4g==
X-CSE-MsgGUID: tzyY7KpAQfykZ/sVebmhag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14760354"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:37:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:37:52 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:37:52 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.38) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:37:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yD1ykDZM5Ic952yImK73On8JaewqM1YmMaMSGgJ69OMdou5zowuQVIKXaKxqFH8OGTUmfSA+lDiId7sy0+yFRXLTkYKD7mMlr7I44cL8pb0L0piqLnz/pjWzGVTOQ9NwcQ+pb7zf1bs7faPWWpo2XsUfqLlP0AjF/3hePVUyFT2Fayhbp8curRLfr4W0mSW8YGdnZh8OpzWZwNVSWtk4H63V4vor8c3sg9P+yCSTu6+hq13oMzsyQlVcYJxHoWFWD7LV1d9BNMTLSzEhJGvBPibis14KleejIFobMyEcna5xdgXQclDZ3PsG96HKPpfJbjEjVDHQGDZ4luWl3U3NdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1aOJ0AwHmpUGx+XftPpfMpZKDwEfmS55F+A33UbuE6s=;
 b=lrFpCB4lCYMGE7ku3j8Gp9KMsEyNOSPFab4PEGb1M9R+JHYabBLusSKKIp9XEEnBGXi/3RxM40da7NJHRumT/bR/Rg9JWkkhyCrvginA4LDGTxfjQnlFDkkxiMMhGmXCEw4iiw2NfEZE1qm4VE4343j8RMZ+p6Bg3Fzt8AIB9GPZmxUfUZVAoYZKpSev655Gd43y+OHOC004gRgXIZJQpwwAu0cMPTCpoFEb8Sg0cJlRIEEA2s2IHQuiHRyBJ3B7V3PD7vwkOinHqZLUWSg5ZDuOVal+UrLV7qh6LRXeUJ90S+Jxxor++CUm3EFX1GUxlhvR3x8dwbABmxByyNAviA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DSVPR11MB297563.namprd11.prod.outlook.com (2603:10b6:8:3ea::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:37:49 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:37:49 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Hogander, Jouni" <jouni.hogander@intel.com>
Subject: RE: [PATCH] drm/i915/psr: Allow PSR1 with joiner on display ver 35+
Thread-Topic: [PATCH] drm/i915/psr: Allow PSR1 with joiner on display ver 35+
Thread-Index: AQHdgzKnQTFqyVRYf0mM9dz+Q3cnkLdTLCLw
Date: Tue, 8 Dec 2026 13:37:49 +0000
Message-ID: <MW4PR11MB657036E86D1FA5B9CDE4A4A9EF562@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261203142101.2040686-1-jouni.hogander@intel.com>
In-Reply-To: <20261203142101.2040686-1-jouni.hogander@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DSVPR11MB297563:EE_
x-ms-office365-filtering-correlation-id: fceb2e34-da7b-41d8-bbca-08df55307350
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: qAudY27PJxBWkJDzpSARUNKWzvnYQilvxG9wUXy/12mrj1cr+i9FEVtMiw0xoTMgvptOH48W7JkronAy81rvLSSz7lp5nSqbrPFL+WK9F5j8by9gD6StgmO4Rt3gxq/yWzc16HvkMh8cBZDsD4iHRFq3+MQJXnLFgcCkDMLgVhVAs3iSWdaG+Myz22aBg6yHa4rwe73VbitDkx+bxr3H/pPX4EvMwNeegNfmmNLE08NLqSHDsPjJl3LgMhgZL58UBSPuxea8TpjM4sp4bk6X9YQl9yWNyVLN/VCzo80vAyXBm+bDgaKRS9u9OGzjRLoKXE4IaxfhgvnpJ3/167cbG3/5GoyU7cmI1zlt6NyRuAxsURvzS7OgFZuO3gGj13MefOo8sEQvibkXYXL3EIwAE9DpTFqtburL/in1ndkNyneF9glo1SsN5OKnaRqPp3yNQh1cjxg7I5yK1bDuoinoaQddH6mNt3D3IhHXB9U4L1oyTX62zV1oOmOMDTZp+lVfrxUUn8KMActBHPYQODUR3cGbVUNsshxsHA2Jp3MoglG3HpAGsu9F9UL/CRxcemVrhZN7o1O4NMdicAQZYWtxH9i3GGVT8eoya+kFYmY1m+eXdApUSeJhaRo2cqn1P867hK4d+92ChzwIKyvkDcFJoGQdD++Nyj+SUoHKAw3mlcWKINfjnVjXgGpiJgvIco/mxq0V8n5kuUhwWtqzwzjhe3BfW0jT9WwRBfQXXSso8eo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OEZEQ0k1MGRhQ08xQzk4MllLU2VNdzd4aDM1cW5vREcvVTdiYmFCZndNK2RZ?=
 =?utf-8?B?TE90MlNXVFgzcjlkelV5M1ZhUFE0V0htbnQyNTk5Y09lWEgvQ0lDbFBDZStw?=
 =?utf-8?B?ZFVnN0Rkb2tyREFaSnFNYzJ5SzVsV3E0RzNGMklBUUFEdENWWW51eHVza3N0?=
 =?utf-8?B?Y3RMcmxHQ01PZ2txSjZjNkc4bnhicnJsY1pXN3ZpLzFCbmJyVFhYc3dJdjJM?=
 =?utf-8?B?WUJHZTVqYy9CbmxJVTBQaUlWc1V0N21Kd09xODV3TlN5VjBXTjliZzF0azE4?=
 =?utf-8?B?NHZUdlNzZllwUjRLV2lyYVFPNWJlbGFPRXRCNVlvM1BLcmdjRkhZTnNnZ1lL?=
 =?utf-8?B?T1BBQ1RPWGFPU0JiNTNrQS85NUFhdUh6akZUWmNCN0d3MWNwaEtsK3ZWQkZm?=
 =?utf-8?B?QVBacktzTnNqdktBWTA2STlObHlwUmkvZHdKcnlMdGFEV0pISkZWRVJqM01w?=
 =?utf-8?B?RngzbDFtYWRUT3o2bnhFVkNvN3NFWXhTcmorUEEyVTZJbFFyZUthNFdxOUJK?=
 =?utf-8?B?SFU1OEh1bGJFUFNsWmxlVEVSV2FWc1hjTU9zblRMZktBYTVNMHQ4a01HVjFi?=
 =?utf-8?B?OWpSLzlkT28ycWlpdHcwWWljai9RWDNhMldsWmhyWDJEOUVabnlXLzBRMFJk?=
 =?utf-8?B?TUcvZUtCSnl2bXEvMGt5b0FRdEhPYmZlWlIyQm1jeVg4WndxWlRTcXRxbW9t?=
 =?utf-8?B?bG1OeHVkbmNvS0dBMkV0b21oMmJncFlCTDNGallzWEJVb05nTmdYc2thcGsz?=
 =?utf-8?B?Q1FjbUpBN3BNc25qSWs5cTF4QldqN3NnQ3Z5TVNSeEJSeDkrTElMZjhmUUQy?=
 =?utf-8?B?V2ZZeFlhUXZwSWM1czlzcTEvQmhNRzVNaFVTbTE0T2V4TDgvOTVQUXlFZG95?=
 =?utf-8?B?SHdUZUVJNGZkaXRHYWFkWXhiRTVRZ285Qm1xZm92K2JSeno2Vm4rOVFIZW1F?=
 =?utf-8?B?U3dzR1I0Y3lIMWhSUHdGYVFJa2VuRGYzK01pdkJNK0k3TkJOVjQrNWUwRElB?=
 =?utf-8?B?QnFWZVpBN0xSUTh2QVpmSEE3OVdySFFBS1RqcVNiT0xYNzlBeUV1UlpGZzhx?=
 =?utf-8?B?UkNRZ2UyQUd1aGUxd3Y0SDVBYjNLOVZoU0ZYSHpERTArYjVuZFVqWXN4YUtr?=
 =?utf-8?B?KzJvWmtsN0JlV3JiMi96RWJFSGxzMTlwald0L2dZb3Zhd0FMQU56TjVBblhB?=
 =?utf-8?B?RS9kblFYOVBhZ3cveGxBZWxaYVJmaG1OaFEvNkNoSUUzVStaNHozanR2R3dm?=
 =?utf-8?B?aTZtWjdvYWVLNHFsSTBuT0g2ZUpFNHA4Y1ZKL2NBUmV6cUkxZHQ5N29xNEpO?=
 =?utf-8?B?TklQYTFpU1dYSlpiV2c0aDRGYmJIVUpFUlJYOHltcGxQZTlYQmRWaENlNXdj?=
 =?utf-8?B?TE5JQWFWSXBheDRuanpaVmNGQUFIbEg1Rm9ycTg5MDhSU0RxSDVsbkp6aEJU?=
 =?utf-8?B?ZC8yeUNxRitxZGcwVGtUV2MxM0pZdmhVTkFaMUVYc1cwb3BGNmhtbWJqTW0v?=
 =?utf-8?B?RHdDOWpwL0tBTUFISFdXQmJxczh4bGx0MnlLZXU2Y3FHc3lhRzNlVjNkc1cy?=
 =?utf-8?B?OEx0Q2hmT0xPUEdTeHRWYUdEbVNFWnZZYlZMTHc3ZU9icE9xekVCM3prSi9j?=
 =?utf-8?B?cmZET2VoYnRFWW5wN2FSN3VHSmU3dkcxTDFvMG9uV3dTd0VPMnVXd29LVGZX?=
 =?utf-8?B?YnI0U2NLQXBldjd4bHcxaVFWVU9ocTM5OUF0TzlVc1Rja1RmQkNHMkhDVlVJ?=
 =?utf-8?B?a0xYYmhDa0M4c0lxaVl0OTF6VWFUd0NId1F4a3BSVThkUEdRMTZKZzh3Mi8z?=
 =?utf-8?B?MVBta3dyc20wUVUwY2FJZzlqNE51MGFXcVA5SlJWVnFTWk91b3lxMllNOHZk?=
 =?utf-8?B?VnRMbHhlcUNTT3FrOXk4SkZrUk1KMjNMeU0yeXZBMzZXOGJuTWxzTXFRd3Va?=
 =?utf-8?B?bjY2eG02TmZuclVWRUVOMXJmWEcvS0g0VVhFMkIwOW1naWNGUnlzZWhwUGtm?=
 =?utf-8?B?NXBNRmo2QTI2dlp1dFRNck9rakhIdnVQQ3RhNjhONWlpR0xqdk9xNUNYRWZy?=
 =?utf-8?B?a1A2Q25GaTBuTFJkOUlNNlNGZTVDQ0hxM25ocHZnd0RCeVdiZVJvczdBcHVV?=
 =?utf-8?B?bnpuR1BKV0RDUkNMeVBIa1NFTVNMTWRIdzZUK1lGRG1nK2ZtYzQzMDZuM2t4?=
 =?utf-8?B?MVNEZTJ0Ym9hWkp1UWVNN2dkRUNkak5KazdQVFJMeDlILzAvVU5NODk5RW1y?=
 =?utf-8?B?UWE0QnAzY3YvZ2pBZ0x6VHFnUHUvSEtzVHVabVExVElyaXAyOHpEaFY4SzBW?=
 =?utf-8?B?Uk5PYm9wemZIZytmMVNwNXMxQkZlR0g2YzFZaDdZOEVZampHTHRBUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gs3Km3eU+cgMSsC6vOWBbI3iSdgnwMLzgjHHurDyNsSA3SS3ap4ZH8B0AhysWoeXygc15FEP+uUuh8VoMhxuZmpPb/JupuKIogFw/9VqAGxM4f/l5h7nMaHP0hsdGbrh6nI4iLc1RqbuoO62txPhzpl1TtYkyeaMX7WoFxT2sIhu9ncnBU0jPzlcWBLyP4Mp4vKGVrLIjgD8y0TyVPi/or/mHOAhUyDaOx68SEFErJm8+UK8reXmkTXSgnQQOLb7i2WtLoa3GNAJHqN29ry8h91tBrl8A2dx84e2gJGIsczkMFoX0xjuNPyJ3f+z9/WMLF9c58aZk2MUqIt8CWOsBw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fceb2e34-da7b-41d8-bbca-08df55307350
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 13:37:49.0912 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XzOEz92t1ihmgVEqlbrVmkwHe3LiDpD3I9NNaltLeL5ApCW/BkrtfllXh9I4nHwYlXqygeaaUZMv6oFrCAfpeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB297563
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC1nZnggPGludGVsLWdm
eC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIEpvdW5pIEjDtmdh
bmRlcg0KPiBTZW50OiBUaHVyc2RheSwgMyBEZWNlbWJlciAyMDI2IDE2LjIxDQo+IFRvOiBpbnRl
bC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5v
cmcNCj4gQ2M6IEhvZ2FuZGVyLCBKb3VuaSA8am91bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiBT
dWJqZWN0OiBbUEFUQ0hdIGRybS9pOTE1L3BzcjogQWxsb3cgUFNSMSB3aXRoIGpvaW5lciBvbiBk
aXNwbGF5IHZlciAzNSsNCj4gDQo+IEFsbG93IFBTUjEgd2l0aCBqb2luZWQgcGlwZXMgb24gZGlz
cGxheSB2ZXJzaW9uIDM1KywgaW5jbHVkaW5nDQo+IGZhbGxiYWNrIGZyb20gc2VsZWN0aXZlIHVw
ZGF0ZS4NCj4gDQo+IEJzcGVjOiA2ODkzNA0KDQpSZXZpZXdlZC1ieTogTWlrYSBLYWhvbGEgPG1p
a2Eua2Fob2xhQGludGVsLmNvbT4NCg0KPiBTaWduZWQtb2ZmLWJ5OiBKb3VuaSBIw7ZnYW5kZXIg
PGpvdW5pLmhvZ2FuZGVyQGludGVsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX3Bzci5jIHwgOSArKysrKy0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gaW5kZXggZDNjN2QxOGZlZmY0Ni4uNmM2OGQ2M2EyYzU1
MCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3Iu
Yw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IEBA
IC0xOTA5LDggKzE5MDksOSBAQCB2b2lkIGludGVsX3Bzcl9jb21wdXRlX2NvbmZpZyhzdHJ1Y3Qg
aW50ZWxfZHAgKmludGVsX2RwLA0KPiANCj4gIAljcnRjX3N0YXRlLT5oYXNfc2VsX3VwZGF0ZSA9
IGludGVsX3NlbF91cGRhdGVfY29uZmlnX3ZhbGlkKGNydGNfc3RhdGUsIGNvbm5fc3RhdGUpOw0K
PiANCj4gLQkvKiBQbGFpbiBQU1IxIGlzIG5vdCBzdXBwb3J0ZWQgd2l0aCBqb2luZXIuICovDQo+
IC0JaWYgKGNydGNfc3RhdGUtPmpvaW5lcl9waXBlcyAmJiAhY3J0Y19zdGF0ZS0+aGFzX3BhbmVs
X3JlcGxheSAmJg0KPiArCS8qIFBsYWluIFBTUjEgaXMgbm90IHN1cHBvcnRlZCB3aXRoIGpvaW5l
ciBiZWZvcmUgZGlzcGxheSB2ZXJzaW9uIDM1LiAqLw0KPiArCWlmIChESVNQTEFZX1ZFUihkaXNw
bGF5KSA8IDM1ICYmIGNydGNfc3RhdGUtPmpvaW5lcl9waXBlcyAmJg0KPiArCSAgICAhY3J0Y19z
dGF0ZS0+aGFzX3BhbmVsX3JlcGxheSAmJg0KPiAgCSAgICAhY3J0Y19zdGF0ZS0+aGFzX3NlbF91
cGRhdGUpIHsNCj4gIAkJZHJtX2RiZ19rbXMoZGlzcGxheS0+ZHJtLA0KPiAgCQkJICAgICJQU1Ig
ZGlzYWJsZWQsIFBTUjEgbm90IHN1cHBvcnRlZCB3aXRoIGpvaW5lclxuIik7DQo+IEBAIC00NzYy
LDggKzQ3NjMsOCBAQCB2b2lkIGludGVsX3Bzcl9jb21wdXRlX2NvbmZpZ19sYXRlKHN0cnVjdCBp
bnRlbF9kcCAqaW50ZWxfZHAsDQo+ICAJCWNydGNfc3RhdGUtPmVuYWJsZV9wc3IyX3N1X3JlZ2lv
bl9ldCA9IGZhbHNlOw0KPiAgCQljcnRjX3N0YXRlLT5lbmFibGVfcHNyMl9zZWxfZmV0Y2ggPSBm
YWxzZTsNCj4gDQo+IC0JCS8qIFBsYWluIFBTUjEgaXMgbm90IHN1cHBvcnRlZCB3aXRoIGpvaW5l
ci4gKi8NCj4gLQkJaWYgKGNydGNfc3RhdGUtPmpvaW5lcl9waXBlcykNCj4gKwkJLyogUGxhaW4g
UFNSMSBpcyBub3Qgc3VwcG9ydGVkIHdpdGggam9pbmVyIGJlZm9yZSBkaXNwbGF5IHZlcnNpb24g
MzUuICovDQo+ICsJCWlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA8IDM1ICYmIGNydGNfc3RhdGUt
PmpvaW5lcl9waXBlcykNCj4gIAkJCWNydGNfc3RhdGUtPmhhc19wc3IgPSBmYWxzZTsNCj4gIAl9
DQo+IA0KPiAtLQ0KPiAyLjUzLjANCg0K
