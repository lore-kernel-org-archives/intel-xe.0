Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3337606A339
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 17:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9hd5fW0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABF1810E3C7;
	Sun,  6 Dec 2026 17:53:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22F7210E3C7
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 17:52:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1C521612EC;
 Sun,  6 Dec 2026 17:52:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F2F1F0093B;
 Sun,  6 Dec 2026 17:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796579573;
 bh=L4yCxeNs4lYeTURo7G3TkjmRoE6TrWOWh8muLGMfhe0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Y9hd5fW0B//1VLuwDDBU7Q7B5dTaNW1+vlczwnoYVIDfxQjZeStJYPkhtormeHDfo
 2RdbDAwQAFnbIdyAkP0XLYHQCIjJbNyjCHcU4yxPwD9a56PfGcfFA8WiFFKbKZ8OYV
 rIXh4Ia6Ss0WbHRrYjPISglTuVP1xAHsH5SnCTBrgKJ85FYryfYemH76uu9D/8aFOM
 EPHFKnB84asGNLQVujXbeuACBIGhtOYVvMh8ELlZRXCxw6LRLRB3g7S2O+McOpMLit
 Kl4DNP3Qx45ELzKxPzvc6QocrUAgxYc73dMssSfwlybWpljNg4zUS4bZp0ScsIIUzi
 cFitDdbObGoEw==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Alex Williamson <alex@shazbot.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Gary Guo <gary@garyguo.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>,
 Michael Kelley <mhklinux@outlook.com>, linux-doc@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 linux-remoteproc@vger.kernel.org, Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>,
 Vineeth Vijayan <vneethv@linux.ibm.com>,
 Peter Oberparleiter <oberpar@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Tony Krowiak <akrowiak@linux.ibm.com>,
 Jason Herne <jjherne@linux.ibm.com>,
 Harald Freudenberger <freude@linux.ibm.com>,
 Holger Dengler <dengler@linux.ibm.com>, linux-s390@vger.kernel.org,
 kvm@vger.kernel.org, linux-pci@vger.kernel.org,
 Nipun Gupta <nipun.gupta@amd.com>, Nikhil Agarwal <nikhil.agarwal@amd.com>,
 Ioana Ciornei <ioana.ciornei@nxp.com>,
 Longfang Liu <liulongfang@huawei.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Yishai Hadas <yishaih@nvidia.com>,
 Shameer Kolothum <skolothumtho@nvidia.com>,
 Kevin Tian <kevin.tian@intel.com>, Julian Ruess <julianr@linux.ibm.com>,
 Ankit Agrawal <ankita@nvidia.com>, Brett Creeley <brett.creeley@amd.com>,
 Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Eric Auger <eric.auger@redhat.com>, Mostafa Saleh <smostafa@google.com>,
 Pranjal Shrivastava <praan@google.com>, Simon Song <xinmengs@nvidia.com>,
 qat-linux@intel.com, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 "Michael S . Tsirkin" <mst@redhat.com>, linux-hyperv@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
 Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: Re: [PATCH v3 00/11] driver core: Disable driver overriding by default
Date: Sun,  6 Dec 2026 18:52:33 +0100
Message-ID: <20261206175233.600437-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 11:47:18 +0100, Uwe Kleine-König wrote:
> [PATCH v3 00/11] driver core: Disable driver overriding by default

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/11] driver core: Disable driver overriding by default
      commit: 9472d33e3998

      [ Fix minor checkpatch.pl warning. - Danilo ]

[2/11] spi: spidev: Allow untainted use of driver_override
      commit: 86906ece7c8c
[3/11] remoteproc: Allow untainted use of driver_override
      commit: 0593bda788bb
[4/11] s390/vfio: Allow untainted use of driver_override
      commit: 590d09489cb3
[5/11] s390/cio: Allow untainted use of driver_override
      commit: d3793d6151b5
[6/11] PCI: Allow untainted driver_override for PCI stub drivers
      commit: 843169b87ed0
[7/11] vfio: Allow untainted use of driver_override
      commit: 17e95515140c
[8/11] uio: Allow untainted use of driver_override
      commit: f171b3002c24
[9/11] clk: imx: scu: Allow untainted use of driver_override
      commit: 253a46337e85
[10/11] slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
      commit: bb17fcdd19af
[11/11] ASoC: samsung: i2s: Allow untainted use of driver_override
      commit: e573003a3710

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
