Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UIsVA-0005iF-Tm
	for mharc-grub-devel@gnu.org; Thu, 21 Mar 2013 23:18:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <love4boobies@yahoo.com>) id 1UIsV7-0005hL-Nj
	for grub-devel@gnu.org; Thu, 21 Mar 2013 23:18:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <love4boobies@yahoo.com>) id 1UIsV6-0007Xc-6V
	for grub-devel@gnu.org; Thu, 21 Mar 2013 23:18:41 -0400
Received: from nm14.bullet.mail.bf1.yahoo.com ([98.139.212.173]:38419)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <love4boobies@yahoo.com>) id 1UIsV5-0007XT-Tk
	for grub-devel@gnu.org; Thu, 21 Mar 2013 23:18:40 -0400
Received: from [98.139.215.141] by nm14.bullet.mail.bf1.yahoo.com with NNFMP;
	22 Mar 2013 03:18:38 -0000
Received: from [98.139.215.228] by tm12.bullet.mail.bf1.yahoo.com with NNFMP;
	22 Mar 2013 03:18:38 -0000
Received: from [127.0.0.1] by omp1068.mail.bf1.yahoo.com with NNFMP;
	22 Mar 2013 03:18:38 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 394880.50007.bm@omp1068.mail.bf1.yahoo.com
Received: (qmail 22351 invoked by uid 60001); 22 Mar 2013 03:18:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1363922318; bh=l2TczJUBTFm6tzhxLRV1l6TEBRgekvHv76xKLROCZCY=;
	h=X-YMail-OSG:Received:X-Rocket-MIMEInfo:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=y+fpqh8y5zTy487SjWScvkEg0GgNmRazm2wLSBmKCxFfZh8R52Bp9dsPv9fHAcKvZA8XBqRolRHGYTAPI+JpWaJL8Bi7Wv80hUL/9AVpTRc+YCldF6cBEobqOfMpqWbhW6M6tbFRRUQi/pb+oTEYYAT/NVpoo14btuvC2FahvAk=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Rocket-MIMEInfo:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=bOAbXjyuNHeDdUFzktAhERos7SrObxnCDkwhkiF5l20ybrxnAbcnGUCLHQEBM2uoOQnF/suEDAYNA+GW+H57SOr9fIf//9kab9dAJYtZpv/SQ8RnQT2ClyOCeEW3mdTmniH7Aa/Plz5ozR0njpY7HlMNSpAKolQRuS+5T4N1CYw=;
X-YMail-OSG: ZW.JvsUVM1k1mh71yu9tfN2zXe364kUe_Un5g8G7MNYtotk
	w.O2KjNhuk21ow8hxhUBmuh1xlvACkjC.0Tc9kqtcwBtVUGQYuQsR0e36YiA
	c9Vxrgml5bG_kUiQsUFQqR_gvwnbSOTstQ.Tw9SVWlteufwSBzXFaaPbrQHv
	LfavxbJXIvY8tIF4HtuiYTrrFGLM.vuoLsSOBUkhmBvLH96mu4WkL4UBDVoB
	FC9qXObZ9.rPcZNqIMthGva.VpvrbRTh0E_UXKkpgDrH8rSWsnFZv5eH2Jxk
	QPdbyDDW8S9vE2SqT8ue7xBrohh2fj0JmaCqNaMRulUdbn90UBwmuir5Lwd0
	_0KAnvXTWf2cRfv6FpnyCP5u_55GuK.fqFALXd8eD9vsyUkqeRvBRbBXGb.g
	pVVh3la8NIfLgQR4BMkyTs4twlK7Yy3vXXpEYmCrpFbaOV5T.nDSfnyzd..g
	2UWkT2UfxDaWd4OLtJAsM4A6P3gvL0xzL0dwytYT.pjE188Rc.GCGAMbKsC2
	sVJYz8Nn16kfC.O24BRxFPQj6jZcV7rKTxYDNnEJAFETlk5j1CUwKbh.GbH8
	K8rvtxkgJlJvY97nJ8rLIG7JKfIWRj69HJvxxr1EZfmYIB7oc9ScjLyusNEM
	dylXd4uui9F.rw_d05I_ONDiY0Ng-
Received: from [188.209.210.61] by web162902.mail.bf1.yahoo.com via HTTP;
	Thu, 21 Mar 2013 20:18:38 PDT
X-Rocket-MIMEInfo: 002.001,
	SGksCgpTb3JyeSBmb3IgdGhlICh2ZXJ5KSBsYXRlIHJlcGx5LiBJIGZpbmFsbHkgaGF2ZSBhIGJpdCBvZiB0aW1lIHRvIGdvIG92ZXIgbXkgb2xkIGJvb3QgbG9hZGVyLgoKV2hpbGUgSSBiZWxpZXZlIHRoZXJlIGlzIG1lcml0IHRvIHlvdXIgcHJvcG9zYWwsIEkgZG9uJ3QgdW5kZXJzdGFuZCB3aHkgeW91IHdhbnQgdG8gcmVtb3ZlIHRoZSB2ZXJzaW9uIGluZm9ybWF0aW9uLiBUaGF0IGlzIHJlcXVpcmVkIHRvIGRldGVybWluZSB3aGV0aGVyIHRoZSBPUyBzaG91bGQgdXNlIHRoZSB0YWJsZS1iYXNlZCBtZXQBMAEBAQE-
X-Mailer: YahooMailWebService/0.8.138.524
References: <alpine.GSO.2.00.1201241215270.717@oretfbsg>
Message-ID: <1363922318.8679.YahooMailNeo@web162902.mail.bf1.yahoo.com>
Date: Thu, 21 Mar 2013 20:18:38 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
Subject: Re: RFC: SMBIOS Multiboot 2 Tag Revision
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1201241215270.717@oretfbsg>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: FreeBSD 8.x
X-Received-From: 98.139.212.173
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
X-List-Received-Date: Fri, 22 Mar 2013 03:18:43 -0000

Hi,=0A=0ASorry for the (very) late reply. I finally have a bit of time to g=
o over my old boot loader.=0A=0AWhile I believe there is merit to your prop=
osal, I don't understand why you want to remove the version information. Th=
at is required to determine whether the OS should use the table-based metho=
d or the older Plug-and-Play function interface, which was removed from SMB=
IOS 2.7.0. If the table-based method is not supported, the boot loader shou=
ld set the field to NULL. After this is done, I think this patch should be =
merged, so it is not forever lost.=0A=0ACheers,=0ABogdan=0A=0A=0A__________=
______________________=0AFrom: Seth Goldberg <seth.goldberg@oracle.com>=0AT=
o: grub-devel@gnu.org =0ASent: Tuesday, January 24, 2012 10:26 PM=0ASubject=
: RFC: SMBIOS Multiboot 2 Tag Revision=0A=0AHi,=0A=0A=A0 I'd like to revise=
 the definition of the SMBIOS tag in the Multiboot2 Info structures to incl=
ude ONLY the SMBIOS Entry Point structure (**).=A0 The current definition i=
ncludes the SMBIOS tables themselves, but this is wasteful (even it the max=
imum size of the tables is 64k, they are always located in memory, in reser=
ved regions, and duplicating them would be a waste of space). Additionally,=
 many OS consumers need most of the values from the Entry Point structure i=
tself anyway.=A0 The alternate solution here is to include both the Entry P=
oint structure and the tables, but that's suboptimal because one would have=
 to include a pointer to the tables (located after the Entry Point structur=
e in memory when stored in a MBI2 tag), which would make relocating (copyin=
g) the entire MBI2 structure much more complicated than a simple memcpy.=A0=
 All this boils down to the fact that the most straightforward solution is =
to JUST include the Entry Point structure, and to
 allow the SMBIOS tables to remain where firmware placed them.=0A=0AThanks,=
=0A--S=0A=0A(**) The SMBIOS Entry Point structure is documented in DMTF Spe=
cification DSP0134 (SMBIOS Specification), the latest version of which is a=
vailable from: http://dmtf.org/sites/default/files/standards/documents/DSP0=
134_2.7.1.pdf=0A=0A=3D=3D=3D modified file 'doc/multiboot.texi'=0A--- doc/m=
ultiboot.texi=A0=A0=A0 2012-01-24 20:11:24 +0000=0A+++ doc/multiboot.texi=
=A0=A0=A0 2012-01-24 20:14:53 +0000=0A@@ -1072,21 +1072,21 @@=0A=0AThis tag=
 contains pointer to amd64 EFI system table.=0A=0A-@subsection SMBIOS table=
s=0A+@subsection SMBIOS Entry Point structure=0A@example=0A@group=0A=A0 =A0=
 =A0 =A0=A0=A0+-------------------+=0Au32=A0 =A0=A0=A0| type =3D 13=A0 =A0 =
=A0 =A0=A0=A0|=0Au32=A0 =A0=A0=A0| size=A0 =A0 =A0 =A0 =A0 =A0 =A0 |=0A-u8=
=A0 =A0 =A0 | major=A0 =A0 =A0 =A0 =A0 =A0=A0=A0|=0A-u8=A0 =A0 =A0 | minor=
=A0 =A0 =A0 =A0 =A0 =A0=A0=A0|=0A-u8[6]=A0=A0=A0| reserved=A0 =A0 =A0 =A0 =
=A0 |=0A-=A0 =A0 =A0 =A0 | smbios tables=A0 =A0=A0=A0|=0A+=A0 =A0 =A0 =A0 |=
 smbios entry=A0 =A0 =A0 |=0A+=A0 =A0 =A0 =A0 |=A0 point structure=A0 |=0A=
=A0 =A0 =A0 =A0=A0=A0+-------------------+=0A@end group=0A@end example=0A=
=0A-This tag contains a copy of SMBIOS tables as well as their version.=0A+=
This tag contains a copy of the SMBIOS entry point structure.=A0 The SMBIOS=
=0A+tables are located elsewhere in memory (in firmware-reserved regions),=
=0A+referenced by the SMBIOS Entry Point structure.=0A=0A@subsection ACPI o=
ld RSDP=0A@example=0A=0A=3D=3D=3D modified file 'doc/multiboot2.h'=0A--- do=
c/multiboot2.h=A0=A0=A0 2012-01-24 20:11:24 +0000=0A+++ doc/multiboot2.h=A0=
=A0=A0 2012-01-24 20:15:15 +0000=0A@@ -334,10 +334,7 @@=0A{=0A=A0=A0=A0mult=
iboot_uint32_t type;=0A=A0=A0=A0multiboot_uint32_t size;=0A-=A0 multiboot_u=
int8_t major;=0A-=A0 multiboot_uint8_t minor;=0A-=A0 multiboot_uint8_t rese=
rved[6];=0A-=A0 multiboot_uint8_t tables[0];=0A+=A0 multiboot_uint8_t entry=
_point[0];=0A};=0A=0Astruct multiboot_tag_old_acpi=0A=0A=0A________________=
_______________________________=0AGrub-devel mailing list=0AGrub-devel@gnu.=
org=0Ahttps://lists.gnu.org/mailman/listinfo/grub-devel

