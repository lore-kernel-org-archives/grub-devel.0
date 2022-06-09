Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nzNF1-0007yL-8B
	for mharc-grub-devel@gnu.org; Thu, 09 Jun 2022 14:50:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46532)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1nzNEt-0007r9-UX
 for grub-devel@gnu.org; Thu, 09 Jun 2022 14:50:39 -0400
Received: from mail.efficios.com ([167.114.26.124]:43126)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1nzNEn-0000Re-1y
 for grub-devel@gnu.org; Thu, 09 Jun 2022 14:50:37 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id D8260412A64;
 Thu,  9 Jun 2022 14:50:27 -0400 (EDT)
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10032)
 with ESMTP id o0ZlU7GjaguS; Thu,  9 Jun 2022 14:50:27 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id 584AA412E03;
 Thu,  9 Jun 2022 14:50:27 -0400 (EDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.efficios.com 584AA412E03
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=default; t=1654800627;
 bh=iPczp9oLEsCn8PwzMiB0ZEwq81ZjB/LyqfXS/MM/c38=;
 h=From:To:Date:Message-Id:MIME-Version;
 b=cVhx8U6MG/1APs2PiSgQgt1MnTQ/AB4oakUkv+P2k6Gwa6pbS4lbLHlRpdLxYVNBo
 2J21HzZvSTsnbxuHmiy7bB6X3CPAsT3y+NjFFFGT7AH9itabBulw81Cqij8M9C8Fek
 +zCFeC7cu19v6f9EpaGaTqAEfNNT/XsvoWc/BLwVFelgdR/vNwApifQ5MtN4uxd9Pk
 3Skmk3jt8pBoaNJ26TlElQuM4AnEN/FS/RioIusJ4h4rmZ1PdHyclaz4WrIf04BDmu
 RJvTOl5oDC/sR16lVqZ3qcLiEyprjKIet8yagsc4QNEDABwIb3YnvYD9wb5vAbilxy
 epYdTUqQtx5/w==
X-Virus-Scanned: amavisd-new at efficios.com
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id pO96dwQi_glb; Thu,  9 Jun 2022 14:50:27 -0400 (EDT)
Received: from thinkos.internal.efficios.com (192-222-180-24.qc.cable.ebox.net
 [192.222.180.24])
 by mail.efficios.com (Postfix) with ESMTPSA id 21F02412F02;
 Thu,  9 Jun 2022 14:50:27 -0400 (EDT)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH v5 0/5] grub-mkconfig: Fix quadratic algorithm for sorting
 menu items
Date: Thu,  9 Jun 2022 14:50:19 -0400
Message-Id: <20220609185024.447922-1-mathieu.desnoyers@efficios.com>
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
X-List-Received-Date: Thu, 09 Jun 2022 18:50:41 -0000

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


