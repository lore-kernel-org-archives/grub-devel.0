Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvn2O-0006ob-QW
	for mharc-grub-devel@gnu.org; Fri, 10 Dec 2021 16:02:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39502)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mvn2N-0006oR-DX
 for grub-devel@gnu.org; Fri, 10 Dec 2021 16:02:39 -0500
Received: from mout.gmx.net ([212.227.15.19]:49489)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1mvn2L-0006Km-O9
 for grub-devel@gnu.org; Fri, 10 Dec 2021 16:02:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1639170150;
 bh=WfQ2L9QH9Yj8FG1u1I1L+yVo5ZWRhG6tfxN0Me4TNFo=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=KthlmZWQFEVtDxPQyDEmUsEfgs0xRNVJos7vK9RWCLLvBVOIP+Ud0sL225gp/peJj
 18Yt0O+JDfsZLgzAp2xWjVW2we+KKGPSkZnRZOn1gsQFMk76XDkC25TvbytXhNMdLS
 I23N8dZBJSWlJluK4cSmWoaLS/Qa+0b2cYeeupJw=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([84.179.243.172]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1N4QwW-1mVmBk1DmQ-011SbS; Fri, 10 Dec 2021 22:02:30 +0100
Date: Fri, 10 Dec 2021 22:03:09 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] tests: Refactor building xorriso command for iso9660
 tests
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Cc: dkiper@net-space.pl,development@efficientek.com
References: <20211210084144.1129114-1-development@efficientek.com>
In-Reply-To: <20211210084144.1129114-1-development@efficientek.com>
Message-Id: <1912353823665839949@scdbackup.webframe.org>
X-Provags-ID: V03:K1:k5X4w90X4eyRhgGMFB9liWfwlY37V3ovQ5sp1t13CNfAgg/7ncg
 mGVgCnRx/NQA7cjYui6mLk4iAq8iqZoRRISjQ7IGuf3zFnbTf4l2RaEYZe34vsanoyaSIaY
 MPYm5+mV8+rLLaMO4qF8SrbwbnP5NwjWqu+BrxX6n0giCecN+RY9LbgxRrTgc6VZ6eZihUl
 bmC44T2jyW7caghh3yyiw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:5VOlywMmI5w=:eZDh69Qs8thQKohTtkG+v/
 zuWZIjxKDNHi/VJCDtJwP8Ksw6ayBVCfnWaJ43xsBtmClw+TystNBxY0LS8vZ8tgo5873V+8O
 iMKASOzvD68Qa7ow3YGVIuCVjlcpHBwv7nXQ6fmemF0t6sAhL+rnBQLDLxuT+hqaC2KPMDPsK
 UXLQcSycz29qEeE31t7DN8xsDqdRTMKIx/G9hhAH71wAQsdYSXFM7kqkHnzynuFaSmNDgOdhn
 /EohfMyxYOOyOrj9sDIv36x4VbI+l/S8HpQRDhm9Yu8uq7toNEQzUe0F+1sRAeLzXwVIt4AJy
 zv9Pj9b5QIdKosEFMX+Nb3VCSBE4ByQ6pynvZUHzMgNF2RHDEPA/ZHKB33BcIl0AaDVlehlUf
 EgK6mZj1w2DzBSUHtgQosselsu+CSn+e2FUfMCppkZOksKU3DHvbhHio6BWGMKSbpR/zTUqQC
 P1s444C63n2DL0W4IfhPOXWMitj91N9+W8WXGISZt3TtpzMzcO1vEhjIvgRHPc2K1D/K0i+Rv
 K5zUcipBJbDj+WSvR8vIWmK9HZ3Wzw67bSvK6QQ1wFJDPKkraxos+f/H6BoYZzNaInqbxm7Xx
 2swbmbosXH3Jl3N/tciz6bS/FpuUgl1SZlFFM6qgblgK0AjsfME8ewXB7fyfTB+z/rMSLmBJg
 sHyURapMqiha0EX2CPp3JPTkVfLdSJYiktES5wJBkpHzWcYJ7qMi4dE4yvjX1Sdy+M7QxmUrP
 EtgOnx/+oH/LsWwpxytbIhFjqsgLvTjtNfiCvA5giOTaeGoBHiBSdcfvr+J3ns0ZeefPGkk8H
 4dc30IX2IYbmP6DgWZKJ0xqV/o/3cugRdR9ahK4s5545p4bHW7Vd6MU6srBpUI9CzSxne0U3g
 Zd3ZYgaYzrhL57d7iqcFznM2jExQyYPiKQgE064O0K1lDYeTuy5VF3LgQxlPgLaEOwRL58o4e
 wMqQwcDs/R/M2OnBr5SKO2gG4L3UuhOhMvG7PWSl2Ht4qW48soviWlLmXvRbVcJjyTOmPf9cT
 hs1uOQfWi6kLtzcemYXaq2w04tL0fXm+Gydh1K09pmKWQBrIlrq7a37U6JmmY09XbFq+i+QH9
 iBUf8WeobcY4Nk=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 Dec 2021 21:02:39 -0000

Hi,

On Fri, 10 Dec 2021 02:41:44 -0600, Glenn Washburn wrote:
> The iso9660 tests test creating isos with different combinations of joli=
et,
> rockridge, and iso9660 conformance level. Refactor xorriso argument
> generation for more readability and extensibility.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> Updates since v1:
> * Reorder such that command line arguments are built in order, per Thoma=
s'
>   suggestion
> ---

Reviewed-by: Thomas Schmitt <scdbackup@gmx.net>

Have a nice day :)

Thomas


