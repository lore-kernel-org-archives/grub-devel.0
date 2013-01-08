Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TsikN-0001Sr-0H
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2013 18:38:19 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60763)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1TsikK-0001Rz-6b
	for grub-devel@gnu.org; Tue, 08 Jan 2013 18:38:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1TsikI-0006OD-TI
	for grub-devel@gnu.org; Tue, 08 Jan 2013 18:38:16 -0500
Received: from mail-vb0-f46.google.com ([209.85.212.46]:38416)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1TsikI-0006O8-PI
	for grub-devel@gnu.org; Tue, 08 Jan 2013 18:38:14 -0500
Received: by mail-vb0-f46.google.com with SMTP id b13so1002124vby.5
	for <grub-devel@gnu.org>; Tue, 08 Jan 2013 15:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=8yhKzeXUAJq9t5BSlpXzA1ac02fcAqtbkKGU4pO35kI=;
	b=eyJfAqZOEmhhMxWPB9s/0TgE6ca1shc3GvjICVI/HPBXqXKIgLrmfy5+i9alOLtSh3
	7fdxvSL57g6e/H88AdHbouj8+RgTEbeFVtw/+ImapWQFAJ53AAZBoZWcQx92+DwnY4fh
	1r2T9appE/HndNetZRbOaRmUOXr0PyMJEFO5qnn4PXT4NWOOisAb8Y4gvsJ3atpRkbiS
	2F58gh2LACXZAFOnLfB7v9VDwwYWFHMbeKPsDbv6kbAncfcnfQP67MRya4k5nP+8OqVO
	DVE/3fJ5sGxjFbKakgJKUufTV00XSJuQv3oHOrf2ElTgaWnbfRS63XjcK1JfaOXsjfyk
	HzRg==
Received: by 10.52.33.143 with SMTP id r15mr76507111vdi.78.1357688293766; Tue,
	08 Jan 2013 15:38:13 -0800 (PST)
MIME-Version: 1.0
Received: by 10.220.113.198 with HTTP; Tue, 8 Jan 2013 15:37:33 -0800 (PST)
In-Reply-To: <7A9B9A31-B448-4D4D-A60F-30AA858F56C6@colorremedies.com>
References: <23B0E78D-7EF4-46B4-85EA-5986CCD4E157@colorremedies.com>
	<50E5FF99.4040507@gmail.com>
	<7A9B9A31-B448-4D4D-A60F-30AA858F56C6@colorremedies.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Tue, 8 Jan 2013 15:37:33 -0800
Message-ID: <CAHh2SOT1uvyNDR-L65KwfQ3AqBwF9a7MOf4fx4AYjVMMSaSD5w@mail.gmail.com>
Subject: Re: bootable RAID, number of member disks limitation
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.212.46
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
X-List-Received-Date: Tue, 08 Jan 2013 23:38:17 -0000

On Thu, Jan 3, 2013 at 11:42 PM, Chris Murphy <chris@colorremedies.com> wro=
te:
>
> On Jan 3, 2013, at 3:00 PM, Vladimir '=F6-coder/phcoder' Serbinenko <phco=
der@gmail.com> wrote:
>
>> GRUB has no limitation on number on devices other than free memory to
>> hold structures and 2^32 for IDs. If there is any other limit it's a bug
>> and please file a bug report with the images in question (no need to
>> install, just use grub-fstest) However BIOS limits the number of disks
>> that can be accessed. Theoretically there could be up to 128 (or 256 if
>> you use floppy numbers as well) accessible through BIOS. The convention
>> is to use only 16 possible IDs for HDD (0x80-0x8f). In practice many
>> BIOSes are limited to less (8 is usual limit).
>
> I'm totally unclear on how to use grub-fstest.

I don't have a GNU/Linux system (other than my phone) to test this
with at the moment, but I think "grub-fstest --diskcount=3D11
/dev/sd{a..k} ls -- -l" should list all 11 disks, and their
partitions, with information about the filesystem each contains. If
(loop0,msdos1) is one of the devices that makes up this btrfs volume
then you should be able to list files on the filesystem with:

grub-fstest --diskcount=3D11 /dev/sd{a..k} ls '(loop0,msdos1)/'

>
> Should ls at grub rescue report all attached devices?

Yes, if it doesn't then that's a pretty clear indication that your
boot firmware can't properly handle many drives. You can also try
"grub-install --disk-module=3Dnative /dev/sdX" to test if grub can
access all of the drives using its own native disk drivers rather than
relying on the boot firmware.

>
> With single disk btrfs only (no md RAID), at a grub command prompt, ls re=
ports
> (hd0) (hd0,msdos1) (hd1) (hd2) (hd3)
>
> Yet there are 11 devices attached. This is VirtualBox, so this very well =
may be a vbox limitation. I haven't tried it with KVM's SEABIOS yet.


I am surprised to hear that this problem is appearing with VirtualBox
rather than real hardware. If this is a bug in VirtualBox's BIOS then
a bug report should definitely be filed with them.

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

