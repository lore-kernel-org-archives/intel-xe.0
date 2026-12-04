Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5DF606A6BC
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wzle8fak
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BF2B10EC67;
	Fri,  4 Dec 2026 19:41:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0673410EC73
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796413297; x=1827949297;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=TO7U/hz5LVHMj49AogQFxZiWOr73orZS0cjJP5Ayd4Y=;
 b=Wzle8fak/Uwa/S/Az8U4ZIf4x5n4O1i1cU71agJqyGHAMt4HL4Cq9Tzt
 ER6/CuPddcJOnTI4Yl9B4DNzGDzCzrHcgWpb7EW3SdBdmsD62L17hSq0+
 df5wjssxbUZKIrOiMwYgDQJXsiTM4qQFb0JLeufkryNS25RwSu0xYy88Y
 6+rLMRWzH4eCvgQivYcIJiBy9otJLUvnBdgRDXME1jaVe7BzEvPicVIi0
 mCqK5uuHpCAOsf9od7ZIRbh92zTtOpawWZZA9TWKPS49WrERLrM1PA82V
 t7DQXX3k3cahbA7pSW8mWpq7bPmWCKxQCX6NY3vuccqOmvhBnFU8LllqV Q==;
X-CSE-ConnectionGUID: falgghbwRMCPM9hCd3siKA==
X-CSE-MsgGUID: ksFr4gLETBSd+uiAxAXA8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="156008"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="156008"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:41:37 -0800
X-CSE-ConnectionGUID: kUccuOmBQ/KYxay4NYpd7Q==
X-CSE-MsgGUID: K71yRpWwTnS6GZHt3ZJ2gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14721451"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:41:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:41:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:41:36 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.54) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:41:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KpaF4WL2MIUfTiOc6oiJs39fmPzaTbuALvbsLBmf5i4G5+8n/p0P3T4E1lYtN/5IgkOwnxX5Q/wxSk2V+fiNHKbtM9+K4NNBhNcW2o8W7pV7kRLUFxdrItUXFh/GU9KKjLljoJpv+FPPHUi2SoKtNlX37n1KK6FMnlge4aCV3pUeYd2BRcuDu81kgbdfm5rLcQofBypx3i0qKA8YuWw/L8L9byil6IYVtMvfyI4wMjH5MIxH+yFpDt3aFKbreR46X5sX5LsVItNzcNmxhsKWlmyE/AnIQ0AuUqJpNNpt82zBjRfu8Nq8nMWdFfpnJWWTPpUuGkdKHwZEmCtb1WCgKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TO7U/hz5LVHMj49AogQFxZiWOr73orZS0cjJP5Ayd4Y=;
 b=j2oQnnLXqUAXWPfrpCmtvyT6IbMakLtjEcahP1DivWUE4doyPstLrWO/EJJ42WCCa1UkxXzy8Lf6wuKSaPw8Vvvm6hs/7dFbirwmB6n+DW4mMdA0h5PWBgz4S/xfNMZ9YH0/KlrYMWLvWUDEzSn4unNpkQScFDDQvgy0lh0wNRORHVEXcoSRcuI4KAkFpIWmrImJTgxxOcenL2gSkY9V/tWvwd2VEX+Jxp14Bp5Mmk9vnEeFFpAJ6lcBskNX9S587oH2oq1QoWOfYXiLWpwE1gLEoO7gx9GeTgn0w+Et6SzR/4XWZduFoPxfgbdkXmVq5FesA84FYVcTlfEUPMAtOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DSVPR11MB483333.namprd11.prod.outlook.com
 (2603:10b6:8:3e9::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:41:33 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:41:33 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>
CC: "michal.wajdeczko@intel.com" <michal.wajdeczko@intel.com>, "Brost,
 Matthew" <matthew.brost@intel.com>, "Sousa, Gustavo"
 <gustavo.sousa@intel.com>, "Zhang, Carl" <carl.zhang@intel.com>, "Ye, Tony"
 <tony.ye@intel.com>, "Auld, Matthew" <matthew.auld@intel.com>, "Roper,
 Matthew D" <matthew.d.roper@intel.com>
Subject: Re: [PATCH] drm/xe: Order video decode engines even physical
 instances first
Thread-Topic: [PATCH] drm/xe: Order video decode engines even physical
 instances first
Thread-Index: AQHdhCH/MoUZS0nl/E2wJpyoDE2IubdNRqkA
Date: Fri, 4 Dec 2026 19:41:33 +0000
Message-ID: <b73012d5ef9dd37a9dc57ca922211f4dfdcff047.camel@intel.com>
References: <20261204190130.937235-2-rodrigo.vivi@intel.com>
In-Reply-To: <20261204190130.937235-2-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DSVPR11MB483333:EE_
x-ms-office365-filtering-correlation-id: e66dd707-c205-427b-aa31-08df523e9a0b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: PRZyVyQplfTCdtSkKKClDsKbAv9CZw25NT8Nt3CRS7wczBXRMhvcP1ZMv4BWKVWK1Knb40f52IJQzrpYH9gPo9hqA751ZVX/1Wz/Vnk7Tuy6hX1iAPWXb2uPFh5qnF/7tpn7OIdFr5wX2OiZYFEk9qMNd8KqQOOJflkHwdZ1loKi12Mm0ObBl2F/8jd0xazLCizB1JddILRC5SVVPimuarhMWFBIzRwq9Wz8VTKXl1YX3BtXx0U51f8ESHaNF/kqKnKBY22Pgez9S32HJIt4QdllroA4E1M8MxnsyU56SxhL9QRPKkzALkAe5HymYORm7WU2P6uF8k+yYcioJJOGOTueFQ0xmKbplkBOp3ByovKCEWiZw49s5W1JLgRLbQE0K9HqC70euLJ7NGpjbIrhxl0OHtK7XgqSxTsVbMaqkxRD8iQvL/ECrGx5Jmwcm1ipbpKLxN17YLaX++vfAEgFm2trvg+m/qlnq4Hh7BCIpdjo98d1F5XvYeAXm2IYZEkfhD2W2ZbIQaKs3ZNspr4mUR/1ZmRCZAAdoBzR4gdsedaLyidC/42DGDA3a4F9lc9l3yvGbSS45p1XA7SzV97/kEiDQVgCsZCvsKEYnGvjUlUBz4ol9b6dobglAplB2F00qfdPwZLqVpJA0Rf5y67Abnqwbj+LAvkmDsNJ0hta9CBqdwDBBBbuZsNhwKtWyRoMfxvbKhW+Evo/6kMYU83EBXDwdUBp22tSCe3tQSyCTWI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UWgzY1BjSEhjOVVOb1E3RXBmbW5hVFFSN1NoZTdlSXM5S0lpOVZNNjJNdEZp?=
 =?utf-8?B?YjdySG5EbzhBQzUzRTNSWTg5V1pUR2xVU0tYclA4Vi9HS0k0SGhTc0hlekdY?=
 =?utf-8?B?aC9vNHdkNlc2WjlVRmlhbDdrMWNVcW9idWNYRTh1U25yaDlNUzZjbmI2N2pt?=
 =?utf-8?B?SS96OHQ0K2c3S3d0MG93QkxDVmhXQmhseU1ucGxnQ2hJSU1FbVBGcUlySXEr?=
 =?utf-8?B?MkprQVp3L1RLTjd5SnJ0dU1xMDdjdWQ4eFNBTGRCZWlXeDJ1K3FOcWxhZDVH?=
 =?utf-8?B?MU1ibTdodlJZa1JkRHZhM3BIYUZ1cFBRWGc2VWk3SFVoTzhQNHZtVkd5dDh5?=
 =?utf-8?B?ZlZKY1pHalVobUZxSmFYNmtTTVdQQmtTRW5PZWxDeEN2SXRsQTE2TVBERlo2?=
 =?utf-8?B?alplL3B1UUJOQk1rSUt2QkdTaUVaazlpd2NOTmhpREZvTk96MGVBeUFQNGg3?=
 =?utf-8?B?ZytLVWdlN2xwdVcrRmpmSGlVTUIwOHBtVW40NDJ3TGlNUEIrU3c1Mkx0OXNz?=
 =?utf-8?B?eFMydnZOblhKT0xXY3hXZDZYSm5nQXB4bTZIbDRqK2hmNmZRVFZsVWRtZUUy?=
 =?utf-8?B?eFJrL0xEQkFvdEJiWDkrR3dFVlVqMWlRY3AxYUNPeXBpNm9hVkVHTVpBWGcw?=
 =?utf-8?B?ajh3UG44Ty9ySjdONVJVTVNTR3BYSXI2WEljLzZseEtmNk9aeHFvQ0lpYjRH?=
 =?utf-8?B?NnBaa044RmpTOE9vU2I5U2FNZzhMcVNMZ01MTXpUc2pPUXZwWVRYbWhUYWVZ?=
 =?utf-8?B?b2NDUyt3QUh6WVJQSnR1Vjk0bzZYZFZFcTEvRjQ1bi8rdFdFY2ViRWNZQzg5?=
 =?utf-8?B?QlpnOUpYUXkwczZ2NFA5K0dseE9QU2tOYVlraVlmVTZKKzhaUkJlUVVlSFFn?=
 =?utf-8?B?QVRpanphWjV2bjNtS2haZDc4TEJUTU5vUlZSeXpWZEtwSWl1ZnZuVzk0TGcz?=
 =?utf-8?B?ZmN0TUtJVklBSTl3akZIenFhTC9ZYkl5dkN3cWxyYy9wckdVR0krdTZSSDZM?=
 =?utf-8?B?MnViNUVWb0s3dSsrYUEzWldLektSYTlEN25LV1ZqVWpqVWlrQVE1eHVTQnl5?=
 =?utf-8?B?Y05uYTAzN2JJNllMc0loZUZMUC93MDMzWmczeURKdFFWYnk1Sk9oaFRqWG5G?=
 =?utf-8?B?bU9ROS9Qemlpb3VsTTJheTlzOHMyeU1QcVdMWlZjOXFNRjlZb3h0blJISEdr?=
 =?utf-8?B?UzdBeHBmcGFQdHI3MDRPamY5NFBDR2VJQmFvV01jOUpIeEQ4ZjR6RHRzSUda?=
 =?utf-8?B?Q1h3clVvbWx6aDdyWVArekFGaTlxQUR1NHROVTdRdTZyUm8wNzlmSHBNbWs5?=
 =?utf-8?B?RURSTmRKTSt1QzlGekZRMUE4bVgwa242TWlFSmJZOVJhelVzYmtBaHUzbVQ2?=
 =?utf-8?B?UzlnTm95SjBSRXJIcE5od09OMmRmSlNmNmg1M3hVNCtnUmNvZHhCcERwWVVG?=
 =?utf-8?B?SURUVSt1V2s1K0dDNzJ4bitUaEVPTkJPM0ZCb0prSTVFNmxjQ09Yd0pqN2Vi?=
 =?utf-8?B?MFY0OXpGSXVXQTdoWVY0MFZwbGlHV2dXVnVISXE5c3BBT0RnWmQveEF5K1ox?=
 =?utf-8?B?Z0dtRkhhdnJ5eHNuWkxra1AxbTVZdjBTZFE3V2RYQ3JyMzM2dWRLOTJjN01E?=
 =?utf-8?B?N1A3RVdRbkI1NWF3K3MzUFB0c0RSZllGb1ZSYTMycVFwZ3FkS1pMRHVCcTN2?=
 =?utf-8?B?cVVSbEJyUkFTU0k4ZFVSVzRRZ3FXTVdIMFhic1ZrSGU5a0U3cHhBME4rWWo2?=
 =?utf-8?B?cTZ4TUVxalRSZTBsSlV4UmJwb3BJSXdkV3B3eGlPSmxMUEVsQlFiYm1KT0FE?=
 =?utf-8?B?ZXQ0ZXMxREVFUzlVZldScVJHb1AwajBGYkV4M3E0RSsxOFJ1b05qSzBwakRC?=
 =?utf-8?B?QUhpL2x1MzZaa3lkblMzUUc2Vmg4MGxjaVhNWUJSemRVT1FoWU1QNDM1Qk5Z?=
 =?utf-8?B?cXQ3VUR3YlJKbmpmekthdktvSHRWQ1VsTG1XNWl0QzhXNUxubHJVcGUvUW9C?=
 =?utf-8?B?ZS9hTWREYUJZN3gydlZpeFBqZEtBRkR3SmFZNkRCOVQ4b1pkT0hhYmNBMGxt?=
 =?utf-8?B?NnNYOE5EYkkvQmkvZzdhUzlORFBzNmVhQWVvYmxKWW5IQVFWdGVxUjY1M2dr?=
 =?utf-8?B?RHRya09CTzhCOXF0Vm5KR1paY29LZW1jVHV2eXNRVmNCQi8waExTNFptWnU1?=
 =?utf-8?B?WEE4Nzc2RHdQd3I1b3k2UStUNmFZNm5ydlNrMWd6Y2ZOcEd0Z0RzTnNIdUp1?=
 =?utf-8?B?VzQwTy9HVVhlckhtcjRmSEdlVnB6YlUwSlFGZVVJbmRSTlRsZ3ZvRFZWTlk5?=
 =?utf-8?B?c1FNRFFaTDd1Y01yNFUvcDhiOGVmVm1OSStIMDhmL3JCMk51WkFBa25lTlBC?=
 =?utf-8?Q?Qlz3tgw7Z3zxhuN8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <52F6E85633ACCA408F78C48EB2780BA9@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hfYq4sc7C0rQaFPYHPbZ2u+Pk11QAvmFKz9oyp5yReUMbVWIcs7fUGa8w+ixrILg/79SWnSNfjJ8F3dwBnORPEsUQ2B1d6sN03PeN/9fDQh+OD9keE8jtmjmHreuiouL4/oXO2DmyYAs7fP11zM1+LNcbJLG7ko59jEzW5eCMYkvHW9d8cZyfd3kVxQFJsgvfxnAoABQ4sjOu61CEpjWMI/ex0gy/CVHSNP1L2Nr4eIPJ8VpjtSUbEERCoNdDbXUqUjqYc8lrVLKHVbYPqijtdoULJwaoPzk7ntSJTzFDoje15Cnd7yhg+QZe4YmX6JroqI1+l4jBctR3DqBwvvaGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e66dd707-c205-427b-aa31-08df523e9a0b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:41:33.5275 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1L2+5d+Rc/A0mPNbPSjDA2mNACZHibfTUlhVJAAzRBilJC8C1u09+XbwqwOXTI/VK4VadTKzUjaPXseZTV4JnmNRZVxWPWhQgH4o2qff9Xo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB483333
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE0OjAxIC0wNTAwLCBSb2RyaWdvIFZpdmkgd3JvdGU6DQo+
IFZpZGVvIGRlY29kZSBlbmdpbmVzIHNoYXJlIHNvbWUgdW5pdHMgaW4gcGFpcnMgKFZDUzAvVkNT
MSwgVkNTMi9WQ1MzLA0KPiAuLi4pLCBhbmQgb25seSBlbmdpbmVzIGZyb20gZGlmZmVyZW50IHBh
aXJzIGNhbiBkZWNvZGUgdGhlIHNhbWUgZnJhbWUNCj4gdG9nZXRoZXIuIEd1QyByZXF1aXJlcyB0
aGUgZW5naW5lcyBvZiBhIHBhcmFsbGVsIGV4ZWMgcXVldWUgdG8gYmUNCj4gbG9naWNhbGx5IGNv
bnRpZ3VvdXMsIGJ1dCBsb2dpY2FsIGluc3RhbmNlcyBhcmUgYXNzaWduZWQgaW4gcGh5c2ljYWwN
Cj4gb3JkZXIuIFNvIG9uIGEgcGFydCB3aXRoIFZDUzAsIFZDUzEgYW5kIFZDUzIsIHRoZSB2YWxp
ZCBwYWlyDQo+IFZDUzArVkNTMg0KPiBjYW4ndCBiZSB1c2VkLCBhbmQgdGhlIGxvZ2ljYWxseSBj
b250aWd1b3VzIFZDUzArVkNTMSBpcyBub3QgdXNlZnVsLg0KPiANCj4gTnVtYmVyIHRoZSBldmVu
IHBoeXNpY2FsIGluc3RhbmNlcyBmaXJzdCwgdGhlbiB0aGUgb2RkIG9uZXMsIGxpa2UNCj4gaTkx
NQ0KPiBkb2VzIChzZXR1cF9sb2dpY2FsX2lkcygpKSBhbmQgbGlrZSBXaW5kb3dzLiBXaXRoIFZD
UzAvMS8yLCBsb2dpY2FsDQo+IDAvMS8yIG1hcCB0byBwaHlzaWNhbCAwLzIvMSwgc28gYm90aCBs
b2dpY2FsIHBhaXJzIGFyZSBvbiBkaWZmZXJlbnQNCj4gdW5pdHMuDQo+IA0KPiBUaGlzIGNoYW5n
ZXMgdGhlIGxvZ2ljYWwgbnVtYmVyaW5nIG9mIHZpZGVvIGRlY29kZSBlbmdpbmVzIG9uIHNvbWUN
Cj4gcGFydHMsDQo+IGJ1dCB0aGUgbG9naWNhbCBvcmRlciB3YXMgbmV2ZXIgcGFydCBvZiB0aGUg
dUFQSSBhbmQgYWxyZWFkeSBjaGFuZ2VzDQo+IHdpdGgNCj4gZnVzaW5nLiBPbiBERzIgaXQgYWxz
byByZXN0b3JlcyB0aGUgb3JkZXIgaTkxNSBhbHdheXMgdXNlZCB0aGVyZS4NCg0KSSBzYXcgdGhl
IGRpc2N1c3Npb24gYXJvdW5kIHRoaXMgYW5kIEkga25vdyB0aGlzIGlzIHdoYXQgV2luZG93cyBL
TUQgaXMNCmRvaW5nLi4uIGJ1dCBpbiBhIGxvdCBvZiBvdGhlciBwbGFjZXMgaW4gdGhlIGVuZ2lu
ZSBlbnVtZXJhdGlvbiB3ZSBhcmUNCmFzc2lnbmluZyBmZWF0dXJlcyB0byBlbmdpbmVzIHJhdGhl
ciB0aGFuIGhhcmQgY29kaW5nIHRoaW5ncyBiYXNlZCBvbg0KaW5kZXguIElzIHRoZXJlIGEgcmVh
c29uIHdlIGRvbid0IGNvbnRpbnVlIHRoYXQgaGVyZT8gVGhpcyBzZWVtcyBtb3JlDQpsaWtlIGEg
ZmVhdHVyZSBvZiB0aGUgZGlmZmVyZW50IFZEQk9YIGVuZ2luZXMgdGhhbiBhIGhhcmR3YXJlDQpy
ZXN0cmljdGVkIG9yZGVyaW5nLiBBbHNvIHdoYXQgaWYgdGhpcyBvcmRlcmluZyBjaGFuZ2VzIGlu
IHRoZSBuZXh0DQpnZW5lcmF0aW9uPw0KDQpUaGFua3MsDQpTdHVhcnQNCg0KPiANCj4gQ2M6IENh
cmwgWmhhbmcgPGNhcmwuemhhbmdAaW50ZWwuY29tPg0KPiBDYzogVG9ueSBZZSA8dG9ueS55ZUBp
bnRlbC5jb20+DQo+IENjOiBNYXR0aGV3IEJyb3N0IDxtYXR0aGV3LmJyb3N0QGludGVsLmNvbT4N
Cj4gQ2M6IE1hdHRoZXcgQXVsZCA8bWF0dGhldy5hdWxkQGludGVsLmNvbT4NCj4gQ2M6IE1hdHQg
Um9wZXIgPG1hdHRoZXcuZC5yb3BlckBpbnRlbC5jb20+DQo+IENjOiBHdXN0YXZvIFNvdXNhIDxn
dXN0YXZvLnNvdXNhQGludGVsLmNvbT4NCj4gQ2M6IE1pY2hhbCBXYWpkZWN6a28gPG1pY2hhbC53
YWpkZWN6a29AaW50ZWwuY29tPg0KPiBTaWduZWQtb2ZmLWJ5OiBSb2RyaWdvIFZpdmkgPHJvZHJp
Z28udml2aUBpbnRlbC5jb20+DQo+IC0tLQ0KPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9od19l
bmdpbmUuYyB8IDI2ICsrKysrKysrKysrKysrKysrKysrKysrKysrDQo+IMKgMSBmaWxlIGNoYW5n
ZWQsIDI2IGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0v
eGUveGVfaHdfZW5naW5lLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfaHdfZW5naW5lLmMN
Cj4gaW5kZXggOTU5NjYxZWNiMWEyLi4wMTBlODdjZjVmNGQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZl
cnMvZ3B1L2RybS94ZS94ZV9od19lbmdpbmUuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0veGUv
eGVfaHdfZW5naW5lLmMNCj4gQEAgLTc0Miw2ICs3NDIsMjcgQEAgc3RhdGljIGludCBod19lbmdp
bmVfaW5pdChzdHJ1Y3QgeGVfZ3QgKmd0LA0KPiBzdHJ1Y3QgeGVfaHdfZW5naW5lICpod2UsDQo+
IMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gZXJyOw0KPiDCoH0NCj4gwqANCj4gKy8qDQo+ICsgKiBW
aWRlbyBkZWNvZGUgZW5naW5lcyBzaGFyZSBzb21lIHVuaXRzIGluIHBhaXJzIChWQ1MwL1ZDUzEs
DQo+IFZDUzIvVkNTMywgLi4uKSwNCj4gKyAqIGFuZCBvbmx5IGVuZ2luZXMgZnJvbSBkaWZmZXJl
bnQgcGFpcnMgY2FuIHdvcmsgdG9nZXRoZXIgb24gdGhlDQo+IHNhbWUgZnJhbWUuDQo+ICsgKiBH
dUMgcmVxdWlyZXMgdGhlIGVuZ2luZXMgb2YgYSBwYXJhbGxlbCBleGVjIHF1ZXVlIHRvIGJlIGxv
Z2ljYWxseQ0KPiArICogY29udGlndW91cywgc28gbnVtYmVyIHRoZSBldmVuIHBoeXNpY2FsIGlu
c3RhbmNlcyBmaXJzdCwgdGhlbiB0aGUNCj4gb2RkIG9uZXMuDQo+ICsgKiBUaGlzIHdheSBsb2dp
Y2FsbHkgYWRqYWNlbnQgZW5naW5lcyBhcmUgb24gZGlmZmVyZW50IHBhaXJzLg0KPiArICovDQo+
ICtzdGF0aWMgdm9pZCBod19lbmdpbmVfc2V0dXBfdmNzX2xvZ2ljYWxfb3JkZXIoc3RydWN0IHhl
X2d0ICpndCkNCj4gK3sNCj4gK8KgwqDCoMKgwqDCoMKgc3RhdGljIGNvbnN0IHU4IG9yZGVyW10g
PSB7IDAsIDIsIDQsIDYsIDEsIDMsIDUsIDcgfTsNCj4gK8KgwqDCoMKgwqDCoMKgaW50IGxvZ2lj
YWxfaW5zdGFuY2UgPSAwOw0KPiArwqDCoMKgwqDCoMKgwqBpbnQgaTsNCj4gKw0KPiArwqDCoMKg
wqDCoMKgwqBmb3IgKGkgPSAwOyBpIDwgQVJSQVlfU0laRShvcmRlcik7IGkrKykgew0KPiArwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgc3RydWN0IHhlX2h3X2VuZ2luZSAqaHdlID0gJmd0
LQ0KPiA+aHdfZW5naW5lc1tYRV9IV19FTkdJTkVfVkNTMCArIG9yZGVyW2ldXTsNCj4gKw0KPiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgaWYgKHhlX2h3X2VuZ2luZV9pc192YWxpZCho
d2UpKQ0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGh3
ZS0+bG9naWNhbF9pbnN0YW5jZSA9IGxvZ2ljYWxfaW5zdGFuY2UrKzsNCj4gK8KgwqDCoMKgwqDC
oMKgfQ0KPiArfQ0KPiArDQo+IMKgc3RhdGljIGludCBod19lbmdpbmVfc2V0dXBfbG9naWNhbF9h
bmRfcGFnaW5nX21hcHBpbmcoc3RydWN0IHhlX2d0DQo+ICpndCkNCj4gwqB7DQo+IMKgwqDCoMKg
wqDCoMKgwqBzdHJ1Y3QgeGVfZGV2aWNlICp4ZSA9IGd0X3RvX3hlKGd0KTsNCj4gQEAgLTc5OSw2
ICs4MjAsMTEgQEAgc3RhdGljIGludA0KPiBod19lbmdpbmVfc2V0dXBfbG9naWNhbF9hbmRfcGFn
aW5nX21hcHBpbmcoc3RydWN0IHhlX2d0ICpndCkNCj4gwqDCoMKgwqDCoMKgwqDCoGZvciAoY2xh
c3MgPSAwOyBjbGFzcyA8IFhFX0VOR0lORV9DTEFTU19NQVg7ICsrY2xhc3MpIHsNCj4gwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpbnQgbG9naWNhbF9pbnN0YW5jZSA9IDA7DQo+IMKg
DQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAoY2xhc3MgPT0gWEVfRU5HSU5F
X0NMQVNTX1ZJREVPX0RFQ09ERSkgew0KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoGh3X2VuZ2luZV9zZXR1cF92Y3NfbG9naWNhbF9vcmRlcihndCk7DQo+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgY29udGludWU7
DQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB9DQo+ICsNCj4gwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqBmb3JfZWFjaF9od19lbmdpbmUoaHdlLCBndCwgaWQpIHsNCj4g
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgaWYgKGh3ZS0+
Y2xhc3MgPT0gY2xhc3MpIHsNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGh3ZS0+bG9naWNhbF9pbnN0YW5jZSA9DQo+IGxv
Z2ljYWxfaW5zdGFuY2UrKzsNCg0K
