Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ctHes-0007MH-2p
	for mharc-grub-devel@gnu.org; Wed, 29 Mar 2017 13:45:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36239)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ctHem-0007JB-SY
	for grub-devel@gnu.org; Wed, 29 Mar 2017 13:45:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ctHej-0003T5-Kt
	for grub-devel@gnu.org; Wed, 29 Mar 2017 13:45:16 -0400
Received: from nm7-vm3.bullet.mail.gq1.yahoo.com ([98.136.218.210]:51937)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ctHej-0003SL-4j
	for grub-devel@gnu.org; Wed, 29 Mar 2017 13:45:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ymail.com; s=s2048;
	t=1490809511; bh=lyZ8lwiiu5GFXlPcr7gJBAtILt2oUgFQKPg5r6XvoZs=;
	h=Date:From:Reply-To:To:In-Reply-To:References:Subject:From:Subject;
	b=q4pMIpfDpzoRHqjMt8SVPf63433Y3BloJxPHoElwFNs8yfEXn7Hj0wTBYCd097gNrrH6mMRD+6pKi+CnEHRD5eR0FS0q/OwB3nnM7OMvYlqTNa6R99fzOLZwJpf+pOfi+PIBws0ofYu/FKWB8dEw+IWXvBazzdA0XcrDDK/VDOmOh3Fo4EweKK0tiKMJ25nMiSLbCScaYDS2ABe8gHan9Dye1/gPL4H5/pN2eiahIvY8oRVLCTqdDmhOkEzip9iBhBMWYonlsctZC4PEnMN13xY/Oo+5rhVtGMKLpztX6tVh/TVwwTSfyAwC7dxdDNuBputGYgOXumUUP+tSvmEC/g==
Received: from [98.137.12.174] by nm7.bullet.mail.gq1.yahoo.com with NNFMP;
	29 Mar 2017 17:45:11 -0000
Received: from [98.137.12.240] by tm13.bullet.mail.gq1.yahoo.com with NNFMP;
	29 Mar 2017 17:45:11 -0000
Received: from [127.0.0.1] by omp1048.mail.gq1.yahoo.com with NNFMP;
	29 Mar 2017 17:45:11 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 138767.22520.bm@omp1048.mail.gq1.yahoo.com
X-YMail-OSG: shOGgm4VM1mkMVtORNsHFzPKYG62ziqiryToHifMVLfaoy6BgEGHN_P8uDwvfSR
	3ccasWQy3OmsXNfBKdgrlYBTJOoN0yM5yxxQRDg2W.nVHr4N8rSJ306bNp8N7MHjl0VRckLLNyKM
	Z8q.zwnfi0tHYairWDzjTtZVYw6sLu95yArbo0.dZdsDhBmMJrgh4g2igMGhedA1CEdynLWpMg4O
	jQ8.yZIMGvYown5NU4p_KBoPJXzMhl24gbm6bEPyRkIZvXRdK95Xnn_N8oIRCZvjoNYf1oTx4yWS
	1L_8t6694F.tE.NdU1FGfSLEA6H1GAfbOKKPUeRiiLqrSIIV99Xu_GQDn0MiF_t6xPqXKbzR_IwR
	BztqNxAyP0Ro1OhL23znLPAzFXeRtYmFJKPPV93gagRre4zfg0QUcA8CoYTjBB7GGD1a0sjDi0Ji
	I2r1rNsqhVRLC15p04vcwKKXh0fPO.nOcUkzw6DvdL9jRqEGPthZwcOU.m_DinhpMjVyR4uOpZtU
	WHjSGhkbdIffreZQl1yXZYuZFbiXpdck314Bwzsc_4fIdfEA-
Received: from jws300027.mail.gq1.yahoo.com by
	sendmailws101b.mail.gq1.yahoo.com;
	Wed, 29 Mar 2017 17:45:10 +0000; 1490809510.680
Date: Wed, 29 Mar 2017 17:45:10 +0000 (UTC)
From: Nando Eva <nando4eva@ymail.com>
Reply-To: Nando Eva <nando4eva@ymail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <1390664917.8322220.1490809510437@mail.yahoo.com>
In-Reply-To: <967677258.4693596.1490623960099@mail.yahoo.com>
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
	<144480689.2460565.1488208393781@mail.yahoo.com>
	<1893359760.2685777.1488219706759@mail.yahoo.com>
	<967677258.4693596.1490623960099@mail.yahoo.com>
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_8322219_868332792.1490809510433"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 98.136.218.210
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
X-List-Received-Date: Wed, 29 Mar 2017 17:45:19 -0000

------=_Part_8322219_868332792.1490809510433
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

> How exactly do you find RSDP? On EFI RSDP should be retrieved from EFI
> Configuration Table, which grub tries to update. Please give as much
> details as possible.

Good point. I can get the RSDP from tools like 'ru.efi' or even with 'r-w e=
verything'.
However, 'lsacpi' won't tell me the new RSDP address after doing a 'acpi ds=
dt.aml'.

Is there anyway of finding it out using the grub shell, or chainloading EFI=
 shell (or chainload grubx64.efi from EFI shell and exiting in case grub's =
chainloading is restoring the ACPI tables)?

> Again - what address are you updating?
>=20
> We need to understand why it fails first. GRUB *does* attempt to
> override RSDP if it finds it.
=20

    On Tuesday, 28 March 2017, 1:12, Nando Eva <nando4eva@ymail.com> wrote:
=20

 OK, I found the cause if the problem:
- the ACPI tables specified to the 'acpi' command are loaded to new address=
es and a new RSDT and XSDT created with pointers to them. This can be confi=
rmed by the 'lsacpi' command.

- the RSDP isn't updated to point to the new RSDT and XSDT.=20

So when chainload the OS, the original RSDT and XSDT are referenced from th=
e RSDP.
I'm now manually doing the 'acpi [DSDT]' table load, then a 'lsacpi -2' to =
find the new RSDT+XSDT addresses and updating the RSDP via two write_dword =
memory writes (though not doing checksum correction).
Can a pach be made for grub2 to correct this behaviour to be automated with=
out such manual intervention?=20
Thank you,Nando=20

    On Tuesday, 28 February 2017, 5:21, Nando Eva <nando4eva@ymail.com> wro=
te:
=20

 Vladimir 'phcoder' Serbinenko wrote:

I reproduced the bug. I'm investigating

>> Apparently finish_boot_services rewrites acpi tables. It's possible to w=
orkaround this, possibly by using acpi table protocol. >> But it's certaine=
ly not for 2.02 at this point.
Thank you for investigating the issue. Earlier I did a test to check to see=
 if UEFI chainloading was altering ACPI tables. I did this by:
1. performing two grub2 "write_dword" console memory commands to enable ASP=
M in the ACPI FADT (FACP on my system) table as per http://smackerelofopini=
on.blogspot.com.au/2011/03/making-sense-of-pcie-aspm.html=20

2. then chainloaded from Grub2 to windows: chainloader /efi/Microsoft/Boot/=
bootmgfw.efi
The ASPM enabling change was there as found by using r-w everything and rep=
orted by 'powercfg /energy', indicating the UEFI chainloading isn't, at lea=
st for ACPI FADT (FACP), altering the in-memory table.
As the DSDT table is much larger, I can't really write_dword it. Hence aski=
ng for some other memory loading module.
As another lead, I found the mentioned finish_boot_services routine in mm.c=
, quoted below. Would you mind pointing out which code is rewriting the ACP=
I tables?
Thank you,Nando

---grub_err_t
grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_size, void *outbuf,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 grub_efi_uintn_t *map_key,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 grub_efi_uintn_t *efi_desc_size,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 grub_efi_uint32_t *efi_desc_version)
{
=C2=A0 grub_efi_boot_services_t *b;
=C2=A0 grub_efi_status_t status;

#if defined (__i386__) || defined (__x86_64__)
=C2=A0 const grub_uint16_t apple[] =3D { 'A', 'p', 'p', 'l', 'e' };
=C2=A0 int is_apple;

=C2=A0 is_apple =3D (grub_memcmp (grub_efi_system_table->firmware_vendor,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0 apple=
, sizeof (apple)) =3D=3D 0);
#endif

=C2=A0 while (1)
=C2=A0=C2=A0=C2=A0 {
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_efi_get_memory_map (&finish_mmap_si=
ze, finish_mmap_buf, &finish_key,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
 =C2=A0=C2=A0 &finish_desc_size, &finish_desc_version) < 0)
=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_IO, "couldn't retrieve memor=
y map");

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (outbuf && *outbuf_size < finish_mmap_siz=
e)
=C2=A0=C2=A0=C2=A0 return grub_error (GRUB_ERR_IO, "memory map buffer is to=
o small");

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 finish_mmap_buf =3D grub_malloc (finish_mmap=
_size);
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!finish_mmap_buf)
=C2=A0=C2=A0=C2=A0 return grub_errno;

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_efi_get_memory_map (&finish_mmap_si=
ze, finish_mmap_buf, &finish_key,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
 =C2=A0=C2=A0 &finish_desc_size, &finish_desc_version) <=3D 0)
=C2=A0=C2=A0=C2=A0 {
=C2=A0=C2=A0=C2=A0 =C2=A0 grub_free (finish_mmap_buf);
=C2=A0=C2=A0=C2=A0 =C2=A0 return grub_error (GRUB_ERR_IO, "couldn't retriev=
e memory map");
=C2=A0=C2=A0=C2=A0 }

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 b =3D grub_efi_system_table->boot_services;
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 status =3D efi_call_2 (b->exit_boot_services=
, grub_efi_image_handle,
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0 finis=
h_key);
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (status =3D=3D GRUB_EFI_SUCCESS)
=C2=A0=C2=A0=C2=A0 break;

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (status !=3D GRUB_EFI_INVALID_PARAMETER)
=C2=A0=C2=A0=C2=A0 {
=C2=A0=C2=A0=C2=A0 =C2=A0 grub_free (finish_mmap_buf);
=C2=A0=C2=A0=C2=A0 =C2=A0 return grub_error (GRUB_ERR_IO, "couldn't termina=
te EFI services");
=C2=A0=C2=A0=C2=A0 }

=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_free (finish_mmap_buf);
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_printf ("Trying to terminate EFI servic=
es again\n");
=C2=A0=C2=A0=C2=A0 }
=C2=A0 grub_efi_is_finished =3D 1;
=C2=A0 if (outbuf_size)
=C2=A0=C2=A0=C2=A0 *outbuf_size =3D finish_mmap_size;
=C2=A0 if (outbuf)
=C2=A0=C2=A0=C2=A0 grub_memcpy (outbuf, finish_mmap_buf, finish_mmap_size);
=C2=A0 if (map_key)
=C2=A0=C2=A0=C2=A0 *map_key =3D finish_key;
=C2=A0 if (efi_desc_size)
=C2=A0=C2=A0=C2=A0 *efi_desc_size =3D finish_desc_size;
=C2=A0 if (efi_desc_version)
=C2=A0=C2=A0=C2=A0 *efi_desc_version =3D finish_desc_version;

#if defined (__i386__) || defined (__x86_64__)
=C2=A0 if (is_apple)
=C2=A0=C2=A0=C2=A0 stop_broadcom ();
#endif

=C2=A0 return GRUB_ERR_NONE;
}


Nando=20

    On Tuesday, 28 February 2017, 2:13, Nando Eva <nando4eva@ymail.com> wro=
te:
=20

 Andrei Borzenkov wrote:
>> That's more or less what grub tries to do. We cannot really overwrite
>> ACPI tables because they may be located in read-only memory, but it
>> attempts to create EBDA and place new RSDP there and update EBDA
>> address as well as update RSDP pointer in EFI system table. I would
>> suggest trying to load something else (like Linux) and check whether
>> it sees new or old table.

This user had 'acpi' also fail to replace the FACS ACPI table on Linux:
https://bbs.archlinux.org/viewtopic.php?id=3D190258=20

The DSDT I require is for Win10. Win10 has a registry override method to re=
place a DSDT but requires test signing mode to do it, along with some app r=
estrictions/incompatibilities.=20

I require a pre-boot DSDT override method to overcome Win10 test signing mo=
de AND have my required DSDT table loaded. Just need an in-memory DSDT subs=
itution tool to do it. =20

I have been able to accomplish this using MBR boot because the tools exist.=
 For the more popular UEFI,I have yet to find a load-file-into-memory-locat=
ion tool to make it possible. Only things are the multiboot file encapsulat=
ion, hexedit and write_dword. All not the right fit.=20

Any chance the grub-devel team can help out here with either a load-file-to=
-memory-location module/tool (where I need to find the address) or specific=
ally one that does a in-memory DSDT override by overwriting the existing ta=
ble? Of course, ppl with read-only memory can't use it just like I imagine =
would be the case with the current 'acpi' method.=20

Thank you,
Nando


  =20

  =20

  =20
------=_Part_8322219_868332792.1490809510433
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div style=3D"color:#000; background-color:#fff; f=
ont-family:verdana, helvetica, sans-serif;font-size:13px"><pre id=3D"yui_3_=
16_0_1_1490809038877_6795">&gt; How exactly do you find RSDP? On EFI RSDP s=
hould be retrieved from EFI
&gt; Configuration Table, which grub tries to update. Please give as much
&gt; details as possible.
<br>Good point. I can get the RSDP from tools like 'ru.efi' or even with 'r=
-w everything'.<br>However, 'lsacpi' won't tell me the new RSDP address aft=
er doing a 'acpi dsdt.aml'.<br><br>Is there anyway of finding it out using =
the grub shell, or chainloading EFI shell (or chainload grubx64.efi from EF=
I shell and exiting in case grub's chainloading is restoring the ACPI table=
s)?<br><br>&gt; Again - what address are you updating?
&gt;=20
&gt; We need to understand why it fails first. GRUB *does* attempt to
&gt; override RSDP if it finds it.
</pre><div id=3D"yui_3_16_0_1_1490809038877_6845"><span></span></div> <div =
class=3D"qtdSeparateBR"><br><br></div><div class=3D"yahoo_quoted" style=3D"=
display: block;"> <div style=3D"font-family: verdana, helvetica, sans-serif=
; font-size: 13px;"> <div style=3D"font-family: HelveticaNeue, Helvetica Ne=
ue, Helvetica, Arial, Lucida Grande, Sans-Serif; font-size: 16px;"> <div di=
r=3D"ltr"><font size=3D"2" face=3D"Arial"> On Tuesday, 28 March 2017, 1:12,=
 Nando Eva &lt;nando4eva@ymail.com&gt; wrote:<br></font></div>  <br><br> <d=
iv class=3D"y_msg_container"><div id=3D"yiv4714573600"><div><div style=3D"c=
olor:#000;background-color:#fff;font-family:verdana, helvetica, sans-serif;=
font-size:13px;"><div id=3D"yiv4714573600yui_3_16_0_1_1490623332187_5869"><=
span id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123">OK, I found the ca=
use if the problem:</span></div><div id=3D"yiv4714573600yui_3_16_0_1_149062=
3332187_6125"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123"><br=
 clear=3D"none"></span></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0=
_1_1490623332187_19922"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187=
_6123">- the ACPI tables specified to the 'acpi</span><span id=3D"yiv471457=
3600yui_3_16_0_1_1490623332187_6123"></span><span id=3D"yiv4714573600yui_3_=
16_0_1_1490623332187_6123">' command are loaded to new addresses and a new =
RSDT and XSDT created with pointers to them. This can be confirmed by the '=
lsacpi' command.<br clear=3D"none"></span></div><div dir=3D"ltr" id=3D"yiv4=
714573600yui_3_16_0_1_1490623332187_14775"><span id=3D"yiv4714573600yui_3_1=
6_0_1_1490623332187_6123"><br clear=3D"none"></span></div><div dir=3D"ltr" =
id=3D"yiv4714573600yui_3_16_0_1_1490623332187_11378"><span id=3D"yiv4714573=
600yui_3_16_0_1_1490623332187_6123">- the RSDP isn't updated to point to th=
e new RSDT and XSDT. <br clear=3D"none"></span></div><div dir=3D"ltr"><span=
 id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123"><br clear=3D"none"></s=
pan></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1490623332187_19=
955"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123">So when chai=
nload the OS, the original RSDT and XSDT are referenced from the RSDP.</spa=
n></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1490623332187_1477=
3"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123"><br clear=3D"n=
one"></span></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_14906233=
32187_14774"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123">I'm =
now manually doing the 'acpi [DSDT]' table load, then a 'lsacpi -2' to find=
 the new RSDT+XSDT addresses and updating the RSDP via two write_dword memo=
ry writes (though not doing checksum correction).</span></div><div dir=3D"l=
tr" id=3D"yiv4714573600yui_3_16_0_1_1490623332187_19956"><span id=3D"yiv471=
4573600yui_3_16_0_1_1490623332187_6123"><br clear=3D"none"></span></div><di=
v dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1490623332187_19957"><span id=
=3D"yiv4714573600yui_3_16_0_1_1490623332187_19924">Can a pach be made for g=
rub2 to correct this behaviour to be automated without such manual interven=
tion? </span></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1490623=
332187_19958"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187_6123"><br=
 clear=3D"none"></span></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0=
_1_1490623332187_19959"><span id=3D"yiv4714573600yui_3_16_0_1_1490623332187=
_6123">Thank you,</span></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_=
0_1_1490623332187_19960"><span id=3D"yiv4714573600yui_3_16_0_1_149062333218=
7_6123">Nando</span></div> <div class=3D"yiv4714573600qtdSeparateBR"><br cl=
ear=3D"none"><br clear=3D"none"></div><div class=3D"yiv4714573600yqt0760257=
824" id=3D"yiv4714573600yqt20242"><div class=3D"yiv4714573600yahoo_quoted" =
style=3D"display:block;"> <div style=3D"font-family:verdana, helvetica, san=
s-serif;font-size:13px;"> <div style=3D"font-family:HelveticaNeue, Helvetic=
a Neue, Helvetica, Arial, Lucida Grande, Sans-Serif;font-size:16px;"> <div =
dir=3D"ltr"><font size=3D"2" face=3D"Arial"> On Tuesday, 28 February 2017, =
5:21, Nando Eva &lt;nando4eva@ymail.com&gt; wrote:<br clear=3D"none"></font=
></div>  <br clear=3D"none"><br clear=3D"none"> <div class=3D"yiv4714573600=
y_msg_container"><div id=3D"yiv4714573600"><div><div style=3D"color:#000;ba=
ckground-color:#fff;font-family:verdana, helvetica, sans-serif;font-size:13=
px;"><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43246"><div dir=3D"=
ltr" id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43247"><div id=3D"yiv471=
4573600yui_3_16_0_1_1488217462159_66184">Vladimir 'phcoder' Serbinenko wrot=
e:</div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159_66186"><br clear=
=3D"none"></div></div><blockquote id=3D"yiv4714573600yui_3_16_0_1_148821746=
2159_43250" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex;">I reproduced the bug. I'm investigating<br id=3D"yiv4714573600yui=
_3_16_0_1_1488217462159_43251" clear=3D"none"></blockquote></div><div id=3D=
"yiv4714573600yui_3_16_0_1_1488217462159_43252"><div dir=3D"ltr" id=3D"yiv4=
714573600yui_3_16_0_1_1488217462159_43327">&gt;&gt; Apparently
 finish_boot_services rewrites acpi tables. It's possible to workaround=20
this, possibly by using acpi table protocol. &gt;&gt; But it's certainely n=
ot for
 2.02 at this point.</div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_=
1488217462159_45045"><br clear=3D"none"></div><div dir=3D"ltr" id=3D"yiv471=
4573600yui_3_16_0_1_1488217462159_58885">Thank you for investigating the is=
sue. Earlier I did a test to check to see if UEFI chainloading was altering=
 ACPI tables. I did this by:</div><div id=3D"yiv4714573600yui_3_16_0_1_1488=
217462159_43369"><br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43370" c=
lear=3D"none"></div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159_4337=
1">1. performing two grub2 "write_dword" console memory commands to enable =
ASPM in the ACPI FADT (FACP on my system) table as per <a rel=3D"nofollow" =
shape=3D"rect" id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43372" target=
=3D"_blank" href=3D"http://smackerelofopinion.blogspot.com.au/2011/03/makin=
g-sense-of-pcie-aspm.html">http://smackerelofopinion.blogspot.com.au/2011/0=
3/making-sense-of-pcie-aspm.html</a> <br id=3D"yiv4714573600yui_3_16_0_1_14=
88217462159_43373" clear=3D"none"></div><div id=3D"yiv4714573600yui_3_16_0_=
1_1488217462159_43374"><br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43=
375" clear=3D"none"></div><div id=3D"yiv4714573600yui_3_16_0_1_148821746215=
9_43376"><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1488217462159_468=
83">2. then chainloaded from Grub2 to windows: chainloader /efi/Microsoft/B=
oot/bootmgfw.efi</div></div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462=
159_43378"><br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43379" clear=
=3D"none"></div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159_43380">T=
he
 ASPM enabling change was there as found by using r-w everything and report=
ed by=20
'powercfg /energy', indicating the UEFI chainloading isn't, at least for
 ACPI FADT (FACP), altering the in-memory table.</div><div id=3D"yiv4714573=
600yui_3_16_0_1_1488217462159_60648"><br clear=3D"none"></div><div id=3D"yi=
v4714573600yui_3_16_0_1_1488217462159_60658">As the DSDT table is much larg=
er, I can't really write_dword it. Hence asking for some other memory loadi=
ng module.</div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159_62580"><=
br clear=3D"none"></div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_14=
88217462159_62622">As another lead, I found the mentioned finish_boot_servi=
ces routine in mm.c, quoted below. Would you mind pointing out which code i=
s rewriting the ACPI tables?</div><div dir=3D"ltr" id=3D"yiv4714573600yui_3=
_16_0_1_1488217462159_62624"><br clear=3D"none"></div><div dir=3D"ltr" id=
=3D"yiv4714573600yui_3_16_0_1_1488217462159_64351">Thank you,</div><div dir=
=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1488217462159_62626">Nando<br clea=
r=3D"none"></div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159_64410">=
<br clear=3D"none"></div><div id=3D"yiv4714573600yui_3_16_0_1_1488217462159=
_60660">---</div><div dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_148821746=
2159_60687">grub_err_t<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_608=
28" clear=3D"none">grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_=
size, void *outbuf,<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60829"=
 clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_efi_uintn_t *map_key,<br id=3D"yiv4=
714573600yui_3_16_0_1_1488217462159_60830" clear=3D"none">&nbsp;&nbsp;&nbsp=
; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; grub_efi_uintn_t *efi_desc_size,<br id=3D"yiv4714573600yui_3_16_0_1_14882=
17462159_60831" clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;=
&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_efi_uint32_t *efi_de=
sc_version)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60832" clear=
=3D"none">{<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60833" clear=
=3D"none">&nbsp; grub_efi_boot_services_t *b;<br id=3D"yiv4714573600yui_3_1=
6_0_1_1488217462159_60834" clear=3D"none">&nbsp; grub_efi_status_t status;<=
br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60835" clear=3D"none"><br =
id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60836" clear=3D"none">#if def=
ined (__i386__) || defined (__x86_64__)<br id=3D"yiv4714573600yui_3_16_0_1_=
1488217462159_60837" clear=3D"none">&nbsp; const grub_uint16_t apple[] =3D =
{ 'A', 'p', 'p', 'l', 'e' };<br id=3D"yiv4714573600yui_3_16_0_1_14882174621=
59_60838" clear=3D"none">&nbsp; int is_apple;<br id=3D"yiv4714573600yui_3_1=
6_0_1_1488217462159_60839" clear=3D"none"><br id=3D"yiv4714573600yui_3_16_0=
_1_1488217462159_60840" clear=3D"none">&nbsp; is_apple =3D (grub_memcmp (gr=
ub_efi_system_table-&gt;firmware_vendor,<br id=3D"yiv4714573600yui_3_16_0_1=
_1488217462159_60841" clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; =
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; apple, sizeof (apple)) =3D=3D 0);<br id=3D"=
yiv4714573600yui_3_16_0_1_1488217462159_60842" clear=3D"none">#endif<br id=
=3D"yiv4714573600yui_3_16_0_1_1488217462159_60843" clear=3D"none"><br id=3D=
"yiv4714573600yui_3_16_0_1_1488217462159_60844" clear=3D"none">&nbsp; while=
 (1)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60845" clear=3D"none"=
>&nbsp;&nbsp;&nbsp; {<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_6084=
6" clear=3D"none">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (grub_efi_get_memory_ma=
p (&amp;finish_mmap_size, finish_mmap_buf, &amp;finish_key,<br id=3D"yiv471=
4573600yui_3_16_0_1_1488217462159_60847" clear=3D"none">&nbsp;&nbsp;&nbsp; =
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; &amp;=
finish_desc_size, &amp;finish_desc_version) &lt; 0)<br id=3D"yiv4714573600y=
ui_3_16_0_1_1488217462159_60848" clear=3D"none">&nbsp;&nbsp;&nbsp; return g=
rub_error (GRUB_ERR_IO, "couldn't retrieve memory map");<br id=3D"yiv471457=
3600yui_3_16_0_1_1488217462159_60849" clear=3D"none"><br id=3D"yiv471457360=
0yui_3_16_0_1_1488217462159_60850" clear=3D"none">&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp; if (outbuf &amp;&amp; *outbuf_size &lt; finish_mmap_size)<br id=3D"yi=
v4714573600yui_3_16_0_1_1488217462159_60851" clear=3D"none">&nbsp;&nbsp;&nb=
sp; return grub_error (GRUB_ERR_IO, "memory map buffer is too small");<br i=
d=3D"yiv4714573600yui_3_16_0_1_1488217462159_60852" clear=3D"none"><br id=
=3D"yiv4714573600yui_3_16_0_1_1488217462159_60853" clear=3D"none">&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; finish_mmap_buf =3D grub_malloc (finish_mmap_size);<b=
r id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60854" clear=3D"none">&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp; if (!finish_mmap_buf)<br id=3D"yiv4714573600yui_3=
_16_0_1_1488217462159_60855" clear=3D"none">&nbsp;&nbsp;&nbsp; return grub_=
errno;<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60856" clear=3D"non=
e"><br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60857" clear=3D"none">=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (grub_efi_get_memory_map (&amp;finish_mma=
p_size, finish_mmap_buf, &amp;finish_key,<br id=3D"yiv4714573600yui_3_16_0_=
1_1488217462159_60858" clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;=
 &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; &amp;finish_desc_size, =
&amp;finish_desc_version) &lt;=3D 0)<br id=3D"yiv4714573600yui_3_16_0_1_148=
8217462159_60859" clear=3D"none">&nbsp;&nbsp;&nbsp; {<br id=3D"yiv471457360=
0yui_3_16_0_1_1488217462159_60860" clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp;=
 grub_free (finish_mmap_buf);<br id=3D"yiv4714573600yui_3_16_0_1_1488217462=
159_60861" clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp; return grub_error (GRUB=
_ERR_IO, "couldn't retrieve memory map");<br id=3D"yiv4714573600yui_3_16_0_=
1_1488217462159_60862" clear=3D"none">&nbsp;&nbsp;&nbsp; }<br id=3D"yiv4714=
573600yui_3_16_0_1_1488217462159_60863" clear=3D"none"><br id=3D"yiv4714573=
600yui_3_16_0_1_1488217462159_60864" clear=3D"none">&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; b =3D grub_efi_system_table-&gt;boot_services;<br id=3D"yiv47145736=
00yui_3_16_0_1_1488217462159_60865" clear=3D"none">&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; status =3D efi_call_2 (b-&gt;exit_boot_services, grub_efi_image_hand=
le,<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60866" clear=3D"none">=
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; finis=
h_key);<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60867" clear=3D"no=
ne">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (status =3D=3D GRUB_EFI_SUCCESS)<br i=
d=3D"yiv4714573600yui_3_16_0_1_1488217462159_60868" clear=3D"none">&nbsp;&n=
bsp;&nbsp; break;<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60869" c=
lear=3D"none"><br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60870" clea=
r=3D"none">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (status !=3D GRUB_EFI_INVALID_=
PARAMETER)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60871" clear=3D=
"none">&nbsp;&nbsp;&nbsp; {<br id=3D"yiv4714573600yui_3_16_0_1_148821746215=
9_60872" clear=3D"none">&nbsp;&nbsp;&nbsp; &nbsp; grub_free (finish_mmap_bu=
f);<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60873" clear=3D"none">=
&nbsp;&nbsp;&nbsp; &nbsp; return grub_error (GRUB_ERR_IO, "couldn't termina=
te EFI services");<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60874" =
clear=3D"none">&nbsp;&nbsp;&nbsp; }<br id=3D"yiv4714573600yui_3_16_0_1_1488=
217462159_60875" clear=3D"none"><br id=3D"yiv4714573600yui_3_16_0_1_1488217=
462159_60876" clear=3D"none">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (fini=
sh_mmap_buf);<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60877" clear=
=3D"none">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_printf ("Trying to terminate =
EFI services again\n");<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60=
878" clear=3D"none">&nbsp;&nbsp;&nbsp; }<br id=3D"yiv4714573600yui_3_16_0_1=
_1488217462159_60879" clear=3D"none">&nbsp; grub_efi_is_finished =3D 1;<br =
id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60880" clear=3D"none">&nbsp; =
if (outbuf_size)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60881" cl=
ear=3D"none">&nbsp;&nbsp;&nbsp; *outbuf_size =3D finish_mmap_size;<br id=3D=
"yiv4714573600yui_3_16_0_1_1488217462159_60882" clear=3D"none">&nbsp; if (o=
utbuf)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60883" clear=3D"non=
e">&nbsp;&nbsp;&nbsp; grub_memcpy (outbuf, finish_mmap_buf, finish_mmap_siz=
e);<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60884" clear=3D"none">=
&nbsp; if (map_key)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60885"=
 clear=3D"none">&nbsp;&nbsp;&nbsp; *map_key =3D finish_key;<br id=3D"yiv471=
4573600yui_3_16_0_1_1488217462159_60886" clear=3D"none">&nbsp; if (efi_desc=
_size)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60887" clear=3D"non=
e">&nbsp;&nbsp;&nbsp; *efi_desc_size =3D finish_desc_size;<br id=3D"yiv4714=
573600yui_3_16_0_1_1488217462159_60888" clear=3D"none">&nbsp; if (efi_desc_=
version)<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60889" clear=3D"n=
one">&nbsp;&nbsp;&nbsp; *efi_desc_version =3D finish_desc_version;<br id=3D=
"yiv4714573600yui_3_16_0_1_1488217462159_60890" clear=3D"none"><br id=3D"yi=
v4714573600yui_3_16_0_1_1488217462159_60891" clear=3D"none">#if defined (__=
i386__) || defined (__x86_64__)<br id=3D"yiv4714573600yui_3_16_0_1_14882174=
62159_60892" clear=3D"none">&nbsp; if (is_apple)<br id=3D"yiv4714573600yui_=
3_16_0_1_1488217462159_60893" clear=3D"none">&nbsp;&nbsp;&nbsp; stop_broadc=
om ();<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60894" clear=3D"non=
e">#endif<br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60895" clear=3D"=
none"><br id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60896" clear=3D"non=
e">&nbsp; return GRUB_ERR_NONE;<br id=3D"yiv4714573600yui_3_16_0_1_14882174=
62159_60897" clear=3D"none">}<br clear=3D"none"></div><div id=3D"yiv4714573=
600yui_3_16_0_1_1488217462159_60656"><br clear=3D"none"></div><div id=3D"yi=
v4714573600yui_3_16_0_1_1488217462159_60650"><br clear=3D"none"></div><div =
dir=3D"ltr" id=3D"yiv4714573600yui_3_16_0_1_1488217462159_60654">Nando</div=
></div> <div class=3D"yiv4714573600qtdSeparateBR"><br clear=3D"none"><br cl=
ear=3D"none"></div><div class=3D"yiv4714573600yqt3942021072" id=3D"yiv47145=
73600yqt83537"><div class=3D"yiv4714573600yahoo_quoted" style=3D"display:bl=
ock;"> <div style=3D"font-family:verdana, helvetica, sans-serif;font-size:1=
3px;"> <div style=3D"font-family:HelveticaNeue, Helvetica Neue, Helvetica, =
Arial, Lucida Grande, Sans-Serif;font-size:16px;"> <div dir=3D"ltr"><font s=
ize=3D"2" face=3D"Arial"> On Tuesday, 28 February 2017, 2:13, Nando Eva &lt=
;nando4eva@ymail.com&gt; wrote:<br clear=3D"none"></font></div>  <br clear=
=3D"none"><br clear=3D"none"> <div class=3D"yiv4714573600y_msg_container"><=
div id=3D"yiv4714573600"><div><div style=3D"color:#000;background-color:#ff=
f;font-family:verdana, helvetica, sans-serif;font-size:13px;"><pre id=3D"yi=
v4714573600yui_3_16_0_1_1488207280885_12820">Andrei Borzenkov wrote:<br cle=
ar=3D"none">&gt;&gt; That's more or less what grub tries to do. We cannot r=
eally overwrite
&gt;&gt; ACPI tables because they may be located in read-only memory, but i=
t
&gt;&gt; attempts to create EBDA and place new RSDP there and update EBDA
&gt;&gt; address as well as update RSDP pointer in EFI system table. I woul=
d
&gt;&gt; suggest trying to load something else (like Linux) and check wheth=
er
&gt;&gt; it sees new or old table.<br clear=3D"none"><br clear=3D"none">Thi=
s user had 'acpi' also fail to replace the FACS ACPI table on Linux:<br cle=
ar=3D"none"><a rel=3D"nofollow" shape=3D"rect" id=3D"yiv4714573600yui_3_16_=
0_1_1488207280885_21584" target=3D"_blank" href=3D"https://bbs.archlinux.or=
g/viewtopic.php?id=3D190258">https://bbs.archlinux.org/viewtopic.php?id=3D1=
90258</a> <br clear=3D"none"><br clear=3D"none">The DSDT I require is for W=
in10. Win10 has a registry override method to replace a DSDT but requires t=
est signing mode to do it, along with some app restrictions/incompatibiliti=
es. <br clear=3D"none"><br clear=3D"none">I require a pre-boot DSDT overrid=
e method to overcome Win10 test signing mode AND have my required DSDT tabl=
e loaded. Just need an in-memory DSDT subsitution tool to do it.  <br clear=
=3D"none"><br clear=3D"none">I have been able to accomplish this using MBR =
boot because the tools exist. For the more popular UEFI,I have yet to find =
a load-file-into-memory-location tool to make it possible. Only things are =
the multiboot file encapsulation, hexedit and write_dword. All not the righ=
t fit. <br clear=3D"none"><br clear=3D"none">Any chance the grub-devel team=
 can help out here with either a load-file-to-memory-location module/tool (=
where I need to find the address) or specifically one that does a in-memory=
 DSDT override by overwriting the existing table? Of course, ppl with read-=
only memory can't use it just like I imagine would be the case with the cur=
rent 'acpi' method. </pre><div class=3D"yiv4714573600yqt5563060710" id=3D"y=
iv4714573600yqtfd11123"><br clear=3D"none"><br clear=3D"none">Thank you,<br=
 clear=3D"none">Nando<br clear=3D"none"></div></div></div></div><br clear=
=3D"none"><br clear=3D"none"></div>  </div> </div>  </div></div></div></div=
></div><br clear=3D"none"><br clear=3D"none"></div>  </div> </div>  </div><=
/div></div></div></div><br><br></div>  </div> </div>  </div></div></body></=
html>
------=_Part_8322219_868332792.1490809510433--

