Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UCYF1-000213-Op
	for mharc-grub-devel@gnu.org; Mon, 04 Mar 2013 11:27:55 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52853)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1UCYEv-0001zj-1D
	for grub-devel@gnu.org; Mon, 04 Mar 2013 11:27:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1UCYEo-00034S-F5
	for grub-devel@gnu.org; Mon, 04 Mar 2013 11:27:48 -0500
Received: from mail-qa0-f49.google.com ([209.85.216.49]:56769)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1UCYEo-00034M-AU
	for grub-devel@gnu.org; Mon, 04 Mar 2013 11:27:42 -0500
Received: by mail-qa0-f49.google.com with SMTP id o13so1268240qaj.15
	for <grub-devel@gnu.org>; Mon, 04 Mar 2013 08:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=qWMl1kS+orXWK6qmujj8M7HfU4qqdH5S8rIuf+t/CRU=;
	b=Nr2f/sovoBUsI7Vt3xkXdQoUNL7hqpBtrZVZS7PTRq8ll6iG0L7MTvn66XAkILBx9m
	ZMYPBceBSAi8yD2zfd49x9YJJo+jNUlnUCiGAED/x1M1wW2TtjBz5FHls0MvI8lXjqrf
	UnglNtNUW4m8uAf3qDNzM4JjHttwrYDtvKy4F0zefRoTBXiUsXLLeQWyrukKsGR0hNo+
	EcIXX2P0IDBLd2bxrS67c7QhsEHetPBIdaoXLsEhO1G+KEEUBSPWU/aZHFZOfTaXOzev
	JM9voHjUkJF6qc9hKYnk2NubnHORZeng0eM4FhuA4Swu5wrZGhGpLT1FRPkFf0g2d69d
	D1Qg==
MIME-Version: 1.0
X-Received: by 10.49.120.225 with SMTP id lf1mr35332584qeb.14.1362414461438;
	Mon, 04 Mar 2013 08:27:41 -0800 (PST)
Received: by 10.49.15.137 with HTTP; Mon, 4 Mar 2013 08:27:41 -0800 (PST)
In-Reply-To: <1360696755.21718.53.camel@pracovna>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
	<1360696755.21718.53.camel@pracovna>
Date: Mon, 4 Mar 2013 20:27:41 +0400
Message-ID: <CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
Subject: Re: USB3 3TB HDD boot
From: Bob Lemar <forega17@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.216.49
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
X-List-Received-Date: Mon, 04 Mar 2013 16:27:54 -0000

Thank you for your replies.


Yes, it is definitely BIOS problems as it doesn't allow to boot from
external drive directly (via BIOS boot order settings). It doesn't
show this drive at <F10> boot menu even after soft reboot. So BIOS
doesn't provide access to GRUB like to any other drives or USB
flashes.

And I suppose to think that it is not a bug, it is a feature. And
feature of external drive, not a BIOS. Vendors of spinning external
drive try to limit "uptime" of theirs HDD. External HDD could start as
soon as USB is powered but do not want to do it. It only starts when
OS tell it to start up (this commands are magic for me).

Facts:

- External drive is logically 4K (not a 512e thing). It is not a problem ye=
t.

- USB 3 is not a problem yet. The drive doesn't work with USB 2 just
the same way. So it is not "nativeness" BIOS-USB hub communication
problem.

- BIOS behavior is correct (it power up USB);

- external drive behavior is correct (it is powered but starts only on
demand and it is sleeping in many cases including PC start);

- GRUB behavior is correct (it boots from drives that BIOS told him
about; only OS can detect this device as mass storage because it was
designed that way).

- Ales, you were absolutely right with floppy for booting CD trick
example. While MB, HDD firmwares and bootloader have predictable and
correct behavior some users would like to have bootloader feature
(GRUB command) that wake up external HDDs and re-detect drives.

Resolution:

- Boot USB thumb and use kexec to boot external HDD.
I did: (1) clone linux to external drive; (2) correct fstab at
external; (3) boot into internal drive OS; (4) mount external HDD
which became visible; (5) kexec images and boot external drive. // I
am not sure that only external drive files were used at second boot --
need to do clear experiment with minimal os at internal device or
thumb flash. kboot and petitboot are possible solve this problem.

- It is good point to create feature request at BugTracker. I wish
GRUB has command to power up external USB HDD and do manual redetect.
But I don't know what is happening technically when OS do it. I guess
I should find out it to be more specific while filling bug.

On Tue, Feb 12, 2013 at 11:19 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrot=
e:
> Hi Bob,
>
> it is probably not GRUB bug according to Your description - it looks to
> be BIOS problem.
>
> 1.
> Currently I have no idea about Your HW, but it looks like Your xHCI (USB
> 3.0 controller) is not "native" part of the PC handled by BIOS, i.e.
> BIOS cannot boot from any device connected to USB 3.0 port.
>
> Or, if You are able to boot some another USB 3.0 devices on the same USB
> 3.0 port, BIOS probably cannot handle such huge device (4K sectors and
>>2TB) - or has some another problem with Your new device.
> But, unfortunately, the final result is the same - BIOS cannot load GRUB
> and any other boot loader from Your new SEAGATE drive =3D> You cannot boo=
t
> anything directly from such device.
>
> There is no (easy) solution for such situation - it looks to be similar
> situation like e.g. if You want boot from CD on some very old machine
> where BIOS is able to boot only from floppy and it doesn't support
> booting from CD...
>
> Possibly You can use some additional small USB flash disc connected to
> USB port where it can be handled by BIOS. Install GRUB manually on this
> additional device together with copy of linux and initrd images from
> SEAGATE Expansion, properly modify grub.cfg and boot Linux kernel from
> it. I am afraid there is no better way. :-(
>
> 2.
> Maybe is better to use GRUB BugTracker for such things, this case looks
> more like bug report than developer's talk.. :-)
>
> BR,
> Ales
>
> Bob Lemar wrote:
>> Hi, guys
>>
>> I got new SEAGATE Expansion USB 3.0 and want to boot linux from it.
>>
>> I have successfully booted various linuxes before with different
>> loaders from USB thumb flashes. But I cannot do it with this external
>> drive.
>>
>> There are three problems: USB3, 4K sectors and >2TB.
>>
>> I try grub2 (fedora 17). Grub2 doesn't power on external USB drive.
>> The drive is spinning up only after some OS is starting to load after
>> grub2. So grub2 and BIOS don't see external HDD.
>>
>>
>> Can someone point me out:
>>
>> 1. either how to turn on external USB3 driver while computer is in grub2=
?
>>
>> 2. or how to load OS with kexec from external USB3 4K sector drive
>> (from OS which is located at internal HDD)?
>>
>> --
>> Best regards, Bob
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Best regards, Bob

