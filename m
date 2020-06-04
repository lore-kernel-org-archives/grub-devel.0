Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jggpZ-0007EK-0n
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2020 23:46:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51624)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jggpX-0007C4-4f
 for grub-devel@gnu.org; Wed, 03 Jun 2020 23:46:11 -0400
Received: from cyberdimension.org ([80.67.179.20]:43606
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jggpV-0006Mq-JA
 for grub-devel@gnu.org; Wed, 03 Jun 2020 23:46:10 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 5a0c7429;
 Thu, 4 Jun 2020 03:42:38 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id 2710dad2;
 Thu, 4 Jun 2020 03:42:37 +0000 (UTC)
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: v4 for detached headers and key files
Date: Thu,  4 Jun 2020 05:43:18 +0200
Message-Id: <20200604034324.4565-1-GNUtoo@cyberdimension.org>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=80.67.179.20;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/03 23:46:05
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Thu, 04 Jun 2020 03:46:11 -0000

Hi,

I've now addressed the comment of the following patch:
- [ 5/6] cryptodisk: enable the backends to implement key.

As there weren't other comments, I hope that everything is
fine and that I didn't send the v4 too soon.

Denis.


