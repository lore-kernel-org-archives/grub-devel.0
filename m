Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gR2dq-00059i-Pv
	for mharc-grub-devel@gnu.org; Sun, 25 Nov 2018 17:12:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35022)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gR2dn-000598-IM
	for grub-devel@gnu.org; Sun, 25 Nov 2018 17:12:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gR2dk-0004m2-4x
	for grub-devel@gnu.org; Sun, 25 Nov 2018 17:12:35 -0500
Received: from mx2.suse.de ([195.135.220.15]:38432 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gR2dj-0004lc-R2
	for grub-devel@gnu.org; Sun, 25 Nov 2018 17:12:32 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 79979AEA6;
	Sun, 25 Nov 2018 22:12:29 +0000 (UTC)
Subject: Re: [PATCH v3 07/10] RISC-V: Add awareness for RISC-V reloations
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	"greentime @ andestech . com" <greentime@andestech.com>, schwab@suse.de,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>, Alistair Francis
	<Alistair.Francis@wdc.com>, Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, Bin Meng <bmeng.cn@gmail.com>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-8-agraf@suse.de>
	<20181121155157.xe2kahpmvia45rbu@tomti.i.net-space.pl>
From: Alexander Graf <agraf@suse.de>
Openpgp: preference=signencrypt
Autocrypt: addr=agraf@suse.de; prefer-encrypt=mutual; keydata=
	xsFNBFJpUhABEADFUzxmkJeomCBLqm9Jtd6Iqp4B44JbEYoH3d+LegNJGV/CSnBTlH+es3yD
	v+y2Ke+AJsYqpAdry4dP8QpCe91+U/0IsI5V2WIyaKP39Zc/BYYGkhGXOgnE/4bIUL0Lomzx
	lxRaJ3uXZtU0QWgsFAtu6/Pq4cCJqdzB488MzwmvojMkNPwocwvAqhQkBxJQIbqV3wK9+oH8
	O8NdWJmt/InNgEwWfgugIHATFSETmTlkIjUT0c1nhLLskVcYQiYFlk+SG/+P7aIQuR7jIaUv
	yA9VUfYAyh9WGwGwDL5zpZc2pz47bL3JhqdhDiEuglkDsGxCyk8YH6AntPlcWqKJ3rGlVfyT
	8pvplU2aBhwKfWVk549MEe5ePLIuSNNuBqVDqIH3BiuRfYw0Sn6YL/klZCMvQIKDj3P5nviS
	ggtSLbv1bucxBiY9mKv0x/hHb7hwo9X4rO3kJaYox24oarZpOBshrqwjaA1z5cJeHsdzIhGx
	L8nxsbRFSk3Ci+sR0WtPf1/yJYtTmgQ1O5xllvBtVyNiifQ2bwgfONeY/4wqF5r9+hNOG/lR
	dbv1Z+/AmcAo/jt9Rt788H9iB6M5SE1pEp6UecY5OvG7XpUgGsjfJn6z22bINgD2HsLHAcuI
	4ss79ZaPzP/0kASGk10roH9Y2MWSoLX4VdskN5keJYUtKe6xDwARAQABzR5BbGV4YW5kZXIg
	R3JhZiA8YWdyYWZAc3VzZS5kZT7CwXgEEwECACIFAlJpUj0CGy8GCwkIBwMCBhUIAgkKCwQW
	AgMBAh4BAheAAAoJEBYxMNpbJFMKHTIQAKDFXsBrDuiXqVVN0XPls0wDS/0hC4TEFIuuFWjo
	p5YL9mQzw8pRaxs9SD4YqelrVeTiOht66YjtSEuTVA/g/68ogPyFIIKrSXbIaoWKI8XT+I4W
	Fz5eKloxzpKns+5rM6QUSsK3LIVzWYShNO7/lp0GyAgiRTgj1OwC1mX8q9B4xB0aUYDlYmLf
	qDuoHicPNChgz60JCeZsG158zH0OUKIq0lOxg1v503izQKUzA+zFCFqA3AgRAgHnTyJHa3GZ
	6o/uWjTTX0zqdkx8wCIC1g99nB+BzCr3McfchkS2ppVzh6hx4T0ng4JIOsOzIyQEAAwwH3Ph
	GHyvvF7LRC79Y/XBCXS1/CAgHRlTjeuih34Sf0kO0RmNpoqux2RYkn0R6b71gKDFxdY3512R
	lhfy8JcWWLFRJFP3AMhiSFxAxObLfRJM39D512cPUMqKluDh15YmqB076I//yw30SbpgLxV+
	aS9iJkIEYaAbnPYvTLBKT/CL1Crj2nOCe60zQ9k0oz3dCFAwoklqSRbSxS8AAQBthaZY4tfj
	z2/pEjiVe/tvGnnaW5MN+meb/KOYXRFNCxRVvZ6Fy7ZuqmX+NC6ILN6DadFUYSMxZ/nznJcZ
	Js9Yd/KArW/qYtzkgxhYFF2xCIMyZkAepoR7nxeY9IT6oGiiuRk7PozFjcwRC0Rdy+AgzsFN
	BFJpUhABEADOTHgipY9H4CDOhcA9JnArlNcnDsXBaOOvv5ts0sdcRxBb8PNH35o7oEozNYTW
	GR8O1dzKDtn4zjIxY0tcRzrBB0dlQRRV7NYOLEGXTa6Bf55YR8Bv8ahh8mlNN2EiBn6WRREw
	krTuJet/o4vOwt22Hqts1KjMY9pOnV0kggl0NrNP/Tvhc6CNauo5ezz1PCrmO5Wgk1WB/E3G
	AnI4wtHyNHyRI/6deAM5u79GVO5teYTtf2ykpCR74C9oF5tqmLYsLdKz55IYwH/LRXkQQIqq
	nMOFvuhlYx3NZzu8vUZ16nxspDJYEgbVzny0J5/Ux9UkAi/K15CsNBAQbGnPgwo1WZzTTXQn
	7FM+RyP3flqYBlNZ6NbroP/DRS9wKVC5ewe79wXEoQep7o95565ORDwSWMykQV99TvBTP45q
	vG11V2e02F36cORrIL3UZOM+HXYc4QAA/FHjnC/nng2lezYu/mZ1Aj/ePJmEOaygNYOij1WH
	A5xBelr9zR16BPExz/li6ghqTUbOtBJw7/5KwYNc7p1vQLHGW7FQaO0u8V4CUIjpJdc7ge1P
	yI5cTfCL5VfuQ12N8iUJbsmD6Z/ZLcYChPvlq001VI5hUCLzwxS8/qpHngLtWnMRNlJoHOO5
	L8uOtMejd5aKY5hvYtEFrsQ4MHyQdqkva9aTDfxxqV5p1QARAQABwsN+BBgBAgAJBQJSaVIQ
	AhsuAikJEBYxMNpbJFMKwV0gBBkBAgAGBQJSaVIQAAoJECszeR4D/txgbOYP/0MxhLrpZOEl
	lMmAUu43DPVk3pWC6BxUaigtC3X8Bnmg2JsZ2MlWIks+l/TkTh2PrrkspGLzm1aw3kG2+sb5
	w+dbtY8KLdaMbJKwd438VRQN729gi0zCOlAjdycmVEVYdgiMdUL4Qb9RR1uaPFha3/iW9WlR
	rVQWCi+gfsx49Mw8PPixraGt6yPBWhb66GUwqPfOshLJIYenPG3CkRlwCa/a2ECCjU2PeOGx
	W2BjWPgDx5aiJHhvNRo+7Le17uuGAobFcdkskK5VDqCvxbnKKjKGdgW9EOPRw6DJiOBt7Vrg
	H4H3RfKNG4y7WYbBuq3dW7qHdflku44SoG6ZTsRVfBZRFDioQf8QCilUhxwUbJjrQd/TgZiv
	kB+14u+YQy3sFnzQVU9FQWB1NzOOcd66nQrBcoEgG6s2GbbqC9XMDtPEhfG7ydezeh0BLYKl
	nLe/T25O1W///PVNvBRpQEU98eTT2Bv7/+zIGfcFkU6qXjc5Tx2hjEVvA8iJyosaI9/PGjCe
	lxLZBTuseMepFfKsyeLboCetFzx4fRikvVTtMyspc4JgVHlnwqXDE8PUZ4TPhJezsMDKiugu
	EcCdO0h7dfIeDVSDAx9rHvIpBI20i0RCrsBP+cbULQIPIzaJ95m5plJTIZPALa5NMeH3PuZl
	o+Dvzankq+Hj8ozqMPSbI5P7ZnwP/RanKlRztdcOt/GQdpACovKmMVChbZrp6z94yhYT25iG
	EusiAUwar9ViWnZVYxt8DaEojMkpSPXfFh2rFhTjrjWTlqmTTa5raYP3lBHzv4DlYoJtApo0
	GiSyqd7QlXYQm3abFfI+6fnszg8dYz69GYVkwBpHLz0nA/u7XdMGYgeRiwHfWLVCxjxqoguw
	0YSOnGFXfemuvAaVKfB0qY18F5j7SoUy72e5HnLpNg/zj3CBZFM40df8K+zqwtWfQicOM5IJ
	g1m5nhiB1rMWywSZ2pYkPHVjPJ68MkvCChsK5vSl4sIEoYkZnkQw5J+K8bwqaZZL0REK9xhH
	z+1FvVl7zEjCZXvyUm25ZS8iqAnlpk9UBFjXYKX8Ut9Y2iIDz3Pg3/FCLXbJSCQ6mIEe80Ns
	U2+L0x4LbU/JSxdN7+JC+1K36P66yBsWXk5347UdzPkvq6nlUqHPLpqpl4p+KzxI1TKK8co3
	0gebQn/WLY3gqt6vCht2mdJztWPCL+r5kYodiYnpDXY/7SFr0+46QLRF1xG0J5UYGnz4koot
	3173uxYy75CNZqYpqpLivEG6NXmGUNFypsbGuEhsAV2GWGyf0uT91XFE0SlRUxOMEHbLwwhP
	iMLccbHM2Kdf238nBUehU8iIsw/q6BWWw60MXH4Rw/1yya6JYvIyaG8ytoKhv8zZ
Message-ID: <c1263246-7df6-b872-281d-f5a49457e36b@suse.de>
Date: Sun, 25 Nov 2018 23:12:26 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.3.1
MIME-Version: 1.0
In-Reply-To: <20181121155157.xe2kahpmvia45rbu@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Sun, 25 Nov 2018 22:12:37 -0000



On 21.11.18 16:51, Daniel Kiper wrote:
> On Wed, Nov 14, 2018 at 06:27:36PM +0100, Alexander Graf wrote:
>> This patch adds awareness of RISC-V relocations throughout the grub to=
ols
>> as well as dynamic linkage and elf->PE relocation conversion support.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>
>> ---
>>
>> v2 -> v3:
>>
>>   - Fix riscv32 target
>> ---
>>  grub-core/kern/dl.c         |   6 +-
>>  grub-core/kern/riscv/dl.c   | 335 +++++++++++++++++++++++++++++++++++=
+++++++++
>>  include/grub/dl.h           |   6 +-
>>  util/grub-mkimagexx.c       | 268 +++++++++++++++++++++++++++++++++++
>>  util/grub-module-verifier.c |  56 ++++++++
>>  5 files changed, 666 insertions(+), 5 deletions(-)
>>  create mode 100644 grub-core/kern/riscv/dl.c
>>
>> diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
>> index f8d58f029..48eb5e7b6 100644
>> --- a/grub-core/kern/dl.c
>> +++ b/grub-core/kern/dl.c
>> @@ -225,7 +225,7 @@ grub_dl_load_segments (grub_dl_t mod, const Elf_Eh=
dr *e)
>>    unsigned i;
>>    const Elf_Shdr *s;
>>    grub_size_t tsize =3D 0, talign =3D 1;
>> -#if !defined (__i386__) && !defined (__x86_64__)
>> +#if !defined (__i386__) && !defined (__x86_64__) && !defined(__riscv)
>=20
> Could not we use __riscv__?

Unfortunately __riscv__ is not defined in recent versions of gcc:


https://github.com/riscv/riscv-toolchain-conventions#cc-preprocessor-defi=
nitions

>=20
>>    grub_size_t tramp;
>>    grub_size_t got;
>>    grub_err_t err;
>> @@ -241,7 +241,7 @@ grub_dl_load_segments (grub_dl_t mod, const Elf_Eh=
dr *e)
>>  	talign =3D s->sh_addralign;
>>      }
>>
>> -#if !defined (__i386__) && !defined (__x86_64__)
>> +#if !defined (__i386__) && !defined (__x86_64__) && !defined(__riscv)
>>    err =3D grub_arch_dl_get_tramp_got_size (e, &tramp, &got);
>>    if (err)
>>      return err;
>> @@ -304,7 +304,7 @@ grub_dl_load_segments (grub_dl_t mod, const Elf_Eh=
dr *e)
>>  	  mod->segment =3D seg;
>>  	}
>>      }
>> -#if !defined (__i386__) && !defined (__x86_64__)
>> +#if !defined (__i386__) && !defined (__x86_64__) && !defined(__riscv)
>>    ptr =3D (char *) ALIGN_UP ((grub_addr_t) ptr, GRUB_ARCH_DL_TRAMP_AL=
IGN);
>>    mod->tramp =3D ptr;
>>    mod->trampptr =3D ptr;
>> diff --git a/grub-core/kern/riscv/dl.c b/grub-core/kern/riscv/dl.c
>> new file mode 100644
>> index 000000000..503b67df1
>> --- /dev/null
>> +++ b/grub-core/kern/riscv/dl.c
>> @@ -0,0 +1,335 @@
>> +/* dl.c - arch-dependent part of loadable module support */
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2013  Free Software Foundation, Inc.
>=20
> s/2013/2018/
>=20
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published=
 by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/dl.h>
>> +#include <grub/elf.h>
>> +#include <grub/misc.h>
>> +#include <grub/err.h>
>> +#include <grub/mm.h>
>> +#include <grub/i18n.h>
>> +
>> +#define LDR 0x58000050
>> +#define BR 0xd61f0200
>> +
>> +
>=20
> Please drop this empty line.
>=20
>> +/*
>> + * Check if EHDR is a valid ELF header.
>> + */
>> +grub_err_t
>> +grub_arch_dl_check_header (void *ehdr)
>> +{
>> +  Elf_Ehdr *e =3D ehdr;
>> +
>> +  /* Check the magic numbers.  */
>> +  if (e->e_ident[EI_DATA] !=3D ELFDATA2LSB || e->e_machine !=3D EM_RI=
SCV)
>> +    return grub_error (GRUB_ERR_BAD_OS,
>> +		       N_("invalid arch-dependent ELF magic"));
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +#pragma GCC diagnostic ignored "-Wcast-align"
>=20
> Why? Could you add a comment here?

Mostly because all other targets have that as well?

I assume it's to silence warnings that the alignment could be mismatched
now, because offsets to elf data pointers could potentially be odd. In
practice, it never is though.

If I remove it, I get the following compile errors:

kern/riscv/dl.c: In function =E2=80=98grub_arch_dl_relocate_symbols=E2=80=
=99:
kern/riscv/dl.c:59:14: error: cast increases required alignment of
target type [-Werror=3Dcast-align]
   for (rel =3D (Elf_Rel *) ((char *) ehdr + s->sh_offset),
              ^
kern/riscv/dl.c:60:9: error: cast increases required alignment of target
type [-Werror=3Dcast-align]
   max =3D (Elf_Rel *) ((char *) rel + s->sh_size);
         ^
kern/riscv/dl.c:62:14: error: cast increases required alignment of
target type [-Werror=3Dcast-align]
        rel =3D (Elf_Rel *) ((char *) rel + s->sh_entsize))
              ^
kern/riscv/dl.c:72:13: error: cast increases required alignment of
target type [-Werror=3Dcast-align]
       sym =3D (Elf_Sym *) ((char *) mod->symtab
             ^
kern/riscv/dl.c:256:18: error: cast increases required alignment of
target type [-Werror=3Dcast-align]
      for (rel2 =3D (Elf_Rela *) ((char *) rel - s->sh_entsize);
                  ^
kern/riscv/dl.c:258:14: error: cast increases required alignment of
target type [-Werror=3Dcast-align]
       rel2 =3D (Elf_Rela *) ((char *) rel2 - s->sh_entsize))
              ^
kern/riscv/dl.c:275:14: error: cast increases required alignment of
target type [-Werror=3Dcast-align]
       sym2 =3D (Elf_Sym *) ((char *) mod->symtab
              ^

>=20
>> +/* Relocate symbols. */
>> +grub_err_t
>> +grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
>> +			       Elf_Shdr *s, grub_dl_segment_t seg)
>> +{
>> +  Elf_Rel *rel, *max;
>> +
>> +  for (rel =3D (Elf_Rel *) ((char *) ehdr + s->sh_offset),
>> +	 max =3D (Elf_Rel *) ((char *) rel + s->sh_size);
>> +       rel < max;
>> +       rel =3D (Elf_Rel *) ((char *) rel + s->sh_entsize))
>> +    {
>> +      Elf_Sym *sym;
>> +      void *place;
>> +      grub_size_t sym_addr;
>> +
>> +      if (rel->r_offset >=3D seg->size)
>> +	return grub_error (GRUB_ERR_BAD_MODULE,
>> +			   "reloc offset is out of the segment");
>> +
>> +      sym =3D (Elf_Sym *) ((char *) mod->symtab
>> +			 + mod->symsize * ELF_R_SYM (rel->r_info));
>> +
>> +      sym_addr =3D sym->st_value;
>> +      if (s->sh_type =3D=3D SHT_RELA)
>> +	sym_addr +=3D ((Elf_Rela *) rel)->r_addend;
>> +
>> +      place =3D (void *) ((grub_addr_t) seg->addr + rel->r_offset);
>> +
>> +      switch (ELF_R_TYPE (rel->r_info))
>> +	{
>> +	case R_RISCV_32:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +
>> +	    grub_dprintf ("dl", "  reloc_abs32 %p =3D> 0x%016llx\n",
>> +			  place, (unsigned long long) sym_addr);
>> +
>> +	    *abs_place =3D (grub_uint32_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_64:
>> +	  {
>> +	    grub_size_t *abs_place =3D place;
>> +
>> +	    grub_dprintf ("dl", "  reloc_abs64 %p =3D> 0x%016llx\n",
>> +			  place, (unsigned long long) sym_addr);
>> +
>> +	    *abs_place =3D (grub_size_t) sym_addr;
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_ADD8:
>> +	  {
>> +	    grub_uint8_t *abs_place =3D place;
>> +
>> +	    *abs_place +=3D (grub_uint8_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_ADD16:
>> +	  {
>> +	    grub_uint16_t *abs_place =3D place;
>> +
>> +	    *abs_place +=3D (grub_uint16_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_ADD32:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +
>> +	    *abs_place +=3D (grub_uint32_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_ADD64:
>> +	  {
>> +	    grub_size_t *abs_place =3D place;
>> +
>> +	    *abs_place +=3D (grub_size_t) sym_addr;
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_SUB8:
>> +	  {
>> +	    grub_uint8_t *abs_place =3D place;
>> +
>> +	    *abs_place -=3D (grub_uint8_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_SUB16:
>> +	  {
>> +	    grub_uint16_t *abs_place =3D place;
>> +
>> +	    *abs_place -=3D (grub_uint16_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_SUB32:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +
>> +	    *abs_place -=3D (grub_uint32_t) sym_addr;
>> +	  }
>> +	  break;
>> +	case R_RISCV_SUB64:
>> +	  {
>> +	    grub_size_t *abs_place =3D place;
>> +
>> +	    *abs_place -=3D (grub_size_t) sym_addr;
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_BRANCH:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +	    grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>> +	    grub_uint32_t imm12 =3D (off & 0x1000) << (31 - 12);
>> +	    grub_uint32_t imm11 =3D (off & 0x800) >> (11 - 7);
>> +	    grub_uint32_t imm10_5 =3D (off & 0x7e0) << (30 - 10);
>> +	    grub_uint32_t imm4_1 =3D (off & 0x1e) << (11 - 4);
>> +	    *abs_place =3D (*abs_place & 0x1fff07f)
>> +			 | imm12 | imm11 | imm10_5 | imm4_1;
>=20
> Could not we use some constants instead of numbers here?
> If this does not make sense than please name the source of this numbers=
.

As Andreas already mentioned, these are just taken from the spec. I
agree that it looks quite unreadable, but putting the numbers into
constants would only make things worse I guess.

I'll add the spec reference into the head of this file.

>=20
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_JAL:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +	    grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>> +	    grub_uint32_t imm20 =3D (off & 0x100000) << (31 - 20);
>> +	    grub_uint32_t imm19_12 =3D (off & 0xff000);
>> +	    grub_uint32_t imm11 =3D (off & 0x800) << (20 - 11);
>> +	    grub_uint32_t imm10_1 =3D (off & 0x7fe) << (30 - 10);
>> +	    *abs_place =3D (*abs_place & 0xfff)
>> +			 | imm20 | imm19_12 | imm11 | imm10_1;
>=20
> Ditto.
>=20
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_CALL:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +	    grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>> +	    grub_uint32_t hi20, lo12;
>> +
>> +	    if (off !=3D (grub_int32_t) off)
>> +	      return grub_error (GRUB_ERR_BAD_MODULE, "relocation overflow")=
;
>> +
>> +	    hi20 =3D (off + 0x800) & 0xfffff000;
>> +	    lo12 =3D (off - hi20) & 0xfff;
>> +	    abs_place[0] =3D (abs_place[0] & 0xfff) | hi20;
>> +	    abs_place[1] =3D (abs_place[1] & 0xfffff) | (lo12 << 20);
>=20
> Ditto and below...
>=20
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_RVC_BRANCH:
>> +	  {
>> +	    grub_uint16_t *abs_place =3D place;
>> +	    grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>> +	    grub_uint16_t imm8 =3D (off & 0x100) << (12 - 8);
>> +	    grub_uint16_t imm7_6 =3D (off & 0xc0) >> (6 - 5);
>> +	    grub_uint16_t imm5 =3D (off & 0x20) >> (5 - 2);
>> +	    grub_uint16_t imm4_3 =3D (off & 0x18) << (12 - 5);
>> +	    grub_uint16_t imm2_1 =3D (off & 0x6) << (12 - 10);
>> +	    *abs_place =3D (*abs_place & 0xe383)
>> +			 | imm8 | imm7_6 | imm5 | imm4_3 | imm2_1;
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_RVC_JUMP:
>> +	  {
>> +	    grub_uint16_t *abs_place =3D place;
>> +	    grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>> +	    grub_uint16_t imm11 =3D (off & 0x800) << (12 - 11);
>> +	    grub_uint16_t imm10 =3D (off & 0x400) >> (10 - 8);
>> +	    grub_uint16_t imm9_8 =3D (off & 0x300) << (12 - 11);
>> +	    grub_uint16_t imm7 =3D (off & 0x80) >> (7 - 6);
>> +	    grub_uint16_t imm6 =3D (off & 0x40) << (12 - 11);
>> +	    grub_uint16_t imm5 =3D (off & 0x20) >> (5 - 2);
>> +	    grub_uint16_t imm4 =3D (off & 0x10) << (12 - 5);
>> +	    grub_uint16_t imm3_1 =3D (off & 0xe) << (12 - 10);
>> +	    *abs_place =3D ((*abs_place & 0xe003)
>> +			  | imm11 | imm10 | imm9_8 | imm7 | imm6
>> +			  | imm5 | imm4 | imm3_1);
>> +	  }
>> +	  break;
>> +
>> +	case R_RISCV_PCREL_HI20:
>> +	  {
>> +	    grub_uint32_t *abs_place =3D place;
>> +	    grub_ssize_t off =3D sym_addr - (grub_addr_t) place;
>> +	    grub_int32_t hi20;
>> +
>> +	    if (off !=3D (grub_int32_t)off)
>> +	      return grub_error (GRUB_ERR_BAD_MODULE, "relocation overflow")=
;
>> +
>> +	    hi20 =3D (off + 0x800) & 0xfffff000;
>> +	    *abs_place =3D (*abs_place & 0xfff) | hi20;
>> +	  }
>> +	break;
>> +
>> +	case R_RISCV_PCREL_LO12_I:
>> +	case R_RISCV_PCREL_LO12_S:
>> +	  {
>> +	    grub_uint32_t *t32 =3D place;
>> +	    Elf_Rela *rel2;
>> +	    /* Search backwards for matching HI20 reloc.  */
>=20
> Why "backwards"?

Because then the chance is higher that we hit a matching relocation
quickly :).


Alex

