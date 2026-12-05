Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40F0606A330
	for <intel-xe@archiver.kernel.org>; Sat,  5 Dec 2026 09:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eBU+o4dp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 585BB10E46F;
	Sat,  5 Dec 2026 09:56:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0089710E46F;
 Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796464566; x=1828000566;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=POsD34GI8jPr06j7N9aNAC/8FvGt1aOB7sMF3CYpRL4=;
 b=eBU+o4dpPzjLzT8YWBuwq/471Oq2j46U/lg4WMaIh0wplMLS26TnodpC
 hcb9L4eY5WWoemLJSc36wcBPa8qBEJ+ApaWEd11NSeu2aVcWCKDSAsIhr
 Nr7WFtFYtts11pp4qP79s/Dqnv3Sb9U0FGOgSwx16Nnu6/kiX34MFk4Y5
 P0jPd1WkuPTt7dJFJjLkS4whij/Ia3ASRXdEQMPxAJz5JzF2NF/R6GCX3
 fdgz0ZQuuy7qFYxs6+DuaUOw9iCZVX/pJ79UcFBJOqE7/LJINYYmUELJd
 LLfyIlYODU/7nVvoyEbBicAt32Me4TFPBCnpIprZ4Y941sx6edhrBTByN A==;
X-CSE-ConnectionGUID: NYVlvadoTxCwybGPY2k3RA==
X-CSE-MsgGUID: 8DATmt1CSzyStjCqwDv5OA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457047"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457047"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: t1Lt9IwpS3aE0UF5WaUcTw==
X-CSE-MsgGUID: +yQRUR/GRQ23b5k7dEOqhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169177"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZmUm-00000001m1s-4ANc;
 Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:40 +0800
From: kernel test robot <lkp@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, jani.nikula@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261205085839.7IMchyer-lkp@intel.com>
References: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 510efc2b4932f99250fd283990d633498e301ce2]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-Enable-unclaimed-register-detection-on-xe-for-pre-LNL/20261203-153053
base:   510efc2b4932f99250fd283990d633498e301ce2
patch link:    https://lore.kernel.org/r/89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula%40intel.com
patch subject: [PATCH 4/8] drm/intel-display: introduce new kernel module for Intel display
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261205/20261205085839.7IMchyer-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205085839.7IMchyer-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205085839.7IMchyer-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/i915/display/intel_vga.c:167:10: error: call to '_inb' declared with 'error' attribute: inb()) requires CONFIG_HAS_IOPORT
     167 |                 return inb(reg);
         |                        ^
   include/asm-generic/io.h:677:13: note: expanded from macro 'inb'
     677 | #define inb _inb
         |             ^
   include/asm-generic/io.h:576:14: note: expanded from macro '_inb'
     576 | #define _inb _inb
         |              ^
   drivers/gpu/drm/i915/display/intel_vga.c:167:10: note: called by function 'intel_vga_read'
>> drivers/gpu/drm/i915/display/intel_vga.c:175:3: error: call to '_outb' declared with 'error' attribute: outb() requires CONFIG_HAS_IOPORT
     175 |                 outb(val, reg);
         |                 ^
   include/asm-generic/io.h:689:14: note: expanded from macro 'outb'
     689 | #define outb _outb
         |              ^
   include/asm-generic/io.h:630:15: note: expanded from macro '_outb'
     630 | #define _outb _outb
         |               ^
   drivers/gpu/drm/i915/display/intel_vga.c:175:3: note: called by function 'intel_vga_write'
   drivers/gpu/drm/i915/display/intel_vga.c:242:2: note: inlined by function 'intel_vga_disable'
     242 |         intel_vga_write(display, VGA_SEQ_I, 0x01, mmio);
         |         ^
>> drivers/gpu/drm/i915/display/intel_vga.c:167:10: error: call to '_inb' declared with 'error' attribute: inb()) requires CONFIG_HAS_IOPORT
     167 |                 return inb(reg);
         |                        ^
   include/asm-generic/io.h:677:13: note: expanded from macro 'inb'
     677 | #define inb _inb
         |             ^
   include/asm-generic/io.h:576:14: note: expanded from macro '_inb'
     576 | #define _inb _inb
         |              ^
   drivers/gpu/drm/i915/display/intel_vga.c:167:10: note: called by function 'intel_vga_read'
   drivers/gpu/drm/i915/display/intel_vga.c:243:8: note: inlined by function 'intel_vga_disable'
     243 |         sr1 = intel_vga_read(display, VGA_SEQ_D, mmio);
         |               ^
>> drivers/gpu/drm/i915/display/intel_vga.c:175:3: error: call to '_outb' declared with 'error' attribute: outb() requires CONFIG_HAS_IOPORT
     175 |                 outb(val, reg);
         |                 ^
   include/asm-generic/io.h:689:14: note: expanded from macro 'outb'
     689 | #define outb _outb
         |              ^
   include/asm-generic/io.h:630:15: note: expanded from macro '_outb'
     630 | #define _outb _outb
         |               ^
   drivers/gpu/drm/i915/display/intel_vga.c:175:3: note: called by function 'intel_vga_write'
   drivers/gpu/drm/i915/display/intel_vga.c:245:2: note: inlined by function 'intel_vga_disable'
     245 |         intel_vga_write(display, VGA_SEQ_D, sr1, mmio);
         |         ^
>> drivers/gpu/drm/i915/display/intel_vga.c:167:10: error: call to '_inb' declared with 'error' attribute: inb()) requires CONFIG_HAS_IOPORT
     167 |                 return inb(reg);
         |                        ^
   include/asm-generic/io.h:677:13: note: expanded from macro 'inb'
     677 | #define inb _inb
         |             ^
   include/asm-generic/io.h:576:14: note: expanded from macro '_inb'
     576 | #define _inb _inb
         |              ^
   drivers/gpu/drm/i915/display/intel_vga.c:167:10: note: called by function 'intel_vga_read'
   drivers/gpu/drm/i915/display/intel_vga.c:247:8: note: inlined by function 'intel_vga_disable'
     247 |         msr = intel_vga_read(display, VGA_MIS_R, mmio);
         |               ^
>> drivers/gpu/drm/i915/display/intel_vga.c:175:3: error: call to '_outb' declared with 'error' attribute: outb() requires CONFIG_HAS_IOPORT
     175 |                 outb(val, reg);
         |                 ^
   include/asm-generic/io.h:689:14: note: expanded from macro 'outb'
     689 | #define outb _outb
         |              ^
   include/asm-generic/io.h:630:15: note: expanded from macro '_outb'
     630 | #define _outb _outb
         |               ^
   drivers/gpu/drm/i915/display/intel_vga.c:175:3: note: called by function 'intel_vga_write'
   drivers/gpu/drm/i915/display/intel_vga.c:267:2: note: inlined by function 'intel_vga_disable'
     267 |         intel_vga_write(display, VGA_MIS_W, msr, mmio);
         |         ^
   6 errors generated.


vim +167 drivers/gpu/drm/i915/display/intel_vga.c

cc6ed470caa201 Ville Syrjälä 2025-12-08  161  
3acd8cbbd738eb Ville Syrjälä 2025-12-08  162  u8 intel_vga_read(struct intel_display *display, u16 reg, bool mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  163  {
3acd8cbbd738eb Ville Syrjälä 2025-12-08  164  	if (mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  165  		return intel_de_read8(display, _MMIO(reg));
3acd8cbbd738eb Ville Syrjälä 2025-12-08  166  	else
3acd8cbbd738eb Ville Syrjälä 2025-12-08 @167  		return inb(reg);
3acd8cbbd738eb Ville Syrjälä 2025-12-08  168  }
3acd8cbbd738eb Ville Syrjälä 2025-12-08  169  
3acd8cbbd738eb Ville Syrjälä 2025-12-08  170  static void intel_vga_write(struct intel_display *display, u16 reg, u8 val, bool mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  171  {
3acd8cbbd738eb Ville Syrjälä 2025-12-08  172  	if (mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  173  		intel_de_write8(display, _MMIO(reg), val);
3acd8cbbd738eb Ville Syrjälä 2025-12-08  174  	else
3acd8cbbd738eb Ville Syrjälä 2025-12-08 @175  		outb(val, reg);
3acd8cbbd738eb Ville Syrjälä 2025-12-08  176  }
3acd8cbbd738eb Ville Syrjälä 2025-12-08  177  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
