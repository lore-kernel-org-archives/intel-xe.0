Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3B9606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 04:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+HHYZDr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5D2C10FE60;
	Thu, 10 Dec 2026 04:51:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DC5E10FE60
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 04:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796878273; x=1828414273;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=g9voPLrDnHAl3RYfkpN3kSyYubzzte+YgYYPyQ8qFfQ=;
 b=G+HHYZDrxACtdUtgw4obTqrWiOxE4c2f1AUprMp6fASNhGPkBwixEo9x
 s1RTJ0VQ+TWgBFz2FV+5JJKoa822xZxla7rnWki2xD2B2acOB5Wc+uSHK
 nIQcVP1FX5rVm/zu+Y2h4DDts/HvaoNAMT9VPqs1tdgfRpf2Gi7Awjqod
 1Hx5No/WkNZ6+UFkfd0yyFr4iy/jURlPkw9upcL+RSZ5Zw6dqPfmL9nZk
 Jk2yijQTwRPu8sYOepZeDkWmlMbCty0VcYtDz5dfXK8ee08myn9T8oGdN
 f8Cvekk+D4p6UKHUQxVUNw85HXx39bNvghBhU6HsKFcFhHTXs5EOJ5SME A==;
X-CSE-ConnectionGUID: QxjngHJHQb6sNXiAxxKLiQ==
X-CSE-MsgGUID: rqNi96g5RTinWfuYg2GVMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5943589"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5943589"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:51:12 -0800
X-CSE-ConnectionGUID: znlj/pKLSxSUsmbsdR3+HA==
X-CSE-MsgGUID: oLnA+J4iT5mNuntjiCQbsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15359746"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:51:12 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org
Subject: [PATCH] drm/xe: Expose realtime exec queue priority to user space
Date: Wed,  9 Dec 2026 20:51:07 -0800
Message-Id: <20261210045107.556129-1-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename XE_EXEC_QUEUE_PRIORITY_KERNEL to XE_EXEC_QUEUE_PRIORITY_REALTIME
and allow user space with CAP_SYS_NICE to set it as an exec queue
priority (GUC_CLIENT_PRIORITY_KMD_HIGH), matching the existing gating
for XE_EXEC_QUEUE_PRIORITY_HIGH. The new name better reflects its
meaning now that it is no longer reserved for the kernel.

Exposing this is safe from a priority inversion point of view: the only
kernel queue that runs at this priority is the USM migrate queue, which
submits to a dedicated, reserved paging copy engine that is not exposed
to user space. User queues at this priority
therefore never compete with KMD submissions.

DRM_XE_QUERY_CONFIG_MAX_EXEC_QUEUE_PRIORITY now reports 3 for
CAP_SYS_NICE callers, so user space can discover the new level.

Signed-off-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c       | 8 ++++----
 drivers/gpu/drm/xe/xe_exec_queue_types.h | 2 +-
 drivers/gpu/drm/xe/xe_guc_submit.c       | 2 +-
 include/uapi/drm/xe_drm.h                | 3 ++-
 4 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index b1a8ef66ea47..5fdf56001979 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -242,7 +242,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 				hwe->eclass->sched_props.job_timeout_ms;
 	if (q->flags & EXEC_QUEUE_FLAG_KERNEL &&
 	    q->flags & EXEC_QUEUE_FLAG_HIGH_PRIORITY)
-		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_KERNEL;
+		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_REALTIME;
 	else
 		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
 
@@ -784,19 +784,19 @@ struct xe_exec_queue *xe_exec_queue_lookup(struct xe_file *xef, u32 id)
  *
  * Returns the maximum priority level that can be assigned to an exec queues.
  *
- * Return: Maximum priority level (HIGH if CAP_SYS_NICE, NORMAL otherwise)
+ * Return: Maximum priority level (REALTIME if CAP_SYS_NICE, NORMAL otherwise)
  */
 enum xe_exec_queue_priority
 xe_exec_queue_device_get_max_priority(struct xe_device *xe)
 {
-	return capable(CAP_SYS_NICE) ? XE_EXEC_QUEUE_PRIORITY_HIGH :
+	return capable(CAP_SYS_NICE) ? XE_EXEC_QUEUE_PRIORITY_REALTIME :
 				       XE_EXEC_QUEUE_PRIORITY_NORMAL;
 }
 
 static int exec_queue_set_priority(struct xe_device *xe, struct xe_exec_queue *q,
 				   u64 value)
 {
-	if (XE_IOCTL_DBG(xe, value > XE_EXEC_QUEUE_PRIORITY_HIGH))
+	if (XE_IOCTL_DBG(xe, value > XE_EXEC_QUEUE_PRIORITY_REALTIME))
 		return -EINVAL;
 
 	if (XE_IOCTL_DBG(xe, value > xe_exec_queue_device_get_max_priority(xe)))
diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
index 44a41ddc7a05..cd68e17f43bb 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
+++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
@@ -27,7 +27,7 @@ enum xe_exec_queue_priority {
 	XE_EXEC_QUEUE_PRIORITY_LOW = 0,
 	XE_EXEC_QUEUE_PRIORITY_NORMAL,
 	XE_EXEC_QUEUE_PRIORITY_HIGH,
-	XE_EXEC_QUEUE_PRIORITY_KERNEL,
+	XE_EXEC_QUEUE_PRIORITY_REALTIME,
 
 	XE_EXEC_QUEUE_PRIORITY_COUNT
 };
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..ff9d8bb1b733 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -514,7 +514,7 @@ static const int xe_exec_queue_prio_to_guc[] = {
 	[XE_EXEC_QUEUE_PRIORITY_LOW] = GUC_CLIENT_PRIORITY_NORMAL,
 	[XE_EXEC_QUEUE_PRIORITY_NORMAL] = GUC_CLIENT_PRIORITY_KMD_NORMAL,
 	[XE_EXEC_QUEUE_PRIORITY_HIGH] = GUC_CLIENT_PRIORITY_HIGH,
-	[XE_EXEC_QUEUE_PRIORITY_KERNEL] = GUC_CLIENT_PRIORITY_KMD_HIGH,
+	[XE_EXEC_QUEUE_PRIORITY_REALTIME] = GUC_CLIENT_PRIORITY_KMD_HIGH,
 };
 
 static void init_policies(struct xe_guc *guc, struct xe_exec_queue *q)
diff --git a/include/uapi/drm/xe_drm.h b/include/uapi/drm/xe_drm.h
index 578f0c1eb43e..c96961a90b19 100644
--- a/include/uapi/drm/xe_drm.h
+++ b/include/uapi/drm/xe_drm.h
@@ -1362,7 +1362,8 @@ struct drm_xe_vm_get_property {
  * generic &struct drm_xe_ext_set_property:
  *
  *  - %DRM_XE_EXEC_QUEUE_SET_PROPERTY_PRIORITY - set the queue priority.
- *    CAP_SYS_NICE is required to set a value above normal.
+ *    Valid values are 0 (low), 1 (normal, default), 2 (high) and 3
+ *    (realtime). CAP_SYS_NICE is required to set a value above normal.
  *  - %DRM_XE_EXEC_QUEUE_SET_PROPERTY_TIMESLICE - set the queue timeslice
  *    duration in microseconds.
  *  - %DRM_XE_EXEC_QUEUE_SET_PROPERTY_PXP_TYPE - set the type of PXP session
-- 
2.34.1

