Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqmT8-0007yw-NZ
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2010 08:31:10 -0400
Received: from [140.186.70.92] (port=58114 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqmT5-0007rt-2p
	for grub-devel@gnu.org; Wed, 01 Sep 2010 08:31:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1OqmT3-00072H-H1
	for grub-devel@gnu.org; Wed, 01 Sep 2010 08:31:06 -0400
Received: from smtpout01s1.x-echo.com ([193.252.149.37]:35388)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1OqmT3-00071Z-Bm
	for grub-devel@gnu.org; Wed, 01 Sep 2010 08:31:05 -0400
Received: from colinux.localdomain (localhost.localdomain [127.0.0.1])
	by colinux.localdomain (SMTP Server) with ESMTP id 7D1C01000E
	for <grub-devel@gnu.org>; Wed,  1 Sep 2010 14:25:40 +0200 (CEST)
To: grub-devel@gnu.org
From: Yves Blusseau <blusseau@zetam.org>
Date: Wed, 01 Sep 2010 14:25:40 +0200
Message-ID: <20100901122511.7615.48954.stgit@colinux.localdomain>
User-Agent: StGit/0.15-97-g9680
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-AV-Checked: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH 0/2] Add some usefull variables
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Sep 2010 12:31:08 -0000

Hi, i have defined some usefull variables in configure.ac, so they can be
used in the script or source files.

---

 ChangeLog.new-variables     |    2 ++
 ChangeLog.use-new-variables |    6 ++++++
 configure.ac                |   15 +++++++++++++++
 util/grub-install.in        |   19 +++----------------
 util/grub-mkconfig.in       |   16 +++-------------
 util/grub-reboot.in         |   16 ++--------------
 util/grub-set-default.in    |   16 ++--------------
 7 files changed, 33 insertions(+), 57 deletions(-)
 create mode 100644 ChangeLog.new-variables
 create mode 100644 ChangeLog.use-new-variables

-- 
Yves Blusseau

