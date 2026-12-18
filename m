Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B28606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jLn6Umil
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B2B910F1D4;
	Fri, 18 Dec 2026 17:49:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21B5610EA71
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:38 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtwdc3034862
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
 DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
 J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
 +LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
 HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
 SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
 I/NwdQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2rn3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a489564e1so2300341eec.0
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
 b=jLn6Umil1gZ5gZGcbrH4Vcl2YPJeB0htSKZ67XVH82pSE0jyqDWdWo/oMNztE+0Y3z
 uX6PXTaR9ASX691enak86W9QuRWfD458H00Cj6YTLDxT0v2V7KJcfbgoJep3R9spyjhr
 0wi/K1CnGtWOnQZYqImA5lRvJbErJrz9hx2XrG1JATxdGohPHksKuC0k/0g5p4ZHmqxY
 fV42/V6DJkAS6YmAIcblECQt6n4pPR+jfZk0p1NFRtOQ8vlLh+sLJKxcV13+3TBlxgYk
 B+43yptkOdamSnmUq9xGtWSUlhw/r/PxtQJc+VvKbVN84cNjb6jEQERM3mdLFizF7qah
 1y2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616176; x=1798220976;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
 b=V543VTPGXXWOV9Tnh6NjVlqj8FVbzLrzysNfBKwA3P7gRdDCklUytmr7WhqgOQzRy8
 /9fzJJy4E8kkJLof5qBAFx8lceLZijAUw3a8jAHTSo6GSdBVarK/9nUsvq8nEM63BYe0
 /ZcOxf/7M2t2aJMT6/uuKUscLqw39TWWakqoChGngi5ib3Hzz0a+5VfduRaCnq6q4R5n
 ikwm5UrFurGByEVexWwoPAWNoO1VqU3qphCPzXKs/9hSV4C3wF0wOkujdGfOI4wOD8cU
 vdw5Dux0XzzTrKEoQcSJi3glUPP8JVTLJiVNKALCGkIUkKgwN3jpefh87ebg/tBeS/EG
 8fiw==
X-Forwarded-Encrypted: i=1;
 AL+hErG+L23ZdxYsMaptafj7MOdZMvZENjxEyxDmTQ9YVFscPMFuSbu5bsNYx25am/onxxWFbVr8f21VuA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXg+9pcBODAbUOLWHsGo7BqZF1LZqPWe6nuYg0omFI37zt+I+t
 Xxdjkgz19ResRjZ4aPbFP3IHUkTXNZLfVq70Rih5o8JLjfYXxAVYCsL2BrYDRIWB0qF3KGrZhrd
 m1XnIHzvRxKujxdVvB7Pmy+1PI2byfgj5wU5ozijLSrQs7v67CXh+82FdjQQkUHqs62xNGA==
X-Gm-Gg: AZFdTZciXGNhUEAn0J8L66ovNTbBYuga/U6aG8gOuuy7D2xo/qVhyMnGzxj9OfwscMK
 Mt8Kw+bcRqOYAAsKpkhQUSw7NpX7rZwgwmktwLpgxXdgj9PFzv63axWCJomLfhl9nvWcYcCyOA8
 GOcfb+lvnjGLjxS9KhUE3CEm1UbyTIMkkCBOCf/myMZmR/WHBhlU9YH8B834UBGfvb4j+uD3MyD
 v4J9O1Sg4pbs0pKgrUYNTOhXUgzwcQMEZHI6yN9po/fBmsbVYPhJ/g9duvO7ooC+QEmUtIyQI41
 8FC7uKETqWiG0qMy4J0D+ptzYUR1yMq7BSFTmJ3eeaveZXayPR79Mz6s5FVxnmhLaMgL8yBI97C
 Jlqm8mfj6Gowf9QFErSdwu7vjjbNzyWT4at/KdNBVNFmZNhtht0BYZ2wXWVZIFi/LPtrYCsBhKK
 SLnFEH1IpNUCvQ4ivtATQrphr3CHj20M+cvQ==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a72650d55mr8010644eec.28.1797616175925; 
 Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314; 
 Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, 
 jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
 linux-crypto@vger.kernel.org, qat-linux@intel.com,
 dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
 kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Gi112I03eVWYVxA0ftKnN7nzPWDGpVWI
X-Proofpoint-ORIG-GUID: Gi112I03eVWYVxA0ftKnN7nzPWDGpVWI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXziICAJPxxXzY
 5c55JHC/0rhLpjpAlTdxntxmTclfGGejEz1SeodSaC1rGRTq3QG1ZepfUSlYctgW1ukKSSJS4t3
 4wJS7P11QPLmvtjR4wjsfeCRU7eQCE8cRyI1ZcBIPzKO8FCUmNJbhKyf0/m2XmBm+7dxGyn8O+U
 sRc2XQ5f8/SBtib6vWHiJyavSzm32GTI5ntD7dZxVWU0tHclgO8rzGSTnkvAn0mWV3ePtZVh4iN
 1oF+6siDQ9zq7FCvciNF8B05lVIkxVo7bYAI7SUE5NkaHVHByypuqn6gBpflb15uQORPSt1DfzP
 rEcTBLNF7vj6iN094vmU+p/LwvfH5huR/aNJvR0s41V3TZFzgGVb/pIVQA2K19dI57jCC5iUpjc
 gRBEE4kgM3wNhycFsSt7537MFwxm8GJkMupjWTUBFQ0DjkP66Ha9jJiUunO+0iSOCRr+04WEHb4
 1mKI5qlQWTzTQATGIqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX5d7PfO5qpUbs
 S49faLh26dprZ/RmirL1ZvGPBf3F32nMaE5rgWUa873tadyecowsLNNMShpbDvt/7Z4mZQDMJ0C
 wZzVv1+upY7xdLq8WITl337OO1QhSp0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1011
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


