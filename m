Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YcWST-0006RZ-GF
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2015 05:58:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57569)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YcWSQ-0006QW-A0
	for grub-devel@gnu.org; Mon, 30 Mar 2015 05:58:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YcWSP-0001Pe-Ep
	for grub-devel@gnu.org; Mon, 30 Mar 2015 05:58:10 -0400
Received: from mail-qc0-x22f.google.com ([2607:f8b0:400d:c01::22f]:36193)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YcWSP-0001PS-B9
	for grub-devel@gnu.org; Mon, 30 Mar 2015 05:58:09 -0400
Received: by qcgx3 with SMTP id x3so8692217qcg.3
	for <grub-devel@gnu.org>; Mon, 30 Mar 2015 02:58:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=0Si44paihim5uOazrAYPp5UuRg6YxVNM1YP7hJgWmew=;
	b=ZoDfXpI5azqK4vrXTghnU/9jEgy2UecytPiztPeT3Crch5MZSqinbI5kMEbMZ12ydL
	DqErPuHG5zHylIZB3TUozrlTAgAvhdSWp5WLvbhOg6QRa3yYfDWAoUaOghP5PGj7CT3K
	yZcEm4xIDGNKSAoabGnhICsem83AC3USonQzQgV6NR/9o5DrRW6uzyeJE1745jUm3gxh
	AijgKYGXYn5e7G8rldDBnx7HwC3gQxzzKWvM5FJrmvylq/fnKLpQ/gNd1xW9IdcXb7jb
	UNp7NKgv+iwDZvjVHgRz2WyLNsbNeZEqYATk/m/qj0AsBkiEt3FFoke7koFvKgNQJFl6
	fuFA==
MIME-Version: 1.0
X-Received: by 10.55.50.79 with SMTP id y76mr65764921qky.20.1427709488659;
	Mon, 30 Mar 2015 02:58:08 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Mon, 30 Mar 2015 02:58:08 -0700 (PDT)
In-Reply-To: <5519183F.2040509@gmail.com>
References: <5517EBD8.8070901@zen.co.uk>
	<20150329161224.5192abb7@opensuse.site>
	<5519183F.2040509@gmail.com>
Date: Mon, 30 Mar 2015 12:58:08 +0300
Message-ID: <CAA91j0Vq6CZd4i-8HfZA--=tS6vDtHLVRHkc3wddLyB3kr8GeA@mail.gmail.com>
Subject: Re: grub-lnstall option (UEFI) for chainloading
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22f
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
X-List-Received-Date: Mon, 30 Mar 2015 09:58:11 -0000

On Mon, Mar 30, 2015 at 12:32 PM, Vladimir '=CF=86-coder/phcoder'
Serbinenko <phcoder@gmail.com> wrote:
> On 29.03.2015 15:12, Andrei Borzenkov wrote:
>>
>> =D0=92 Sun, 29 Mar 2015 13:11:04 +0100
>> Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>>> Hello,
>>> Currently when installing grub2 on UEFI, the running system's grub2
>>> writes an entry to the ESP making it the controlling grub.
>>>
>>> Can an option to grub2-install be added that installs only to
>>> /boot/grub2 and creates core.efi, but does *not* write into the ESP?
>>>
>>> This would provide similar functionality to the --no-bootsector option
>>> used in PC-BIOS systems for using a Master grub partition that
>>> chainloads into multiple operating systems.
>>
>>
>> Yes, for a long time I cherish idea of "only update /boot/grub and
>> create core.img" option. May be something like generic
>>
>> --no-platform-setup
>>
>> that will simply exit after image is created. --no-nvram is too
>> specific name to roll this into it. We can then deprecate
>> --no-bootsector and --no-nvram (actually as --no-bootsector is new just
>> drop it).
>>
> GRUB already has --no-nvram for EFI.
> --no-nvram has different meaning than what you describe. --no-nvram still
> copies all the files to their target destinations, in EFI case to ESP, ju=
st
> doesn't register them in NVRAM. It's useful if you want to fix GRUB setup=
 on
> another computer by plugging its disk in USB enclosure.
> I'm unclear about which semantics you want. Should --no-platform-setup st=
ill
> put boot.img to $prefix/i386-pc ?

Yes. It should copy modules to /boot/grub, run usual $prefix
detection, create core.img (whatever name for the current platform it
has) but stop here. In particular, it should not copy it into ESP on
EFI :)

>                                                Probably yes, but it's alr=
eady part of
> platform-dependent install.

I do not insist on this name. I just cannot think about better alternative.

>                                         Should we split the switch (platf=
orm) in
> grub-install to 2 switches then ?

Not sure I understand it, sorry.

There main use case is master bootloader that chainloads (in broad
sense) bootloader for each installed system. In this case we do NOT
want core.img to be copied anywhere, because master bootloader will
load it. We DO want it to be fully functional core.img though,
including working reference to $prefix.

