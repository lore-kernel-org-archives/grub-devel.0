Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JU8Og-0005Yj-17
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2008 17:35:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JU8Oe-0005Ya-RF
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:35:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JU8Od-0005YF-Pq
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:35:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JU8Od-0005Y9-JD
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:35:35 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JU8Od-00022I-9C
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:35:35 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 6B6073D92A
	for <grub-devel@gnu.org>; Tue, 26 Feb 2008 23:43:56 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 26 Feb 2008 23:35:32 +0100
User-Agent: KMail/1.9.4
References: <55071222@web.de>
	<ca0f59980802252137o1b41db2jb0aa1cb1e3a5b530@mail.gmail.com>
In-Reply-To: <ca0f59980802252137o1b41db2jb0aa1cb1e3a5b530@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802262335.33015.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: grub2: symlink on reiserfs: error: file not found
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
X-List-Received-Date: Tue, 26 Feb 2008 22:35:37 -0000

On Tuesday 26 February 2008 06:37, Bean wrote:
> On Tue, Feb 26, 2008 at 3:09 AM, Christian Meyer <c2h5oh@web.de> wrote:
> > Bean <bean123ch@gmail.com> schrieb am 25.02.2008 15:08:56:
> >  > On Mon, Feb 25, 2008 at 7:57 PM, Christian Meyer <c2h5oh@web.de> wrote:
> > > >  The diskimage http://www.chbmeyer.de/1.reiserfs.gz has a size of 35
> > > > MB (compressed: 36kb).
> > >
> > > The test file have problem, the link is pointed to /mnt/boot/test
> > >
> >  > instead of /boot/test.
> >
> >  Oh, I'm really sorry about it, too stupid.
> >  Fixed it with http://www.chbmeyer.de/1.reiserfs.gz
> >
> >  I used the symlink that caused the trouble:
> >  cp -dp /media/hda3/vmlinuz /mnt/
> >  and exchanged the kernel by a textfile.
>
> Ok, i found the bug, symbol link name in reiserfs is not null-ended,
> so we need to add 0 at the end of string:

Great. :)

Okuji


