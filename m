Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afrp9-0001Fd-CD
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 12:27:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35650)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrp5-0001EW-QO
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:27:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrp4-00017D-GR
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:27:55 -0400
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:38365)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrp4-00016z-68
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:27:54 -0400
Received: by mail-wm0-x22b.google.com with SMTP id l68so34530721wml.1
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 09:27:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=n3VPUwVTed/oqCxikRwuB/nI+iK1Y5CfnUT96tdVWgU=;
	b=yg5hxYVtGXvBI6rObxtRR8zflTRFyvKn4hm6ZEgcLK3tyFHCo658pOAJwBR9LcWLut
	B+BAGlWrv9F+Fw3vajIEi4o2QwCnY4ZStLmIwCvb9uSH2kQucks0xb/isurJs/n2ScWS
	6WLk/UcwHrDaSEgXcm0/TW54O6d8FfXUQQ9POOJNYiuwI7b+ycaZGZxCH9wLCHdLN+lJ
	8urWwEMpGEy088uRB9EOBm5i946/Mmahgr1vUVUrAyrIPKog69mmhSWJeE203lqtOb58
	9gbSQ73EBWJLZYbkm2PKSP91X7OD03V1sHgafbmLboWEuiQEOE+jCRPWVNwrFbJn7Ipo
	GENA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=n3VPUwVTed/oqCxikRwuB/nI+iK1Y5CfnUT96tdVWgU=;
	b=QSAA3EnsMcuXeXoSOE1NIarWfJjtnnlnfp0JwS+ud8/8E4ih8xY5XtHrhisdBijSpX
	sR+gQ/lCvznrif/wt83iOLf1jzZTFYXqblGor9PKZvWlBg7a3va2p6LB+zh013gouDLv
	3kut48Bv+Jcp41uoFwL6YnGkGgdbhgy6CEQQEIVbzs0tr/r8Z8LwcQXruAtRivw+lGsu
	wum8d+DRXYD/2+sqDgCQ8TY8U+TAk9NPUhFu4iphKefBNfhX9S/vlG/lzOc8tY3s4svz
	90LRXtsirfSrKjQYMksNsqJcohSy/iVi8qWeFiVpCo4pBQDm6qWhsPjmiD6RP8VQUOqP
	D8hw==
X-Gm-Message-State: AD7BkJKMO3MXgu/JvVlkPHZw087PoJ/Et3mo9kzGY4fhAczOS1cKBeU632hpMA+ucgHQa3QtHsXB9SvHO/w6vw==
MIME-Version: 1.0
X-Received: by 10.28.113.155 with SMTP id d27mr26105857wmi.67.1458059273497;
	Tue, 15 Mar 2016 09:27:53 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Tue, 15 Mar 2016 09:27:53 -0700 (PDT)
In-Reply-To: <1458055562-24950-6-git-send-email-daniel.kiper@oracle.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-6-git-send-email-daniel.kiper@oracle.com>
Date: Tue, 15 Mar 2016 17:27:53 +0100
Message-ID: <CAEaD8JOin-GSP8+kqC3bnS-_boKzvFgV-WoByLrkDOaeNThMGg@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 4/4] multiboot2: Add support for relocatable
	images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a1147cd9c0ef4e7052e18e1b7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Tue, 15 Mar 2016 16:27:57 -0000

--001a1147cd9c0ef4e7052e18e1b7
Content-Type: text/plain; charset=UTF-8

>
>
> +           if (mld->relocatable)
> +             err = grub_relocator_alloc_chunk_align
> (grub_multiboot_relocator, &ch,
> +                                                     mld->min_addr,
> mld->max_addr - phdr(i)->p_memsz,
> +                                                     phdr(i)->p_memsz,
> mld->align ? mld->align : 1,
> +                                                     mld->preference,
> mld->avoid_efi_boot_services);
> +           else
> +             err = grub_relocator_alloc_chunk_addr
> (grub_multiboot_relocator,
> +                                                    &ch, phdr(i)->p_paddr,
> +                                                    phdr(i)->p_memsz);
>
I believe this is faulty if you have more than one PHDR. You load every
PHDR individually to essentially random address. Pieces have no reasonable
way to find each other. Moreover entry point calculation is also faulty.
Imagine sth like this:
PHDR 1M-2M
PHDR 2M-5M
Entry point 2.5M (in second PHDR)
then if first PHDR is loaded to 1M and second to 10M then base and link
addr are both 1M, so entry point will be calculated as 2.5M, which points
to no segment. I see 2 solutions:
1) Look where entry falls in original layout, then adjust it in accordance
with where this phdr will be loaded. This requires least efforts. Finding
different PHDRs is still impossible but it will be possible in the future
with relocations.
2) Allocate a buffer of size highest - lowest and load everything into this
buffer keeping relative offsets. If we do this, then we need to document if
it's required for boorloader to behave this way or not. If it is, we can in
future provide a tag to say that image is fine with rearrangement of PHDR,
if it ever becomes relevant (I heavily doubt it).
I guess that xen is a single phdr image and so essentially any code will
work with it.
This problem appears in couple of other places, I'll skip commenting on
them explicitly.

> +  if (mld.relocatable)
> +    {
> +      if (mld.load_base_addr >= mld.link_base_addr)
> +       grub_multiboot_payload_eip += mld.load_base_addr -
> mld.link_base_addr;
> +      else
> +       grub_multiboot_payload_eip -= mld.link_base_addr -
> mld.load_base_addr;
> +    }
>
Both branches are mathematically equivalent. Any reason to have if at all?


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1147cd9c0ef4e7052e18e1b7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (mld-&gt;relocatable)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_all=
oc_chunk_align (grub_multiboot_relocator, &amp;ch,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mld-&gt;min_addr, mld-&gt;max_addr=
 - phdr(i)-&gt;p_memsz,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0phdr(i)-&gt;p_memsz, mld-&gt;align=
 ? mld-&gt;align : 1,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mld-&gt;preference, mld-&gt;avoid_=
efi_boot_services);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_relocator_all=
oc_chunk_addr (grub_multiboot_relocator,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;ch, phdr(i)-&gt;p_paddr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr(i)-&gt;p_memsz);<br></blockquote><d=
iv>I believe this is faulty if you have more than one PHDR. You load every =
PHDR individually to essentially random address. Pieces have no reasonable =
way to find each other. Moreover entry point calculation is also faulty. Im=
agine sth like this:</div><div>PHDR 1M-2M</div><div>PHDR 2M-5M</div><div>En=
try point 2.5M (in second PHDR)</div><div>then if first PHDR is loaded to 1=
M and second to 10M then base and link addr are both 1M, so entry point wil=
l be calculated as 2.5M, which points to no segment. I see 2 solutions:</di=
v><div>1) Look where entry falls in original layout, then adjust it in acco=
rdance with where this phdr will be loaded. This requires least efforts. Fi=
nding different PHDRs is still impossible but it will be possible in the fu=
ture with relocations.</div><div>2) Allocate a buffer of size highest - low=
est and load everything into this buffer keeping relative offsets. If we do=
 this, then we need to document if it&#39;s required for boorloader to beha=
ve this way or not. If it is, we can in future provide a tag to say that im=
age is fine with rearrangement of PHDR, if it ever becomes relevant (I heav=
ily doubt it).</div><div>I guess that xen is a single phdr image and so ess=
entially any code will work with it.=C2=A0</div><div>This problem appears i=
n couple of other places, I&#39;ll skip commenting on them explicitly.</div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
+=C2=A0 if (mld.relocatable)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (mld.load_base_addr &gt;=3D mld.link_base_addr)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip +=3D mld.load_base_a=
ddr - mld.link_base_addr;<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip -=3D mld.link_base_a=
ddr - mld.load_base_addr;<br>
+=C2=A0 =C2=A0 }<br></blockquote><div>Both branches are mathematically equi=
valent. Any reason to have if at all?=C2=A0</div><br><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>

--001a1147cd9c0ef4e7052e18e1b7--

