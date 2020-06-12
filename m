Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjpzx-00077P-0D
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 16:09:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53596)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1jjpzv-00076C-Vb
 for grub-devel@gnu.org; Fri, 12 Jun 2020 16:09:55 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:34346)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1jjpzu-0001EM-6u
 for grub-devel@gnu.org; Fri, 12 Jun 2020 16:09:55 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 05CK384r001180
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to :
 subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=bzuYnS8qFXrKaAdIZ4OP/bWt8iFxyzOCGKgIF/vZY8c=;
 b=tuAPsg/ZRKIX4Z4WIN9fhKbsPAzfCQoX2vWVA3FiTZ4Ll8OhSf6WgdJa7G5ROOC8dm6T
 hEtqHP146IM86zSfThDo/f8j8XbQ1LMaCIOu/fTqLF4PjMlOnKkWQokHy36rfV6xFGUK
 7Fe1vWmqE5B30uNJViZeBA//JEpnjWf/hrrX/9BEhzXehYSD0N7Sh5BsjLpoolXXvMUO
 u9rV2rCfIqnF+vmFx5wWU5gbY9ZNf2HFki7HX37T96ql3gMa0qT+ghBaKpnKJRaVeZp8
 PiESRPjdsKyfltFm+t/lv6xbeI1LOj98c7Ou8t7PPeM1tq7P4kCO+VmYFEEQQJum8S13 1w== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 31jepp8krn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:52 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 05CK7iOe001469
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:52 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3020.oracle.com with ESMTP id 31mgfgr5ud-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:52 +0000
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 05CK9pH5025234
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:51 GMT
Received: from char.us.oracle.com (/10.152.32.25)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 12 Jun 2020 13:09:51 -0700
Received: by char.us.oracle.com (Postfix, from userid 1000)
 id 3681C6A0100; Fri, 12 Jun 2020 16:10:35 -0400 (EDT)
Date: Fri, 12 Jun 2020 16:10:35 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/3] Add tests for cmdline module
Message-ID: <20200612201034.GB14886@char.us.oracle.com>
References: <CAEaD8JMhAk61QcGhD2Q_k8X=Jba_sKhqKJ9kq_YYv9v6tzwYAA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMhAk61QcGhD2Q_k8X=Jba_sKhqKJ9kq_YYv9v6tzwYAA@mail.gmail.com>
User-Agent: Mutt/1.9.1 (2017-09-22)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9650
 signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 phishscore=0
 mlxscore=0 suspectscore=2 mlxlogscore=999 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2004280000
 definitions=main-2006120145
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9650
 signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 suspectscore=2
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 impostorscore=0
 malwarescore=0 mlxscore=0 cotscore=-2147483648 adultscore=0 spamscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2004280000 definitions=main-2006120145
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=konrad.wilk@oracle.com; helo=aserp2120.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/12 15:04:44
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -63
X-Spam_score: -6.4
X-Spam_bar: ------
X-Spam_report: (-6.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 12 Jun 2020 20:09:56 -0000

On Fri, Jun 12, 2020 at 05:14:23PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> -- 
> Regards
> Vladimir 'phcoder' Serbinenko


From 69e11c5a68e75c9f48953e320cddbdf3e7f9eb46 Mon Sep 17 00:00:00 2001
>From: Vladimir Serbinenko <phcoder@gmail.com>
>Date: Fri, 12 Jun 2020 17:09:44 +0200
>Subject: [PATCH 3/3] Add tests for cmdline module
>
>Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
>---
> grub-core/Makefile.core.def           | 12 +++++
> grub-core/tests/loader_cmdline_test.c | 69 +++++++++++++++++++++++++++
> 2 files changed, 81 insertions(+)
> create mode 100644 grub-core/tests/loader_cmdline_test.c
>
>diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>index 166b444c7..5038e03be 100644
>--- a/grub-core/Makefile.core.def
>+++ b/grub-core/Makefile.core.def
>@@ -1823,6 +1823,13 @@ module = {
>   enable = noemu;
> };
> 
>+/* Special case for emu so we always have cmdline available for the tests.  */
>+module = {
>+  name = cmdline_lib;
>+  common = lib/cmdline.c;
>+  enable = emu;
>+};
>+
> module = {
>   name = fdt;
>   efi = loader/efi/fdt.c;
>@@ -2119,6 +2126,11 @@ module = {
>   common = tests/strtoull_test.c;
> };
> 
>+module = {
>+  name = loader_cmdline_test;
>+  common = tests/loader_cmdline_test.c;
>+};
>+
> module = {
>   name = setjmp_test;
>   common = tests/setjmp_test.c;
>diff --git a/grub-core/tests/loader_cmdline_test.c b/grub-core/tests/loader_cmdline_test.c
>new file mode 100644
>index 000000000..c3f6bcebe
>--- /dev/null
>+++ b/grub-core/tests/loader_cmdline_test.c
>@@ -0,0 +1,69 @@
>+/*
>+ *  GRUB  --  GRand Unified Bootloader
>+ *  Copyright (C) 2013  Free Software Foundation, Inc.

2013?


