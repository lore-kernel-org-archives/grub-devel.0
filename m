Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY7n7-0004Zk-Lx
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 07:39:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53506)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY7n3-0004ZZ-4Z
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:39:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY7mz-00012I-AB
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:39:41 -0400
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:37661)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hY7my-0000j1-BC
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:39:37 -0400
Received: by mail-wm1-x342.google.com with SMTP id 22so6126911wmg.2
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 04:39:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=AEU+1T+UDeEPJs5EY7S1fSEw8l638PqwyhmwLBygDas=;
	b=BDd6x4RgtmJqWLMbLA6pfGCo0w8VL6rZkGEH0Nu7C4kgAtfv/AZ7l6mt8GY73LlahO
	U5kPw00hLkX5bKD6ZDj9nkT/eSIVMOnONTTJ4xWXWMgEJ6OdRkgF+fjTTBl/3wbq+qz4
	lDyFK3OjBpD8qGtMCfk8YT4B3JS0KdXyj2ys6QjCtZWyrFUB839haT7sOHviwwaPLY0g
	qyxqxp5YHObbwCzioGG77RBbuIKdPCeyYh4ALakepgl5IaWsRG84CP1iRRZJxA3yIxh6
	AZojqqJt+3y9bijONVdm7myEiu0BL6HXlepzKvg3aMomRoHCGImzzI/8Eorar2lXNsYE
	iLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=AEU+1T+UDeEPJs5EY7S1fSEw8l638PqwyhmwLBygDas=;
	b=WVim6J9Dujr1QrgunMMtLqmrMCWhXmspgdVTVGj9fP0cazu0Z8AZafbwiV5ybvCBqi
	OYgq5AKqVqlLiP/Mbh1ePLWn7o4MBN8UVkjrX3vuoCd+QUpfOAv5m4xyoIS4z/PXZaXj
	iPTu5oRZUF08A0V72Ye6mPAAjelhTyICdm/pD13Yd369QXy5MT2cQ9aCXy3cKp3oELnL
	PPZJZilB/E7ucpPwEurOAUHFyW750ePbsxnsmsGHGavHrD9BfFSBjzqeHbk7LD9SNx5f
	h4HBsK9oUyIUG4lhD5yjrFWgk/9muZIeImQ7IQiJ51u383OiFny1uIadl36a+eKpwEbf
	bfOg==
X-Gm-Message-State: APjAAAU0umQzmmkWOyNltYSh2W+Xqjt6UAHVw3TGmfGCeHd2I7OO7t6v
	/9OHxN/eBmi4pBj9oP+SnMbNhB8M/sP4cg==
X-Google-Smtp-Source: APXvYqzkbrE1/mtVJc706ZvwWWgvUSXbm1Eu8G9lNdRSQ1oLB0SS3la/uQ09Vyx0OIGw4leks8pALw==
X-Received: by 2002:a7b:cb48:: with SMTP id v8mr17346112wmj.108.1559648358792; 
	Tue, 04 Jun 2019 04:39:18 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id f8sm9620911wrx.11.2019.06.04.04.39.17
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 04 Jun 2019 04:39:17 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Alexander Graf <agraf@csgraf.de>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH] configure: disable arm movw/movt relocations for GCC
Date: Tue,  4 Jun 2019 12:39:16 +0100
Message-Id: <20190604113916.31758-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Tue, 04 Jun 2019 11:39:44 -0000

When building for arm, we already disable movw/movt relocations for clang,
since they are incompatible with PE.

When building with bare metal GCC toolchains (like the one used in the
travis ci scripts), we end up with these relocations again. So add an
additional test for the '-mword-relocations' flag used by GCC.

Reported-by: Alexander Graf <agraf@csgraf.de>
Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---

Note: unless this is added before the travis-ci set, the arm ci build
will fail when enabled.

---

 configure.ac | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 08b518fcc..e7725a546 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1198,7 +1198,8 @@ if test "x$target_cpu" = xarm; then
   AC_CACHE_CHECK([for options to disable movt and movw], grub_cv_target_cc_mno_movt, [
     grub_cv_target_cc_mno_movt=no
     for cand in "-mno-movt" \
-		"-mllvm -arm-use-movt=0"; do
+		"-mllvm -arm-use-movt=0" \
+		"-mword-relocations"; do
       if test x"$grub_cv_target_cc_mno_movt" != xno ; then
         break
       fi
-- 
2.11.0


