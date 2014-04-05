Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WWE62-0004pc-61
	for mharc-grub-devel@gnu.org; Fri, 04 Apr 2014 20:04:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33610)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WWE5w-0004mq-RG
	for grub-devel@gnu.org; Fri, 04 Apr 2014 20:04:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WWE5v-0007h7-Kx
	for grub-devel@gnu.org; Fri, 04 Apr 2014 20:04:24 -0400
Received: from mail-yk0-x233.google.com ([2607:f8b0:4002:c07::233]:54494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WWE5v-0007gv-F2
	for grub-devel@gnu.org; Fri, 04 Apr 2014 20:04:23 -0400
Received: by mail-yk0-f179.google.com with SMTP id 9so3555479ykp.24
	for <grub-devel@gnu.org>; Fri, 04 Apr 2014 17:04:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=HgFs50roe9flkSOaKCvGC4NvwjEs7pU1US1fTq2GC04=;
	b=fVNlOVV6yH3yH6JNR44jDW1UrtRjvTRRkWmgMUVYJkPg2sU+ubrRLswynZ9QrXYwp6
	sBidBHS9htkHMjeTjJf28s6o9NV6MdeBdJpLrBTO3b1Qk92Vb1T4QVykp7l8nNsZzH8D
	N5FPRbQOuXgqlK1M/XiaxpcxV+e2SFOHnvmhXW3ajsuMFyfvx3zZUMPyDDp8rBsHZuSE
	nzl1P/F3qSpc/eZAGdTkTBSXaST9TVtkDJSAXCf0o6+XYZPSVSXb3PbuUckOepMDWdOu
	YmjSzoTuFIQOGb8XLSz4ldXARxwFhYlekXChrI2YMfYh7Ag8UKI5G9PMEeqJRthLO1EI
	nvBA==
MIME-Version: 1.0
X-Received: by 10.236.134.71 with SMTP id r47mr20721631yhi.83.1396656262463;
	Fri, 04 Apr 2014 17:04:22 -0700 (PDT)
Received: by 10.170.65.84 with HTTP; Fri, 4 Apr 2014 17:04:22 -0700 (PDT)
Received: by 10.170.65.84 with HTTP; Fri, 4 Apr 2014 17:04:22 -0700 (PDT)
In-Reply-To: <CAEaD8JN9SkqU9+BkU2MYub=aC3Wb143nMPgRWjVbFvgit90yBQ@mail.gmail.com>
References: <20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
	<20140404062851.1228cd3b@opensuse.site>
	<20140404174735.GB16534@ram.oc3035372033.ibm.com>
	<20140404221744.1ac39311@opensuse.site>
	<1396635898.2170.12.camel@petersburg.suse.cz>
	<20140404231223.371fd610@opensuse.site>
	<1396643353.14361.4.camel@petersburg.suse.cz>
	<20140404221903.GQ29218@ram.oc3035372033.ibm.com>
	<CAEaD8JN9SkqU9+BkU2MYub=aC3Wb143nMPgRWjVbFvgit90yBQ@mail.gmail.com>
Date: Sat, 5 Apr 2014 02:04:22 +0200
Message-ID: <CAEaD8JMMhAK4ph9LK5f7SSuyW4p9K+=hdk_zYeGNWUfNgaDUAw@mail.gmail.com>
Subject: Fwd: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
	anymore! :)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec5468c5165c50404f6406081
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::233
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
X-List-Received-Date: Sat, 05 Apr 2014 00:04:26 -0000

--bcaec5468c5165c50404f6406081
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

---------- Forwarded message ----------
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: 5 Apr 2014 01:45
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
anymore! :)
To: "Ram Pai" <linuxram@us.ibm.com>
Cc:


On 5 Apr 2014 00:19, "Ram Pai" <linuxram@us.ibm.com> wrote:
>
> On Fri, Apr 04, 2014 at 10:29:13PM +0200, Dinar Valeev wrote:
> > On Fri, 2014-04-04 at 23:12 +0400, Andrey Borzenkov wrote:
> > > =D0=92 Fri, 04 Apr 2014 20:24:58 +0200
> > > Dinar Valeev <dvaleev@suse.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > >
> > > >
> > > > Right, my mistake. I recall a message message with 64bit LE
patches. But
> > > > seems that came from somewhere else.
> > > >
> > > > Long story short. With 32Bit BE stage one I had several issues like
> > > > accessing btrfs and booting from media. I gave up on my hack, and
now
> > > > use proposed patches (64Bit LE).
> > > >
> > >
> > > Well, then this is the real bug that has to be fixed. btrfs driver is
> > > supposed to be endian-clean.
> > >
> > > Did you try to disable SUSE btrfs patch to verify? There is at least
one
> > > suspicious place
> > >
> > > +  tree =3D grub_le_to_cpu64(data->sblock.root_tree);
> > > +  err =3D get_fs_root(data, tree,
grub_cpu_to_le64(GRUB_BTRFS_FS_TREE_OBJECTID),
> > > +                    0, &fs_root);
> > >
> > > get_fs_root expects "tree" in on-disk format, not in CPU format.
> > >
> > > +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> > > +            grub_uint64_t objectid, grub_uint64_t offset,
> > > +            grub_uint64_t *fs_root)
> > > ...
> > >
> > > +  err =3D lower_bound(data, &key_in, &key_out, tree,
> > > +                    &elemaddr, &elemsize, &desc, 0);
> > >
> > > and lower_bound converts fourth argument again
> > >
> > > lower_bound (struct grub_btrfs_data *data,
> > >              const struct grub_btrfs_key *key_in,
> > >              struct grub_btrfs_key *key_out,
> > >              grub_uint64_t root
> > > ...
> > >   grub_disk_addr_t addr =3D grub_le_to_cpu64 (root);
> > Huh... I can give it a try, if time permits.
>
> If this works; assuming all the libgcc calls have been replaced
> appropriately with native code, there is no strong reason; that I
> can think off, to do 64bit LE grub.  May the best solution win.
>
> However in the long run, it does constrain grub bootloader from using
> any libgcc calls, thus impeding easy extensibility in the future for
> this architecture.
>
There are other reasons to replace libgcc as well. Main one is that libgcc
may be compiled with options that use instructions unavailable at runtime.
It already happened with libgcc using fpu for divisions. Adding libgcc
functions as needed is already needed so maintaining increase ia small.
> RP
>

--bcaec5468c5165c50404f6406081
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">---------- Forwarded message ----------<br>From:=
 &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:ph=
coder@gmail.com">phcoder@gmail.com</a>&gt;<br>Date: 5 Apr 2014 01:45<br>Sub=
ject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian anymore!=
 :)<br>
To: &quot;Ram Pai&quot; &lt;<a href=3D"mailto:linuxram@us.ibm.com">linuxram=
@us.ibm.com</a>&gt;<br>Cc: <br><br type=3D"attribution"><p dir=3D"ltr"><br>
On 5 Apr 2014 00:19, &quot;Ram Pai&quot; &lt;<a href=3D"mailto:linuxram@us.=
ibm.com" target=3D"_blank">linuxram@us.ibm.com</a>&gt; wrote:<br>
&gt;<br>
&gt; On Fri, Apr 04, 2014 at 10:29:13PM +0200, Dinar Valeev wrote:<br>
&gt; &gt; On Fri, 2014-04-04 at 23:12 +0400, Andrey Borzenkov wrote:<br>
&gt; &gt; &gt; =D0=92 Fri, 04 Apr 2014 20:24:58 +0200<br>
&gt; &gt; &gt; Dinar Valeev &lt;<a href=3D"mailto:dvaleev@suse.de" target=
=3D"_blank">dvaleev@suse.de</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Right, my mistake. I recall a message message with 64bi=
t LE patches. But<br>
&gt; &gt; &gt; &gt; seems that came from somewhere else.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Long story short. With 32Bit BE stage one I had several=
 issues like<br>
&gt; &gt; &gt; &gt; accessing btrfs and booting from media. I gave up on my=
 hack, and now<br>
&gt; &gt; &gt; &gt; use proposed patches (64Bit LE).<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Well, then this is the real bug that has to be fixed. btrfs =
driver is<br>
&gt; &gt; &gt; supposed to be endian-clean.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Did you try to disable SUSE btrfs patch to verify? There is =
at least one<br>
&gt; &gt; &gt; suspicious place<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; + =C2=A0tree =3D grub_le_to_cpu64(data-&gt;sblock.root_tree)=
;<br>
&gt; &gt; &gt; + =C2=A0err =3D get_fs_root(data, tree, grub_cpu_to_le64(GRU=
B_BTRFS_FS_TREE_OBJECTID),<br>
&gt; &gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A00, &amp;fs_root);<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; get_fs_root expects &quot;tree&quot; in on-disk format, not =
in CPU format.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tre=
e,<br>
&gt; &gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t obj=
ectid, grub_uint64_t offset,<br>
&gt; &gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t *fs=
_root)<br>
&gt; &gt; &gt; ...<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; + =C2=A0err =3D lower_bound(data, &amp;key_in, &amp;key_out,=
 tree,<br>
&gt; &gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0&amp;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; and lower_bound converts fourth argument again<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; lower_bound (struct grub_btrfs_data *data,<br>
&gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct=
 grub_btrfs_key *key_in,<br>
&gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_=
btrfs_key *key_out,<br>
&gt; &gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_=
t root<br>
&gt; &gt; &gt; ...<br>
&gt; &gt; &gt; =C2=A0 grub_disk_addr_t addr =3D grub_le_to_cpu64 (root);<br=
>
&gt; &gt; Huh... I can give it a try, if time permits.<br>
&gt;<br>
&gt; If this works; assuming all the libgcc calls have been replaced<br>
&gt; appropriately with native code, there is no strong reason; that I<br>
&gt; can think off, to do 64bit LE grub. =C2=A0May the best solution win.<b=
r>
&gt;<br>
&gt; However in the long run, it does constrain grub bootloader from using<=
br>
&gt; any libgcc calls, thus impeding easy extensibility in the future for<b=
r>
&gt; this architecture.<br>
&gt;<br>
There are other reasons to replace libgcc as well. Main one is that libgcc =
may be compiled with options that use instructions unavailable at runtime. =
It already happened with libgcc using fpu for divisions. Adding libgcc func=
tions as needed is already needed so maintaining increase ia small.<br>


&gt; RP<br>
&gt;<br>
</p>
</div>

--bcaec5468c5165c50404f6406081--

