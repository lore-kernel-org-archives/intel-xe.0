Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD17606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SEf303Rq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31DF510E285;
	Mon, 30 Nov 2026 04:56:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E15910E285;
 Mon, 30 Nov 2026 04:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014558; x=1827550558;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=M/7vt+bBkQ7MUl5Z8DYWpmWCEuyp423NkeiaTnoXfd8=;
 b=SEf303RqDsGa4QoyUqCY9yWBHxDkWu61tbtByNZNuCkfoVCY8Ke7tgus
 yx2Vo7jH5tLwF5g0MYv8d8ma923wu4GWC5wJjqufeSfwi0yY8XjxFg/Lg
 7KHMqO/EcyjHFBn193w8c41Xw8tRUffYSgOB89QWwcBWwKx4zJyoZOdyd
 soi9BocCB4oEtryte1ql1gWl7oIL8fI66E5fpmz6W6nB2qbkTrjzAsi15
 tjxSYJMkFcT/0jc/FwySbhC8iHNsy0rYcXwLSVdKVtxwK6ptlPv5GXdat
 8MXFfAvbN/RvLxE5sySK6TJgmfcAX0HODqh0ZLGa5wxmIRSxx6eaVKJiM w==;
X-CSE-ConnectionGUID: w82Qz1LXR9WDF9fznUxpHg==
X-CSE-MsgGUID: hVeyKj/gSEyNBvsPNsZJdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829586"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829586"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:55:57 -0800
X-CSE-ConnectionGUID: YAHRma3pSxW+UYYFr+angw==
X-CSE-MsgGUID: U8aEIw0JSXasxSZ3HYZyZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839512"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:55:56 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>,
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
 Jani Nikula <jani.nikula@intel.com>, Imre Deak <imre.deak@intel.com>
Subject: [PATCH 00/14] drm/i915/dp: Add the MSA placement Data M/N WA
 (Wa_14027342164)
Date: Mon, 30 Nov 2026 10:02:33 +0530
Message-ID: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some old TCONs can't handle an Audio SDP followed immediately by the
MSA. On the pixel based timing generator the active data, dictated by
the Data M/N, ends before the timing generator's end of line, dictated
by the Link M/N. An SDP can be inserted in the window between the two,
right before the MSA.

Bspec 68922 avoids this by adjusting the Data M/N so that the end of
line of the data is either moved right, past the point where the MSA is
inserted, leaving no window for an SDP, or, if that leaves too little
H. Blank for the audio, moved left, leaving a gap between the Audio SDP
and the MSA. Moving it left needs the Audio Hblank Early programming
adjusted too.

This series implements the WA for 8b/10b SST streams with audio on
Xe3p (display version 35). It isn't applicable to MST, to 128b/132b, or
to split Audio SDPs.

Series structure, with the WA enabled only by the second to last patch,
so patches 1-12 have no functional changes:

  1      The WA computation, a pure function of the mode and link
  2-4    KUnit tests for it, and building them in xe
  5-6    Audio Hblank Early programming for the shifted left case,
         preceded by a rename
  7      Code move needed by patches 8 and 9
  8      Skipping the link configurations failing the WA
  9      Pruning the uncompressed modes failing the WA
  10     Code move needed by patch 11
  11     Pruning the DSC modes failing the WA
  12     Applying the WA to the Data M/N
  13     Enabling the WA on Xe3p
  14     A per-connector debugfs knob to disable the WA, for testing

Patches 7 and 10 only move code, which git diff --color-moved shows.

Design decisions:

- eDP is excluded from the WA. The Bspec doesn't exclude it, but the WA
  doesn't account for eDP specifics (a fixed link configuration, the
  compressed bpp not being lowered, MSO), and eDP panels generally don't
  support audio.

- The WA computes its own Data M with the Bspec fixed N formula, rounded
  up and accounting for the H. Active padding and the DSC symbols,
  instead of reusing the regular Data M/N computation, so that the end
  of line positions and the shifted values come from one consistent
  model. Sharing the model with the regular computation can be a
  follow-up.

- The Bspec adjusts the Data M by the SSC efficiency. That is taken as 1,
  like in the regular 8b/10b SST Data M/N computation, and marked with a
  TODO in patch 1.

- The WA result isn't monotonic in the bpp, so in the mode validation an
  uncompressed mode is valid if any pipe bpp passes the WA, and for DSC
  the minimum compressed bpp is checked first and the higher ones only
  if it fails.

- If the line ends exactly on a TU boundary, the Bspec TU counting, as we
  read it, counts the full last TU twice. In that case the WA takes the
  shift left, to be conservative. The expected result is covered by a
  KUnit test.

- For DSC streams the Audio Hblank Early start count override applies on
  top of the existing 4k DSC calculation, which is not run for DSC modes
  below 4k.

Testing:

- KUnit: 13 vectors for the WA computation, passing in the i915 build,
  with the expected values computed with a reference model of the Bspec
  formulas, not taken from hardware. The xe build compiles the same tests.
- HW, NVL-S with a Dell U2720Q: displaying a test pattern with modetest
  while playing audio with speaker-test, blanking was observed without
  the WA. Commands used:

    speaker-test -Dplughw:0,3 -c 2 -r 192000 -F S16_LE -tsine
    sudo modetest -M xe -w 717:max\ bpc:8
    modetest -M xe -s 717@200:3840x2160-60

  To toggle the WA, the connector was modeset to another mode and back to
  recompute the configuration:

    modetest -M xe -s 717@200:1920x1080-60

  The bpc is limited to 8 to widen the window between the end of the
  data and the MSA, which makes the issue easier to hit.
- HW, NVL-S with a UCD-500: verified the sequence of the SDPs and the MSA
  with and without the WA using the same commands as above. Without the WA
  the sequence was wrong (SDP|MSA) in 17 out of 44 frames, with the WA it
  was correct(MSA|SDP) in all 44 frames.

Bspec: 68922, 68943
Cc: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Imre Deak <imre.deak@intel.com>

Chaitanya Kumar Borah (14):
  drm/i915/dp: Add the MSA placement Data M/N WA computation
  drm/i915/kunit: Export the MSA placement WA Data M/N helper for
    testing
  drm/i915/kunit: Add MSA placement WA Data M/N tests
  drm/xe/kunit: Build the MSA placement WA display tests
  drm/i915/audio: Rename enable_audio_dsc_wa()
  drm/i915/audio: Program Hblank Early for the MSA WA shift left
  drm/i915/dp: Move intel_dp_has_audio() and intel_dp_port_has_audio()
    up
  drm/i915/dp: Account for the MSA WA in SST link config selection
  drm/i915/dp: Prune uncompressed modes failing the MSA WA
  drm/i915/dp: Move intel_dp_mode_valid_format() and
    intel_dp_mode_valid() down
  drm/i915/dp: Account for the MSA WA in DSC mode validation
  drm/i915/dp: Apply the MSA WA to the Data M/N
  drm/i915/display: Enable Wa_14027342164 on Xe3p
  drm/i915/dp: Add a debugfs knob to disable the MSA placement WA

 drivers/gpu/drm/i915/display/intel_audio.c    |   19 +-
 .../drm/i915/display/intel_crtc_state_dump.c  |    5 +-
 drivers/gpu/drm/i915/display/intel_display.c  |   20 +-
 .../drm/i915/display/intel_display_debugfs.c  |    5 +
 .../drm/i915/display/intel_display_types.h    |    8 +
 .../gpu/drm/i915/display/intel_display_wa.c   |    2 +-
 .../gpu/drm/i915/display/intel_display_wa.h   |    1 +
 drivers/gpu/drm/i915/display/intel_dp.c       | 1395 +++++++++++++----
 drivers/gpu/drm/i915/display/intel_dp.h       |   30 +
 drivers/gpu/drm/i915/display/tests/Makefile   |    3 +-
 .../i915/display/tests/intel_dp_msa_wa_test.c |  189 +++
 drivers/gpu/drm/xe/display/tests/Makefile     |    3 +-
 12 files changed, 1318 insertions(+), 362 deletions(-)
 create mode 100644 drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c

-- 
2.50.1

