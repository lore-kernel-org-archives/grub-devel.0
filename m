Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1azKw7-0003Tb-9S
	for mharc-grub-devel@gnu.org; Sun, 08 May 2016 05:23:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53688)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1azKw4-0003QG-Vj
	for grub-devel@gnu.org; Sun, 08 May 2016 05:23:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1azKw1-0007k9-NN
	for grub-devel@gnu.org; Sun, 08 May 2016 05:23:36 -0400
Received: from mail-lf0-x242.google.com ([2a00:1450:4010:c07::242]:36761)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1azKw1-0007k4-EQ
	for grub-devel@gnu.org; Sun, 08 May 2016 05:23:33 -0400
Received: by mail-lf0-x242.google.com with SMTP id y84so17953423lfc.3
	for <grub-devel@gnu.org>; Sun, 08 May 2016 02:23:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=w6CJElwgc0qfRHSyGw4lUpCx4srfnP/o7tA1Ipy/cM8=;
	b=wfv/kdon349lk8OTl2UvAsYkLvqfh3tmTG8sjZutmTL3qwpDyZtsYp4V7Pf8oIP4Zx
	XBOuLve4KuxIQsGNs5p8TxPPi2M4H8WRh96vhL6daa424/mwbmD7a1cesycOmmpuclMc
	GusTUO6iCHEsfdKKOMgNvyFTz4WcfpeILmXhLi3qvD+9YfLGs+cA/Ro0gb5GKetICu8w
	oac/N25G1cW5xkAIdHvYbp54ydJjODb1PdvI+cw4aUX1IvsddtbWPdrVJoQ56nkMIDVb
	ZzQcuxI/uaKLJmq9zmeTsiWUE3CTJGk0XavzFHlAU+NsXXL0uTtAZGVwWxUfYP6VxSx3
	ZynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=w6CJElwgc0qfRHSyGw4lUpCx4srfnP/o7tA1Ipy/cM8=;
	b=fMqg8IH9QP45mFe2WPhhCugqA1pRAhtp+/3DyHz3YpOjfQ86KIBwy0+TKZkJ1f1wJb
	B29+RZbCT8y76mPKxyVh6bHvb6drEhxVHHTRb8iAjqMG6Oj3M5819QFyclhgshHE4feD
	vwwZjsEb4c6WPADmNfBRfAn2SIuEHYeVgefLAMs5Fa9tp0Qnt0TokHj6LbQ7knd9p3Gh
	j4RB28wwARAQooJTAaGrb8BNBSjh2Pv2CYL3PxQc64fWgTFyToKEm76CLCc47p5M06t6
	FIGLy7w7BVNctog+5ESyeCvtZCbj+5L25ronlU96PFlnwIGL4muIsEB1kEYOrbn8/jmu
	rkPw==
X-Gm-Message-State: AOPr4FVxw8DXC6176+nWNeKI2o58/7a+Q8zGg1SskuqwVCzSk3H4GoQAs5zO2GbNqtIjvw==
X-Received: by 10.25.21.68 with SMTP id l65mr10865761lfi.44.1462699412640;
	Sun, 08 May 2016 02:23:32 -0700 (PDT)
Received: from [192.168.1.42] (ppp109-252-90-74.pppoe.spdop.ru.
	[109.252.90.74]) by smtp.gmail.com with ESMTPSA id
	rn10sm4172390lbb.41.2016.05.08.02.23.31 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 08 May 2016 02:23:31 -0700 (PDT)
Subject: Re: [PATCH] Install to LVM PVs
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <baeaa6d800c3efa6c1557cae48caa0f2@dds.nl>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <572F0592.2010209@gmail.com>
Date: Sun, 8 May 2016 12:23:30 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.7.2
MIME-Version: 1.0
In-Reply-To: <baeaa6d800c3efa6c1557cae48caa0f2@dds.nl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::242
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 08 May 2016 09:23:38 -0000

08.05.2016 07:53, Dryden Personalis пишет:
> +    if (is_lvm)
> +      err = grub_util_lvm_embed (dest_dev->disk, &nsec, maxsec,
> +                                GRUB_EMBED_PCBIOS, &sectors);

PV label may be in the first sector. In this case label will be
overwritten later by boot image. This needs additional check.


