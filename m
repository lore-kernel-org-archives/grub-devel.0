Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afrrZ-0001yP-8P
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 12:30:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrrT-0001xK-D7
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:30:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrrS-0002PG-4b
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:30:23 -0400
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:38751)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afrrR-0002P4-Ql
	for grub-devel@gnu.org; Tue, 15 Mar 2016 12:30:22 -0400
Received: by mail-wm0-x22c.google.com with SMTP id l68so34632426wml.1
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 09:30:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=FWR6amyP/nh2OrOU98D/qi42XeLyt9WxLEdG+zLMUyQ=;
	b=S2v5x/cTWgcECPeqthJ1Ds4AE0u8xmMgg92aWT1Fw8iF0gZnbPoyxLFd4Tl0t4jMFQ
	QW0z9bP0nSZEdXaG9dZdCVBhkLM1X+4mloxKALZFOW7XZyoYaHfumDTt9JyQFcwIk+MJ
	w1KzOE3cZdPlYbFi+5QES+Uin5Tg9WQl24BDPVkNq1ffebhItKtPTzumScw4nI1Ck433
	VL6+Omew4chf0hk/zHqBOy5PGJghDn1pzCUY3S2vK2JuIcaRuu2YIGnsD5A2fio1FSfe
	7vtNeMUYfC9CVv716my/twVTiq9GD2VPmGuTSnKceoWD1v71WI6pbnEkn01wBPrHtfK8
	WiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=FWR6amyP/nh2OrOU98D/qi42XeLyt9WxLEdG+zLMUyQ=;
	b=R00h+zmXZYVsnz3ClnQ3qRCo/BMPZV06GxqFGtWGHpsh7xxcsemwP6aC/5m2jVOfWR
	j/sQg6udBkH6FcaXKHEMcF77w5zZHhD3fx6znxYvD4Trswc8gkBS95nUQP5Sn6Xc/4zm
	wfMU3bEnkKD/SIbwb3Fr69VU6DeRHFSqCvhIY2lUVDvYEObt4S1ZO0xlkZ3iAoBYmEhv
	Pu6l6PTRF6myxA2B8pytQZNW1nRw/jMDELHd1Iq5w0tRJWmUDlXiyrLWHp9ADN09pW56
	KnEZvkQrE1DoUT1A25tuVmgcPfVUu+wTyS56yt6NlpUeeEpGXVCqzyhxGuYFmz1j4YvZ
	EbJA==
X-Gm-Message-State: AD7BkJLIwoUP7AC4gSypTMRrX8hAtbQ5clj5MRtQx1pvtHeOVo+gcUE/mn8vJ23NyDgfzSIuwi2Q+IEQM/86vg==
MIME-Version: 1.0
X-Received: by 10.194.60.20 with SMTP id d20mr34392743wjr.109.1458059421023;
	Tue, 15 Mar 2016 09:30:21 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Tue, 15 Mar 2016 09:30:20 -0700 (PDT)
In-Reply-To: <CAEaD8JOin-GSP8+kqC3bnS-_boKzvFgV-WoByLrkDOaeNThMGg@mail.gmail.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-6-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JOin-GSP8+kqC3bnS-_boKzvFgV-WoByLrkDOaeNThMGg@mail.gmail.com>
Date: Tue, 15 Mar 2016 17:30:20 +0100
Message-ID: <CAEaD8JPS9cbmmS+a0pjCMboGTd-jkwCZp59KYpnEhOgpGva6zw@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 4/4] multiboot2: Add support for relocatable
	images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=047d7b86c8dada058b052e18e997
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Tue, 15 Mar 2016 16:30:27 -0000

--047d7b86c8dada058b052e18e997
Content-Type: text/plain; charset=UTF-8

On Tuesday, March 15, 2016, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
wrote:

>
>> +           if (mld->relocatable)
>> +             err = grub_relocator_alloc_chunk_align
>> (grub_multiboot_relocator, &ch,
>> +                                                     mld->min_addr,
>> mld->max_addr - phdr(i)->p_memsz,
>> +                                                     phdr(i)->p_memsz,
>> mld->align ? mld->align : 1,
>> +                                                     mld->preference,
>> mld->avoid_efi_boot_services);
>> +           else
>> +             err = grub_relocator_alloc_chunk_addr
>> (grub_multiboot_relocator,
>> +                                                    &ch,
>> phdr(i)->p_paddr,
>> +                                                    phdr(i)->p_memsz);
>>
> I believe this is faulty if you have more than one PHDR. You load every
> PHDR individually to essentially random address. Pieces have no reasonable
> way to find each other. Moreover entry point calculation is also faulty.
> Imagine sth like this:
> PHDR 1M-2M
> PHDR 2M-5M
> Entry point 2.5M (in second PHDR)
> then if first PHDR is loaded to 1M and second to 10M then base and link
> addr are both 1M, so entry point will be calculated as 2.5M, which points
> to no segment. I see 2 solutions:
> 1) Look where entry falls in original layout, then adjust it in accordance
> with where this phdr will be loaded. This requires least efforts. Finding
> different PHDRs is still impossible but it will be possible in the future
> with relocations.
> 2) Allocate a buffer of size highest - lowest and load everything into
> this buffer keeping relative offsets. If we do this, then we need to
> document if it's required for boorloader to behave this way or not. If it
> is, we can in future provide a tag to say that image is fine with
> rearrangement of PHDR, if it ever becomes relevant (I heavily doubt it).
> I guess that xen is a single phdr image and so essentially any code will
> work with it.
> This problem appears in couple of other places, I'll skip commenting on
> them explicitly.
>
I take back the part "requires least effort" for solution 1. Solution 2 is
probably simpler and less error-prone as developper doesn't control if
binutils decode to put several phdrs.

> +  if (mld.relocatable)
>> +    {
>> +      if (mld.load_base_addr >= mld.link_base_addr)
>> +       grub_multiboot_payload_eip += mld.load_base_addr -
>> mld.link_base_addr;
>> +      else
>> +       grub_multiboot_payload_eip -= mld.link_base_addr -
>> mld.load_base_addr;
>> +    }
>>
> Both branches are mathematically equivalent. Any reason to have if at all?
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--047d7b86c8dada058b052e18e997
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Tuesday, March 15, 2016, Vladimir &#39;phcoder&#39; Serbinenko &=
lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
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
></blockquote><div>I take back the part &quot;requires least effort&quot; f=
or solution 1. Solution 2 is probably simpler and less error-prone as devel=
opper doesn&#39;t control if binutils decode to put several phdrs.=C2=A0</d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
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
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--047d7b86c8dada058b052e18e997--

