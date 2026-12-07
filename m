Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147BA606A335
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bZQyr8/j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB6C610EAF5;
	Mon,  7 Dec 2026 22:36:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7D1810E2BE
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796682966; x=1828218966;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=qnXXU7OBOBERXkbL+tKImntPkb6nzOyH10J1sD65sfk=;
 b=bZQyr8/jVDfvLS/4j6aZw3433BrWC7qPd8W+wnKfs8jUViqSaVrqYV7m
 mt6699P2F6qt3OOBsszLP7rGS1wvEI7NU5He9LzYLFxbVL9V+5fOQQn+n
 A4BQ/4mrmMXDvm1bvyK5yZQvlc2e3IFHqXOu5Ji79CubYKEOz6OAjMmyR
 N7s32zlHDevvxnQeDOulSuf3rEguYdpyNRp0qjewK/sdsHBZK4SUqOaVx
 hcc4dUGHr9eGnsOcw6ApHBb0O1JFY0Wqo5Y3YoMeSHNFr2hLWol+pEU8h
 m1ORFq6Qn/2efA6tDaptMIhMThhtrwsJLLVv/7/8pQ3EFj0eyOWGuJ9Sh A==;
X-CSE-ConnectionGUID: crydQEdJSVSb4nEjxxNe2A==
X-CSE-MsgGUID: X+0QzfT9THyKYzCYddNhLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528283"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528283"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:36:05 -0800
X-CSE-ConnectionGUID: OdnySxkgRzuMYQhvMVYCjQ==
X-CSE-MsgGUID: 0NMzI2p0TCaOTKEkykjQow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15065448"
Received: from dut4459arlhx.fm.intel.com ([10.105.8.213])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:36:05 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com,
 gustavo.sousa@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com,
 Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 0/7] Add new debug infrastructure for configfs
Date: Mon,  7 Dec 2026 22:36:01 +0000
Message-ID: <20261207223603.74942-9-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new configfs debug group. The intent of this structure is
to allow us to separate ABI facing configfs entries from those
which are purely for debug purposes. And it allows us more flexibility
in how we define those parameters used for debug.

Add a new infrastructure to this debug configfs group that lets us
easily define the parameters in a quick list. This is primarily
useful for simple, single-type parameters such as enable/disable
features or simple values passed. For more complex parameters,
we will still need to define these separately.

Pull the GuC target related changes from [1] to fit within
this new structure and add a new definition for guc_log_level
on top of the existing module parameter (to ensure we aren't
impacting existing users of the module parameter).

Note that the debug parameters here are all to be used "at your
own risk". Without having in depth knowledge of how these impact
the software and hardware, there could be unforeseen consequences
of setting them.

I know we have a few other module parameters that could migrate here,
but I didn't want to overload this series too much, so the focus for
now is on the existing configfs entries and demonstrating the new
structures with the GuC log level and target parameters.

I used GitHub Copilot with Claude pretty extensively through the
process here. Happy to answer any questions around this.

I also decided to drop John Harrison from the NPK patch. It has
been modified quite a bit from the original, but more importantly
John is no longer with Intel and that email address isn't available
any more. If it makes a difference here, John and I had both separately
implemented this same change at different occasions for debug. The
one I used to start that initial series was cherry-picked from his
latest variant.

v2:
 - In this second revision I did confirm that the guc_log_level
   module parameter is taking precedence over the configfs parameter
   and ensured the other parameters seem to be autogenerating and
   working as expected.
 - I tried to address all the review feedback from the first
   revision, [2].
 - I also did another pass on the sorting since there were a few
   discrepancies I noticed in the first revision. I kept Gustavo's
   R-B on that one, but would like an ack before merging at least
   to confirm the patch is sane.
 - And finally I moved the getter functions into the X-macro
   generators so we can autogenerate more of the similar functions
   between the different parameters in that debug param list.
v3:
 - Address a couple of comments from Sashiko around GuC log level
   input checking and proper guard implementation.
v4:
 - More review feedback from Sashiko addressed...
v5:
 - Move the goto to a return (more Sashiko feedback) in the GuC
   log level setter before moving to the X-macro solution.
v6:
 - Make the autogenerated X-macro function names more specific to
   avoid naming collisions (Sashiko again).
v7:
 - Fix the couple of pre-existing bugs called out by Sashiko in
   the prior rev...
 - Make CONFIGFS_FS a required config for xe to avoid issues with
   stale values in the fallback getters.
 - Renamed disable_vram_page_offline to enable_vram_page_offline
   for a more consistent naming scheme (this was a new configfs
   entry added since the prior rev).
 - Converted survivability_mode to a u8 bitmap to allow for
   extendability in the future. Only bit 0 is defined, so the behavior
   should be the same.
 - Added an enable_media module parameter at the end of the series.
   gt_types_allowed is debug-only, so this gives production builds a
   supported way to leave the media GT alone. The modparam takes
   precedence over configfs.
 - Adjust the sorting to be alphabetical for the documentation
   specifically (Matt)
v8:
 - Revert the CONFIGFS_FS require change from the previous rev (Matt)
 - Rebase on the latest which adds a new ulls configfs that is going
   into the production list.
 - Use Assisted-by: LLM as documented on the latest kernel.org site for
   AI attribution.
v9:
 - Fix regression in previous rev where the engine and GT type configfs
   default masks weren't set properly causing driver load to fail.
v10:
 - Rebase after merging the early already-reviewed patches.
 - Address Matt's feedback around keeping the getter/setter function
   names.

[1]: https://patchwork.freedesktop.org/series/162087/
[2]: https://patchwork.freedesktop.org/series/165879/

Stuart Summers (7):
  drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from
    xe_configfs_debug.h
  drm/xe: Move debug configfs entries to xe_configfs_debug.c
  drm/xe/guc: Add configfs support for guc_log_level
  drm/xe/guc: Add support for NPK as a GuC log target
  drm/xe: Add infrastructure for debug configfs parameters
  drm/xe: Migrate existing debug configfs entries to params
    infrastructure
  drm/xe: Taint kernel when debug configfs parameters are set

 drivers/gpu/drm/xe/Makefile                   |    3 +-
 drivers/gpu/drm/xe/abi/guc_log_abi.h          |    8 +
 drivers/gpu/drm/xe/xe_configfs.c              | 1135 +----------------
 drivers/gpu/drm/xe/xe_configfs.h              |   78 +-
 drivers/gpu/drm/xe/xe_configfs_debug.c        | 1034 +++++++++++++++
 drivers/gpu/drm/xe/xe_configfs_debug.h        |   56 +-
 drivers/gpu/drm/xe/xe_configfs_debug_params.c |  119 ++
 drivers/gpu/drm/xe/xe_configfs_debug_params.h |  172 +++
 drivers/gpu/drm/xe/xe_configfs_types.h        |   19 +-
 drivers/gpu/drm/xe/xe_defaults.h              |    5 +
 drivers/gpu/drm/xe/xe_guc.c                   |   12 +-
 drivers/gpu/drm/xe/xe_guc_ads.c               |    1 +
 drivers/gpu/drm/xe/xe_guc_log.c               |    3 +-
 drivers/gpu/drm/xe/xe_hw_engine.c             |    1 +
 drivers/gpu/drm/xe/xe_late_bind_fw.c          |    1 +
 drivers/gpu/drm/xe/xe_lrc.c                   |    1 +
 drivers/gpu/drm/xe/xe_migrate.c               |    1 +
 drivers/gpu/drm/xe/xe_pci.c                   |    1 +
 drivers/gpu/drm/xe/xe_psmi.c                  |    1 +
 drivers/gpu/drm/xe/xe_ras.c                   |    1 +
 drivers/gpu/drm/xe/xe_rtp.c                   |    1 +
 21 files changed, 1551 insertions(+), 1102 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug_params.c
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug_params.h

-- 
2.43.0

