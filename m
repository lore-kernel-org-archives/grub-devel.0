Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLSTB-0007AZ-8i
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 09:06:49 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43229)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLST8-0007A1-C8
	for grub-devel@gnu.org; Tue, 30 Apr 2019 09:06:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLST2-0005Bf-G5
	for grub-devel@gnu.org; Tue, 30 Apr 2019 09:06:45 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:51964)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLST1-0005Ai-A6
	for grub-devel@gnu.org; Tue, 30 Apr 2019 09:06:39 -0400
Received: from [192.168.106.105] (x4d0924b7.dyn.telefonica.de [77.9.36.183])
	by csgraf.de (Postfix) with ESMTPSA id 9D3BF3900183;
	Tue, 30 Apr 2019 15:06:36 +0200 (CEST)
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] arm: Move trampolines into code section
From: Alexander Graf <agraf@csgraf.de>
X-Mailer: iPhone Mail (16E227)
In-Reply-To: <20190430121423.gxta5es2c3yjlodh@bivouac.eciton.net>
Date: Tue, 30 Apr 2019 15:06:35 +0200
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>, Steve McIntyre <steve@einval.com>,
	Colin Watson <cjwatson@ubuntu.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <FD8D64D1-1440-4B20-97F0-F712A1A50F17@csgraf.de>
References: <20190430001217.19304-1-agraf@csgraf.de>
	<20190430121423.gxta5es2c3yjlodh@bivouac.eciton.net>
To: Leif Lindholm <leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Apr 2019 13:06:47 -0000



> Am 30.04.2019 um 14:14 schrieb Leif Lindholm <leif.lindholm@linaro.org>:
>=20
>> On Tue, Apr 30, 2019 at 02:12:17AM +0200, Alexander Graf wrote:
>> When creating T32->A32 transition jumps, the relocation code in grub
>> will generate trampolines. These trampolines live in the .data section
>> of our PE binary which means they are not marked as executable.
>=20
> Which was always a bug.
>=20
>> This misbehavior was unmasked by commit a51f953f4ee87 ("mkimage: Align
>> efi sections on 4k boundary") which made the X/NX boundary more obvious
>> because everything became page aligned.
>>=20
>> To put things into proper order, let's move the arm trampolines into the
>> .text section instead. That way everyone knows they are executable.
>>=20
>> Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
>> Reported-by: Julien ROBIN <julien.robin28@free.fr>
>> Reported-by: Leif Lindholm <leif.lindholm@linaro.org>
>>=20
>> Signed-off-by: Alexander Graf <agraf@csgraf.de>
>=20
> Right, so with a brain that's actually awake:
>=20
>> ---
>> util/grub-mkimagexx.c | 29 +++++++++++++----------------
>> 1 file changed, 13 insertions(+), 16 deletions(-)
>>=20
>> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
>> index 2059890c3..af23fae52 100644
>> --- a/util/grub-mkimagexx.c
>> +++ b/util/grub-mkimagexx.c
>> @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char=
 *kernel_path,
>>      }
>>       }
>>=20
>> -  layout->kernel_size =3D ALIGN_UP (layout->kernel_size + image_target->=
vaddr_offset,
>> -                  image_target->section_align)
>> -    - image_target->vaddr_offset;
>> -  layout->exec_size =3D layout->kernel_size;
>> -
>> -  /* .data */
>> -  for (i =3D 0, s =3D smd->sections;
>> -       i < smd->num_sections;
>> -       i++, s =3D (Elf_Shdr *) ((char *) s + smd->section_entsize))
>> -    if (SUFFIX (is_data_section) (s, image_target))
>> -      layout->kernel_size =3D SUFFIX (put_section) (s, i, layout->kernel=
_size, smd,
>> -                          image_target);
>> -
>=20
> This patch only moves the below ifdef/conditional before the above
> stanza, which remains unchanged. So this does not affect !armhf at
> all. The generated diff is less than helpful here.
>=20
>> #ifdef MKIMAGE_ELF32
>>   if (image_target->elf_target =3D=3D EM_ARM)
>>     {
>>       grub_size_t tramp;
>> -      layout->kernel_size =3D ALIGN_UP (layout->kernel_size + image_targ=
et->vaddr_offset,
>> -                      image_target->section_align) - image_target->vaddr=
_offset;
>=20
> *boggle*, so we were double adjusting these on arm? That explains why
> things were confused/confusing.
>=20
>>=20
>>       layout->kernel_size =3D ALIGN_UP (layout->kernel_size, 16);
>>=20
>> @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char=
 *kernel_path,
>=20
> However, the line just left out of context here
> # tramp =3D arm_get_trampoline_size (e, smd->sections, smd->section_entsiz=
e,
>=20
>>                       smd->num_sections, image_target);
>=20
> now looks a bit weird. We set "tramp" but never use it.
>=20
>>=20
>>       layout->tramp_off =3D layout->kernel_size;
>> -      layout->kernel_size +=3D ALIGN_UP (tramp, 16);
>=20
> Because we delete this adjustment.
> Why is that no longer needed?

Because it was 2am for me too :). It obviously is needed - otherwise we blin=
dly rely on the section padding to fit our trampoline.

Alex

>=20
> /
>    Leif
>=20
>>     }
>> #endif
>>=20
>> +  layout->kernel_size =3D ALIGN_UP (layout->kernel_size + image_target->=
vaddr_offset,
>> +                  image_target->section_align)
>> +    - image_target->vaddr_offset;
>> +  layout->exec_size =3D layout->kernel_size;
>> +
>> +  /* .data */
>> +  for (i =3D 0, s =3D smd->sections;
>> +       i < smd->num_sections;
>> +       i++, s =3D (Elf_Shdr *) ((char *) s + smd->section_entsize))
>> +    if (SUFFIX (is_data_section) (s, image_target))
>> +      layout->kernel_size =3D SUFFIX (put_section) (s, i, layout->kernel=
_size, smd,
>> +                          image_target);
>> +
>>   layout->bss_start =3D layout->kernel_size;
>>   layout->end =3D layout->kernel_size;
>>=20
>> --=20
>> 2.16.4
>>=20


