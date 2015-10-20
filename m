Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZoXGa-0007I6-HI
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2015 09:47:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZoXGR-0007FV-9w
	for grub-devel@gnu.org; Tue, 20 Oct 2015 09:47:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZoXGM-00064y-Ra
	for grub-devel@gnu.org; Tue, 20 Oct 2015 09:47:43 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:42979)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZoXGM-00064s-NF
	for grub-devel@gnu.org; Tue, 20 Oct 2015 09:47:38 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 4558E20A1F;
	Tue, 20 Oct 2015 09:47:37 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Tue, 20 Oct 2015 09:47:37 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Tue, 20 Oct 2015 09:47:37 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub-devel Digest, Vol 140, Issue 25
Message-ID: <20151020134737.GW21923@csclub.uwaterloo.ca>
References: <mailman.61.1445097638.27006.grub-devel@gnu.org>
	<2DCC166D4F5C8443941662E1E67FD5C178724F92@LEICESTER.internal.datapath.co.uk>
	<20151019163959.GU21923@csclub.uwaterloo.ca>
	<5625207B.1060709@gmail.com>
	<20151019191040.GV21923@csclub.uwaterloo.ca>
	<5625B80F.6010008@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5625B80F.6010008@gmail.com>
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
X-List-Received-Date: Tue, 20 Oct 2015 13:47:49 -0000

On Tue, Oct 20, 2015 at 06:42:07AM +0300, Andrei Borzenkov wrote:
> Legacy BIOS is expected to do it as well.

It provides the device number it booted from?  Hmm, yeah I see it is
stored in the DL register.

> "BIOS" is often colloquially used for "firmware of my system".

True, but it isn't, and being a mailing list for a bootloader where the
difference is very important, it is not a good mistake to make.

-- 
Len Sorensen

