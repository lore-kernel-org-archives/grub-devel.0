Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlqKg-0001pc-8a
	for mharc-grub-devel@gnu.org; Tue, 15 Apr 2008 14:56:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlqKe-0001oQ-3O
	for grub-devel@gnu.org; Tue, 15 Apr 2008 14:56:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlqKa-0001o0-QZ
	for grub-devel@gnu.org; Tue, 15 Apr 2008 14:56:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlqKa-0001nx-Kz
	for grub-devel@gnu.org; Tue, 15 Apr 2008 14:56:36 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JlqKa-0006L5-8O
	for grub-devel@gnu.org; Tue, 15 Apr 2008 14:56:36 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 15 Apr 2008 14:56:32 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 4314761905A
	for <grub-devel@gnu.org>; Tue, 15 Apr 2008 14:56:32 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200804151432.49014.Chris.Knadle@coredump.us>
References: <1208211768.3971.44.camel@localhost.localdomain>
	<20080415132011.GC21548@thorin>
	<200804151432.49014.Chris.Knadle@coredump.us>
Content-Type: text/plain
Date: Tue, 15 Apr 2008 14:56:31 -0400
Message-Id: <1208285791.23006.3.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Extend the code to ignore junk files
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
X-List-Received-Date: Tue, 15 Apr 2008 18:56:40 -0000

On Tue, 2008-04-15 at 14:32 -0400, Chris Knadle wrote:
> On Tuesday 15 April 2008, Robert Millan wrote:
> > This has the side-effect that Linux images whose name ends with ~ are
> > excluded, which is probably not that uncommon.  E.g.
> > /boot/vmlinuz-2.6.24.foobar~
> >
> > Is this really what we want?
> 
>    I don't know of any localversion policy requiring that the last character 
> not be a tilde character.  However, I can say that 'fakeroot make-kpkg 
> kernel_image' fails at the very last stage during making a .deb if the last 
> character in the localversion ends in a tilde.  i.e. you can't build a 
> kernel "the Debian way" that has a localversion ending in a tilde.

Let's remember a simple rule: "be liberal in what you accept and
conservative in what you send".  Unless we know that the tilde is used
for junk (i.e. kernels that nobody would want to boot), let's accept it.

-- 
Regards,
Pavel Roskin


