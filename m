Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A1A606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 15:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CUQ/xtSI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEE061137F7;
	Fri, 18 Dec 2026 15:43:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E477E1137F7
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 15:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797608632; x=1829144632;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=czafPtzo3gmlm1My20831YuvM57U5Vl+4bKj5waxR/I=;
 b=CUQ/xtSI0cduYtdCMnpW4XWayjs/FkDWNjE5yudKeJpuXnL1gzdIts29
 UQMGeIaPeqq67SywBKZodQf9VbSPvJhAFsoVrfq+/A7wAZJHBjb8w6uou
 /+Cb9/SXmcf3MfHPbTdNk/LFDek3SFz4Nz7aKY2+8vYTC/YKzGcyR2WPU
 wr3otLUNaLvV9DdSTHbNWeNIG+dhZfPoyMg+zvIYGk5BCYvD8me70dHCc
 gewOcR5EuqlvgETR/COCR+Qa791qz6gHLjbt2rT0nmAUjkla9/JRPlhs9
 kjpq+UhRRobbZxpmbRnPEdMGnmrNTv2Ho6CfLWQEApuGiYULB3dxFNDGG w==;
X-CSE-ConnectionGUID: iuWv+OJPR/iEb01z/7lkEw==
X-CSE-MsgGUID: J2ck5YCBTtiMsEm1GMtCmw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6691850"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6691850"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:43:52 -0800
X-CSE-ConnectionGUID: rS9uu8ncTR2L4vS17+NZ1Q==
X-CSE-MsgGUID: Joh6jszBR9GvoOZWOOPqSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18083706"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:43:50 -0800
Message-ID: <1bb8f313-141e-4754-9852-40a33241b8e1@linux.intel.com>
Date: Fri, 18 Dec 2026 16:43:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/12] drm/xe/pf: Import VGPU profiles using debugfs
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-11-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-11-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM,

Reviewed-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

On 12/8/2026 11:07 AM, Piórkowski, Piotr wrote:
> From: Michal Wajdeczko <michal.wajdeczko@intel.com>
>
> Expose a write-only debugfs file to allow importing new VGPU profile
> definitions for the current device. The blob is collected from all
> writes and imported when the last file descriptor referring to the
> open file is closed, so it works with shell redirections, and the
> import result is reported back to the user as that close() result.
>
> Like tracefs files such as kprobe_events, if the file is opened with
> O_TRUNC, all already available profiles are replaced, otherwise the
> imported profiles are added to them. Opening the file with O_TRUNC
> without writing anything, or writing just a newline, deletes all
> profiles. Since errors from close() are often ignored, opening the
> file with O_TRUNC fails early if the profiles are in use.
>
> v2: - don't import anything if any write fails (Sashiko)
>      - don't import on release if the file was never flushed,
>        like after a failed open() (Sashiko)
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 207 +++++++++++++++++++++++
>   1 file changed, 207 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> index e9a295e6e85a3..f583501e48310 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> @@ -17,6 +17,7 @@
>   #include "xe_sriov_pf_profiles.h"
>   #include "xe_sriov_pf_provision.h"
>   #include "xe_sriov_pf_service.h"
> +#include "xe_sriov_printk.h"
>   #include "xe_tile_sriov_pf_debugfs.h"
>   
>   /*
> @@ -143,6 +144,210 @@ static int profiles_info_show(struct seq_file *s, void *unused)
>   
>   DEFINE_SHOW_ATTRIBUTE(profiles_info);
>   
> +/*
> + *      /sys/kernel/debug/dri/BDF/
> + *      ├── sriov
> + *      :   ├── profiles_import		[write-only] binary { KLV, ... }
> + *
> + * Profiles are imported when the last file descriptor referring to the open
> + * file is closed, and the result is reported by that close(). If the file was
> + * opened with O_TRUNC, all already available profiles are replaced, otherwise
> + * imported profiles are added to them. Opening with O_TRUNC without writing
> + * anything (or writing just a newline) deletes all profiles. Profiles can't be
> + * replaced or deleted while they are in use, then open() with O_TRUNC fails.
> + * If any write fails, nothing is imported and the error is reported by close().
> + * Example:
> + *
> + *	cat a.bin > profiles_import		# replace with profiles from a.bin
> + *	cat b.bin >> profiles_import		# add profiles from b.bin
> + *	cat a.bin b.bin > profiles_import	# replace with profiles from both
> + *	: > profiles_import			# delete all profiles
> + */
> +
> +struct profiles_import {
> +	/* protects the blob from concurrent writes and flushes */
> +	struct mutex lock;
> +	bool replace;
> +	bool flushed;
> +	int error;
> +	size_t used;
> +	size_t size;
> +	u8 *blob;
> +};
> +
> +static int profiles_import_open(struct inode *inode, struct file *file)
> +{
> +	struct xe_device *xe = extract_xe(file_dentry(file));
> +	struct profiles_import *pi;
> +
> +	/* fail early, as errors from close() are often ignored */
> +	if ((file->f_flags & O_TRUNC) && xe_sriov_pf_profiles_in_use(xe))
> +		return -EBUSY;
> +
> +	pi = kzalloc_obj(*pi);
> +	if (!pi)
> +		return -ENOMEM;
> +
> +	pi->blob = kvzalloc(SZ_4K, GFP_KERNEL);
> +	if (!pi->blob) {
> +		kfree(pi);
> +		return -ENOMEM;
> +	}
> +
> +	mutex_init(&pi->lock);
> +	pi->replace = file->f_flags & O_TRUNC;
> +	pi->size = SZ_4K;
> +	file->private_data = pi;
> +	return nonseekable_open(inode, file);
> +}
> +
> +static ssize_t pf_profiles_import_write_locked(struct profiles_import *pi, loff_t *pos,
> +					       const char __user *buf, size_t count)
> +{
> +	ssize_t ret;
> +
> +	lockdep_assert_held(&pi->lock);
> +
> +	/* only append */
> +	if (*pos != pi->used)
> +		return -EINVAL;
> +
> +	if (*pos + count > XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE)
> +		return -EFBIG;
> +
> +	if (pi->used + count > pi->size) {
> +		size_t size = min_t(size_t, round_up(pi->used + count, SZ_4K),
> +				    XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE);
> +		u8 *blob;
> +
> +		blob = kvrealloc(pi->blob, size, GFP_KERNEL | __GFP_ZERO);
> +		if (!blob)
> +			return -ENOMEM;
> +
> +		pi->blob = blob;
> +		pi->size = size;
> +	}
> +
> +	ret = simple_write_to_buffer(pi->blob, pi->size, pos, buf, count);
> +	if (ret < 0)
> +		return ret;
> +	pi->used += ret;
> +
> +	return ret;
> +}
> +
> +static ssize_t profiles_import_write(struct file *file, const char __user *buf,
> +				     size_t count, loff_t *pos)
> +{
> +	struct profiles_import *pi = file->private_data;
> +	struct dentry *dent = file_dentry(file);
> +	ssize_t ret;
> +
> +	guard(mutex)(&pi->lock);
> +
> +	/* this file is not protected by the debugfs proxy, see pf_populate_root() */
> +	ret = debugfs_file_get(dent);
> +	if (ret)
> +		return ret;
> +
> +	ret = pf_profiles_import_write_locked(pi, pos, buf, count);
> +	if (ret < 0)
> +		/* don't import partial or no data, report the error on close() */
> +		pi->error = ret;
> +
> +	debugfs_file_put(dent);
> +	return ret;
> +}
> +
> +static int pf_profiles_import_locked(struct xe_device *xe, struct profiles_import *pi)
> +{
> +	lockdep_assert_held(&pi->lock);
> +
> +	/* allow to use echo to delete all profiles */
> +	if (pi->used == 1 && pi->blob[0] == '\n')
> +		pi->used = 0;
> +
> +	if (!pi->used && !pi->replace)
> +		return 0;
> +
> +	if (pi->replace)
> +		return xe_sriov_pf_profiles_replace(xe, pi->blob, pi->used);
> +
> +	return xe_sriov_pf_profiles_import(xe, pi->blob, pi->used);
> +}
> +
> +static int pf_profiles_import_pending(struct file *file)
> +{
> +	struct profiles_import *pi = file->private_data;
> +	struct dentry *dent = file_dentry(file);
> +	struct xe_device *xe;
> +	int ret;
> +
> +	guard(mutex)(&pi->lock);
> +
> +	/* this file is not protected by the debugfs proxy, see pf_populate_root() */
> +	ret = debugfs_file_get(dent);
> +	if (ret)
> +		return ret;
> +
> +	xe = extract_xe(dent);
> +	ret = pi->error ?: pf_profiles_import_locked(xe, pi);
> +	pi->used = 0;
> +	pi->replace = false;
> +	pi->error = 0;
> +	if (ret < 0)
> +		xe_sriov_notice(xe, "Unsuccessful VGPU profiles import from %pD2 (%pe)\n",
> +				file, ERR_PTR(ret));
> +
> +	debugfs_file_put(dent);
> +	return min(ret, 0);
> +}
> +
> +static int profiles_import_flush(struct file *file, fl_owner_t id)
> +{
> +	struct profiles_import *pi = file->private_data;
> +
> +	/* there is no flush if open() fails, see profiles_import_release() */
> +	WRITE_ONCE(pi->flushed, true);
> +
> +	/*
> +	 * Shell redirections and fork() create more file descriptors referring
> +	 * to this open file, so wait until the last one is closed, which is the
> +	 * only flush that sees the file count of one, as the file reference
> +	 * is dropped after the flush.
> +	 */
> +	if (file_count(file) > 1)
> +		return 0;
> +
> +	return pf_profiles_import_pending(file);
> +}
> +
> +static int profiles_import_release(struct inode *inode, struct file *file)
> +{
> +	struct profiles_import *pi = file->private_data;
> +
> +	/*
> +	 * In case the last flush was skipped due to a transient file reference.
> +	 * But don't import anything if open() has failed after our open handler
> +	 * already succeeded, like due to O_DIRECT, as then there was no flush.
> +	 */
> +	if (READ_ONCE(pi->flushed))
> +		pf_profiles_import_pending(file);
> +
> +	mutex_destroy(&pi->lock);
> +	kvfree(pi->blob);
> +	kfree(pi);
> +	return 0;
> +}
> +
> +static const struct file_operations profiles_import_fops = {
> +	.owner		= THIS_MODULE,
> +	.open		= profiles_import_open,
> +	.write		= profiles_import_write,
> +	.flush		= profiles_import_flush,
> +	.release	= profiles_import_release,
> +};
> +
>   static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
>   {
>   	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
> @@ -150,6 +355,8 @@ static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
>   	debugfs_create_file("lockdown_vfs_enabling", 0400, dent, xe,
>   			    &lockdown_vfs_enabling_fops);
>   	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
> +	/* the full debugfs proxy doesn't support the .flush, which does the import */
> +	debugfs_create_file_unsafe("profiles_import", 0200, dent, xe, &profiles_import_fops);
>   }
>   
>   static int simple_show(struct seq_file *m, void *data)
