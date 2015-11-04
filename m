Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtwnJ-0006zj-UO
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2015 07:04:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46132)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwnG-0006vM-HG
	for grub-devel@gnu.org; Wed, 04 Nov 2015 07:03:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwnF-0005Ie-C1
	for grub-devel@gnu.org; Wed, 04 Nov 2015 07:03:58 -0500
Received: from mail-wi0-x22a.google.com ([2a00:1450:400c:c05::22a]:34691)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtwnE-0005IO-SW
	for grub-devel@gnu.org; Wed, 04 Nov 2015 07:03:57 -0500
Received: by wikq8 with SMTP id q8so90747806wik.1
	for <grub-devel@gnu.org>; Wed, 04 Nov 2015 04:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=1qlHRxfT4LXmH5i4LVQOvjvkv6GARCOJqhubHuiNMaQ=;
	b=PBDq7e867rpqtbiwmd/rSYLXpPnjW1JY3JPN7fbmmJEGjz6utpGS2YfNEesF8mD2bn
	73SMLwLMGet7kb1eB+n86TqJpNtca2exnkPI5SDgn0vHerVcCJXk19FWd0lfEfEVBTyR
	3ynzDPCuJ+21UEFqRmwCaxwVoMsvhqWX/ebH7ZCZgb+1RFhfKIAkB/k2mC4KkLR+akNz
	plGxONdn5tBC6t2BlUuEPNoNYCnsKMP8aRsse1HotNfPUWV0jsk67PJG7SuHb42S8ENW
	a0LYtK63vPdMlq6VvcT9ehxWRt/81YkwuchKgU2pMecAwAn4kHEbfULxh5JQgOvFxIAe
	Y0AA==
MIME-Version: 1.0
X-Received: by 10.194.116.100 with SMTP id jv4mr1383924wjb.67.1446638636222;
	Wed, 04 Nov 2015 04:03:56 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 04:03:56 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 4 Nov 2015 04:03:56 -0800 (PST)
In-Reply-To: <1439370297.9747.318.camel@citrix.com>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-2-git-send-email-daniel.kiper@oracle.com>
	<1439370297.9747.318.camel@citrix.com>
Date: Wed, 4 Nov 2015 13:03:56 +0100
Message-ID: <CAEaD8JMFnCS=m4CwxHq8v_0WhQ2aK2jT+ZOUCEyRS_buW-Z8JQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] gitignore: Ignore *.orig, *.rej and *.swp files
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Ian Campbell <ian.campbell@citrix.com>
Content-Type: multipart/alternative; boundary=001a1130d26a07d09a0523b5ce20
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22a
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org,
	stefano.stabellini@eu.citrix.com, andrew.cooper3@citrix.com,
	Daniel Kiper <daniel.kiper@oracle.com>, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, jbeulich@suse.com,
	wei.liu2@citrix.com, xen-devel@lists.xenproject.org,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Wed, 04 Nov 2015 12:04:00 -0000

--001a1130d26a07d09a0523b5ce20
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 12 ao=C3=BBt 2015 11:04 AM, "Ian Campbell" <ian.campbell@citrix.com> a =
=C3=A9crit :
>
>
> (Having written the below I see too late that this is a grub patch not a
> Xen one, a tag in the subject for such cross posted patches would be
useful
> please. Anyway, my opinion counts for very little in this context but I
> leave it below since already I wrote it. I notice that xen.git#.gitignore
> _does_ list *.rej, which I think is wrong...)
>
> On Mon, 2015-07-20 at 16:35 +0200, Daniel Kiper wrote:
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> At least *.rej and perhaps *.orig are indicative of a failed patch
> application, I think I want them to appear in "git status".
>
> By way of comparison Linux's .gitignore includes *.orig but not *.rej and
> Qemu's includes neither.
>
> So nack to the addition of *.rej from me. I'm more or less ambivalent
about
> *.orig.
>
I have to agree. You should clean up *.rej *.orig after fixing conflicts
> > ---
> >  .gitignore |    3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/.gitignore b/.gitignore
> > index 18ab8e8..6d25d39 100644
> > --- a/.gitignore
> > +++ b/.gitignore
> > @@ -147,6 +147,7 @@ mod-*.c
> >  missing
> >  netboot_test
> >  *.o
> > +*.orig
> >  *.a
> >  ohci_test
> >  partmap_test
> > @@ -160,9 +161,11 @@ po/stamp-po
> >  printf_test
> >  priority_queue_unit_test
> >  pseries_test
> > +*.rej
> >  stamp-h
> >  stamp-h1
> >  stamp-h.in
> > +*.swp
> >  symlist.c
> >  symlist.h
> >  trigtables.c

--001a1130d26a07d09a0523b5ce20
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A012 ao=C3=BBt 2015 11:04 AM, &quot;Ian Campbell&quot; &lt;<a href=3D=
"mailto:ian.campbell@citrix.com">ian.campbell@citrix.com</a>&gt; a =C3=A9cr=
it=C2=A0:<br>
&gt;<br>
&gt;<br>
&gt; (Having written the below I see too late that this is a grub patch not=
 a<br>
&gt; Xen one, a tag in the subject for such cross posted patches would be u=
seful<br>
&gt; please. Anyway, my opinion counts for very little in this context but =
I<br>
&gt; leave it below since already I wrote it. I notice that xen.git#.gitign=
ore<br>
&gt; _does_ list *.rej, which I think is wrong...)<br>
&gt;<br>
&gt; On Mon, 2015-07-20 at 16:35 +0200, Daniel Kiper wrote:<br>
&gt; &gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@or=
acle.com">daniel.kiper@oracle.com</a>&gt;<br>
&gt;<br>
&gt; At least *.rej and perhaps *.orig are indicative of a failed patch<br>
&gt; application, I think I want them to appear in &quot;git status&quot;.<=
br>
&gt;<br>
&gt; By way of comparison Linux&#39;s .gitignore includes *.orig but not *.=
rej and<br>
&gt; Qemu&#39;s includes neither.<br>
&gt;<br>
&gt; So nack to the addition of *.rej from me. I&#39;m more or less ambival=
ent about<br>
&gt; *.orig.<br>
&gt;<br>
I have to agree. You should clean up *.rej *.orig after fixing conflicts<br=
>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 .gitignore |=C2=A0 =C2=A0 3 +++<br>
&gt; &gt;=C2=A0 1 file changed, 3 insertions(+)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/.gitignore b/.gitignore<br>
&gt; &gt; index 18ab8e8..6d25d39 100644<br>
&gt; &gt; --- a/.gitignore<br>
&gt; &gt; +++ b/.gitignore<br>
&gt; &gt; @@ -147,6 +147,7 @@ mod-*.c<br>
&gt; &gt;=C2=A0 missing<br>
&gt; &gt;=C2=A0 netboot_test<br>
&gt; &gt;=C2=A0 *.o<br>
&gt; &gt; +*.orig<br>
&gt; &gt;=C2=A0 *.a<br>
&gt; &gt;=C2=A0 ohci_test<br>
&gt; &gt;=C2=A0 partmap_test<br>
&gt; &gt; @@ -160,9 +161,11 @@ po/stamp-po<br>
&gt; &gt;=C2=A0 printf_test<br>
&gt; &gt;=C2=A0 priority_queue_unit_test<br>
&gt; &gt;=C2=A0 pseries_test<br>
&gt; &gt; +*.rej<br>
&gt; &gt;=C2=A0 stamp-h<br>
&gt; &gt;=C2=A0 stamp-h1<br>
&gt; &gt;=C2=A0 <a href=3D"http://stamp-h.in">stamp-h.in</a><br>
&gt; &gt; +*.swp<br>
&gt; &gt;=C2=A0 symlist.c<br>
&gt; &gt;=C2=A0 symlist.h<br>
&gt; &gt;=C2=A0 trigtables.c<br>
</p>

--001a1130d26a07d09a0523b5ce20--

