Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kd4jC-0000lx-MB
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 11:02:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kd4jA-0000lJ-5b
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:02:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kd4j8-0000jn-1F
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:01:59 -0400
Received: from [199.232.76.173] (port=47845 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kd4j7-0000jh-P9
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:01:57 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:60507)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Kd4j7-0002lY-99
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:01:57 -0400
Received: from [85.180.49.137] (e180049137.adsl.alicedsl.de [85.180.49.137])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1Kd4j50Hll-0001kT; Tue, 09 Sep 2008 17:01:55 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <BAY118-W277957CCBF280E7AE3637ADB540@phx.gbl>
References: <BAY118-W185261A2D7559216397150DB540@phx.gbl>
	<200809090031.00315.Chris.Knadle@coredump.us>
	<BAY118-W277957CCBF280E7AE3637ADB540@phx.gbl>
Content-Type: text/plain
Date: Tue, 09 Sep 2008 17:01:53 +0200
Message-Id: <1220972513.4222.21.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19rZFxr4L4GncyJnjnNNPAFH/6xN7psW7sfrp3
	G5LebkDy9gYqCUknDqFbdoAORalFro7hXd/HtSFyNumBv7Sjbi
	X292NvFI0RJqnEf/piFJ1+EEbVDhJZ9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: RE: grub and root=label=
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
X-List-Received-Date: Tue, 09 Sep 2008 15:02:00 -0000

Am Dienstag, den 09.09.2008, 09:55 -0500 schrieb Greg White:


> Yes I am compiling my own kernel.  I am compiling everything I need
> into the kernel.  The policy (written by the previous admin) is to
> compile everything in as the kernel runs faster and is more secure.
> There is no =m in the .config only =y or =n.

I don't know how much speed difference there is but security is true if
you disable support for loading modules.
On my own dedicated server I always did it like that though.

But the initrd/initramfs support is totally independent of this.
It should be possible to have a very little initrd which just handles
the LABEL= parameter and nothing more.




