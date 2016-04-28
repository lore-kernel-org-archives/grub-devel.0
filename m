Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1avrzG-0006Qh-Rc
	for mharc-grub-devel@gnu.org; Thu, 28 Apr 2016 15:52:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1avrzE-0006My-Us
	for grub-devel@gnu.org; Thu, 28 Apr 2016 15:52:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1avrzB-00067E-MA
	for grub-devel@gnu.org; Thu, 28 Apr 2016 15:52:32 -0400
Received: from eru.sfritsch.de ([188.40.99.202]:54503)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1avrzB-000673-G2
	for grub-devel@gnu.org; Thu, 28 Apr 2016 15:52:29 -0400
Date: Thu, 28 Apr 2016 21:52:27 +0200 (CEST)
From: Stefan Fritsch <sf@sfritsch.de>
X-X-Sender: stf@eru.sfritsch.de
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Rewrite and fix grub_bufio_read()
In-Reply-To: <57224D3F.1080704@gmail.com>
Message-ID: <alpine.DEB.2.11.1604282129550.23497@eru.sfritsch.de>
References: <E1avkKa-0008CV-FO@eru.sfritsch.de> <57224D3F.1080704@gmail.com>
User-Agent: Alpine 2.11 (DEB 23 2013-08-11)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="683461219-1682725850-1461873147=:23497"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.40.99.202
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Apr 2016 19:52:33 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--683461219-1682725850-1461873147=:23497
Content-Type: TEXT/PLAIN; charset=utf-8
Content-Transfer-Encoding: 8BIT

On Thu, 28 Apr 2016, Andrei Borzenkov wrote:

> 28.04.2016 14:11, Stefan Fritsch пишет:
> > We had problems downloading large (10-100 MB) gziped files via http
> > with grub. After some debugging, I think I have found the reason in
> > grub_bufio_read, which leads to wrong data being passed on. This patch
> > fixes the issues for me.  I did my tests with a somewhat older
> > snapshot, but the bufio.c file is the same.
> > 
> 
> Please send minimal patch that fixes bug in bufio so we can actually see
> where the bug is and apply bug fix for 2.02. It is impossible to deduce
> from your complete rewrite and this patch is too intrusive for 2.02
> irrespectively of considerations below.
> 
> > Cheers,
> > Stefan
> > 
> > The grub_bufio_read() had some issues:
> > 
> > * in the calculation of next_buf, it assumed that bufio->block_size is a
> >   power of 2, which is not always the case (see code in grub_bufio_open()).
> > 
> 
> All current callers set it to power of 2, although you are right that it
> should verify it.

No:

  if ((size < 0) || ((unsigned) size > io->size))
    size = ((io->size > GRUB_BUFIO_MAX_SIZE) ? GRUB_BUFIO_MAX_SIZE :
            io->size);

...

  bufio->block_size = size;

io->size is the file size. So at least for files < 32K (which is the size 
that bufio is called with by the net layer), block_size is not a power of 
2 but the size of the file. Then next_buf typically gets a value from 0 
to 8.

Though that should not cause wrong data and does not explain the problems 
we have seen with large files.

> 
> > * it assumed that the len passed to grub_bufio_read() is not larger
> >   than bufio->block_size. I have no idea if this is always true, but it
> >   seems rather fragile to depend on that.
> > 
> 
> Where do you got this impression from? It reads arbitrary size, there is
> no assumption about len. Otherwise netboot had not worked at all. The
> logic is - rest of previous buffer, direct read until farthest buffer
> boundary, partial buffer read at the end. Low level file is responsible
> for the second step, so there is no loop needed.

You are right, I was misreading the second part of the code with the 
direct read. Now I wonder why the patch helped with our problem. I will do 
some more debugging.
--683461219-1682725850-1461873147=:23497--

