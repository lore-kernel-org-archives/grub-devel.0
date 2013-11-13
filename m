Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgeRj-0000Df-CG
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 12:41:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44656)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgeRc-0000DQ-Px
	for grub-devel@gnu.org; Wed, 13 Nov 2013 12:41:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgeRV-0005JZ-CN
	for grub-devel@gnu.org; Wed, 13 Nov 2013 12:41:36 -0500
Received: from mail-we0-f178.google.com ([74.125.82.178]:48733)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgeRV-0005JO-6X
	for grub-devel@gnu.org; Wed, 13 Nov 2013 12:41:29 -0500
Received: by mail-we0-f178.google.com with SMTP id u57so274830wes.23
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 09:41:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=CzW0KeKNUG3LwzSwa04jclE/y50sV3Z6+Zorn//keFw=;
	b=SD73h1hFQX0mpEGGPs/Zy+f6wr231i4GoAxPb9cLaS957cMjJnZSyUwWkMUFuPbprz
	smJmrRV/LpazbPRvCYPJMVBE6ABIfpIirqIvu66eUqJbDhjj+kwRkSxWbGU/XiG/uLtz
	WZvad2EK5L//B7gilAFzP281s7o9pgIGUVD1zA+rWKO61Uc3MhSMw4L2dp4DXS87lU/n
	vnJTIudmTyatTndkz6YR6zhyR3GzMz2qsJG1SObbG53zrJNniKAMxzU0+VNcUaXLdLBs
	bk6Jgd0UiHCAW+jdDIQVxMRVcjJd1U/VdA8RSZwbYfAzlIOxGY2hwu8NyxX5YslqP2dH
	sNvQ==
X-Gm-Message-State: ALoCoQmbZXRZ1UQ+XRrffMJbn4BgLC0Kv78/4qm1nhsJfPBezFoasmPcZnk8xmLhbAkwqUiEqodI
X-Received: by 10.180.83.228 with SMTP id t4mr21574037wiy.12.1384364488155;
	Wed, 13 Nov 2013 09:41:28 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id
	ll10sm57689872wic.9.2013.11.13.09.41.26 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 09:41:27 -0800 (PST)
Date: Wed, 13 Nov 2013 18:41:40 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: .gitignore additions?
Message-ID: <20131113174140.GB12459@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.178
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Nov 2013 17:41:42 -0000

Hi there,

Since the migration to git, I end up with a lot of untracked files after
a build. The below gets rid of them:

diff --git a/.gitignore b/.gitignore
index e7251ff..1985a6e 100644
--- a/.gitignore
+++ b/.gitignore
@@ -127,6 +127,7 @@ mod-*.c
 missing
 netboot_test
 *.o
+*.a
 ohci_test
 partmap_test
 pata_test
@@ -161,10 +162,10 @@ depcomp
 mdate-sh
 texinfo.tex
 grub-core/lib/libgcrypt-grub
-**/.deps
-**/.deps-util
-**/.deps-core
-**/.dirstamp
+.deps
+.deps-util
+.deps-core
+.dirstamp
 Makefile.util.am
 contrib
 grub-core/bootinfo.txt

/
    Leif

