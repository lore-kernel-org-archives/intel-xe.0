Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC8C606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 03:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGWOpRg8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEB5E10E1BA;
	Fri, 11 Dec 2026 03:52:00 +0000 (UTC)
Received: from bombadil.infradead.org (bombadil.infradead.org
 [198.137.202.133])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CBF910E1BA;
 Fri, 11 Dec 2026 03:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
 Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
 Message-ID:Sender:Reply-To:Content-ID:Content-Description;
 bh=RPZ/xlibXij/XiRnFkXm5+z17w4AJFAJcd3QAEiFNXA=; b=BGWOpRg8705lBpf4a/UZMIwQIF
 iwvPrYjv497WzQyz0m3DIyHA4RkycJ4/2BrlXKOnxj/hYY/q19U3t5u3IkFD6rwx/jr2S+BqqFQhO
 QyIr+E4Qz3Wvh8Mtdp6PSh6COWiQbHgjJWog2QmCIVVqPYQr3p9Xff6I9ohC/Oea80DZBUAEqQTcG
 8rLnCihVF9ryb5ekAmLaP3Hg+W+rUpGIjkqqgyAetM5MejQ+d5IorC9q6d/FEi1vpexJvtbHyzhFw
 bgrReSTNNfBbq+apdKTceW8nQNcRtM+c0bymo7AXf/CFatOVOreYRfVcPO08JA8I7ZMrkNNfhnOwp
 6ss6bSGQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
 by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xbrfl-0000000HDWS-0SRq; Fri, 11 Dec 2026 03:51:53 +0000
Message-ID: <99fa8698-dd8a-4f3d-818d-829f54936aa6@infradead.org>
Date: Thu, 10 Dec 2026 19:51:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: patches@lists.linux.dev, Anshuman Gupta <anshuman.gupta@intel.com>,
 Badal Nilawar <badal.nilawar@intel.com>, Uma Shankar
 <uma.shankar@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org
References: <20261204200709.1834690-1-rdunlap@infradead.org>
 <axtuYoGfWc8pETr_@intel.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <axtuYoGfWc8pETr_@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 7:30 PM, Rodrigo Vivi wrote:
> On Fri, Dec 04, 2026 at 12:07:08PM -0800, Randy Dunlap wrote:
>> Make a proper list of the alert reasons so that they are presented
>> correctly instead of being merged into one line (for "Firmware
>> Download" thru the end of the list).
>>
>> Fixes: a7203f33910e ("drm/xe/i2c: Expose AMC alert reason through sysfs")
>> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261203160326.de2YUA8C-lkp@intel.com/

Yeah, that report came after I found the warning on my own.
Anyway.

> and pushed to drm-xe-next.
> 
> Thank you
> 
>> ---
>> Cc: Anshuman Gupta <anshuman.gupta@intel.com>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>> Cc: Uma Shankar <uma.shankar@intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Cc: intel-gfx@lists.freedesktop.org
>> Cc: intel-xe@lists.freedesktop.org
>> Cc: Jonathan Corbet <corbet@lwn.net>
>> Cc: Shuah Khan <skhan@linuxfoundation.org>
>> Cc: linux-doc@vger.kernel.org
>>
>>  Documentation/ABI/testing/sysfs-driver-intel-xe-amc |   14 +++++-----
>>  1 file changed, 7 insertions(+), 7 deletions(-)
>>
>> --- linux-next-20261204.orig/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
>> +++ linux-next-20261204/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
>> @@ -13,12 +13,12 @@ Description:
>>  		Read returns a single line containing one of the following
>>  		alert reasons:
>>  
>> -			"none"
>> +			- "none"
>>  				No AMC alert has been received
>> -			"unknown"
>> +			- "unknown"
>>  				AMC alert received but with unknown reason
>> -			"Firmware Download"
>> -			"Thermal Trip"
>> -			"OOB Request"
>> -			"OOB Reset"
>> -			"Catastrophic"
>> +			- "Firmware Download"
>> +			- "Thermal Trip"
>> +			- "OOB Request"
>> +			- "OOB Reset"
>> +			- "Catastrophic"
> 

-- 
~Randy

