Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUqiJ-0000qI-8s
	for mharc-grub-devel@gnu.org; Sun, 14 Feb 2016 02:03:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60322)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUqiF-0000o7-7R
	for grub-devel@gnu.org; Sun, 14 Feb 2016 02:03:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUqiD-0003fO-HR
	for grub-devel@gnu.org; Sun, 14 Feb 2016 02:03:19 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:37678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUqiD-0003eH-6H
	for grub-devel@gnu.org; Sun, 14 Feb 2016 02:03:17 -0500
Received: by mail-wm0-x235.google.com with SMTP id g62so69901958wme.0
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 23:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=XB86tf8pEzWe+Mycm91kJcj00yKj7MyEFZHSp9/AUQs=;
	b=nwCsEkwBFxTe3LxiTKUpVT0Gtwwh4LCeFiPklCkD0MM9FXpegXiiuo08C+bYgeRJH9
	4rTdwdVdGF2j9UyXvNMNl0a/DDS50YpqK7ikulBMA++6TswM3VjwZHNTH0+W1F89qsIM
	BByEMsDTdKluYlHZOEcDQl2uoagUIiXpR2h/PAag/8nw6FPIgiPR+hqMhMD20LaW1gd5
	nFAll7Qq0O4ZwfNGion4JRUHSrPd0oLgBqxYa8pLG3oqL2oedmn4AvJX0LP+VmPIPaJc
	wj+jvxziH0a+1dFUZZxjYZdaRP4VVOed5F7W9976xQLxP4L76cim/nzt+OqMw4kgmQCk
	PTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=XB86tf8pEzWe+Mycm91kJcj00yKj7MyEFZHSp9/AUQs=;
	b=QMdjcThK0GIvd9Nwh/UBBu0AWOVDTIlMgNTZteK3ks3Kr9k7fiiLeItOZD70UvVfpH
	g0Lis+kptIYVxyUIJl5c23oO9Hm30BjKgNIfkMavhFN12+lsFcGJmlchAAXQR8r5G/YB
	TDdw5m43ieyguEAmfTxLLWU04+P3O3hf4eiJqenXjamuaOOA7c1Gg037uGezWOc2lqsW
	f1o13oQjt2AYFl2VMr+/Ns7alftSgLWXZ2aQfisfBM8cGe9E1g257P4PNPvpmWv7ObVQ
	8H9ON5YwuWZMvHwAtU4e/XbwFCIxQrJszEiKwhiLIRpfBIS2GY1NM2yIodtSxcGcSayA
	BFyw==
X-Gm-Message-State: AG10YOSwQHbceVHt5a9Cq+VmEJEholf+dl8mQelvVvvuDKrbGahiqcRqwuiaN8xxbGKNuZYnOcrg0R4LUEEtJg==
X-Received: by 10.194.121.136 with SMTP id lk8mr11169917wjb.92.1455433396170; 
	Sat, 13 Feb 2016 23:03:16 -0800 (PST)
MIME-Version: 1.0
References: <1455324637-45091-1-git-send-email-eric.snowberg@oracle.com>
	<CAEaD8JPFkXrZhYSHGpQh9400zRcged0_qS5kAqCG+PWm-Pz0Cg@mail.gmail.com>
	<064AE656-A5FA-41D8-B335-B69E396BAD46@oracle.com>
	<A6B83CCC-6A90-4ECF-B1E2-AFB1D3EDFF04@oracle.com>
In-Reply-To: <A6B83CCC-6A90-4ECF-B1E2-AFB1D3EDFF04@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 14 Feb 2016 07:03:06 +0000
Message-ID: <CAEaD8JODrmBnnumK-nGfu0gQ8Eas=KxFyy9Yh8xUTu31sEh-KA@mail.gmail.com>
Subject: Re: [PATCH] ieee1275: prevent buffer over-read
To: Eric Snowberg <eric.snowberg@oracle.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01227f4292b581052bb57e22
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Sun, 14 Feb 2016 07:03:21 -0000

--089e01227f4292b581052bb57e22
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sure, that works.

Le dim. 14 f=C3=A9vr. 2016 03:45, Eric Snowberg <eric.snowberg@oracle.com> =
a
=C3=A9crit :

>
> > On Feb 13, 2016, at 9:08 AM, Eric Snowberg <eric.snowberg@oracle.com>
> wrote:
> >
> >>
> >> On Feb 13, 2016, at 7:05 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >>
> >>
> >>
> >> Le sam. 13 f=C3=A9vr. 2016 01:51, Eric Snowberg <eric.snowberg@oracle.=
com>
> a =C3=A9crit :
> >> Prevent buffer over-read in grub_machine_mmap_iterate. This was
> >> causing phys_base from being calculated properly. This then
> >> caused the wrong value to be placed in ramdisk_image within
> >> struct linux_hdrs. Which prevented the ramdisk from loading on
> >> boot.
> >>
> >> Newer SPARC systems contain more than 8 available memory entries.
> >>
> >> For example on a T5-8 with 2TB of memory, the memory layout could
> >> look like this:
> >>
> >> T5-8 Memory
> >> reg                      00000000 30000000 0000003f b0000000
> >>                         00000800 00000000 00000040 00000000
> >>                         00001000 00000000 00000040 00000000
> >>                         00001800 00000000 00000040 00000000
> >>                         00002000 00000000 00000040 00000000
> >>                         00002800 00000000 00000040 00000000
> >>                         00003000 00000000 00000040 00000000
> >>                         00003800 00000000 00000040 00000000
> >> available                00003800 00000000 0000003f ffcae000
> >>                         00003000 00000000 00000040 00000000
> >>                         00002800 00000000 00000040 00000000
> >>                         00002000 00000000 00000040 00000000
> >>                         00001800 00000000 00000040 00000000
> >>                         00001000 00000000 00000040 00000000
> >>                         00000800 00000000 00000040 00000000
> >>                         00000000 70000000 0000003f 70000000
> >>                         00000000 6eef8000 00000000 00002000
> >>                         00000000 30400000 00000000 3eaf6000
> >> name                     memory
> >>
> >> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >> ---
> >> grub-core/kern/ieee1275/mmap.c |    5 ++++-
> >> 1 files changed, 4 insertions(+), 1 deletions(-)
> >>
> >> diff --git a/grub-core/kern/ieee1275/mmap.c
> b/grub-core/kern/ieee1275/mmap.c
> >> index 911bb00..8df4e9b 100644
> >> --- a/grub-core/kern/ieee1275/mmap.c
> >> +++ b/grub-core/kern/ieee1275/mmap.c
> >> @@ -25,7 +25,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook,
> void *hook_data)
> >> {
> >>   grub_ieee1275_phandle_t root;
> >>   grub_ieee1275_phandle_t memory;
> >> -  grub_uint32_t available[32];
> >> +  grub_uint32_t available[64];
> >> Please 512 at least so this can lands further down the road
> >
> > Ok, I=E2=80=99ll change the array to 512
>
> I tested this new patch out with 512, it doesn=E2=80=99t work well with s=
ome older
> OBP versions.  I get an error from OBP that I=E2=80=99ve never seen befor=
e.  I
> changed it to 128 and this seems to work.
>
> Would you accept 128 instead?  If so, I need to test it on some more
> equipment before sending out the updated patch.
>
> >
> >>   grub_ssize_t available_size;
> >>   grub_uint32_t address_cells =3D 1;
> >>   grub_uint32_t size_cells =3D 1;
> >> @@ -49,6 +49,9 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook,
> void *hook_data)
> >>                                          sizeof available,
> &available_size))
> >>     return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
> >>                       "couldn't examine /memory/available property");
> >> +  if (available_size > sizeof available)
> >> Brackets around available
> >> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
> >> +                       "/memory response buffer exceeded=E2=80=9D);
> >
> > And I=E2=80=99ll add the brackets and resubmit
> >
> >>
> >>   if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_ADDRESS_CELLS=
))
> >>     {
> >> --
> >> 1.7.1
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--089e01227f4292b581052bb57e22
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Sure, that works.</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0dim. 14 f=C3=A9vr. =
2016 03:45,=C2=A0Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.c=
om">eric.snowberg@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><br>
&gt; On Feb 13, 2016, at 9:08 AM, Eric Snowberg &lt;<a href=3D"mailto:eric.=
snowberg@oracle.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt; wro=
te:<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt; On Feb 13, 2016, at 7:05 AM, Vladimir &#39;phcoder&#39; Serbinenko=
 &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.c=
om</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Le sam. 13 f=C3=A9vr. 2016 01:51, Eric Snowberg &lt;<a href=3D"mai=
lto:eric.snowberg@oracle.com" target=3D"_blank">eric.snowberg@oracle.com</a=
>&gt; a =C3=A9crit :<br>
&gt;&gt; Prevent buffer over-read in grub_machine_mmap_iterate. This was<br=
>
&gt;&gt; causing phys_base from being calculated properly. This then<br>
&gt;&gt; caused the wrong value to be placed in ramdisk_image within<br>
&gt;&gt; struct linux_hdrs. Which prevented the ramdisk from loading on<br>
&gt;&gt; boot.<br>
&gt;&gt;<br>
&gt;&gt; Newer SPARC systems contain more than 8 available memory entries.<=
br>
&gt;&gt;<br>
&gt;&gt; For example on a T5-8 with 2TB of memory, the memory layout could<=
br>
&gt;&gt; look like this:<br>
&gt;&gt;<br>
&gt;&gt; T5-8 Memory<br>
&gt;&gt; reg=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 00000000 30000000 0000003f b0000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000000800 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000001000 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000001800 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000002000 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000002800 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000003000 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000003800 00000000 00000040 00000000<br>
&gt;&gt; available=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0=
0003800 00000000 0000003f ffcae000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000003000 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000002800 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000002000 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000001800 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000001000 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000000800 00000000 00000040 00000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000000000 70000000 0000003f 70000000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000000000 6eef8000 00000000 00002000<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A000000000 30400000 00000000 3eaf6000<br>
&gt;&gt; name=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0memory<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@o=
racle.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt; grub-core/kern/ieee1275/mmap.c |=C2=A0 =C2=A0 5 ++++-<br>
&gt;&gt; 1 files changed, 4 insertions(+), 1 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/kern/ieee1275/mmap.c b/grub-core/kern/ieee1=
275/mmap.c<br>
&gt;&gt; index 911bb00..8df4e9b 100644<br>
&gt;&gt; --- a/grub-core/kern/ieee1275/mmap.c<br>
&gt;&gt; +++ b/grub-core/kern/ieee1275/mmap.c<br>
&gt;&gt; @@ -25,7 +25,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t ho=
ok, void *hook_data)<br>
&gt;&gt; {<br>
&gt;&gt;=C2=A0 =C2=A0grub_ieee1275_phandle_t root;<br>
&gt;&gt;=C2=A0 =C2=A0grub_ieee1275_phandle_t memory;<br>
&gt;&gt; -=C2=A0 grub_uint32_t available[32];<br>
&gt;&gt; +=C2=A0 grub_uint32_t available[64];<br>
&gt;&gt; Please 512 at least so this can lands further down the road<br>
&gt;<br>
&gt; Ok, I=E2=80=99ll change the array to 512<br>
<br>
I tested this new patch out with 512, it doesn=E2=80=99t work well with som=
e older OBP versions.=C2=A0 I get an error from OBP that I=E2=80=99ve never=
 seen before.=C2=A0 I changed it to 128 and this seems to work.<br>
<br>
Would you accept 128 instead?=C2=A0 If so, I need to test it on some more e=
quipment before sending out the updated patch.<br>
<br>
&gt;<br>
&gt;&gt;=C2=A0 =C2=A0grub_ssize_t available_size;<br>
&gt;&gt;=C2=A0 =C2=A0grub_uint32_t address_cells =3D 1;<br>
&gt;&gt;=C2=A0 =C2=A0grub_uint32_t size_cells =3D 1;<br>
&gt;&gt; @@ -49,6 +49,9 @@ grub_machine_mmap_iterate (grub_memory_hook_t ho=
ok, void *hook_data)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 sizeof available, &amp;available_size))<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_UNKNOWN_DEVICE,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;couldn&#39;t examine /memory/available property&quot=
;);<br>
&gt;&gt; +=C2=A0 if (available_size &gt; sizeof available)<br>
&gt;&gt; Brackets around available<br>
&gt;&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0&quot;/memory response buffer exceeded=E2=80=9D);<br>
&gt;<br>
&gt; And I=E2=80=99ll add the brackets and resubmit<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN=
_ADDRESS_CELLS))<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; --<br>
&gt;&gt; 1.7.1<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
</blockquote></div>

--089e01227f4292b581052bb57e22--

