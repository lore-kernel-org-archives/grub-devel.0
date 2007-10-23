Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkEpJ-0005MC-Mz
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 04:09:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkEpI-0005Ku-63
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:09:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkEpE-0005I3-Kt
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:09:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkEpE-0005Hx-Gy
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:09:20 -0400
Received: from mailout11.sul.t-online.de ([194.25.134.85]
	helo=mailout11.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1IkEpD-0000YK-F1
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:09:19 -0400
Received: from fwd26.aul.t-online.de by mailout11.aul.t-online.de with smtp 
	id 1IkEpC-0007b8-03; Tue, 23 Oct 2007 10:09:18 +0200
Received: from localhost
	(EAJ7m6ZpYhHTUD4maE6nXXYTbo0o3GgH+bZGdvn+mRx04zvxG6dxc0WwpKg5aA5Zoi@[172.20.101.250])
	by fwd26.aul.t-online.de
	with esmtp id 1IkEp2-1696Se0; Tue, 23 Oct 2007 10:09:08 +0200
MIME-Version: 1.0
In-Reply-To: <20071023053458.GB19186@thorin>
References: <471D0F5B.20805@t-online.de> <20071023053458.GB19186@thorin>
Date: Tue, 23 Oct 2007 10:09:08 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-0-8
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1IkEp2-1696Se0@fwd26.aul.t-online.de>
X-ID: EAJ7m6ZpYhHTUD4maE6nXXYTbo0o3GgH+bZGdvn+mRx04zvxG6dxc0WwpKg5aA5Zoi@t-dialin.net
X-TOI-MSGID: 534a32b1-d468-4018-88fb-a6a9d1e1ba85
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix packing issue of  machine_mmap_entry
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
X-List-Received-Date: Tue, 23 Oct 2007 08:09:24 -0000

Robert Millan wrote:
> ...
> > +/* Compile time assert to check packing */
> > +typedef char ASSERT_sizeof_grub_machine_mmap_entry[
> > +  sizeof (struct grub_machine_mmap_entry) == 4+8+8+4 ? 1 : -1];
> 
> Nice, I didn't know you could do compile time assertion in C.  But is
> it really necessary to check for gcc bugs?  That
> __attribute__((packed)) can only have the expected effect, right? 
> Besides, in this case maybe it'd be better to use autoconf.
> 

The check is not really necessary here, as the struct is simple, the
module is i386-pc only, and the project is gcc-only (e.g. due to nested
functions). I've added it during debugging of the Cygwin release, feel
free to remove it.

The compile time assert trick comes in handy for larger structs with
packing requirements, e.g.:
http://smartmontools.cvs.sourceforge.net/smartmontools/sm5/atacmds.h?r1=1.75&r2=1.76
(In this project, we got at least one gcc variant not supporting
__attribute__((packed)))

Another example: The code requires some size of a simple type:
  typedef char ASSERT_off_t_is_64bit[sizeof(off_t) == 8 ? 1 : -1];

Christian





