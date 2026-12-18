Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA5960A2610
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 15:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ibhPuXja
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA91D113825;
	Fri, 18 Dec 2026 15:48:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD9AE10F21C
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 15:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797608904; x=1829144904;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=LVpK9Ro5ZU9r+KqQJ1MYaoT31NSyWcyaCWSS6uHAfYU=;
 b=ibhPuXjaN1o9jjy+AArfoLZ48ED19Vn8pXKX+7Et/IpUD6pakaRMn82p
 NfLLrXkC/QUsNgMNHHju9ReBBEZZOJ7VonV6PLx1hbP+6tOZMXlAr54kl
 02sExdEQggCQdcBdTIMw645CRDrpPmrjrEFXlKUq6Jj2Ej1K1P/a9iEyg
 qRuTLKQauQbbUhNKKg+Bm46I3IMba5/WUXYbs9GTtLbisS0pqFbeT2oLt
 Zgf3UGGJk+ZfQmue5KxuCVtg16Ohxc4+D3CwGw2XdWNIYkdG5fLj6dfxf
 GmvAm6MOWLd46t+na8MTeudDFNaO4M9LbmxlQwTyQIzj1aUTTh10UXqQf Q==;
X-CSE-ConnectionGUID: kpILznowS0apNUOWPJzBIw==
X-CSE-MsgGUID: 5qeWttIbT2qr8Fhn0tszdg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6692310"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6692310"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:48:24 -0800
X-CSE-ConnectionGUID: 2NSEdcbTS3qjLxQ87FWY7g==
X-CSE-MsgGUID: JT2EhpAhQNiykn/R2Mo6gQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18084379"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:48:22 -0800
Message-ID: <8b48faad-a762-41aa-8e87-c605167b389d@linux.intel.com>
Date: Fri, 18 Dec 2026 16:48:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/12] drm/xe/pf: Allow to select VGPU profile using
 debugfs
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-12-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-12-piotr.piorkowski@intel.com>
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
> With all pieces in place, we can now allow to view and select the
> VGPU profiles using the debug/dri/BDF/sriov/provisioning_mode file.
>
> When read, this file will display the current and available modes,
> including predefined VGPU profile names. The currently active mode
> will be enclosed in square brackets, like:
>
>      [auto] custom VGPU_1 VGPU_2
>
> Writes to this file will switch the mode or select the VGPU profile.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 82 ++++++++++++++++++++++++
>   1 file changed, 82 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> index f583501e48310..26a4b3d7b7723 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> @@ -20,6 +20,23 @@
>   #include "xe_sriov_printk.h"
>   #include "xe_tile_sriov_pf_debugfs.h"
>   
> +static void emit_choice(struct drm_printer *p, int choice,
> +			const char * const *array, unsigned int count)
> +{
> +	unsigned int n;
> +
> +	for (n = 0; n < count; n++) {
> +		bool chosen = choice >= 0 && n == (unsigned int)choice;
> +
> +		drm_printf(p, "%s%s%s%s",
> +			   n ? " " : "",
> +			   chosen ? "[" : "",
> +			   array[n],
> +			   chosen ? "]" : "");
> +	}
> +	drm_puts(p, "\n");
> +}
> +
>   /*
>    *      /sys/kernel/debug/dri/BDF/
>    *      ├── sriov		# d_inode->i_private = (xe_device*)
> @@ -348,6 +365,70 @@ static const struct file_operations profiles_import_fops = {
>   	.release	= profiles_import_release,
>   };
>   
> +/*
> + *      /sys/kernel/debug/dri/BDF/
> + *      ├── sriov
> + *      :   ├── provisioning_mode	[auto] custom VGPU_1 VGPU_2
> + */
> +
> +static int provisioning_mode_show(struct seq_file *s, void *unused)
> +{
> +	struct drm_printer p = drm_seq_file_printer(s);
> +	struct xe_device *xe = s->private;
> +	const char **modes;
> +	int count, active;
> +
> +	count = xe_sriov_pf_provision_query_modes(xe, &modes, &active);
> +	if (count < 0)
> +		return count;
> +
> +	emit_choice(&p, active, modes, count);
> +	kfree(modes);
> +	return 0;
> +}
> +
> +static ssize_t provisioning_mode_write(struct file *file, const char __user *userbuf,
> +				       size_t count, loff_t *ppos)
> +{
> +	struct dentry *dent = file_dentry(file);
> +	struct xe_device *xe = extract_xe(dent);
> +	char buf[XE_SRIOV_PF_PROFILE_NAME_SIZE + 1];
> +	int ret;
> +
> +	if (*ppos)
> +		return -ESPIPE;
> +
> +	/* don't let a truncated name match another profile */
> +	if (count >= sizeof(buf))
> +		return -EINVAL;
> +
> +	ret = simple_write_to_buffer(buf, sizeof(buf) - 1, ppos, userbuf, count);
> +	if (ret < 0)
> +		return ret;
> +	if (ret != count)
> +		return -EFAULT;
> +	buf[ret] = '\0';
> +
> +	guard(xe_pm_runtime)(xe);
> +
> +	ret = xe_sriov_pf_wait_ready(xe);
> +	if (ret)
> +		return ret;
> +
> +	if (sysfs_streq("", buf))
> +		ret = -EINVAL;
> +	else if (sysfs_streq("auto", buf))
> +		ret = xe_sriov_pf_provision_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO);
> +	else if (sysfs_streq("custom", buf))
> +		ret = xe_sriov_pf_provision_set_custom_mode(xe);
> +	else
> +		ret = xe_sriov_pf_reconfigure(xe, buf);
> +
> +	return ret ?: count;
> +}
> +
> +DEFINE_SHOW_STORE_ATTRIBUTE(provisioning_mode);
> +
>   static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
>   {
>   	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
> @@ -357,6 +438,7 @@ static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
>   	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
>   	/* the full debugfs proxy doesn't support the .flush, which does the import */
>   	debugfs_create_file_unsafe("profiles_import", 0200, dent, xe, &profiles_import_fops);
> +	debugfs_create_file("provisioning_mode", 0600, dent, xe, &provisioning_mode_fops);
>   }
>   
>   static int simple_show(struct seq_file *m, void *data)
