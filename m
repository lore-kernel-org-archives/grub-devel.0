Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T7gqX-0002Uo-Er
	for mharc-grub-devel@gnu.org; Sat, 01 Sep 2012 02:06:17 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52183)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1T7gqU-0002UH-Cg
	for grub-devel@gnu.org; Sat, 01 Sep 2012 02:06:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1T7gqT-0008MW-5G
	for grub-devel@gnu.org; Sat, 01 Sep 2012 02:06:14 -0400
Received: from mail-pz0-f41.google.com ([209.85.210.41]:52195)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1T7gqS-0008MS-Sh
	for grub-devel@gnu.org; Sat, 01 Sep 2012 02:06:13 -0400
Received: by dadi14 with SMTP id i14so2496750dad.0
	for <grub-devel@gnu.org>; Fri, 31 Aug 2012 23:06:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=B8culv5/sEeu8nwPB/3uqAIeGu2mgfaFOMXRN5eFScI=;
	b=rF4fyBc2ce1BcZwnUfmM20HYlptsm5b0y7qz0HjUu2j101frjFPzJ8lvenGUPiFYU4
	BjpVPIfY0SeEJTxHPrugt6r96yl0vLCT9uzFe+OiE1fCA8kTkoYkTFE9zmXwcUjK2GTl
	Dk0ejRhWTjvaHSKWvJpo3iRl5TOh54vPJ5oNcl9GMkriQvtIin+/gwBddl9vVO5phPBj
	lxl8xVvtPqGM6adpOBW1Rz+GGR3OEzATibyOfARwwUivdHpGf1SrmkG78RJPTZ39OyFy
	BGM31+9tw8wtNv1AB+izFlCBRuDurljnFCQRxdEl6FthGMG0kbY9+o2dpcydW7qsPdYQ
	bs2Q==
MIME-Version: 1.0
Received: by 10.66.76.135 with SMTP id k7mr19691066paw.2.1346479571433; Fri,
	31 Aug 2012 23:06:11 -0700 (PDT)
Received: by 10.67.2.40 with HTTP; Fri, 31 Aug 2012 23:06:11 -0700 (PDT)
In-Reply-To: <20120831142917.GW1237@csclub.uwaterloo.ca>
References: <CAPr7RtUCLRh3BNzu7kC=0wOivUVgDYee6AttYVic-PKq3eh-wg@mail.gmail.com>
	<24a099d672245db068e12c502da3a3a0@pricom.com.au>
	<20120831142917.GW1237@csclub.uwaterloo.ca>
Date: Sat, 1 Sep 2012 15:36:11 +0930
Message-ID: <CAELHeEdggA_kx2ESuKXpFTF1aZpB03gM8LeUPQ8tbBSSoOnTxw@mail.gmail.com>
Subject: Re: chained grub2 derivative bootauto system
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.41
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
X-List-Received-Date: Sat, 01 Sep 2012 06:06:15 -0000

Hi,

On Fri, Aug 31, 2012 at 11:59 PM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> On Fri, Aug 31, 2012 at 09:19:43AM +1000, Philip Rhoades wrote:
>> Ivo,
>>
>> Interesting idea - I particularly like the idea of booting from
>> arbitrary isos.
>
> Too bad that accessing an iso on a usb key is nothing like an actual cd
> or dvd and the sytem you boot must have support for the fact you put the
> iso on the usb key rather than as a real disc.  Nothing the boot loader
> can do to change that.
>
> If it was really that simple, someone would already have made such a
> boot loader for use on usb keys.  The reason it doesn't exist yet is
> that it can't exist.

For "PC BIOS", having a USB with multiple ISO images would actually be
relatively easy.

The USB's boot code would need to hook Int 0x15 to steal some memory,
then install code that emulates a CD (and El Torito) into the stolen memory.
Obviously you'd also hook "Int 0x13" so that the BIOS disk services are
redirected to your CD emulation code.

I'd expect that similar would be possible for UEFI (e.g. create a special
UEFI driver that emulates CD/s).

The main problem is after the OS on the ISO tries to take control of hardware
and fails to find its (emulated) CD. For some OSs this may not be a problem -
e.g. MS-DOS and FreeDOS (which continue to use the BIOS services
and don't take control of hardware), Linux (as long as the root
partition isn't on
the emulated CD), etc. For other OS's (Windows) it can't work.

However, someone that wants to create a USB like this might not care about
those "unsupportable" OSs anyway.

Finally; I'm not sure how a scheme like this would involve GRUB - you'd want
relatively specialised USB boot code (not GRUB). GRUB could (potentially)
be installed inside one or more of the ISOs, but this would be a normal
"El Torito" (or UEFI) boot as far as GRUB would know.


Cheers,

Brendan

