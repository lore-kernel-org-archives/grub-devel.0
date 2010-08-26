Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ooaax-00081f-Ds
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 07:26:11 -0400
Received: from [140.186.70.92] (port=57495 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ooaau-000817-8a
	for grub-devel@gnu.org; Thu, 26 Aug 2010 07:26:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Ooaas-00084c-Fu
	for grub-devel@gnu.org; Thu, 26 Aug 2010 07:26:08 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:38541)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Ooaas-00084R-8Y
	for grub-devel@gnu.org; Thu, 26 Aug 2010 07:26:06 -0400
Received: by wwj40 with SMTP id 40so2386727wwj.30
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 04:26:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=ziKf1oN5Gbh34aLfgXM5218Y9ekKtZN+xCZ9OcRPH2o=;
	b=SAZzFbFG4OXC+Wa1gQu2YwFehTu2e7VE3YiaJPCvLSog316L/hMMMbUqN1xHPuRA4e
	jQCXYfNRBl/fhxaTvwN1fBrmwxCmaZsMUayGSX0Hlgm76yB4HykFgyCQnxBCrxcwbdWX
	WJ8/fesGUIz+/XvdGmyrDXzBx1Trnub0hYDzE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=nV36GBRQucnoTNa57+IeX1+DMw0pw+O/F0Nk9BIb0bWZfaGSWcIhe5zurKB3/rCBi9
	xD2Svsevc8EkQNp1bV5cnN41b46+1F4DSOj8WqX5EaRvLrXKshsWyS8xulSXpzffR/iE
	Gl+Sggh3vQTjsqGlaZ6vn8p4U37X+MuKcvaXM=
Received: by 10.227.12.223 with SMTP id y31mr8553671wby.193.1282821965257;
	Thu, 26 Aug 2010 04:26:05 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Thu, 26 Aug 2010 04:25:45 -0700 (PDT)
In-Reply-To: <4C76415C.2060609@gmail.com>
References: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>
	<4C747249.4080205@gmail.com>
	<AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
	<4C74E602.1060308@gmail.com>
	<AANLkTingjPUTUSCgkURXR8HDDWQrBVVYn41GQG+EaUt6@mail.gmail.com>
	<AANLkTin7Ri_3-QqDv7xtp0f_1s_S2geA7xdjr9HcMbAq@mail.gmail.com>
	<4C762609.303@gmail.com>
	<AANLkTikKaE0sd2kLRdqhy_uUYVERVXCfz0g_UHQ4uXjv@mail.gmail.com>
	<4C76415C.2060609@gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Thu, 26 Aug 2010 16:55:45 +0530
Message-ID: <AANLkTimtkFZc_fzTM_DuU_Usny2FWaNiWeQgnPCOF6dd@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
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
X-List-Received-Date: Thu, 26 Aug 2010 11:26:09 -0000

2010/8/26 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 08/26/2010 12:04 PM, KESHAV P.R. wrote:
>> 2010/8/26 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>>
> GRUB doesn't handle the choice of driver by EFI. I would recommend
> loading only efi_gop since efi_uga is hacky.
> If you supply the qemu image to test I might be interested in finding
> out the reason of this.
>>
>>> Additionaly DUET is labeled as being for test purposes only and not for
>>> regular use.
>>>
>> I know it is for test purposes only. I compile DUET (both EDK and
>> EDK2) in windows using visual studio. I use DUET to boot windows 7 x64
>> in UEFI-GPT mode because I have a GPT partitioned disk in a way hybrid
>> mbr cannot be used because I need access to all the partitions in
>> windows. Windows does not allow mixing BIOS+GPT
> Call Microsoft, and tell them to stop telling the crap about the
> impossibility of GPT+BIOS.

No one in the windows world know much about gpt, leave alone uefi. One
of the advantages of open-source world is the direct user-developer
interaction which in Microsoft's case is not possible.

>> =C2=A0like linux or grub2
>> allows. If you to try the DUET firmwares you can download it from
>> http://tiano-efi-duet-folder-sk.4shared.com/ where I have given
>> instructions on how to set it up (requires windows).
>>
>>
> EDK2 can be compiled with mingw under GNU/Linux.
> You don't approach the problem from right angle. Rather than trying to
> make grub work under DUET with all the incurring penalties you should
> look into loading DUET from GRUB. If DUET supported multiboot it would
> be trivial. I would recommend suggesting multibootor multiboot2 to DUET
> guys. With lack of those you need to stick to chainloader.
>>

In the starting I tried to chainload DUET from grub2 bios, the duet
bootsector fails to find the Efildr20 and it did not work (I tried a
min of 10 times) . I gave up trying to chainload DUET and instead
started using grub2 uefi through DUET. I like the way UEFI works and I
have no plans to revert back to MBR partitioning for the sake of
windows compatibility.

See

http://sourceforge.net/mailarchive/forum.php?thread_name=3Dh2r2a50f78810040=
11438m89746f5ct7f0d54bdd176ae15%40mail.gmail.com&forum_name=3Dedk2-devel

http://sourceforge.net/mailarchive/forum.php?thread_name=3DFC2FB65B4D919844=
ADE4BE3C2BB739AD1E038288%40shsmsx501.ccr.corp.intel.com&forum_name=3Dedk2-d=
evel

The tianocore guys recommended using OVMF under qemu or VirtualBox for
UEFI booting, but the prblem is I want UEFI booting in real hardware
using my real HDD (not some virtual HDD file).

The bootsector files used by duet are

http://tianocore.git.sourceforge.net/git/gitweb.cgi?p=3Dtianocore/edk2;a=3D=
blob_plain;f=3DDuetPkg/BootSector/Mbr.S;hb=3DHEAD
http://tianocore.git.sourceforge.net/git/gitweb.cgi?p=3Dtianocore/edk2;a=3D=
blob_plain;f=3DDuetPkg/BootSector/bs32.S;hb=3DHEAD

In case of  GPT (instead of Mbr.S)
http://tianocore.git.sourceforge.net/git/gitweb.cgi?p=3Dtianocore/edk2;a=3D=
blob_plain;f=3DDuetPkg/BootSector/Gpt.S;hb=3DHEAD

This is the flow chart
http://tianocore.git.sourceforge.net/git/gitweb.cgi?p=3Dtianocore/edk2;a=3D=
blob_plain;f=3DDuetPkg/BootSector/FILE.LST;hb=3DHEAD

Regards.

Keshav

