Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7gdT-0004nC-0O
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2013 01:25:03 -0500
Received: from eggs.gnu.org ([208.118.235.92]:58042)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U7gdQ-0004mv-Su
	for grub-devel@gnu.org; Tue, 19 Feb 2013 01:25:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U7gdL-0008Pg-PQ
	for grub-devel@gnu.org; Tue, 19 Feb 2013 01:25:00 -0500
Received: from [50.115.112.57] (port=40558 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U7gdL-0008PX-Gm
	for grub-devel@gnu.org; Tue, 19 Feb 2013 01:24:55 -0500
Received: from c-24-9-205-42.hsd1.co.comcast.net ([24.9.205.42]:64757
	helo=mingisapsycho.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1U7gdJ-0039ap-KJ
	for grub-devel@gnu.org; Mon, 18 Feb 2013 23:24:53 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: GRUB and the risk of block list corruption in extX
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAA91j0XOtgcqiF2DHy9AT1tickwWLsqt2P3ayf8HSL7bxYJf8g@mail.gmail.com>
Date: Mon, 18 Feb 2013 23:24:50 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <6F446F2C-5CEE-4516-8F03-5B6F16AEA251@colorremedies.com>
References: <51138645.4050405@ts.fujitsu.com>
	<CAEaD8JPvEzCy=msDCzezzAn25Nc-n6cLfSTU2Jao1z2MS3UbmA@mail.gmail.com>
	<51153345.2020509@ts.fujitsu.com>
	<0088990F-66E5-4F51-A9C4-3BD8963A6DA0@colorremedies.com>
	<512261FE.2090604@ts.fujitsu.com>
	<E2C68865-294D-47A5-846A-0C7CBDFBA9E5@colorremedies.com>
	<CAA91j0XOtgcqiF2DHy9AT1tickwWLsqt2P3ayf8HSL7bxYJf8g@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 19 Feb 2013 06:25:02 -0000


On Feb 18, 2013, at 10:02 PM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:

>=20
> Chainloading is actually the only sane way to do multiboot. While it
> may have started due to BIOS limitations, today chainloading is simply
> passing control to another bootloader.

If a system has only linux, chain loading doesn't need to be used at =
all. In particular if GRUB2 is employed.

The only case I know of that necessitates chain loading with GRUB2 is =
Windows on BIOS hardware because there isn't a GRUB boot loader to =
replace the Windows OSLoader processes.

> If you want to have "master" bootloader that loads everything else,
> you have to ensure that when "something else" changes, it is reflected
> in master bootloader configuration. That's unrealistic.

It's also untrue. GRUB can first load a grub.cfg pointing to the =
grub.cfg of each distribution; those distribution specific grub.cfg's =
are updated by those distributions. The first grub.cfg only needs =
updating when a distribution is added/subtracted - which is no different =
than what you'd have to do with the first boot loaders config if you =
were chain loading to a 2nd bootloader rather than to merely a =
configuration file.

> I have test VM with Windows/Fedora/openSUSE. I installed openSUSE

> after Fedora. Wanna guess if openSUSE kerenls are present in Fedora
> grub.cfg?

The lack of cooperation on inter-distribution multiboot experience is =
orthogonal to chain loading.

>=20
>> Name something you can only do via chainloading that you cannot do by =
keeping a singular
>> primary boot loader up-to-date.
>=20
> This requires close cooperation between *all* installed OSes that is
> simply not going to happen.

Chainloading doesn't solve this problem. You still have a primary =
bootloader that doesn't know anything about the 2nd, 3rd, 4th =
bootloaders. You still have to rewrite some configuration file to make =
it aware of the distribution specific boot loader.

>=20
> Oh, and how to you add options for Windows loader to you primary grub2
> bootloader?

Windows on BIOS does necessitate chain loading, that's its legacy.

>=20
>> Chainloading is a relic of BIOS limitations. It's a relic of boot =
sectors. That's not how things
>> work with UEFI. The way forward is precisely the end to chainloading.
>=20
> Huh? EFI has master bootloader which *chainloads* other bootladers. If
> anything, this is "chainloading made right".


OK I think that's a broad use of chain loading. UEFI defines a boot =
manager, which is used to choose a boot loader application, which loads =
a kernel. In that envisioned sequence there's no actual replacement of a =
block of instructions with another. The boot manager runs within UEFI, =
the OS loader application runs along side the boot manager as part of =
boot services, and the kernel is loaded by the OS loader into a separate =
area of memory too - it's not wholesale replaced. So I wouldn't call it =
chain loading unless you're going to significantly broaden the =
definition of chain loading.

In the case of Fedora and Secure Boot, shim.efi loads grubx64.efi, and =
that might be chainloading if grubx64.efi actually replaces shim.efi. I =
don't know if it does, it seems they'd have to be independently located =
in memory because shim.efi needs to confirm/deny the signed status of =
grubx64.efi before it's executed.

In the case of GRUB Legacy chain loading GRUB2 or winload.exe, yeah sure =
it's real mode so code in a 512KB is literally being replaced with read =
in code. That's chain loading.

And in any case, UEFI doesn't rely on boot sectors, let alone block =
lists. The one and only boot loader you choose via the boot manager is =
expected to be capable of reading the file system that contains the =
kernel and initramfs.


Chris Murphy=

