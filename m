Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F46606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 16:32:07 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD4C810E3A6;
	Fri, 11 Dec 2026 16:32:07 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 351DA10E002;
 Fri, 11 Dec 2026 16:32:07 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6861738963810414970=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Fix_unused_tjmax?=
 =?utf-8?q?=5Ffan=5Fcontrol=5Fenable_attribute_without_hwmon?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 16:32:07 -0000
Message-ID: <179700672720.9691.3987466779409061111@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211153756.3329006-2-rodrigo.vivi@intel.com>
In-Reply-To: <20261211153756.3329006-2-rodrigo.vivi@intel.com>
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6861738963810414970==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Fix unused tjmax_fan_control_enable attribute without hwmon
URL   : https://patchwork.freedesktop.org/series/181269/
State : success

== Summary ==

CI Bug Log - changes from xe-6348-84809ed2c661f63bfb532ed879e882234ff70740_BAT -> xe-pw-181269v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

Known issues
------------

  Here are the changes found in xe-pw-181269v1_BAT that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-2:          [ABORT][1] -> [PASS][2]
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181269v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html

  


Build changes
-------------

  * IGT: IGT_9235 -> IGT_9236
  * Linux: xe-6348-84809ed2c661f63bfb532ed879e882234ff70740 -> xe-pw-181269v1

  IGT_9235: 9235
  IGT_9236: 9236
  xe-6348-84809ed2c661f63bfb532ed879e882234ff70740: 84809ed2c661f63bfb532ed879e882234ff70740
  xe-pw-181269v1: 181269v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181269v1/index.html

--===============6861738963810414970==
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
<tr><td><b>Series:</b></td><td>drm/xe: Fix unused tjmax_fan_control_enable attribute without hwmon</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181269/">https://patchwork.freedesktop.org/series/181269/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181269v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181269v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6348-84809ed2c661f63bfb532ed879e882234ff70740_BAT -&gt; xe-pw-181269v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-181269v1_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6348-84809ed2c661f63bfb532ed879e882234ff70740/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">ABORT</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181269v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">PASS</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9235 -&gt; IGT_9236</li>
<li>Linux: xe-6348-84809ed2c661f63bfb532ed879e882234ff70740 -&gt; xe-pw-181269v1</li>
</ul>
<p>IGT_9235: 9235<br />
  IGT_9236: 9236<br />
  xe-6348-84809ed2c661f63bfb532ed879e882234ff70740: 84809ed2c661f63bfb532ed879e882234ff70740<br />
  xe-pw-181269v1: 181269v1</p>

</body>
</html>

--===============6861738963810414970==--
