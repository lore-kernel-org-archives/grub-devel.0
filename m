Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ns3lY-0008B8-Oh
	for mharc-grub-devel@gnu.org; Fri, 20 May 2022 10:38:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51264)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1ns3lR-00086X-A2
 for grub-devel@gnu.org; Fri, 20 May 2022 10:38:02 -0400
Received: from mail.efficios.com ([167.114.26.124]:48358)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1ns3lO-00066P-Uy
 for grub-devel@gnu.org; Fri, 20 May 2022 10:38:00 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id AC3DC3EF469
 for <grub-devel@gnu.org>; Fri, 20 May 2022 10:37:51 -0400 (EDT)
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10032)
 with ESMTP id 8nPzsejg0M62; Fri, 20 May 2022 10:37:50 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id 6743E3EEFF7;
 Fri, 20 May 2022 10:37:50 -0400 (EDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.efficios.com 6743E3EEFF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=default; t=1653057470;
 bh=iPczp9oLEsCn8PwzMiB0ZEwq81ZjB/LyqfXS/MM/c38=;
 h=From:To:Date:Message-Id:MIME-Version;
 b=pgiqiCo9yF+he2A+8NcZcL0SIorpORdnu66X+Dt2dKNiXN3k0Gw5riyFloEa9c1EG
 s7h6RmevtsyCVZ5p3dT9f/J6UhFYE45+dPx84FXF+I0QIfVjd75J+fkw2kb8EuvatL
 x7mUxRrC0LBH6mtlgw9fxPHoWfGk8XFy9v5fTRhBaJeL17jH6oXkFo42vtyccu3Mn5
 ASE5bqhXyG6BsPhmF6I5H+dcgWE1HoQ37PbK4Ci0Q8UB4P6ynNJQKlrb2Y9ndovomg
 aBYpC2wWmRH2fp2TObUjJjYrn614uHopv5d7+Rgr8KV2E4qsDh0LQBqt4tUG8CA7B0
 Q9QObhiqlrrrA==
X-Virus-Scanned: amavisd-new at efficios.com
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id JIPDxfs4tiju; Fri, 20 May 2022 10:37:50 -0400 (EDT)
Received: from thinkos.internal.efficios.com (192-222-180-24.qc.cable.ebox.net
 [192.222.180.24])
 by mail.efficios.com (Postfix) with ESMTPSA id 3F0E63EF485;
 Fri, 20 May 2022 10:37:50 -0400 (EDT)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: grub-devel@gnu.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [RFC PATCH v3 0/5] grub-mkconfig: Fix quadratic algorithm for sorting
 menu items
Date: Fri, 20 May 2022 10:37:36 -0400
Message-Id: <20220520143741.217690-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=167.114.26.124;
 envelope-from=mathieu.desnoyers@efficios.com; helo=mail.efficios.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 20 May 2022 14:38:03 -0000

This series of patches fixes a O(n^2) algorithm in the menu items
generation scripts.

Testing is still needed on linux_xen, hurd, and kfreebsd.

Mathieu

Mathieu Desnoyers (5):
  grub-mkconfig linux: Fix quadratic algorithm for sorting menu items
  grub-mkconfig linux_xen: Fix quadratic algorithm for sorting menu
    items
  grub-mkconfig hurd: Fix quadratic algorithm for sorting menu items
  grub-mkconfig kfreebsd: Fix quadratic algorithm for sorting menu items
  Cleanup: grub-mkconfig_lib: remove unused version comparison functions

 util/grub-mkconfig_lib.in   | 59 +++----------------------------------
 util/grub.d/10_hurd.in      | 14 +++++----
 util/grub.d/10_kfreebsd.in  | 12 +++++---
 util/grub.d/10_linux.in     | 12 +++++---
 util/grub.d/20_linux_xen.in | 18 ++++++-----
 5 files changed, 39 insertions(+), 76 deletions(-)

--=20
2.30.2


