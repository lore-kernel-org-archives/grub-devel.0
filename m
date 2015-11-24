Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1a3D-0006bp-93
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2015 08:23:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58868)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1NP9-00043I-3W
	for grub-devel@gnu.org; Tue, 24 Nov 2015 18:53:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1NP5-0007H4-P1
	for grub-devel@gnu.org; Tue, 24 Nov 2015 18:53:47 -0500
Received: from g9t5008.houston.hp.com ([15.240.92.66]:39475)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1NP5-000797-Hp
	for grub-devel@gnu.org; Tue, 24 Nov 2015 18:53:43 -0500
Received: from G9W0364.americas.hpqcorp.net (g9w0364.houston.hp.com
	[16.216.193.45]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g9t5008.houston.hp.com (Postfix) with ESMTPS id C823477;
	Tue, 24 Nov 2015 23:53:36 +0000 (UTC)
Received: from G4W6302.americas.hpqcorp.net (16.210.26.227) by
	G9W0364.americas.hpqcorp.net (16.216.193.45) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Tue, 24 Nov 2015 23:52:40 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.144]) by
	G4W6302.americas.hpqcorp.net ([16.210.26.227]) with mapi id
	14.03.0169.001; Tue, 24 Nov 2015 23:52:39 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
	"linux-nvdimm@lists.01.org" <linux-nvdimm@lists.01.org>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUg==
Date: Tue, 24 Nov 2015 23:52:39 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.192.239]
Content-Type: multipart/alternative;
	boundary="_000_94D0CD8314A33A4D9D801C0FE68B40295BE539AFG9W0745americas_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.66
X-Mailman-Approved-At: Wed, 25 Nov 2015 08:23:58 -0500
Cc: "Knippers, Linda" <linda.knippers@hpe.com>, "Kani,
	Toshimitsu" <toshi.kani@hpe.com>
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
X-List-Received-Date: Tue, 24 Nov 2015 23:53:48 -0000

--_000_94D0CD8314A33A4D9D801C0FE68B40295BE539AFG9W0745americas_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

We've noticed that some combinations of grub and old linux kernels

end up interpreting the UEFI memory map EfiPersistentMemory type 14

(formerly a reserved value) as regular memory in the linux e820

table, causing silent data corruption on the NVDIMMs.  That occurs

even though grub prints this message suggesting everything is safe:

    Unknown memory type 14, considering reserved



In broken versions of grub, the code parsing the UEFI memory map

has a "default" case that falls through to the

GRUB_EFI_BOOT_SERVICES_DATA case, which marks the memory range

as GRUB_MEMORY_AVAILABLE and ends up in e820 as regular memory.



In unbroken versions of grub, that "default" case falls through to

the GRUB_EFI_RESERVED_MEMORY_TYPE case, which marks the memory range

as GRUB_MACHINE_MEMORY_RESERVED and ends up in e820 as reserved.



Each of these kernels behaves differently:

* without EFI boot stub (pre-2011 kernel 3.3)

* with EFI boot stub (May 2015, kernel 4.1)

* with EFI boot stub, with May 2015 patch to understand type 14



Kernels that don't have the EFI boot stub are at the mercy of how

grub translates the memory map.  I'm not sure how the pre-4.1

EFI boot stub kernels worked. New kernels work fine.



Does anyone know how prevalent the use of dangerous combinations

might be?



Might other OS loaders (syslinux, elilo, ?) have issues like this?





Example broken grub code

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/mmap/efi/mmap.c:



grub_efi_mmap_iterate (grub_memory_hook_t hook, void *hook_data,

                     int avoid_efi_boot_services)

{

...

       case GRUB_EFI_UNUSABLE_MEMORY:

         hook (desc->physical_start, desc->num_pages * 4096,

              GRUB_MEMORY_BADRAM, hook_data);

         break;



       default:

         grub_printf ("Unknown memory type %d, considering reserved\n",

                     desc->type);



       case GRUB_EFI_BOOT_SERVICES_DATA:

         if (!avoid_efi_boot_services)

           {

             hook (desc->physical_start, desc->num_pages * 4096,

                  GRUB_MEMORY_AVAILABLE, hook_data);

             break;

           }

       case GRUB_EFI_RESERVED_MEMORY_TYPE:

       case GRUB_EFI_RUNTIME_SERVICES_DATA:

       case GRUB_EFI_MEMORY_MAPPED_IO:

       case GRUB_EFI_MEMORY_MAPPED_IO_PORT_SPACE:

       case GRUB_EFI_PAL_CODE:

         hook (desc->physical_start, desc->num_pages * 4096,

              GRUB_MEMORY_RESERVED, hook_data);

         break;



Example unbroken grub code

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D

https://github.com/jolicloud/grub2/blob/master/mmap/efi/mmap.c:



grub_machine_mmap_iterate (int NESTED_FUNC_ATTR (*hook) (grub_uint64_t,

                                                grub_uint64_t,

                                                grub_uint32_t))

{

...

       default:

         grub_printf ("Unknown memory type %d, considering reserved\n",

                     desc->type);



       case GRUB_EFI_RESERVED_MEMORY_TYPE:

       case GRUB_EFI_RUNTIME_SERVICES_DATA:

       case GRUB_EFI_UNUSABLE_MEMORY:

       case GRUB_EFI_MEMORY_MAPPED_IO:

       case GRUB_EFI_MEMORY_MAPPED_IO_PORT_SPACE:

       case GRUB_EFI_PAL_CODE:

         hook (desc->physical_start, desc->num_pages * 4096,

              GRUB_MACHINE_MEMORY_RESERVED);

         break;



       case GRUB_EFI_LOADER_CODE:

       case GRUB_EFI_LOADER_DATA:

       case GRUB_EFI_BOOT_SERVICES_CODE:

       case GRUB_EFI_BOOT_SERVICES_DATA:

       case GRUB_EFI_CONVENTIONAL_MEMORY:

         hook (desc->physical_start, desc->num_pages * 4096,

              GRUB_MACHINE_MEMORY_AVAILABLE);

         break;


---
Robert Elliott, HPE Persistent Memory


--_000_94D0CD8314A33A4D9D801C0FE68B40295BE539AFG9W0745americas_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Consolas;
	panose-1:2 11 6 9 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
p.MsoPlainText, li.MsoPlainText, div.MsoPlainText
	{mso-style-priority:99;
	mso-style-link:"Plain Text Char";
	margin:0in;
	margin-bottom:.0001pt;
	font-size:9.0pt;
	font-family:Consolas;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri",sans-serif;
	color:windowtext;}
span.PlainTextChar
	{mso-style-name:"Plain Text Char";
	mso-style-priority:99;
	mso-style-link:"Plain Text";
	font-family:Consolas;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoPlainText">We've noticed that some combinations of grub and =
old linux kernels
<o:p></o:p></p>
<p class=3D"MsoPlainText">end up interpreting the UEFI memory map EfiPersis=
tentMemory type 14<o:p></o:p></p>
<p class=3D"MsoPlainText">(formerly a reserved value) as regular memory in =
the linux e820<o:p></o:p></p>
<p class=3D"MsoPlainText">table, causing silent data corruption on the NVDI=
MMs.&nbsp; That occurs<o:p></o:p></p>
<p class=3D"MsoPlainText">even though grub prints this message suggesting e=
verything is safe:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp; Unknown memory type 14, consid=
ering reserved<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">In broken versions of grub, the code parsing the =
UEFI memory map<o:p></o:p></p>
<p class=3D"MsoPlainText">has a &quot;default&quot; case that falls through=
 to the <o:p></o:p></p>
<p class=3D"MsoPlainText">GRUB_EFI_BOOT_SERVICES_DATA case, which marks the=
 memory range
<o:p></o:p></p>
<p class=3D"MsoPlainText">as GRUB_MEMORY_AVAILABLE and ends up in e820 as r=
egular memory.<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">In unbroken versions of grub, that &quot;default&=
quot; case falls through to<o:p></o:p></p>
<p class=3D"MsoPlainText">the GRUB_EFI_RESERVED_MEMORY_TYPE case, which mar=
ks the memory range<o:p></o:p></p>
<p class=3D"MsoPlainText">as GRUB_MACHINE_MEMORY_RESERVED and ends up in e8=
20 as reserved.<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">Each of these kernels behaves differently:<o:p></=
o:p></p>
<p class=3D"MsoPlainText">* without EFI boot stub (pre-2011 kernel 3.3)<o:p=
></o:p></p>
<p class=3D"MsoPlainText">* with EFI boot stub (May 2015, kernel 4.1)<o:p><=
/o:p></p>
<p class=3D"MsoPlainText">* with EFI boot stub, with May 2015 patch to unde=
rstand type 14<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">Kernels that don't have the EFI boot stub are at =
the mercy of how<o:p></o:p></p>
<p class=3D"MsoPlainText">grub translates the memory map.&nbsp; I'm not sur=
e how the pre-4.1<o:p></o:p></p>
<p class=3D"MsoPlainText">EFI boot stub kernels worked. New kernels work fi=
ne.<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">Does anyone know how prevalent the use of dangero=
us combinations<o:p></o:p></p>
<p class=3D"MsoPlainText">might be?<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">Might other OS loaders (syslinux, elilo, ?) have =
issues like this?<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">Example broken grub code<o:p></o:p></p>
<p class=3D"MsoPlainText">=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D<o:p></o:p></p>
<p class=3D"MsoPlainText"><a href=3D"http://git.savannah.gnu.org/cgit/grub.=
git/tree/grub-core/mmap/efi/mmap.c">http://git.savannah.gnu.org/cgit/grub.g=
it/tree/grub-core/mmap/efi/mmap.c</a>:<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">grub_efi_mmap_iterate (grub_memory_hook_t hook, v=
oid *hook_data,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int=
 avoid_efi_boot_services)<o:p></o:p></p>
<p class=3D"MsoPlainText">{<o:p></o:p></p>
<p class=3D"MsoPlainText">...<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_UNUSABLE_MEMORY:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
hook (desc-&gt;physical_start, desc-&gt;num_pages * 4096,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_MEMORY_BADRAM, hook_data);<o:p></o:p></p=
>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
break;<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; default:<o:p=
></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
grub_printf (&quot;Unknown memory type %d, considering reserved\n&quot;,<o:=
p></o:p></p>
<p class=3D"MsoPlainText">&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;des=
c-&gt;type);<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_BOOT_SERVICES_DATA:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
if (!avoid_efi_boot_services)<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; {<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; hook (desc-&gt;physical_start, desc-&gt;num_pages *=
 4096,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_MEMORY_AVAILABLE=
, hook_data);<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; &nbsp;break;<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp; }<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_RESERVED_MEMORY_TYPE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_RUNTIME_SERVICES_DATA:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_MEMORY_MAPPED_IO:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_MEMORY_MAPPED_IO_PORT_SPACE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_PAL_CODE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
hook (desc-&gt;physical_start, desc-&gt;num_pages * 4096,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_MEMORY_RESERVED, hook_data);<o:p></o:p><=
/p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
break;<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">Example unbroken grub code<o:p></o:p></p>
<p class=3D"MsoPlainText">=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<o:p></o:p></p>
<p class=3D"MsoPlainText"><a href=3D"https://github.com/jolicloud/grub2/blo=
b/master/mmap/efi/mmap.c">https://github.com/jolicloud/grub2/blob/master/mm=
ap/efi/mmap.c</a>:<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">grub_machine_mmap_iterate (int NESTED_FUNC_ATTR (=
*hook) (grub_uint64_t,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; grub_uint64_t,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; grub_uint32_t))<o:p></o:p></p>
<p class=3D"MsoPlainText">{<o:p></o:p></p>
<p class=3D"MsoPlainText">...<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; default:<o:p=
></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
grub_printf (&quot;Unknown memory type %d, considering reserved\n&quot;,<o:=
p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; des=
c-&gt;type);<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_RESERVED_MEMORY_TYPE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_RUNTIME_SERVICES_DATA:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_UNUSABLE_MEMORY:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_MEMORY_MAPPED_IO:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_MEMORY_MAPPED_IO_PORT_SPACE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_PAL_CODE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
hook (desc-&gt;physical_start, desc-&gt;num_pages * 4096,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_MACHINE_MEMORY_RESERVED);<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
break;<o:p></o:p></p>
<p class=3D"MsoPlainText"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_LOADER_CODE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_LOADER_DATA:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;case GRUB_EF=
I_BOOT_SERVICES_CODE:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_BOOT_SERVICES_DATA:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case GRUB_EF=
I_CONVENTIONAL_MEMORY:<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
hook (desc-&gt;physical_start, desc-&gt;num_pages * 4096,<o:p></o:p></p>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_MACHINE_MEMORY_AVAILABLE);<o:p></o:p></p=
>
<p class=3D"MsoPlainText">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =
break;<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">---<o:p></o:p></p>
<p class=3D"MsoNormal">Robert Elliott, HPE Persistent Memory<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_94D0CD8314A33A4D9D801C0FE68B40295BE539AFG9W0745americas_--

