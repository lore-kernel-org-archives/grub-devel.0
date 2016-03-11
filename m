Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeUuB-0006dW-Tq
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 16:47:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePEQ-00038r-A3
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:44:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePEP-00047E-7q
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:44:02 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:34491)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePEO-000474-U5
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:44:01 -0500
Received: by mail-wm0-x242.google.com with SMTP id p65so3177913wmp.1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 07:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=c0qYk+4/M3K9A1A2tPXT7+FnScWnDdw6fT/AB1HnBto=;
	b=PwKWA1QwAyoxbu1AKUDG0UJmruMpPVLn/cAOi5Gv4VJJ+z8h/pTsG5clhs8Hvm8lll
	O7VxEsm93taDlh3xWX0r2YG9o7pWqyDj9ujAU3FR+c8JjO23YOBQMXfn/J8tFsgzANdz
	Pu9nXCFvxXBXrMnC1wGR45VOI9ZM2+9ttP71ScqO2wg2LctIrNatU6hPekzaa+IycxdK
	MWj3nJz7nP+LXqzinhpWwq/KxkEMOJWKYcGlH5ltpaB7mwwxk7cBqA5+mIN9jaNTHT5d
	M23Phv0NNWjIm7sqpdUGttRfGiWpA2iwEb6wK1iff1TdxBhMY5hOfUnIBhKDuKAWO2tQ
	I5ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=c0qYk+4/M3K9A1A2tPXT7+FnScWnDdw6fT/AB1HnBto=;
	b=cM9oLeSpIYYLFtLIn/YqNdPrGVCkqef60028cp7ZdnLZg7a4szyj0gxyammDbvJbVA
	RuoPkdVos3Wno+H6zi6BN00b4OChAOhbrxgZW5K19jSpqS9VDAzSpTIWRvMzY+4BWgZd
	TVmp2ZcrtYpoi4AwU6NFOuHYAASDBrKINkS63eiQfW96zCGroedvIgONCIRc3Uu4jqOM
	dK81WQcpGUXulAgdq20JX2zcYehPib+yjCk1jJFPpJlMMEk1aZ1SAlt4k8wdPe416Eh6
	mmlXI3Uv85pzSfBaHz2wt7n998MI96/b7IYbSacW+HUTJFK5nSURm585A6p6Duuu/7Wp
	1Z/A==
X-Gm-Message-State: AD7BkJLvTqjzu1Cmmi6MrsvE/Ca9DEUA68brz5ldZw/NrBIoDRgUre4NMsN+KG7s5Bsy6BD+AX3WbBS9eJN7OQ==
MIME-Version: 1.0
X-Received: by 10.28.93.79 with SMTP id r76mr3762431wmb.32.1457711040232; Fri,
	11 Mar 2016 07:44:00 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 07:44:00 -0800 (PST)
In-Reply-To: <20160311131400.GX3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<20160309104838.GK3500@olila.local.net-space.pl>
	<CAEaD8JP3A=-f_kZtSaWxoKeFTcAYNrprkwRPviMEyXan+Ne81g@mail.gmail.com>
	<20160311131400.GX3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 16:44:00 +0100
Message-ID: <CAEaD8JOsY6DrGRcouuQ8hWQBU4V5S9B5DOCTYZD2Si1otAYeoA@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 0/4] multiboot2: Add two extensions
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a1145b40cbd05d1052dc7cc7e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Fri, 11 Mar 2016 15:44:03 -0000

--001a1145b40cbd05d1052dc7cc7e
Content-Type: text/plain; charset=UTF-8

On Friday, March 11, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Fri, Mar 11, 2016 at 01:27:32PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Wednesday, March 9, 2016, Daniel Kiper <daniel.kiper@oracle.com
> <javascript:;>> wrote:
> >
> > > On Wed, Mar 02, 2016 at 05:51:36PM +0100, Daniel Kiper wrote:
> > > > Hi,
> > > >
> > > > This patch series:
> > > >   - enables EFI boot services usage in loaded images
> > > >     by multiboot2 protocol,
> > > >   - add support for multiboot2 protocol compatible
> > > >     relocatable images.
> > > >
> > > > Earlier versions of this patch series are extensively tested
> > > > and used internally at least in Oracle. It should be mentioned
> > > > that this release does not change any functionality introduced
> > > > by earlier releases. It just takes into account comments posted
> > > > by various people.
> > > >
> > > > Hmmm... Ugh... Cough... Is it possible to get this stuff
> > > > into 2.02 train?
> > >
> > > Andrei, Vladimir, ping?
> > >
> > They look reasonable for 2.02. Strictly speaking they're features but
> code
>
> Great! Thanks a lot!
>
> > is well isolated and the alternative is painful. I answered the
> individual
> > mails with review.
>
> I have some questions which I send you shortly.
>
> > Is there a followup with updating multiboot2 docs?
>
> Do you want to have updated docs in 2.02?
>
multiboot2 spec is a rolling update.

>
> By the way, where is multiboot2 doc file, which I should update, in git
> tree?
>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1145b40cbd05d1052dc7cc7e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 11, 2016, Daniel Kiper &lt;<a href=3D"mailto:danie=
l.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">On Fri, Mar 11, 2016 at 01:27:32PM +0100, Vladimir &#39;p=
hcoder&#39; Serbinenko wrote:<br>
&gt; On Wednesday, March 9, 2016, Daniel Kiper &lt;<a href=3D"javascript:;"=
 onclick=3D"_e(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">d=
aniel.kiper@oracle.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; On Wed, Mar 02, 2016 at 05:51:36PM +0100, Daniel Kiper wrote:<br>
&gt; &gt; &gt; Hi,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This patch series:<br>
&gt; &gt; &gt;=C2=A0 =C2=A0- enables EFI boot services usage in loaded imag=
es<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0by multiboot2 protocol,<br>
&gt; &gt; &gt;=C2=A0 =C2=A0- add support for multiboot2 protocol compatible=
<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0relocatable images.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Earlier versions of this patch series are extensively tested=
<br>
&gt; &gt; &gt; and used internally at least in Oracle. It should be mention=
ed<br>
&gt; &gt; &gt; that this release does not change any functionality introduc=
ed<br>
&gt; &gt; &gt; by earlier releases. It just takes into account comments pos=
ted<br>
&gt; &gt; &gt; by various people.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Hmmm... Ugh... Cough... Is it possible to get this stuff<br>
&gt; &gt; &gt; into 2.02 train?<br>
&gt; &gt;<br>
&gt; &gt; Andrei, Vladimir, ping?<br>
&gt; &gt;<br>
&gt; They look reasonable for 2.02. Strictly speaking they&#39;re features =
but code<br>
<br>
Great! Thanks a lot!<br>
<br>
&gt; is well isolated and the alternative is painful. I answered the indivi=
dual<br>
&gt; mails with review.<br>
<br>
I have some questions which I send you shortly.<br>
<br>
&gt; Is there a followup with updating multiboot2 docs?<br>
<br>
Do you want to have updated docs in 2.02?<br></blockquote><div>multiboot2 s=
pec is a rolling update.=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
By the way, where is multiboot2 doc file, which I should update, in git tre=
e?<br>
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a1145b40cbd05d1052dc7cc7e--

