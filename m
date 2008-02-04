Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM4LB-0008BG-Fr
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 11:38:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM4L9-00089N-Ts
	for grub-devel@gnu.org; Mon, 04 Feb 2008 11:38:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM4L7-00085b-3l
	for grub-devel@gnu.org; Mon, 04 Feb 2008 11:38:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM4L6-00085N-Pe
	for grub-devel@gnu.org; Mon, 04 Feb 2008 11:38:36 -0500
Received: from wr-out-0506.google.com ([64.233.184.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1JM4L6-000684-DC
	for grub-devel@gnu.org; Mon, 04 Feb 2008 11:38:36 -0500
Received: by wr-out-0506.google.com with SMTP id 58so1547243wri.10
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 08:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=tGNTHVpBWtalpexScgst+LfF41tsc1OBT55RQgWvtdI=;
	b=U+yr0WWQdIUqJlLE6RaDTjJpWO8Ln1xp3bYDEDRmmwIXwMv0naJN6MtWeoxJWN98XxKzzL/NQ2z0k2EgOFcEqVqNH9U6S/59Q7zxS9tERhrBERCobzBWOJMIJiKoykZC+a3warLwpauj6it9vQ0mucajByuH/wyEJQpz+dOcr90=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Xph2FUhIFnmRTsBC1OHQT4+Giixh7Xct0g0ETvIY8/yLjzzBTSa5Ez4VmYbY2fzAPSpQykZC5Fcl4N5cPws/9CLbWlj913iqBa2+KtPL/BqzudJT1Jg4IyROH19iHgGhecmgzqDMZ6QSOBNt1MFKpyHmlV7edKD8aT7q9e2T3Dw=
Received: by 10.115.55.1 with SMTP id h1mr7117988wak.69.1202143114404;
	Mon, 04 Feb 2008 08:38:34 -0800 (PST)
Received: by 10.114.196.4 with HTTP; Mon, 4 Feb 2008 08:38:34 -0800 (PST)
Message-ID: <b6a2187b0802040838t63c29939na66a29694e70becb@mail.gmail.com>
Date: Tue, 5 Feb 2008 00:38:34 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87ejbs7llp.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802020515t70f73024g344fab02a9de6ee9@mail.gmail.com>
	<878x2090ru.fsf@xs4all.nl>
	<b6a2187b0802040759s1c347eb2ycde4f0621bbf182f@mail.gmail.com>
	<87ejbs7llp.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] support joliet extension in iso9660 filesystem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Feb 2008 16:38:40 -0000

On Feb 5, 2008 12:05 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Jeff Chua" <jeff.chua.linux@gmail.com> writes:

> What is "this"?  This patch?

Sorry. I meant testing grub2 booting from cd.

> > Any idea on how to read from the cd? I've tried "ls", but can't read
> > from (ata)/.
> You need iso9660.mod.  Did you see my post on ATA from two days ago?

Sorry, missed that. Just read it, and still having problems reading
from the cdrom. "ls (ata2)/" hangs the vmware guest (that's where I
was testing from).

This is what I did ...

# cp /usr/local/lib/grub/i386-pc/* /tmp/cd/boot/grub
# grub-mkimage -o core.img iso9660 pc biosdisk configfile chain linux
ls blocklist.mod reboot help lspci pci ata
# cat cdboot.img core.img >grub2cd.bin
# mkisofs -R -b boot/grub/grub2cd.bin -no-emul-boot -boot-load-size 4
-boot-info-table -o /v6/cd.iso /tmp/cd/

Jeff.


