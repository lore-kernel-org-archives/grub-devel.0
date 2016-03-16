Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag8ty-0004E0-7E
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 06:42:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8ts-00042n-08
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:42:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8tq-0008Bd-JA
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:41:59 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:38245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8tq-0008BL-8o
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:41:58 -0400
Received: by mail-wm0-x229.google.com with SMTP id l68so65845004wml.1
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 03:41:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=r8Eu54NZL4oKcqLUwq1VPzvurvIN/VElK6/zU9aS+98=;
	b=kcuntYpZyWAQcUL24aFpeqigX+PU9PHuxZrBBb+5V/iBwkxi/wPhdTDt1KT6bD2qDq
	qZue+WYfPXY3eArSfla5k5NJcc4xPVenObtlCjJrlYc+Ve9AP2YuDaaHccfqMmUSZXeH
	owRF3lIVVgZZ4jnACVKqID/l3OjW0XhELtbAbB7vFQ0k4/q0UB1c7qZI5XoI0mp4wL+C
	iA/RqrQKhcAZdDTMn6B8W7lMOsmoknfK6U6Hl1MpK61X2J6T2D2U3aJ/pEfIwgr4hbpu
	o590WO/SOR/3nRvmAGJ8+CycIqAvyYuhln6bhpndytCIcJQ8X4vFHxGATKuBgCG3aShU
	jtWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=r8Eu54NZL4oKcqLUwq1VPzvurvIN/VElK6/zU9aS+98=;
	b=ZWxaSBsEBvoBewIYAv9fwLEAEJlFYVCaW7VIFXoGJeK2OMg40LPRL5rTATaSMAAz3q
	GJur+ngH6gL1ahv6soMEyzaDlem7onwM6En5X3X43DzT1X9elqHIPf2ITH4PeASPuHRb
	cyI4JSdzlntuQmTEz2vOUXnp0lGlu1SVll1OippbqgWhwMfCsXEpDSjC4fn+w0oXhg+9
	CdWRcvPY2TvXUaFRnH0UIm25f0afHGPJx4VTwa4k8z9q12arC3+LaVsEJgTnPs03iw9X
	f4+AWmxUF4YNOcbw4Iiyv83Ao//Y3m0PyhOSLljWIl0ggq4OYSs4CzlvCYG0X4c14sz4
	KvCQ==
X-Gm-Message-State: AD7BkJIXXuo210NaA/PhFBBQAsUHjs4XeZU9YJmomop0seJ1RnqsPfYqNlomUoY/yusXYqHfDmDEfHldnra2kw==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr3004990wjc.12.1458124917580;
	Wed, 16 Mar 2016 03:41:57 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Wed, 16 Mar 2016 03:41:57 -0700 (PDT)
In-Reply-To: <20160315214221.GE31771@olila.local.net-space.pl>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-6-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JOin-GSP8+kqC3bnS-_boKzvFgV-WoByLrkDOaeNThMGg@mail.gmail.com>
	<CAEaD8JPS9cbmmS+a0pjCMboGTd-jkwCZp59KYpnEhOgpGva6zw@mail.gmail.com>
	<20160315214221.GE31771@olila.local.net-space.pl>
Date: Wed, 16 Mar 2016 11:41:57 +0100
Message-ID: <CAEaD8JNz7y=K07gSUsOud83_02rkr7SHYA8S11PKW=xC8W-Sog@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 4/4] multiboot2: Add support for relocatable
	images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a11c28706c02c03052e282964
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Wed, 16 Mar 2016 10:42:04 -0000

--001a11c28706c02c03052e282964
Content-Type: text/plain; charset=UTF-8

On Tuesday, March 15, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Tue, Mar 15, 2016 at 05:30:20PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Tuesday, March 15, 2016, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com <javascript:;>>
> > wrote:
> >
> > >
> > >> +           if (mld->relocatable)
> > >> +             err = grub_relocator_alloc_chunk_align
> > >> (grub_multiboot_relocator, &ch,
> > >> +                                                     mld->min_addr,
> > >> mld->max_addr - phdr(i)->p_memsz,
> > >> +
>  phdr(i)->p_memsz,
> > >> mld->align ? mld->align : 1,
> > >> +                                                     mld->preference,
> > >> mld->avoid_efi_boot_services);
> > >> +           else
> > >> +             err = grub_relocator_alloc_chunk_addr
> > >> (grub_multiboot_relocator,
> > >> +                                                    &ch,
> > >> phdr(i)->p_paddr,
> > >> +
> phdr(i)->p_memsz);
> > >>
> > > I believe this is faulty if you have more than one PHDR. You load every
>
> Argh... You are right!
>
> > > PHDR individually to essentially random address. Pieces have no
> reasonable
> > > way to find each other. Moreover entry point calculation is also
> faulty.
> > > Imagine sth like this:
> > > PHDR 1M-2M
> > > PHDR 2M-5M
> > > Entry point 2.5M (in second PHDR)
> > > then if first PHDR is loaded to 1M and second to 10M then base and link
> > > addr are both 1M, so entry point will be calculated as 2.5M, which
> points
> > > to no segment. I see 2 solutions:
> > > 1) Look where entry falls in original layout, then adjust it in
> accordance
> > > with where this phdr will be loaded. This requires least efforts.
> Finding
> > > different PHDRs is still impossible but it will be possible in the
> future
> > > with relocations.
>
> It looks that we should store somewhere and export to image via relevant
> tags
> link addresses and load addresses. Hmmm... Maybe we should just provide
> load
> addresses to image. Image can have link addresses in its data. And this
> probably does not require huge changes.
>
> > > 2) Allocate a buffer of size highest - lowest and load everything into
> > > this buffer keeping relative offsets. If we do this, then we need to
> > > document if it's required for boorloader to behave this way or not. If
> it
> > > is, we can in future provide a tag to say that image is fine with
> > > rearrangement of PHDR, if it ever becomes relevant (I heavily doubt
> it).
> > > I guess that xen is a single phdr image and so essentially any code
> will
> > > work with it.
> > > This problem appears in couple of other places, I'll skip commenting on
> > > them explicitly.
> > >
> > I take back the part "requires least effort" for solution 1. Solution 2
> is
> > probably simpler and less error-prone as developper doesn't control if
> > binutils decode to put several phdrs.
>
> #2 looks promising but what if PHDR_1 is at 1 MiB - 2 MiB and PHDR_2 is at
> 808 MiB - 809 MiB? Then we will allocate more than 800 MiB just for an
> unusable hole. So, I think that we should go that way if solution #1
> is too complicated.
>
If 'RELOCATABLE' means 'image is fine with any of its phdr going anywhere'
then why would it declare such a layout if it's fine with second phdr going
right after the first one? Why not describe the same thing as 1-2M and
2-3M?

>
> > > +  if (mld.relocatable)
> > >> +    {
> > >> +      if (mld.load_base_addr >= mld.link_base_addr)
> > >> +       grub_multiboot_payload_eip += mld.load_base_addr -
> > >> mld.link_base_addr;
> > >> +      else
> > >> +       grub_multiboot_payload_eip -= mld.link_base_addr -
> > >> mld.load_base_addr;
> > >> +    }
> > >>
> > > Both branches are mathematically equivalent. Any reason to have if at
> all?
>
> Yep, you are right. However, it looks that real life (C?) is more
> complicated.
> I am trying to avoid wrap around here if mld.load_base_addr <
> mld.link_base_addr.
> If you look at C operator precedence then everything should work. However,
> I am not 100% sure that a given compiler will not optimize/break my stuff.
> So, maybe we should use signed 64-bit int here.
>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11c28706c02c03052e282964
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Tuesday, March 15, 2016, Daniel Kiper &lt;<a href=3D"mailto:dani=
el.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">On Tue, Mar 15, 2016 at 05:30:20PM +0100, Vladimir &#39;=
phcoder&#39; Serbinenko wrote:<br>
&gt; On Tuesday, March 15, 2016, Vladimir &#39;phcoder&#39; Serbinenko &lt;=
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;phcoder@=
gmail.com&#39;)">phcoder@gmail.com</a>&gt;<br>
&gt; wrote:<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (mld-&gt;relocat=
able)<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub=
_relocator_alloc_chunk_align<br>
&gt; &gt;&gt; (grub_multiboot_relocator, &amp;ch,<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mld-&gt;min_addr,<br=
>
&gt; &gt;&gt; mld-&gt;max_addr - phdr(i)-&gt;p_memsz,<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0phdr(i)-&gt;p_memsz,=
<br>
&gt; &gt;&gt; mld-&gt;align ? mld-&gt;align : 1,<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mld-&gt;preference,<=
br>
&gt; &gt;&gt; mld-&gt;avoid_efi_boot_services);<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub=
_relocator_alloc_chunk_addr<br>
&gt; &gt;&gt; (grub_multiboot_relocator,<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;ch,<br>
&gt; &gt;&gt; phdr(i)-&gt;p_paddr,<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr(i)-&gt;p_memsz);<br>
&gt; &gt;&gt;<br>
&gt; &gt; I believe this is faulty if you have more than one PHDR. You load=
 every<br>
<br>
Argh... You are right!<br>
<br>
&gt; &gt; PHDR individually to essentially random address. Pieces have no r=
easonable<br>
&gt; &gt; way to find each other. Moreover entry point calculation is also =
faulty.<br>
&gt; &gt; Imagine sth like this:<br>
&gt; &gt; PHDR 1M-2M<br>
&gt; &gt; PHDR 2M-5M<br>
&gt; &gt; Entry point 2.5M (in second PHDR)<br>
&gt; &gt; then if first PHDR is loaded to 1M and second to 10M then base an=
d link<br>
&gt; &gt; addr are both 1M, so entry point will be calculated as 2.5M, whic=
h points<br>
&gt; &gt; to no segment. I see 2 solutions:<br>
&gt; &gt; 1) Look where entry falls in original layout, then adjust it in a=
ccordance<br>
&gt; &gt; with where this phdr will be loaded. This requires least efforts.=
 Finding<br>
&gt; &gt; different PHDRs is still impossible but it will be possible in th=
e future<br>
&gt; &gt; with relocations.<br>
<br>
It looks that we should store somewhere and export to image via relevant ta=
gs<br>
link addresses and load addresses. Hmmm... Maybe we should just provide loa=
d<br>
addresses to image. Image can have link addresses in its data. And this<br>
probably does not require huge changes.<br>
<br>
&gt; &gt; 2) Allocate a buffer of size highest - lowest and load everything=
 into<br>
&gt; &gt; this buffer keeping relative offsets. If we do this, then we need=
 to<br>
&gt; &gt; document if it&#39;s required for boorloader to behave this way o=
r not. If it<br>
&gt; &gt; is, we can in future provide a tag to say that image is fine with=
<br>
&gt; &gt; rearrangement of PHDR, if it ever becomes relevant (I heavily dou=
bt it).<br>
&gt; &gt; I guess that xen is a single phdr image and so essentially any co=
de will<br>
&gt; &gt; work with it.<br>
&gt; &gt; This problem appears in couple of other places, I&#39;ll skip com=
menting on<br>
&gt; &gt; them explicitly.<br>
&gt; &gt;<br>
&gt; I take back the part &quot;requires least effort&quot; for solution 1.=
 Solution 2 is<br>
&gt; probably simpler and less error-prone as developper doesn&#39;t contro=
l if<br>
&gt; binutils decode to put several phdrs.<br>
<br>
#2 looks promising but what if PHDR_1 is at 1 MiB - 2 MiB and PHDR_2 is at<=
br>
808 MiB - 809 MiB? Then we will allocate more than 800 MiB just for an<br>
unusable hole. So, I think that we should go that way if solution #1<br>
is too complicated.<br></blockquote><div>If &#39;RELOCATABLE&#39; means &#3=
9;image is fine with any of its phdr going anywhere&#39; then why would it =
declare such a layout if it&#39;s fine with second phdr going right after t=
he first one? Why not describe the same thing as 1-2M and 2-3M?=C2=A0</div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
&gt; &gt; +=C2=A0 if (mld.relocatable)<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (mld.load_base_addr &gt;=3D mld.link=
_base_addr)<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip +=3D m=
ld.load_base_addr -<br>
&gt; &gt;&gt; mld.link_base_addr;<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip -=3D m=
ld.link_base_addr -<br>
&gt; &gt;&gt; mld.load_base_addr;<br>
&gt; &gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt;&gt;<br>
&gt; &gt; Both branches are mathematically equivalent. Any reason to have i=
f at all?<br>
<br>
Yep, you are right. However, it looks that real life (C?) is more complicat=
ed.<br>
I am trying to avoid wrap around here if mld.load_base_addr &lt; mld.link_b=
ase_addr.<br>
If you look at C operator precedence then everything should work. However,<=
br>
I am not 100% sure that a given compiler will not optimize/break my stuff.<=
br>
So, maybe we should use signed 64-bit int here.<br>
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a11c28706c02c03052e282964--

