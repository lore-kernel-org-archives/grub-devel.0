Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2hZ0-0000hO-Ck
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2014 10:00:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40701)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X2hYr-0000Ub-Jx
	for grub-devel@gnu.org; Thu, 03 Jul 2014 10:00:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X2hYl-0005W1-9C
	for grub-devel@gnu.org; Thu, 03 Jul 2014 10:00:29 -0400
Received: from r12.unimplemented.org ([141.0.20.126]:54556)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X2hYk-0005V6-QT
	for grub-devel@gnu.org; Thu, 03 Jul 2014 10:00:23 -0400
Content-Type: multipart/signed;
	boundary="Apple-Mail=_95DAF0C7-F8DB-4E17-AEC5-9E3DA60A4BEE";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.2\))
Subject: Re: [PATCH] Fix ACPI halt for certain DSDTs
From: Valentin Dornauer <valentin@unimplemented.org>
In-Reply-To: <20140702215620.1d67dd4c@opensuse.site>
Date: Thu, 3 Jul 2014 16:00:18 +0200
Message-Id: <2BBD5AEB-2337-4C89-8ADF-B92BDBD11CBF@unimplemented.org>
References: <3DE0DB36-391C-4CC0-8285-7CFDC56287EC@unimplemented.org>
	<20140702215620.1d67dd4c@opensuse.site>
To: Andrey Borzenkov <arvidjaar@gmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 141.0.20.126
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 03 Jul 2014 14:00:35 -0000


--Apple-Mail=_95DAF0C7-F8DB-4E17-AEC5-9E3DA60A4BEE
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_BD7E3E6E-8A71-4F49-9815-4D1898A9FC68"


--Apple-Mail=_BD7E3E6E-8A71-4F49-9815-4D1898A9FC68
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

Thanks for the review, Andrey.

On 2 Jul 2014, at 19:56, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
>> +	in skip_ext_op(), correctly parse OpRegionOp (TermArgs aren't =
always
>> +	simply strings!); add function to skip TermArgs.
>=20
> It does not really parse every possible value of Type2Opcode, so =
commit
> message should probably reflect it.
Done, I hope it=92s clearer now.

>=20
>> +    case GRUB_ACPI_OPCODE_ADD:
>> +    case GRUB_ACPI_OPCODE_CONCAT:
>> +    case GRUB_ACPI_OPCODE_SUBTRACT:
>> +    case GRUB_ACPI_OPCODE_MULTIPLY:
>> ...
>=20
> Sort by name?
Done.

>=20
>> +      if (add =3D=3D 0)
>> +        return 0;
>=20
> You use if (!add) in another places. Let's be consistent :)
Right, done.

>=20
>>     GRUB_ACPI_OPCODE_NAME =3D 8, GRUB_ACPI_OPCODE_BYTE_CONST =3D =
0x0a,
>> +    GRUB_ACPI_OPCODE_ALIAS =3D 0x06,
>=20
> Looks like list is ordered by opcode value, so it should go between
> GRUB_ACPI_OPCODE_NAME and GRUB_ACPI_OPCODE_BYTE_CONST. Same also next =
hunk.
Done.

>=20
>> +    GRUB_ACPI_OPCODE_CONCATRES =3D 0x80,
>=20
> In my copy of ACPI spec ConcatRes has opcode 0x84.
Good catch, don=92t know how that slipped through. While verifying the =
other opcodes
I stumbled upon some additional opcodes with the same operands: ModOp, =
IndexOp,
ToStringOp. I also included them in the new patch set.

- Valentin


--Apple-Mail=_BD7E3E6E-8A71-4F49-9815-4D1898A9FC68
Content-Disposition: attachment;
	filename=0001-Fix-ACPI-halt-for-certain-DSDTs.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="0001-Fix-ACPI-halt-for-certain-DSDTs.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=203d2a0a5a1f3d9b12e44b5a6f0c34d5e8a63f5e35=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Valentin=20Dornauer=20=
<valentin@unimplemented.org>=0ADate:=20Tue,=201=20Jul=202014=2001:49:52=20=
+0200=0ASubject:=20[PATCH]=20Fix=20ACPI=20halt=20for=20certain=20DSDTs=0A=
=0AThe=20AML=20parser=20implements=20only=20a=20small=20subset=20of=20=
possible=20AML=0Aopcodes.=20On=20the=20Fujitsu=20Lifebook=20E744=20this=20=
and=20another=20bug=20in=0Athe=20parser=20(incorrect=20handling=20of=20=
TermArg=20data=20types)=20would=20lead=0Ato=20the=20laptop=20not=20=
turning=20off=20(_S5=20not=20found).=0A=0A*=20=
grub-core/commands/acpihalt.c:=20Support=20OpAlias=20in=20the=20AML=20=
parser;=0Ain=20skip_ext_op(),=20handle=20some=20Type2Opcodes=20more=20=
correctly=20(TermArgs=0Aaren't=20always=20simply=20strings!);=20Add=20=
function=20to=20skip=20TermArgs=0A*=20include/grub/acpi.h:=20Add=20new=20=
opcodes=0A---=0A=20ChangeLog=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20|=20=20=2012=20+++++++++=0A=20=
grub-core/commands/acpihalt.c=20|=20=20=2059=20=
+++++++++++++++++++++++++++++++++++++++--=0A=20include/grub/acpi.h=20=20=20=
=20=20=20=20=20=20=20=20|=20=20=2019=20++++++++++++-=0A=203=20files=20=
changed,=2087=20insertions(+),=203=20deletions(-)=0A=0Adiff=20--git=20=
a/ChangeLog=20b/ChangeLog=0Aindex=205109c5a..17f4a7e=20100644=0A---=20=
a/ChangeLog=0A+++=20b/ChangeLog=0A@@=20-1,3=20+1,15=20@@=0A+2014-06-30=20=
=20Valentin=20Dornauer=20=20<valentin@unimplemented.org>=0A+=0A+=09The=20=
AML=20parser=20implements=20only=20a=20small=20subset=20of=20possible=20=
AML=0A+=09opcodes.=20On=20the=20Fujitsu=20Lifebook=20E744=20this=20and=20=
another=20bug=20in=0A+=09the=20parser=20(incorrect=20handling=20of=20=
TermArg=20data=20types)=20would=20lead=0A+=09to=20the=20laptop=20not=20=
turning=20off=20(_S5=20not=20found).=0A+=0A+=09*=20=
grub-core/commands/acpihalt.c:=20Support=20OpAlias=20in=20the=20AML=20=
parser;=0A+=09in=20skip_ext_op(),=20handle=20some=20Type2Opcodes=20more=20=
correctly=20(TermArgs=0A+=09aren't=20always=20simply=20strings!);=20Add=20=
function=20to=20skip=20TermArgs=0A+=09*=20include/grub/acpi.h:=20Add=20=
new=20opcodes=0A+=0A=202014-06-26=20=20Colin=20Watson=20=20=
<cjwatson@ubuntu.com>=0A=20=0A=20=09*=20docs/grub-dev.texi=20(Finding=20=
your=20way=20around):=20The=20build=20system=20no=0Adiff=20--git=20=
a/grub-core/commands/acpihalt.c=20b/grub-core/commands/acpihalt.c=0A=
index=2083bdfe1..da68b5b=20100644=0A---=20=
a/grub-core/commands/acpihalt.c=0A+++=20b/grub-core/commands/acpihalt.c=0A=
@@=20-136,6=20+136,49=20@@=20skip_data_ref_object=20(const=20=
grub_uint8_t=20*ptr,=20const=20grub_uint8_t=20*end)=0A=20}=0A=20=0A=20=
static=20inline=20grub_uint32_t=0A+skip_term=20(const=20grub_uint8_t=20=
*ptr,=20const=20grub_uint8_t=20*end)=0A+{=0A+=20=20grub_uint32_t=20add;=0A=
+=20=20const=20grub_uint8_t=20*ptr0=20=3D=20ptr;=0A+=0A+=20=20=
switch(*ptr)=0A+=20=20{=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_ADD:=0A+=20=
=20=20=20case=20GRUB_ACPI_OPCODE_AND:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_CONCAT:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_CONCATRES:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_DIVIDE:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_INDEX:=0A=
+=20=20=20=20case=20GRUB_ACPI_OPCODE_LSHIFT:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_MOD:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_MULTIPLY:=0A=
+=20=20=20=20case=20GRUB_ACPI_OPCODE_NAND:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_NOR:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_OR:=0A+=20=20=
=20=20case=20GRUB_ACPI_OPCODE_RSHIFT:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_SUBTRACT:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_TOSTRING:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_XOR:=0A=
+=20=20=20=20=20=20/*=0A+=20=20=20=20=20=20=20*=20Parameters=20for=20=
these=20opcodes:=20TermArg,=20TermArg=20Target,=20see=20ACPI=0A+=20=20=20=
=20=20=20=20*=20spec=20r5.0,=20page=20828f.=0A+=20=20=20=20=20=20=20*/=0A=
+=20=20=20=20=20=20ptr++;=0A+=20=20=20=20=20=20ptr=20+=3D=20add=20=3D=20=
skip_term=20(ptr,=20end);=0A+=20=20=20=20=20=20if=20(!add)=0A+=20=20=20=20=
=20=20=20=20return=200;=0A+=20=20=20=20=20=20ptr=20+=3D=20add=20=3D=20=
skip_term=20(ptr,=20end);=0A+=20=20=20=20=20=20if=20(!add)=0A+=20=20=20=20=
=20=20=20=20return=200;=0A+=20=20=20=20=20=20ptr=20+=3D=20=
skip_name_string=20(ptr,=20end);=0A+=20=20=20=20=20=20break;=0A+=20=20=20=
=20default:=0A+=20=20=20=20=20=20return=20skip_data_ref_object=20(ptr,=20=
end);=0A+=20=20}=0A+=20=20return=20ptr=20-=20ptr0;=0A+}=0A+=0A+static=20=
inline=20grub_uint32_t=0A=20skip_ext_op=20(const=20grub_uint8_t=20*ptr,=20=
const=20grub_uint8_t=20*end)=0A=20{=0A=20=20=20const=20grub_uint8_t=20=
*ptr0=20=3D=20ptr;=0A@@=20-156,10=20+199,10=20@@=20skip_ext_op=20(const=20=
grub_uint8_t=20*ptr,=20const=20grub_uint8_t=20*end)=0A=20=20=20=20=20=20=20=
ptr++;=0A=20=20=20=20=20=20=20ptr=20+=3D=20skip_name_string=20(ptr,=20=
end);=0A=20=20=20=20=20=20=20ptr++;=0A-=20=20=20=20=20=20ptr=20+=3D=20=
add=20=3D=20skip_data_ref_object=20(ptr,=20end);=0A+=20=20=20=20=20=20=
ptr=20+=3D=20add=20=3D=20skip_term=20(ptr,=20end);=0A=20=20=20=20=20=20=20=
if=20(!add)=0A=20=09return=200;=0A-=20=20=20=20=20=20ptr=20+=3D=20add=20=
=3D=20skip_data_ref_object=20(ptr,=20end);=0A+=20=20=20=20=20=20ptr=20+=3D=
=20add=20=3D=20skip_term=20(ptr,=20end);=0A=20=20=20=20=20=20=20if=20=
(!add)=0A=20=09return=200;=0A=20=20=20=20=20=20=20break;=0A@@=20-180,6=20=
+223,7=20@@=20skip_ext_op=20(const=20grub_uint8_t=20*ptr,=20const=20=
grub_uint8_t=20*end)=0A=20=20=20return=20ptr=20-=20ptr0;=0A=20}=0A=20=0A=
+=0A=20static=20int=0A=20get_sleep_type=20(grub_uint8_t=20*table,=20=
grub_uint8_t=20*ptr,=20grub_uint8_t=20*end,=0A=20=09=09grub_uint8_t=20=
*scope,=20int=20scope_len)=0A@@=20-250,6=20+294,17=20@@=20get_sleep_type=20=
(grub_uint8_t=20*table,=20grub_uint8_t=20*ptr,=20grub_uint8_t=20*end,=0A=20=
=09=20=20if=20(!add)=0A=20=09=20=20=20=20return=20-1;=0A=20=09=20=20=
break;=0A+=09case=20GRUB_ACPI_OPCODE_ALIAS:=0A+=09=20=20ptr++;=0A+=09=20=20=
/*=20We=20need=20to=20skip=20two=20name=20strings=20*/=0A+=09=20=20ptr=20=
+=3D=20add=20=3D=20skip_name_string=20(ptr,=20end);=0A+=09=20=20if=20=
(!add)=0A+=09=20=20=20=20return=20-1;=0A+=09=20=20ptr=20+=3D=20add=20=3D=20=
skip_name_string=20(ptr,=20end);=0A+=09=20=20if=20(!add)=0A+=09=20=20=20=20=
return=20-1;=0A+=09=20=20break;=0A+=0A=20=09case=20=
GRUB_ACPI_OPCODE_SCOPE:=0A=20=09=20=20{=0A=20=09=20=20=20=20int=20=
scope_sleep_type;=0Adiff=20--git=20a/include/grub/acpi.h=20=
b/include/grub/acpi.h=0Aindex=202ac2bd6..f6e6a11=20100644=0A---=20=
a/include/grub/acpi.h=0A+++=20b/include/grub/acpi.h=0A@@=20-191,7=20=
+191,8=20@@=20void=20grub_acpi_halt=20(void);=0A=20enum=0A=20=20=20{=0A=20=
=20=20=20=20GRUB_ACPI_OPCODE_ZERO=20=3D=200,=20GRUB_ACPI_OPCODE_ONE=20=3D=20=
1,=0A-=20=20=20=20GRUB_ACPI_OPCODE_NAME=20=3D=208,=20=
GRUB_ACPI_OPCODE_BYTE_CONST=20=3D=200x0a,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_NAME=20=3D=208,=20GRUB_ACPI_OPCODE_ALIAS=20=3D=200x06,=0A=
+=20=20=20=20GRUB_ACPI_OPCODE_BYTE_CONST=20=3D=200x0a,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_WORD_CONST=20=3D=200x0b,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_DWORD_CONST=20=3D=200x0c,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_STRING_CONST=20=3D=200x0d,=0A@@=20-199,6=20+200,22=20@@=20=
enum=0A=20=20=20=20=20GRUB_ACPI_OPCODE_BUFFER=20=3D=200x11,=0A=20=20=20=20=
=20GRUB_ACPI_OPCODE_PACKAGE=20=3D=200x12,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_METHOD=20=3D=200x14,=20GRUB_ACPI_OPCODE_EXTOP=20=3D=20=
0x5b,=0A+=20=20=20=20GRUB_ACPI_OPCODE_ADD=20=3D=200x72,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_CONCAT=20=3D=200x73,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_SUBTRACT=20=3D=200x74,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_MULTIPLY=20=3D=200x77,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_DIVIDE=20=3D=200x78,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_LSHIFT=20=3D=200x79,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_RSHIFT=20=3D=200x7a,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_AND=20=3D=200x7b,=0A+=20=20=20=20GRUB_ACPI_OPCODE_NAND=20=
=3D=200x7c,=0A+=20=20=20=20GRUB_ACPI_OPCODE_OR=20=3D=200x7d,=0A+=20=20=20=
=20GRUB_ACPI_OPCODE_NOR=20=3D=200x7e,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_XOR=20=3D=200x7f,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_CONCATRES=20=3D=200x84,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_MOD=20=3D=200x85,=0A+=20=20=20=20GRUB_ACPI_OPCODE_INDEX=20=
=3D=200x88,=0A+=20=20=20=20GRUB_ACPI_OPCODE_TOSTRING=20=3D=200x9c,=0A=20=20=
=20=20=20GRUB_ACPI_OPCODE_CREATE_WORD_FIELD=20=3D=200x8b,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_CREATE_BYTE_FIELD=20=3D=200x8c,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_IF=20=3D=200xa0,=20GRUB_ACPI_OPCODE_ONES=20=3D=200xff=0A=
--=20=0A1.7.10.4=0A=0A=

--Apple-Mail=_BD7E3E6E-8A71-4F49-9815-4D1898A9FC68
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii



--Apple-Mail=_BD7E3E6E-8A71-4F49-9815-4D1898A9FC68--

--Apple-Mail=_95DAF0C7-F8DB-4E17-AEC5-9E3DA60A4BEE
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Comment: GPGTools - http://gpgtools.org

iQIcBAEBAgAGBQJTtWHyAAoJEDJ+6DD0dhzYUy0QAKbCQpREYUajwSD/HB3lfLy9
swNSJofYz26dPwe7/LVtbgVadc64VtjuPw2idjkMoacc5pYRi3nbxgbg9Nu/kUlw
IPjU2sDlkV/9sLc4cjC+p2CQJvid608HR5xw1DVj41iyDzluHYvFetDd9MR44esN
/xY9030elXT8inG2zT5zY1Y+CeQkb7/vce89jcU1ToEELjRJQS32Yz1mefKdmWmF
1aNN9fdvhfb2rfVraQ+V4yk/JyfIJ3+Ft3ZTl87DRxpLXGejywpy6Px4sF48OHvA
pS7Xncms4bQln4e5aKjg+Y80pOFJK2bvUM0MJ+/ZlOa6Zl/ojoDOhdRyNpNoGHrT
OXgdlSoZPRxk2WfQEKJJ+x9EcOo4qtABEI/sQC8YV8Ya7WwhZtV6qBeRcUb8FGSw
IenibxiXvxfS+Y1OHAHONOgkj/nIFMQnWzGFw4WB94y0P1OZ5w0QNYdCBIpuXMHg
Y9EwBY2EdfilvrZGegk9/1f7eKEo1PPkaLr0An1RqZqRsHUYAh9ecco3bqLlI4dE
cW17IPg9MXeSX6Tm/Xld6RJL6N9YLSGkz5UfQl4yI4GjL5i0ypMEqCVYD23f/x53
yIkCXHCHSTDxA42dOq0vS/t8zFOSD4l4C6whEAPwknagEV9azNKKT4p8j24FdA3z
CAqRXcNYEw5l4uac+KWf
=sn+Q
-----END PGP SIGNATURE-----

--Apple-Mail=_95DAF0C7-F8DB-4E17-AEC5-9E3DA60A4BEE--

