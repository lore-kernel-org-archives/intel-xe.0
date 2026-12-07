Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAE0606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNHlQm5L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E21F810F708;
	Mon,  7 Dec 2026 22:46:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 998D410F708
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796683593; x=1828219593;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=u4USjfASLlWR3LgtKC4kNFgx22m6SX8cwqfg6gcdCzI=;
 b=bNHlQm5L17n/jMExR58tQFq0nUPaYRDw8RkE5kvAUA2iy0pUlCXL7HRp
 lWPL7JQbP6IP2hMmnkI1Upo86RmFIyIG6UFe/92nTlS2Mx4nmw/4DIl6l
 COuqsogg/WrXH/7cLFrNtiDeksVc7VLUSXCzdtRTENgeN90lzFlKPD6cG
 iueWR/8ycwLYWc0baK48MRUJUyMfjz5OHWS883/cygiZ64HYL+15kPHyb
 yDQ0EiF+Ayj4vU1Wr3fwxo6V/5OPiCXeDeQ56rPyg+bEbZymqG0gi5U2Z
 0/BWoF6Uy7FJ4G5Htb/81xE+gBGcMDZ4RQQuw4c00TAo4g4VQyC8UC12i g==;
X-CSE-ConnectionGUID: IC7rXpy+RFK/M1SSNMHN+g==
X-CSE-MsgGUID: 1wuIL4xFRGaASjpBZmVnpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5552526"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5552526"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:46:33 -0800
X-CSE-ConnectionGUID: XWJWEg6YR1K/psA2BIQICg==
X-CSE-MsgGUID: dUbSyZeIRJS8qPiEQw2vpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14606112"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:46:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:46:31 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:46:31 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.20) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:46:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HCJOwwM2D8yORS8SfacRx5w6DvbDoVv2mnvNOv9QD1QU/PHEDZdze+A3DGUgCdYtTve7BUuyWuYp4MalYTFUD8A/ekCQjTGNE7izg9aoxJ0yVshlXJBl3gNEKHDnxs+nOZMKwVaAV8SfE/rb5bvPiX0PG0cOFXLP65NF42h82wSOFdaJVaDN/hpBorvpgQO40JQDH6q9G0g41k1TQrxxqHrDbfzvtwwcZTJwcJ+oFvwp7gzk+mbu0XzHL7E40rTr1baGTFzlKBm6F862vqC2Bye2uF5QUtREkwpg7a4+HMwMNAj1NkfXTe/EaV4QRtgcaSidlr9duXz8uLze7Soqrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u4USjfASLlWR3LgtKC4kNFgx22m6SX8cwqfg6gcdCzI=;
 b=bMDEizNHcYhaNr7csgRUc9K6HU8zjRtZ5fzsiEskDnMTaPSvhTELhpZtSr8WMwwFYDoVhaYD8Oq8s8EfBmV+eSB7OExNQmVOF3B2flYTybc1FvM2VI7GP9WXF1Pb37/X+MZm+X5pN+koOgMjZjgi6oJ7KhTa41BmbMZ2IZqHx+tSTGdWe7l/Z/ajuXDfvp+Jf4ZS5Cm6/IXY+xkKoivPJ1A8aCZX/LrE3bi18if0wC4DblKYRUYlBXsOJKqzbj+dMNBdF22nm42NZp2VZ2UD74ZIKs0Ig48ChhOAWGHY373XM7adJ2wyR6T4cfw11gSps1sdq2QZnb9b+33LGKSu7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by IA3PR11MB8895.namprd11.prod.outlook.com
 (2603:10b6:208:579::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 22:46:28 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:46:28 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re:  CI.Patch_applied: failure for Add new debug infrastructure for
 configfs (rev11)
Thread-Topic: CI.Patch_applied: failure for Add new debug infrastructure for
 configfs (rev11)
Thread-Index: AQHdhpzL+Kf8hp702UKmhmVAKqLjQQ==
Date: Mon, 7 Dec 2026 22:46:28 +0000
Message-ID: <05623488baf971fee929afc88e4d24e9f40e024c.camel@intel.com>
References: <20261207223603.74942-9-stuart.summers@intel.com>
 <179668337911.232.18147181813779310387@cb49ba711c45>
In-Reply-To: <179668337911.232.18147181813779310387@cb49ba711c45>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|IA3PR11MB8895:EE_
x-ms-office365-filtering-correlation-id: 71fe2022-ac58-4a09-c6f6-08df54b3ee74
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261026135527099003|38070700021|10067099003|56012099006|261022075727099003|261021121427099003|261021133027099003|261021135927099003|261026130827099003|261022115727099003|261021123027099003|261026140227099003|261022105027099003|261021130227099003|261102123227099003|261026121527099003|261022113327099003|261028144727099003|261009221227099003|4143699003|11063799006|261009223027099003|3023799007;
x-microsoft-antispam-message-info: fXpPlySlVLjtV+D89JfLX//ZWy2l7h4NcgUqXIi+LxM6/QriH4p/QoTR/RAu2w+srb14R4jEa+fz1Woq0lE2iRs9MUvBrYrB5g5N0aSGlzRAtmpCkpn3A+64QOqxfAxPf+45u6BA3N4DpO3AW+W0nE4OOHebS82nYHw7uHiPr1/+NvFh0T8fA0FWAPBhPlwCYqsDQ/hEoehNXKd07NQ+EPlL/2TgHiutDwf0d5Bo1PCK8SmyGYBUo0MJxKhfPvtNDWW0dUAdLyKz0ZG5C02Iqkn23UMeRx8g2BZmJxf5huz2M3supgLueu3HfVEc91wMjpehFwlOCA8OLa4tGK2pbcpXDnwYaB8BE12LhWEgohlM/Ol0CmMv22kd5AUdoRx4DiwKOP95pTDQ3HMuVYGaNC+zJq9t7+5JbcMHzdl77+jQUHeqmCmQT5KW/mBoqxUtt2qHOhHeGwZrBNsLdPq2YX9tjA+Ux2tl6Cy57dwd8orBx6VC7fZ+onVEdn7yKaSUCb9gkqvMoFSL7oTLGM9ffFyFYR3DItsSVWq13YIMOL/wzgbo0wVtmmztUpswJeFzFNoVQSAefggqjNrH2JcSemDgPQ9o7pynIxAwxMt+S9TnCIZSApBjgsuvpao9y8kFlKPPHHyWEDgjWRBmoaMUTDWQMnhtCet4hDHYeG6qy34=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261026135527099003)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021133027099003)(261021135927099003)(261026130827099003)(261022115727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021130227099003)(261102123227099003)(261026121527099003)(261022113327099003)(261028144727099003)(261009221227099003)(4143699003)(11063799006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b2hjcU0rVmJtbGJYbmtwQkpNKzkrSGl5UUVMNElJeTBjbXJUYTBTZGFrUWtE?=
 =?utf-8?B?M05XQi9uZllVN25ad3FIS3kyL0pkZHI1RmxXQXJtVkhFV25mcnR5WWpEeGd6?=
 =?utf-8?B?NHFxSFpkeUh5bjY1TDJuUTZ3U3p1djJHWElMeHZvOGFGTCs5Sms5Nld3SnVF?=
 =?utf-8?B?dHJKMUFld2RVR09vOEk2K0V3SlFlWkdGTXk3MG80Q1JKUnlrUFc3ckZhSTZI?=
 =?utf-8?B?SEFmNWQ2NlJJdERrUDlpZHk1aHFSYTFUZkF3SFc3YWdSRm03WHJLZzJ6ODBW?=
 =?utf-8?B?WUxDeWdxcG9KSUhPMW5jZXRUSXphZllIWGZiWnQzeStkM0xuejdPMkc3dUMz?=
 =?utf-8?B?L1o0bFp0b08zTUhGNXlPdGRRYStpc3VXcVVWWXQrQWdDdWRIbndOemNSRVRv?=
 =?utf-8?B?QlFLTTNXeW8zemdmTW9vWjVSbEh5WHc2cE5oOXVZYjdpYkFyREMvUElVNGxi?=
 =?utf-8?B?bXlGcHRwYituVFJHcUNkSkp3NmZkSUVWMENDbURFRDR5ZlhxUENnM1VtOVZW?=
 =?utf-8?B?Sm4wZHJQR2FjYk9UM1NJblQ2eEdJaURVVEsrVDZvOHFERDE2ekFWRkx1OVJH?=
 =?utf-8?B?QXYvV0loL3hsbnJYRmtZLzRBc0xIQ2lKa0NuOUw4QmZOMmxqZ3ZTRHREd2dy?=
 =?utf-8?B?QW12aDdQSnJSbE1zSUVNY2xBNFBJcXNnek9tV2cyYllrYThKcW1zQ2NtZStU?=
 =?utf-8?B?VXltK3FxbHdVNUxYT1kvUTV1cHcyZEZxSXJGdmV6eE5jWldUR0ZTYVFVa08v?=
 =?utf-8?B?ZHdHcGpCcXpmSlp6bFZWMVRJUUVwN1Jxc3doNjllN29HY0EvK0dhZGdRNUpr?=
 =?utf-8?B?aGY3SXZaQWpJT3FkaTJDbWNVaUlaQ3JkTWNjaGZwaWIvWklIbStLYXVOK1Zh?=
 =?utf-8?B?TUxFeFJtVDNJVm1IVERJcVJPcGtwa0lhYW5CRStKblJreU1zcDFNSUdBYTFu?=
 =?utf-8?B?TkNDZXUwWkZQc3BFS2pQREkxSE5DalJIUGNORGtTSkNiOVVSQWF5VllGQ05w?=
 =?utf-8?B?YXJ6TkdQZ1BTL0Rjcy9HaVF3VU9jN1dzbG5YdmV2cVhCWEY4emMxNG9iVDFR?=
 =?utf-8?B?UGp5OG5la1U2M1JES0cvTklreitabGNoSEdjS3R4bnNTTFhGeFJoaXBXRUp5?=
 =?utf-8?B?Y1FvOE94M0MvaS9Lekc0cjg2M09NUytXSXlqdElTWHo1bXI2NlYvTUx3MFQy?=
 =?utf-8?B?M1JMUDJWZTVDYmFkTWlkWWdOSjdYWkw5bmpQNVhkSllCd3piZmVaNUdLTURh?=
 =?utf-8?B?RjIrVDhkKy9sT0VQUFVvOUpUdll5TUtJZnBTSVFDenJSd1NuYnhFdlRMazAv?=
 =?utf-8?B?MmFmeHJrTGpMSlB1V0JPQ2w1dENYVkJpdEszbE5qKzhGS1RNclhuNSs3aFdT?=
 =?utf-8?B?NVlKdTA4REdQdkNEMmUxZE1weHZ2RUhsZ2x3eENVQml5MGcvSmpYSTBxYXNu?=
 =?utf-8?B?OXgwNCtJN2hxWlQzY2ozSTFhNVlseUNERTJVMFhkb3BtSVBxeUg4K2sweDZ2?=
 =?utf-8?B?MVV1QVlZenN0TTlkNEpDd0F4VjRqbmwvdWVEamJwT2Q0VHRSNXM1YVEvVWlz?=
 =?utf-8?B?STJENDRvQzNrYVJsZEIrb2EzeXcyZC9LUWhmOUNWT0pGQm9TVHoxaEdOZnJ4?=
 =?utf-8?B?M1ZZNmMwa2dDWTJEUVlrOWU0dStrT1ZXalFFZXVWQWVIazYvZ3JXYjJ0WlQy?=
 =?utf-8?B?WlN0ZGRac0JLNUpZUDRjaWtNV1FLZnBlTTNXMEJ1M1l5M3VJOE8zMGtYQWl5?=
 =?utf-8?B?cFVaSzVoY0l6OUswMnkrR1RtVjBncHI1L3NYMFNzL0s2ZEFVVEVzRlY2d0Fi?=
 =?utf-8?B?VHNpT1BCN25Xa3lJcmVSOXRLRjNtRkMrMlZ5YjgrTWg5ODJoRlN3aDJRbzFi?=
 =?utf-8?B?MDFud3lEMTNnQ056bzEwS1dvMUR5R0ZoNTEvejBqaDFIWi9nK3JxcHBvU200?=
 =?utf-8?B?bDhvQmN2YkVxaWRVb2NpVWNxMDYwZ0NiT2ZZemRHR2RPdmJaMEdjaEJZL0RC?=
 =?utf-8?B?d0x2dnM3WWRERFBSRTFtTkF6b25TV0pyZjhQekg5REdoOWVsb0ZKOWcwZWh0?=
 =?utf-8?B?dFBzeDRyU0tYMWxRdEZhaG9HZUlmd2t0MUNSbUtTSlBFZmRtTDJaU1J1S2Iz?=
 =?utf-8?B?ZHJtL2FHclE2N3hBVm9Iajk5RXVMd3p1MlNNMnppYnZObWgxTVEvS2EvcmJv?=
 =?utf-8?B?enV1VzVGWVRiVnlyMTdNYmVQTzZOR2Era0x6eXhkNHVjYkVveGQ0SHBNZUto?=
 =?utf-8?B?SHpXcTBIQWNtRDJkNDhCUmdYa05JTWZKRU1HR0g4T1IrS01sNk5IdXdoWDFU?=
 =?utf-8?B?L2pITTJEYWN2MVBFOVJkUkhvWE9yL2NrZG82Z0drNlkwUGl6T0pNN3U1MElp?=
 =?utf-8?Q?asonMoYpotRmPkzY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9FC8D67FBFDE68419AAC7B66DA1ED1D5@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fX0Fb314t04kA3LtxGL++y5YryzwFfDBrMjx0Xa5RStptE0cwkn2+Jx5KmpOU6Lim5KXmkhmGp5LJjYCXkxG+mQ40lYmjm/fJIve34tj/G0MGp6cr5eNdm2GgY7fvYZYSYTDl4Ozt/Ygl9kwSRv3fUhAaSmqeWw1gGI+xPF/8YMfEnwSctPy+XbZRzGHauHtZ7JHz1INA+0ispHMjNPRXUV0zZasmF9uOTw/HhAWcMP5f0JBRv+qCrctR+3+4h78cJhpaQ8ipZHUd/n/Fr+poOIXRy0CgLgZtAGhLihbzgYg+56oef4ClVLA+Rw43AoNUAmBGlMfP/La6CFxtnC8sw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71fe2022-ac58-4a09-c6f6-08df54b3ee74
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 22:46:28.6343 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JW7M4azQqw6WEu+IOYMjBZm8PBpdrOb+MH59mlc7+SclVAtDtTsV2KV6Sdq2IpO7Mx9ukjqEubo9Xb7HhXn4ZYsmvBHLoTP3syrpKABEVAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8895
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyB3YXMgbXkgZmF1bHQsIEkgbmVlZCB0byByZWJhc2UgYW5kIHB1bGwgaW4gYW4gYWRkaXRp
b25hbCBjb25maWdmcw0Kb3B0aW9uIHRoYXQgZ290IG1lcmdlZCByZWNlbnRseS4gSSdsbCByZXN1
Ym1pdC4NCg0KLVN0dWFydA0KDQpPbiBNb24sIDIwMjYtMTItMDcgYXQgMjI6NDIgKzAwMDAsIFBh
dGNod29yayB3cm90ZToNCj4gPT0gU2VyaWVzIERldGFpbHMgPT0NCj4gDQo+IFNlcmllczogQWRk
IG5ldyBkZWJ1ZyBpbmZyYXN0cnVjdHVyZSBmb3IgY29uZmlnZnMgKHJldjExKQ0KPiBVUkzCoMKg
IDogaHR0cHM6Ly9wYXRjaHdvcmsuZnJlZWRlc2t0b3Aub3JnL3Nlcmllcy8xNjU4NzkvDQo+IFN0
YXRlIDogZmFpbHVyZQ0KPiANCj4gPT0gU3VtbWFyeSA9PQ0KPiANCj4gPT09IEFwcGx5aW5nIGtl
cm5lbCBwYXRjaGVzIG9uIGJyYW5jaCAnZHJtLXRpcCcgd2l0aCBiYXNlOiA9PT0NCj4gQmFzZSBj
b21taXQ6IGJkNjlmODY1MGJlNCBkcm0tdGlwOiAyMDI2eS0xMm0tMDdkLTIyaC0xMW0tNDNzIFVU
Qw0KPiBpbnRlZ3JhdGlvbiBtYW5pZmVzdA0KPiA9PT0gZ2l0IGFtIG91dHB1dCBmb2xsb3dzID09
PQ0KPiBlcnJvcjogcGF0Y2ggZmFpbGVkOiBkcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnMu
Yzo1MA0KPiBlcnJvcjogZHJpdmVycy9ncHUvZHJtL3hlL3hlX2NvbmZpZ2ZzLmM6IHBhdGNoIGRv
ZXMgbm90IGFwcGx5DQo+IGVycm9yOiBwYXRjaCBmYWlsZWQ6IGRyaXZlcnMvZ3B1L2RybS94ZS94
ZV9jb25maWdmcy5oOjI3DQo+IGVycm9yOiBkcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnMu
aDogcGF0Y2ggZG9lcyBub3QgYXBwbHkNCj4gZXJyb3I6IHBhdGNoIGZhaWxlZDogZHJpdmVycy9n
cHUvZHJtL3hlL3hlX2NvbmZpZ2ZzX3R5cGVzLmg6MzINCj4gZXJyb3I6IGRyaXZlcnMvZ3B1L2Ry
bS94ZS94ZV9jb25maWdmc190eXBlcy5oOiBwYXRjaCBkb2VzIG5vdCBhcHBseQ0KPiBoaW50OiBV
c2UgJ2dpdCBhbSAtLXNob3ctY3VycmVudC1wYXRjaD1kaWZmJyB0byBzZWUgdGhlIGZhaWxlZCBw
YXRjaA0KPiBBcHBseWluZzogZHJtL3hlOiBEcm9wIHJlZHVuZGFudCBDT05GSUdfQ09ORklHRlNf
RlMgY2hlY2sgZnJvbQ0KPiB4ZV9jb25maWdmc19kZWJ1Zy5oDQo+IEFwcGx5aW5nOiBkcm0veGU6
IE1vdmUgZGVidWcgY29uZmlnZnMgZW50cmllcyB0byB4ZV9jb25maWdmc19kZWJ1Zy5jDQo+IFBh
dGNoIGZhaWxlZCBhdCAwMDAyIGRybS94ZTogTW92ZSBkZWJ1ZyBjb25maWdmcyBlbnRyaWVzIHRv
DQo+IHhlX2NvbmZpZ2ZzX2RlYnVnLmMNCj4gV2hlbiB5b3UgaGF2ZSByZXNvbHZlZCB0aGlzIHBy
b2JsZW0sIHJ1biAiZ2l0IGFtIC0tY29udGludWUiLg0KPiBJZiB5b3UgcHJlZmVyIHRvIHNraXAg
dGhpcyBwYXRjaCwgcnVuICJnaXQgYW0gLS1za2lwIiBpbnN0ZWFkLg0KPiBUbyByZXN0b3JlIHRo
ZSBvcmlnaW5hbCBicmFuY2ggYW5kIHN0b3AgcGF0Y2hpbmcsIHJ1biAiZ2l0IGFtIC0tDQo+IGFi
b3J0Ii4NCj4gDQo+IA0KDQo=
