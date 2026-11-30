Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E3E606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 23:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FpDA5gOh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98C3E10E34D;
	Mon, 30 Nov 2026 23:10:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDD5410E34D
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 23:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796080198; x=1827616198;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=KE/Vc3K56B7s865+yXNBC6ejkswrPLh7779kbdgBzYA=;
 b=FpDA5gOh7ATZhOGP80X9AJBpEfGTUJWWjayg/Dg1BSjsIfwDMaOkIQ/2
 BEktSQOEywjr7mMRSfmgKGcMneBMZqihq7Up0i0jjQpsLddTmLchdUnBP
 BLpM6uXHH3ETFJD+NjHoMCGOd+unEa00idA5Z0YkZdW4WyWD7AeQ/6odH
 lfvcAI52hTiYImF74+BE5G9GqLmfYnp3rSzxeGC/rMnsX+bfr/B9rxfD6
 I+7f+FljrcmmoFTvKjvMs3BKL91eosm2LGuqoMca7yR3lWHBILDI9P6XJ
 NEH33lx53Nw1+bukjMZAAbjYB97yeAccgYvizcLLFTxZC4ArRDB1D70u2 Q==;
X-CSE-ConnectionGUID: XxceT4CYRZ+E20XJ6ea0Aw==
X-CSE-MsgGUID: 4qaxaRbZQ8a+JekAsGViiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4840785"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4840785"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:09:57 -0800
X-CSE-ConnectionGUID: XMzq9Ku8ShGJXNvt/yZDSQ==
X-CSE-MsgGUID: x1KPnU3ERZCGFlhWZlzwEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12914382"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:09:57 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:09:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:09:55 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.45) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:09:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wgDVrR04DV/yXzjt+yd5c4S9irIPDWCj08rzJi56uwYds6+vbPO9gWV/nk+pEb3eHxsbV130pr3Ou1xQjViE2D2hVivpji3mFV8WLWNzrAKZluu/+EpMd3yAbWvvoSH+RAaPV1wL9z48DaZfNEsTfi3kHIRtUNJ/bNPV7C5f4AJxwgdovSTnF1iF/Vwu2iPFQEfCagb59ZbMpu9/3lVA/t1fBOo8pEjY/0Q16grGiPoDeVHVuy1JkFodQInfS5wZ69kD3mHfMDekm6HVmtu2tB/jW5DNAbIltEF/LFjCFoqYguRJcPDxRf4rzA5CmWGibFQC6VjulfxSceHhjYIoVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KE/Vc3K56B7s865+yXNBC6ejkswrPLh7779kbdgBzYA=;
 b=zGNnTDgRwyh4Qb0VPiAg4r9PbZl5D+jDVWbUevEA6i+tIS3WInDyb0BPkLM/s0JxgwzrpEP5ALDbH2/SslIimI+c0tqWpoDCrMYMjn9u2nMGELVT8pA3bCReozZhYctp+jPtxKlX39FtKoDVUJRmml9Y4lQ7xA6WxWFjkuGvfsq01/KinmKBDEf4nMZ9/zuoBSpYlV34kmqljQHqbyBJRKbE4vnWlHm2HFxrkcgOyIUthCRbLZe/nWaWIkfrCyvAf5ciTJl4mFBZ+6coTfIS7lyOayn1t5+Z4z8l0YvjXOREMFJe8udJPotYSi7Xw/mx3tLOE67yYbudBgWi/GOuGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DSM1PF66CA93CEB.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::148) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 23:09:53 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 23:09:53 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re:  CI.checkpatch: warning for Set up for debug configfs group (rev2)
Thread-Topic: CI.checkpatch: warning for Set up for debug configfs group (rev2)
Thread-Index: AQHdgR/oiPNgjlODf0yEQdgtOvOzMg==
Date: Mon, 30 Nov 2026 23:09:53 +0000
Message-ID: <914bf60e3ee0c1515afbff7fb4990323c2c4893c.camel@intel.com>
References: <20261130225655.402159-10-stuart.summers@intel.com>
 <179608007501.14101.9638123063608106528@8b00d9f022d5>
In-Reply-To: <179608007501.14101.9638123063608106528@8b00d9f022d5>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DSM1PF66CA93CEB:EE_
x-ms-office365-filtering-correlation-id: fc8af7eb-b5d7-4daa-7e49-08df4f370af6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|6133799003|18002099003|22082099003|4143699003|11063799006|56012099006|261022113327099003|261026135527099003|261028144727099003|261026140227099003|261021121427099003|261009223327099003|261009223027099003|261021123027099003|261022075727099003|261021130227099003|261102123227099003|261021133027099003|261009220027099003|261009221727099003|261009221227099003|261021135927099003|261022115727099003|261022105027099003|261026121527099003|38070700021|261026130827099003|10067099003;
x-microsoft-antispam-message-info: 6YmEuneWu04SLxHBKj1KCwo4pRR+6PjvWCLPecJRDu7FWPRKWMxTDY6zeLm9yLIydee8BC9OT7QYsLy6B+dfpSZ8TbT4SdVxZRh48SeflydY3qpMta/pQodUOEIAvL12aKFUDErNPLNpz5IOZJzO4ufBodww6xeXVhhOMaTanZ6KCgeJRvBLCZaclj1+BzYYFxuJ3o6Ic+xG9v3Yu9K28285+exSv9GQMtZTeA907bDugMyECXmi6Ur9zzG4n+ZA18qhtNnArH/HslNtjQ9CIW0H0/GgAE7+iiNnoHxNcSbn2U2GnI87Uc5atI+j75RDFSKjOCCmJrqRFw0glu9Hl9Gzh3ClB4+1UEzMj8q67D+1kIPSo6Ksr2w4pH8oIZsW2SwVbC0+eYGpWAc2eEoNH2rfzpyn5qdvlUuYgZU86qMUv3OcQCdi31Lh5i31G/tYVENOnRVLrEpLkAc0Z07gH/Xgt043OytQcMTn0MEi66lj046jRl79dTARU2HbhvYL4Ma3ZCvBgFnJPA+SBnMIVYNYQG2BhHagZhKGQpoQ724JpU/4ufCu+vYcjexZj7ioIr/nXm3cGFqSfUJHM3RYryKLUWTMGrMffVs2N8VPJqGrd+rE/qcdllDCLnnUZ2FYhEMIhDJdWqk8SjM0bcys86BT4VAHuKE110ZM8vFWEBc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(18002099003)(22082099003)(4143699003)(11063799006)(56012099006)(261022113327099003)(261026135527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223327099003)(261009223027099003)(261021123027099003)(261022075727099003)(261021130227099003)(261102123227099003)(261021133027099003)(261009220027099003)(261009221727099003)(261009221227099003)(261021135927099003)(261022115727099003)(261022105027099003)(261026121527099003)(38070700021)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZnFYVHpNSVIxNnJYdW9KSk9SYlpVbzRaRUpRRFV1a3hPZUtxMWRlcWl1bzFp?=
 =?utf-8?B?OStMeEUzYVlwYStxK2FVUTFhQXlQaXVsWnczTWwwU3djWVd1eERSVW5oODBm?=
 =?utf-8?B?dytMSnNpaHJCRkVvUHVjRGkxc2FOa044amFSRlYweDkzZkRHREswcDdRekZQ?=
 =?utf-8?B?NW9QV2J6OEVxR0ZMTnV1WE1taFh0NUNwYm1GSFo4a1B2L21rM0xyRDJIcEYz?=
 =?utf-8?B?ekRlcjFpbTVXUTk2cThOb0lBdUhMeXQ1Z3RUcDhTVjgvZmZqL1Nram5lbmdh?=
 =?utf-8?B?RzE2UFcrWGFpWndnYWd2NU51WmNOem9McFNNUXJndFFCaDE4QmVkclRabzRM?=
 =?utf-8?B?blhvZksxcEpiSnJRazZ3VjArR2Z6bXNSN2QwNFFqS3NPcmZoOTNYSEswSTEy?=
 =?utf-8?B?clFja25wYmdkcjQrcEhReUpiRDgya1lvQWppTGZUY2JOOUN5YjU3YUo2QjVC?=
 =?utf-8?B?b1hOaHV3cjNCaUlieVRpK1dGY3FPWjFIYll6a3V4TEkxZmZ3MVBoRWgrd2d5?=
 =?utf-8?B?clB2WUdHanRFU0MzWlEvZmIzZjBMOUd5NHVkeFUvYlEzQzJaTGxSTGFzM3Mz?=
 =?utf-8?B?MGRsbmJweVlPVjgyQXJEOGY4ZnpNQjZhZklBc3dxQWc3aGVKODMxUlZvSHVi?=
 =?utf-8?B?Ym1qSVpSZ1BvSGU0K0IwME5vdjZvbWNMc1BHSVlvTUVxeGRTdHRHaVFTSFFy?=
 =?utf-8?B?aGtydlQxQWYvclR1K05NL05CdWdEblNkTklWaGZNMUp3d053L2VaaVNEQVpT?=
 =?utf-8?B?S1dmaGlHeHBnUkgxaXpaVUw0VCswZUtSdWpKVStiOUQ1MDREekhZTHFEb0E4?=
 =?utf-8?B?U1ZOeXByd0t4aDRpbzZYZE9PanVTemJKb3dIaTg4N1dJTWJBZk43RnJqOUx4?=
 =?utf-8?B?WnJaWkp1YnMrQnhXVnV3SmhsRjY0Z1R6dEh4TmpXUFpzSlo1K2VERm1qdXM5?=
 =?utf-8?B?Qi9zWE1HRGhnMEhVYmZ5YmFHL1h4MjZoREQvbmNGZS9OOGU1V2xZRndrc20y?=
 =?utf-8?B?L3dGOXBSckpGRUpsK2tBbCs4VmlTa2JqZzhJL2RKNlRTc1I4enBrb3FjWTBH?=
 =?utf-8?B?RS9OcndxRW1wTDhGbDJpSFRlUUQwbzlpMDBIamswYTZvMjdOTnM5TlZOOGFH?=
 =?utf-8?B?cjZQT1FTYTZtTVhBaTh5UG03MWNrZ3BKbzBlUy83OWlBNEVpc3lpYkU0NGM1?=
 =?utf-8?B?Z2VmQnJpSlRlQ1JSSVduVlhtLzJ5djJFZkI0N25YVlZoRFpjNXhNMGRJYVhq?=
 =?utf-8?B?T1lMR1Y2dmZxQjZDSkVoVndYYnFCV0lDb01UMnZvTmVBOXFVakxBWnk0NzNB?=
 =?utf-8?B?czl4ZVdjdCtDL2t5OERGRmplTXFIQWZnWitnYVBWYkRQM0cvTXdWWjlNNm5s?=
 =?utf-8?B?T2ZPeFpHY2R5aEdaVThlbnNnSTFUYUtIM1IrNjM0NldOdkJWeXFNK3IrMlBQ?=
 =?utf-8?B?VTlyN0dUbUNwNTROd2pBbXg2a3BqK1J4THpHRnovcHlRTGx1WXBQL1pJMTFj?=
 =?utf-8?B?M3dOSUM5aFoxbGVyVEd5a2pMTHdZZnh0SU50WGhYVCtucDZhY29waE5VUXU1?=
 =?utf-8?B?aG1SSDB5ckVKMkt1elh3M0lKbkRWbFRTT1hNUTVmRklrRWdlbnRndlljZVdY?=
 =?utf-8?B?NVVqZTVTUm96VnlmUDl2ZHpmUldQMk1aSlkzRGdzbkNQMkg5Vm52UzRrRDl3?=
 =?utf-8?B?TmNQaHgyK0E0cGxGWlNWM2ZXZUpTL05Yb0tDZ2xndkJ6aW94WXZ3by85N1Vx?=
 =?utf-8?B?WHBSdDRoZHBGbnhTR0RvVGc4SXFCcWhBRFVTMVdTYUg5RGt5cDlmTzFBREFt?=
 =?utf-8?B?Q3ppWDMyekpVYWRGaHhGZ3VSZFRybGFVdkwrRWVrRTZOS1JYeGtTNXFEREd6?=
 =?utf-8?B?Ti8xMGJkRWUzcjhvKzFLV2c1RUVPanFacWdkcGJTUXR5OUUzWUppanBLZUdW?=
 =?utf-8?B?THZMckM3aFlsZzhZTnRTUXByVTdONGhWd2dpcEpiUnFwWUFCb2lRT1FvU1JZ?=
 =?utf-8?B?UlNycGhTN3NFdy9hd1JWNU1ESGt5djB1S3YvWVU5SXdmU0xPRXVxSUtNWWQr?=
 =?utf-8?B?Q1hCZFZLK2diWVVPeUNFc1o2aHdWUmMvSHhTYzJTOFUzak9pOTRheUhNY0xO?=
 =?utf-8?B?aGxxVkhZWEgvVmMvUko5ZUNrcTZGRFR2K0lBQUdDVXQzSGZ1NU5reUwybG5C?=
 =?utf-8?B?emkrTi9vNG9QUTNuVVAzcjVURXQxZHZ0M1ZCZHBUbHp6VXM2MlNzNkp5SjdJ?=
 =?utf-8?B?YTd0YnZ2aGNMYWQ1d3FIdWRRYlF0b3llU2h5UUlSaEFscmhDUnNkSEdna3JQ?=
 =?utf-8?B?MDZGZGJMVTlSZ0hUU1FMT1FJMW1zNGphaHFVTjJMbHhBQkNFM01hR1NNVnVN?=
 =?utf-8?Q?+0NKe8vGgrY2gYO0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <55FC266591244D4A94D3FBB5491A640F@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VE13CyVvlS0jO8iqoSxZXX1YlnMytuF6DLjBbbfX5pvffRp551As27266HJ4/6AoRhsjoMfq9ghU/zc57zCCTUwkXc15ibsx1BNmbHT40h1aehtGoeWq9FMsVOaSC8tYaWP5SpUHX5lES9tz11nsCU7bPcHQfnB5Rm2XNyE2zKmbe3T57W5UVdbpKYw8YiYF2QbUlfliv0d/wUcTR5ixmcBHjVRo9hXhb9qbZHWFxObpvN/X+FxaRaYTfTBsvVOIaghbdq7eSk4ZPqW6GkHFfex1R15yQy6ttCQoeItxUPRwOQqqd+TT3f1An5kfaZEs07ATyF9bflxMwObU/hoZkA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc8af7eb-b5d7-4daa-7e49-08df4f370af6
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 23:09:53.5569 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /T0oyNSxY+eidW1Nz8SByNUT0kqkgp/ch9Ia9TlkP2VBwQIPEGrtu8xfdeUJvOR1YUbQT+PwHqaqzS+mJUrpojlmh5Q2ip5UT2ox23BEJ8E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSM1PF66CA93CEB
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTExLTMwIGF0IDIzOjA3ICswMDAwLCBQYXRjaHdvcmsgd3JvdGU6DQo+ID09
IFNlcmllcyBEZXRhaWxzID09DQo+IA0KPiBTZXJpZXM6IFNldCB1cCBmb3IgZGVidWcgY29uZmln
ZnMgZ3JvdXAgKHJldjIpDQo+IFVSTMKgwqAgOiBodHRwczovL3BhdGNod29yay5mcmVlZGVza3Rv
cC5vcmcvc2VyaWVzLzE3ODQ0MC8NCj4gU3RhdGUgOiB3YXJuaW5nDQo+IA0KPiA9PSBTdW1tYXJ5
ID09DQo+IA0KPiArIEtFUk5FTD0va2VybmVsDQo+ICsgZ2l0IGNsb25lIGh0dHBzOi8vZ2l0bGFi
LmZyZWVkZXNrdG9wLm9yZy9kcm0vbWFpbnRhaW5lci10b29sc8KgbXQNCj4gQ2xvbmluZyBpbnRv
ICdtdCcuLi4NCj4gd2FybmluZzogcmVkaXJlY3RpbmcgdG8NCj4gaHR0cHM6Ly9naXRsYWIuZnJl
ZWRlc2t0b3Aub3JnL2RybS9tYWludGFpbmVyLXRvb2xzLmdpdC8NCj4gKyBnaXQgLUMgbXQgcmV2
LWxpc3QgLW4xIG9yaWdpbi9tYXN0ZXINCj4gMzAwOTg2N2NkMzE4NjMyNDZlNGFmYzEzODUyMGE3
YThiZDM3YmIxMQ0KPiArIGNkIC9rZXJuZWwNCj4gKyBnaXQgY29uZmlnIC0tZ2xvYmFsIC0tYWRk
IHNhZmUuZGlyZWN0b3J5IC9rZXJuZWwNCj4gKyBnaXQgbG9nIC1uMQ0KPiBjb21taXQgNDkyYzVi
MTg3ZGY1YjhlMjkyNjZlNDllMjY5OGViN2E1ZGZjZjEyZQ0KPiBBdXRob3I6IFN0dWFydCBTdW1t
ZXJzIDxzdHVhcnQuc3VtbWVyc0BpbnRlbC5jb20+DQo+IERhdGU6wqDCoCBNb24gTm92IDMwIDIy
OjU3OjAzIDIwMjYgKzAwMDANCj4gDQo+IMKgwqDCoCBkcm0veGU6IEFkZCBhIG5ldyBkZWJ1ZyBm
b2N1c2VkIGNvbmZpZ2ZzIGdyb3VwDQo+IMKgwqDCoCANCj4gwqDCoMKgIEFkZCB0aGUgc2tlbGV0
b24gY29kZSBmb3IgYSBuZXcgZGVidWcgc3BlY2lmaWMgY29uZmlnZnMgZ3JvdXAuDQo+IMKgwqDC
oCBKdXN0IGFkZCB0aGUgc3RydWN0dXJlIGZvciBub3cuIEFjdHVhbCBkZWJ1ZyBjb250ZW50IHdp
bGwgYmUNCj4gwqDCoMKgIGFkZGVkIGluIGEgc3Vic2VxdWVudCBwYXRjaC4NCj4gwqDCoMKgIA0K
PiDCoMKgwqAgU2lnbmVkLW9mZi1ieTogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5zdW1tZXJzQGlu
dGVsLmNvbT4NCj4gwqDCoMKgIFJldmlld2VkLWJ5OiBSb2RyaWdvIFZpdmkgPHJvZHJpZ28udml2
aUBpbnRlbC5jb20+DQo+ICsgL210L2RpbSBjaGVja3BhdGNoIGIxZGJhNDIzZjRiOWNmZjEyYjU3
MTE2YmUyNWI0ZmNmMTgyOTQzZWMgZHJtLQ0KPiBpbnRlbA0KPiBhZmM3MTQ1ZGY2ZTEgZHJtL3hl
OiBHdWFyZCBjb25maWdmcyBhdHRyaWJ1dGUgcmVhZHMgaW4gZ2V0dGVycw0KPiBjZjY2NWJiOWNh
NjkgZHJtL3hlL2NvbmZpZ2ZzOiBGaXggb3V0LW9mLWJvdW5kcyByZWFkIGluDQo+IHBhcnNlX3dh
X2JiX2xpbmVzKCkNCj4gOTY1MGRlNTA5YzI4IGRybS94ZS9jb25maWdmczogQ29weSB3YV9iYiBv
dXQgdW5kZXIgdGhlIGNvbmZpZ2ZzIGxvY2sNCj4gMmEzZWIyMzYwMWI3IGRybS94ZTogSW52ZXJ0
IHZyYW1fcGFnZV9vZmZsaW5lIGNvbmZpZ2ZzIGF0dHJpYnV0ZQ0KPiBmODIxYThiOWFiMDkgZHJt
L3hlOiBNYWtlIHN1cnZpdmFiaWxpdHlfbW9kZSBjb25maWdmcyBhdHRyaWJ1dGUgYQ0KPiBiaXRt
YXANCj4gN2FjNWYxZjQzNTIxIGRybS94ZTogU29ydCB4ZV9jb25maWdfZGV2aWNlIGZpZWxkcw0K
PiAtOjEzMjU6IFdBUk5JTkc6TElORV9TUEFDSU5HOiBNaXNzaW5nIGEgYmxhbmsgbGluZSBhZnRl
ciBkZWNsYXJhdGlvbnMNCj4gIzEzMjU6IEZJTEU6IGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25m
aWdmcy5jOjkzNzoNCj4gK8KgwqDCoMKgwqDCoMKgc3RydWN0IHhlX2NvbmZpZ19ncm91cF9kZXZp
Y2UgKmRldiA9DQo+IHRvX3hlX2NvbmZpZ19ncm91cF9kZXZpY2UoaXRlbSk7DQo+ICvCoMKgwqDC
oMKgwqDCoGNoYXIgKmJ1ZiBfX2ZyZWUoa2ZyZWUpID0ga3N0cmR1cChwYWdlLCBHRlBfS0VSTkVM
KTsNCg0KSSBzYXcgdGhpcyBpbiBteSBsb2NhbCBjaGVja3BhdGNoLi4gSSB0aGluayB0aGlzIGlz
IGEgZmFsc2UgbmVnYXRpdmUNCnNpbmNlIHRoZXJlIGFyZSBhY3R1YWxseSBleHRyYSBkZWNsYXJh
dGlvbnMgYWZ0ZXIgdGhpcyBhbmQgYSBsaW5lIGJyZWFrDQphZnRlciB0aG9zZS4uLiBOb3Qgc3Vy
ZSB3aHkgY2hlY2twYXRjaCBpcyBjYWxsaW5nIHRoaXMgb3V0IGhlcmUuDQoNClRoYW5rcywNClN0
dWFydA0KDQo+IA0KPiAtOjIxMTI6IENIRUNLOk1BQ1JPX0FSR19SRVVTRTogTWFjcm8gYXJndW1l
bnQgcmV1c2UgJ2F0dHJfJyAtDQo+IHBvc3NpYmxlIHNpZGUtZWZmZWN0cz8NCj4gIzIxMTI6IEZJ
TEU6IGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmcy5jOjE1NTM6DQo+ICsjZGVmaW5lIFBS
SV9DVVNUT01fQVRUUihmbXRfLCBhdHRyXykgZG8geyBcDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqBpZiAoZGV2LT5jb25maWcuYXR0cl8gIT0gZGV2aWNlX2RlZmF1bHRzLmF0dHJf
KSBcDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcGNp
X2luZm8ocGRldiwgImNvbmZpZ2ZzOiAiDQo+IF9fc3RyaW5naWZ5KGF0dHJfKSAiID0gIiBmbXRf
ICJcbiIsIFwNCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIGRldi0+Y29uZmlnLmF0dHJfKTsgXA0KPiArwqDCoMKgwqDCoMKg
wqB9IHdoaWxlICgwKQ0KPiANCj4gLToyMTEyOiBDSEVDSzpNQUNST19BUkdfUFJFQ0VERU5DRTog
TWFjcm8gYXJndW1lbnQgJ2F0dHJfJyBtYXkgYmUNCj4gYmV0dGVyIGFzICcoYXR0cl8pJyB0byBh
dm9pZCBwcmVjZWRlbmNlIGlzc3Vlcw0KPiAjMjExMjogRklMRTogZHJpdmVycy9ncHUvZHJtL3hl
L3hlX2NvbmZpZ2ZzLmM6MTU1MzoNCj4gKyNkZWZpbmUgUFJJX0NVU1RPTV9BVFRSKGZtdF8sIGF0
dHJfKSBkbyB7IFwNCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmIChkZXYtPmNv
bmZpZy5hdHRyXyAhPSBkZXZpY2VfZGVmYXVsdHMuYXR0cl8pIFwNCj4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBwY2lfaW5mbyhwZGV2LCAiY29uZmlnZnM6
ICINCj4gX19zdHJpbmdpZnkoYXR0cl8pICIgPSAiIGZtdF8gIlxuIiwgXA0KPiArwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZGV2
LT5jb25maWcuYXR0cl8pOyBcDQo+ICvCoMKgwqDCoMKgwqDCoH0gd2hpbGUgKDApDQo+IA0KPiB0
b3RhbDogMCBlcnJvcnMsIDEgd2FybmluZ3MsIDIgY2hlY2tzLCAyMTU1IGxpbmVzIGNoZWNrZWQN
Cj4gY2QzOWY0MmEwMzk5IGRybS94ZTogU3BsaXQgb3V0IGNvbmZpZ2ZzIGRhdGEgc3RydWN0dXJl
cw0KPiAtOjEwMTogV0FSTklORzpGSUxFX1BBVEhfQ0hBTkdFUzogYWRkZWQsIG1vdmVkIG9yIGRl
bGV0ZWQgZmlsZShzKSwNCj4gZG9lcyBNQUlOVEFJTkVSUyBuZWVkIHVwZGF0aW5nPw0KPiAjMTAx
OiANCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gDQo+IHRvdGFsOiAwIGVycm9ycywgMSB3YXJu
aW5ncywgMCBjaGVja3MsIDEyNiBsaW5lcyBjaGVja2VkDQo+IDQ5MmM1YjE4N2RmNSBkcm0veGU6
IEFkZCBhIG5ldyBkZWJ1ZyBmb2N1c2VkIGNvbmZpZ2ZzIGdyb3VwDQo+IC06NTE6IFdBUk5JTkc6
RklMRV9QQVRIX0NIQU5HRVM6IGFkZGVkLCBtb3ZlZCBvciBkZWxldGVkIGZpbGUocyksDQo+IGRv
ZXMgTUFJTlRBSU5FUlMgbmVlZCB1cGRhdGluZz8NCj4gIzUxOiANCj4gbmV3IGZpbGUgbW9kZSAx
MDA2NDQNCj4gDQo+IHRvdGFsOiAwIGVycm9ycywgMSB3YXJuaW5ncywgMCBjaGVja3MsIDYyIGxp
bmVzIGNoZWNrZWQNCj4gDQo+IA0KDQo=
