Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA94606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 00:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYINADa2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13C4110F75B;
	Tue,  8 Dec 2026 00:35:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA33710F75B
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 00:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796690144; x=1828226144;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=F4lNiFbyFMRk9Th58xaWT2jMX6YEFIH8g8Wr2KNzud8=;
 b=EYINADa2+fiyXAoBLrVKBWSTR2xQ2d4k0svfG03V4eS6aN2rcFqUK4kJ
 zzVest01ysSTYhdAG9uYx/OHblQGJMH471vjslxXSI2OFQ+DYvCq5wEtK
 CkoxaMUvJC1hIbP68M+vvs/8IoC8B+bru0i9LELY+xZJuUkmwt4gtUkiZ
 Ru9yrrxQTVeazhl2i+wlETE/5nRiAmOLeAlv+71B0Hm/kyFT/5qtZp3fa
 qd60TyX72PGMsc24r7PsJPFY1ysIECWezC/dY5ZeGzWB2uuLvYyj9VEk7
 e+/RXSAJaVkFua35Cq2BzEWIcv2A7o6D0DuxqOx23nNJUOVJF+oiVLwsR w==;
X-CSE-ConnectionGUID: rhvbM2KDS8qdD/+88pBOnQ==
X-CSE-MsgGUID: vWyieaNBSdiSNErkEnn9bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5534725"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5534725"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:35:43 -0800
X-CSE-ConnectionGUID: 8Za7o3MlTtaIoQQYayDi+A==
X-CSE-MsgGUID: 0DZFDCWaQ5GVg33p1Yuttg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16571148"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:35:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:35:42 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:35:42 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.16)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:35:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L79M4MnVXmKDZoxMFJUgL5FjXf8uib7PFIWY1+2pKiLjTk7eWzWS6SVYi9tRboCrjXopa47Nw+5OtDHL9Sec1V0+AXCXOk9fgxXsE3pnXsVe1snspsML8XgU0+vttPUcoJIP5fFy8l3O1ReZ6auUuqNyrM0+GXL/NmQucn0gn4P/O6mcBBBTAAtDvA1mL89mVYDkuZ1sCHjl75I7TWVSlWz9BhvZFB0SdPrL4bdtnuTVgAchfRkJdZ5H8ownTzhSyHw/ExSrWzck6w2QyuvaMBYUUc3E4PL+sBXiZ1Abtm4ZSXl9VV7GkMwcAjcYA+g3fmYUj3uBNyVoWo2zTQP73A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4lNiFbyFMRk9Th58xaWT2jMX6YEFIH8g8Wr2KNzud8=;
 b=cLKYFZDd+6hahV5KLXO/+7n8fZvtinsJxbVDWQywvruglVZuhQyg7bTclQtdsGvhS+ySTkt5CNB0/t0LcH5fYQpHNnr/Urg6+/vrA7PLcROWYa1fK7dUVJfjTJsRde4cXkzybpTatRbpCG6yOMngTYxDSn5u38ImtZT+XBO7XFSRZwyq+fVlf2sYwrpQE9JcnrgcL0h5AFEol5NMFm9oUl0AWMAAJZpDA9G+RwGbEhC194TXutMvSvZNPmy0AMfrtNmkqrfm+8X+wciBgtu6AHTzKPBEsW3QMXXGZ3V00QrB3EijPVf028DLic5rn1WjkEeHNPGTNdQPBW2SQ0A7Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by PH0PR11MB5782.namprd11.prod.outlook.com (2603:10b6:510:147::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:35:38 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:35:38 +0000
Message-ID: <36c31383-7084-4f71-a12c-5d6bd1354af4@intel.com>
Date: Mon, 7 Dec 2026 16:35:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 10/11] drm/xe/guc: Handle GuC debug state capture
 notifications for VF
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
 <20261204144712.3520695-23-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-23-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0288.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::23) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|PH0PR11MB5782:EE_
X-MS-Office365-Filtering-Correlation-Id: f00dcf0d-ed1b-49ac-d187-08df54c32e51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|3023799007|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021130227099003|261021133027099003|261021121427099003|261021135927099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|261022115727099003|261022113327099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 9TYdxAIgEFf4KO1fb0C7jVWwTeDQeU6dmPz+0N6vdUDyLXAetRjvPQaBeqNwyLGWSevABED/QJVp1U/fatvyWSeMQDJSopiR95QLYLIyNsRK+bmoYxqHk5VqGTcumCyw/YuooQ0c5aPxmYeBpPkt9RUnTrRJNSJ3AVGzE2HYsgVRQG3zyq/ihsjGcBfPNdp9paOwizfeU3wzFjicza8n8WJfIVUvEpRTQm8X7ogg2irAVu/ZC+aeMU+35LSdoUq84XlwNVeCSbVxGsT/H+QCAGKUPlzK2RAm/GO5VTCPqbR9twgkGtMhy19u6I7NPCt/aDK7d3q6ul/uP5+GZ5/WvosTM2TfLl+0vKqFa+uwSRzWDHnDaFG99glstxbRK/1xc8Spu/CBETCiJnY2ie+IqiApK7msTgp6M1UnCWxskPIKVmH3ZVZpRCHOVg3b0sNiGWHzVzRIdc+tXpveQbmc0hdrfyPXIOtsrQ9lzfyoSPXHfXGlu3ZFO4NImYV4heKSKi6pFsWB1kS5JuAfflC/cbjTs9iTHJuc041hEqXFwdJoemjRHRWYYCRUEAdI/bbi3y6SppiBKEMCOfRMadiNKBkqH5MRonEkbAB4RFbdTvwsZJXYecUUV+TRK2W5++YPYDkPDcr6LAKaKFWt0zsUTcomdTNkcTuFcczy0cHIbnE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(3023799007)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021135927099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022115727099003)(261022113327099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2hUbWRkYXcxNEhLWE53akpuWE1BR28yNVlVclBXdi9HV2d6eWxocEdwcjQ5?=
 =?utf-8?B?ZE95U2pqUkdZVzFHRm14OS8zRW5SRm5QK29LMzIvTkNsdnNQNlY2citpT2tw?=
 =?utf-8?B?R1lKZHBVRDQyUG9VMFlHeHhoUkkwVEUydkhlaGtOOGR6bG5adWtlVGthWEZm?=
 =?utf-8?B?UDJUSUhyQ05EQ0FoaWl5b0VlK3ZIZHdyakZncTdkRGIraDZiWWRLOWV3ME13?=
 =?utf-8?B?eGdwWHBsZ1FXRzdjZ2sxR0NEWGtDT0dFRzE2TnBTM1puVHF4NEFva1dZUmRF?=
 =?utf-8?B?WENmOW0yWVFzVVNWaW1YNmM1czFOc2RjRStabmRCYm9wZGg1TStVQi9NRW4x?=
 =?utf-8?B?d1BzS1VNaWtta21NQzJXa3NiWWhpaEN2b1UzOE5OeUpzWHo1WTlsckJkblFT?=
 =?utf-8?B?UFByOFFsNlJHMzZXalBwNkFoVUJUREJqc3ZLRC84bTJ2ZzBjUGZLUnhvcmUv?=
 =?utf-8?B?MWxnQS9qSGFFck9BeG8zOFc5QjdKQTRvZXhhVDRZVkxEK2xjY3hOUXB0cUZL?=
 =?utf-8?B?SUZ1TmtWR3lCN09WeWxqenN1d2N2eFROODQreGJQVEZ5MHcweTU4RmQrdmZn?=
 =?utf-8?B?SmMxWjhyTlVZeXNkQ01kdWhhVFBuSTBTRWNvSTd2WlJsaHJUOEhsZEN6ZDFl?=
 =?utf-8?B?OTgvbWRRRzFZSnhmWXk1dGVUR1YxM0xYbWtDTGdCME9xZThNTXMxdDRrOFRr?=
 =?utf-8?B?bHZ2Rk9MYk1MLzVvVHJDQnJQa3EwcjVqRy8yS3ZqRWJFTU9yM0hXNGlEY3ZF?=
 =?utf-8?B?OWEzem1RM09abnA3UW1yK3hqQUVQTFVxbytQb3Z5OEY2WTMwZm1PWnFROXBn?=
 =?utf-8?B?dU9lMTlPZ004T0JhTHJHZFVlMnRaSTFjZDdmaUwxQk4rUFhCL3hkTjNKRWtR?=
 =?utf-8?B?YlZlSkhRanRxNWRCM0dUajJWbXJyMkk5UHZYais3UHpMQTB5OHJ1eldtWjd4?=
 =?utf-8?B?azBkc2l0NTZIcmRmR1RlU2xaSERYOHhQNWg2WllkbUw2TXZGbmZjM3h2V20w?=
 =?utf-8?B?NGhid1hpZjA0M2Q5ejB3ZEFFdytlK2NHaTZCMy9sTUkwOFFRcWlxWTVSZzZw?=
 =?utf-8?B?WW9MWDlpcWl6aGZFZ1JIa2ZzN0RMSmxwTkczQklOcnZwQTB3K3BjdTVjb1F6?=
 =?utf-8?B?WUlualhmcTJ1eUxsY0YzNHpUR3NhK084cTRhK0cxd2E0MndKaFYzVWxpMkZG?=
 =?utf-8?B?RWtEOEk0ZlBOZjJ5R0x6cS9BNGkzUnBLNDhsaXlNekRtUUdKQ0YzdE1wNDJa?=
 =?utf-8?B?c1ZuR1RDTmFtUkFhWUJDTHN0bGU2dWdMNWJDbkJNMEVaVjdyZGo3L01xaThh?=
 =?utf-8?B?ZHpuM3pvMXd3TURYWk5RbWwxUlBNTXlSRGJrWVZjMlUyUStKRUhsRW54OWFN?=
 =?utf-8?B?QzBrNkdtUGZvOG41NjBHV3NOb0dKMmNXRTZrWlRTSllhRHRGeG0xbG50bXpW?=
 =?utf-8?B?MjF2MFMydjJmbzFDK3ErVFdOVFVRTlBpMlRDWWdWRFoyR0sxYUFRQ0dnWkth?=
 =?utf-8?B?Ui9KT2w1SEZySy9kZWFyNmQxbm93bE1hRmtNK0FqVUVERDlGTlVJS0RIVzJz?=
 =?utf-8?B?VStzVVppMk1zZGU2QjVJbXM4SS8ybkZaVXZVRENRbU1XOWlydjIrbzhXK1pT?=
 =?utf-8?B?Mkx4UmdJVExlcENMeVN4eHVXK05lMWRDVVd4TENZaGxRM1drajlnL0o4c25S?=
 =?utf-8?B?aE5ycDhURHFjc0FhMkJ5WHBZL0NoNFgxYnNTaVgyeVRtMXc2Q3A2dFlobmVi?=
 =?utf-8?B?eGNyeGE0dmZQaGVBclFURTAzZUV4bU83c2ZPYlB3bk00RURtTFBCN2VSZFdK?=
 =?utf-8?B?ZG9yeXEzWU1EWW1tenRxaG81TW1YRGROSUZIdEVYN3Z3VHpieE5BdmtkZlVr?=
 =?utf-8?B?UXdzUEEyNVpNakp5RnZsM1ZEUlQ0RitUaUF2dHNUSDFQdmpOR0FhZE9IbTVm?=
 =?utf-8?B?RU5TOU16dzBIdEZQU2oyMjI4NHM5OU9RRkFOMC9xZXpxWGZYUTdnSGd1RDdl?=
 =?utf-8?B?WGVwYTV2TU9oeXdFWVl4Zld1NFhxWHJndENCb2xBNTZtUEVUdy9CZUFoK0k0?=
 =?utf-8?B?djM3aUFaL201TXdZWjV4cjQ2WXlPZG4zZTNjVVhuUURkMms0QlhxVDY4U01F?=
 =?utf-8?B?Z202M2xoZXY1cnd0RklEYVZNMUpHaGZoVWF6WGdDeFh0bHdjMXB3QjhiY3VO?=
 =?utf-8?B?amFvZXpQY3pwV0p6M3p0M2ZZbG5yUEQ4US9iSm1wZkdHTW9abnJjTzdTMGh6?=
 =?utf-8?B?N0VyVGx6dHdLQzNRTHJJTHBwMThoZDhvVndDcXlRRWxHU2V0aVo0UmtnaWVa?=
 =?utf-8?B?TVBTV0xNTDNQOEZlcEgvQmdTOEkxN25Kb096TGJpR3d0elJ1YUVRVGxNRjlR?=
 =?utf-8?Q?wlMrRhPLFPulaskQ=3D?=
X-Exchange-RoutingPolicyChecked: c8a6/0/h1myYWPAsbJWk8w/seqCOzyo1T1bdzqvUAJimZ2/sEnEgd73NZy2dbDHzgInKKJt1ffOwDM+lFDU3kDLrnJsxfMDx2+wUz8Q8AF4uR8h26sW2iNW55AX7yben4h2G1rHfHBHMYDeSYpFN0tO5JonkwcXRZDoqvstjVZ+pgxxwDtnjd38g88uJAx+smRZG7MTMfIHyQBtlmqzawVu2615UcaD0YHW3/2W4PtiS8iebvrR4gtH5nXVbZSbP2oUXh3nj0QGsW3NnuEPYuNdFidTCq3Fx9uAkFZrPkJF73w4e8uyg5fuZGZrYAfk59LjhFR7iHm9V/fkxFM4CIg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f00dcf0d-ed1b-49ac-d187-08df54c32e51
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:35:38.3470 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8WjY9ROU3UcWwoeAS4NfhOEGouoXxXUwK4fcGfW46v/7bH1XXljVsmxY89k1wuIg3LqGnFfT0zhR8vL3du9GdALgv6NZ03B73oGZg5Dx6RI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5782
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> GuC sends debug state capture notification to a VF when data is ready.
> Install a new handler to process this notification and extract the error
> state capture data.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_guc_capture.c | 20 ++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_guc_capture.h |  1 +
>   drivers/gpu/drm/xe/xe_guc_ct.c      |  4 ++++
>   3 files changed, 25 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index 49a15f86eca8..7e3b1bb23433 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -1566,6 +1566,9 @@ static void __guc_capture_process_output(struct xe_guc *guc)
>   		  log_buf_state_offset + offsetof(struct guc_log_buffer_state, read_ptr), u32,
>   		  write_offset);
>   
> +	if (IS_SRIOV_VF(guc_to_xe(guc)))
> +		return;
> +
>   	/*
>   	 * Clear the flush_to_file from local first, the local was loaded by above
>   	 * xe_map_memcpy_from, then write out the "updated local" through
> @@ -2174,3 +2177,20 @@ int xe_guc_capture_init(struct xe_guc *guc)
>   
>   	return 0;
>   }
> +
> +/**
> + * xe_guc_capture_vf_handler - Handle G2H notification for debug error state
> + * capture for VF.
> + * @guc: The GuC object
> + * @msg: The message from GuC
> + * @len: The length of the message
> + *
> + * Process debug error state capture messages from GuC for a VF.
> + *
> + * Returns: 0 on success.
> + */
> +int xe_guc_capture_vf_handler(struct xe_guc *guc, u32 *msg, u32 len)
> +{

The input here needs to be validated (like we do in 
xe_guc_error_capture_handler. Actually, why not call 
xe_guc_error_capture_handler() directly for this new G2H? AFAICT the 
message is identical apart from the opcode.

Daniele

> +	xe_guc_capture_process(guc);
> +	return 0;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
> index fcd4f1298536..3ed9d147ac63 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.h
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.h
> @@ -59,5 +59,6 @@ void xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q);
>   void xe_guc_capture_steered_list_init(struct xe_guc *guc);
>   void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
>   int xe_guc_capture_init(struct xe_guc *guc);
> +int xe_guc_capture_vf_handler(struct xe_guc *guc, u32 *msg, u32 len);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
> index 3cc1851b96ad..15706cc798d5 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -25,6 +25,7 @@
>   #include "xe_gt_sriov_pf_control.h"
>   #include "xe_gt_sriov_pf_monitor.h"
>   #include "xe_guc.h"
> +#include "xe_guc_capture.h"
>   #include "xe_guc_log.h"
>   #include "xe_guc_pagefault.h"
>   #include "xe_guc_relay.h"
> @@ -1866,6 +1867,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
>   	case XE_GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
>   		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
>   		break;
> +	case XE_GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE:
> +		ret = xe_guc_capture_vf_handler(guc, payload, adj_len);
> +		break;
>   	case XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR:
>   		ret = xe_guc_exec_queue_memory_cat_error_handler(guc, payload,
>   								 adj_len);

