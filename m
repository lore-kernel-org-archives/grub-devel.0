Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4Z5C-0005hB-Pp
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2009 06:58:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4Z5A-0005fk-9h
	for grub-devel@gnu.org; Sun, 01 Nov 2009 06:58:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4Z54-0005br-NO
	for grub-devel@gnu.org; Sun, 01 Nov 2009 06:58:51 -0500
Received: from [199.232.76.173] (port=44403 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4Z54-0005bW-8c
	for grub-devel@gnu.org; Sun, 01 Nov 2009 06:58:46 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38322 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4Z53-0000tb-Du
	for grub-devel@gnu.org; Sun, 01 Nov 2009 06:58:45 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4Z4z-0002VC-44
	for grub-devel@gnu.org; Sun, 01 Nov 2009 12:58:41 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4Z51-0001Uu-5R
	for grub-devel@gnu.org; Sun, 01 Nov 2009 12:58:43 +0100
Date: Sun, 1 Nov 2009 12:58:43 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091101115843.GA5747@thorin>
References: <d8658f80910310215t2892982era860dbf083c1c9c8@mail.gmail.com>
	<d8658f80910311129r5b5beccdr748dc0b303b7c5b2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d8658f80910311129r5b5beccdr748dc0b303b7c5b2@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GPT BIOS boot partition and installing to a partition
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
X-List-Received-Date: Sun, 01 Nov 2009 11:58:53 -0000

On Sat, Oct 31, 2009 at 02:29:45PM -0400, Dave Vasilevsky wrote:
> On my GPT-partitioned MacBook, I seem to have two options for booting
> with grub-pc:
> 
> 1. Install grub to the start of an existing partition. This coexists
> well with the rEFIt boot menu, but requires blocklists to load
> core.img.

Why?  Can't you fix rEFIt instead?

> 2. Use a BIOS boot partition. This allows embedding core.img, but
> installs to the MBR and makes rEFIt unhappy.

That will lead to trouble.  The BBP is a shared resource, like MBR.  If
installing GRUB to a partition made use of it, it could overwrite other
things, which users wouldn't appreciate.

Besides, the whole notion of "installing a bootloader to a partition" is
specific to DOS-style labels anyway, and used only for compatibility with
Microsoft.  There isn't any real benefit in trying to archieve the same
thing on GPT.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


