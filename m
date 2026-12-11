Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0BC606A33A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuZBkyU5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 739991132EE;
	Fri, 11 Dec 2026 10:22:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B43F910E1D7
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796984549; x=1828520549;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=pB+UGBpec/S8aCkNiuXCWtYscvOwyVpH/Bip34d1Vu0=;
 b=QuZBkyU5NUwurdkN1g8Do7V3bcsJaV44939gFYGBzjUrM8dIx5lcpa+P
 XF6riDRYjVARYv34ZvlSc308FK317bMCtEjdQkW+KKA27fyWq4wIXPB6z
 +rGgq+BUeX5B4QzjBzJr2OMlllEFpNzg0DTy6NoGimKcL4FFvaNy92ZCK
 9PVVrkS+e/wwwXH5rldQknKB7X6tJU/mGdxOybEi5NLY/wac03avYILCY
 1SkMXSvCyicKIeSw4LHOWlpcd4ZbBof8pwCQ2JI8w41Wg+6xUzRC/hFp/
 9L0azl5Wqt3iXemBYgBR1uhZP4PlfB9DmG4iUp1hS9I/dq2CYYQK9nx9A Q==;
X-CSE-ConnectionGUID: G1Z8hvxtTiGz+ICkExTM5g==
X-CSE-MsgGUID: UQo/kXw4TS2FXjqNhtQOIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6121415"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6121415"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:22:26 -0800
X-CSE-ConnectionGUID: ST+Ucvz6SR+8em5QsvzLZQ==
X-CSE-MsgGUID: m4wwt4KoRqedbJhQx7NRsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7329440"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:22:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:22:24 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 02:22:24 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.54) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:22:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NLqzLBTLYa8hWuUTfwaLwvp+YLCxNoATU4gFmISuIXVKJwBMU5ALxccQw44YNRKxbUQNJ6isw8M/mwhW6zO1ze8BD/DpGMQhOevuw0ovvy+4YBakg6xYSlmuVFkDhFPBVqaZwNDmzUT6YcffVgTEicfOIoOgvjjVweTl0CpTSa0ympkUFQiPoED4yVZNhOFXqiuOE5O8pEAaSjeI0Uq7UWGH1wwEnMa62VOuVdbnpam2/ZGocXsDVU8PLrWXqU2g3FxutSsqOHHbXPunwmGqQ5F571HSc9KoSeP894cM/LlFzw8/Gf39BrYwh7W7DRQIrOToKYqpcrRGbUl1ubcSAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pB+UGBpec/S8aCkNiuXCWtYscvOwyVpH/Bip34d1Vu0=;
 b=jhc2zEra8nVDZfhkbTgLd1pMYE5jea2uVDvwNaWKXpOJY2+vLnGZCQT+k2WnuAa6PQ+9rqMFUQw7Q14D+XDnV5Dg/htaph6RiS3gwAD2Kg6rV+RkZ5U5lmbYl+HOJdToBd6U88P8BFEGMp8zHOwHQRvt1Av7qNh6dP0yUC5h5G2WBLiLy199RW3gQC5qqm7OE/qPTQ/HIZj5Ag8T3STETAdjGTavYp4zyEZhR4ouGA+ulZ4gZmhyNJrFl8nMuaWUAXz2gyrzlvligW8YSqdB8x9ZOqZYnIOFn5va/aXDOiZJ4TCrkJEXTZz2fB6BzSadH5tO18RWr/CtS65jSUC/og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by IA4PR11MB9419.namprd11.prod.outlook.com (2603:10b6:208:564::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 11 Dec
 2026 10:22:15 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:22:15 +0000
Message-ID: <ec1ddbc6-39e9-4ad0-897d-51c52c28c1a9@intel.com>
Date: Fri, 11 Dec 2026 15:52:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Purkait, Soham" <soham.purkait@intel.com>,
 <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
 <20261211085131.2869788-5-soham.purkait@intel.com>
 <0553cba4-e8b5-46b4-bbad-2b953dad2ec8@intel.com>
 <1c4191ae-7bad-4537-801b-1f5f4637bb1c@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <1c4191ae-7bad-4537-801b-1f5f4637bb1c@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0211.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::17) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|IA4PR11MB9419:EE_
X-MS-Office365-Filtering-Correlation-Id: fd81fe35-8b9c-4cf5-2b04-08df5770a021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|261026121527099003|261102123227099003|261021121427099003|10067099003|261022113327099003|261022105027099003|261028144727099003|261026140227099003|56012099006|6133799003|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: oeCCGSWDyhZMQXetSLNO7PJX7I+5PkCnR0WlksHOFbej4er7i3wcOEowg9F7xcDzXBoiwlrINvRn4lualtkTGK65h0BFRQ3G3E8qSudkhT5lxIupytDnEqk0Chr8VGfc05tj+tBK9YsUkQ4sgMcF87VUT4SlB1IuAiptfbu+gPksKDtl5m/GwurlvAudJ4gpSHZa9MH4fSffBwlHe0NVxuuSX1wFQzWkaTZQ3rcbUhvUCNB70vAsKHnCodGobcgluaww1cBKKtsgtPP0S4DdpLjL7zqARqOwCHdwHDlutpnP6XfQ/SqXtr+Nfy2GJthN+HowMAULmiRjFsiJdvRpvpRqquOfQ1zBuQDVsaA5Y48EToka/XBmASj5bavKAjwSiNVO3AR10kAPr77GsA1NTJnP9SrLm8J8A63GrqEd286SuAUuZK4OyXRhVxYMhb33bO/ywqvf55/q9hnhEU15i1n4tpO37qhNJvvv9OYfu4a+YF2TeLeN77hyeLBsiIKmEA7pRHSq45DOFdI1pFEtC/2K/wgw4vnr8LnmdWpLAL4lLbb2r2rRwhhkwLDrY+Mlxmz03+As8kmWH7ta/HkD+pi/fu2q9h6Esaa3iORljblBre/PV/n1442CNtIcmTfuTFVWncWGvO/QO8sICxg1fM5kiaW3p5SYZAYEWOE3Wew=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261021121427099003)(10067099003)(261022113327099003)(261022105027099003)(261028144727099003)(261026140227099003)(56012099006)(6133799003)(11063799006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVdRb0VsMWNuaFdqU2hEM3Z0bFB3Nndtbk5GdnF0OW1Md1N4NmI4c3lEWFRH?=
 =?utf-8?B?Q3c0RTNUUUlUUytLV1MvTzl6MWhHM1VIcUUwQzRWWkpGS3VwYmczUGM5TEJK?=
 =?utf-8?B?Q2JLUEVLRjhIR0JRTUtEK3c0RkJtdWczc2c4SHF3djdKQmdGV29YN3dlY2do?=
 =?utf-8?B?NVMxbkNOdTI0TFdtcHgvbmVFSkl1VGVFNmZNSU5vYk9WZzBrL2VnM3BCTVNN?=
 =?utf-8?B?Z2p1enFNZVVaWDhjd2EwbmtoSk1ZRmhVaWlRY2VzWFF2UTluSWpYSUJLQ2RR?=
 =?utf-8?B?cXdCZlJCY1daWWw0dnRpNTF3ZVphQ3laSHlLNENxYWVUR3huU2Z3ZHFINURu?=
 =?utf-8?B?dEF2TEQwRkw1Q29YUzhwNzRTcHdVbVIrSkpNUVZ3QXN0cUZCWUw0cWttU0Fv?=
 =?utf-8?B?Q0llc08yNDRJZDBjQnZZUUVIdTkyTXk4OW5ZM1cycGMxMlduQ0p4STZLL0xD?=
 =?utf-8?B?Wm1VNStLU25zUFFETFdod0duMHRwZjFoVFJVc1lhbWtBcXovbTNGYXUwVmtv?=
 =?utf-8?B?Wk5zN2tlVVBKdTVNMWNuV0RZTEtwekxSMHNtUU5CUU9kZzF0VEs2YTNma3Ft?=
 =?utf-8?B?V1dXY3pTeDZRUkFqaTFZNVhyR1l5YVpyd2IzSHNxKy9DSmdhQU8ybXljQWxo?=
 =?utf-8?B?M2t3MUhMNmRPV0Rwa1ptd3JJNEEzZEVsNmNyaUttVVZWU2drUzlvWXpaaEtl?=
 =?utf-8?B?SENBcUY5ejFVaUVNMyttSUgvM3p0aXNDeE9ienN5bndNRTFMMG1Db0VBeUZV?=
 =?utf-8?B?b0J1V05WeXdncGJFQ1BXZ0xteXp0dWt2dTJFS1JvUU9GN3FQa2ZaSjg2am5u?=
 =?utf-8?B?SVJKTDczV2lDOUgrZ20wOU00eGc4cHhPTkxoMHRqV0VJUzdPSUMwbmV6SXBB?=
 =?utf-8?B?L3dLL0h6OFpVZUxaOVBQYy9BSGd5cFlvZkpHSTJZYXphTFlLMy8zNGdjTFh6?=
 =?utf-8?B?RXM5YUE1U21vRjRPR3ZQTWhFSjVUVUQxQ3JHTFJCL3Q0MWlYRzU2Z3hvNGtB?=
 =?utf-8?B?eU1SZjExbzd2RythTVIvRkdxS1doRXBwcVlHbVpzanBhVWt6cmFFWmJibkw2?=
 =?utf-8?B?VWROOGt5RTVDVDE1STZpbXF4L2hoL1AyZng0SFVkOUhMVmZVWkxBMmc0NFFJ?=
 =?utf-8?B?SW9qMUlzWnlxbW5NVys3SEw3bTZVTncvUmkwTkJsbG1xdnJiTlJKK29TQk5v?=
 =?utf-8?B?ejU0WFplTisxaENQQVRraTErYW05UGdlVnNyUHRIWWlGR0lwT1lJaEdrYTUz?=
 =?utf-8?B?MmJqTkVBZ1BsVVhEclEyL2g3OVk1YTV6OXhObCtHcmVZS0d2bXQ2dnVheFlr?=
 =?utf-8?B?d2FaTi9LZnMxdXZpWDFnb3YvbFJMZklESC9TbU0xMnRIeXVlbXhhL2FoYkZX?=
 =?utf-8?B?Q3h5YS9HclByWmh6cW4rR3FrOFZIYjFlUTEwclpZblhSeFQ2SmxOeUYwK2xO?=
 =?utf-8?B?K1JHVXNPV0E4ZDNPKzdZZStydUVtcmNvTGZBT0Z1bjVyV0NxTFJxc0UrZFhm?=
 =?utf-8?B?clF4K3lBOUJhY2tESWZnNXJFWVNvYk54R3JhWG54SjA1UVFtT3h5azhRWXpM?=
 =?utf-8?B?WmtiUnkvOUw3Q3ZadVkvTGNjTGlXa0pqaXZuaWZFWVJKaE0xNVBQRjIvdVZU?=
 =?utf-8?B?ekk3TUMycW5JRXZuK0pQRVFFaE53SndUTnlJcE1nMTdqTy9RMS9uVmRITWE4?=
 =?utf-8?B?M0FwTUpRdzRCdThsUThRRjJrYXdWS29kUlZtVTE4N29iR1RTcTgwN2VLZGtE?=
 =?utf-8?B?WEp1TytmZjVZSjU1YjBiWVlwNENZSTdQMThNNjJkcnQ5M3pIcjRwQzJRM09O?=
 =?utf-8?B?aE5LbDhYcE9nYkJCQ09XMCtlNk1tTm1lNklWdFVvTXFOazA2MDQ5WGNPbDQ2?=
 =?utf-8?B?V0plYnc3YUxNbXFnWStPUGplWkRyTHFqdUJKYmxMeTdDVjVxT3VDaGFjZWZy?=
 =?utf-8?B?S2RIMnpQY0lJYWJxUzFSM3hGd3A0L3ZXZlNIMmd1TjBjT0JVZnZJMVQvM1VJ?=
 =?utf-8?B?ak4zajdSc1RZYWQzVDlubWFCS05CT04raTh3eExxRVRmTmhUZnBiWFlQTStZ?=
 =?utf-8?B?SElKQ0k4SmFYbnNZd0pFejROUEwzUWw3RFdqeXltQThSOWo1b013TmxVbFZP?=
 =?utf-8?B?ZVRsT2R4Z1Z6MG9sS0V0NXlvK20zd29VMjhRUWxiYnFTZy9sVEpYQmVLZjJu?=
 =?utf-8?B?c1V0aG9ERDlPQU5SOHRhZjY3bk5RejVvakd2Y3pGV0h2cWdTNllIZCtWSENO?=
 =?utf-8?B?VWppMFREVlNjUkZCM2VTcVdyQzhPUGpsU05sOEJrMkRST2ZJMXp3cXBYTnhr?=
 =?utf-8?B?MlQ1cDh1NmhBUzZweFk5WlVZNUhnS1pRNjd1aGVPVlFLRHlwMFJ2R3VjVElG?=
 =?utf-8?Q?IolL/Ekc7nDZdpOc=3D?=
X-Exchange-RoutingPolicyChecked: Ire1Qb49XJJSXg+fwttMo3DFaIj12jm9nskI4Quh19MElbCu4JtKS0/CU2A4EjqISIR0lugD3Sgxa3bi40IYW4Bmcf8Torbc2nrJna75xDQJG6BYBqkA+v0e0K1UCi7ABnOW+h0FZiOy/cuhchAMjRQsGfxZvg9UIo7MWfxgohP4yX3XkA2m4XLW18bBnfmK2XjzgLgPkI/YR+dc051voBun+M8TbMuM8RQORnRcaSfFK7fst3BDcxVXae4W0MMJRtFikKk8SgNM60yiWexBSKNhtWgonQ8rHmLcy91nTPIRoNQX5y4kSF5bJPvIJEvY2wyY27raRyqm4pSkxnSMVQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: fd81fe35-8b9c-4cf5-2b04-08df5770a021
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:22:14.8006 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RO+SBWDUNGiXGo6tXsEe4eZT6DSn5EkJIGeNwGBGugDdTVdK6G19Rltz3oLK57Tmrwple6CcuU0OpwWY8vdAz8mZoztgJevBzBrH52us+Wg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9419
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


On 11-12-2026 03:31 pm, Purkait, Soham wrote:
>
> On 11-12-2026 14:48, Mallesh, Koujalagi wrote:
>>
>> On 11-12-2026 02:21 pm, Soham Purkait wrote:
>>> When a page offline request is sent to the firmware, it response with
>>> INSUFFICIENT_RESOURCES if its offline list in flash is full and 
>>> cannot hold
>>> any more pages.
>>>
>>> Wedge the device with an unknown recovery method in this case, as
>>> manual intervention is required.
>>>
>>> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
>>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>>> ---
>>> v1:
>>>   - Add consistent dmesg. (Riana)
>>> v2:
>>>   - Rebased.
>>>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
>>> v3:
>>>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
>>> v4:
>>>   - Use sw sigid (SYSCTRL).
>>> ---
>>> ---
>>>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>>>   1 file changed, 8 insertions(+)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>> index 1f41481274f8..372bbc3ec08f 100644
>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct 
>>> xe_device *xe, struct xe_ras_error_
>>>                   DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>>>                   "Double-bit ECC error detected at sw address 
>>> 0x%llx\n",
>>>                   info->sw_address);
>>> +        /*
>>> +         * Wedge the device with UNKNOWN method in case of page 
>>> offline list full.
>>> +         */
>>> +        if (ret == -ENOSPC) {
>>> +            xe_log_err(xe, SYSCTRL, ret, "page offline list is 
>>> full\n");
>>
>> hmm, if Hardware CPER is emitted here why we need to emit software 
>> CPER as well?
> This is to be consistent with the probe path as the same being used 
> over there as well.

hmm, It's not about consistency, here we have hardware information 
better to emit Hardware CPER right?,

however in probe we don't have hardware information then better to emit 
Software CPER, IMO.

CC: Aravind/Badal any comments?

>>
>> In Hardware CPER, only we need to handle text message like
>>
>> const char *msg = (ret == -ENOSPC) ? "page offline list is full, sw 
>> address failed 0x%llx\n": "Double-bit ECC error detected at sw 
>> address 0x%llx\n"
>>
>> Any better solution welcome!
>>
>>> +            xe_wedge_declare(xe, 0);
>> nit: Please pass DRM_WEDGE_RECOVERY_NONE.
Bit confused! Why we see difference in DRM_WEDGE_RECOVERY_NONE i.e 
BIT(0) and 0?
> Defined macros are for defined methods, which is the opposite of 
> 'unknown'.
> drm_dev_wedged_event() doc already explains this.
Sure! let me check.
>
> cc: raag.jadav@intel.com
>
> Regards,
> Soham
>
>>> +            return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>>> +        }
>>>           /*
>>>            * Wedge the device with a bus reset for errors that 
>>> require SBR to recover.
>>>            * TODO: Trigger SBR using pci_reset_bus
