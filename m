Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46814606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:18:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FA7010E151;
	Fri, 11 Dec 2026 00:18:16 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA59E10E151;
 Fri, 11 Dec 2026 00:18:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Decouple_TLB_in?=
 =?utf-8?q?validations_from_GT_topology_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Brian Nguyen" <brian3.nguyen@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 00:18:14 -0000
Message-ID: <179694829469.4496.14604636604563811852@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
In-Reply-To: <20261211001041.2772922-8-brian3.nguyen@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/xe: Decouple TLB invalidations from GT topology (rev2)
URL   : https://patchwork.freedesktop.org/series/181189/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
c593932d3e7102ad0c425e48a633ca82ece28500
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 9b1cf08b98b7596135098f29696cbce59b23830e
Author: Brian Nguyen <brian3.nguyen@intel.com>
Date:   Thu Dec 10 16:10:48 2026 -0800

    drm/xe: Allow VMs to be created with their own TLB invalidations
    
    Add xe_vm_create_tlb_inval() to create a kernel VM with a given mask of
    TLB invalidations, rather than the mask of all the GTs' TLB
    invalidations used by xe_vm_create(). The TLB invalidations in the mask
    must already be registered with xe_tlb_inval_init_common().
    
    This is in preparation for a future use case; there is no in-tree user
    yet.
    
    Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
+ /mt/dim checkpatch 0147b8c90a9488056aa54a6db9f693bb82012cac drm-intel
fdbc57f37465 drm/xe: Allow TLB invalidation clients with a non-GT backend
f133e5c4ba2a drm/xe: Move the TLB invalidation timeout capture to the backend
10c8ae17fd82 drm/xe: Add a device-wide TLB invalidation list
cd742ebaf5fc drm/xe: Add per-VM TLB invalidation mask
-:225: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'id__' - possible side-effects?
#225: FILE: drivers/gpu/drm/xe/xe_vm.h:25:
+#define for_each_vm_tlb_inval(vm__, id__) \
+	for ((id__) = 0; (id__) < XE_MAX_TLB_INVAL; (id__)++) \
+		for_each_if((vm__)->tlb_inval_mask & BIT(id__))

total: 0 errors, 0 warnings, 1 checks, 191 lines checked
46e3bba27a84 drm/xe: Let the CPU bind queue hold every TLB invalidation
9b1cf08b98b7 drm/xe: Allow VMs to be created with their own TLB invalidations


