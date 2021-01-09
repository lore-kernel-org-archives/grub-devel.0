Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kyJ1H-0000Hc-34
	for mharc-grub-devel@gnu.org; Sat, 09 Jan 2021 13:31:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52610)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.monaco@autistici.org>)
 id 1kyJ17-0000Av-UM
 for grub-devel@gnu.org; Sat, 09 Jan 2021 13:31:14 -0500
Received: from devianza.investici.org ([198.167.222.108]:49035)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.monaco@autistici.org>)
 id 1kyJ0Y-0000Vh-5o
 for grub-devel@gnu.org; Sat, 09 Jan 2021 13:31:13 -0500
Received: from mx2.investici.org (unknown [127.0.0.1])
 by devianza.investici.org (Postfix) with ESMTP id 4DCpSC4mk0z6vGV
 for <grub-devel@gnu.org>; Sat,  9 Jan 2021 18:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=autistici.org;
 s=stigmate; t=1610217035;
 bh=LJjX3FdRKPIIpbukpBxmoWwDgEenNxiplDmh3gj6TGo=;
 h=From:To:Subject:Date:From;
 b=W19ntNe48Jd7yte9D1Yje5fJfsOqqMkTM0kbF27h/jgMqtHzr8l9Zhv6/DdF68FuH
 lJCTQKVafHG597gWGA23koE+BtP2aDiWiyq8PJWzmMbghiICC99SjyhNwT3sNfsiWO
 wTiP9SvmAFd+tj8xqbVcd3pnaszo4h5iuWXsNbQg=
Received: from [198.167.222.108] (mx2.investici.org [198.167.222.108])
 (Authenticated sender: andrea.monaco@autistici.org) by localhost (Postfix)
 with ESMTPSA id 4DCpSC3Tzyz6vG5
 for <grub-devel@gnu.org>; Sat,  9 Jan 2021 18:30:35 +0000 (UTC)
From: "Andrea G. Monaco" <andrea.monaco@autistici.org>
To: grub-devel@gnu.org
Subject: [PATCH] Add a link to environment variables inside docs
Date: Sat, 09 Jan 2021 19:30:34 +0100
Message-ID: <87v9c6x8s5.fsf@autistici.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=198.167.222.108;
 envelope-from=andrea.monaco@autistici.org; helo=devianza.investici.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sat, 09 Jan 2021 18:31:14 -0000


This is trivial, but it might save some time to beginners. Please
consider for insertion.

Cheers,
Andrea Monaco


---
 docs/grub.texi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index eeac9b2ce..99343d272 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5121,7 +5121,9 @@ This command is only available on PC BIOS systems.
 
 @deffn Command set [envvar=value]
 Set the environment variable @var{envvar} to @var{value}. If invoked with no
-arguments, print all environment variables with their values.
+arguments, print all environment variables with their values. For the list of
+environment variables currently used by GRUB itself see the relevant section
+@pxref{Environment}.
 @end deffn
 
 
-- 
2.20.1

