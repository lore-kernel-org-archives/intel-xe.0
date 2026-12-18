Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC417606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 05:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=edY1XNiB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A81E10E9CD;
	Fri, 18 Dec 2026 05:35:13 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96FA110E72B
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 05:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797572105;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
 b=edY1XNiBROGDzyioXcCCgwSlKVCpOBisPVVdSIoMVEoIhA03Dh9061BIwdCwpFOHerfjKR
 27ZD9FQjZcj7ffzlHygTQcY11rzfLltkzw5dTUjv+Gtn1WKqm9WdgSbfVKuzO1MsJNNzlF
 3CMZR/7277zYZKara1qVuOiYfWzBuhM=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-621-l4OSKVYuMHGoMTXOo_5pUw-1; Fri, 18 Dec 2026 05:35:03 +0000
X-MC-Unique: l4OSKVYuMHGoMTXOo_5pUw-1
X-Mimecast-MFC-AGG-ID: l4OSKVYuMHGoMTXOo_5pUw_1797572102
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c157b6cb9fso57735e87.0
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 21:35:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797572102; x=1798176902;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
 b=Z+KdYqakufLtk6aKKWgR9VCK1SnSgS8lvP2LL51vqGTmBaKY66oRg+Ws5BbeBqkV3l
 m3kVmTLY/3jfGIBvrpFyyUD024MS0Z5TMwCWc1orwbxngNwucb5B+hWuFRSBVN9pLPAt
 95RZBWhCIOCx4nng11uIpvqxOCf0JbWQXmGnakofFb415mCboOpqtFIx8Ffn/kb+Tg+v
 o8u3YNrJ8YqyfhSlV0uE3jtxvvVrJLHSn5kcUaRvrwqCnmgPCiFTOtSY2RtJFV43j5w5
 EszdQ1yjCwtACbyfMYU9+N5tWxhZycRhdgYXUoa+rsPdhaqpjqCT3NFKgeplrsYAU/lO
 CWjw==
X-Forwarded-Encrypted: i=1;
 AL+hErE6DwzMfi35ac8ookIUCnYLyRle0gcWxzjUnA5Hsx/todX3jCq8yaDHl0Ucn3hQSAFvyhOrD+8YBA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHA5K/9Xy+hYWrS6cSyZQ7xjgPOJ5khXSUuCYuvlOsR4XZ1BjhE
 DrkuzMHixpOQp5eN+bxgcdTdTC1JSGeCX3kDpsRlqy20YOtO7IaMbrzxmvTni/1WDXFYgMd119T
 mog4LIY9AdG4cgLRuvzBN6Tpn4SfhoEzPfpRObglpjcUKLsFgrS0Ax6Fi+AiGCWuc5Bs=
X-Gm-Gg: AZFdTZcUe6QHCIU0cSFkYdeLBDuKlLxzM95aFm8eHy+oU8DdQfLmWslnx2V6AoUga+U
 vBdA6f6VfFEQJOZc5YEghAnI+muFH0Wi7vHFg9autseLGIqUE856aDwhqWrO+A97wXtp8BzbGRr
 CC2KMoyUTVXgk3qHZVd+oxpnWHSIaFvnhfDG2yMOUP73trYu31JEviZ/gAcm3cO0ITImgh8pPEi
 hy2w78Q22LXDi+095zIJXFJqr7etWu0gDDvd23+WR9SkvCc7gqdQqcQRedRVcH5GpdssYFRut5p
 qH2WV4NKIuDRz2Ae4/xsX0TT3p0PyYQOTN2CMTqDvF8ZlKLya/SM83AncEiuqJboH9iL0GjmhZM
 CndjXRcIdw35kdac8yG5BE3/U6aUdw6qsSswlU4Wm8sD7/nmwcdknHf3fZZEoC3Dc108RGsoMmg
 dpeuEwPomCjO3/HVA=
X-Received: by 2002:a05:6512:400a:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c55ad8e6d6mr1203686e87.61.1797572102030; 
 Thu, 17 Dec 2026 21:35:02 -0800 (PST)
X-Received: by 2002:a05:6512:400a:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c55ad8e6d6mr1203668e87.61.1797572101523; 
 Thu, 17 Dec 2026 21:35:01 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c540400246sm2202059e87.37.2026.12.17.21.35.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 21:35:00 -0800 (PST)
Message-ID: <92d6b7fb-2777-475d-a576-8619212d6cc8@redhat.com>
Date: Fri, 18 Dec 2026 07:34:59 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own MIGRATE
 invalidations
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-12-mpenttil@redhat.com>
 <sashiko-outbox-276723@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276723@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qyk5HmFFPukjzvxWw4ALzdXt5upl_i8bYjnX-Cx02vw_1797572102
X-Mimecast-Originator: redhat.com
Content-Language: en-US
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] lib/test_hmm: uninterruptible ioctl_mutex held across copies
>   and uffd
> --
> 
> commit 91351e489d4b90819a907122f344974d2d2dfbfe
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
> 
> This commit records the task running a migration in struct dmirror so
> that only that dmirror's own MMU_NOTIFY_MIGRATE invalidations are
> skipped, serializes ioctls per dmirror with a new ioctl_mutex, and maps
> the backing page for device private pages in dmirror_do_fault().
> 
>> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
>> index 545e4d39e6214..914dc212f53e2 100644
>> --- a/lib/test_hmm.c
>> +++ b/lib/test_hmm.c
> 
> [ ... ]
> 
>> @@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
>>  	cmd.cpages = 0;
>>  	cmd.faults = 0;
>>  
>> +	mutex_lock(&dmirror->ioctl_mutex);
>>  	switch (command) {
>>  	case HMM_DMIRROR_READ:
>>  		ret = dmirror_read(dmirror, &cmd);
>> @@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
>>  		ret = dmirror_read_unlocked(dmirror, &cmd, 0);
>>  		break;
>>  	default:
>> -		return -EINVAL;
>> +		ret = -EINVAL;
>>  	}
>> +	mutex_unlock(&dmirror->ioctl_mutex);
>>  	if (ret)
>>  		return ret;
> 
> [Severity: Medium]
> Can holding an uninterruptible dmirror->ioctl_mutex across the entire
> ioctl switch cause unkillable hangs or a deadlock?
> 
> dmirror_read_unlocked() passes a zero timeout to
> hmm_range_fault_unlocked_timeout(), which can wait indefinitely on a
> userfaultfd handler, and copy_from_user()/copy_to_user() in other ioctls
> can similarly stall on userfaultfd-backed memory.
> 
> While that thread holds dmirror->ioctl_mutex, any other thread calling an
> ioctl on the same fd blocks in uninterruptible sleep, cannot be killed,
> and can trigger hung-task warnings.  If the userfaultfd handler itself
> issues an ioctl on that fd, it deadlocks permanently.
> 
> Since only dmirror_migrate_to_device() sets dmirror->migrating, an
> exclusive mutex around the whole switch also unnecessarily serializes
> concurrent non-migrating ioctls on the same fd.  Using a killable
> rw_semaphore (write-locked only for migrations) or keeping the lock out
> of user copies and unbounded waits would avoid both issues.
> 


The mutex makes the skip safe: the invalidation of the one migrating
task is skipped without a sequence bump, so a concurrent migration
would overwrite the record, and a concurrent READ/WRITE could map a
page that is being migrated away and freed.

Waiters would still good to be killable, yes.
The migration ioctls fault with mmap_lock held and without
FAULT_FLAG_ALLOW_RETRY, so they never block on a userfaultfd handler.

A plain mutex keeps it simple; this test module doesn't need concurrent
ioctls on one fd.

Folded into patch 11:

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index c25fc6ded0c0..88fb231e41d4 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -1866,7 +1866,8 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
        cmd.cpages = 0;
        cmd.faults = 0;

-       mutex_lock(&dmirror->ioctl_mutex);
+       if (mutex_lock_killable(&dmirror->ioctl_mutex))
+               return -EINTR;
        switch (command) {
        case HMM_DMIRROR_READ:
                ret = dmirror_read(dmirror, &cmd);


