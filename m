Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEAA606A320
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 00:39:56 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4326110EB2B;
	Wed,  2 Dec 2026 00:39:56 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37BDF10EB2B;
 Wed,  2 Dec 2026 00:39:55 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_series_starting_with_=5Bv?=
 =?utf-8?q?4=2C1/1=5D_platform/x86/intel/pmt=3A_Notify_userspace_when_crashl?=
 =?utf-8?q?ogs_complete?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "David E. Box" <david.e.box@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 02 Dec 2026 00:39:55 -0000
Message-ID: <179617199521.22245.16861958423330589997@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <cover.1796164100.git.david.e.box@linux.intel.com>
In-Reply-To: <cover.1796164100.git.david.e.box@linux.intel.com>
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

Series: series starting with [v4,1/1] platform/x86/intel/pmt: Notify userspace when crashlogs complete
URL   : https://patchwork.freedesktop.org/series/180219/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 23cf6993e0dda8c67d64d522c01094f9fd6b6eb4
Author: David E. Box <david.e.box@linux.intel.com>
Date:   Tue Dec 1 16:03:49 2026 -0800

    platform/x86/intel/pmt: Notify userspace when crashlogs complete
    
    A crashlog may already be complete when the driver binds, or it may
    complete asynchronously after a manual trigger. Userspace currently has to
    poll the status attributes to find out when data is ready.
    
    Emit a KOBJ_CHANGE uevent on the crashlog<x> device carrying
    INTEL_PMT_CRASHLOG_COMPLETE:
    
      - at probe, set to 1 if a completed crashlog is present
      - after a manual trigger, set to 1 when the capture completes, or 0
        if it has not completed within 5 seconds of polling
    
    Successfully writing 0 to trigger, clearing, rearming or disabling the
    crashlog while the trigger poll is running ends it without an event.
    
    Trigger completion is polled every 100 ms from a delayed work item on
    the freezable workqueue, so the device is not accessed during suspend.
    The probe-time check runs in probe, in the same control_mutex section
    that enables triggers for the entry, so a trigger cannot be accepted
    before it. Its status read may go through the parent's read_reg()
    callback, which client drivers may call from probe.
    
    Manual triggers are rejected with -EBUSY until probe has set up the
    entry. The work items are disabled and drained on removal.
    
    Document the uevent in the sysfs-class-intel_pmt ABI file.
    
    Signed-off-by: David E. Box <david.e.box@linux.intel.com>
+ /mt/dim checkpatch 51fc35d2a44b7a10d2cc97e229b8d2c8f737f337 drm-intel
23cf6993e0dd platform/x86/intel/pmt: Notify userspace when crashlogs complete
-:137: WARNING:STATIC_CONST_CHAR_ARRAY: char * array declaration might be better as static const
#137: FILE: drivers/platform/x86/intel/pmt/crashlog.c:294:
+	char *envp[] = {

total: 0 errors, 1 warnings, 0 checks, 275 lines checked


