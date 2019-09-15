Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i9WEx-0007R1-4F
	for mharc-grub-devel@gnu.org; Sun, 15 Sep 2019 11:15:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45082)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <sam@segfault.party>) id 1i9WEt-0007O3-Kf
 for grub-devel@gnu.org; Sun, 15 Sep 2019 11:15:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <sam@segfault.party>) id 1i9WEs-0000z7-Av
 for grub-devel@gnu.org; Sun, 15 Sep 2019 11:14:59 -0400
Received: from segfault.party ([82.196.5.192]:32818 helo=mail.segfault.party)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <sam@segfault.party>) id 1i9WEq-0000x2-H3
 for grub-devel@gnu.org; Sun, 15 Sep 2019 11:14:58 -0400
Received: from localhost (localhost [127.0.0.1])
 by mail.segfault.party (Postfix) with ESMTP id 1425F1B92FC
 for <grub-devel@gnu.org>; Sun, 15 Sep 2019 15:14:19 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at segfault.party
Received: from mail.segfault.party ([127.0.0.1])
 by localhost (segfault.party [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id mH2ib8SXlDBC for <grub-devel@gnu.org>;
 Sun, 15 Sep 2019 15:14:17 +0000 (UTC)
Received: from hydrogen (ip-213-124-216-143.ip.prioritytelecom.net
 [213.124.216.143])
 by mail.segfault.party (Postfix) with ESMTPSA id F28211B92FB
 for <grub-devel@gnu.org>; Sun, 15 Sep 2019 15:14:16 +0000 (UTC)
Message-ID: <5c1cfcf8b9675625a908c2cd203fccefef274d3f.camel@segfault.party>
Subject: Interest in a patch to edit/view EFI Boot* variables
From: Sam van Kampen <sam@segfault.party>
To: grub-devel@gnu.org
Date: Sun, 15 Sep 2019 17:14:02 +0200
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.32.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 82.196.5.192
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
X-List-Received-Date: Sun, 15 Sep 2019 15:15:01 -0000

Hey all,

To solve a problem I faced on my own system I've been working on a
patch that adds support for viewing and editing EFI Boot* variables
(BootOrder, BootNext, BootXXXX) from GRUB, and was wondering if there
was any interest in including the functionality upstream.

In its current form, the patch adds a new module (efibootvars.mod),
which adds the commands `bootnext`, `bootentries` and `bootorder`.

My plan is to send the patch for review once I've finished view and
edit functionality for `bootnext` and `bootorder`. `bootentries` can
currently only show BootXXXX variables - I might add support for
editing them in a subsequent patch, but they are a significantly more
complex data structure (EFI_LOAD_OPTION), hence editing is not
currently included.

Please let me know what you think,

Sam


