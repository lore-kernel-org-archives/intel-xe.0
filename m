Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F4E606A330
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 11:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1ZnKld7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDCF810E617;
	Thu,  3 Dec 2026 11:31:04 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F077210E617
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 11:30:58 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so110063455e9.2
 for <intel-xe@lists.freedesktop.org>; Thu, 03 Dec 2026 03:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796297457; x=1796902257; darn=lists.freedesktop.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
 b=Z1ZnKld705GzkJaXXzRUyGyFH4WQPF6kiDTSIBTVOwZIHj0GwzoJyjlrNQeFoAxz7a
 SlbkLEEUO2ICjhlgu8JrZACTR1k9Z8uoqkkJCgrDCk+LG+5PcGz94sQUnIy9sBekdXw5
 N4H0Z9emUNuxTsX9FtrSA7PpztiXIgJMicZmVkL7cYRGgXb0+QWlK3LkWwzUKO8xq5vM
 v1A4MM0vnvFs0dxkVyXRjeLhuenbQWEFP+KzkiSsaRGUpI06unsHO5OXh5h/93wsYe/h
 ecQY3J+G3iBMw7HJhfE3ntJ0+eYLxKuvmxMZfsocn0smtUtSyL38Urm1l2V8iFSArhfW
 Ncdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297457; x=1796902257;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
 b=X5aSKhLs2aiDQ2N+Gc+YSB0lKHs86QfgXCo3yGKw4QjMa9Tim9fQtqWh2SBH/x8UQe
 s4xLRUWwxcIy9+QRi9Ig4Vjxm1ugM9tmSQyaffYVD2d+MCVaQhtitdISP4OWlnhQD6ht
 XmZth1FPNX0DCnLZ3oy9FCq/wPEJnpoy/8NJjSNX87b0IWqa6r0QSSm38R1L0PCx6TfA
 2FMY0DWmrdiWIfo0+1SaWPz5jq816Gwso2ztRRTOYFq49bQniXrHnhXwi/YmczUc0T0/
 RHN55UkdKbBxPEqoIVr1yiddI+/4AribB+HQk428QLn/zVsC4RQUDnsNkFIkqVxdvxZ2
 GGuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGOGWA44ezl24JOhU9oqL8sP7qKXZkisXkIPFKooUv7rU8l7hhUZG95s870kQ0OqSRqqGZ4F/QWng==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8jf8KmYh/Zur26JPkGC/2E3nvPKSkgXYK28j7OeYWnDqaKnCTS
 SWM2c3nMyuExqkAMHMgAW+5UZNredIFbKjqiZQNBWjPWcbdoQw2ZGahh
X-Gm-Gg: AZFdTZcs9+Gy0MRbH2T5vUJ0wfg9iluL2EeONipfuehxrOEwXB5cpvvfRgAb7P3CF0+
 fJqKLhqK7Kii3F63C2rj+Gfx7hnK8bkT0JAWAW5wDDe0fnV42AqGUlF8ZtGwK0YrMpMl7YW9cLo
 bREbgjMDOJ9wMQxwL9P78TflavOvXfcvrZAyB9oBJgRpMvNhgkI/vuW1qV9r3m5sHPcDOlrwMWW
 es1sZbt7K2Yyznd9Fq8kf8IsT2STtwdukKPCTUTUMs4QNdC6ffap/aaG4t+Frq2c/a5JVvhd7e8
 P7hQV4Au3u+rroDC82Rn6a0OyMxyFuP+4sCTEhb3MxHFafYQUvNgZK/Y2SoAe7+po0BcVUC0Rgs
 yd+/QhrA/4UNjgzAd0SfkCGN7A3NcJiMesPw0Kjz7gZBRgGYSJ1KEuinCYJvZyEy5q+Zd7BjVTY
 RME55VTi9R6YBTG6ssyDHHj8LWNmAw1BgpnP6SbRfarBxKzaNgMZIltNYCRKJk9tub8jtxhyKWy
 AXAGmT9lx0ab07ryY/wLvEe3K59Z+dvmgvlbOFDOOmgzkhn81mFfcMoq1/82+Ksi0nz3FR0PKDA
 v01ZWPfd0xPoZ5cHv49mXOO1zqUEG4SdXFGs/pkgTmHWdwNDJN/sIZ7ibc2MOWwWwVYmoSohANI
 MnTBo/ikOqE9M66GoWZ2KgBUWrjSc5A7pWzriXKVG0spLR5fwSvtgzAUkMtsdSRJZWg==
X-Received: by 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id
 5b1f17b1804b1-4bb8880e599mr836952745e9.8.1796297456733; 
 Thu, 03 Dec 2026 03:30:56 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc184d8dcsm286600015e9.1.2026.12.03.03.30.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:30:56 -0800 (PST)
Date: Thu, 3 Dec 2026 14:30:52 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
 intel-xe@lists.freedesktop.org, Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 2/3] drivers/gpu/drm/xe/xe_debugfs.c:124
 inject_mempage_offline_trigger() warn: curly braces intended?
Message-ID: <20261203121636.kCEpxQcM-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   9aebc8e322508d912451d9904b124bad09fa8dae
commit: b2d368d1b266e6a4d0e0b400106847e8b4100c1f [2/3] drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in
config: csky-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203121636.kCEpxQcM-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261203121636.kCEpxQcM-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/xe/xe_debugfs.c:124 inject_mempage_offline_trigger() warn: curly braces intended?

vim +124 drivers/gpu/drm/xe/xe_debugfs.c

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03   99  static ssize_t inject_mempage_offline_trigger(struct file *f,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  100  					      const char __user *ubuf,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  101  					      size_t size, loff_t *pos)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  102  {
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  103  	struct xe_device *xe = file_inode(f)->i_private;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  104  	struct xe_tile *tile = xe_device_get_root_tile(xe);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  105  	struct xe_vram_region *vr = tile->mem.vram;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  106  	u64 pfn;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  107  	int ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  108  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  109  	if (!vr)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  110  		return -ENODEV;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  111  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  112  	ret = kstrtou64_from_user(ubuf, size, 0, &pfn);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  113  	if (ret)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  114  		return ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  115  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  116  	if (!xe_fault_mempage_offline())
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  117  		return size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  118  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  119  	xe_warn(xe, "Page offlining test interface accessed. Notice: Offlined or reserved memory pages cannot be reclaimed dynamically. A driver rebind (unbind and bind loop) is required post-test to clean up.\n");
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  120  	if (pfn == 0)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  121  		return xe_ttm_vram_inject_fault(xe) ?: size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  122  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  123  	/* User provided PFN - convert to DPA and inject */
b2d368d1b266e6a Tejas Upadhyay 2026-12-02 @124  		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;

Delete the extra tab.

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  125  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

