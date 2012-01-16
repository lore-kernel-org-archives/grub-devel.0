Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RmpvW-00086T-O8
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2012 12:00:58 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57759)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1RmpvK-0007jF-1B
	for Grub-devel@gnu.org; Mon, 16 Jan 2012 12:00:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1Rmpv9-0006S2-Ic
	for Grub-devel@gnu.org; Mon, 16 Jan 2012 12:00:45 -0500
Received: from mail-lpp01m010-f41.google.com ([209.85.215.41]:57778)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1Rmpv8-0006Rn-RY
	for Grub-devel@gnu.org; Mon, 16 Jan 2012 12:00:35 -0500
Received: by lagj5 with SMTP id j5so2035131lag.0
	for <Grub-devel@gnu.org>; Mon, 16 Jan 2012 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=nxiFtjM+zY7gTZbUClLbcFZqjmPwPttTUz3idmaDqVQ=;
	b=ml0eIDKv2fQQ5wld8e5CliV05ipcLxEno+zO+siv7sbLGFSylnUEpTLEul5rW4R26B
	mdz14gLVy1fBfDau8+l64HcxmunCUlNPv1YRa8X+X/2ImFIQmTzvaUTC7Tg1c8ix+V26
	CybcH6mHFMMsIIgcQpPG4eIMxvlu/EmCD9akY=
MIME-Version: 1.0
Received: by 10.152.147.103 with SMTP id tj7mr6574005lab.3.1326733233296; Mon,
	16 Jan 2012 09:00:33 -0800 (PST)
Received: by 10.152.102.146 with HTTP; Mon, 16 Jan 2012 09:00:33 -0800 (PST)
In-Reply-To: <CAHtC_A2ECTeerxvx1GqcJEa_XceBefqvpqSG7-eO5GjDfd_9hQ@mail.gmail.com>
References: <CAHtC_A36sRnXhkABQT+V0nEc3267gg916HOeVDp-8S+qCADa0g@mail.gmail.com>
	<4F143983.7030407@ubuntu.com>
	<CAHtC_A23KN_uOr5TeTkOdYLw-=Db8eXU5QH-tJ9H50_hhAKbFw@mail.gmail.com>
	<4F144662.6050400@gmail.com>
	<CAHtC_A2ECTeerxvx1GqcJEa_XceBefqvpqSG7-eO5GjDfd_9hQ@mail.gmail.com>
Date: Mon, 16 Jan 2012 18:00:33 +0100
Message-ID: <CAHtC_A3_PSwQqqnRYd4feNeTeZrB4Bj+AXc6rp03VJ43whwjMg@mail.gmail.com>
Subject: Re: Multiboot video mode request on EFI-gop
From: Thomas Nilsen <cumulusnimbus@gmail.com>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=e89a8f234d2b15164604b6a82720
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Cc: The development of GNU GRUB <Grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Jan 2012 17:00:56 -0000

--e89a8f234d2b15164604b6a82720
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Ahh,, I found it!

This thing passed me by. In the multiboot_info header i was using
vbe_modeinfo and got lfb from there..

I can see that a few bytes further into the array there is also a part

"
  multiboot_uint64_t framebuffer_addr;
  multiboot_uint32_t framebuffer_pitch;
  multiboot_uint32_t framebuffer_width;
  multiboot_uint32_t framebuffer_height;
  multiboot_uint8_t framebuffer_bpp;
"

that probably does what im asking for...

Trying it out now :)

2012/1/16 Thomas Nilsen <cumulusnimbus@gmail.com>

> Hi,
>
> Please enlighten me. Im not quite sure i understand. Do you mean the
> os/kernel gets information about both "vbe" and "generic video" by grub
> when booted?
>
> regards
> Thomas
>
>
> 2012/1/16 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>
>
>> On 16.01.2012 16:22, Thomas Nilsen wrote:
>>
>>> Hi,
>>>
>>> I think i might have explained myself incorrect.
>>>
>>> What i mean is:
>>>
>>> 1. Grub2 runs very well on BIOS & (U)EFI bios. Nice graphics as
>>> requested in gfxmode etc.
>>>
>>> 2. Grub2 loads multiboot kernel and gives it its requested videomode
>>> (from the videomode request part of multibootheader)
>>>
>>> 3. Grub2 does NOT load multiboot kernel and gives it its requested
>>> videomode. It seems to give it its mode, but the info is not right in t=
he
>>> multiboot parameters.. So the "kernel" cannot tell what mode it is, whe=
re
>>> its LFB is and bpp etc.
>>>
>>> Conclusion:
>>>
>>> So what i think is happening (not happening) is that when using GOP and
>>> not VBE (for bios) then the updating of the multibootparams are not han=
dled
>>> correctly.. It might be my mistake, but i cannot seem to get it working=
..
>>> (might be my code that is not right..)
>>>
>>>  Did you notice that the structure for the generic video is different
>> and pointed in another place than VBE one?
>>
>>> regards
>>> Thomas
>>>
>>> 2012/1/16 Phillip Susi <psusi@ubuntu.com <mailto:psusi@ubuntu.com>>
>>>
>>>
>>>    -----BEGIN PGP SIGNED MESSAGE-----
>>>    Hash: SHA1
>>>
>>>    On 1/16/2012 5:24 AM, Thomas Nilsen wrote:
>>>    > Im thinking since its the efi-gop driver/module that handles video
>>>    > mode on EFI boot this could probably be used when booting the same
>>>    > way that vbe module does the change before executing the kernel.
>>>
>>>    That's exactly what it is for.  Make sure you have that module loade=
d.
>>>
>>>    > Im interrested in contributing on fixing this if someone with some
>>>    > information can point me where to start off if someone knows whats
>>>    > missing, or maby what is going wrong. I will start doing some
>>>    > research aswell, but help is very much appreciated.
>>>
>>>    If the GOP module is loaded and you are not satisfied with the video
>>>    modes it provides, then AFAIK, you will need to either try a differe=
nt
>>>    motherboard ( that has a different EFI GOP implementation ) or get t=
he
>>>    specs for your video card and write your own EFI GOP driver.
>>>
>>>    -----BEGIN PGP SIGNATURE-----
>>>    Version: GnuPG v2.0.17 (MingW32)
>>>    Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/
>>>
>>>    iQEcBAEBAgAGBQJPFDmDAAoJEJrBOl**T6nu751w0IAK22Sr9ytvetkJRICpAI**LYXU
>>>    vR2nPYXb5J8wHoUY3ooCtartmWv1bI**s2TMcfjGWtwPyP0GCoJ/**kH2XK8ZFx3MsAD
>>>    uZGeKk5qP4x3XDEZvllreYm/tG1lv+**Uwh6Bv7BFTGPA10BFFOv/**5NRt0tn5RT3ke
>>>    jR2/Fx+RKZ+haw//**DhsC87RqhsQg53Wg3PnumpzWL9BU/**pH4iajsE3FE8kck3eHK
>>>    DUanFwDMIeu6e2+**xPrDtgNdBGZEC0eUzCf5AMZYInCPZ1**vJOYGrYGJaUBC6bD+wU
>>>    2eHED1LKZ3kanPNnsP79AdtmOwFrJ9**4QW80Cy/**hTqLk4bfPkRel9TKzDSJpeRWw=
=3D
>>>    =3DJ+5A
>>>    -----END PGP SIGNATURE-----
>>>
>>>
>>>
>>>
>>> ______________________________**_________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/**listinfo/grub-devel<https://lists.gnu.o=
rg/mailman/listinfo/grub-devel>
>>>
>>
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>

--e89a8f234d2b15164604b6a82720
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Ahh,, I found it!<br><br>This thing passed me by. In the multiboot_info hea=
der i was using vbe_modeinfo and got lfb from there..<br><br>I can see that=
 a few bytes further into the array there is also a part <br><br>&quot;<br>
=C2=A0 multiboot_uint64_t framebuffer_addr;<br>=C2=A0 multiboot_uint32_t fr=
amebuffer_pitch;<br>=C2=A0 multiboot_uint32_t framebuffer_width;<br>=C2=A0 =
multiboot_uint32_t framebuffer_height;<br>=C2=A0 multiboot_uint8_t framebuf=
fer_bpp;<br>&quot;<br>
<br>that probably does what im asking for...<br><br>Trying it out now :)<br=
><br><div class=3D"gmail_quote">2012/1/16 Thomas Nilsen <span dir=3D"ltr">&=
lt;<a href=3D"mailto:cumulusnimbus@gmail.com">cumulusnimbus@gmail.com</a>&g=
t;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">Hi,<br><br>Please enlighten me. Im not quite=
 sure i understand. Do you mean the os/kernel gets information about both &=
quot;vbe&quot; and &quot;generic video&quot; by grub when booted?<br>
<br>regards<span class=3D"HOEnZb"><font color=3D"#888888"><br>Thomas</font>=
</span><div class=3D"HOEnZb"><div class=3D"h5"><br><br><div class=3D"gmail_=
quote">
2012/1/16 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"l=
tr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmai=
l.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

<div>On 16.01.2012 16:22, Thomas Nilsen wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi,<br>
<br>
I think i might have explained myself incorrect.<br>
<br>
What i mean is:<br>
<br>
1. Grub2 runs very well on BIOS &amp; (U)EFI bios. Nice graphics as request=
ed in gfxmode etc.<br>
<br>
2. Grub2 loads multiboot kernel and gives it its requested videomode (from =
the videomode request part of multibootheader)<br>
<br>
3. Grub2 does NOT load multiboot kernel and gives it its requested videomod=
e. It seems to give it its mode, but the info is not right in the multiboot=
 parameters.. So the &quot;kernel&quot; cannot tell what mode it is, where =
its LFB is and bpp etc.<br>


<br>
Conclusion:<br>
<br>
So what i think is happening (not happening) is that when using GOP and not=
 VBE (for bios) then the updating of the multibootparams are not handled co=
rrectly.. It might be my mistake, but i cannot seem to get it working.. (mi=
ght be my code that is not right..)<br>


<br>
</blockquote></div>
Did you notice that the structure for the generic video is different and po=
inted in another place than VBE one?<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
regards<br>
Thomas<br>
<br>
2012/1/16 Phillip Susi &lt;<a href=3D"mailto:psusi@ubuntu.com" target=3D"_b=
lank">psusi@ubuntu.com</a> &lt;mailto:<a href=3D"mailto:psusi@ubuntu.com" t=
arget=3D"_blank">psusi@ubuntu.com</a>&gt;&gt;<div><div><br>
<br>
 =C2=A0 =C2=A0-----BEGIN PGP SIGNED MESSAGE-----<br>
 =C2=A0 =C2=A0Hash: SHA1<br>
<br>
 =C2=A0 =C2=A0On 1/16/2012 5:24 AM, Thomas Nilsen wrote:<br>
 =C2=A0 =C2=A0&gt; Im thinking since its the efi-gop driver/module that han=
dles video<br>
 =C2=A0 =C2=A0&gt; mode on EFI boot this could probably be used when bootin=
g the same<br>
 =C2=A0 =C2=A0&gt; way that vbe module does the change before executing the=
 kernel.<br>
<br>
 =C2=A0 =C2=A0That&#39;s exactly what it is for. =C2=A0Make sure you have t=
hat module loaded.<br>
<br>
 =C2=A0 =C2=A0&gt; Im interrested in contributing on fixing this if someone=
 with some<br>
 =C2=A0 =C2=A0&gt; information can point me where to start off if someone k=
nows whats<br>
 =C2=A0 =C2=A0&gt; missing, or maby what is going wrong. I will start doing=
 some<br>
 =C2=A0 =C2=A0&gt; research aswell, but help is very much appreciated.<br>
<br>
 =C2=A0 =C2=A0If the GOP module is loaded and you are not satisfied with th=
e video<br>
 =C2=A0 =C2=A0modes it provides, then AFAIK, you will need to either try a =
different<br>
 =C2=A0 =C2=A0motherboard ( that has a different EFI GOP implementation ) o=
r get the<br>
 =C2=A0 =C2=A0specs for your video card and write your own EFI GOP driver.<=
br>
<br>
 =C2=A0 =C2=A0-----BEGIN PGP SIGNATURE-----<br>
 =C2=A0 =C2=A0Version: GnuPG v2.0.17 (MingW32)<br>
 =C2=A0 =C2=A0Comment: Using GnuPG with Mozilla - <a href=3D"http://enigmai=
l.mozdev.org/" target=3D"_blank">http://enigmail.mozdev.org/</a><br>
<br>
 =C2=A0 =C2=A0iQEcBAEBAgAGBQJPFDmDAAoJEJrBOl<u></u>T6nu751w0IAK22Sr9ytvetkJ=
RICpAI<u></u>LYXU<br>
 =C2=A0 =C2=A0vR2nPYXb5J8wHoUY3ooCtartmWv1bI<u></u>s2TMcfjGWtwPyP0GCoJ/<u><=
/u>kH2XK8ZFx3MsAD<br>
 =C2=A0 =C2=A0uZGeKk5qP4x3XDEZvllreYm/tG1lv+<u></u>Uwh6Bv7BFTGPA10BFFOv/<u>=
</u>5NRt0tn5RT3ke<br>
 =C2=A0 =C2=A0jR2/Fx+RKZ+haw//<u></u>DhsC87RqhsQg53Wg3PnumpzWL9BU/<u></u>pH=
4iajsE3FE8kck3eHK<br>
 =C2=A0 =C2=A0DUanFwDMIeu6e2+<u></u>xPrDtgNdBGZEC0eUzCf5AMZYInCPZ1<u></u>vJ=
OYGrYGJaUBC6bD+wU<br>
 =C2=A0 =C2=A02eHED1LKZ3kanPNnsP79AdtmOwFrJ9<u></u>4QW80Cy/<u></u>hTqLk4bfP=
kRel9TKzDSJpeRWw=3D<br>
 =C2=A0 =C2=A0=3DJ+5A<br>
 =C2=A0 =C2=A0-----END PGP SIGNATURE-----<br>
<br>
<br>
<br>
<br></div></div>
______________________________<u></u>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><span><fon=
t color=3D"#888888"><br>
</font></span></blockquote><span><font color=3D"#888888">
<br>
<br>
-- <br>
Regards<br>
Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<br>
<br>
</font></span></blockquote></div><br>
</div></div></blockquote></div><br>

--e89a8f234d2b15164604b6a82720--

