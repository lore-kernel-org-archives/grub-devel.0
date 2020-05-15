Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jZRJ5-0003d0-Ny
	for mharc-grub-devel@gnu.org; Thu, 14 May 2020 23:46:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55950)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jZRJ4-0003Zl-GQ
 for grub-devel@gnu.org; Thu, 14 May 2020 23:46:42 -0400
Received: from relay01.mx.bawue.net ([193.7.176.67]:60902 helo=smtp.bawue.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jZRJ3-0000MV-L7
 for grub-devel@gnu.org; Thu, 14 May 2020 23:46:42 -0400
Received: from infty.fritz.box (p5b17584c.dip0.t-ipconnect.de [91.23.88.76])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id B04E720942;
 Fri, 15 May 2020 05:46:34 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [MULTIBOOT2 SPEC PATCH v4 06/27] multiboot2: Remove unnecessary
 definition of CC
Date: Fri, 15 May 2020 05:43:29 +0200
Message-Id: <20200515034349.133092-7-hun@n-dimensional.de>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <20200515034349.133092-1-hun@n-dimensional.de>
References: <20200515034349.133092-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.75
 (A93B943C) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.67; envelope-from=hun@n-dimensional.de;
 helo=smtp.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/14 23:46:23
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 15 May 2020 03:46:43 -0000

Remove the unnecessary separate definition of CC by AC_CHECK_TOOL.

AC_CHECK_TOOL(CC, gcc) might have been necessary back in 1999 when
this line has been written, but AC_PROG_CC has since taken over
defining CC so we do not need AC_CHECK_TOOL for this any more.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>

diff --git a/configure.ac b/configure.ac
index 37b220d0c..d8e08597d 100644
--- a/configure.ac
+++ b/configure.ac
@@ -22,7 +22,6 @@ AM_INIT_AUTOMAKE([1.10.1])
 # Programs
 #
 
-AC_CHECK_TOOL([CC], [gcc])
 AC_PROG_CC
 AM_PROG_AS
 
-- 
2.26.2


