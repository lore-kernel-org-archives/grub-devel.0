Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TqClx-0004lM-9L
	for mharc-grub-devel@gnu.org; Tue, 01 Jan 2013 20:05:33 -0500
Received: from eggs.gnu.org ([208.118.235.92]:37091)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <herve@guillemet.org>) id 1TqClt-0004jA-Do
	for grub-devel@gnu.org; Tue, 01 Jan 2013 20:05:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <herve@guillemet.org>) id 1TqClp-0006K0-V1
	for grub-devel@gnu.org; Tue, 01 Jan 2013 20:05:29 -0500
Received: from apteryx.fr ([178.33.44.46]:41547)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <herve@guillemet.org>) id 1TqClp-0006Jo-Om
	for grub-devel@gnu.org; Tue, 01 Jan 2013 20:05:25 -0500
Received: from [192.168.1.11]
	(AClermont-Ferrand-552-1-255-234.w86-194.abo.wanadoo.fr
	[86.194.230.234])
	by apteryx.fr (Postfix) with ESMTPSA id 748B82940F56
	for <grub-devel@gnu.org>; Wed,  2 Jan 2013 02:05:24 +0100 (CET)
Message-ID: <50E387E5.8040309@guillemet.org>
Date: Wed, 02 Jan 2013 02:05:41 +0100
From: =?UTF-8?B?SGVydsOpIEd1aWxsZW1ldA==?= <herve@guillemet.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/17.0 Thunderbird/17.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Boot windows on external disk : "not a valid root device"
References: <50E371C2.7000909@guillemet.org>
	<20130102001448.GC5547@riva.dynamic.greenend.org.uk>
	<50E38046.7010202@gmail.com>
In-Reply-To: <50E38046.7010202@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 178.33.44.46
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
X-List-Received-Date: Wed, 02 Jan 2013 01:05:32 -0000

Le 02/01/2013 01:33, Vladimir '=CF=86-coder/phcoder' Serbinenko a =C3=A9c=
rit :
> On 02.01.2013 01:14, Colin Watson wrote:
>=20
>> On Wed, Jan 02, 2013 at 12:31:14AM +0100, Herv=C3=A9 Guillemet wrote:
>>> I have a new Asus N56VZ laptop and replaced the Windows hard drive by=
 a
>>> SSD with Linux installed. EFI Grub2 successfully launchs Linux.
>>> Now I'd like to boot Windows from the original hard drive mounted by =
USB.
>>>
>>> No matter what I try, either using grub.cfg or command line, Grub's
>>> chainloader fails :
>>>
>>>> set root=3D(usb0,gpt1)
>>>> chainloader ($root)/EFI/Microsoft/Boot/bootmgfw.efi
>>> Error: not a valid root device.
>>>
>>> The content of the drive may be seen using "ls".
>>>
>>> What's the exact meaning of "not a valid root device" ?
>>
>> It indicates that either no UEFI device handle corresponding to that
>> device was found, or that no UEFI protocol interface is available for
>> that device handle.  In other words, "can't work out how to talk to th=
at
>> device using UEFI".
>>
>> I think your device naming is dubious: as far as I can see, GRUB's
>> efidisk module does not fully support calling a disk "usb0".  The "ls"
>> command should show you the list of available disks and partitions, or
>> you can type "set root=3D(" and then use tab-completion.  If the disk =
is
>> truly only accessible as "usb0", then perhaps efidisk needs some work =
to
>> support that.
>>
>=20
> Other than loopback, all devices follow the naming scheme insluding typ=
e
> prefix as detailed in manual. "usbN" means that the device is accessed
> using GRUB own modules. To use chainloader on EFI you have to avoid
> loading any USB modules and use hdX names.

Ok, I tried, but then the external disk is not visible and ls only shows
me hd0. Can you see a possible solution ?


--=20
Herv=C3=A9

