Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkEi8-00024b-Gg
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 05:06:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkEi5-000241-R5
	for grub-devel@gnu.org; Mon, 29 Sep 2008 05:06:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkEi2-000234-DR
	for grub-devel@gnu.org; Mon, 29 Sep 2008 05:06:28 -0400
Received: from [199.232.76.173] (port=36675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkEi2-00022t-1g
	for grub-devel@gnu.org; Mon, 29 Sep 2008 05:06:26 -0400
Received: from fk-out-0910.google.com ([209.85.128.188]:57870)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1KkEi0-00043K-2f
	for grub-devel@gnu.org; Mon, 29 Sep 2008 05:06:25 -0400
Received: by fk-out-0910.google.com with SMTP id 18so2014762fkq.10
	for <grub-devel@gnu.org>; Mon, 29 Sep 2008 02:06:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=nimsANDlMHAAO9aS4ZYtP2bmFygXpwgat/hyaVt6obg=;
	b=wbX/rOSNn4mQHqT1Mb1g/VhvZKM0PIIWkUYS89M+SzBAm8Cwzw7AgiT/JJW1PsS9HD
	vr2QX3K1U8L4FvrO49zt9bkwK5nNCKuCPvlfxHVeCLQ44eb7/8qK2atDA8KkA2CiCId7
	xQBmAU/+eWF3ohS5jn4QLxIMH6HkU6IdzlOtw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=XJrJYjySQPS24g39i3H9ChW97p77nyx1ehiu70CImsbMEGnAqkdcevKulpXUSIajw3
	N+evqVPlBE0+G2Q2TWyEtvefpEnXyOpkQdaQTcJaf7mHmUnFT9k1RpnXqMK5r4n1kN8x
	hOdBnvvIjCiOO9YFhkaC1JfN4Q2rq+mewkXpc=
Received: by 10.180.231.20 with SMTP id d20mr2114867bkh.68.1222679183169;
	Mon, 29 Sep 2008 02:06:23 -0700 (PDT)
Received: by 10.180.237.14 with HTTP; Mon, 29 Sep 2008 02:06:23 -0700 (PDT)
Message-ID: <48f46e890809290206t69b76324n676f7f70a07afe3@mail.gmail.com>
Date: Mon, 29 Sep 2008 19:06:23 +1000
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080928144648.GB26133@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_31179_14921293.1222679183172"
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
	<20080928144648.GB26133@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bug-fix elf.c powerpc ieee1275
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Sep 2008 09:06:30 -0000

------=_Part_31179_14921293.1222679183172
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Explanation.

It seems to be a case of  spurious line that got back into grub_elf32_load
and grub_elf64_load, nested function.

    if (load_hook && load_hook (phdr, &load_addr))
      return 1;
    load_addr = phdr->p_paddr;

That sequence did not make sense to me, it overwrites the correct value of
load_addr from the preceding line.

Briefly -

with set debug=elf

Result -
 for the bug -
..kernel/elf.c:429 Loading segment at 0x0 size 6ae0c8
 fails to load kernel at 0x0 as expected.

 the fix /* load_addr = phdr->p_paddr; */
..kernel/elf.c:429 Loading segment at 0x1400000 size 6ae0c8
  loads kernel

----------------------

Details -

Both 32bit ibook G4 and 64bit powerpc G5 were affected, and failed to load
linux kernel.

I rechecked and got some debug results to illustrate, hand copied from boot
screen.

I  used grub_dprintf("elfpxw","phdr->p_paddr=%llx,
load_addr=%x\n",phdr->p_paddr,load_addr);

In grub_elf64_load as used by my powerpc64 g5.

The debugging outputs shown as they occur in sequence with the code (approx
line umbers)

    if (load_hook && load_hook (phdr, &load_addr))
      return 1;

..kernel/elf.c:421 phdr->p_paddr= c000000000000000 load_addr= 1400000

/* spurious line overwrites load_addr value from load_hook*/
    load_addr = phdr->p_paddr;

..kernel/elf.c:424 phdr->p_paddr= c000000000000000 load_addr= 0

    grub_dprintf ("elfpxw", "Loading segment at 0x%llx, size 0x%llx\n",
          (unsigned long long) load_addr,
          (unsigned long long) phdr->p_memsz);

..kernel/elf.c:429 Loading segment at 0x0 size 6ae0c8

 - load kernel at 0x0 fails as expected

=========
The correct result with /* load_addr = phdr->p_paddr;*/

    if (load_hook && load_hook (phdr, &load_addr))
      return 1;
 phdr->p_paddr= c000000000000000 load_addr= 1400000
/*    load_addr = phdr->p_paddr;  */
 phdr->p_paddr= c000000000000000 load_addr= 1400000
  Loading segment at 0x1400000 size 6ae0c8

 - load kernel at 0x1400000 succeeds.
=========
peter cros.



On Mon, Sep 29, 2008 at 12:46 AM, Robert Millan <rmh@aybabtu.com> wrote:

> On Mon, Sep 29, 2008 at 12:42:36AM +1000, peter cros wrote:
> > Hi,
> >
> > There is a bug in /kern/elf.c/ (target powerpc, platform ieee1275),
> > causing load linux to fail on my powerpc64 g5 and ibook g4 32bit.
> >
> > Here is a diff of the fix I found necessary for rev 1878 (bug has existed
> in
> > previous versions).
> >
> > It was a one liner -
> >
> > diff -pu grubsvn/kern grubtry/kern/elf.c
> > ---------------------------------------------
> > --- grubsvn/kern/elf.c    2008-09-28 17:27:56.000000000 +1000
> > +++ grubtry/kern/elf.c    2008-09-28 23:16:38.000000000 +1000
> > @@ -234,7 +234,7 @@ grub_elf32_load (grub_elf_t _elf, grub_e
> >
> >      if (load_hook && load_hook (phdr, &load_addr))
> >        return 1;
> > -    load_addr = phdr->p_paddr;
> > +/** pxwdebug - not required -  load_addr = phdr->p_paddr; **/
>
> Hi,
>
> Thanks for pointing this out.  Unless someone understands your change,
> we'd need you to explain why this line isn't necessary, and why it was
> causing trouble.
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_31179_14921293.1222679183172
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">Explanation.<br><br>It seems to be a case of&nbsp; spurious line that got back into grub_elf32_load and grub_elf64_load, nested function.<br><br>&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br>
&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr; <br><br>That sequence did not make sense to me, it overwrites the correct value of load_addr from the preceding line.<br><br>Briefly -<br><br>with set debug=elf<br><br>Result -<br>&nbsp;for the bug -<br>
..kernel/elf.c:429 Loading segment at 0x0 size 6ae0c8 <br>&nbsp;fails to load kernel at 0x0 as expected.<br><br>&nbsp;the fix /* load_addr = phdr-&gt;p_paddr; */<br>..kernel/elf.c:429 Loading segment at 0x1400000 size 6ae0c8<br>&nbsp; loads kernel<br>
<br>----------------------<br><br>Details - <br><br>Both 32bit ibook G4 and 64bit powerpc G5 were affected, and failed to load linux kernel.<br><br>I rechecked and got some debug results to illustrate, hand copied from boot screen.<br>
<br>I&nbsp; used grub_dprintf(&quot;elfpxw&quot;,&quot;phdr-&gt;p_paddr=%llx, load_addr=%x\n&quot;,phdr-&gt;p_paddr,load_addr);<br><br>In grub_elf64_load as used by my powerpc64 g5. <br><br>The debugging outputs shown as they occur in sequence with the code (approx line umbers)<br>
<br>&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br><br>..kernel/elf.c:421 phdr-&gt;p_paddr= c000000000000000 load_addr= 1400000<br><br>/* spurious line overwrites load_addr value from load_hook*/<br>
&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr; <br><br>..kernel/elf.c:424 phdr-&gt;p_paddr= c000000000000000 load_addr= 0<br><br>&nbsp;&nbsp;&nbsp; grub_dprintf (&quot;elfpxw&quot;, &quot;Loading segment at 0x%llx, size 0x%llx\n&quot;,<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; (unsigned long long) load_addr,<br>
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; (unsigned long long) phdr-&gt;p_memsz);<br><br>..kernel/elf.c:429 Loading segment at 0x0 size 6ae0c8 <br><br>&nbsp;- load kernel at 0x0 fails as expected<br><br>=========<br>The correct result with /* load_addr = phdr-&gt;p_paddr;*/<br>
&nbsp;<br>&nbsp;&nbsp;&nbsp; if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 1;<br>&nbsp;phdr-&gt;p_paddr= c000000000000000 load_addr= 1400000<br>/*&nbsp;&nbsp;&nbsp; load_addr = phdr-&gt;p_paddr;&nbsp; */<br>&nbsp;phdr-&gt;p_paddr= c000000000000000 load_addr= 1400000<br>
&nbsp; Loading segment at 0x1400000 size 6ae0c8<br><br>&nbsp;- load kernel at 0x1400000 succeeds.<br>=========<br>peter cros.<br><br><br><br><div class="gmail_quote">On Mon, Sep 29, 2008 at 12:46 AM, Robert Millan <span dir="ltr">&lt;<a href="mailto:rmh@aybabtu.com" target="_blank">rmh@aybabtu.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div>On Mon, Sep 29, 2008 at 12:42:36AM +1000, peter cros wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; There is a bug in /kern/elf.c/ (target powerpc, platform ieee1275),<br>
&gt; causing load linux to fail on my powerpc64 g5 and ibook g4 32bit.<br>
&gt;<br>
&gt; Here is a diff of the fix I found necessary for rev 1878 (bug has existed in<br>
&gt; previous versions).<br>
&gt;<br>
&gt; It was a one liner -<br>
&gt;<br>
&gt; diff -pu grubsvn/kern grubtry/kern/elf.c<br>
&gt; ---------------------------------------------<br>
&gt; --- grubsvn/kern/elf.c &nbsp; &nbsp;2008-09-28 17:27:56.000000000 +1000<br>
&gt; +++ grubtry/kern/elf.c &nbsp; &nbsp;2008-09-28 23:16:38.000000000 +1000<br>
&gt; @@ -234,7 +234,7 @@ grub_elf32_load (grub_elf_t _elf, grub_e<br>
&gt;<br>
&gt; &nbsp; &nbsp; &nbsp;if (load_hook &amp;&amp; load_hook (phdr, &amp;load_addr))<br>
&gt; &nbsp; &nbsp; &nbsp; &nbsp;return 1;<br>
&gt; - &nbsp; &nbsp;load_addr = phdr-&gt;p_paddr;<br>
&gt; +/** pxwdebug - not required - &nbsp;load_addr = phdr-&gt;p_paddr; **/<br>
<br>
</div>Hi,<br>
<br>
Thanks for pointing this out. &nbsp;Unless someone understands your change,<br>
we&#39;d need you to explain why this line isn&#39;t necessary, and why it was<br>
causing trouble.<br>
<br>
--<br>
Robert Millan<br>
<br>
 &nbsp;The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide when (and<br>
 &nbsp;how) you may access your data; but nobody&#39;s threatening your freedom: we<br>
 &nbsp;still allow you to remove your data and not access it at all.&quot;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org" target="_blank">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div>

------=_Part_31179_14921293.1222679183172--


