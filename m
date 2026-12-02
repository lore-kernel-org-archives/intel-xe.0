Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7D5606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 23:35:27 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4500911266F;
	Wed,  2 Dec 2026 23:35:27 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85A0111266F;
 Wed,  2 Dec 2026 23:35:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/forcewake=3A_add_d?=
 =?utf-8?q?elayed_release_for_engine-cycle_queries_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Zongyao Bai" <zongyao.bai@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 02 Dec 2026 23:35:26 -0000
Message-ID: <179625452653.29772.14264517002446130319@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261202232308.917828-1-zongyao.bai@intel.com>
In-Reply-To: <20261202232308.917828-1-zongyao.bai@intel.com>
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

Series: drm/xe/forcewake: add delayed release for engine-cycle queries (rev3)
URL   : https://patchwork.freedesktop.org/series/176324/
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
commit cfd907efe51bab597e622f228aa5794d377ce0f3
Author: Zongyao Bai <zongyao.bai@intel.com>
Date:   Wed Dec 2 23:23:08 2026 +0000

    drm/xe/query: use delayed forcewake release for engine-cycle queries
    
    Engine-cycle queries are issued repeatedly by profilers such as VTune and
    PTI to correlate CPU and GPU timestamps, for example through Level Zero
    zeDeviceGetGlobalTimestamps(). Each query wakes the engine forcewake
    domain and puts it to sleep again, and waiting for both acknowledgments
    dominates the latency.
    
    Release the domain with xe_force_wake_put_delay() so that a burst of
    queries reuses the awake domain instead of waking it again. Other forcewake
    users keep releasing immediately.
    
    Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
    Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
+ /mt/dim checkpatch acd75be5933b65fbec28b648d318128a8b26593a drm-intel
01adf784786f drm/xe/forcewake: add delayed release with hysteresis
-:359: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'done' - possible side-effects?
#359: FILE: drivers/gpu/drm/xe/xe_force_wake.h:117:
+#define __xe_with_force_wake_delay(ref, fw, domains, done) \
+	for (CLASS(xe_force_wake_delay, ref)(fw, domains), *(done) = NULL; \
+	     !(done); (done) = (void *)1)

total: 0 errors, 0 warnings, 1 checks, 358 lines checked
3a5e6c8d9c3b drm/xe/forcewake: flush delayed release at power and teardown boundaries
cfd907efe51b drm/xe/query: use delayed forcewake release for engine-cycle queries


