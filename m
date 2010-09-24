Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oz6HM-0004YW-GV
	for mharc-grub-devel@gnu.org; Fri, 24 Sep 2010 07:17:24 -0400
Received: from [140.186.70.92] (port=49300 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oz6HJ-0004XD-9U
	for grub-devel@gnu.org; Fri, 24 Sep 2010 07:17:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <wpdster@gmail.com>) id 1Oz6HH-00036a-2D
	for grub-devel@gnu.org; Fri, 24 Sep 2010 07:17:21 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49333)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <wpdster@gmail.com>) id 1Oz6HG-00036A-U5
	for grub-devel@gnu.org; Fri, 24 Sep 2010 07:17:19 -0400
Received: by fxm10 with SMTP id 10so1989631fxm.0
	for <grub-devel@gnu.org>; Fri, 24 Sep 2010 04:17:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=cMNcrMLDIRgyl9uTm28Db38Lfc4SP69RgakNp/OcTiA=;
	b=E5V/VKDfjuW1b03FP9mLB2VQtBkwVBIDjL7lTmwSUi9NFuyXdU0iCPZFHkflt+jXPh
	LbQ767tkLYjpPQY6h+v93wAhTxozwiv9FsH5wSQIptNI9lkNB63x2U6nNp+y0ZxmHWrB
	T4E6IeXJ79dHKypavzujmDTnHm3FLrREaH0JY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=qoe6ygriC+0vSZaH3LRnCjxzByPIW9PI6tRSUO/W13IzFEoDCTs4wOj/eHchQ6aHEG
	DpSais3CG21cumi4FhxZhun33EEeWdoY/H3Bwv4+K+erUMtgA3RSLrpYngTPb0ik0ht5
	n2raawYadDc93/p2fPcUkCaK1cikRMwRY7GW0=
Received: by 10.223.106.201 with SMTP id y9mr3233012fao.105.1285327037067;
	Fri, 24 Sep 2010 04:17:17 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.30.3 with HTTP; Fri, 24 Sep 2010 04:16:56 -0700 (PDT)
In-Reply-To: <20100923204855.GZ21862@riva.ucam.org>
References: <AANLkTimuK6NoJ_a48PumUM5KJCCufnNeK7cMiaC3D4p-@mail.gmail.com>
	<20100923105422.GS21862@riva.ucam.org>
	<AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
	<20100923140117.GX21862@riva.ucam.org>
	<AANLkTikjCn5Bx-W1W8_7zn+s0f5+figvkbxPXkJM=PUB@mail.gmail.com>
	<20100923204855.GZ21862@riva.ucam.org>
From: Patrick Doyle <wpdster@gmail.com>
Date: Fri, 24 Sep 2010 07:16:56 -0400
Message-ID: <AANLkTimgZ1OKdCAEbyFGmQHSqONMsvvt1GEhz_X-Uow0@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting 64-bit Linux on a Macbook5,2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Sep 2010 11:17:22 -0000

On Thu, Sep 23, 2010 at 4:48 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Thu, Sep 23, 2010 at 12:06:37PM -0400, Patrick Doyle wrote:
>> On Thu, Sep 23, 2010 at 10:01 AM, Colin Watson <cjwatson@ubuntu.com> wro=
te:
>> > On Thu, Sep 23, 2010 at 09:47:44AM -0400, Patrick Doyle wrote:
> You don't need to explicitly remove grub-pc, since grub-efi-amd64
> already conflicts with it. =A0grub-install will only work on 10.10, and o=
n
> EFI it doesn't take a device argument - instead it creates a grub.efi
> image (there are a few possible names) and puts it in a particular
> place. =A0On 10.04, you'll have to look up the documentation on
> grub.enbug.org. =A0I strongly suggest looking through that documentation
> anyway to orient yourself.
I've looked through the TestingOnEFI and TestingOnMacbook pages and
found them somewhat confusing (more on that later).  Are there other
pages I should be looking at?

I'm surprised to learn that grub-install wouldn't take a device
argument -- how would the bootstrap environment know where to find to
find grub.efi if it didn't know to look in magic places on the device?
 I would be very surprised to learn that EFI was capable of reading
ext4 filesystems.  OTOH, it does seem to be capable of reading the
HFS+ filesystem on my Macbook, but Apple has a vested interest in
making that happen.

Well, I see elsewhere in the wiki that EFI can boot from ext2/ext3
filesystems, so perhaps ext4 isn't so far off.

Regardless, when I look at the wiki page for grub-install, it says the
argument is /dev/hda, which can be shortened to (hd0), which can be
shortened to hd0.  That sounds like grub-install does take a device
argument.  Is the wiki page out of date?


>
> If you're already expecting to place an image in /efi/grub on your OS X
> file system, then you might be better off following the wiki
> instructions anyway ...

I have to say that I found the wiki instructions somewhat confusing...
On the TestingOnMacbook page, there is a section that says:

"First, you need to decide whether to use a bios dump. Bios dump is
necessary for certain x.org drivers, as they need to scan the video
rom for important data structure such as DDC table. Some driver even
calls INT 10 to locate VESA BIOS, so the IVT for INT10 needs to be set
properly as well.

To get the bios dump, you need to boot into pc mode, then use these
commands to generate dump files:
..."

How would I make the decision whether I need to use a bios dump or not?
If I'm using the proprietary NVIDIA driver, does that imply that it is
NOT one of the "certain x.org" drivers?
What does it mean "to boot into pc mode"?

Later in the page, under the "Troubleshooting" section (that one
caught my eye!), it says to boot Linux into BIOS mode so that the
keyboard backlight is on.

How does one boot Linux into BIOS mode?
Ummm... My Macbkook eson't seem to have a keyboard backlight, is there
something else I should look for?


Thanks for reading this far.  I really appreciate it :-)

--wpd

