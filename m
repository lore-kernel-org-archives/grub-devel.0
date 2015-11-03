Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztfy6-0006Pz-Bz
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 13:06:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35415)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztfy1-0006PO-Pc
	for grub-devel@gnu.org; Tue, 03 Nov 2015 13:05:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztfy0-0008J5-AW
	for grub-devel@gnu.org; Tue, 03 Nov 2015 13:05:57 -0500
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:35164)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ztfxz-0008Iz-UL
	for grub-devel@gnu.org; Tue, 03 Nov 2015 13:05:56 -0500
Received: by wmll128 with SMTP id l128so94327625wml.0
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 10:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=EuGrjsRn40gZAhE+9KYzA3vvlGduJrWVX/k0VjaG2yo=;
	b=jNgbYOrmzlDLRGwzxJA4rPwpeoyz00Fpww4mAJYhoIuP/q7hxyuBbEN+nGoKAmODAE
	xeEtDhnOhdH/U+7IB+Go1fi2IlITMpIsdvcQCV374AGEqNTOpUnYEmk7DI6vMkbZ+uf2
	Xm7TTYhW0uILeJ93+PBtZ0jXFuT24tV25RvlgQ4PBIbgFER+KpXbyjADednpubFdxV4a
	iY6Y22t5V9bwyuFDM90TQ4ZuvIh7E9rI0jdQYUCZP+EnuMGJ7B3mvUCHne0qesY+sxZ3
	oUTnYARP2f+J+sKPOz/p3vjVwC0eZ7OaQB7QKbST/y4Bn2RIVzLAOY9MK2VGI6k3zmz1
	LApQ==
MIME-Version: 1.0
X-Received: by 10.28.9.204 with SMTP id 195mr22697732wmj.88.1446573955244;
	Tue, 03 Nov 2015 10:05:55 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 10:05:54 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 10:05:54 -0800 (PST)
In-Reply-To: <CAE2855t3OxR+N=U7pMhFr5R5UCfuK64vTBF=K69EOrU-k1zfMQ@mail.gmail.com>
References: <56362757.3070801@gmail.com>
	<CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
	<CAE2855t3OxR+N=U7pMhFr5R5UCfuK64vTBF=K69EOrU-k1zfMQ@mail.gmail.com>
Date: Tue, 3 Nov 2015 19:05:54 +0100
Message-ID: <CAEaD8JM-ztbnOwkJZF_dz4=5HgGh1scq_+gFvJN0fajGvs6y7Q@mail.gmail.com>
Subject: Re: [coreboot] Dell Dimension 8300 reboots when grub2 cbfs module is
	loaded
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Aaron Durbin <adurbin@google.com>
Content-Type: multipart/alternative; boundary=001a114428b0be671a0523a6bee9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22a
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	coreboot <coreboot@coreboot.org>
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
X-List-Received-Date: Tue, 03 Nov 2015 18:05:59 -0000

--001a114428b0be671a0523a6bee9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 3 nov. 2015 6:46 PM, "Aaron Durbin" <adurbin@google.com> a =C3=A9crit :
>
> On Tue, Nov 3, 2015 at 10:28 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > The code itself looks good but I'd like more details. Reading 0xfffffff=
f
> > shouldn't cause reboot. Why does it?
>
> It's probably implementation defined reading a multi-byte object from
> 4GiB-1. Does it wrap? Blow up the machine? Machine check? Transaction
> never gets terminated?
>
It would be interesting to find out. Since it's P4, it may be related to
PAE but paging is disabled when GRUB is active However it shouldn't hold
this patch. Andrei: go ahead, just please add reference to machine and cpu
in the comment and the fact that we have little idea what's going on.
> >
> > Le 1 nov. 2015 3:53 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a
=C3=A9crit :
> >>
> >> I was debugging problem reported by user on Dell Dimension 8300 - it
> >> rebooted when doing "ls -l". It turned out, the problem was triggered
by
> >> loading cbfs which probed for header. System has 2GB memory, and
attempt to
> >> read from address 0xffffffff caused instant reboot. 0xffffffff was
returned
> >> by read from non-existing address 0xfffffffc.
> >>
> >> The proof of concept patch below avoids it, but I wonder what the
proper
> >> fix is.
> >>
> >> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
> >> index a34eb88..a5a2fde 100644
> >> --- a/grub-core/fs/cbfs.c
> >> +++ b/grub-core/fs/cbfs.c
> >> @@ -344,8 +344,9 @@ init_cbfsdisk (void)
> >>
> >>    ptr =3D *(grub_uint32_t *) 0xfffffffc;
> >>    head =3D (struct cbfs_header *) (grub_addr_t) ptr;
> >> +  grub_dprintf ("cbfs", "head=3D%p\n", head);
> >>
> >> -  if (!validate_head (head))
> >> +  if (0xffffffff - ptr < sizeof (*head) || !validate_head (head))
> >>      return;
> >>
> >>    cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (head->romsize),
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > --
> > coreboot mailing list: coreboot@coreboot.org
> > http://www.coreboot.org/mailman/listinfo/coreboot

--001a114428b0be671a0523a6bee9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A03 nov. 2015 6:46 PM, &quot;Aaron Durbin&quot; &lt;<a href=3D"mailto=
:adurbin@google.com">adurbin@google.com</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; On Tue, Nov 3, 2015 at 10:28 AM, Vladimir &#39;phcoder&#39; Serbinenko=
<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt; The code itself looks good but I&#39;d like more details. Reading=
 0xffffffff<br>
&gt; &gt; shouldn&#39;t cause reboot. Why does it?<br>
&gt;<br>
&gt; It&#39;s probably implementation defined reading a multi-byte object f=
rom<br>
&gt; 4GiB-1. Does it wrap? Blow up the machine? Machine check? Transaction<=
br>
&gt; never gets terminated?<br>
&gt;<br>
It would be interesting to find out. Since it&#39;s P4, it may be related t=
o PAE but paging is disabled when GRUB is active However it shouldn&#39;t h=
old this patch. Andrei: go ahead, just please add reference to machine and =
cpu in the comment and the fact that we have little idea what&#39;s going o=
n.<br>
&gt; &gt;<br>
&gt; &gt; Le 1 nov. 2015 3:53 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit :<=
br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; I was debugging problem reported by user on Dell Dimension 83=
00 - it<br>
&gt; &gt;&gt; rebooted when doing &quot;ls -l&quot;. It turned out, the pro=
blem was triggered by<br>
&gt; &gt;&gt; loading cbfs which probed for header. System has 2GB memory, =
and attempt to<br>
&gt; &gt;&gt; read from address 0xffffffff caused instant reboot. 0xfffffff=
f was returned<br>
&gt; &gt;&gt; by read from non-existing address 0xfffffffc.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; The proof of concept patch below avoids it, but I wonder what=
 the proper<br>
&gt; &gt;&gt; fix is.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c<br>
&gt; &gt;&gt; index a34eb88..a5a2fde 100644<br>
&gt; &gt;&gt; --- a/grub-core/fs/cbfs.c<br>
&gt; &gt;&gt; +++ b/grub-core/fs/cbfs.c<br>
&gt; &gt;&gt; @@ -344,8 +344,9 @@ init_cbfsdisk (void)<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 ptr =3D *(grub_uint32_t *) 0xfffffffc;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 head =3D (struct cbfs_header *) (grub_addr_t) pt=
r;<br>
&gt; &gt;&gt; +=C2=A0 grub_dprintf (&quot;cbfs&quot;, &quot;head=3D%p\n&quo=
t;, head);<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; -=C2=A0 if (!validate_head (head))<br>
&gt; &gt;&gt; +=C2=A0 if (0xffffffff - ptr &lt; sizeof (*head) || !validate=
_head (head))<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (he=
ad-&gt;romsize),<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; _______________________________________________<br>
&gt; &gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><=
br>
&gt; &gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
>https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; --<br>
&gt; &gt; coreboot mailing list: <a href=3D"mailto:coreboot@coreboot.org">c=
oreboot@coreboot.org</a><br>
&gt; &gt; <a href=3D"http://www.coreboot.org/mailman/listinfo/coreboot">htt=
p://www.coreboot.org/mailman/listinfo/coreboot</a><br>
</p>

--001a114428b0be671a0523a6bee9--

