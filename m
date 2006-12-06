Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gryoh-0006CZ-43
	for mharc-grub-devel@gnu.org; Wed, 06 Dec 2006 10:36:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gryof-0006CP-To
	for grub-devel@gnu.org; Wed, 06 Dec 2006 10:36:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gryod-0006CD-Az
	for grub-devel@gnu.org; Wed, 06 Dec 2006 10:36:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gryod-0006CA-5q
	for grub-devel@gnu.org; Wed, 06 Dec 2006 10:36:11 -0500
Received: from [141.76.2.1] (helo=mail.inf.tu-dresden.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Gryoc-0007Xq-UP
	for grub-devel@gnu.org; Wed, 06 Dec 2006 10:36:11 -0500
Received: from localhost (localhost [127.0.0.1])
	by mail.inf.tu-dresden.de (8.13.7/8.13.7) with ESMTP id kB6Fa7QX021983
	for <grub-devel@gnu.org>; Wed, 6 Dec 2006 16:36:07 +0100 (CET)
Received: from mail.inf.tu-dresden.de ([127.0.0.1])
	by localhost (mail.inf.tu-dresden.de [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 21446-03 for <grub-devel@gnu.org>;
	Wed,  6 Dec 2006 16:36:07 +0100 (CET)
Received: from [10.1.11.69] (p54B349E6.dip0.t-ipconnect.de [84.179.73.230])
	(authenticated bits=0)
	by mail.inf.tu-dresden.de (8.13.7/8.13.7) with ESMTP id kB6Fa1GC021924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Wed, 6 Dec 2006 16:36:02 +0100 (CET)
Message-ID: <4576E389.7010702@inf.tu-dresden.de>
Date: Wed, 06 Dec 2006 16:36:41 +0100
From: Eeri Kask <Eeri.Kask@inf.tu-dresden.de>
User-Agent: Thunderbird 1.5.0.7 (X11/20061102)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <457303C0.6090701@inf.tu-dresden.de>
	<200612031925.30257.okuji@enbug.org>
In-Reply-To: <200612031925.30257.okuji@enbug.org>
X-Enigmail-Version: 0.94.0.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: amavisd-new at inf.tu-dresden.de
Subject: Re: EFI-dualbooting OSX and Linux on iMac with T7400-CPU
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
X-List-Received-Date: Wed, 06 Dec 2006 15:36:14 -0000

Yoshinori K. Okuji wrote:
>> (line 2-2)
>> syntax error
>> Incorrect command
>> ...
>> (line 12-12)
>> Press any key to continue...
> 
> Hmm.. I think you need to put the open braces in the same line as "menuentry" 
> commands.

Thank you for the hint!  :-)

So now my grub.cfg looks

menuentry "MacOSX" {
  set root=(hd0,2)
  chainloader /System/Library/CoreServices/boot.efi
}

menuentry "GNU/Linux" {
  set root=(hd0,5)
  linux /boot/vmlinuz root=/dev/sda5
}

and grub shows text-mode menu similar to the old version "0.97".

I think grub is working perfectly well since I can boot MacOSX as one
would expect it to do (my supposition about eventually not reading HFS+
journaled filesystems luckily proved to be false).

Then, selecting 'GNU/Linux' shows

    Booting 'GNU/Linux'

    [Linux-EFI, setup=0x1e00, size=0x231796]


and from now on nothing appears to the screen.  Shortly thereafter I
notice USB-keyboard LEDs blinking on-off (num-lock, caps-lock,
scroll-lock) at some time point, so maybe Linux is in the middle of
booting I simply cannot visually observe.  Assuming booting is in
progress, at some stage it fails though; otherwise I should have remote
ssh-access if it had finished properly, staying in some unusable video
state.
So as you described, graphics drivers need to be investigated and patched.


> BTW, this report seems to be a proof that x86_64 starts up in 32-bit mode even 
> on EFI, well, in Intel Mac. So do we really need to implement 64-bit support 
> for x86_64?

As said, I was able to boot MacOSX 10.4.8 without any trouble on iMac
intel T7400-cpu only using current grub2 from cvs  (i.e. without
bootcamp, without refit, etc. etc.).
Though, after finishing installation, without asking me MacOSX over the
network automatically updated firmware, hopefully to the current latest
version.

Greetings,

    Eeri Kask


