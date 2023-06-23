Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCfst-000338-Ee
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 08:27:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.sewell@cantab.net>)
 id 1qCd9n-0007Rw-AX
 for grub-devel@gnu.org; Fri, 23 Jun 2023 05:32:43 -0400
Received: from mta02.prd.rdg.aluminati.org ([94.76.243.215])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.sewell@cantab.net>)
 id 1qCd9l-0000UL-Su
 for grub-devel@gnu.org; Fri, 23 Jun 2023 05:32:43 -0400
Received: from mta02.prd.rdg.aluminati.org (localhost [127.0.0.1])
 by mta02.prd.rdg.aluminati.org (Postfix) with ESMTP id 41BC320B66
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:32:24 +0100 (BST)
Authentication-Results: mta02.prd.rdg.aluminati.org; dkim=pass (2048-bit key;
 unprotected) header.d=cantab.net header.i=@cantab.net header.a=rsa-sha256
 header.s=dkim header.b=o/HOYPdZ; dkim-atps=neutral
Received: from localhost (localhost [127.0.0.1])
 by mta02.prd.rdg.aluminati.org (Postfix) with ESMTP id 3C73C443
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:32:24 +0100 (BST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=cantab.net; h=
 user-agent:message-id:date:date:x-mailer:subject:subject:from
 :from:received:received:received; s=dkim; t=1687512742; bh=ETdx/
 pRasm9AuUxgEi1jkFmyFR3V0wdIJRo2mofaaX4=; b=o/HOYPdZkiCbJkXgHUK7E
 ucKK1sVXMpZOvh24p36ZYhLUDhEFwQDFcIRA1PdB4KZWzvx3X0Q9v9QSX58vDBbV
 4dgoS4D/yQimT1MlZ0yQ6mNib7p6VVVW8v4DGGo7GG12OsdUl7CjinZSPp1fBiY0
 C507g4C79yzVgcHPj9+y1/gHgkfGk5aunjXfvIXM6Y+d7obisX/RgqzedwuIyY//
 l9yV65RNNgagNp7sQpFkHhDhJiCf5KBq7QMaO2zqQniYUbEO6JfkG931VroZjBdH
 4CeA5lPigl0c7RaJQuuxFTj0VSaKBR3HWC7hgpgpA2lFg9NSbeKjsy2OFhbrr7I+
 Q==
X-Quarantine-ID: <07TVlvX4IeMm>
X-Virus-Scanned: Debian amavisd-new at mta02.prd.rdg.aluminati.org
Received: from mta.aluminati.local ([127.0.0.1])
 by localhost (mta02.prd.rdg.aluminati.org [127.0.0.1]) (amavisd-new,
 port 10026) with ESMTP id 07TVlvX4IeMm for <grub-devel@gnu.org>;
 Fri, 23 Jun 2023 10:32:22 +0100 (BST)
Received: from revelation.localdomain (static-87-75-118-217.vodafonexdsl.co.uk
 [87.75.118.217])
 by svc01-2.prd.rdg.aluminati.org (Postfix) with ESMTPSA id 188CE780004
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 10:32:21 +0100 (BST)
Received: by revelation.localdomain (Postfix, from userid 1000)
 id 7AB6EC0BC0; Fri, 23 Jun 2023 10:32:20 +0100 (BST)
From: Roger Sewell <roger.sewell@cantab.net>
To: <grub-devel@gnu.org>
Subject: Minor correction: Any chance you could explain why ... ?
X-Mailer: MH-E 8.6+git; GNU Mailutils 3.13; GNU Emacs 27.2
Date: Fri, 23 Jun 2023 10:32:20 +0100
Message-ID: <20230623103220.5692@revelation.broadband>
User-Agent: MH (GNU Mailutils 3.13)
Received-SPF: pass client-ip=94.76.243.215;
 envelope-from=roger.sewell@cantab.net; helo=mta02.prd.rdg.aluminati.org
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 23 Jun 2023 08:27:26 -0400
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
X-List-Received-Date: Fri, 23 Jun 2023 09:32:43 -0000


Correction to my email of a few minutes ago: both drives cache size
should be in MB not GB.

Thanks,
Roger.

