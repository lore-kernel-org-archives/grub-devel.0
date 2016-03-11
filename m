Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeUu9-0006Xo-2L
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 16:47:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36037)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePCv-0000hD-QD
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:42:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePCu-0003aQ-Ar
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:42:29 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:32861)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePCu-0003aC-0I
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:42:28 -0500
Received: by mail-wm0-x243.google.com with SMTP id n186so3167986wmn.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 07:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=R7j2Kbyw40r3CIS6oH8E9d6ZzmksHUxCg+ct8RBfGo4=;
	b=x9zKcZxbgoTfAQeDArzKe/vVeao/OqzWZSdSf2ca2WmqmmvATJAqkG1qv1H8ZMbZvn
	3ZtkVoD0mgyydl3EKOWI1Kdju/gxeWhs7+UQq+60UexRa1CWmFdTehj1um/LE+5/FD6r
	nMJ1LmNqvuEx4VJuapSOjvOpm9l7nu4GByKZAouCJoCMZMwK6B/wiz6wtF84snEHBwxR
	exOwLQocWgMhAVhNAqEo5GEKHu3Ce9mYLDSHa6t0hzlCpTOxU1V8jUPHPC209EtCaFu7
	riDSFvA0bAe4/1ovVDoRV6nXtC1wQ5jpbTJXxTk17EioDpS2D/Xq1ucHZzsCHp5PQpuj
	S7+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=R7j2Kbyw40r3CIS6oH8E9d6ZzmksHUxCg+ct8RBfGo4=;
	b=fClp8290o7e4Y5osZZXhqi26XN8VfMFSWI9ZLEz4N+H17DN0CRhcO4c3Ia2Gckv9f/
	9+y9BCyGb1TrORwI9ox+hckH9fk9YTS37XVvnOiVbIiEnyPeOq6TbELwHX3cVCAYcNWw
	KJqg0UbpOYG67yB23EVeB2sPP+ZPz1a7j6FFoKdXTz8UT23+3co4QKxFcoWHZh31FF0L
	aoIK1W0c+XuIMd1pnhqlwR2bujJjFtCbNY3AIjgsekS376AJdeYAt5Q9yI6OzmuVGl9S
	dzHSX5c3mf8CuPlpP077VNNn7J8iGmHWcAkeExbog2jHLT9N1ssHTngdbbXmGHvUU1GX
	hCXw==
X-Gm-Message-State: AD7BkJJar2y2COwfumB/OdqXnw/Hk+cTKg3XdyJk41MW0cP/aOEsI36gPmox3FLYf1iXlEC5jGwy55qD+CpQ+Q==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr10570678wjc.12.1457710947326; 
	Fri, 11 Mar 2016 07:42:27 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 07:42:27 -0800 (PST)
In-Reply-To: <20160311132324.GY3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-2-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JOUj_dF5EwpCzYt8a3T76T3wOzfVCTOy=WLhvR5XqqyAw@mail.gmail.com>
	<20160311132324.GY3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 16:42:27 +0100
Message-ID: <CAEaD8JN3q0Pj7xiWmzyCcKDgdS9_UW0jCJpP8ws-EOiMNNvo1A@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 1/4] i386/relocator: Add grub_relocator64_efi
	relocator
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a11c28706336411052dc7c7bd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::243
X-Mailman-Approved-At: Fri, 11 Mar 2016 16:47:25 -0500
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
X-List-Received-Date: Fri, 11 Mar 2016 15:42:31 -0000

--001a11c28706336411052dc7c7bd
Content-Type: text/plain; charset=UTF-8

On Friday, March 11, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Thu, Mar 10, 2016 at 09:23:23PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Wednesday, March 2, 2016, Daniel Kiper <daniel.kiper@oracle.com
> <javascript:;>> wrote:
> >
> > > Add grub_relocator64_efi relocator. It will be used on EFI 64-bit
> platforms
> > > when multiboot2 compatible image requests MULTIBOOT_TAG_TYPE_EFI_BS.
> > > Relocator
> > > will set lower parts of %rax and %rbx accordingly to multiboot2
> > > specification.
> > > On the other hand processor mode, just before jumping into loaded
> image,
> > > will
> > > be set accordingly to Unified Extensible Firmware Interface
> Specification,
> > > Version 2.4 Errata B, section 2.3.4, x64 Platforms, boot services.
> This way
> > > loaded image will be able to use EFI boot services without any issues.
> > >
> > > If idea is accepted I will prepare grub_relocator32_efi relocator too.
>
> OK, as I can see idea in general is accepted. Do you want
> grub_relocator32_efi in 2.02 or 2.03 is OK?
>
Is there already a user for it? Or someone who is expected to adopt it
shortly?

>
> > > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>
> <javascript:;>>
> > > ---
> > > v3 - suggestions/fixes:
> > >    - reuse grub-core/lib/i386/relocator64.S code
> > >      instead of creating separate assembly file
> > >      (suggested by Vladimir 'phcoder' Serbinenko),
> > >    - grub_multiboot_boot() cleanup
> > >      (suggested by Vladimir 'phcoder' Serbinenko),
> > >    - reuse multiboot_header_tag_entry_address struct instead
> > >      of creating new one for EFI 64-bit entry point
> > >      (suggested by Vladimir 'phcoder' Serbinenko).
> > > ---
> > >  grub-core/lib/i386/relocator.c    |   48
> > > ++++++++++++++++++++++++++++++++++
> > >  grub-core/lib/i386/relocator64.S  |    3 +++
> > >  grub-core/loader/multiboot.c      |   51
> > > +++++++++++++++++++++++++++++++++----
> > >  grub-core/loader/multiboot_mbi2.c |   19 +++++++++++---
> > >  include/grub/i386/multiboot.h     |   11 ++++++++
> > >  include/grub/i386/relocator.h     |   21 +++++++++++++++
> > >  include/multiboot2.h              |    1 +
> > >  7 files changed, 145 insertions(+), 9 deletions(-)
> > >
> > > diff --git a/grub-core/lib/i386/relocator.c
> > > b/grub-core/lib/i386/relocator.c
> > > index 71dd4f0..2b0c260 100644
> > > --- a/grub-core/lib/i386/relocator.c
> > > +++ b/grub-core/lib/i386/relocator.c
> > > @@ -69,6 +69,13 @@ extern grub_uint64_t grub_relocator64_rsi;
> > >  extern grub_addr_t grub_relocator64_cr3;
> > >  extern struct grub_i386_idt grub_relocator16_idt;
> > >
> > > +#ifdef GRUB_MACHINE_EFI
> > > +#ifdef __x86_64__
> > > +extern grub_uint8_t grub_relocator64_efi_start;
> > > +extern grub_uint8_t grub_relocator64_efi_end;
> > > +#endif
> > > +#endif
> > > +
> > >
> > Can we move this and all to a separate file to avoid too many #ifdef ?
>
> Do you think about grub-core/lib/i386/relocator-efi.c or something like
> that?
> If yes then I do not think it is a problem.
>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11c28706336411052dc7c7bd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 11, 2016, Daniel Kiper &lt;<a href=3D"mailto:danie=
l.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">On Thu, Mar 10, 2016 at 09:23:23PM +0100, Vladimir &#39;p=
hcoder&#39; Serbinenko wrote:<br>
&gt; On Wednesday, March 2, 2016, Daniel Kiper &lt;<a href=3D"javascript:;"=
 onclick=3D"_e(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">d=
aniel.kiper@oracle.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; Add grub_relocator64_efi relocator. It will be used on EFI 64-bit=
 platforms<br>
&gt; &gt; when multiboot2 compatible image requests MULTIBOOT_TAG_TYPE_EFI_=
BS.<br>
&gt; &gt; Relocator<br>
&gt; &gt; will set lower parts of %rax and %rbx accordingly to multiboot2<b=
r>
&gt; &gt; specification.<br>
&gt; &gt; On the other hand processor mode, just before jumping into loaded=
 image,<br>
&gt; &gt; will<br>
&gt; &gt; be set accordingly to Unified Extensible Firmware Interface Speci=
fication,<br>
&gt; &gt; Version 2.4 Errata B, section 2.3.4, x64 Platforms, boot services=
. This way<br>
&gt; &gt; loaded image will be able to use EFI boot services without any is=
sues.<br>
&gt; &gt;<br>
&gt; &gt; If idea is accepted I will prepare grub_relocator32_efi relocator=
 too.<br>
<br>
OK, as I can see idea in general is accepted. Do you want<br>
grub_relocator32_efi in 2.02 or 2.03 is OK?<br></blockquote><div>Is there a=
lready a user for it? Or someone who is expected to adopt it shortly?=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
<br>
&gt; &gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"javascript:;" onclick=
=3D"_e(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">daniel.ki=
per@oracle.com</a> &lt;javascript:;&gt;&gt;<br>
&gt; &gt; ---<br>
&gt; &gt; v3 - suggestions/fixes:<br>
&gt; &gt;=C2=A0 =C2=A0 - reuse grub-core/lib/i386/relocator64.S code<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 instead of creating separate assembly file<br=
>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Vladimir &#39;phcoder&#39; Serb=
inenko),<br>
&gt; &gt;=C2=A0 =C2=A0 - grub_multiboot_boot() cleanup<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Vladimir &#39;phcoder&#39; Serb=
inenko),<br>
&gt; &gt;=C2=A0 =C2=A0 - reuse multiboot_header_tag_entry_address struct in=
stead<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 of creating new one for EFI 64-bit entry poin=
t<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Vladimir &#39;phcoder&#39; Serb=
inenko).<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/lib/i386/relocator.c=C2=A0 =C2=A0 |=C2=A0 =C2=A04=
8<br>
&gt; &gt; ++++++++++++++++++++++++++++++++++<br>
&gt; &gt;=C2=A0 grub-core/lib/i386/relocator64.S=C2=A0 |=C2=A0 =C2=A0 3 +++=
<br>
&gt; &gt;=C2=A0 grub-core/loader/multiboot.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A051<br>
&gt; &gt; +++++++++++++++++++++++++++++++++----<br>
&gt; &gt;=C2=A0 grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A019 ++++++++=
+++---<br>
&gt; &gt;=C2=A0 include/grub/i386/multiboot.h=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A011 ++++++++<br>
&gt; &gt;=C2=A0 include/grub/i386/relocator.h=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A021 +++++++++++++++<br>
&gt; &gt;=C2=A0 include/multiboot2.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 =C2=A0 1 +<br>
&gt; &gt;=C2=A0 7 files changed, 145 insertions(+), 9 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/lib/i386/relocator.c<br>
&gt; &gt; b/grub-core/lib/i386/relocator.c<br>
&gt; &gt; index 71dd4f0..2b0c260 100644<br>
&gt; &gt; --- a/grub-core/lib/i386/relocator.c<br>
&gt; &gt; +++ b/grub-core/lib/i386/relocator.c<br>
&gt; &gt; @@ -69,6 +69,13 @@ extern grub_uint64_t grub_relocator64_rsi;<br>
&gt; &gt;=C2=A0 extern grub_addr_t grub_relocator64_cr3;<br>
&gt; &gt;=C2=A0 extern struct grub_i386_idt grub_relocator16_idt;<br>
&gt; &gt;<br>
&gt; &gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt; &gt; +#ifdef __x86_64__<br>
&gt; &gt; +extern grub_uint8_t grub_relocator64_efi_start;<br>
&gt; &gt; +extern grub_uint8_t grub_relocator64_efi_end;<br>
&gt; &gt; +#endif<br>
&gt; &gt; +#endif<br>
&gt; &gt; +<br>
&gt; &gt;<br>
&gt; Can we move this and all to a separate file to avoid too many #ifdef ?=
<br>
<br>
Do you think about grub-core/lib/i386/relocator-efi.c or something like tha=
t?<br>
If yes then I do not think it is a problem.<br>
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a11c28706336411052dc7c7bd--

