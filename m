Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iV4Gy-0006Wz-EF
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2019 20:50:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41763)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iV4Gr-0006UQ-6F
 for grub-devel@gnu.org; Wed, 13 Nov 2019 20:50:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iV4Gp-0001x7-J8
 for grub-devel@gnu.org; Wed, 13 Nov 2019 20:50:04 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535]:44173)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iV4Gp-0001v6-AG
 for grub-devel@gnu.org; Wed, 13 Nov 2019 20:50:03 -0500
Received: by mail-ed1-x535.google.com with SMTP id a67so3585734edf.11
 for <grub-devel@gnu.org>; Wed, 13 Nov 2019 17:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=cXEs2dBuHwNqtaJFi9H4Urn4b5JAd4uBPUgS9Ll68jE=;
 b=rPOU6/2BuR2DZOenJtMt/gZU+1N0Y0OZLNBP5ODNd9n6bIc0BdfmXKQc0sCgfhvjRC
 M1ycFRFhkFKVoUwURjECw5dqW/5dlDQKpaDZ+YURgS+ywNqc3nxyizOyQXcC8fzfgjT5
 zVLpA6TeRc0CIj9uwCtXWh+jsPHlfI2qee72gL+1WYIqIMx/CX7dGbLFnT6uw5M4wxBW
 GZ9xE1BEdWXxU7r0z4/dBcOi8p9dNsLHbFiOykAwV/hB7s5B8wbHtMbnyTg/6txnti4T
 /lJu2IjMNKqOYRSc30ryoKF0lW1MbNLakAnOj+KWseqFkIZdh6BH9/BN0l07DD/jRzqx
 ahuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=cXEs2dBuHwNqtaJFi9H4Urn4b5JAd4uBPUgS9Ll68jE=;
 b=ZvztMhwg5GVFgd0q35NWhJE7QesZasYIF4q5Uk+iRovyjy9XwPAjWe46zEJBctLX56
 91eht54dOeTmAjGExikiuOZn2LFpv7BH/noAHmQyK4Axz3Yz9zuOLbin6zZG0AoQn2Cp
 kw6n7OVCmMDt134zJBEqQksUrn9d9yj9jkS7t49J7uFmkyR6atRsW6EwIjptQUI0EVN5
 g62wo55T2JOhBOgARmLh1lo5+GRHejDSlHdW4ACrKbHKMTVHZyuAVKBR7LXyCijDYGKO
 7+OSTpu6iBHWBLxHsH3l1dnY98QLDS7MpOuP6zvTKfABcmHiB4BaB8tUAOAn3cY6ZPL7
 FV2A==
X-Gm-Message-State: APjAAAVBmRglyYGXVm55AShe+FgwMtA41TeLWeI0zTRCJIfB+7cgQgmP
 p7Gr01LeoHl4uy4Auzr78ylrQFKBm2p6vDyucalqVjxElC0=
X-Google-Smtp-Source: APXvYqzlSpS1t9hoCpMZm8JaSsoQC6yNwOTZeGPq9nsnxCS9HkolNxeH6cAQ3AIRBpuPXU9MAjPD/eePlk+Se4o7T1k=
X-Received: by 2002:a50:f403:: with SMTP id r3mr7046221edm.275.1573696201016; 
 Wed, 13 Nov 2019 17:50:01 -0800 (PST)
MIME-Version: 1.0
References: <3c882104-2e32-41a2-ee51-71c91a773d37@gmx.net>
In-Reply-To: <3c882104-2e32-41a2-ee51-71c91a773d37@gmx.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 13 Nov 2019 17:49:47 -0800
Message-ID: <CAEaD8JNSwbB-W+w=ug+PFqVs61ObNWXs68zLCbJ+1NP-63X_uA@mail.gmail.com>
Subject: Re: workaround for MS Windows' insanity (ignores partition types /
 hidden flag since 2018)
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000bc85f059744b305"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::535
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Nov 2019 01:50:07 -0000

--0000000000000bc85f059744b305
Content-Type: text/plain; charset="UTF-8"

On Wed, 13 Nov 2019, 17:12 Marcel Partap, <mpartap@gmx.net> wrote:

> Dear grub devs,
> as we have just last week released a hundred of our debian-based
> https://github.com/fsfw-dresden/usb-live-linux/ sticks .. and at the
> moment are rolling out a version for primary schools, I have stumbled over
> the pure stupidity that is Windows 10's handling of partitioned usb drives.
> As seems abundantly documented, windows changed its behaviour sometime last
> year and now blatantly ignores the hidden flag, displaying partitions
> regardless of type and prominently offering to format non-windows
> filesystems. I was somewhat shocked at this ridiculous demeanour.. After an
> hour of investigating this I found the very sole workaround was to set the
> partition type to 0 - empty/none. This was the only way to windows not show
> and offer to format partitions beyond the exchange FAT partition.
> Rejoicing, on restart I found out that grub would not proceed booting from
> a partition of type "empty". Now semantically, that is totally correct.
> However, in order to provide us with a coping mechanism for such live linux
> use scenarios, I propose to add a flag that overrides this code:
> >   static inline int
> >   grub_msdos_partition_is_empty (int type)
> >   {
> >     return (type == GRUB_PC_PARTITION_TYPE_NONE);
> >   }
> to allow booting from partitions of type 0 empty/none.
>
Type 0 means that entry is empty and changing this is to expose bunch of
garbage partition and this is behavior followed by other consumers like
Linux and BSD.
However we can assist you in finding a better solution. Did you already
consider alternative partition maps? I'd try msdos+gpt or msdos+BSD or
msdos+sunpc. Dinner other schemes might also work. Another workaround is to
put some fake FAT structures that will end up as showing as a FS. You can
even put some explanation files there

> This should cause less confusion to the hundreds of young students atm
> wondering about "what the hell is formatting" ..
>
> Best Regards,
> #marcel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000bc85f059744b305
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Wed, 13 Nov 2019, 17:12 Marcel Partap, &lt;<a href=
=3D"mailto:mpartap@gmx.net">mpartap@gmx.net</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">Dear grub devs,<br>
as we have just last week released a hundred of our debian-based <a href=3D=
"https://github.com/fsfw-dresden/usb-live-linux/" rel=3D"noreferrer norefer=
rer" target=3D"_blank">https://github.com/fsfw-dresden/usb-live-linux/</a> =
sticks .. and at the moment are rolling out a version for primary schools, =
I have stumbled over the pure stupidity that is Windows 10&#39;s handling o=
f partitioned usb drives. As seems abundantly documented, windows changed i=
ts behaviour sometime last year and now blatantly ignores the hidden flag, =
displaying partitions regardless of type and prominently offering to format=
 non-windows filesystems. I was somewhat shocked at this ridiculous demeano=
ur.. After an hour of investigating this I found the very sole workaround w=
as to set the partition type to 0 - empty/none. This was the only way to wi=
ndows not show and offer to format partitions beyond the exchange FAT parti=
tion. Rejoicing, on restart I found out that grub would not proceed booting=
 from a partition of type &quot;empty&quot;. Now semantically, that is tota=
lly correct. However, in order to provide us with a coping mechanism for su=
ch live linux use scenarios, I propose to add a flag that overrides this co=
de:<br>
&gt;=C2=A0 =C2=A0static inline int<br>
&gt;=C2=A0 =C2=A0grub_msdos_partition_is_empty (int type)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0return (type =3D=3D GRUB_PC_PARTITION_TYPE_NONE);<b=
r>
&gt;=C2=A0 =C2=A0}<br>
to allow booting from partitions of type 0 empty/none.<br></blockquote></di=
v></div><div dir=3D"auto">Type 0 means that entry is empty and changing thi=
s is to expose bunch of garbage partition and this is behavior followed by =
other consumers like Linux and BSD.=C2=A0</div><div dir=3D"auto">However we=
 can assist you in finding a better solution. Did you already consider alte=
rnative partition maps? I&#39;d try msdos+gpt or msdos+BSD or msdos+sunpc. =
Dinner other schemes might also work. Another workaround is to put some fak=
e FAT structures that will end up as showing as a FS. You can even put some=
 explanation files there</div><div dir=3D"auto"><div class=3D"gmail_quote">=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
This should cause less confusion to the hundreds of young students atm wond=
ering about &quot;what the hell is formatting&quot; ..<br>
<br>
Best Regards,<br>
#marcel<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000000bc85f059744b305--

