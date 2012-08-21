Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T3rW9-0003hR-Co
	for mharc-grub-devel@gnu.org; Tue, 21 Aug 2012 12:41:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57544)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T3rW7-0003eJ-H2
	for grub-devel@gnu.org; Tue, 21 Aug 2012 12:41:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T3rW0-0000wB-Ti
	for grub-devel@gnu.org; Tue, 21 Aug 2012 12:41:23 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:52464)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1T3rW0-0000vs-Ps
	for grub-devel@gnu.org; Tue, 21 Aug 2012 12:41:16 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id C45C020605
	for <grub-devel@gnu.org>; Tue, 21 Aug 2012 12:41:14 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Tue, 21 Aug 2012 12:41:14 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Tue, 21 Aug 2012 12:41:14 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub 'if' expression with 'or' operation
Message-ID: <20120821164114.GG1237@csclub.uwaterloo.ca>
References: <CDEDD3F85588BD4DA6850F876161950B4C8E3820B3@XCH-NW-08V.nw.nos.boeing.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CDEDD3F85588BD4DA6850F876161950B4C8E3820B3@XCH-NW-08V.nw.nos.boeing.com>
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
X-List-Received-Date: Tue, 21 Aug 2012 16:41:24 -0000

On Tue, Aug 21, 2012 at 08:18:57AM -0700, Loving, Kent wrote:
> I'm trying to write an expression that will be true if either one of two files are present. The expression must return true if either ntldr or bootmgr is present on the first partition of the first drive. If either one is present I want to boot to windows on that partition.
> 
> So I tried:
> 
> if [ -e (hd0,msdos1)/ntldr -o -e (hd0,msdos1)/bootmgr ] ; then
>    #do stuff to boot windows
> 
> This works great if ntldr is present. But if ntldr is NOT present, and bootmgr is present, then the test fails. So I reversed the order:
> 
> if [ -e (hd0,msdos1)/bootmgr -o -e (hd0,msdos1)/ntldr ] ; then
>    #do stuff to boot windows
> 	
> Which works if bootmgr is present, but not for ntldr.
> 
> In other words, it appears that combining expressions with or operation does not work. Only the first operand is used. Is the or operation implemented?
> 
> I guess I can change separate the expression into two separate if statements.

It seems the whole use of [ -e ... isn't actually covered in the grub
manual at all, other than having an example that uses it.

Poking a bit at the source code I suspect this might work:

if [ ( -e (hd0,msdos1)/ntldr ) -o ( -e (hd0,msdos1)/bootmgr ) ] ; then
   #do stuff to boot windows

-- 
Len Sorensen

