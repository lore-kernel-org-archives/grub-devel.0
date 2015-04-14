Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yhxc0-0006AK-86
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 05:58:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1Yhxbu-00062v-BJ
	for grub-devel@gnu.org; Tue, 14 Apr 2015 05:58:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1Yhxbq-0005vJ-Ge
	for grub-devel@gnu.org; Tue, 14 Apr 2015 05:58:26 -0400
Received: from proxmox.maurer-it.com ([94.136.31.133]:60901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1Yhxbq-0005uy-Av
	for grub-devel@gnu.org; Tue, 14 Apr 2015 05:58:22 -0400
Received: from proxmox.maurer-it.com (localhost.localdomain [127.0.0.1])
	by proxmox.maurer-it.com (Proxmox) with ESMTP id 3857DAD08E8;
	Tue, 14 Apr 2015 11:58:20 +0200 (CEST)
Date: Tue, 14 Apr 2015 11:58:18 +0200 (CEST)
From: Dietmar Maurer <dietmar@proxmox.com>
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
Message-ID: <1849044174.44.1429005498460.JavaMail.open-xchange@ronja.mits.lan>
In-Reply-To: <13382562688053446210@scdbackup.webframe.org>
References: <1020823566.14.1428996206628.JavaMail.open-xchange@ronja.mits.lan>
	<13382562688053446210@scdbackup.webframe.org>
Subject: Re: grub-mkrescue problems in argp_parse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Medium
X-Mailer: Open-Xchange Mailer v7.6.2-Rev12
X-Originating-Client: com.openexchange.ox.gui.dhtml
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 94.136.31.133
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
X-List-Received-Date: Tue, 14 Apr 2015 09:58:30 -0000

> All arguments after the first '--' would get forwarded to
> xorriso without interpretation by grub-mkiso. The first
> '--' itself would not get forwarded to xorriso.

Ah, thanks for the details! It is more difficult than I thought ;-)


