Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2NUc-00019A-DT
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 05:35:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2NUY-000188-J0
	for grub-devel@gnu.org; Sat, 31 May 2008 05:35:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2NUX-00017n-8Y
	for grub-devel@gnu.org; Sat, 31 May 2008 05:35:13 -0400
Received: from [199.232.76.173] (port=60350 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2NUW-00017j-VB
	for grub-devel@gnu.org; Sat, 31 May 2008 05:35:13 -0400
Received: from aybabtu.com ([69.60.117.155]:52296)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K2NUW-00019J-PO
	for grub-devel@gnu.org; Sat, 31 May 2008 05:35:12 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K2NU0-0004t1-8I
	for grub-devel@gnu.org; Sat, 31 May 2008 11:34:40 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K2NUL-0001mZ-DY
	for grub-devel@gnu.org; Sat, 31 May 2008 11:35:01 +0200
Date: Sat, 31 May 2008 11:35:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080531093501.GA6619@thorin>
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<20080530151837.GA7529@thorin>
	<48402600.8090805@isaac.cedarswampstudios.org>
	<ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
	<48402B87.6060201@isaac.cedarswampstudios.org>
	<20080530192626.GA29768@thorin>
	<48406B3F.1070704@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48406B3F.1070704@isaac.cedarswampstudios.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Sat, 31 May 2008 09:35:14 -0000

On Fri, May 30, 2008 at 05:01:51PM -0400, Isaac Dupree wrote:
> >
> >You don't need to use the header of one of your partitions.  You can use
> >the MBR or even have a dedicated partition for core.img.  Then you can 
> >install
> >the rest of GRUB in a filesystem that's not case unsensitive! ;-P
> 
> I know, but I don't entirely understand how it works and I'd rather 
> not... and it gives me limited options: theoretical maximum of 5 I 
> think, 1 in MBR and 1 in each of first four partitions (each with their 
> own hacks).

You're confusing BIOS-based boot with msdos partition labels.  You can use
GPT just fine when booting from BIOS (although Intel tries to hide that
fact by embedding the GPT spec inside the EFI spec).

> I much prefer being able to put as many .efi files as fit 
> all on one partition, for refit to find.  As it is, when I upgrade GRUB, 
> there always has to be the fear that I did something wrong that I can't 
> easily fix because it's not just in the location of my files (it's 
> hidden in mbr/partition headers), and because I can't boot into Linux 
> anymore because I broke the bootloader :-)  It's been very lucky that I 
> can so far always boot into OS X without going through GRUB, and edit my 
> grub.cfg from there... That, and keeping 10.4 updated, are the two main 
> reasons I ever boot into MacOS :-)

I think what we need here is to support MacOS boot from GRUB.  Then you
can use GRUB as your bootloader and don't need to use it as a piece of
glue between Refit and Linux..

Want to help us on that? :-)

> >Btw what's a CSM?
> 
> "Compatibility Support Modules", it's a name for the BIOS substitute 
> that Apple added to EFI to support their "Boot Camp"/Windows.

Notice that, like "EFI", "BIOS" doesn't imply any underliing implementation;
it just defines an interface (Intel uses this confusion to pretend their
firmware is free, when in fact only its shell -EFI- is).  Unless I missed
something, Apple's BIOS is as much a BIOS as is any other one.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


