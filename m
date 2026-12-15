Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3472606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 20:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YSnsrjeU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 889FD10E1C1;
	Tue, 15 Dec 2026 20:22:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68C0B10E286
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 20:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797366133; x=1828902133;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=obPx0mUmvgjTEpYlLILgDkDEpe96F1H8N65fZvpCl9A=;
 b=YSnsrjeUXdsvpT1hYZ/U0aM0vaE4itvvhXiLgi7bHEh+wSbGrkgoL66V
 RINmA/JlLjvomAV+GKsio1yN1LGAWvQf3XR0ISQoS895+IECrbTgDgcK4
 W1QRZjkqj3WwwrAVS3q86/+DjZVkgcssvBg/fHgaU4qAMLchpeGxZssoF
 flsmLtaLGWZK6E60nWbemD4PbC0lT1RoF+LaiM0Gv0GMAz5P69qttgIWb
 Srp5teqagJx/s6nwPPF1bI7uHh/2hkDwNYB0v3Pyh1CRmJ6rIWVfm0FcH
 0V1bvXcGnpr+7plzrHreii/fAEB4aTcLFdoewWvUOYALTg9oC5JDcXyze A==;
X-CSE-ConnectionGUID: f9nEPTu+TrWFMwqtl2LtqA==
X-CSE-MsgGUID: Hzc0jIFvQ+e6YUpdt3rb7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6355762"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6355762"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 12:22:13 -0800
X-CSE-ConnectionGUID: NkW0V/CaRXuqbiX1kTAGUg==
X-CSE-MsgGUID: 0i7rrRXbR3iFpU1sApV+XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17061988"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 12:22:12 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 12:22:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 12:22:12 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.65) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 12:22:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzn0NIaXV0KbexNH8L8ZFp8O7YWkvDN/Y7P3GDbvTk+v6kq6DHU3M1F5lKdWjCRUxxifna+P0n+hVBJ0nY5bHHP2VyBNmDRCN1h4ayRRF+yUpWPIaAvl2g+hFZRoALmXKwPDZbpaHJu0zy7ALGqDN6VbK7C7zezgxpWGO7nH1M+x9JaYQY5tzjuL5nQfZnwpLmiOskE/T5qyjj7Z89DY/hXO8JwlLl/Pbw7gVYzm85+3awnVn491/hrmx/+D3q2NRFwGBLXgg2WAjdUaAAiSmQ9JFyGG67bk8vu96rSFnXKMy88sK2OUSYJErvePTRwogt5KegQjciz39Xo81kr7Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=obPx0mUmvgjTEpYlLILgDkDEpe96F1H8N65fZvpCl9A=;
 b=RL7DSCu8MBptz4/cOB9+B+2a4g62Z6OY+OqSLUb2kQubCxKwUFIV+lFlklFbMl7wAemphRVht+8f/DCNS+d/ite/mGYibxwjnwuCjHXk6v9QEoaoI1CoT5UCeoOqTWALfyi880Dr2CWMdLHJBrdf2a/bZI52eG03d329jfHvi9cc7yXV2eX0ixDDCMGWyJUjElnsH5jKlNn8c9LZiPfFUJq2M+kivytbAQ/ZRnLVu+qfzwLmNlDu+u3qx0PfYhsQj215/HP1F8ZtqkQVWcKOk4hwVbFFWzGJrVTWzcLPgn6nHBynbzZuzjKVN3I/OBbMAYSxbWmx3Vr4ukD8HM1itA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DS7PR11MB9498.namprd11.prod.outlook.com
 (2603:10b6:8:261::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 20:22:04 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 20:22:04 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/xe: Only set up media interrupts on the primary
 GT when media exists
Thread-Topic: [PATCH 1/2] drm/xe: Only set up media interrupts on the primary
 GT when media exists
Thread-Index: AQHdjM7AFCettkmhCUyKzfG/86pKcLdeh0mAgAAC/AA=
Date: Tue, 15 Dec 2026 20:22:04 +0000
Message-ID: <33b68996663e5613763fa1d7c3a47ed95b342058.camel@intel.com>
References: <20261215195855.43321-4-stuart.summers@intel.com>
 <20261215195855.43321-5-stuart.summers@intel.com>
 <sashiko-outbox-271426@kernel.org>
In-Reply-To: <sashiko-outbox-271426@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DS7PR11MB9498:EE_
x-ms-office365-filtering-correlation-id: 77978aff-0bdb-43db-4ebd-08df5ae91542
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261026140227099003|38070700021|22082099003|18002099003|56012099006|261028144727099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: FWsXrcRB7eNvJfNS6rn5XvZTJx0H4RThPLTQA5I7DnFkxCrRnw/3+YyCXuZow3GcgGSx9FZfnEEGBTH0SCDhmBEDWzeCghOzwoomxVAYjEvG4yC9y73AIYdCJ7q6MzKkF6RRS0NjI+ox1pFnbPAYxCkPIykVJtsENxr71K5up4zwOVkNk7qQvu9c91yNQxVmwyK/BsYCZtk9uNgRN4yvZD627GF+76Cctn5rdRt1+ZJrS3pU/Rz0LZrg9sjSfAeyVdrt1qQxJmGRKqhpDJour2LLMAdmVdG3IUxaLMuZlCQzECoiwrFXFMOye1nwKLerYb5HW4NzmYoZNDvPhFUpR2P3cNW+UzntZJsW1PO2uxvjGfZMK6t7shZWZc0Gs7vzk3Pe1MuYoNwYuGXsZLx9DB1JZDtABhbjfd0jBOmWtJywGthiMygweNUJBn4EfcKObOignFWdGUL7TJnVq0CIxncXBqvU3v+fBp5cHDASnjKZrSrT7Knlht7UBwrUSpU6FitAdrpG3WGfa+Nyfoy9tU1TPnvDdMyhmL0QK+CzXw4zGoQQllty02Utb4q9OshxRF2Seos4UsxaDmhSoL10qZ0q+xPx9DZ5qGINx/wSTpU16fzKtwCTmugkeZcTtedlhwhEQ6t2XV7HWemmkoNjiwTEH9PMbi/istHChw5+tLrzHcMkV/Fmx5BF+7HoASYH37XhaYgpkmJy9xZmowpEncaBwEdl203otZu4HxKbBuQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261026140227099003)(38070700021)(22082099003)(18002099003)(56012099006)(261028144727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Q2JyQmVUZWRlcXZQTDNOYzlzWjBZMWlVY2lVcWVSM2hTYmNFUjZuUVNxMFlw?=
 =?utf-8?B?MGluMmhTbEJMbnZHcUxST2ZwQUEzNzdtaVl0SmZwVDJEejYxaE5uUFdZemNO?=
 =?utf-8?B?elp6cHphYXNDT3lwaXJWbW1qUlBtWTRuenZjWVNvVU1jQmc4MUJNbjduMUpY?=
 =?utf-8?B?RUdJdDZuZzQ3eHhxZXpxSHFtWXlETGt3cU5TaGRQRlRpYnZZMmhoOW1jQklW?=
 =?utf-8?B?bUZNZjRDUnZTbjJZRSs5K2NJcE4vbHZ1Sy92NWhEOUp3TS9LdkdOcEJhd2FF?=
 =?utf-8?B?eEgxRnExZHNHY0RNRE0ySFF4blBzTVlKV1FjcVdERnJMc2c3dU5hbm9aR1N5?=
 =?utf-8?B?WkVkZkVxbVF4OFFkVElzM00wdG1aOVlDRnB2MCsxWFBsdFpLd1lacmU1YW8z?=
 =?utf-8?B?R1FETnpsUHNsR1BhY2g5SEMvbDExSFJ1Ly8zUk54Yk9LZkpJRnVHdEVoSWt1?=
 =?utf-8?B?ZnIrTnd6RHhRV1Vsb0dqZXhkQU1MT0dxVFhxbWNjRlNmdFRnaXQ2RVI5N1lW?=
 =?utf-8?B?WUhiampCZjA2RENJN2MzcXJ0SjV1TTAyLzRRb2lFdE9SaG5xQ014L3FweVNt?=
 =?utf-8?B?QTFYMWVFRFh1bjFyQVJjUFc4MHQxK0ZZUEJHTC9sRHZOWjNva2E2ekxoR1Nr?=
 =?utf-8?B?RlVFZ0RnYisyLytCTGp0Mm0wTzJuem9PakFIL3RsR0xpWmh6eXRwWnJzM0pR?=
 =?utf-8?B?ekhLYmZzcDdOSVBhMXpvOXFsTk5ZeVEyTjJSU0Nya1lyS25zZVpKTGg2N3gr?=
 =?utf-8?B?TndxVTIrQzdOL2M1Y0RCWmhKaWVXUkxmWjJnU0R0dUR5MlBVV3hiTnZEb3c0?=
 =?utf-8?B?VE9GeUIvYmJXU1NNWWVjTURodUhlZExLTkQ1cWd0cHZWQkJVRlJDdS9YUTdL?=
 =?utf-8?B?NDNYT2lWRE9PNlB3NFVTbFBCMG1VSXd1dDNRVGh6M3VkWHI3WUtRKyt1aktZ?=
 =?utf-8?B?bDlSSnUwNThDeUppcENBS3VyNXpXU3hNR1B2VlNWSmpuOGpVaDRsRTNRWDhM?=
 =?utf-8?B?anhaUUgwV0dNNGdQT2JLWXRGajVQYnZHaTRmZ3lNRmJkQjhnVjZaeDdhcDQ2?=
 =?utf-8?B?ZTUyZzlYZWxUNVF1a09kMlNCNWszUTIyK1FOOVc1bStoTS9qVjJlUFZyMTNO?=
 =?utf-8?B?L0ttWGd4UjJKeU5ZSDIvVTBkZnd3b01wL3huR0oybWhtZEtJU2VxSDQya3gx?=
 =?utf-8?B?QUNDaiszc3dwQjJqSkVkUS9QZTNDb1YwNEUvcDUyTTJ3dkZOYXdqSnFVU0lT?=
 =?utf-8?B?bmQ5SDhZb3B4RHlEK0tCVTNicEFPMUlGU2VaaGxUL05YQk9KMWQyZklxaWVH?=
 =?utf-8?B?YmFaakRDb1ZUS2tkVk5UY3Z0K2tKWFk5cldPbXA1c0lSZlZicjJKN2NDSHAw?=
 =?utf-8?B?VWNaQkgwN1BDS2dwQ1VWRW1KQ0lzbEF0cGFkcUtoWkFZalQ5akEvcHdrY25m?=
 =?utf-8?B?anhETGduWjFpTkNzckF6bkd6SEFleHQzdWgzYjIzcTQvOEx0SXpUY3IrTnhk?=
 =?utf-8?B?cmxqNWJFcXdERzd2MWRVMnNsNDNuZVdDa2FYcmRvYnZCWStZVnd0RUYvamV2?=
 =?utf-8?B?bFY2KzZleTZJZjdvVVhpcDlkMjUwWU9FUGtib0x0My9TZlNVOUxjSjJORFov?=
 =?utf-8?B?VVhITjB3dnBDTkd1d2loQzYyT3ZWQkN1YTJ6YkNiRWhxRVpTcUR2MlpVYWxW?=
 =?utf-8?B?TWY1VnY4SHFlKzk4K2xEMnVFVWIzTEJVVHVqODZYUGxia1VVODJ0L1N2MWZK?=
 =?utf-8?B?ZXcwOTE5akFvamN6OWdoZi9vZkJydExzZzVHWmhONWJEcTJVT3JTYlc0Nkhm?=
 =?utf-8?B?bEVWNit0dkRFakVObkl0M1RNRHkwdE11cndPWGNxNllDYjRkUFU1aE14aDds?=
 =?utf-8?B?STFRQzZZOU54VVNjdzVsL2dpTVhNVEVRWXJqM0lTdjl4S0RyQ2dLR3k3NE5k?=
 =?utf-8?B?aU92elBnRXhWTnhjM0EyYTJLdjFhQWlTWTFVMjlUY1FMUnZNZmk2NFNMU1hE?=
 =?utf-8?B?cGVjaXpRaSt4ZU1VNnpLR2hGT0NRWnpLQlQrekdHVUVXUXpGRW1KaTh1L3FE?=
 =?utf-8?B?R0FZTVdXRWk1WjAzdm1OblhGeDd4TlVJZDlSRDdHVE50OVg0bWZJSkN4dXp4?=
 =?utf-8?B?aXpxR0VOcHJ4RCtxbnR4MVc1LzdpdWNJYlpja2FDRXlkcjZCclJyWFFKekdN?=
 =?utf-8?B?eWFocDdhbUNHVEZBbVRvdzROZjVrSGhxaFE2ejR6MDhXMzh2ZUdTRGkrNjBa?=
 =?utf-8?B?Qjl3NFVEd3RGVW9hYjFibGZ4OWZLVnRkTC9zVmRNRkwxQ3BOS0E2c2h2Qlgy?=
 =?utf-8?B?dzBHMDJPMkVlVFpWT0o4Sm1ZMU45UVRvWE9FNXlIWi9XRllnVm5UMHJVRW9F?=
 =?utf-8?Q?P03G64UV1FH8olA0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F52B7846810C66439ED80D02A8279113@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PPomE4G+VSQezjT7NG4yFvF2276hQKZu0YRRIBWxSWGPGd3/FL4yDz7IfnYUPFTplxgSmyiAV5fQzlDNk53hADxnE5EZIH1gR3H1cte4E1ejU+gRYVsvpyS71mhVZAZNOZcFFBIKafIlta5rqB9p5B+bhuikTeqptUvfLYC4jXeV8pmK8BVK2WmC9dp6pJals+bWfFKVqBNILY+meTnSlXkpQIseyCEsY5X09s5HbZYPDJgY5wZ3C2ziAtzKiDMkKcxYHZXuPQQBFSVcaBipPzxLZBWN3wU9YBWk1CmUCxEelTpzgUwcqvLUPctGMGe2qA4Z1jPvIQV6vmCOTsNRyA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77978aff-0bdb-43db-4ebd-08df5ae91542
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 20:22:04.0259 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g7lsXXbYM9ARrXKVSKzKFISeBeE/MEl3i2yNmJZovW6TRurE+EGJefcS6ITb1aREVUJlf5wK8v5/ds7ZAFJrdllQGzX8a6nCQir4SeugAo4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB9498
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTE1IGF0IDIwOjExICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbTG93XSBk
cm0veGU6IG1pc3NpbmcgRml4ZXMgdHJhaWxlciBmb3IgTUVESUFfVkVSIGJ1ZyBpbg0KPiDCoCB4
ZV9pcnFfZW5hYmxlX2h3ZSgpDQo+IC0tDQo+IA0KPiBjb21taXQgZmFmNDY2MTAzNzJhMDU1NDcz
YzE2NzBhMTUxOGZjMzkyNjJjMzY5Yg0KPiBBdXRob3I6IFN0dWFydCBTdW1tZXJzIDxzdHVhcnQu
c3VtbWVyc0BpbnRlbC5jb20+DQo+IA0KPiA+IGRybS94ZTogT25seSBzZXQgdXAgbWVkaWEgaW50
ZXJydXB0cyBvbiB0aGUgcHJpbWFyeSBHVCB3aGVuIG1lZGlhDQo+ID4gZXhpc3RzDQo+ID4gDQo+
ID4gTWVkaWEgY2FuIGJlIGRpc2FibGVkIHdpdGggY29uZmlnZnMgd2hpY2ggY2F1c2VzIHRoZSBt
ZWRpYSB2ZXJzaW9uDQo+ID4gdG8gc2hvdyAwLiBUaGlzIG1lZGlhIHZlcnNpb24gaXMgY2hlY2tl
ZCB3aGVuIHNldHRpbmcgdXAgdGhlDQo+ID4gaW50ZXJydXB0cw0KPiA+IGZvciBwbGF0Zm9ybXMg
dGhhdCBpbnRlZ3JhdGUgdGhlIG1lZGlhIGludG8gdGhlIHByaW1hcnkgR1QuDQo+ID4gDQo+ID4g
U3BsaXQgdGhlIEhFQ0kvR1NDRkkgKHdoaWNoIHNpdCBvbiB0aGUgcHJpbWFyeSBHVCkgb3V0IGFu
ZCBhZGQgYW4NCj4gPiBleHBsaWNpdCBub24temVybyBtZWRpYSBHTURJRCBjaGVjayBoZXJlLg0K
PiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IFN0dWFydCBTdW1tZXJzIDxzdHVhcnQuc3VtbWVyc0Bp
bnRlbC5jb20+DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gVGhpcyBmaXhlcyBhIGJ1ZyBpbiB4
ZV9pcnFfZW5hYmxlX2h3ZSgpIHdoZXJlIGEgemVybyBNRURJQV9WRVIoeGUpDQo+IHNhdGlzZmll
ZCBNRURJQV9WRVIoeGUpIDwgMTMgb24gdGhlIHByaW1hcnkgR1QgYW5kIHByb2dyYW1tZWQgbWVk
aWENCj4gaW50ZXJydXB0IHJlZ2lzdGVycyB3aXRob3V0IG1lZGlhIHByZXNlbnQuwqAgU2hvdWxk
IHRoaXMgaW5jbHVkZToNCj4gDQo+IMKgIEZpeGVzOiAzZTI5YzE0OWIzZDggKCJkcm0veGU6IFJl
cGxhY2UgeGVfZ3RfaXJxX3Bvc3RpbnN0YWxsIHdpdGgNCj4geGVfaXJxX2VuYWJsZV9od2UiKQ0K
DQpZZWFoIHRoaXMgd2FzIG15IG1pc3Rha2UuIEknbGwgcmVzdWJtaXQgd2l0aCB0aGUgZml4ZXMu
Li4NCg0KLVN0dWFydA0KDQo+IA0KDQo=
