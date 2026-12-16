Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86972606A327
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:31:41 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F4A71129AE;
	Wed, 16 Dec 2026 14:31:41 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E64D01129AD;
 Wed, 16 Dec 2026 14:31:40 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2930962586025322391=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_Xe=2ECI=2EBAT=3A_failure_for_Enable_GuC_log_and_debug_er?=
 =?utf-8?q?ror_state_capture_for_VF_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 14:31:40 -0000
Message-ID: <179743150093.12334.11755539244591556163@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,MPART_ALT_DIFF_COUNT,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2930962586025322391==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Enable GuC log and debug error state capture for VF (rev2)
URL   : https://patchwork.freedesktop.org/series/180547/
State : failure

== Summary ==

CI Bug Log - changes from xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4_BAT -> xe-pw-180547v2_BAT
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with xe-pw-180547v2_BAT absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in xe-pw-180547v2_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  

Participating hosts (15 -> 13)
------------------------------

  Missing    (2): bat-bmg-vm bat-ptl-vm 

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in xe-pw-180547v2_BAT:

### IGT changes ###

#### Possible regressions ####

  * igt@kms_addfb_basic@addfb25-4-tiled:
    - bat-nvls-2:         [PASS][1] -> [SKIP][2] +221 other tests skip
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_addfb_basic@addfb25-4-tiled.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_addfb_basic@addfb25-4-tiled.html

  * igt@kms_addfb_basic@unused-offsets:
    - bat-ptl-1:          [PASS][3] -> [SKIP][4] +222 other tests skip
   [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_addfb_basic@unused-offsets.html
   [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_addfb_basic@unused-offsets.html

  * igt@xe_exec_basic@twice-bindexecqueue-userptr:
    - bat-bmg-2:          [PASS][5] -> [SKIP][6] +252 other tests skip
   [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_exec_basic@twice-bindexecqueue-userptr.html
   [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_exec_basic@twice-bindexecqueue-userptr.html

  * igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:
    - bat-atsm-2:         [PASS][7] -> [FAIL][8] +7 other tests fail
   [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
   [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
    - bat-wcl-2:          [PASS][9] -> [FAIL][10] +4 other tests fail
   [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
   [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html

  * igt@xe_live_ktest@xe_dma_buf:
    - bat-bmg-2:          [PASS][11] -> [FAIL][12] +7 other tests fail
   [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_live_ktest@xe_dma_buf.html
   [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_live_ktest@xe_dma_buf.html

  * igt@xe_live_ktest@xe_dma_buf@xe_dma_buf_kunit:
    - bat-ptl-1:          [PASS][13] -> [FAIL][14] +4 other tests fail
   [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_live_ktest@xe_dma_buf@xe_dma_buf_kunit.html
   [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_live_ktest@xe_dma_buf@xe_dma_buf_kunit.html

  * igt@xe_live_ktest@xe_migrate@xe_migrate_sanity_kunit:
    - bat-nvls-2:         [PASS][15] -> [FAIL][16] +4 other tests fail
   [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_sanity_kunit.html
   [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_sanity_kunit.html

  * igt@xe_module_load@load:
    - bat-nvls-2:         [PASS][17] -> [DMESG-FAIL][18]
   [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_module_load@load.html
   [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_module_load@load.html
    - bat-atsm-2:         [PASS][19] -> [DMESG-FAIL][20]
   [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_module_load@load.html
   [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_module_load@load.html
    - bat-wcl-1:          [PASS][21] -> [ABORT][22]
   [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-1/igt@xe_module_load@load.html
   [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-1/igt@xe_module_load@load.html
    - bat-ptl-1:          [PASS][23] -> [DMESG-FAIL][24]
   [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_module_load@load.html
   [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_module_load@load.html
    - bat-wcl-2:          [PASS][25] -> [DMESG-FAIL][26]
   [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_module_load@load.html
   [26]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_module_load@load.html
    - bat-bmg-3:          [PASS][27] -> [DMESG-FAIL][28]
   [27]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_module_load@load.html
   [28]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_module_load@load.html
    - bat-adlp-7:         [PASS][29] -> [ABORT][30]
   [29]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-adlp-7/igt@xe_module_load@load.html
   [30]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-adlp-7/igt@xe_module_load@load.html
    - bat-ptl-2:          [PASS][31] -> [ABORT][32]
   [31]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-2/igt@xe_module_load@load.html
   [32]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-2/igt@xe_module_load@load.html
    - bat-bmg-2:          [PASS][33] -> [DMESG-FAIL][34]
   [33]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_module_load@load.html
   [34]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_module_load@load.html
    - bat-nvls-1:         [PASS][35] -> [ABORT][36]
   [35]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-1/igt@xe_module_load@load.html
   [36]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-1/igt@xe_module_load@load.html

  * igt@xe_query@multigpu-query-pxp-status:
    - bat-bmg-3:          [PASS][37] -> [SKIP][38] +71 other tests skip
   [37]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_query@multigpu-query-pxp-status.html
   [38]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_query@multigpu-query-pxp-status.html

  * igt@xe_sysfs_scheduler@job_timeout_ms-min-max:
    - bat-atsm-2:         [PASS][39] -> [SKIP][40] +164 other tests skip
   [39]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_sysfs_scheduler@job_timeout_ms-min-max.html
   [40]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_sysfs_scheduler@job_timeout_ms-min-max.html

  * igt@xe_vm@shared-pte-page:
    - bat-wcl-2:          [PASS][41] -> [SKIP][42] +222 other tests skip
   [41]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_vm@shared-pte-page.html
   [42]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_vm@shared-pte-page.html

  
#### Warnings ####

  * igt@kms_addfb_basic@addfb25-y-tiled-small-legacy:
    - bat-ptl-1:          [SKIP][43] ([Intel XE#5765]) -> [SKIP][44]
   [43]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
   [44]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
    - bat-bmg-2:          [SKIP][45] ([Intel XE#2233]) -> [SKIP][46]
   [45]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
   [46]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
    - bat-wcl-2:          [SKIP][47] ([Intel XE#7245]) -> [SKIP][48]
   [47]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
   [48]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
    - bat-nvls-2:         [SKIP][49] ([Intel XE#8757]) -> [SKIP][50]
   [49]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
   [50]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html

  * igt@kms_addfb_basic@addfb25-yf-tiled-legacy:
    - bat-atsm-2:         [SKIP][51] ([i915#6077]) -> [SKIP][52] +30 other tests skip
   [51]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_addfb_basic@addfb25-yf-tiled-legacy.html
   [52]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_addfb_basic@addfb25-yf-tiled-legacy.html

  * igt@kms_cursor_legacy@basic-flip-after-cursor-legacy:
    - bat-bmg-2:          [SKIP][53] ([Intel XE#2489] / [Intel XE#3419]) -> [SKIP][54] +13 other tests skip
   [53]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html
   [54]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html
    - bat-atsm-2:         [SKIP][55] ([Intel XE#1024] / [Intel XE#782] / [Intel XE#947]) -> [SKIP][56] +5 other tests skip
   [55]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html
   [56]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html

  * igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size:
    - bat-ptl-1:          [SKIP][57] ([Intel XE#5766]) -> [SKIP][58] +13 other tests skip
   [57]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size.html
   [58]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size.html

  * igt@kms_dsc@dsc-basic:
    - bat-atsm-2:         [SKIP][59] ([Intel XE#1024] / [Intel XE#784] / [Intel XE#947]) -> [SKIP][60]
   [59]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_dsc@dsc-basic.html
   [60]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_dsc@dsc-basic.html

  * igt@kms_flip@basic-flip-vs-modeset:
    - bat-bmg-2:          [SKIP][61] ([Intel XE#2482]) -> [SKIP][62] +3 other tests skip
   [61]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html
   [62]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html

  * igt@kms_flip@basic-flip-vs-wf_vblank:
    - bat-wcl-2:          [SKIP][63] ([Intel XE#7240]) -> [SKIP][64] +3 other tests skip
   [63]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_flip@basic-flip-vs-wf_vblank.html
   [64]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_flip@basic-flip-vs-wf_vblank.html
    - bat-nvls-2:         [SKIP][65] ([Intel XE#8756] / [Intel XE#8783]) -> [SKIP][66] +3 other tests skip
   [65]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_flip@basic-flip-vs-wf_vblank.html
   [66]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_flip@basic-flip-vs-wf_vblank.html

  * igt@kms_flip@basic-plain-flip:
    - bat-ptl-1:          [SKIP][67] ([Intel XE#5769]) -> [SKIP][68] +3 other tests skip
   [67]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_flip@basic-plain-flip.html
   [68]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_flip@basic-plain-flip.html

  * igt@kms_frontbuffer_tracking@basic:
    - bat-ptl-1:          [SKIP][69] ([Intel XE#5781]) -> [SKIP][70]
   [69]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_frontbuffer_tracking@basic.html
   [70]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_frontbuffer_tracking@basic.html
    - bat-bmg-2:          [SKIP][71] ([Intel XE#2434] / [Intel XE#2548] / [Intel XE#6314]) -> [SKIP][72]
   [71]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html
   [72]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html
    - bat-atsm-2:         [SKIP][73] ([Intel XE#1024] / [Intel XE#783] / [Intel XE#947]) -> [SKIP][74]
   [73]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_frontbuffer_tracking@basic.html
   [74]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_frontbuffer_tracking@basic.html
    - bat-wcl-2:          [SKIP][75] ([Intel XE#7246]) -> [SKIP][76]
   [75]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_frontbuffer_tracking@basic.html
   [76]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_frontbuffer_tracking@basic.html
    - bat-nvls-2:         [SKIP][77] ([Intel XE#8761] / [Intel XE#8773]) -> [SKIP][78]
   [77]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_frontbuffer_tracking@basic.html
   [78]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_frontbuffer_tracking@basic.html

  * igt@kms_hdmi_inject@inject-audio:
    - bat-atsm-2:         [SKIP][79] ([Intel XE#540]) -> [SKIP][80] +3 other tests skip
   [79]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_hdmi_inject@inject-audio.html
   [80]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_hdmi_inject@inject-audio.html

  * igt@kms_pipe_crc_basic@hang-read-crc:
    - bat-wcl-2:          [SKIP][81] ([Intel XE#7237]) -> [SKIP][82] +13 other tests skip
   [81]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_pipe_crc_basic@hang-read-crc.html
   [82]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_pipe_crc_basic@hang-read-crc.html

  * igt@kms_pipe_crc_basic@nonblocking-crc:
    - bat-nvls-2:         [SKIP][83] ([Intel XE#8755]) -> [SKIP][84] +13 other tests skip
   [83]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_pipe_crc_basic@nonblocking-crc.html
   [84]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_pipe_crc_basic@nonblocking-crc.html
    - bat-atsm-2:         [SKIP][85] ([Intel XE#829] / [i915#1836]) -> [SKIP][86] +6 other tests skip
   [85]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_pipe_crc_basic@nonblocking-crc.html
   [86]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_pipe_crc_basic@nonblocking-crc.html

  * igt@kms_prop_blob@basic:
    - bat-atsm-2:         [SKIP][87] ([Intel XE#780]) -> [SKIP][88]
   [87]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_prop_blob@basic.html
   [88]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_prop_blob@basic.html

  * igt@kms_psr@psr-primary-page-flip:
    - bat-atsm-2:         [SKIP][89] ([Intel XE#1024] / [Intel XE#947]) -> [SKIP][90] +6 other tests skip
   [89]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_psr@psr-primary-page-flip.html
   [90]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_psr@psr-primary-page-flip.html

  * igt@kms_psr@psr-sprite-plane-onoff:
    - bat-wcl-2:          [SKIP][91] ([Intel XE#2850]) -> [SKIP][92] +2 other tests skip
   [91]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_psr@psr-sprite-plane-onoff.html
   [92]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_psr@psr-sprite-plane-onoff.html
    - bat-nvls-2:         [SKIP][93] ([Intel XE#8758] / [Intel XE#8784]) -> [SKIP][94] +2 other tests skip
   [93]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_psr@psr-sprite-plane-onoff.html
   [94]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_psr@psr-sprite-plane-onoff.html
    - bat-bmg-2:          [SKIP][95] ([Intel XE#2234] / [Intel XE#2850]) -> [SKIP][96] +2 other tests skip
   [95]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html
   [96]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html

  * igt@xe_compute_preempt@compute-preempt:
    - bat-atsm-2:         [SKIP][97] ([Intel XE#8380]) -> [SKIP][98] +1 other test skip
   [97]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_compute_preempt@compute-preempt.html
   [98]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_compute_preempt@compute-preempt.html

  * igt@xe_evict@evict-beng-small-cm:
    - bat-ptl-1:          [SKIP][99] ([Intel XE#5764]) -> [SKIP][100] +11 other tests skip
   [99]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_evict@evict-beng-small-cm.html
   [100]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_evict@evict-beng-small-cm.html

  * igt@xe_evict@evict-small-multi-vm:
    - bat-wcl-2:          [SKIP][101] ([Intel XE#7238]) -> [SKIP][102] +11 other tests skip
   [101]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_evict@evict-small-multi-vm.html
   [102]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_evict@evict-small-multi-vm.html
    - bat-nvls-2:         [SKIP][103] ([Intel XE#8777]) -> [SKIP][104] +9 other tests skip
   [103]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_evict@evict-small-multi-vm.html
   [104]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_evict@evict-small-multi-vm.html

  * igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd:
    - bat-nvls-2:         [SKIP][105] ([Intel XE#8744]) -> [SKIP][106] +1 other test skip
   [105]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html
   [106]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html

  * igt@xe_exec_balancer@no-exec-virtual-basic:
    - bat-nvls-2:         [SKIP][107] ([Intel XE#8741]) -> [SKIP][108] +17 other tests skip
   [107]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_exec_balancer@no-exec-virtual-basic.html
   [108]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_exec_balancer@no-exec-virtual-basic.html

  * igt@xe_exec_balancer@twice-cm-virtual-rebind:
    - bat-ptl-1:          [SKIP][109] ([Intel XE#7482]) -> [SKIP][110] +17 other tests skip
   [109]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_exec_balancer@twice-cm-virtual-rebind.html
   [110]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_exec_balancer@twice-cm-virtual-rebind.html

  * igt@xe_exec_balancer@twice-virtual-userptr-rebind:
    - bat-wcl-2:          [SKIP][111] ([Intel XE#7482]) -> [SKIP][112] +17 other tests skip
   [111]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_exec_balancer@twice-virtual-userptr-rebind.html
   [112]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_exec_balancer@twice-virtual-userptr-rebind.html

  * igt@xe_exec_fault_mode@invalid-va:
    - bat-atsm-2:         [SKIP][113] ([Intel XE#8381]) -> [SKIP][114]
   [113]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_fault_mode@invalid-va.html
   [114]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_fault_mode@invalid-va.html

  * igt@xe_exec_fault_mode@twice-userptr-prefetch:
    - bat-atsm-2:         [SKIP][115] ([Intel XE#288]) -> [SKIP][116] +32 other tests skip
   [115]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_fault_mode@twice-userptr-prefetch.html
   [116]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_fault_mode@twice-userptr-prefetch.html

  * igt@xe_exec_mix_modes@exec-simple-batch-store-dma-fence:
    - bat-atsm-2:         [SKIP][117] ([Intel XE#8376]) -> [SKIP][118] +3 other tests skip
   [117]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_mix_modes@exec-simple-batch-store-dma-fence.html
   [118]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_mix_modes@exec-simple-batch-store-dma-fence.html

  * igt@xe_exec_multi_queue@many-queues-basic:
    - bat-ptl-1:          [SKIP][119] ([Intel XE#8364]) -> [SKIP][120] +13 other tests skip
   [119]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_exec_multi_queue@many-queues-basic.html
   [120]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_exec_multi_queue@many-queues-basic.html

  * igt@xe_exec_multi_queue@many-queues-basic-smem:
    - bat-nvls-2:         [SKIP][121] ([Intel XE#8377]) -> [SKIP][122] +13 other tests skip
   [121]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_exec_multi_queue@many-queues-basic-smem.html
   [122]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_exec_multi_queue@many-queues-basic-smem.html

  * igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr:
    - bat-atsm-2:         [SKIP][123] ([Intel XE#8364]) -> [SKIP][124] +13 other tests skip
   [123]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr.html
   [124]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr.html

  * igt@xe_exec_multi_queue@many-queues-userptr-invalidate:
    - bat-wcl-2:          [SKIP][125] ([Intel XE#8364]) -> [SKIP][126] +13 other tests skip
   [125]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_exec_multi_queue@many-queues-userptr-invalidate.html
   [126]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_exec_multi_queue@many-queues-userptr-invalidate.html

  * igt@xe_exec_multi_queue@priority:
    - bat-bmg-2:          [SKIP][127] ([Intel XE#8364]) -> [SKIP][128] +13 other tests skip
   [127]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_exec_multi_queue@priority.html
   [128]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_exec_multi_queue@priority.html

  * igt@xe_exec_system_allocator@twice-free:
    - bat-atsm-2:         [SKIP][129] ([Intel XE#8379]) -> [SKIP][130] +11 other tests skip
   [129]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_system_allocator@twice-free.html
   [130]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_system_allocator@twice-free.html

  * igt@xe_huc_copy@huc_copy:
    - bat-nvls-2:         [SKIP][131] ([Intel XE#8746]) -> [SKIP][132]
   [131]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_huc_copy@huc_copy.html
   [132]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_huc_copy@huc_copy.html
    - bat-atsm-2:         [SKIP][133] ([Intel XE#255]) -> [SKIP][134]
   [133]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_huc_copy@huc_copy.html
   [134]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_huc_copy@huc_copy.html

  * igt@xe_live_ktest@xe_bo:
    - bat-ptl-1:          [SKIP][135] ([Intel XE#5775]) -> [FAIL][136] +2 other tests fail
   [135]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_live_ktest@xe_bo.html
   [136]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_live_ktest@xe_bo.html
    - bat-nvls-2:         [SKIP][137] ([Intel XE#8792]) -> [FAIL][138]
   [137]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_bo.html
   [138]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_bo.html

  * igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit:
    - bat-wcl-2:          [SKIP][139] ([Intel XE#7239]) -> [FAIL][140] +2 other tests fail
   [139]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
   [140]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
    - bat-nvls-2:         [SKIP][141] ([Intel XE#8791] / [Intel XE#8792]) -> [FAIL][142]
   [141]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
   [142]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html

  * igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:
    - bat-bmg-2:          [SKIP][143] ([Intel XE#2229]) -> [FAIL][144]
   [143]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
   [144]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html

  * igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit:
    - bat-wcl-2:          [SKIP][145] ([Intel XE#9657]) -> [FAIL][146]
   [145]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
   [146]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
    - bat-nvls-2:         [SKIP][147] ([Intel XE#9657]) -> [FAIL][148]
   [147]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
   [148]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
    - bat-ptl-1:          [SKIP][149] ([Intel XE#9657]) -> [FAIL][150]
   [149]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
   [150]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html

  * igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit:
    - bat-atsm-2:         [SKIP][151] ([Intel XE#2229]) -> [FAIL][152]
   [151]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
   [152]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
    - bat-nvls-2:         [SKIP][153] ([Intel XE#8791]) -> [FAIL][154]
   [153]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
   [154]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html

  * igt@xe_mmap@vram:
    - bat-wcl-2:          [SKIP][155] ([Intel XE#7243]) -> [SKIP][156]
   [155]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_mmap@vram.html
   [156]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_mmap@vram.html
    - bat-nvls-2:         [SKIP][157] ([Intel XE#8747]) -> [SKIP][158]
   [157]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_mmap@vram.html
   [158]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_mmap@vram.html
    - bat-ptl-1:          [SKIP][159] ([Intel XE#5776]) -> [SKIP][160]
   [159]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_mmap@vram.html
   [160]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_mmap@vram.html

  * igt@xe_pat@pat-index-auto:
    - bat-atsm-2:         [SKIP][161] ([Intel XE#8434]) -> [SKIP][162]
   [161]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-auto.html
   [162]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-auto.html

  * igt@xe_pat@pat-index-xe2:
    - bat-atsm-2:         [SKIP][163] ([Intel XE#977]) -> [SKIP][164]
   [163]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-xe2.html
   [164]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-xe2.html

  * igt@xe_pat@pat-index-xehpc:
    - bat-bmg-2:          [SKIP][165] ([Intel XE#1420] / [Intel XE#7590]) -> [SKIP][166]
   [165]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html
   [166]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html
    - bat-atsm-2:         [SKIP][167] ([Intel XE#2838] / [Intel XE#979]) -> [SKIP][168]
   [167]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-xehpc.html
   [168]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-xehpc.html
    - bat-wcl-2:          [SKIP][169] ([Intel XE#7247] / [Intel XE#7590]) -> [SKIP][170]
   [169]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_pat@pat-index-xehpc.html
   [170]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_pat@pat-index-xehpc.html
    - bat-nvls-2:         [SKIP][171] ([Intel XE#8748]) -> [SKIP][172]
   [171]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_pat@pat-index-xehpc.html
   [172]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_pat@pat-index-xehpc.html
    - bat-ptl-1:          [SKIP][173] ([Intel XE#5777] / [Intel XE#7590]) -> [SKIP][174]
   [173]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_pat@pat-index-xehpc.html
   [174]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_pat@pat-index-xehpc.html

  * igt@xe_pat@pat-index-xelp:
    - bat-bmg-2:          [SKIP][175] ([Intel XE#2245] / [Intel XE#7590]) -> [SKIP][176]
   [175]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_pat@pat-index-xelp.html
   [176]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_pat@pat-index-xelp.html
    - bat-nvls-2:         [SKIP][177] ([Intel XE#8743]) -> [SKIP][178]
   [177]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_pat@pat-index-xelp.html
   [178]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_pat@pat-index-xelp.html
    - bat-wcl-2:          [SKIP][179] ([Intel XE#7242] / [Intel XE#7590]) -> [SKIP][180]
   [179]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_pat@pat-index-xelp.html
   [180]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_pat@pat-index-xelp.html
    - bat-ptl-1:          [SKIP][181] ([Intel XE#5771] / [Intel XE#7590]) -> [SKIP][182]
   [181]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_pat@pat-index-xelp.html
   [182]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_pat@pat-index-xelp.html

  * igt@xe_pat@pat-index-xelpg:
    - bat-ptl-1:          [SKIP][183] ([Intel XE#5780] / [Intel XE#7590]) -> [SKIP][184]
   [183]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_pat@pat-index-xelpg.html
   [184]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_pat@pat-index-xelpg.html
    - bat-bmg-2:          [SKIP][185] ([Intel XE#2236] / [Intel XE#7590]) -> [SKIP][186]
   [185]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html
   [186]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html
    - bat-atsm-2:         [SKIP][187] ([Intel XE#979]) -> [SKIP][188]
   [187]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-xelpg.html
   [188]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-xelpg.html
    - bat-wcl-2:          [SKIP][189] ([Intel XE#7248] / [Intel XE#7590]) -> [SKIP][190]
   [189]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_pat@pat-index-xelpg.html
   [190]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_pat@pat-index-xelpg.html
    - bat-nvls-2:         [SKIP][191] ([Intel XE#8745]) -> [SKIP][192]
   [191]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_pat@pat-index-xelpg.html
   [192]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_pat@pat-index-xelpg.html

  
Known issues
------------

  Here are the changes found in xe-pw-180547v2_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-2:          [PASS][193] -> [SKIP][194] ([Intel XE#8749])
   [193]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
   [194]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html

  * igt@xe_module_load@load:
    - bat-bmg-1:          [PASS][195] -> [ABORT][196] ([Intel XE#9149])
   [195]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-1/igt@xe_module_load@load.html
   [196]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-1/igt@xe_module_load@load.html

  * igt@xe_multigpu_svm@mgpu-latency-prefetch:
    - bat-bmg-3:          [PASS][197] -> [SKIP][198] ([Intel XE#6964]) +20 other tests skip
   [197]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_multigpu_svm@mgpu-latency-prefetch.html
   [198]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_multigpu_svm@mgpu-latency-prefetch.html

  * igt@xe_peer2peer@read:
    - bat-bmg-3:          [PASS][199] -> [SKIP][200] ([Intel XE#6953] / [Intel XE#7326] / [Intel XE#7353]) +1 other test skip
   [199]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_peer2peer@read.html
   [200]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_peer2peer@read.html

  
#### Warnings ####

  * igt@kms_psr@psr-sprite-plane-onoff:
    - bat-ptl-1:          [SKIP][201] ([Intel XE#1406] / [Intel XE#5778]) -> [SKIP][202] ([Intel XE#1406]) +2 other tests skip
   [201]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_psr@psr-sprite-plane-onoff.html
   [202]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_psr@psr-sprite-plane-onoff.html

  
  [Intel XE#1024]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1024
  [Intel XE#1406]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406
  [Intel XE#1420]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1420
  [Intel XE#2229]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229
  [Intel XE#2233]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2233
  [Intel XE#2234]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234
  [Intel XE#2236]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2236
  [Intel XE#2245]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2245
  [Intel XE#2434]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2434
  [Intel XE#2482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2482
  [Intel XE#2489]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2489
  [Intel XE#2548]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2548
  [Intel XE#255]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/255
  [Intel XE#2838]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2838
  [Intel XE#2850]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850
  [Intel XE#288]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/288
  [Intel XE#3419]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3419
  [Intel XE#540]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/540
  [Intel XE#5764]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764
  [Intel XE#5765]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5765
  [Intel XE#5766]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5766
  [Intel XE#5769]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5769
  [Intel XE#5771]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5771
  [Intel XE#5775]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5775
  [Intel XE#5776]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5776
  [Intel XE#5777]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5777
  [Intel XE#5778]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5778
  [Intel XE#5780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5780
  [Intel XE#5781]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5781
  [Intel XE#6314]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6314
  [Intel XE#6953]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6953
  [Intel XE#6964]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964
  [Intel XE#7237]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7237
  [Intel XE#7238]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7238
  [Intel XE#7239]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7239
  [Intel XE#7240]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7240
  [Intel XE#7242]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7242
  [Intel XE#7243]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7243
  [Intel XE#7245]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7245
  [Intel XE#7246]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7246
  [Intel XE#7247]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7247
  [Intel XE#7248]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7248
  [Intel XE#7326]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7326
  [Intel XE#7353]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7353
  [Intel XE#7482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482
  [Intel XE#7590]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590
  [Intel XE#780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/780
  [Intel XE#782]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/782
  [Intel XE#783]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/783
  [Intel XE#784]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/784
  [Intel XE#829]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/829
  [Intel XE#8364]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364
  [Intel XE#8376]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8376
  [Intel XE#8377]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8377
  [Intel XE#8379]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8379
  [Intel XE#8380]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8380
  [Intel XE#8381]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8381
  [Intel XE#8434]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8434
  [Intel XE#8741]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8741
  [Intel XE#8743]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8743
  [Intel XE#8744]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8744
  [Intel XE#8745]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8745
  [Intel XE#8746]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8746
  [Intel XE#8747]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8747
  [Intel XE#8748]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8748
  [Intel XE#8749]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8749
  [Intel XE#8755]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8755
  [Intel XE#8756]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8756
  [Intel XE#8757]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8757
  [Intel XE#8758]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8758
  [Intel XE#8761]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8761
  [Intel XE#8773]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8773
  [Intel XE#8777]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8777
  [Intel XE#8783]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8783
  [Intel XE#8784]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8784
  [Intel XE#8791]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8791
  [Intel XE#8792]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8792
  [Intel XE#9149]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9149
  [Intel XE#947]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/947
  [Intel XE#9657]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9657
  [Intel XE#977]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/977
  [Intel XE#979]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/979
  [i915#1836]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1836
  [i915#6077]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6077


Build changes
-------------

  * Linux: xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4 -> xe-pw-180547v2

  IGT_9247: 9247
  xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4: 28a7249fff28caf162c327cf5c19041dbe6945f4
  xe-pw-180547v2: 180547v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/index.html

--===============2930962586025322391==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>Enable GuC log and debug error state capture for VF (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180547/">https://patchwork.freedesktop.org/series/180547/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4_BAT -&gt; xe-pw-180547v2_BAT</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with xe-pw-180547v2_BAT absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in xe-pw-180547v2_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<h2>Participating hosts (15 -&gt; 13)</h2>
<p>Missing    (2): bat-bmg-vm bat-ptl-vm </p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in xe-pw-180547v2_BAT:</p>
<h3>IGT changes</h3>
<h4>Possible regressions</h4>
<ul>
<li>
<p>igt@kms_addfb_basic@addfb25-4-tiled:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_addfb_basic@addfb25-4-tiled.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_addfb_basic@addfb25-4-tiled.html">SKIP</a> +221 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_addfb_basic@unused-offsets:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_addfb_basic@unused-offsets.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_addfb_basic@unused-offsets.html">SKIP</a> +222 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_basic@twice-bindexecqueue-userptr:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_exec_basic@twice-bindexecqueue-userptr.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_exec_basic@twice-bindexecqueue-userptr.html">SKIP</a> +252 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html">FAIL</a> +7 other tests fail</li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html">FAIL</a> +4 other tests fail</li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_dma_buf:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_live_ktest@xe_dma_buf.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_live_ktest@xe_dma_buf.html">FAIL</a> +7 other tests fail</li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_dma_buf@xe_dma_buf_kunit:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_live_ktest@xe_dma_buf@xe_dma_buf_kunit.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_live_ktest@xe_dma_buf@xe_dma_buf_kunit.html">FAIL</a> +4 other tests fail</li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_migrate@xe_migrate_sanity_kunit:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_sanity_kunit.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_sanity_kunit.html">FAIL</a> +4 other tests fail</li>
</ul>
</li>
<li>
<p>igt@xe_module_load@load:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_module_load@load.html">DMESG-FAIL</a></li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_module_load@load.html">DMESG-FAIL</a></li>
<li>bat-wcl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-1/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-1/igt@xe_module_load@load.html">ABORT</a></li>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_module_load@load.html">DMESG-FAIL</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_module_load@load.html">DMESG-FAIL</a></li>
<li>bat-bmg-3:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_module_load@load.html">DMESG-FAIL</a></li>
<li>bat-adlp-7:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-adlp-7/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-adlp-7/igt@xe_module_load@load.html">ABORT</a></li>
<li>bat-ptl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-2/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-2/igt@xe_module_load@load.html">ABORT</a></li>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_module_load@load.html">DMESG-FAIL</a></li>
<li>bat-nvls-1:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-1/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-1/igt@xe_module_load@load.html">ABORT</a></li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-pxp-status:</p>
<ul>
<li>bat-bmg-3:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_query@multigpu-query-pxp-status.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_query@multigpu-query-pxp-status.html">SKIP</a> +71 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_sysfs_scheduler@job_timeout_ms-min-max:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_sysfs_scheduler@job_timeout_ms-min-max.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_sysfs_scheduler@job_timeout_ms-min-max.html">SKIP</a> +164 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_vm@shared-pte-page:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_vm@shared-pte-page.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_vm@shared-pte-page.html">SKIP</a> +222 other tests skip</li>
</ul>
</li>
</ul>
<h4>Warnings</h4>
<ul>
<li>
<p>igt@kms_addfb_basic@addfb25-y-tiled-small-legacy:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5765">Intel XE#5765</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a></li>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2233">Intel XE#2233</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7245">Intel XE#7245</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8757">Intel XE#8757</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@kms_addfb_basic@addfb25-yf-tiled-legacy:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_addfb_basic@addfb25-yf-tiled-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6077">i915#6077</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_addfb_basic@addfb25-yf-tiled-legacy.html">SKIP</a> +30 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@basic-flip-after-cursor-legacy:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2489">Intel XE#2489</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/3419">Intel XE#3419</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html">SKIP</a> +13 other tests skip</li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1024">Intel XE#1024</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/782">Intel XE#782</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/947">Intel XE#947</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html">SKIP</a> +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5766">Intel XE#5766</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-basic:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_dsc@dsc-basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1024">Intel XE#1024</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/784">Intel XE#784</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/947">Intel XE#947</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_dsc@dsc-basic.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@kms_flip@basic-flip-vs-modeset:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2482">Intel XE#2482</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html">SKIP</a> +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip@basic-flip-vs-wf_vblank:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_flip@basic-flip-vs-wf_vblank.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7240">Intel XE#7240</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_flip@basic-flip-vs-wf_vblank.html">SKIP</a> +3 other tests skip</li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_flip@basic-flip-vs-wf_vblank.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8756">Intel XE#8756</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8783">Intel XE#8783</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_flip@basic-flip-vs-wf_vblank.html">SKIP</a> +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip@basic-plain-flip:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_flip@basic-plain-flip.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5769">Intel XE#5769</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_flip@basic-plain-flip.html">SKIP</a> +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@basic:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_frontbuffer_tracking@basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5781">Intel XE#5781</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_frontbuffer_tracking@basic.html">SKIP</a></li>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2434">Intel XE#2434</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2548">Intel XE#2548</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/6314">Intel XE#6314</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a></li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1024">Intel XE#1024</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/783">Intel XE#783</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/947">Intel XE#947</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7246">Intel XE#7246</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8761">Intel XE#8761</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8773">Intel XE#8773</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_frontbuffer_tracking@basic.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_inject@inject-audio:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_hdmi_inject@inject-audio.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/540">Intel XE#540</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_hdmi_inject@inject-audio.html">SKIP</a> +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_crc_basic@hang-read-crc:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_pipe_crc_basic@hang-read-crc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7237">Intel XE#7237</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_pipe_crc_basic@hang-read-crc.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_crc_basic@nonblocking-crc:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_pipe_crc_basic@nonblocking-crc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8755">Intel XE#8755</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_pipe_crc_basic@nonblocking-crc.html">SKIP</a> +13 other tests skip</li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_pipe_crc_basic@nonblocking-crc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/829">Intel XE#829</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1836">i915#1836</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_pipe_crc_basic@nonblocking-crc.html">SKIP</a> +6 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_prop_blob@basic:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_prop_blob@basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/780">Intel XE#780</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_prop_blob@basic.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr-primary-page-flip:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@kms_psr@psr-primary-page-flip.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1024">Intel XE#1024</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/947">Intel XE#947</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@kms_psr@psr-primary-page-flip.html">SKIP</a> +6 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr-sprite-plane-onoff:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850">Intel XE#2850</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> +2 other tests skip</li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8758">Intel XE#8758</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8784">Intel XE#8784</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> +2 other tests skip</li>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234">Intel XE#2234</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850">Intel XE#2850</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_compute_preempt@compute-preempt:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_compute_preempt@compute-preempt.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8380">Intel XE#8380</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_compute_preempt@compute-preempt.html">SKIP</a> +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@xe_evict@evict-beng-small-cm:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_evict@evict-beng-small-cm.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764">Intel XE#5764</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_evict@evict-beng-small-cm.html">SKIP</a> +11 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_evict@evict-small-multi-vm:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_evict@evict-small-multi-vm.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7238">Intel XE#7238</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_evict@evict-small-multi-vm.html">SKIP</a> +11 other tests skip</li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_evict@evict-small-multi-vm.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8777">Intel XE#8777</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_evict@evict-small-multi-vm.html">SKIP</a> +9 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8744">Intel XE#8744</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html">SKIP</a> +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_balancer@no-exec-virtual-basic:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_exec_balancer@no-exec-virtual-basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8741">Intel XE#8741</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_exec_balancer@no-exec-virtual-basic.html">SKIP</a> +17 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_balancer@twice-cm-virtual-rebind:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_exec_balancer@twice-cm-virtual-rebind.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482">Intel XE#7482</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_exec_balancer@twice-cm-virtual-rebind.html">SKIP</a> +17 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_balancer@twice-virtual-userptr-rebind:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_exec_balancer@twice-virtual-userptr-rebind.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482">Intel XE#7482</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_exec_balancer@twice-virtual-userptr-rebind.html">SKIP</a> +17 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_fault_mode@invalid-va:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_fault_mode@invalid-va.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8381">Intel XE#8381</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_fault_mode@invalid-va.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_exec_fault_mode@twice-userptr-prefetch:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_fault_mode@twice-userptr-prefetch.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/288">Intel XE#288</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_fault_mode@twice-userptr-prefetch.html">SKIP</a> +32 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_mix_modes@exec-simple-batch-store-dma-fence:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_mix_modes@exec-simple-batch-store-dma-fence.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8376">Intel XE#8376</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_mix_modes@exec-simple-batch-store-dma-fence.html">SKIP</a> +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_multi_queue@many-queues-basic:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_exec_multi_queue@many-queues-basic.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364">Intel XE#8364</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_exec_multi_queue@many-queues-basic.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_multi_queue@many-queues-basic-smem:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_exec_multi_queue@many-queues-basic-smem.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8377">Intel XE#8377</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_exec_multi_queue@many-queues-basic-smem.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364">Intel XE#8364</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_multi_queue@many-queues-userptr-invalidate:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_exec_multi_queue@many-queues-userptr-invalidate.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364">Intel XE#8364</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_exec_multi_queue@many-queues-userptr-invalidate.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_multi_queue@priority:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_exec_multi_queue@priority.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364">Intel XE#8364</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_exec_multi_queue@priority.html">SKIP</a> +13 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_exec_system_allocator@twice-free:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_exec_system_allocator@twice-free.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8379">Intel XE#8379</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_exec_system_allocator@twice-free.html">SKIP</a> +11 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_huc_copy@huc_copy:</p>
<ul>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_huc_copy@huc_copy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8746">Intel XE#8746</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_huc_copy@huc_copy.html">SKIP</a></li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_huc_copy@huc_copy.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/255">Intel XE#255</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_huc_copy@huc_copy.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_bo:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_live_ktest@xe_bo.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5775">Intel XE#5775</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_live_ktest@xe_bo.html">FAIL</a> +2 other tests fail</li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_bo.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8792">Intel XE#8792</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_bo.html">FAIL</a></li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7239">Intel XE#7239</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html">FAIL</a> +2 other tests fail</li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8791">Intel XE#8791</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8792">Intel XE#8792</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html">FAIL</a></li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229">Intel XE#2229</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html">FAIL</a></li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9657">Intel XE#9657</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html">FAIL</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9657">Intel XE#9657</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html">FAIL</a></li>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9657">Intel XE#9657</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html">FAIL</a></li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229">Intel XE#2229</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html">FAIL</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8791">Intel XE#8791</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html">FAIL</a></li>
</ul>
</li>
<li>
<p>igt@xe_mmap@vram:</p>
<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_mmap@vram.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7243">Intel XE#7243</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_mmap@vram.html">SKIP</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_mmap@vram.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8747">Intel XE#8747</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_mmap@vram.html">SKIP</a></li>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_mmap@vram.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5776">Intel XE#5776</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_mmap@vram.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_pat@pat-index-auto:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-auto.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8434">Intel XE#8434</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-auto.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_pat@pat-index-xe2:</p>
<ul>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-xe2.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/977">Intel XE#977</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-xe2.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_pat@pat-index-xehpc:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1420">Intel XE#1420</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a></li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2838">Intel XE#2838</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/979">Intel XE#979</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7247">Intel XE#7247</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8748">Intel XE#8748</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_pat@pat-index-xehpc.html">SKIP</a></li>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_pat@pat-index-xehpc.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5777">Intel XE#5777</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_pat@pat-index-xehpc.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_pat@pat-index-xelp:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_pat@pat-index-xelp.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2245">Intel XE#2245</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_pat@pat-index-xelp.html">SKIP</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_pat@pat-index-xelp.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8743">Intel XE#8743</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_pat@pat-index-xelp.html">SKIP</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_pat@pat-index-xelp.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7242">Intel XE#7242</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_pat@pat-index-xelp.html">SKIP</a></li>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_pat@pat-index-xelp.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5771">Intel XE#5771</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_pat@pat-index-xelp.html">SKIP</a></li>
</ul>
</li>
<li>
<p>igt@xe_pat@pat-index-xelpg:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@xe_pat@pat-index-xelpg.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5780">Intel XE#5780</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@xe_pat@pat-index-xelpg.html">SKIP</a></li>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2236">Intel XE#2236</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a></li>
<li>bat-atsm-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-atsm-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/979">Intel XE#979</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-atsm-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-wcl-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7248">Intel XE#7248</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590">Intel XE#7590</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-wcl-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-nvls-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8745">Intel XE#8745</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-nvls-2/igt@xe_pat@pat-index-xelpg.html">SKIP</a></li>
</ul>
</li>
</ul>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-180547v2_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>
<p>igt@core_hotunplug@unbind-rebind:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8749">Intel XE#8749</a>)</li>
</ul>
</li>
<li>
<p>igt@xe_module_load@load:</p>
<ul>
<li>bat-bmg-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-1/igt@xe_module_load@load.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-1/igt@xe_module_load@load.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9149">Intel XE#9149</a>)</li>
</ul>
</li>
<li>
<p>igt@xe_multigpu_svm@mgpu-latency-prefetch:</p>
<ul>
<li>bat-bmg-3:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_multigpu_svm@mgpu-latency-prefetch.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_multigpu_svm@mgpu-latency-prefetch.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964">Intel XE#6964</a>) +20 other tests skip</li>
</ul>
</li>
<li>
<p>igt@xe_peer2peer@read:</p>
<ul>
<li>bat-bmg-3:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-bmg-3/igt@xe_peer2peer@read.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-bmg-3/igt@xe_peer2peer@read.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/6953">Intel XE#6953</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7326">Intel XE#7326</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7353">Intel XE#7353</a>) +1 other test skip</li>
</ul>
</li>
</ul>
<h4>Warnings</h4>
<ul>
<li>igt@kms_psr@psr-sprite-plane-onoff:<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4/bat-ptl-1/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406">Intel XE#1406</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/5778">Intel XE#5778</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180547v2/bat-ptl-1/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406">Intel XE#1406</a>) +2 other tests skip</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4 -&gt; xe-pw-180547v2</li>
</ul>
<p>IGT_9247: 9247<br />
  xe-6388-28a7249fff28caf162c327cf5c19041dbe6945f4: 28a7249fff28caf162c327cf5c19041dbe6945f4<br />
  xe-pw-180547v2: 180547v2</p>

</body>
</html>

--===============2930962586025322391==--
