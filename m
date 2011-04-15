Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QApn3-0003te-ER
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 16:38:53 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54428)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QApmx-0003tD-Nq
	for grub-devel@gnu.org; Fri, 15 Apr 2011 16:38:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QApmw-00082S-SW
	for grub-devel@gnu.org; Fri, 15 Apr 2011 16:38:47 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:40806)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QApmw-00082M-Pc
	for grub-devel@gnu.org; Fri, 15 Apr 2011 16:38:46 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id E6DA413B8; Fri, 15 Apr 2011 16:38:45 -0400 (EDT)
Date: Fri, 15 Apr 2011 16:38:45 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Make grub treat a virtual hard disk as a physical hard disk
Message-ID: <20110415203845.GQ343@caffeine.csclub.uwaterloo.ca>
References: <BANLkTin7C4gkc5wEbGY9NQDCxP2B_KHjYQ@mail.gmail.com>
	<20110415194151.GP343@caffeine.csclub.uwaterloo.ca>
	<4DA8A69E.1020001@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4DA8A69E.1020001@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 20:38:51 -0000

On Fri, Apr 15, 2011 at 10:12:14PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> This part is done and supported (loopback command) as long as the disk
> format is raw (I don't know whether VHD is raw or not).

It is not raw.  It has sparse allocation support and supports snapshots
(in seperate files) as well.  It can be raw with a header, or it can be
a sparser format.

> This part is OS-specific. In case of GNU/Linux, FreeBSD, GNU/kFreeBSD,
> NetBSD, OpenBSD, xnu-based Systems (Darwin and MacOSX), Solaris and
> probably some other multiboot systems you can have a small initial
> ramdisk which is used as root at first and has a sole purpose of findin=
g
> the other root and mounting it accordingly.

Yeah certainly not grub's problem.

--=20
Len Sorensen

