Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o0kk6-0008Af-TV
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41354)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1o0kk0-00082Q-Ab
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:28 -0400
Received: from mail.efficios.com ([167.114.26.124]:34582)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1o0kjv-0003Uo-QK
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:27 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id CEC3D3B1625;
 Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10032)
 with ESMTP id hnG7njx9ZFsC; Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id 84FC13B157C;
 Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.efficios.com 84FC13B157C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=default; t=1655129301;
 bh=tE1yAyT7G1HNwBm7uASukTlFPXWXpwvquojVHN1Tsww=;
 h=From:To:Date:Message-Id:MIME-Version;
 b=D+9lqMZyVTCK7aA7w15l9mw6Cl+qrzeKCHEQH9e4zBhIY6K+q5TDnWsSmdZ4Kj7vT
 CeWbiHyFq8pfcizwNGEoPKiMkc2Z9/WSPC+6dtOXPqIBaw9gAPw0iekCDyE1EOOWiF
 6qBSoTY3Ap6DsNerlmYQaG7UyKrEXabzf/vkGLiYvUhRnmD6W+nJcC8PcK5LpzOH0K
 ebbvAXtSe1pQjoInpqVfnlX7+vysFlSSCyBJpx25JpFpTvSInWeicjjNhop4AKCVMc
 DeWNqxSGD8QC1NGtZw1KCtiLfBS6/UlHRrKcR16LeVtsLyTBh/PqHXQp+l+5FsObiL
 EPbI25W1wNH8g==
X-Virus-Scanned: amavisd-new at efficios.com
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id u2yWfBXBvqpn; Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
Received: from thinkos.internal.efficios.com (192-222-180-24.qc.cable.ebox.net
 [192.222.180.24])
 by mail.efficios.com (Postfix) with ESMTPSA id 552D53B1916;
 Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH v6 0/5] grub-mkconfig: Fix quadratic algorithm for sorting
 menu items
Date: Mon, 13 Jun 2022 10:08:21 -0400
Message-Id: <20220613140826.571036-1-mathieu.desnoyers@efficios.com>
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
X-List-Received-Date: Mon, 13 Jun 2022 14:08:28 -0000

This series of patches fixes a O(n^2) algorithm in the menu items
generation scripts.

Since v5, add Tested-by tags, and update patch 1 to apply bash best
practices.

Testing is still needed on kfreebsd.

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


