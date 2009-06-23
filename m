Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJEpa-0006AT-8o
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 18:51:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJEpY-00068I-Cc
	for grub-devel@gnu.org; Tue, 23 Jun 2009 18:51:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJEpT-000644-P4
	for grub-devel@gnu.org; Tue, 23 Jun 2009 18:51:07 -0400
Received: from [199.232.76.173] (port=51310 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJEpT-00063k-Eg
	for grub-devel@gnu.org; Tue, 23 Jun 2009 18:51:03 -0400
Received: from aybabtu.com ([69.60.117.155]:39647)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MJEpT-0005RA-13
	for grub-devel@gnu.org; Tue, 23 Jun 2009 18:51:03 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJDmL-0007fC-Px
	for grub-devel@gnu.org; Tue, 23 Jun 2009 23:43:46 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJEpP-0003EM-R7
	for grub-devel@gnu.org; Wed, 24 Jun 2009 00:51:00 +0200
Date: Wed, 24 Jun 2009 00:50:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090623225058.GA12402@thorin>
References: <ca0f59980906221037i7d8af6ma17e27683d6c3488@mail.gmail.com>
	<1245695500.1926.10.camel@mj>
	<ca0f59980906221149r57871fa8t42552bedcffc40f8@mail.gmail.com>
	<1245697145.1926.11.camel@mj>
	<ca0f59980906221215v62b5cdf9x2dfd1a95ca5abcd8@mail.gmail.com>
	<1245698882.24040.1.camel@mj>
	<ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
	<1245701210.2754.12.camel@mj>
	<ca0f59980906230227y723b12afw8c825a7dbb160cf3@mail.gmail.com>
	<1245795036.3204.26.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245795036.3204.26.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Tue, 23 Jun 2009 22:51:08 -0000

On Tue, Jun 23, 2009 at 06:10:36PM -0400, Pavel Roskin wrote:
> On Tue, 2009-06-23 at 17:27 +0800, Bean wrote:
> > Hi,
> > 
> > Some bug fix for osdetect.lua, it also detect windows 98/me, freedos,
> > msdos and freebsd.
> 
> Why FressDOS and FressBSD?  I assume it's typos.  Why isn't Linux
> capitalized?  MS-DOS is written with a dash.  "Windows Vista bootmgr"
> should be "Windows Vista" and "Windows NT/2000/XP loader" should be
> "Windows NT/2000/XP".  It's not like we are just booting the loaders.

But when we're booting a kernel (Linux) we just say that.  Shouldn't we
be consistent and say "bootmgr" and "ntldr" too?

Btw, to make this even more interesting, there's also freeldr, which can
be used to boot either Windows NT/2000/XP or ReactOS.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


