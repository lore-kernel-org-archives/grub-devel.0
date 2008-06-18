Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K91qw-0000yy-Nx
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 13:53:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K91qv-0000yd-Q0
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:53:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K91qv-0000yG-8R
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:53:49 -0400
Received: from [199.232.76.173] (port=42988 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K91qv-0000yC-2i
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:53:49 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:55038 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1K91qu-0002Yr-O3
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:53:48 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 7BEA03D985
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 19:57:39 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 18 Jun 2008 19:53:45 +0200
User-Agent: KMail/1.9.9
References: <20080615174819.GA3506@thorin>
	<ca0f59980806170802l29bc2733j37058897f893e95@mail.gmail.com>
	<1213718067.11567.24.camel@dv>
In-Reply-To: <1213718067.11567.24.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200806181953.45882.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 17:53:50 -0000

On Tuesday 17 June 2008 17:54:27 Pavel Roskin wrote:
> On Tue, 2008-06-17 at 23:02 +0800, Bean wrote:
> > I'm not against other compression algorithm, but lzma seems to be the
> > best, for example, for the previous c2.img:
> >
> > bzip2 c2.img && du -b c2.img.bz2
> > 29247   c2.img.bz2
> >
> > gzip c2.img && du -b c2.img.gz
> > 29825   c2.img.gz
>
> We need numbers for all compression algorithms for the code that would
> actually be compressed, not the whole image, which includes the
> multiboot header, the lzo uncompression implementation and some other
> functions.
>
> Anyway, it looks like gzip is doing a good job.  By the way, gzip
> uncompression is used in Linux kernel on i386.

Maybe as I said before, I already measured the size with LZO and gzip in PUPA, 
and LZO won (after adding the decompression code). That was why I chose LZO.

Okuji 


