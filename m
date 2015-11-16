Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZyQRo-0003fN-Vl
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2015 15:32:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35865)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZyDuC-0005Tr-98
	for grub-devel@gnu.org; Mon, 16 Nov 2015 02:08:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZyDuA-0001qq-Up
	for grub-devel@gnu.org; Mon, 16 Nov 2015 02:08:48 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:33543)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZyDuA-0001q8-Mp
	for grub-devel@gnu.org; Mon, 16 Nov 2015 02:08:46 -0500
Received: by wmec201 with SMTP id c201so160884102wme.0
	for <grub-devel@gnu.org>; Sun, 15 Nov 2015 23:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=U6kkvyaXKpEBnYk2Oa1d4aRkGtFk6ODrHTwTLUZQNSg=;
	b=LMn1FZZJaY4BhDToZF208b4y0PZhHhyIkvhNqGket27ecup3pnaeqvqEg0la/c5Ysf
	KM/FHZgnoAeNDOSbvmg5itaGC43mAR0/Nkk4ynviAHLfso/9VtLJO8tAzeXnNCV7J2v/
	I4jlB0HAZQvJApiGwA/RPBiktKO6hLXizCFYq0wPzPa0L49sTf95IieT2hksbVbGh+BV
	MMZdSYAUnoFwVtHDyBuqmXSSDIuME5sbsFaHFtN79IZbMOmIZbxfkrOH3jYAONuAh7mT
	QU1SKRghiVkBssSh+f/H9Qmu5kteORT9FNpkoR6eq/JIOspLgcbEgh+7lCg7sCbV3qIt
	OEdA==
MIME-Version: 1.0
X-Received: by 10.194.116.100 with SMTP id jv4mr33616045wjb.67.1447657725701; 
	Sun, 15 Nov 2015 23:08:45 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 15 Nov 2015 23:08:45 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 15 Nov 2015 23:08:45 -0800 (PST)
In-Reply-To: <56496DD2.4090405@suse.com>
References: <1446443495-10376-1-git-send-email-jgross@suse.com>
	<56496DD2.4090405@suse.com>
Date: Mon, 16 Nov 2015 08:08:45 +0100
Message-ID: <CAEaD8JPKd6D6a6LsjYKBVLrpktTPFWnB0iBM0U5uV-mHBHA5fg@mail.gmail.com>
Subject: Re: [PATCH 0/6] grub-xen: support booting huge pv-domains
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Juergen Gross <jgross@suse.com>
Content-Type: multipart/alternative; boundary=001a1130d26a7f32950524a314d3
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::232
Cc: The development of GRUB 2 <grub-devel@gnu.org>, xen-devel@lists.xen.org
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
X-List-Received-Date: Mon, 16 Nov 2015 07:08:49 -0000

--001a1130d26a7f32950524a314d3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sorry for delay. Just this patch series is more difficult to review for me
but I'm definitely not ignoring it. I'll try to get to it this week
Le 16 nov. 2015 6:47 AM, "Juergen Gross" <jgross@suse.com> a =C3=A9crit :

> On 02/11/15 06:51, Juergen Gross wrote:
> > The Xen hypervisor supports starting a dom0 with large memory (up to
> > the TB range) by not including the initrd and p2m list in the initial
> > kernel mapping. Especially the p2m list can grow larger than the
> > available virtual space in the initial mapping.
> >
> > The started kernel is indicating the support of each feature via
> > elf notes.
> >
> > This series enables grub-xen to do the same as the hypervisor.
> >
> > Tested with:
> > - 32 bit domU (kernel not supporting unmapped initrd)
> > - 32 bit domU (kernel supporting unmapped initrd)
> > - 1 GB 64 bit domU (kernel supporting unmapped initrd, not p2m)
> > - 1 GB 64 bit domU (kernel supporting unmapped initrd and p2m)
> > - 900GB 64 bit domU (kernel supporting unmapped initrd and p2m)
> >
> >
> > Juergen Gross (6):
> >   xen: factor out p2m list allocation into separate function
> >   xen: factor out allocation of special pages into separate function
> >   xen: factor out allocation of page tables into separate function
> >   xen: add capability to load initrd outside of initial mapping
> >   xen: modify page table construction
> >   xen: add capability to load p2m list outside of kernel mapping
> >
> >  grub-core/lib/i386/xen/relocator.S   |  47 ++--
> >  grub-core/lib/x86_64/xen/relocator.S |  41 ++-
> >  grub-core/lib/xen/relocator.c        |  22 +-
> >  grub-core/loader/i386/xen.c          | 521
> +++++++++++++++++++++++++----------
> >  grub-core/loader/i386/xen_fileXX.c   |   7 +
> >  include/grub/xen/relocator.h         |   6 +-
> >  include/grub/xen_file.h              |   3 +
> >  7 files changed, 446 insertions(+), 201 deletions(-)
> >
>
> I'd really appreciate some kind of reaction.
>
> Is the general approach acceptable?
>
>
> Juergen
>

--001a1130d26a7f32950524a314d3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>Sorry for delay. Just this patch series is more difficult to review for =
me but I&#39;m definitely not ignoring it. I&#39;ll try to get to it this w=
eek</p><div class=3D"gmail_quote">Le=C2=A016 nov. 2015 6:47 AM, &quot;Juerg=
en Gross&quot; &lt;<a href=3D"mailto:jgross@suse.com">jgross@suse.com</a>&g=
t; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On 02/11/15 06:51, Juergen Gross wrote:<br>
&gt; The Xen hypervisor supports starting a dom0 with large memory (up to<b=
r>
&gt; the TB range) by not including the initrd and p2m list in the initial<=
br>
&gt; kernel mapping. Especially the p2m list can grow larger than the<br>
&gt; available virtual space in the initial mapping.<br>
&gt;<br>
&gt; The started kernel is indicating the support of each feature via<br>
&gt; elf notes.<br>
&gt;<br>
&gt; This series enables grub-xen to do the same as the hypervisor.<br>
&gt;<br>
&gt; Tested with:<br>
&gt; - 32 bit domU (kernel not supporting unmapped initrd)<br>
&gt; - 32 bit domU (kernel supporting unmapped initrd)<br>
&gt; - 1 GB 64 bit domU (kernel supporting unmapped initrd, not p2m)<br>
&gt; - 1 GB 64 bit domU (kernel supporting unmapped initrd and p2m)<br>
&gt; - 900GB 64 bit domU (kernel supporting unmapped initrd and p2m)<br>
&gt;<br>
&gt;<br>
&gt; Juergen Gross (6):<br>
&gt;=C2=A0 =C2=A0xen: factor out p2m list allocation into separate function=
<br>
&gt;=C2=A0 =C2=A0xen: factor out allocation of special pages into separate =
function<br>
&gt;=C2=A0 =C2=A0xen: factor out allocation of page tables into separate fu=
nction<br>
&gt;=C2=A0 =C2=A0xen: add capability to load initrd outside of initial mapp=
ing<br>
&gt;=C2=A0 =C2=A0xen: modify page table construction<br>
&gt;=C2=A0 =C2=A0xen: add capability to load p2m list outside of kernel map=
ping<br>
&gt;<br>
&gt;=C2=A0 grub-core/lib/i386/xen/relocator.S=C2=A0 =C2=A0|=C2=A0 47 ++--<b=
r>
&gt;=C2=A0 grub-core/lib/x86_64/xen/relocator.S |=C2=A0 41 ++-<br>
&gt;=C2=A0 grub-core/lib/xen/relocator.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0=
 22 +-<br>
&gt;=C2=A0 grub-core/loader/i386/xen.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | =
521 +++++++++++++++++++++++++----------<br>
&gt;=C2=A0 grub-core/loader/i386/xen_fileXX.c=C2=A0 =C2=A0|=C2=A0 =C2=A07 +=
<br>
&gt;=C2=A0 include/grub/xen/relocator.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A06 +-<br>
&gt;=C2=A0 include/grub/xen_file.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 |=C2=A0 =C2=A03 +<br>
&gt;=C2=A0 7 files changed, 446 insertions(+), 201 deletions(-)<br>
&gt;<br>
<br>
I&#39;d really appreciate some kind of reaction.<br>
<br>
Is the general approach acceptable?<br>
<br>
<br>
Juergen<br>
</blockquote></div>

--001a1130d26a7f32950524a314d3--

