Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nZ99D-0007VF-Af
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2022 06:32:23 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45004)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nZ997-0007Fc-98
 for grub-devel@gnu.org; Tue, 29 Mar 2022 06:32:17 -0400
Received: from rateau.libregerbil.fr ([195.154.177.100]:35424
 helo=mx.libregerbil.fr)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1nZ995-0000XY-BD
 for grub-devel@gnu.org; Tue, 29 Mar 2022 06:32:16 -0400
Received: from seau.ir5.eu (lfbn-idf1-1-2296-111.w92-151.abo.wanadoo.fr
 [92.151.91.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (Client did not present a certificate)
 by mx.libregerbil.fr (Postfix) with ESMTPSA id 4KSQqF1JPkz33Gd
 for <grub-devel@gnu.org>; Tue, 29 Mar 2022 12:32:08 +0200 (CEST)
From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/3] grub-probe: improve support of LUKS2
Date: Tue, 29 Mar 2022 12:31:55 +0200
Message-Id: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
X-Mailer: git-send-email 2.35.1
MIME-Version: 1.0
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
X-List-Received-Date: Tue, 29 Mar 2022 10:32:18 -0000

v2 updates:
 * grub-fs-tester: remove extraneous 'sleep' and 'tail'
 * add LUKS and LUKS2 fs tests
 * the patches have been rebased on top of the master branch


On 09/02/2022 07.20, Glenn Washburn wrote:
> Why do this here instead of leaving this function alone and doing the
> pipe and -C arg below when calling run_grubfstest?

I kept the changes within the run_it bash function because the
run_grubfstest function is called many times and each call should have
been updated. Do you prefer it changed everywhere?


Tested with:

  $ ./bootstrap && ./configure && make
  $ make luks_test luks2_test
  $ sudo ./luks_test
  $ sudo ./luks2_test

Pierre-Louis Bonicoli (3):
  grub-fs-tester: add luks1 and luks2 support
  commands/probe: improve support of LUKS2 devices
  grub-core/kern/disk.c: handle LUKS2 devices

 .gitignore                          |  2 ++
 Makefile.util.def                   | 12 ++++++++
 grub-core/kern/disk.c               |  4 ++-
 grub-core/osdep/devmapper/getroot.c |  6 ++--
 tests/luks2_test.in                 | 23 +++++++++++++++
 tests/luks_test.in                  | 23 +++++++++++++++
 tests/util/grub-fs-tester.in        | 46 +++++++++++++++++++++++++++--
 7 files changed, 111 insertions(+), 5 deletions(-)
 create mode 100644 tests/luks2_test.in
 create mode 100644 tests/luks_test.in

-- 
2.35.1


