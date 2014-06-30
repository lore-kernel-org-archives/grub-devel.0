Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X1lQI-0005s5-IR
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2014 19:55:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58363)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X1lQA-0005qJ-6J
	for grub-devel@gnu.org; Mon, 30 Jun 2014 19:55:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X1lQ1-000646-UW
	for grub-devel@gnu.org; Mon, 30 Jun 2014 19:55:37 -0400
Received: from r12.unimplemented.org ([141.0.20.126]:43564)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X1lQ1-00062a-Ar
	for grub-devel@gnu.org; Mon, 30 Jun 2014 19:55:29 -0400
From: Valentin Dornauer <valentin@unimplemented.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_3CCDD2B2-26BC-4B93-A2BD-9C6B479BB9A1";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Subject: [PATCH] Fix ACPI halt for certain DSDTs
Message-Id: <3DE0DB36-391C-4CC0-8285-7CFDC56287EC@unimplemented.org>
Date: Tue, 1 Jul 2014 01:55:22 +0200
To: grub-devel@gnu.org
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.2\))
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 141.0.20.126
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
X-List-Received-Date: Mon, 30 Jun 2014 23:55:44 -0000


--Apple-Mail=_3CCDD2B2-26BC-4B93-A2BD-9C6B479BB9A1
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_75C7186D-97DE-4B12-A4E3-BA34E97747C9"


--Apple-Mail=_75C7186D-97DE-4B12-A4E3-BA34E97747C9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

Hello!

GRUB2 currently seems to be unable to shut down my Fujitsu Lifebook
E744 laptop using ACPI. After some debugging, I nailed the problem
down to two problems within GRUB=92s =91acpihalt=92 command. Please see
the attached patch for my solution.


Without this patch I get the following:
  grub> halt
  Unknown opcode 0x6
  Unknown opcode 0x12
  ACPI shutdown failed
  [.. Laptop hangs indefinitely ..]

With debugging enabled:
  grub> set debug=3Dacpi
  grub> halt
  commands/i386/pc/acpi.c:56: Looking for RSDP. Scanning EBDA
  commands/i386/pc/acpi.c:70: Looking for RSDP. Scanning BIOS
  [. . .]
  commands/acpihalt.c:195: Opcode 0x8
  commands/acpihalt.c:196: Tell 1c0d
  commands/acpihalt.c:105: data type =3D 0x11
  commands/acpihalt.c:195: Opcode 0x6
  commands/acpihalt.c:196: Tell 1c1c
  Unknown opcode 0x6
  commands/acpihalt.c:380: SSDT =3D 0xdcffd000
  commands/acpihalt.c:195: Opcode 0x10
  commands/acpihalt.c:196: Tell 24
  [. . .]
  commands/acpihalt.c:195: Opcode 0x8
  commands/acpihalt.c:196: Tell 98
  commands/acpihalt.c:105: data type =3D 0x12
  commands/acpihalt.c:195: Opcode 0x12
  commands/acpihalt.c:196: Tell 2b1
  Unknown opcode 0x12
  commands/acpihalt.c:380: SSDT =3D 0xdcfe6000
  commands/acpihalt.c:195: Opcode 0x10
  commands/acpihalt.c:196: Tell 24
  [. . .]
  commands/acpihalt.c:195: Opcode 0x14
  commands/acpihalt.c:196: Tell aa2
  commands/acpihalt.c:386: SLP_TYP =3D -2, port =3D 0x1804
  ACPI shutdown failed

With the attached patch, GRUB successfully finds SLP_TYP (7, for
the laptop model mentioned above) and turns off the laptop.


The patch actually fixes two problems: first, the laptop's SSDT
contains an AliasOp (which consists of two NameStrings), which was
unknown to GRUB. Simply skip them when they're encountered.

The second problem was more subtle: the function that parses extended
opcodes, skip_ext_op(), does not treat the OpRegionOp correctly.
According to the ACPI spec, the 3rd and 4th parameters are actually
TermArgs, which are more complex than what skip_data_ref_object()
is designed to handle. Here's the snipped from the decompiled AML
that triggered the problem:

  OperationRegion (MBAR, SystemMemory, Add (ShiftLeft (\_SB.PCI0.MHBR, =
0x0F), 0x5000), 0x1000)
  Field (MBAR, ByteAcc, NoLock, Preserve)
  {
              Offset (0x938),
      PWRU,   4,
              Offset (0x9A0),
      PPL1,   15,
      PL1E,   1,
      CLP1,   1
  }


The whole ACPI thing still confuses me and I'm beginning to understand
why everyone seems to hate ACPI, so if I got anything wrong, please
feel free to correct me.

- Valentin=

--Apple-Mail=_75C7186D-97DE-4B12-A4E3-BA34E97747C9
Content-Disposition: attachment;
	filename=0001-Fix-ACPI-halt-for-certain-DSDTs.patch
Content-Type: application/octet-stream;
	name="0001-Fix-ACPI-halt-for-certain-DSDTs.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=2001fedb06ff6ab3ce4c8655e988a0577b93bc6253=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Valentin=20Dornauer=20=
<valentin@unimplemented.org>=0ADate:=20Tue,=201=20Jul=202014=2001:49:52=20=
+0200=0ASubject:=20[PATCH]=20Fix=20ACPI=20halt=20for=20certain=20DSDTs=0A=
=0AThe=20AML=20parser=20implements=20only=20a=20small=20subset=20of=20=
possible=20AML=0Aopcodes.=20On=20the=20Fujitsu=20Lifebook=20E744=20this=20=
and=20another=20bug=20in=0Athe=20parser=20(incorrect=20handling=20of=20=
TermArg=20data=20types)=20would=20lead=0Ato=20the=20laptop=20not=20=
turning=20off=20(_S5=20not=20found).=0A=0A*=20=
grub-core/commands/acpihalt.c:=20Support=20OpAlias=20in=20the=20AML=20=
parser;=0Ain=20skip_ext_op(),=20correctly=20parse=20OpRegionOp=20=
(TermArgs=20aren't=20always=0Asimply=20strings!);=20add=20function=20to=20=
skip=20TermArgs.=0A*=20include/grub/acpi.h:=20Add=20new=20opcodes=0A---=0A=
=20ChangeLog=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
|=20=20=2012=20+++++++++=0A=20grub-core/commands/acpihalt.c=20|=20=20=20=
55=20+++++++++++++++++++++++++++++++++++++++--=0A=20include/grub/acpi.h=20=
=20=20=20=20=20=20=20=20=20=20|=20=20=2014=20+++++++++++=0A=203=20files=20=
changed,=2079=20insertions(+),=202=20deletions(-)=0A=0Adiff=20--git=20=
a/ChangeLog=20b/ChangeLog=0Aindex=205109c5a..5433b12=20100644=0A---=20=
a/ChangeLog=0A+++=20b/ChangeLog=0A@@=20-1,3=20+1,15=20@@=0A+2014-06-30=20=
=20Valentin=20Dornauer=20=20<valentin@unimplemented.org>=0A+=0A+=09The=20=
AML=20parser=20implements=20only=20a=20small=20subset=20of=20possible=20=
AML=0A+=09opcodes.=20On=20the=20Fujitsu=20Lifebook=20E744=20this=20and=20=
another=20bug=20in=0A+=09the=20parser=20(incorrect=20handling=20of=20=
TermArg=20data=20types)=20would=20lead=0A+=09to=20the=20laptop=20not=20=
turning=20off=20(_S5=20not=20found).=0A+=0A+=09*=20=
grub-core/commands/acpihalt.c:=20Support=20OpAlias=20in=20the=20AML=20=
parser;=0A+=09in=20skip_ext_op(),=20correctly=20parse=20OpRegionOp=20=
(TermArgs=20aren't=20always=0A+=09simply=20strings!);=20add=20function=20=
to=20skip=20TermArgs.=0A+=09*=20include/grub/acpi.h:=20Add=20new=20=
opcodes=0A+=0A=202014-06-26=20=20Colin=20Watson=20=20=
<cjwatson@ubuntu.com>=0A=20=0A=20=09*=20docs/grub-dev.texi=20(Finding=20=
your=20way=20around):=20The=20build=20system=20no=0Adiff=20--git=20=
a/grub-core/commands/acpihalt.c=20b/grub-core/commands/acpihalt.c=0A=
index=2083bdfe1..beb1045=20100644=0A---=20=
a/grub-core/commands/acpihalt.c=0A+++=20b/grub-core/commands/acpihalt.c=0A=
@@=20-136,6=20+136,45=20@@=20skip_data_ref_object=20(const=20=
grub_uint8_t=20*ptr,=20const=20grub_uint8_t=20*end)=0A=20}=0A=20=0A=20=
static=20inline=20grub_uint32_t=0A+skip_term=20(const=20grub_uint8_t=20=
*ptr,=20const=20grub_uint8_t=20*end)=0A+{=0A+=20=20grub_uint32_t=20add;=0A=
+=20=20const=20grub_uint8_t=20*ptr0=20=3D=20ptr;=0A+=0A+=20=20=
switch(*ptr)=0A+=20=20{=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_ADD:=0A+=20=
=20=20=20case=20GRUB_ACPI_OPCODE_CONCAT:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_SUBTRACT:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_MULTIPLY:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_LSHIFT:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_RSHIFT:=0A=
+=20=20=20=20case=20GRUB_ACPI_OPCODE_AND:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_NAND:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_OR:=0A+=20=20=
=20=20case=20GRUB_ACPI_OPCODE_NOR:=0A+=20=20=20=20case=20=
GRUB_ACPI_OPCODE_XOR:=0A+=20=20=20=20case=20GRUB_ACPI_OPCODE_CONCATRES:=0A=
+=20=20=20=20=20=20/*=0A+=20=20=20=20=20=20=20*=20Parameters=20for=20=
these=20opcodes:=20TermArg,=20TermArg=20Target,=20see=20ACPI=0A+=20=20=20=
=20=20=20=20*=20spec=20r5.0,=20page=20828f.=0A+=20=20=20=20=20=20=20*/=0A=
+=20=20=20=20=20=20ptr++;=0A+=20=20=20=20=20=20ptr=20+=3D=20add=20=3D=20=
skip_term=20(ptr,=20end);=0A+=20=20=20=20=20=20if=20(add=20=3D=3D=200)=0A=
+=20=20=20=20=20=20=20=20return=200;=0A+=20=20=20=20=20=20ptr=20+=3D=20=
add=20=3D=20skip_term=20(ptr,=20end);=0A+=20=20=20=20=20=20if=20(add=20=
=3D=3D=200)=0A+=20=20=20=20=20=20=20=20return=200;=0A+=20=20=20=20=20=20=
ptr=20+=3D=20skip_name_string=20(ptr,=20end);=0A+=20=20=20=20=20=20=
break;=0A+=20=20=20=20default:=0A+=20=20=20=20=20=20return=20=
skip_data_ref_object=20(ptr,=20end);=0A+=20=20}=0A+=20=20return=20ptr=20=
-=20ptr0;=0A+}=0A+=0A+static=20inline=20grub_uint32_t=0A=20skip_ext_op=20=
(const=20grub_uint8_t=20*ptr,=20const=20grub_uint8_t=20*end)=0A=20{=0A=20=
=20=20const=20grub_uint8_t=20*ptr0=20=3D=20ptr;=0A@@=20-156,10=20+195,10=20=
@@=20skip_ext_op=20(const=20grub_uint8_t=20*ptr,=20const=20grub_uint8_t=20=
*end)=0A=20=20=20=20=20=20=20ptr++;=0A=20=20=20=20=20=20=20ptr=20+=3D=20=
skip_name_string=20(ptr,=20end);=0A=20=20=20=20=20=20=20ptr++;=0A-=20=20=20=
=20=20=20ptr=20+=3D=20add=20=3D=20skip_data_ref_object=20(ptr,=20end);=0A=
+=20=20=20=20=20=20ptr=20+=3D=20add=20=3D=20skip_term=20(ptr,=20end);=0A=20=
=20=20=20=20=20=20if=20(!add)=0A=20=09return=200;=0A-=20=20=20=20=20=20=
ptr=20+=3D=20add=20=3D=20skip_data_ref_object=20(ptr,=20end);=0A+=20=20=20=
=20=20=20ptr=20+=3D=20add=20=3D=20skip_term=20(ptr,=20end);=0A=20=20=20=20=
=20=20=20if=20(!add)=0A=20=09return=200;=0A=20=20=20=20=20=20=20break;=0A=
@@=20-180,6=20+219,7=20@@=20skip_ext_op=20(const=20grub_uint8_t=20*ptr,=20=
const=20grub_uint8_t=20*end)=0A=20=20=20return=20ptr=20-=20ptr0;=0A=20}=0A=
=20=0A+=0A=20static=20int=0A=20get_sleep_type=20(grub_uint8_t=20*table,=20=
grub_uint8_t=20*ptr,=20grub_uint8_t=20*end,=0A=20=09=09grub_uint8_t=20=
*scope,=20int=20scope_len)=0A@@=20-250,6=20+290,17=20@@=20get_sleep_type=20=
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
b/include/grub/acpi.h=0Aindex=202ac2bd6..7ec0c30=20100644=0A---=20=
a/include/grub/acpi.h=0A+++=20b/include/grub/acpi.h=0A@@=20-192,6=20=
+192,7=20@@=20enum=0A=20=20=20{=0A=20=20=20=20=20GRUB_ACPI_OPCODE_ZERO=20=
=3D=200,=20GRUB_ACPI_OPCODE_ONE=20=3D=201,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_NAME=20=3D=208,=20GRUB_ACPI_OPCODE_BYTE_CONST=20=3D=20=
0x0a,=0A+=20=20=20=20GRUB_ACPI_OPCODE_ALIAS=20=3D=200x06,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_WORD_CONST=20=3D=200x0b,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_DWORD_CONST=20=3D=200x0c,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_STRING_CONST=20=3D=200x0d,=0A@@=20-201,6=20+202,19=20@@=20=
enum=0A=20=20=20=20=20GRUB_ACPI_OPCODE_METHOD=20=3D=200x14,=20=
GRUB_ACPI_OPCODE_EXTOP=20=3D=200x5b,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_CREATE_WORD_FIELD=20=3D=200x8b,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_CREATE_BYTE_FIELD=20=3D=200x8c,=0A+=20=20=20=20=
GRUB_ACPI_OPCODE_ADD=20=3D=200x72,=0A+=20=20=20=20=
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
GRUB_ACPI_OPCODE_CONCATRES=20=3D=200x80,=0A=20=20=20=20=20=
GRUB_ACPI_OPCODE_IF=20=3D=200xa0,=20GRUB_ACPI_OPCODE_ONES=20=3D=200xff=0A=
=20=20=20};=0A=20enum=0A--=20=0A1.7.10.4=0A=0A=

--Apple-Mail=_75C7186D-97DE-4B12-A4E3-BA34E97747C9
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii



--Apple-Mail=_75C7186D-97DE-4B12-A4E3-BA34E97747C9--

--Apple-Mail=_3CCDD2B2-26BC-4B93-A2BD-9C6B479BB9A1
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Comment: GPGTools - http://gpgtools.org

iQIcBAEBAgAGBQJTsfjqAAoJEDJ+6DD0dhzYVFwQAIbanFkjfQMYvCyVu4ZeLVWm
bBWeui93FwAm+ByMSMowfRXpWwY30kbqgT9kH4oEzyKQRqo41Mp/bHnnDO5XXLPb
2ANnf+t5BNMOrnSBnQSldRPVSxOZZejsL24jNhGg6oi8zXtx74g5fUPpTzvJA7LL
EGmZ/lHxK0sH++FeDaLTeZSzNuSIRXMW2xOhskIZH/3/QIxEUuJeb22R1Gj4tbgP
hKyYqAJBcWu+wI/9XGp3nJqGZCbsYN2k7XXguttW2ZIDfpL48BtsINzIiP/5R+K4
DXqYS/q/HF28DIA5C/d0Bt2Wa/FWldLqzQYS/GGXQdyu3rVt26PUDNUNj/xLtC1j
D+3bQjwiPl5EHcDkywV/PstnlgD7IpkRzzx+slqhUrnPg1GBIcCy6K8T66+V98Nn
qJdE2HSUl2C8a3JRRVwNXIZzypNUmqFJ3NPvC2zzI/siqLdu71G8FOKVFp2K0kRB
rsqFcKL1YPNOcpL5lA4UL8+y02wr9hEgnw1ubx5C/daUfWRYOU4A/OPVk0z86/mB
DKIJSVVHu+HlqNnpy94lsiW5W/zfX23I1SRC5bhNq7uw4s1Mv9es2VQLMj+NWAr8
F+xCQqo8Etw9RCpK4T/9IgjjJWu71ecJ2KM1xdChSCpz45dqGIYfoVEGPdwGzF7z
dcbE3ZhTWOIm7LGtqz8r
=ToPy
-----END PGP SIGNATURE-----

--Apple-Mail=_3CCDD2B2-26BC-4B93-A2BD-9C6B479BB9A1--

