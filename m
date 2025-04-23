Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81ECFC369CB
	for <grub-devel@archiver.kernel.org>; Wed, 23 Apr 2025 08:56:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7VtZ-0004rc-B7; Wed, 23 Apr 2025 04:55:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1u7VtO-0004nY-AQ
 for grub-devel@gnu.org; Wed, 23 Apr 2025 04:55:43 -0400
Received: from kabab.cs.huji.ac.il ([132.65.116.210])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1u7VtK-0003Wh-4l
 for grub-devel@gnu.org; Wed, 23 Apr 2025 04:55:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cs.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version;
 bh=b9XgtI2MkGIyXaP3idbtvf8oLlFVwpUnTCNVPES2bfI=; 
 b=nvrcaA5n+bn1dU4Tv5yeHn0YkHxYWVNGTH6sCHCyZ1+q2LZaq249cw3/RHi6BSUNhst5Wwh7/jWPlhKlk18+oHTJmjsiGag56JBIrzIJTiEvouLSV9clbsNs/FlsKSsM5mD1KwIfeqyOfX0BRh4nC7Wavt3tQFiEZUxX6oVL7mQG0bpXFQch8c3bL3+mmJGK8yBm3NnHrMUhCOaFCov3J28kimJXcABZ/M6J42YwMsxvSaok6tSKHPlySOAur7nGY0kFGGB19WLbHn+24aoLp6ffOceCiWre6UDyUl+fNejdzw7dvIlgdp+IRIbjeWHNr4IWpFO/oBGY9rf0cA+qAQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cse.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version;
 bh=b9XgtI2MkGIyXaP3idbtvf8oLlFVwpUnTCNVPES2bfI=; 
 b=1RDbImuUoRIA4Qc5uQAwCo1C5BHiauOUJmKaxlcXBRf/fw2Rao6Q3+1hQK8N3ObLpXcHlaCFSL5UUvn0ylWflZitq3aFQIpWGGpuN+U1DbynhC2bW1JOfywBl3gNN3s8loTLczTXQDdt5KOGzqSt/A7i/5YgyMnms7IbSvNwj7YcGuuzK74gygxXs+cCskEgFtpDMskiHuC7O2LH4wiIm2F1k5w59h5GZ7TZV5fM8JsOSYVIyLQC8c/KlBWSanoCNoz4FZd8A4D9Z0dHBaqeGr0/Gd/qpusT6ep4DzhE0iviG4WI/jOMmfJt+zamady3HcLK8A14pSfsAL1m1XvaSg==;
Received: from e-14.cs.huji.ac.il
 ([132.65.116.46] helo=outmail.cs.huji.ac.il ident=exim)
 by kabab.cs.huji.ac.il with esmtp id 1u7Vsw-0002YJ-Q5
 for grub-devel@gnu.org; Wed, 23 Apr 2025 11:55:14 +0300
Received: from [209.85.208.53] (helo=mail-ed1-f53.google.com)
 by outmail.cs.huji.ac.il with esmtpsa id 1u7Vsw-00000000H1z-3E78
 for grub-devel@gnu.org; Wed, 23 Apr 2025 11:55:14 +0300
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-5e5e8274a74so9236091a12.1
 for <grub-devel@gnu.org>; Wed, 23 Apr 2025 01:55:14 -0700 (PDT)
X-Gm-Message-State: AOJu0YzSkbaseMvK5BKzfmuRVnGk+6k+PwX/FxO9wz9ttIMQD2Rc6IWJ
 gDPUfVqpPZa3WWk7x0nB8TW4Ut6paM89cl9d9/dhxN6eu9DRwWsoyS9548JGY1HLNjjFl3kHW5y
 Ze4snX2BLn3MlbP0AhKVPK7XEDbRh5sEGbu7r
X-Google-Smtp-Source: AGHT+IF6k+Ltylr7qMb1HW0bTtCxsRPJtzLnxqP32myMkpUPXoZ+UAjIWosLSNgk5mduO9YA1uEn9hElsQ43DDy5zQ8=
X-Received: by 2002:a05:6402:2681:b0:5f4:d57e:4ab6 with SMTP id
 4fb4d7f45d1cf-5f6285e6298mr14698303a12.24.1745398514115; Wed, 23 Apr 2025
 01:55:14 -0700 (PDT)
MIME-Version: 1.0
From: Yair Yarom <irush@cs.huji.ac.il>
Date: Wed, 23 Apr 2025 11:55:02 +0300
X-Gmail-Original-Message-ID: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
X-Gm-Features: ATxdqUHRSVFnT5PveTwRGyW1RTZtEtW23t12KFl08X2du7Ju0EhbhK8LlbomI_w
Message-ID: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
Subject: Testing for specific PCI devices
To: grub-devel@gnu.org
Received-SPF: none client-ip=132.65.116.210; envelope-from=irush@cs.huji.ac.il;
 helo=kabab.cs.huji.ac.il
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5882762745634771806=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5882762745634771806==
Content-Type: multipart/alternative; boundary="0000000000006d07fe06336e42d4"

--0000000000006d07fe06336e42d4
Content-Type: text/plain; charset="UTF-8"

Hi,

We have a netboot environment, and for some machines we need to add
different kernel parameters (or different initrd) according to specific
devices - usually network devices, iommu, etc. things that cannot be tuned
after the kernel is up.

For this we developed a 'testpci' grub command that can be used as an 'if'
condition test. Is this of any interest to the community? I'm not sure
what's the proper method for sending such ideas/patches.

Regards,
    Yair.

--0000000000006d07fe06336e42d4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,</div><div><br></div><div>We have a netboot enviro=
nment, and for some machines we need to add different kernel parameters (or=
 different initrd) according to specific devices - usually network devices,=
 iommu, etc. things that cannot be tuned after the kernel is up.<br></div><=
div><br></div><div>For this we developed a &#39;testpci&#39; grub command t=
hat can be used as an &#39;if&#39; condition test. Is this of any interest =
to the community? I&#39;m not sure what&#39;s the proper method for sending=
 such ideas/patches.</div><div><br></div><div>Regards,</div><div>=C2=A0=C2=
=A0=C2=A0 Yair.</div><div><br></div><br></div>

--0000000000006d07fe06336e42d4--


--===============5882762745634771806==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5882762745634771806==--

