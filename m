Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l3HVf-0007D8-NV
	for mharc-grub-devel@gnu.org; Sat, 23 Jan 2021 06:55:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <serviceprovider.tester@gmail.com>)
 id 1l3HVd-0007Ak-VB
 for grub-devel@gnu.org; Sat, 23 Jan 2021 06:55:17 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a]:38123)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <serviceprovider.tester@gmail.com>)
 id 1l3HVY-0002lV-N5
 for grub-devel@gnu.org; Sat, 23 Jan 2021 06:55:17 -0500
Received: by mail-oi1-x22a.google.com with SMTP id h6so7839596oie.5
 for <grub-devel@gnu.org>; Sat, 23 Jan 2021 03:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=DOtw/g7Ua+nhDEVqakRQLEncqOZMxEuMSxoG9eVj+Pg=;
 b=lHaymr8P84tHjm1/URvpMt326ZxqTddvoQoMNlqM93hiieqoeMBgwuQd+qXbx9otx9
 6B6Oi5R/DQO56Og0EWwC4P3CymOn7D67VxLYRToJtVrnwv8JqgNJ0PhPeNtNgw3Avx5/
 qCwCPWe85nS8zFoN5bjUwaSf2bqNkTSuxUWe+1f6mg6tz4+5knjY0lLV2DA2naH9jn4g
 GT4iHa00Xt8uNCZkS/lnvT9N7e1Wuf+oqSCJrj63l5RHNLjQr+CuXzpaEhr1Zy81zcWx
 pA0ONLZIIwaBoxbWmoyjhaE9+LHMdkBaiizMEySWo9EPWB4vSZFq4DJibSNLbiZt2dZm
 zEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=DOtw/g7Ua+nhDEVqakRQLEncqOZMxEuMSxoG9eVj+Pg=;
 b=RNjanGHAPzUlQJjHI7XGrsLhjBrBoK553DrXYe05LCKD3Ge+75zrq/oZOoZ/zEfsWU
 wX70i4s2XJbecZ9Yan/KAnYNSsRzG7DAg+E0eyyIN4sPGGnQY6G2RTfx+ugM84sh/ARk
 NTDXMUDVC+zHnT6Jdq1myCAOsYfYt9+Bv7SmC2brSzxoV/XhtfVd4B1eq/ruWjnCKa/j
 nZIWyCfO1OfxmAlqWWIo1iBm5eZ/ePng00isPsil6f+B/Um74F9tf5C9dcA6yuCSStsK
 5xUC2PUsavu/zs2RSqtGX+2P7KMZ5kt0cW5A8i2uo6URGRIteseqVWhGjlYVOoaEIv0o
 G7zA==
X-Gm-Message-State: AOAM532BJvYigOL5+BWJvJ6aOWxcOUW4StV5GGN/1E/klwuORNvrrISd
 aH5+RsU5AdILcMGhhZ8O3B165DN+mn8H1jUBtgggj/2rzZA=
X-Google-Smtp-Source: ABdhPJyWZi3k356WMkTVkTav3n4QT7d4/jJMDGc6tey0uYnL4w94BoTzk25l4W2WhjfQsabfXf+1sT7NB5G0p3WEzWY=
X-Received: by 2002:aca:b755:: with SMTP id h82mr5816869oif.5.1611402910664;
 Sat, 23 Jan 2021 03:55:10 -0800 (PST)
MIME-Version: 1.0
From: Harsh chopra <serviceprovider.tester@gmail.com>
Date: Sat, 23 Jan 2021 17:24:59 +0530
Message-ID: <CAPEbqj6vdcEiibmE6je9WfhUm=xzQYH5vWcaAKsZMmbTYkUrRw@mail.gmail.com>
Subject: Willing to Contribute to GNU GRUB
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=serviceprovider.tester@gmail.com; helo=mail-oi1-x22a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 23 Jan 2021 11:55:18 -0000

Hi,
My name is Harshit Chopra, I want to contribute to the GNU GRUB
project. Before my journey starts as a contributor I wanted to know
about the 'Request for Inclusion' form, it has to be submitted in
order to contribute to the project[GNU GRUB] ? Also how are bugs
assigned to a contributor ?

