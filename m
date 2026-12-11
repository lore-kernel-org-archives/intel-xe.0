Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1AE606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 13:18:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7290E10E102;
	Fri, 11 Dec 2026 13:18:57 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C3EC10E102;
 Fri, 11 Dec 2026 13:18:56 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Split_GuC_doorbells_manag?=
 =?utf-8?q?er_into_usable_and_shareable_pools_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 13:18:56 -0000
Message-ID: <179699513643.8627.1474587708434724808@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
In-Reply-To: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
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

Series: Split GuC doorbells manager into usable and shareable pools (rev2)
URL   : https://patchwork.freedesktop.org/series/176850/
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
commit a7e67fa04b7a07f27442f3527d7eef272b099e8d
Author: Piotr Piórkowski <piotr.piorkowski@intel.com>
Date:   Fri Dec 11 13:57:48 2026 +0100

    drm/xe/pf: Explicitly use shareable GuC doorbells for VFs provisioning
    
    Switch PF VF-doorbells provisioning to explicitly reserve and release
    doorbells from the dedicated shareable pool. Note that shareable
    doorbells are now reserved starting from the end of the pool, the same
    way as GuC context IDs, leaving the lower doorbells for the PF use.
    
    Also, let's remove the legacy GuC doorbells reservation API now that all
    VFs provisioning paths use the shareable helpers.
    
    Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
    Reviewed-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
+ /mt/dim checkpatch 84809ed2c661f63bfb532ed879e882234ff70740 drm-intel
e964cbcfeaee drm/xe/guc: Split GuC doorbells manager into usable and shareable pools
0178d56abdd8 drm/xe/kunit: Extend GuC doorbells manager split-pool coverage
-:18: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#18: 
 - Rename pool size macros to describe disjoint and overlapping pools (Satya).

-:594: WARNING:LONG_LINE: line length of 106 exceeds 100 columns
#594: FILE: drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c:537:
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, DBM_TEST_DISJOINT_POOL_SIZE), 0);

-:623: WARNING:LONG_LINE: line length of 106 exceeds 100 columns
#623: FILE: drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c:566:
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, DBM_TEST_DISJOINT_POOL_SIZE), 0);

-:687: WARNING:LONG_LINE: line length of 106 exceeds 100 columns
#687: FILE: drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c:630:
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, DBM_TEST_DISJOINT_POOL_SIZE, DBM_TEST_DISJOINT_POOL_SIZE), 0);

total: 0 errors, 4 warnings, 0 checks, 881 lines checked
eabf12723f8c drm/xe/guc: Initialize GuC doorbells manager according to device mode
a7e67fa04b7a drm/xe/pf: Explicitly use shareable GuC doorbells for VFs provisioning


