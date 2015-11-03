Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztf6o-0002ZZ-GL
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 12:10:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztf6l-0002WM-UX
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:10:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztf6h-0003Ds-Hz
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:10:55 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:36265)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztf6h-0003Dm-8v
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:10:51 -0500
Received: by wmec75 with SMTP id c75so92257554wme.1
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 09:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=ILYVsYIRn6Dx36d/SFKrQ79VpLLBhOiaIa7W8yhQmaE=;
	b=jmoY0+0xIZ0JWeMMDOk+fkhX3IBvCA76OFUpM6cyQpPWJavfi3xPWG017VoHvWwKdx
	SuXtxEkLzfll/A8pkh4qA0QGQKqio/H21U/6TR8FlSAD7T6s5TUypnjo5GOf3/7k14qN
	Ot5Jhd08o9I0kVJzIwvydt8ym7bT+W3dFNklIV6p4O1ssw5p0j0OMIUOlKvfAqhI1E0o
	EIlvd3zgSak1kWvPfoVANpB/OBsjqHokxjdbNcdSwv3Wun7wd63+NjIBzyrJRXupRZDh
	/6F0Tt19i6qqXBjjUeOqDo7Df5Se9kjMfIoYIRp2g2d0zov2NA825Pp/Xfphuy4CAZbw
	2y2g==
MIME-Version: 1.0
X-Received: by 10.28.91.72 with SMTP id p69mr21679186wmb.49.1446570650638;
	Tue, 03 Nov 2015 09:10:50 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 09:10:49 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 09:10:49 -0800 (PST)
In-Reply-To: <5638E9F5.3030403@gmail.com>
References: <56362757.3070801@gmail.com>
	<CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
	<5638E9F5.3030403@gmail.com>
Date: Tue, 3 Nov 2015 18:10:49 +0100
Message-ID: <CAEaD8JMps4EEVvHoxE+gU0CnnNOiQfaeuXK_j+BpUtwLR8uM6A@mail.gmail.com>
Subject: Re: Dell Dimension 8300 reboots when grub2 cbfs module is loaded
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114435b0c61e310523a5f9af
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Tue, 03 Nov 2015 17:10:57 -0000

--001a114435b0c61e310523a5f9af
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Which platform is it? i386-pc, i386-efi or x86_64-efi? The behavior is
actually will defined, just different between cpu modes
Le 3 nov. 2015 6:08 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cr=
it :

> 03.11.2015 19:28, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
>> The code itself looks good but I'd like more details. Reading 0xffffffff
>> shouldn't cause reboot. Why does it?
>>
>
> That I do not know nor do I have access to system in question myself. I
> sent user patch that modified validate_header to do each comparison as
> individual statement and did line by line debug print (fortunately it was
> possible to connect serial port and capture output) and the last line
> printed was immediately before the very first
>
> head->magic =3D=3D grub_cpu_to_be32_compile_time (CBFS_HEADER_MAGIC
>
> I suppose reading *one* byte from 0xffffffff should not cause issues but
> here we are reading 4 bytes which are beyond 0xffffffff. Who knows what
> memory controller in this system does in this case.
>
> Le 1 nov. 2015 3:53 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9=
crit :
>>
>> I was debugging problem reported by user on Dell Dimension 8300 - it
>>> rebooted when doing "ls -l". It turned out, the problem was triggered b=
y
>>> loading cbfs which probed for header. System has 2GB memory, and attemp=
t
>>> to
>>> read from address 0xffffffff caused instant reboot. 0xffffffff was
>>> returned
>>> by read from non-existing address 0xfffffffc.
>>>
>>> The proof of concept patch below avoids it, but I wonder what the prope=
r
>>> fix is.
>>>
>>> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
>>> index a34eb88..a5a2fde 100644
>>> --- a/grub-core/fs/cbfs.c
>>> +++ b/grub-core/fs/cbfs.c
>>> @@ -344,8 +344,9 @@ init_cbfsdisk (void)
>>>
>>>     ptr =3D *(grub_uint32_t *) 0xfffffffc;
>>>     head =3D (struct cbfs_header *) (grub_addr_t) ptr;
>>> +  grub_dprintf ("cbfs", "head=3D%p\n", head);
>>>
>>> -  if (!validate_head (head))
>>> +  if (0xffffffff - ptr < sizeof (*head) || !validate_head (head))
>>>       return;
>>>
>>>     cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (head->romsize),
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114435b0c61e310523a5f9af
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Which platform is it? i386-pc, i386-efi or x86_64-efi? The b=
ehavior is actually will defined, just different between cpu modes</p>
<div class=3D"gmail_quote">Le=C2=A03 nov. 2015 6:08 PM, &quot;Andrei Borzen=
kov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a=
>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">03.11.2015 19:28, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
The code itself looks good but I&#39;d like more details. Reading 0xfffffff=
f<br>
shouldn&#39;t cause reboot. Why does it?<br>
</blockquote>
<br>
That I do not know nor do I have access to system in question myself. I sen=
t user patch that modified validate_header to do each comparison as individ=
ual statement and did line by line debug print (fortunately it was possible=
 to connect serial port and capture output) and the last line printed was i=
mmediately before the very first<br>
<br>
head-&gt;magic =3D=3D grub_cpu_to_be32_compile_time (CBFS_HEADER_MAGIC<br>
<br>
I suppose reading *one* byte from 0xffffffff should not cause issues but he=
re we are reading 4 bytes which are beyond 0xffffffff. Who knows what memor=
y controller in this system does in this case.<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Le 1 nov. 2015 3:53 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto:=
arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; a =C3=A9=
crit :<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
I was debugging problem reported by user on Dell Dimension 8300 - it<br>
rebooted when doing &quot;ls -l&quot;. It turned out, the problem was trigg=
ered by<br>
loading cbfs which probed for header. System has 2GB memory, and attempt to=
<br>
read from address 0xffffffff caused instant reboot. 0xffffffff was returned=
<br>
by read from non-existing address 0xfffffffc.<br>
<br>
The proof of concept patch below avoids it, but I wonder what the proper<br=
>
fix is.<br>
<br>
diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c<br>
index a34eb88..a5a2fde 100644<br>
--- a/grub-core/fs/cbfs.c<br>
+++ b/grub-core/fs/cbfs.c<br>
@@ -344,8 +344,9 @@ init_cbfsdisk (void)<br>
<br>
=C2=A0 =C2=A0 ptr =3D *(grub_uint32_t *) 0xfffffffc;<br>
=C2=A0 =C2=A0 head =3D (struct cbfs_header *) (grub_addr_t) ptr;<br>
+=C2=A0 grub_dprintf (&quot;cbfs&quot;, &quot;head=3D%p\n&quot;, head);<br>
<br>
-=C2=A0 if (!validate_head (head))<br>
+=C2=A0 if (0xffffffff - ptr &lt; sizeof (*head) || !validate_head (head))<=
br>
=C2=A0 =C2=A0 =C2=A0 return;<br>
<br>
=C2=A0 =C2=A0 cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (head-&gt;romsiz=
e),<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114435b0c61e310523a5f9af--

