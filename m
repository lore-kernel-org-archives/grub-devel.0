Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7inp-0000P0-VH
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2013 03:43:53 -0500
Received: from eggs.gnu.org ([208.118.235.92]:36274)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1U7inm-0000O3-Rc
	for grub-devel@gnu.org; Tue, 19 Feb 2013 03:43:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1U7inl-0002ky-7S
	for grub-devel@gnu.org; Tue, 19 Feb 2013 03:43:50 -0500
Received: from mail-ie0-x229.google.com ([2607:f8b0:4001:c03::229]:46213)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1U7inl-0002ko-0s
	for grub-devel@gnu.org; Tue, 19 Feb 2013 03:43:49 -0500
Received: by mail-ie0-f169.google.com with SMTP id 13so8315149iea.0
	for <grub-devel@gnu.org>; Tue, 19 Feb 2013 00:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=e1fDeBYdZpuW41q4a4loIVWP2AJNl2E1mrv4SqFbs6s=;
	b=MCB3Og2yc8FfVQbqE1NK+nQ+ny6F/we42doS993wKBWZyQjWBOoZw9HL7nTmyYVIsR
	85dvjxHZCk/k+iSK+QjdIvUMK0XWRnVQDEuKu1q2i/3ULKz9cFuE5PNC8PitQS20O8Sa
	qFBxX22IwSseARRF9o0dLBmm5MlWa/XbyAYnT1Ea+EnLQOBly+OZJuJrVqlsXCq5HFDN
	9DUysRQlr0M++aGn/KuTWTV/M3HYXb4Wt9XrZDEKQKIlnqzNm95BXbUtCwQ0v2qtlsXC
	u36iaJBbLRQwiAn67ss7WcVcia0tkczFKSRYxZjNumBKMBql27sDfeymwMYRt5jd6+VL
	95Yg==
MIME-Version: 1.0
X-Received: by 10.50.214.67 with SMTP id ny3mr8801783igc.13.1361263427466;
	Tue, 19 Feb 2013 00:43:47 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.147.65 with HTTP; Tue, 19 Feb 2013 00:43:47 -0800 (PST)
In-Reply-To: <6F446F2C-5CEE-4516-8F03-5B6F16AEA251@colorremedies.com>
References: <51138645.4050405@ts.fujitsu.com>
	<CAEaD8JPvEzCy=msDCzezzAn25Nc-n6cLfSTU2Jao1z2MS3UbmA@mail.gmail.com>
	<51153345.2020509@ts.fujitsu.com>
	<0088990F-66E5-4F51-A9C4-3BD8963A6DA0@colorremedies.com>
	<512261FE.2090604@ts.fujitsu.com>
	<E2C68865-294D-47A5-846A-0C7CBDFBA9E5@colorremedies.com>
	<CAA91j0XOtgcqiF2DHy9AT1tickwWLsqt2P3ayf8HSL7bxYJf8g@mail.gmail.com>
	<6F446F2C-5CEE-4516-8F03-5B6F16AEA251@colorremedies.com>
Date: Tue, 19 Feb 2013 16:43:47 +0800
X-Google-Sender-Auth: j25pEgPVFE_o-G3aVy7QW6vGm14
Message-ID: <CAOx4COVKJFX0FzEVWdj1Da7OSwU7iJ_+KtzLfZpP1+ot1EpAnA@mail.gmail.com>
Subject: Re: GRUB and the risk of block list corruption in extX
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::229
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
X-List-Received-Date: Tue, 19 Feb 2013 08:43:52 -0000

2013/2/19 Chris Murphy <lists@colorremedies.com>:
>
> On Feb 18, 2013, at 10:02 PM, Andrey Borzenkov <arvidjaar@gmail.com> wrot=
e:
>
>>
>> Chainloading is actually the only sane way to do multiboot. While it
>> may have started due to BIOS limitations, today chainloading is simply
>> passing control to another bootloader.
>
> If a system has only linux, chain loading doesn't need to be used at all.=
 In particular if GRUB2 is employed.
>
> The only case I know of that necessitates chain loading with GRUB2 is Win=
dows on BIOS hardware because there isn't a GRUB boot loader to replace the=
 Windows OSLoader processes.
>
>> If you want to have "master" bootloader that loads everything else,
>> you have to ensure that when "something else" changes, it is reflected
>> in master bootloader configuration. That's unrealistic.
>
> It's also untrue. GRUB can first load a grub.cfg pointing to the grub.cfg=
 of each distribution; those distribution specific grub.cfg's are updated b=
y those distributions. The first grub.cfg only needs updating when a distri=
bution is added/subtracted - which is no different than what you'd have to =
do with the first boot loaders config if you were chain loading to a 2nd bo=
otloader rather than to merely a configuration file.

This is based on assumption that all foreign distribution must
maintain a grub.cfg which is not true.  If they offer options of other
bootloader than grub2 why bother them to maintain grub.cfg ?

>
>> I have test VM with Windows/Fedora/openSUSE. I installed openSUSE
>
>> after Fedora. Wanna guess if openSUSE kerenls are present in Fedora
>> grub.cfg?
>
> The lack of cooperation on inter-distribution multiboot experience is ort=
hogonal to chain loading.
>
>>
>>> Name something you can only do via chainloading that you cannot do by k=
eeping a singular
>>> primary boot loader up-to-date.

Some people who use standard mbr boot code to manage their booting,.
The reason they would like to keep that old practice is they don't
want to bet their destiny on any primary bootloader of any
distribution as it fails for whatever reasons would render your entire
system un-bootable. They could still booting to other distribution via
togging the active flag and perform the rescue of data.

In this case they require grub2 be chainloaded as secondary bootloader
not the master one.

Regards,
Michael

>>
>> This requires close cooperation between *all* installed OSes that is
>> simply not going to happen.
>
> Chainloading doesn't solve this problem. You still have a primary bootloa=
der that doesn't know anything about the 2nd, 3rd, 4th bootloaders. You sti=
ll have to rewrite some configuration file to make it aware of the distribu=
tion specific boot loader.
>
>>
>> Oh, and how to you add options for Windows loader to you primary grub2
>> bootloader?
>
> Windows on BIOS does necessitate chain loading, that's its legacy.
>
>>
>>> Chainloading is a relic of BIOS limitations. It's a relic of boot secto=
rs. That's not how things
>>> work with UEFI. The way forward is precisely the end to chainloading.
>>
>> Huh? EFI has master bootloader which *chainloads* other bootladers. If
>> anything, this is "chainloading made right".
>
>
> OK I think that's a broad use of chain loading. UEFI defines a boot manag=
er, which is used to choose a boot loader application, which loads a kernel=
. In that envisioned sequence there's no actual replacement of a block of i=
nstructions with another. The boot manager runs within UEFI, the OS loader =
application runs along side the boot manager as part of boot services, and =
the kernel is loaded by the OS loader into a separate area of memory too - =
it's not wholesale replaced. So I wouldn't call it chain loading unless you=
're going to significantly broaden the definition of chain loading.
>
> In the case of Fedora and Secure Boot, shim.efi loads grubx64.efi, and th=
at might be chainloading if grubx64.efi actually replaces shim.efi. I don't=
 know if it does, it seems they'd have to be independently located in memor=
y because shim.efi needs to confirm/deny the signed status of grubx64.efi b=
efore it's executed.
>
> In the case of GRUB Legacy chain loading GRUB2 or winload.exe, yeah sure =
it's real mode so code in a 512KB is literally being replaced with read in =
code. That's chain loading.
>
> And in any case, UEFI doesn't rely on boot sectors, let alone block lists=
. The one and only boot loader you choose via the boot manager is expected =
to be capable of reading the file system that contains the kernel and initr=
amfs.
>
>
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

