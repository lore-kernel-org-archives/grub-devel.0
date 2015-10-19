Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZoFpc-0000XB-5w
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2015 15:10:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40478)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZoFpY-0000WZ-CC
	for grub-devel@gnu.org; Mon, 19 Oct 2015 15:10:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZoFpS-00042n-Pa
	for grub-devel@gnu.org; Mon, 19 Oct 2015 15:10:48 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:43493)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZoFpS-00042h-9r
	for grub-devel@gnu.org; Mon, 19 Oct 2015 15:10:42 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id B09B9209DC;
	Mon, 19 Oct 2015 15:10:40 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 19 Oct 2015 15:10:40 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 19 Oct 2015 15:10:40 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub-devel Digest, Vol 140, Issue 25
Message-ID: <20151019191040.GV21923@csclub.uwaterloo.ca>
References: <mailman.61.1445097638.27006.grub-devel@gnu.org>
	<2DCC166D4F5C8443941662E1E67FD5C178724F92@LEICESTER.internal.datapath.co.uk>
	<20151019163959.GU21923@csclub.uwaterloo.ca>
	<5625207B.1060709@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5625207B.1060709@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 129.97.134.52
Cc: "abranches@gmail.com" <abranches@gmail.com>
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
X-List-Received-Date: Mon, 19 Oct 2015 19:10:50 -0000

On Mon, Oct 19, 2015 at 07:55:23PM +0300, Andrei Borzenkov wrote:
> GRUB reads grub.cfg either from the device BIOS had booted from (sans
> serious BIOS bugs) or from device where UUID of /boot/grub is found. At
> least if this GRUB was installed by grub-install. So order of devices in
> BIOS is irrelevant.
> 
> I asked him to explain how GRUB was installed on both devices but he never
> replied ... besides IIRC original question of about EFI, not BIOS.

EFI would make a difference.  I would very much expect EFI to tell the
bootloader which device it was started from.

After all EFI isn't BIOS, so if someone says BIOS I am going to assume
that is what they mean. :)

-- 
Len Sorensen

