Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a4v9v-0001A2-SJ
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2015 13:32:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47231)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4v9t-00019W-LL
	for grub-devel@gnu.org; Fri, 04 Dec 2015 13:32:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4v9s-0005RE-L7
	for grub-devel@gnu.org; Fri, 04 Dec 2015 13:32:41 -0500
Received: from mail.base45.de ([2001:67c:2050:310::a:2]:60837)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4v9s-0005Qm-ER
	for grub-devel@gnu.org; Fri, 04 Dec 2015 13:32:40 -0500
Received: from [2001:1a80:2259:2b1a:6042:6096:1de7:42c6] (helo=lazus.yip)
	by mail.base45.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA256:128)
	(Exim 4.82) (envelope-from <lynxis@fe80.eu>)
	id 1a4v9m-0005Bc-1H; Fri, 04 Dec 2015 19:32:34 +0100
From: Alexander Couzens <lynxis@fe80.eu>
To: grub-devel@gnu.org
Subject: [PATCH v3 0/3] reproducible builds
Date: Fri,  4 Dec 2015 19:32:19 +0100
Message-Id: <1449253942-29510-1-git-send-email-lynxis@fe80.eu>
X-Mailer: git-send-email 2.6.3
In-Reply-To: <1449245444-17579-1-git-send-email-lynxis@fe80.eu>
References: <1449245444-17579-1-git-send-email-lynxis@fe80.eu>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:67c:2050:310::a:2
Cc: Alexander Couzens <lynxis@fe80.eu>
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
X-List-Received-Date: Fri, 04 Dec 2015 18:32:42 -0000

Changelog:

- v2:
 - 3/3: rewrite commit message
 - 3/3: rename variable into SOURCE_DATE_EPOCH
- v3:
 - */3: initialize fixed_time argument
 - 1+2/3: remove argument letter '-t' only --fixed-time works
 - 1+2/3: initialize fixed_time = -1

Alexander Couzens (3):
  mkstandalone: add argument --fixed-time to override mtime of files
  mkrescue: add argument --fixed-time to get reproducible uuids
  Makefile/coreboot use SOURCE_DATE_EPOCH as time source if set

 Makefile.am              |  2 +-
 util/grub-mkrescue.c     | 16 +++++++++++++++-
 util/grub-mkstandalone.c | 15 ++++++++++++++-
 3 files changed, 30 insertions(+), 3 deletions(-)

-- 
2.6.3


