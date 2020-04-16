Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP4BX-0008RL-By
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58798)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jP4BU-0008O2-Ht
 for grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <hun@n-dimensional.de>) id 1jP4BT-0004OC-Ii
 for grub-devel@gnu.org; Thu, 16 Apr 2020 09:04:00 -0400
Received: from relay01.mx.bawue.net ([193.7.176.67]:43900 helo=smtp.bawue.net)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <hun@n-dimensional.de>)
 id 1jP4BT-0004NI-Cu
 for grub-devel@gnu.org; Thu, 16 Apr 2020 09:03:59 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id B9FCF2047F
 for <grub-devel@gnu.org>; Thu, 16 Apr 2020 15:03:53 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Subject: [PATCH 0/1] docs: Fix numerous minor mistakes in grub.info
Date: Thu, 16 Apr 2020 15:03:43 +0200
Message-Id: <20200416130344.182637-1-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.2
MIME-Version: 1.0
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (23A484EE) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 193.7.176.67
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Apr 2020 13:04:01 -0000

This patch does not change the intended meaning of the text
and only touches about the first 1300 of about 7000 lines
in docs/grub.texi. If there is interest in picking up this
patch, I intend to read through the rest of grub.texi as
well to find more of these easy fixes while adding remarks
for bigger issues which require actual text changes.

Then, I can start (with some help) addressing the issues
pointed to by these remarks like undocumented commands,
renamed commands, wrong and outdated instructions, remarks
about a future which has become present a long time ago, etc.

Uli


