Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o0kk8-0008Ds-9a
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41374)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1o0kk4-00085J-KD
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:33 -0400
Received: from mail.efficios.com ([167.114.26.124]:34648)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1o0kjx-0003V2-0T
 for grub-devel@gnu.org; Mon, 13 Jun 2022 10:08:30 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id 823F63B1626;
 Mon, 13 Jun 2022 10:08:24 -0400 (EDT)
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10032)
 with ESMTP id rxspv4fAgVSu; Mon, 13 Jun 2022 10:08:24 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1])
 by mail.efficios.com (Postfix) with ESMTP id EBFE53B18FD;
 Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.efficios.com EBFE53B18FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=default; t=1655129301;
 bh=QRzRyqAui169XaK8PTb6rYY8WLbITyWliMOwcSiti5M=;
 h=From:To:Date:Message-Id:MIME-Version;
 b=aXbTFm8gvDfLfPsDlmxfZFSntxqst3D7g3W7gG2CHDP2y44PltecnS4oCeluFEecu
 q/fud8P7LiuDfiWw2gFirRnMIbNmE/A1cOpF6KZyIGJy04h0KN3DQ5uqH/wrmaqsE5
 Qzyf9PYmXquWy3QlPveTk5QqCJInS2vRtZ8jFW6zv1PpYV03z4a4A1axX1Ur1+I5ng
 s+hJENlsdX8Y+NpWLUoLFXo9CsEYn+TV0GKksEWFr+4yjBT3dITbSRDDdpF4wk61L4
 h5kf6XvttxQ5z3lV90e6bygMSrNeZZpPCeg7Bai9qPMr4yXuA2KyzBcKNHVfWiLDz1
 YlpNhaOBOmG5w==
X-Virus-Scanned: amavisd-new at efficios.com
Received: from mail.efficios.com ([127.0.0.1])
 by localhost (mail03.efficios.com [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id b95ercnX4fG6; Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
Received: from thinkos.internal.efficios.com (192-222-180-24.qc.cable.ebox.net
 [192.222.180.24])
 by mail.efficios.com (Postfix) with ESMTPSA id BB6493B1B69;
 Mon, 13 Jun 2022 10:08:21 -0400 (EDT)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>
Subject: [PATCH v6 3/5] grub-mkconfig hurd: Fix quadratic algorithm for
 sorting menu items
Date: Mon, 13 Jun 2022 10:08:24 -0400
Message-Id: <20220613140826.571036-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20220613140826.571036-1-mathieu.desnoyers@efficios.com>
References: <20220613140826.571036-1-mathieu.desnoyers@efficios.com>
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
X-List-Received-Date: Mon, 13 Jun 2022 14:08:33 -0000

The current implementation of the 10_hurd script implements its menu
items sorting in bash with a quadratic algorithm, calling "sed", "sort",
"head", and "grep" to compare versions between individual lines, which
is annoyingly slow for kernel developers who can easily end up with
50-100 kernels in their boot partition.

This fix is ported from the 10_linux script, which has a similar
quadratic code pattern.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Tested-by: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
---
Changes since v4:
- Combine sed -e '...' -e '...' into sed -e '...; ...'
---
 util/grub.d/10_hurd.in | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/util/grub.d/10_hurd.in b/util/grub.d/10_hurd.in
index 2fafa4e59..4294bbe4c 100644
--- a/util/grub.d/10_hurd.in
+++ b/util/grub.d/10_hurd.in
@@ -197,11 +197,17 @@ title_correction_code=3D
 # Extra indentation to add to menu entries in a submenu. We're not in a =
submenu
 # yet, so it's empty. In a submenu it will be equal to '\t' (one tab).
 submenu_indentation=3D""
-is_top_level=3Dtrue
=20
-while [ "x$kernels" !=3D "x" ] ; do
-  kernel=3D`version_find_latest $kernels`
+# Perform a reverse version sort on the entire kernels list.
+# Temporarily replace the '.old' suffix by ' 1' and append ' 2' for all
+# other files to order the '.old' files after their non-old counterpart
+# in reverse-sorted order.
+
+reverse_sorted_kernels=3D$(echo ${kernels} | tr ' ' '\n' | sed -e 's/\.o=
ld$/ 1/; / 1$/! s/$/ 2/' | version_sort -r | sed -e 's/ 1$/.old/; s/ 2$//=
')
=20
+is_top_level=3Dtrue
+
+for kernel in ${reverse_sorted_kernels}; do
   # The GRUB_DISABLE_SUBMENU option used to be different than others sin=
ce it was
   # mentioned in the documentation that has to be set to 'y' instead of =
'true' to
   # enable it. This caused a lot of confusion to users that set the opti=
on to 'y',
@@ -221,8 +227,6 @@ while [ "x$kernels" !=3D "x" ] ; do
=20
   hurd_entry "$kernel" advanced
   hurd_entry "$kernel" recovery
-
-  kernels=3D`echo $kernels | tr ' ' '\n' | fgrep -vx "$kernel" | tr '\n'=
 ' '`
 done
=20
 # If at least one kernel was found, then we need to
--=20
2.30.2


