Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZV1PK-0001ik-DC
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2015 13:56:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33764)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZV1PG-0001hv-Lg
	for grub-devel@gnu.org; Thu, 27 Aug 2015 13:56:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZV1PE-0007Go-SJ
	for grub-devel@gnu.org; Thu, 27 Aug 2015 13:56:10 -0400
Received: from mail-yk0-x243.google.com ([2607:f8b0:4002:c07::243]:35248)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZV1PE-0007GU-LO
	for grub-devel@gnu.org; Thu, 27 Aug 2015 13:56:08 -0400
Received: by ykba134 with SMTP id a134so2181856ykb.2
	for <grub-devel@gnu.org>; Thu, 27 Aug 2015 10:56:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=vj1EOPqdBy6kpiQKFIwMtDk2pjWmvHDxIwPyWYv5uMc=;
	b=Rg5ETY7dfGBZMViu2iHw5Kg5BKFD5Sfmc5lsh09wW8oYWwjYwDBSzGrZ4uBTuXTnSs
	byXvZUDIMSCSFaRrzQoRsaw2oFxo/Ea0hExbCgSwH9KO27GZwkdxRSiYA7J5o6ytbdsr
	WVvMGbuifozHbLL93iymtQxdagnnvqMyMvlpBatKqlli9JXNTbblustgrmePR/fP5cjq
	5gWWsyqtZqc9s1G8sRsNcnfNxOcn/wFyea+h9blmJawrp4rhJIFkVDH64Hsm4924Tfqj
	NYjfMA78p9hWavS0cfYDWRXB/BE2DFmuvzsuiQ7PlPX7//pCSfMexGCH8GmnSmb1nxWc
	1NoA==
MIME-Version: 1.0
X-Received: by 10.52.181.2 with SMTP id ds2mr5683165vdc.78.1440698167863; Thu,
	27 Aug 2015 10:56:07 -0700 (PDT)
Received: by 10.31.204.7 with HTTP; Thu, 27 Aug 2015 10:56:07 -0700 (PDT)
In-Reply-To: <55DF48FB020000780009D83F@prv-mh.provo.novell.com>
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-23-git-send-email-daniel.kiper@oracle.com>
	<55DF28E6020000780009D6E4@prv-mh.provo.novell.com>
	<20150827151054.GI10944@olila.local.net-space.pl>
	<55DF48FB020000780009D83F@prv-mh.provo.novell.com>
Date: Thu, 27 Aug 2015 11:56:07 -0600
Message-ID: <CAKcyEGpdnJUXA=uW4cNdcLn9xS7fUDowzzCbhn6c1yTh4WkPGg@mail.gmail.com>
Subject: Re: [PATCH v2 22/23] x86: make Xen early boot code relocatable
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec548a88f86324a051e4eae46
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::243
Cc: Juergen Gross <JGross@suse.com>, wei.liu2@citrix.com,
	Ian Campbell <ian.campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	andrew.cooper3@citrix.com, Daniel Kiper <daniel.kiper@oracle.com>,
	Roy Franz <roy.franz@linaro.org>, ning.sun@intel.com,
	david.vrabel@citrix.com, Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	keir@xen.org, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, Fu Wei <fu.wei@linaro.org>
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
X-List-Received-Date: Thu, 27 Aug 2015 17:56:12 -0000

--bcaec548a88f86324a051e4eae46
Content-Type: text/plain; charset=UTF-8

On Thu, Aug 27, 2015 at 9:29 AM, Jan Beulich <JBeulich@suse.com> wrote:

> >>> On 27.08.15 at 17:10, <daniel.kiper@oracle.com> wrote:
> > On Thu, Aug 27, 2015 at 07:12:38AM -0600, Jan Beulich wrote:
> >> >>> On 20.07.15 at 16:29, <daniel.kiper@oracle.com> wrote:
> >> >          /* Copy bootstrap trampoline to low memory, below 1MB. */
> >> > -        mov     $sym_phys(trampoline_start),%esi
> >> > +        lea     sym_offset(trampoline_start)(%ebp),%esi
> >> >          mov     $trampoline_end - trampoline_start,%ecx
> >> >          rep     movsb
> >> >
> >>
> >> The latest at this final hunk I'm getting tired (and upset). I'd much
> >> rather not touch all this code in these fragile ways, and instead
> >> require Xen to be booted without grub2 on badly written firmware
> >> like the one on the machine you quote in the description.
> >
> > Let's start discussion from here. My further work on this patch series
> > is pointless until we do not agree details in this case.
> >
> > So, I agree that any software (including firmware) should not use
> > precious resources (i.e. low memory in that case) if it is not strictly
> > required. And I do not think so that latest UEFI implementations
> > on new hardware really need this low memory to survive (at least page
> > tables could be put anywhere above low memory). However, in case of
> > UEFI it is a wish of smart people not requirement set by spec. I was
> > checking UEFI docs a few times but I was not able to find anything
> > which says that e.g. "...developer MUST allocate memory outside of low
> > memory ...". Even I have not found any suggestion about that. However,
> > I must admit that I do not know whole UEFI spec, so, if you know
> something
> > which is similar to above please tell me where it is (title, revision,
> > page, paragraph, etc.). Hence, if there is not strict requirement in
> > regards to memory allocation in specs we are lost. Of course we can
> > encourage people to not do nasty things but I do not believe that many
> > will listen. So, sadly, I suppose that we will see more and more machines
> > in the wild which are "broken" (well, let's say do not align to good
> > practices).
> >
> > On the other hand I think that we should not assume that a given memory
> > region (in our case starting at 1 MiB) is (or will be) available in every
> > machine. I have not seen anything which says that it is true. We should
> > stop doing that even if it works right now. I think that it works by
> > chance and there is a chance that it will stop working one day because
> > somebody will discover that he or she can put there e.g. device or hole.
> >
> > Last but not least. I suppose that Xen users and especially distros will
> > complain when they are not able to use GRUB2 with Xen on every platform
> > just because somebody (i.e. platform designers, developers, or whatever)
> > do not accept our beliefs or we require that platform must obey rules
> > (i.e. memory map requirements) which are specified nowhere.
>
> You're right, there's no such requirement on memory use in the spec.
> But you're missing the point. Supporting grub2 on UEFI is already a
> hack (ignoring all intentions EFI had from its first days). And now
> you've found an environment where that hack needs another hack
> (in Xen) to actually work. That's too much hackery for my taste, the
> more that things on this system can (afaict) work quite okay (without
> grub2, or with using its chainloader mechanism).
>
> If you advocate direct booting ( no boot loader)  on production machines I
wont argue much, as long as there is good recovery tools to deal with
failed boots (grub does this very well, I am not aware of anything
comparable that is pure efi). however the other use case which care more
about is dual booting. I am a novice when it comes to Xen, although
otherwise competent. The test machines I have for playing with Xen are also
used for other tests, some of which require raw hardware support, so I want
the ability to use a boot menu. I am aware of refit, but it does not have
serial support which makes automating testing more difficult. and I have
not yet got ipxe to successfully boot Xen (although this is purely because
I have not yet devoted enough time to that project and I am not yet
familiar with how Xen boots).

So no, I'm still not convinced of the need for this patch.
>

I am at a loss for alternatives. Yes grub on efi violates the spirit of
efi. Propose a better way forward rather than deriding those who have found
a successful, portable way around the limitations of efi implementations.

>
> Jan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--bcaec548a88f86324a051e4eae46
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><div class=3D"gmail_quo=
te">On Thu, Aug 27, 2015 at 9:29 AM, Jan Beulich <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:JBeulich@suse.com" target=3D"_blank">JBeulich@suse.com</a>&gt=
;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D"">&gt;&gt;=
&gt; On 27.08.15 at 17:10, &lt;<a href=3D"mailto:daniel.kiper@oracle.com">d=
aniel.kiper@oracle.com</a>&gt; wrote:<br>
&gt; On Thu, Aug 27, 2015 at 07:12:38AM -0600, Jan Beulich wrote:<br>
&gt;&gt; &gt;&gt;&gt; On 20.07.15 at 16:29, &lt;<a href=3D"mailto:daniel.ki=
per@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br>
</span><div><div class=3D"h5">&gt;&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 /* Copy bootstrap trampoline to low memory, below 1MB. */<br>
&gt;&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 mov=C2=A0 =C2=A0 =C2=A0$sym_phys=
(trampoline_start),%esi<br>
&gt;&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 lea=C2=A0 =C2=A0 =C2=A0sym_offse=
t(trampoline_start)(%ebp),%esi<br>
&gt;&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mov=C2=A0 =C2=A0 =C2=A0$tra=
mpoline_end - trampoline_start,%ecx<br>
&gt;&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rep=C2=A0 =C2=A0 =C2=A0movs=
b<br>
&gt;&gt; &gt;<br>
&gt;&gt;<br>
&gt;&gt; The latest at this final hunk I&#39;m getting tired (and upset). I=
&#39;d much<br>
&gt;&gt; rather not touch all this code in these fragile ways, and instead<=
br>
&gt;&gt; require Xen to be booted without grub2 on badly written firmware<b=
r>
&gt;&gt; like the one on the machine you quote in the description.<br>
&gt;<br>
&gt; Let&#39;s start discussion from here. My further work on this patch se=
ries<br>
&gt; is pointless until we do not agree details in this case.<br>
&gt;<br>
&gt; So, I agree that any software (including firmware) should not use<br>
&gt; precious resources (i.e. low memory in that case) if it is not strictl=
y<br>
&gt; required. And I do not think so that latest UEFI implementations<br>
&gt; on new hardware really need this low memory to survive (at least page<=
br>
&gt; tables could be put anywhere above low memory). However, in case of<br=
>
&gt; UEFI it is a wish of smart people not requirement set by spec. I was<b=
r>
&gt; checking UEFI docs a few times but I was not able to find anything<br>
&gt; which says that e.g. &quot;...developer MUST allocate memory outside o=
f low<br>
&gt; memory ...&quot;. Even I have not found any suggestion about that. How=
ever,<br>
&gt; I must admit that I do not know whole UEFI spec, so, if you know somet=
hing<br>
&gt; which is similar to above please tell me where it is (title, revision,=
<br>
&gt; page, paragraph, etc.). Hence, if there is not strict requirement in<b=
r>
&gt; regards to memory allocation in specs we are lost. Of course we can<br=
>
&gt; encourage people to not do nasty things but I do not believe that many=
<br>
&gt; will listen. So, sadly, I suppose that we will see more and more machi=
nes<br>
&gt; in the wild which are &quot;broken&quot; (well, let&#39;s say do not a=
lign to good<br>
&gt; practices).<br>
&gt;<br>
&gt; On the other hand I think that we should not assume that a given memor=
y<br>
&gt; region (in our case starting at 1 MiB) is (or will be) available in ev=
ery<br>
&gt; machine. I have not seen anything which says that it is true. We shoul=
d<br>
&gt; stop doing that even if it works right now. I think that it works by<b=
r>
&gt; chance and there is a chance that it will stop working one day because=
<br>
&gt; somebody will discover that he or she can put there e.g. device or hol=
e.<br>
&gt;<br>
&gt; Last but not least. I suppose that Xen users and especially distros wi=
ll<br>
&gt; complain when they are not able to use GRUB2 with Xen on every platfor=
m<br>
&gt; just because somebody (i.e. platform designers, developers, or whateve=
r)<br>
&gt; do not accept our beliefs or we require that platform must obey rules<=
br>
&gt; (i.e. memory map requirements) which are specified nowhere.<br>
<br>
</div></div>You&#39;re right, there&#39;s no such requirement on memory use=
 in the spec.<br>
But you&#39;re missing the point. Supporting grub2 on UEFI is already a<br>
hack (ignoring all intentions EFI had from its first days). And now<br>
you&#39;ve found an environment where that hack needs another hack<br>
(in Xen) to actually work. That&#39;s too much hackery for my taste, the<br=
>
more that things on this system can (afaict) work quite okay (without<br>
grub2, or with using its chainloader mechanism).<br>
<br></blockquote><div>If you advocate direct booting ( no boot loader) =C2=
=A0on production machines I wont argue much, as long as there is good recov=
ery tools to deal with failed boots (grub does this very well, I am not awa=
re of anything comparable that is pure efi). however the other use case whi=
ch care more about is dual booting. I am a novice when it comes to Xen, alt=
hough otherwise competent. The test machines I have for playing with Xen ar=
e also used for other tests, some of which require raw hardware support, so=
 I want the ability to use a boot menu. I am aware of refit, but it does no=
t have serial support which makes automating testing more difficult. and I =
have not yet got ipxe to successfully boot Xen (although this is purely bec=
ause I have not yet devoted enough time to that project and I am not yet fa=
miliar with how Xen boots).</div><div><br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">
So no, I&#39;m still not convinced of the need for this patch.<br></blockqu=
ote><div><br></div><div>I am at a loss for alternatives. Yes grub on efi vi=
olates the spirit of efi. Propose a better way forward rather than deriding=
 those who have found a successful, portable way around the limitations of =
efi implementations.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
Jan<br>
</font></span><div class=3D"HOEnZb"><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div></div></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>=
<div class=3D"gmail_signature"><div>--</div><div><div>Ben Hildred</div><div=
>Automation Support Services</div></div><div>303 815 6721</div></div>
</div></div>

--bcaec548a88f86324a051e4eae46--

