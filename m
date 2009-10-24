Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1ZsW-0002Ij-VF
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 02:13:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1ZsV-0002IO-7s
	for grub-devel@gnu.org; Sat, 24 Oct 2009 02:13:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1ZsQ-0002Hs-Gm
	for grub-devel@gnu.org; Sat, 24 Oct 2009 02:13:26 -0400
Received: from [199.232.76.173] (port=52237 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1ZsQ-0002Hp-Ac
	for grub-devel@gnu.org; Sat, 24 Oct 2009 02:13:22 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:51969)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N1ZsP-0005vH-P6
	for grub-devel@gnu.org; Sat, 24 Oct 2009 02:13:22 -0400
Received: by pwj10 with SMTP id 10so2486500pwj.26
	for <grub-devel@gnu.org>; Fri, 23 Oct 2009 23:13:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PCQgAt9WhWCHPOYfV8bwQUS7xy4kcHzLgBqCReqvm2Q=;
	b=l5ReTKxa84TruNCBbX6fwIRzBhGjsomXiz5OX1YKA7iFDoW+/pnRE9/1vymD02foQ1
	uVnXVtYIC6dNXOHSbTnNDaR7gCI7u0WY8w3/sFQuM5DcGtQTpPUpOpFk71T/gsIPIUhx
	AfHqTC7uVD6OXXDFJp7grHoyCwVfCz/0PyhZM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=At0v47aWT9N3nnTIY4E/DwkU+oANbZIVKix5PpFNG1uA5Ef3ueIFYicdoG+PeaOKlq
	wIHiBc6x4JZI79P/FT0aMdqjS05s7W5IXckiEF+u5ty8jZZmckR8agI17lgWSea01nxK
	l5tRf7iGkmoORjR3Ij64CKNqzzXhue0ihNKx0=
MIME-Version: 1.0
Received: by 10.140.148.11 with SMTP id v11mr1918374rvd.58.1256364800625; Fri, 
	23 Oct 2009 23:13:20 -0700 (PDT)
In-Reply-To: <4AE21358.60906@scarlet.be>
References: <KRWS8O$9B9756AFC9719FB815AF808F58014F73@scarlet.be>
	<ca0f59980910220231udbf5cb5jf2a8043304e0130e@mail.gmail.com>
	<4AE21358.60906@scarlet.be>
Date: Sat, 24 Oct 2009 14:13:20 +0800
Message-ID: <ca0f59980910232313h7e7e4d6eu223ad29d5f37d481@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Sat, 24 Oct 2009 06:13:27 -0000

On Sat, Oct 24, 2009 at 4:34 AM, rubisher <rubisher@scarlet.be> wrote:
> Bean wrote:
>>
>> On Thu, Oct 22, 2009 at 5:12 PM, rubisher <rubisher@scarlet.be> wrote:
>>>>
>>>> On Thu, Oct 22, 2009 at 12:03 AM, rubisher wrote:
>>>>>
>>>>> Bean wrote:
>>>>>>
>>>>>> On Mon, Oct 12, 2009 at 4:55 PM, Felix Zielcke wrote:
>>>>>>>
>>>>>>> David are you still there?
>>>>>>> And also anyone who has access to a powerpc machine (and experience=
)?
>>>>>>>
>>>>>>> In Debian we the problem that the `__ashldi3' and `__bswapsi2'
>>>>>>> symbols
>>>>>>> can't be found in the grub-ieee1275 build on powerpc and also sparc=
.
>>>>>>>
>>>>>>> Jordi already noticed this with the 1.96+20090721-4 IIRC and now
>>>>>>> other
>>>>>>> people noticed this with 1.97~beta3
>>>>>>> AFAICS there wasn't anything relevant changed on our side, so seems
>>>>>>> to
>>>>>>> be a gcc issue.
>>>>>>>
>>>>>>> `__ashldi3' is listed in include/grub/powerpc/libgcc.h and
>>>>>>> `__bswapsi2'
>>>>>>> in the sparc64 header.
>>>>>>> But something has now changed that this isn't enough anymore, at
>>>>>>> least
>>>>>>> in Debian.
>>>>>>>
>>>>>>> We used gcc 4.3.3 at the time Jordi noticed this and now switched t=
o
>>>>>>> gcc-4.4.1.
>>>>>>>
>>>>>>> And David we still have this sparc bug open, which I forwared to
>>>>>>> grub-devel:
>>>>>>> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D538030
>>>>>>
>>>>>> Hi,
>>>>>>
>>>>>> Try my branch, it includes the libgcc functions in grub instead of
>>>>>> rely on external library. It builds and run properly for
>>>>>> powerpc-ieee1275 last time I check.
>>>>>>
>>>>> Hello Mr bean ;<)
>>>>>
>>>>> I reach to grab your git tree but even a fresh pull still failed to
>>>>> build
>>>>> from src as follow:
>>>>> grub_emu-normal_main.o: In function `uitree_append':
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
>>>>> reference to `grub_uitree_root'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
>>>>> reference to `grub_uitree_root'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
>>>>> reference to `grub_uitree_find'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:179: undefined
>>>>> reference to `grub_uitree_create_node'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:184: undefined
>>>>> reference to `grub_uitree_set_prop'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:185: undefined
>>>>> reference to `grub_uitree_set_prop'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:186: undefined
>>>>> reference to `grub_tree_add_child'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:172: undefined
>>>>> reference to `grub_uitree_create_node'
>>>>> /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:175: undefined
>>>>> reference to `grub_tree_add_child'
>>>>> collect2: ld returned 1 exit status
>>>>> make[1]: *** [grub-emu] Error 1
>>>>> make[1]: Leaving directory
>>>>> `/Sources/jso/Grub2.deb/grub2-git091021/build/grub-common'
>>>>> make: *** [build/grub-common] Error 2
>>>>> dpkg-buildpackage: error: debian/rules build gave error exit status 2
>>>>>
>>>>> Any idea/advise?
>>>>
>>>> Hi,
>>>>
>>>> I forget to add some file for grub-emu previously, but it's fixed
>>>> already, pull the latest code.
>>>>
>>>> --
>>>> Bean
>>>>
>>>> gitgrub home: http://github.com/grub/grub/
>>>> my fork page: http://github.com/bean123/grub/
>>>>
>>> Sorry I would have to be more accurate:
>>> the git log said:
>>> commit eb03e2575b2c0b1b4fd83f33a741f6fef3b93339
>>> Author: Bean <bean123ch@gmail.com>
>>> Date: =A0 Wed Oct 21 01:11:27 2009 +0800
>>>
>>> =A0 =A0Minor bug fix for parameter handling.
>>>
>>> commit 8a3390f0164c89e8ae73884672556a9b31cbd766
>>> Author: Bean <bean123ch@gmail.com>
>>> Date: =A0 Tue Oct 20 22:37:32 2009 +0800
>>>
>>> =A0 =A0Support dialog and template, set maximum text mode for EFI.
>>>
>>> Anyway, I remove all and clone it again:
>>> git clone http://github.com/bean123/grub.git
>>> copy this git tree in a working dir then run autogen.sh; mkdir build; c=
d
>>> build; ../configure; make
>>> which still failed the same way.
>>>
>>> Did i miss something???
>>
>> Hi,
>>
>> Oh I see, you use the powepc port, I only fix the x86 port. A quick
>> fix is to open conf/powerpc_ieee1275.rmk, find grub_emu_SOURCES and
>> add menu/tree.c and menu/uitree.c.
>>
>>
> Thanks that's help to continue and to finish the build but failed to asse=
mle
> the image:
> /usr/bin/grub-mkelfimage --directory=3D/usr/lib/grub/powerpc-ieee1275
> --output=3D/boot/grub/grub fat part_msdos
> grub-mkimage: error: unresolved symbol _savegpr_29
>
> But if I manage to rebuild it with -O0 (or -O2), I reach to boot it ;-).
> But I guess there isn't enough module loaded because at grub prompt, it
> didn't find any disk?
>
> That said by default the dpkg build the kern.img as follow:
>
> # /usr/bin/grub-mkelfimage --directory=3D/usr/lib/grub/powerpc-ieee1275
> --output=3D/boot/grub/grub fat part_msdos
>
> and create for me a grub.cfg with severall menuentries like:
> ### BEGIN /etc/grub.d/10_linux ###
> menuentry "Debian GNU/Linux, with Linux 2.6.30-2-powerpc64" {
> =A0 =A0 =A0 =A0insmod ext2
> =A0 =A0 =A0 =A0set root=3D(hd1,3)
> =A0 =A0 =A0 =A0search --no-floppy --fs-uuid --set
> 16ef0754-c845-46e9-a948-b9669ee68329
> =A0 =A0 =A0 =A0linux =A0 /vmlinux-2.6.30-2-powerpc64
> root=3DUUID=3D3c51c43e-63a7-4ff1-9b1c-cf98addcb7ed ro =A0quiet
> =A0 =A0 =A0 =A0initrd =A0/initrd.img-2.6.30-2-powerpc64
> }
>
> Given those 2 elements, I presume that the fact grub2 isn't able to find =
any
> disk is because it lakes of one or more module either in the build image =
or
> in menuentry (I just started with grub2 2 weeks ago so please appology if
> don't yet understand all details)?
>
> As it seems that you have some experience with powerpc, may be can you
> advise me with some your tips (how did you build your image, a sample of =
one
> your menuentry?): I also tried to follow recipe of
> <http://grub.enbug.org/TestingOnPowerPC> i.e.
> # cd /usr/lib/grub/powerpc-ieee1275 (where *.mod stand)
> # /usr/bin/grub-mkelfimage -n --directory=3D/usr/lib/grub/powerpc-ieee127=
5
> --output=3D/boot/grub/grubof.modules *.mod
> (-n for pseries) but this image sadely make panicing ofs:
> DEFAULT CATCH!, exception-handler=3Dfff00300
> at =A0 %SRR0: 0000000000c3c25c =A0 %SRR1: 800000000000b002
> Call History
> ------------
> @ =A0- c3c1f0
> close-package =A0- c58060
> (poplocals) =A0- c3a758
> (init-program) =A0- c7e298
> boot =A0- c7ec7c
> evaluate =A0- c4a638
> invalid pointer - d83655
> invalid pointer - f
> invalid pointer - f
> catch =A0- c38fe8
> bt-task-boot-on-this =A0- d140d8
> (poplocals) =A0- c3a758
> catch =A0- c38fe8
> execute-device-method =A0- c58bcc
> (poplocals) =A0- c3a758
> (select-boot-seq) =A0- c59ba4
>
> Client's Fix Pt Regs:
> Client's Fix Pt Regs:
> =A000 00100000000001f4 ffffffffffffffff 00000000deadbeef fffffffffffffffc
> =A004 0000000000000000 0000000000000000 0000000000000000 0000000000000001
> =A008 0000000000001000 0000030002001000 0000000000000003 0000000000007000
> =A00c 0000000022800000 0000000000c17100 0000000000c18000 000000000009c4b0
> =A010 0000000000db8c20 0000000000db8939 0000000000c57d80 0000000000c58060
> =A014 0000000000000000 ffffffffffffffff 0000000000000000 0000000000000000
> =A018 0000000000c13000 0000000000c38000 0000000000c14d40 0000000000c16ec0
> =A01c 0000000000c20000 0000000000c3fdf0 0000000000c11ea0 0000000000c10fa8
> Special Regs:
> =A0 =A0%IV: 00000300 =A0 =A0 %CR: 84800000 =A0 =A0%XER: 20000008 =A0%DSIS=
R: 08000000
> =A0%SRR0: 0000000000c3c25c =A0 %SRR1: 800000000000b002
> =A0 =A0%LR: 0000000000c3c1f0 =A0 =A0%CTR: 0000000000000000
> =A0 %DAR: ffffffffffffffff
> Virtual PID =3D 0
> =A0ofdbg
>
> At this point I am worry that the change of optimization compile option (=
-Os
> -> -O0) break something or am I facing to some issue related to my ofs or
> something else in config file (e.g. I just figure out that I didn't chang=
e
> my grub.cfg with the usage of lasetest describe image grubof.modules: I
> didn't remove the 'insmod ext2', thought?)

Hi,

Don't include all modules, the boot image seems to be broken when it
exceed certain size. The following list should be enough:

minicmd fat part_msdos normal sh ls linux

in the grub shell, use ls command to list detected devices.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


