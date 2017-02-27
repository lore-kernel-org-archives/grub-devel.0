Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciPvq-0000SL-1k
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 13:21:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55856)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ciPvm-0000Ok-8Z
	for grub-devel@gnu.org; Mon, 27 Feb 2017 13:21:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ciPvh-0007U4-9A
	for grub-devel@gnu.org; Mon, 27 Feb 2017 13:21:54 -0500
Received: from nm12-vm5.bullet.mail.gq1.yahoo.com ([98.136.218.204]:40616)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ciPvg-0007Td-SV
	for grub-devel@gnu.org; Mon, 27 Feb 2017 13:21:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ymail.com; s=s2048;
	t=1488219707; bh=u/W9slC4c2wyzsTtI7yu8qTeWmOxPWI/HjpsGHCJ2oA=;
	h=Date:From:Reply-To:To:In-Reply-To:References:Subject:From:Subject;
	b=Ky/VB9Su9NOl3tZJV9NAUKJ2tAYDRhZuqnsTHukt+SaPE19e8N22yop7NmhbMdOKsB4CI+7Woi00dtwrRNtJb6eNEXZjQf1qdS3Q7ufgxR8+Rp0IGw27ytHv2+PLfQjpMqP9ZErKbVuO8xoxT0fuDDWJdXB513RF4IMpw71hzXtknMCs4BrntWVBkf68wsNIHzEDh/mdvt2xgBbDduWjYFQr5QLoj+XW+8KA/KdBCj0m3jgUzBA3doUhylnMLZRnIidxrQFhPoW1En9CsvcRPsJJF+NdeHuUaz2YoZ9NpzISkVJIEVcvKcQYsy1rP1Of1u0asUI0ZvhLYfCDOurLiQ==
Received: from [216.39.60.184] by nm12.bullet.mail.gq1.yahoo.com with NNFMP;
	27 Feb 2017 18:21:47 -0000
Received: from [98.137.12.221] by tm20.bullet.mail.gq1.yahoo.com with NNFMP;
	27 Feb 2017 18:21:47 -0000
Received: from [127.0.0.1] by omp1029.mail.gq1.yahoo.com with NNFMP;
	27 Feb 2017 18:21:47 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 484194.62993.bm@omp1029.mail.gq1.yahoo.com
X-YMail-OSG: kzhUDREVM1mOvE6tnm7zMCDlDT1jeDU7samWb86aM82PWz7vfFbGpzuyE34cU8Q
	GBptEf3Tg_OTkXW5i6FJforN4eAgj4fV.l6A6WSFfVmbsrIBpXUWDkaUhY9IJBKZucfR2cKsovbM
	GZdKu7LnUhd6rxomH54lj9ADD8A7KfABShGgKLbxYVoRXXB_lyZxDuBIbWAx77cUpAXizNptElZq
	P9t80mMhwsFVUqgh5Pjr_32cx5XAFWkNezO.iT4wXuo3ydhMExCh5XINVlozDa4_fgL6t0uMys0Z
	wO0Arhm5hD6EVwt0ne9aT8wcAdUW7yKK.6VYx7e0RfD0RYzJfNlL9U8t8PUJElaJSlO8Odo2YjQV
	vAmErgikNe.T3meRhyzYwR.oWLVwbrPipBmu1NM2mOEfWM7SDqQiDnF73ss4sx_neuKbJxDZattE
	6E8iTrgACSbkOWl8GgnsJYyLKX4zaPWUv..ZHAW2vmMXPOG6e_Zsu7VkqUIUs4p0V0VrtfcEqwE.
	UJ8i1mdoa.ZbimRkaV0lMSDAJ2dySvBZlV3KyJFFwT2pQX_.AjIQavLLO
Received: from jws300001.mail.gq1.yahoo.com by
	sendmailws121.mail.gq1.yahoo.com;
	Mon, 27 Feb 2017 18:21:47 +0000; 1488219707.002
Date: Mon, 27 Feb 2017 18:21:46 +0000 (UTC)
From: Nando Eva <nando4eva@ymail.com>
Reply-To: Nando Eva <nando4eva@ymail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <1893359760.2685777.1488219706759@mail.yahoo.com>
In-Reply-To: <144480689.2460565.1488208393781@mail.yahoo.com>
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
	<144480689.2460565.1488208393781@mail.yahoo.com>
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_2685776_724535270.1488219706756"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 98.136.218.204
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
X-List-Received-Date: Mon, 27 Feb 2017 18:21:56 -0000

------=_Part_2685776_724535270.1488219706756
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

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
------=_Part_2685776_724535270.1488219706756
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div style=3D"color:#000; background-color:#fff; f=
ont-family:verdana, helvetica, sans-serif;font-size:13px"><div id=3D"yui_3_=
16_0_1_1488217462159_43246"><div dir=3D"ltr" id=3D"yui_3_16_0_1_14882174621=
59_43247"><div id=3D"yui_3_16_0_1_1488217462159_66184">Vladimir 'phcoder' S=
erbinenko wrote:</div><div id=3D"yui_3_16_0_1_1488217462159_66186"><br></di=
v></div><blockquote style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex" id=3D"yui_3_16_0_1_1488217462159_43250">I reproduced the b=
ug. I'm investigating<br id=3D"yui_3_16_0_1_1488217462159_43251"></blockquo=
te></div><div id=3D"yui_3_16_0_1_1488217462159_43252"><div dir=3D"ltr" id=
=3D"yui_3_16_0_1_1488217462159_43327">&gt;&gt; Apparently
 finish_boot_services rewrites acpi tables. It's possible to workaround=20
this, possibly by using acpi table protocol. &gt;&gt; But it's certainely n=
ot for
 2.02 at this point.</div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1488217462159=
_45045"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1488217462159_58885">=
Thank you for investigating the issue. Earlier I did a test to check to see=
 if UEFI chainloading was altering ACPI tables. I did this by:</div><div id=
=3D"yui_3_16_0_1_1488217462159_43369"><br id=3D"yui_3_16_0_1_1488217462159_=
43370" clear=3D"none"></div><div id=3D"yui_3_16_0_1_1488217462159_43371">1.=
 performing two grub2 "write_dword" console memory commands to enable ASPM =
in the ACPI FADT (FACP on my system) table as per <a rel=3D"nofollow" shape=
=3D"rect" target=3D"_blank" href=3D"http://smackerelofopinion.blogspot.com.=
au/2011/03/making-sense-of-pcie-aspm.html" id=3D"yui_3_16_0_1_1488217462159=
_43372">http://smackerelofopinion.blogspot.com.au/2011/03/making-sense-of-p=
cie-aspm.html</a> <br id=3D"yui_3_16_0_1_1488217462159_43373" clear=3D"none=
"></div><div id=3D"yui_3_16_0_1_1488217462159_43374"><br id=3D"yui_3_16_0_1=
_1488217462159_43375" clear=3D"none"></div><div id=3D"yui_3_16_0_1_14882174=
62159_43376"><div dir=3D"ltr" id=3D"yui_3_16_0_1_1488217462159_46883">2. th=
en chainloaded from Grub2 to windows: chainloader /efi/Microsoft/Boot/bootm=
gfw.efi</div></div><div id=3D"yui_3_16_0_1_1488217462159_43378"><br id=3D"y=
ui_3_16_0_1_1488217462159_43379" clear=3D"none"></div><div id=3D"yui_3_16_0=
_1_1488217462159_43380">The
 ASPM enabling change was there as found by using r-w everything and report=
ed by=20
'powercfg /energy', indicating the UEFI chainloading isn't, at least for
 ACPI FADT (FACP), altering the in-memory table.</div><div id=3D"yui_3_16_0=
_1_1488217462159_60648"><br></div><div id=3D"yui_3_16_0_1_1488217462159_606=
58">As the DSDT table is much larger, I can't really write_dword it. Hence =
asking for some other memory loading module.</div><div id=3D"yui_3_16_0_1_1=
488217462159_62580"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_1_148821746=
2159_62622">As another lead, I found the mentioned finish_boot_services rou=
tine in mm.c, quoted below. Would you mind pointing out which code is rewri=
ting the ACPI tables?</div><div dir=3D"ltr" id=3D"yui_3_16_0_1_148821746215=
9_62624"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1488217462159_64351"=
>Thank you,</div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1488217462159_62626">N=
ando<br></div><div id=3D"yui_3_16_0_1_1488217462159_64410"><br></div><div i=
d=3D"yui_3_16_0_1_1488217462159_60660">---</div><div id=3D"yui_3_16_0_1_148=
8217462159_60687" dir=3D"ltr">grub_err_t<br id=3D"yui_3_16_0_1_148821746215=
9_60828">grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_size, void=
 *outbuf,<br id=3D"yui_3_16_0_1_1488217462159_60829">&nbsp;&nbsp;&nbsp; &nb=
sp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gru=
b_efi_uintn_t *map_key,<br id=3D"yui_3_16_0_1_1488217462159_60830">&nbsp;&n=
bsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; grub_efi_uintn_t *efi_desc_size,<br id=3D"yui_3_16_0_1_148821746=
2159_60831">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_efi_uint32_t *efi_desc_version)<br id=
=3D"yui_3_16_0_1_1488217462159_60832">{<br id=3D"yui_3_16_0_1_1488217462159=
_60833">&nbsp; grub_efi_boot_services_t *b;<br id=3D"yui_3_16_0_1_148821746=
2159_60834">&nbsp; grub_efi_status_t status;<br id=3D"yui_3_16_0_1_14882174=
62159_60835"><br id=3D"yui_3_16_0_1_1488217462159_60836">#if defined (__i38=
6__) || defined (__x86_64__)<br id=3D"yui_3_16_0_1_1488217462159_60837">&nb=
sp; const grub_uint16_t apple[] =3D { 'A', 'p', 'p', 'l', 'e' };<br id=3D"y=
ui_3_16_0_1_1488217462159_60838">&nbsp; int is_apple;<br id=3D"yui_3_16_0_1=
_1488217462159_60839"><br id=3D"yui_3_16_0_1_1488217462159_60840">&nbsp; is=
_apple =3D (grub_memcmp (grub_efi_system_table-&gt;firmware_vendor,<br id=
=3D"yui_3_16_0_1_1488217462159_60841">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;=
 &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; apple, sizeof (apple)) =3D=3D 0);<br id=3D=
"yui_3_16_0_1_1488217462159_60842">#endif<br id=3D"yui_3_16_0_1_14882174621=
59_60843"><br id=3D"yui_3_16_0_1_1488217462159_60844">&nbsp; while (1)<br i=
d=3D"yui_3_16_0_1_1488217462159_60845">&nbsp;&nbsp;&nbsp; {<br id=3D"yui_3_=
16_0_1_1488217462159_60846">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (grub_efi_get=
_memory_map (&amp;finish_mmap_size, finish_mmap_buf, &amp;finish_key,<br id=
=3D"yui_3_16_0_1_1488217462159_60847">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;=
 &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; &amp;finish_desc_size, =
&amp;finish_desc_version) &lt; 0)<br id=3D"yui_3_16_0_1_1488217462159_60848=
">&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_IO, "couldn't retrieve mem=
ory map");<br id=3D"yui_3_16_0_1_1488217462159_60849"><br id=3D"yui_3_16_0_=
1_1488217462159_60850">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (outbuf &amp;&amp;=
 *outbuf_size &lt; finish_mmap_size)<br id=3D"yui_3_16_0_1_1488217462159_60=
851">&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_IO, "memory map buffer =
is too small");<br id=3D"yui_3_16_0_1_1488217462159_60852"><br id=3D"yui_3_=
16_0_1_1488217462159_60853">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; finish_mmap_buf =
=3D grub_malloc (finish_mmap_size);<br id=3D"yui_3_16_0_1_1488217462159_608=
54">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!finish_mmap_buf)<br id=3D"yui_3_16_=
0_1_1488217462159_60855">&nbsp;&nbsp;&nbsp; return grub_errno;<br id=3D"yui=
_3_16_0_1_1488217462159_60856"><br id=3D"yui_3_16_0_1_1488217462159_60857">=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (grub_efi_get_memory_map (&amp;finish_mma=
p_size, finish_mmap_buf, &amp;finish_key,<br id=3D"yui_3_16_0_1_14882174621=
59_60858">&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&n=
bsp;&nbsp; &nbsp;&nbsp; &amp;finish_desc_size, &amp;finish_desc_version) &l=
t;=3D 0)<br id=3D"yui_3_16_0_1_1488217462159_60859">&nbsp;&nbsp;&nbsp; {<br=
 id=3D"yui_3_16_0_1_1488217462159_60860">&nbsp;&nbsp;&nbsp; &nbsp; grub_fre=
e (finish_mmap_buf);<br id=3D"yui_3_16_0_1_1488217462159_60861">&nbsp;&nbsp=
;&nbsp; &nbsp; return grub_error (GRUB_ERR_IO, "couldn't retrieve memory ma=
p");<br id=3D"yui_3_16_0_1_1488217462159_60862">&nbsp;&nbsp;&nbsp; }<br id=
=3D"yui_3_16_0_1_1488217462159_60863"><br id=3D"yui_3_16_0_1_1488217462159_=
60864">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; b =3D grub_efi_system_table-&gt;boot_=
services;<br id=3D"yui_3_16_0_1_1488217462159_60865">&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; status =3D efi_call_2 (b-&gt;exit_boot_services, grub_efi_image_ha=
ndle,<br id=3D"yui_3_16_0_1_1488217462159_60866">&nbsp;&nbsp;&nbsp; &nbsp;&=
nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; finish_key);<br id=3D"yui_3_16_=
0_1_1488217462159_60867">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (status =3D=3D G=
RUB_EFI_SUCCESS)<br id=3D"yui_3_16_0_1_1488217462159_60868">&nbsp;&nbsp;&nb=
sp; break;<br id=3D"yui_3_16_0_1_1488217462159_60869"><br id=3D"yui_3_16_0_=
1_1488217462159_60870">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (status !=3D GRUB_=
EFI_INVALID_PARAMETER)<br id=3D"yui_3_16_0_1_1488217462159_60871">&nbsp;&nb=
sp;&nbsp; {<br id=3D"yui_3_16_0_1_1488217462159_60872">&nbsp;&nbsp;&nbsp; &=
nbsp; grub_free (finish_mmap_buf);<br id=3D"yui_3_16_0_1_1488217462159_6087=
3">&nbsp;&nbsp;&nbsp; &nbsp; return grub_error (GRUB_ERR_IO, "couldn't term=
inate EFI services");<br id=3D"yui_3_16_0_1_1488217462159_60874">&nbsp;&nbs=
p;&nbsp; }<br id=3D"yui_3_16_0_1_1488217462159_60875"><br id=3D"yui_3_16_0_=
1_1488217462159_60876">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_free (finish_mma=
p_buf);<br id=3D"yui_3_16_0_1_1488217462159_60877">&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; grub_printf ("Trying to terminate EFI services again\n");<br id=3D"y=
ui_3_16_0_1_1488217462159_60878">&nbsp;&nbsp;&nbsp; }<br id=3D"yui_3_16_0_1=
_1488217462159_60879">&nbsp; grub_efi_is_finished =3D 1;<br id=3D"yui_3_16_=
0_1_1488217462159_60880">&nbsp; if (outbuf_size)<br id=3D"yui_3_16_0_1_1488=
217462159_60881">&nbsp;&nbsp;&nbsp; *outbuf_size =3D finish_mmap_size;<br i=
d=3D"yui_3_16_0_1_1488217462159_60882">&nbsp; if (outbuf)<br id=3D"yui_3_16=
_0_1_1488217462159_60883">&nbsp;&nbsp;&nbsp; grub_memcpy (outbuf, finish_mm=
ap_buf, finish_mmap_size);<br id=3D"yui_3_16_0_1_1488217462159_60884">&nbsp=
; if (map_key)<br id=3D"yui_3_16_0_1_1488217462159_60885">&nbsp;&nbsp;&nbsp=
; *map_key =3D finish_key;<br id=3D"yui_3_16_0_1_1488217462159_60886">&nbsp=
; if (efi_desc_size)<br id=3D"yui_3_16_0_1_1488217462159_60887">&nbsp;&nbsp=
;&nbsp; *efi_desc_size =3D finish_desc_size;<br id=3D"yui_3_16_0_1_14882174=
62159_60888">&nbsp; if (efi_desc_version)<br id=3D"yui_3_16_0_1_14882174621=
59_60889">&nbsp;&nbsp;&nbsp; *efi_desc_version =3D finish_desc_version;<br =
id=3D"yui_3_16_0_1_1488217462159_60890"><br id=3D"yui_3_16_0_1_148821746215=
9_60891">#if defined (__i386__) || defined (__x86_64__)<br id=3D"yui_3_16_0=
_1_1488217462159_60892">&nbsp; if (is_apple)<br id=3D"yui_3_16_0_1_14882174=
62159_60893">&nbsp;&nbsp;&nbsp; stop_broadcom ();<br id=3D"yui_3_16_0_1_148=
8217462159_60894">#endif<br id=3D"yui_3_16_0_1_1488217462159_60895"><br id=
=3D"yui_3_16_0_1_1488217462159_60896">&nbsp; return GRUB_ERR_NONE;<br id=3D=
"yui_3_16_0_1_1488217462159_60897">}<br></div><div id=3D"yui_3_16_0_1_14882=
17462159_60656"><br></div><div id=3D"yui_3_16_0_1_1488217462159_60650"><br>=
</div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1488217462159_60654">Nando</div><=
/div> <div class=3D"qtdSeparateBR"><br><br></div><div class=3D"yahoo_quoted=
" style=3D"display: block;"> <div style=3D"font-family: verdana, helvetica,=
 sans-serif; font-size: 13px;"> <div style=3D"font-family: HelveticaNeue, H=
elvetica Neue, Helvetica, Arial, Lucida Grande, Sans-Serif; font-size: 16px=
;"> <div dir=3D"ltr"><font size=3D"2" face=3D"Arial"> On Tuesday, 28 Februa=
ry 2017, 2:13, Nando Eva &lt;nando4eva@ymail.com&gt; wrote:<br></font></div=
>  <br><br> <div class=3D"y_msg_container"><div id=3D"yiv6426543604"><div><=
div style=3D"color:#000;background-color:#fff;font-family:verdana, helvetic=
a, sans-serif;font-size:13px;"><pre id=3D"yiv6426543604yui_3_16_0_1_1488207=
280885_12820">Andrei Borzenkov wrote:<br clear=3D"none">&gt;&gt; That's mor=
e or less what grub tries to do. We cannot really overwrite
&gt;&gt; ACPI tables because they may be located in read-only memory, but i=
t
&gt;&gt; attempts to create EBDA and place new RSDP there and update EBDA
&gt;&gt; address as well as update RSDP pointer in EFI system table. I woul=
d
&gt;&gt; suggest trying to load something else (like Linux) and check wheth=
er
&gt;&gt; it sees new or old table.<br clear=3D"none"><br clear=3D"none">Thi=
s user had 'acpi' also fail to replace the FACS ACPI table on Linux:<br cle=
ar=3D"none"><a rel=3D"nofollow" shape=3D"rect" id=3D"yiv6426543604yui_3_16_=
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
rent 'acpi' method. <div class=3D"yiv6426543604yqt5563060710" id=3D"yiv6426=
543604yqtfd11123"><br clear=3D"none"><br clear=3D"none">Thank you,<br clear=
=3D"none">Nando<br clear=3D"none"></div></pre></div></div></div><br><br></d=
iv>  </div> </div>  </div></div></body></html>
------=_Part_2685776_724535270.1488219706756--

