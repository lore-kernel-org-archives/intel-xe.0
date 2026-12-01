Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8D4606A322
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qc/IQrnZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9014910E2FC;
	Tue,  1 Dec 2026 16:52:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FCF110E2FC
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796143935; x=1827679935;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=ykcUXKlh/MYa9BKBf2yQqPG6aRPILWLIQ2zdi8uXHhs=;
 b=Qc/IQrnZ33mDOZ/q3C0TSVbsE0Sa4cwsh5BBxIXBTc5frEE5MfQM1CHM
 c1BiMetKCvRfDGV7I/MSQCQCAtTQJGpoY6ifG1MQFO4Ej0r0LAiFixajg
 JvRVGZoq3NhdcVVrp+IT58t3ahcp4xXH9CVtyLk/R1VP0nw+266oPHe7x
 8fnUoWDxvWnrAzL2S9y9AfRr5IpqCg0xqbdizPenlWTn4N2JSYG8H1/zu
 TIL6j+ITBjc3YtHJKz5ldYNAQ6980X0kP1b0xAzJN/njI3TOeHK5aaxMN
 V2QFScaUJIiuOE/aDwBxnAA2hjHNc0BKYuiJb8A4n2uA4jThed9aZTIJ1 Q==;
X-CSE-ConnectionGUID: BAs9dQQRQVaXCiIoHh9ulg==
X-CSE-MsgGUID: iwSRZbTFQ4ix6vAYxJ/JFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4996966"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4996966"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:52:15 -0800
X-CSE-ConnectionGUID: DdOz3bhSRlO9QP0tqLChEg==
X-CSE-MsgGUID: r3u7pkcvSFCOLJqf/C+MAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13672356"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.245.0])
 ([10.245.245.0])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:52:13 -0800
Message-ID: <5cea6538-d18b-4ccf-972d-ebb4663d265b@intel.com>
Date: Tue, 1 Dec 2026 16:52:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/4] drm/xe: Track exec queue priority band counts for
 user VMs
To: Matthew Brost <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>
References: <20260715212854.3881683-1-matthew.brost@intel.com>
 <20260715212854.3881683-2-matthew.brost@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20260715212854.3881683-2-matthew.brost@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/07/2026 22:28, Matthew Brost wrote:
> Add a per-priority-band count (LOW/NORMAL/HIGH) of exec queues
> attached to a user VM in xe_vm_add_exec_queue()/xe_vm_remove_exec_queue(),
> protected by vm->exec_queues.lock in write mode. KERNEL priority is
> not counted since it is not possible for user exec queues.
> 
> This count is needed so a VM's private buffer objects can later be
> prioritized for eviction based on the priority userspace has assigned
> to the exec queues using that VM (i.e. work submitted at a higher
> priority band implies its buffers are more important to keep
> resident), rather than treating every VM the same.
> 
> Also move the has_ctx_tlb_inval check inside the lock in
> xe_vm_add_exec_queue() so the list add/count update is properly
> gated under the same critical section, and make
> xe_vm_remove_exec_queue() bail out early if q->xef is not set,
> rather than relying on callers to check this.
> 
> Cc: Carlos Santa <carlos.santa@intel.com>
> Cc: Ryan Neph <ryanneph@google.com>
> Assisted-by: GitHub_Copilot:claude-sonnet-5
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
