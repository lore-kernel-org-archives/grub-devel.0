Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nFfnO-00075H-C9
	for mharc-grub-devel@gnu.org; Thu, 03 Feb 2022 12:21:22 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53836)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nFfnK-000727-V9
 for grub-devel@gnu.org; Thu, 03 Feb 2022 12:21:19 -0500
Received: from rateau.libregerbil.fr ([195.154.177.100]:41040
 helo=mx.libregerbil.fr)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nFfnH-0006NI-7n
 for grub-devel@gnu.org; Thu, 03 Feb 2022 12:21:18 -0500
Received: from seau.ir5.eu (unknown [62.23.86.66])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (Client did not present a certificate)
 by mx.libregerbil.fr (Postfix) with ESMTPSA id 4JqQS640kKz32k7
 for <grub-devel@gnu.org>; Thu,  3 Feb 2022 18:21:10 +0100 (CET)
From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
To: grub-devel@gnu.org
Subject: [PATCH 0/3] grub-probe: improve support of LUKS2
Date: Thu,  3 Feb 2022 18:21:02 +0100
Message-Id: <20220203172105.2582124-1-pierre-louis.bonicoli@libregerbil.fr>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.154.177.100;
 envelope-from=pierre-louis.bonicoli@libregerbil.fr; helo=mx.libregerbil.fr
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Feb 2022 17:21:19 -0000

This patch series improves support of LUKS2 for grub-probe command.

Related:
- https://lists.gnu.org/archive/html/grub-devel/2020-05/msg00238.html
- https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00017.html

Marc Dequènes (Duck) encountered this issue with Debian Bullseye while
trying to migrate from LUKS1 to LUKS2:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1000948


Pierre-Louis Bonicoli (3):
  grub-fs-tester: add luks1 and luks2 support
  commands/probe: improve support of LUKS2 devices
  grub-core/kern/disk.c: handle LUKS2 devices

 grub-core/kern/disk.c               |  4 +-
 grub-core/osdep/devmapper/getroot.c |  6 ++-
 tests/util/grub-fs-tester.in        | 58 +++++++++++++++++++++++++++--
 3 files changed, 62 insertions(+), 6 deletions(-)

-- 
2.34.1


