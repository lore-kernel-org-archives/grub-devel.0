Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T8vYF-00024B-Gv
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2012 12:00:31 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33377)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T8vY8-0001r3-7g
	for grub-devel@gnu.org; Tue, 04 Sep 2012 12:00:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T8vXy-0002iC-9x
	for grub-devel@gnu.org; Tue, 04 Sep 2012 12:00:23 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:49083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T8vXy-0002VO-5r
	for grub-devel@gnu.org; Tue, 04 Sep 2012 12:00:14 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id D4E3623C1F
	for <grub-devel@gnu.org>; Tue,  4 Sep 2012 12:00:00 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Tue, 04 Sep 2012 12:00:00 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Tue, 4 Sep 2012 12:00:00 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub-devel Digest, Vol 103, Issue 1
Message-ID: <20120904160000.GA1237@csclub.uwaterloo.ca>
References: <mailman.51.1346515210.25371.grub-devel@gnu.org>
	<CAPr7RtWPNZQ1rAyErtYhtQkaSV4LEQXGMchUB2Os6JF7qwEowg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPr7RtWPNZQ1rAyErtYhtQkaSV4LEQXGMchUB2Os6JF7qwEowg@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Tue, 04 Sep 2012 16:00:28 -0000

On Sat, Sep 01, 2012 at 09:29:12AM -0700, ivo welch wrote:
> as CD drives continue to to disappear from computers and as $5 USB drives
> move towards >16GB range, it would make sense for OS makers to adopt some
> standard that makes multiple ISO booting feasible and easy...even Windows.
>   grub probably does not have enough clout to convene this standard, even
> though most PC boot OS varieties by count use it.
> 
> last thought: vmware can hide the hardware.  I wonder if a vmware like
> strategy could hide just the CD drive.

That's because vmware is a virtual machine that emulates hardware and
then boots the OS in the emulation.

So unless you want to write a hardware emulator and run all your OSs
inside it, then I don't see it helping.

And if you think Microsoft cares to help anyone put their OS on a USB
key along with anything else, then you are mistaken.  It is not in their
financial interest to make it easy for users to try other things.

-- 
Len Sorensen

