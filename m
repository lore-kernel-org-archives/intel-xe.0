Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10C4606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KtvPEu5x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92A5D10E1CE;
	Thu,  3 Dec 2026 20:12:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22B9B10E1CE
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328745; x=1827864745;
 h=date:from:to:cc:subject:message-id:mime-version:
 content-transfer-encoding;
 bh=imc68sJNuJboVbOUQ8bYEBOwUpy1MVi8phPHi+7rr1Y=;
 b=KtvPEu5xpLqARVb5lUdyTRW+Ljb1CJ7PTNOgXIdJqq7YNfM9UDFX4DYP
 0eDZaHxqOLRYzs6cZpYmnIWRwlQwgshnKkb07cUHctuhmOl9HY5wiwDPD
 57Z1/QQqfROE1Y7D8b4oYkSjkR/R8w3yfrxsx/XMvFPqDBIwc108qcH41
 AdA11LH43iO7hWnSUqRnSkrVkfYOGSPtt6+plYEL46eVSzIRUDpgny+LX
 Axq53OnhRmZ87w7DCSIj2JLQ6NfAgLN4gidChk0vkE1+dlvtNReBsHejW
 asfRah0LAQXDF6+Uhu1kqQUsJGWSO1JEo+rZ/oECn233mhEajL3P6FWUV w==;
X-CSE-ConnectionGUID: 9QgYCPDxTJyJVc31dMvxvw==
X-CSE-MsgGUID: Dp0YqeY3SRqreBg0GR1EQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5350310"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5350310"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:12:25 -0800
X-CSE-ConnectionGUID: 8ni0nPTcRReYsjn6UX2ifA==
X-CSE-MsgGUID: JCyBHgPySROy1EnMc3SZIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15859972"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1)
 ([10.211.93.152])
 by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 12:12:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZDAD-000000003wA-0dUL;
 Thu, 03 Dec 2026 20:12:21 +0000
Date: Thu, 03 Dec 2026 21:12:20 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, intel-xe@lists.freedesktop.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [drm-xe:drm-xe-next 9/13] include/linux/device.h:253:33:
 warning: 'dev_attr_tjmax_fan_control_enable' defined but not used
Message-ID: <20261203210110.0FJlLE9J-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   d2d544ad2d8c0c0edc344e7f49d774c4f68dc9b1
commit: 6cd31c727241a30163081afaa736a5066d331a1e [9/13] drm/xe: Expose tjma=
x_fan_control_enable device sysfs
config: microblaze-randconfig-2000-20261203 (https://download.01.org/0day-c=
i/archive/20261203/20261203210110.0FJlLE9J-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 16.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203210110.0FJlLE9J-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203210110.0FJlLE9J-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/gpu/drm/xe/xe_device_sysfs.c:6:
>> include/linux/device.h:253:33: warning: 'dev_attr_tjmax_fan_control_enab=
le' defined but not used [-Wunused-variable]
     253 |         struct device_attribute dev_attr_##_name =3D __DEVICE_AT=
TR_RW(_name)
         |                                 ^~~~~~~~~
   drivers/gpu/drm/xe/xe_device_sysfs.c:256:8: note: in expansion of macro =
'DEVICE_ATTR_RW'
     256 | static DEVICE_ATTR_RW(tjmax_fan_control_enable);
         |        ^~~~~~~~~~~~~~
--
   In file included from xe_device_sysfs.c:6:
>> include/linux/device.h:253:33: warning: 'dev_attr_tjmax_fan_control_enab=
le' defined but not used [-Wunused-variable]
     253 |         struct device_attribute dev_attr_##_name =3D __DEVICE_AT=
TR_RW(_name)
         |                                 ^~~~~~~~~
   xe_device_sysfs.c:256:8: note: in expansion of macro 'DEVICE_ATTR_RW'
     256 | static DEVICE_ATTR_RW(tjmax_fan_control_enable);
         |        ^~~~~~~~~~~~~~


vim +/dev_attr_tjmax_fan_control_enable +253 include/linux/device.h

56e733f78c2230 Thomas Wei=C3=9Fschuh   2026-05-12  222 =20
cd00bc2ca42705 James Seo          2023-05-08  223  /**
cd00bc2ca42705 James Seo          2023-05-08  224   * DEVICE_ATTR - Define =
a device attribute.
cd00bc2ca42705 James Seo          2023-05-08  225   * @_name: Attribute nam=
e.
cd00bc2ca42705 James Seo          2023-05-08  226   * @_mode: File mode.
cd00bc2ca42705 James Seo          2023-05-08  227   * @_show: Show handler.=
 Optional, but mandatory if attribute is readable.
cd00bc2ca42705 James Seo          2023-05-08  228   * @_store: Store handle=
r. Optional, but mandatory if attribute is writable.
cd00bc2ca42705 James Seo          2023-05-08  229   *
cd00bc2ca42705 James Seo          2023-05-08  230   * Convenience macro for=
 defining a struct device_attribute.
cd00bc2ca42705 James Seo          2023-05-08  231   *
cd00bc2ca42705 James Seo          2023-05-08  232   * For example, ``DEVICE=
_ATTR(foo, 0644, foo_show, foo_store);`` expands to:
cd00bc2ca42705 James Seo          2023-05-08  233   *
cd00bc2ca42705 James Seo          2023-05-08  234   * .. code-block:: c
cd00bc2ca42705 James Seo          2023-05-08  235   *
cd00bc2ca42705 James Seo          2023-05-08  236   *	struct device_attribu=
te dev_attr_foo =3D {
cd00bc2ca42705 James Seo          2023-05-08  237   *		.attr	=3D { .name =
=3D "foo", .mode =3D 0644 },
cd00bc2ca42705 James Seo          2023-05-08  238   *		.show	=3D foo_show,
cd00bc2ca42705 James Seo          2023-05-08  239   *		.store	=3D foo_store,
cd00bc2ca42705 James Seo          2023-05-08  240   *	};
cd00bc2ca42705 James Seo          2023-05-08  241   */
a7fd67062efc5b Kay Sievers        2005-10-01  242  #define DEVICE_ATTR(_nam=
e, _mode, _show, _store) \
56e733f78c2230 Thomas Wei=C3=9Fschuh   2026-05-12  243  	struct device_attr=
ibute dev_attr_##_name =3D __DEVICE_ATTR(_name, _mode, _show, _store)
cd00bc2ca42705 James Seo          2023-05-08  244 =20
cd00bc2ca42705 James Seo          2023-05-08  245  /**
cd00bc2ca42705 James Seo          2023-05-08  246   * DEVICE_ATTR_RW - Defi=
ne a read-write device attribute.
cd00bc2ca42705 James Seo          2023-05-08  247   * @_name: Attribute nam=
e.
cd00bc2ca42705 James Seo          2023-05-08  248   *
cd00bc2ca42705 James Seo          2023-05-08  249   * Like DEVICE_ATTR(), b=
ut @_mode is 0644, @_show is <_name>_show,
cd00bc2ca42705 James Seo          2023-05-08  250   * and @_store is <_name=
>_store.
cd00bc2ca42705 James Seo          2023-05-08  251   */
ced321bf915153 Greg Kroah-Hartman 2013-07-14  252  #define DEVICE_ATTR_RW(_=
name) \
56e733f78c2230 Thomas Wei=C3=9Fschuh   2026-05-12 @253  	struct device_attr=
ibute dev_attr_##_name =3D __DEVICE_ATTR_RW(_name)
cd00bc2ca42705 James Seo          2023-05-08  254 =20

:::::: The code at line 253 was first introduced by commit
:::::: 56e733f78c223032368e500af58402840a56e243 driver core: Add low-level =
macros for device attributes

:::::: TO: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
