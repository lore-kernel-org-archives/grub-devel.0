Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yhxlj-0000iR-A2
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 06:08:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1Yhxlg-0000hv-Tl
	for grub-devel@gnu.org; Tue, 14 Apr 2015 06:08:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1Yhxld-0000oM-4x
	for grub-devel@gnu.org; Tue, 14 Apr 2015 06:08:32 -0400
Received: from proxmox.maurer-it.com ([94.136.31.133]:34001)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dietmar@proxmox.com>) id 1Yhxlc-0000oC-Uz
	for grub-devel@gnu.org; Tue, 14 Apr 2015 06:08:29 -0400
Received: from proxmox.maurer-it.com (localhost.localdomain [127.0.0.1])
	by proxmox.maurer-it.com (Proxmox) with ESMTP id 02495AD08E4;
	Tue, 14 Apr 2015 12:07:58 +0200 (CEST)
Date: Tue, 14 Apr 2015 12:07:55 +0200 (CEST)
From: Dietmar Maurer <dietmar@proxmox.com>
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
Message-ID: <19041573.46.1429006076069.JavaMail.open-xchange@ronja.mits.lan>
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
X-List-Received-Date: Tue, 14 Apr 2015 10:08:33 -0000


> Dietmar Maurer wrote:
> > It is quite easy to detect if there is a '--' in the argument list.
> > So you could disable magic code if you find '--'?
> 
> It is about an unintended but actually beneficial change
> in the syntax of grub-mkrescue arguments.
> 
> New grub-mkrescue.c interpreted and consumed the word '--',
> which the old grub-mkrescue just forwarded to xorriso.
> There it serves the important purpose to end the command -as
> which performs the mkisofs emulation.

Would it help if you use '---' as separator?


