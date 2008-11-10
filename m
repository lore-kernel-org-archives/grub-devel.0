Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KzWVi-0005xp-DC
	for mharc-grub-devel@gnu.org; Mon, 10 Nov 2008 08:08:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KzWVg-0005xb-Hk
	for grub-devel@gnu.org; Mon, 10 Nov 2008 08:08:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KzWVf-0005xL-4f
	for grub-devel@gnu.org; Mon, 10 Nov 2008 08:08:52 -0500
Received: from [199.232.76.173] (port=54858 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KzWVf-0005xI-1a
	for grub-devel@gnu.org; Mon, 10 Nov 2008 08:08:51 -0500
Received: from wf-out-1314.google.com ([209.85.200.170]:60206)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1KzWVe-0005si-Gl
	for grub-devel@gnu.org; Mon, 10 Nov 2008 08:08:51 -0500
Received: by wf-out-1314.google.com with SMTP id 28so2444729wfc.24
	for <grub-devel@gnu.org>; Mon, 10 Nov 2008 05:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=bzVnpdC/5dmzQNCZy2M2Y9yEuUEyS+cMlXFelNYbRCA=;
	b=RESHC+pma/AwicbX+KLVxA4FB4F9fsUAIutx5k8B5PkTbeFdHwyPLa/D0WA1ZGiAok
	mf9tSNjUrwS6nu46ejAYBFlzwLV7MS8/qJROpQGOnCiaf9X6x0J4LV/5zoeH7Nuop6WF
	IpO2AIRqM6nFtUxvhjxSdeNBZVvOIf5e7LVNs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=pCo3R6Xh3OUCCHSL1JScwhs2v0tGfdocbjmBWn2EXbBwYZminQ6HkzxGE/k+mU42e9
	8S51SKeDCJoPYUMNdWaeiR/3N792irvpgtb80djyxrlhrKH2zwdHjjRD7kDoqGAPpOaN
	6RDUuJ99UbOW71zYwFPgatpT5GnOfhlUCsvz8=
Received: by 10.143.8.17 with SMTP id l17mr2393187wfi.173.1226322526892;
	Mon, 10 Nov 2008 05:08:46 -0800 (PST)
Received: by 10.142.214.16 with HTTP; Mon, 10 Nov 2008 05:08:46 -0800 (PST)
Message-ID: <da3a2a260811100508k4fca307dwf76faa2fdc294654@mail.gmail.com>
Date: Mon, 10 Nov 2008 08:08:46 -0500
From: "James Shewey" <jdshewey@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <637281.67639.qm@web31604.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_89007_3894962.1226322526882"
References: <637281.67639.qm@web31604.mail.mud.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Mon, 10 Nov 2008 13:08:52 -0000

------=_Part_89007_3894962.1226322526882
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I have been trying to get windows and OS X to boot on my Mac Book Pro
(booting grub2 natively -- no chainloading) but have been unable to get it
to boot chainloaded objects. I haven't really been able to troubleshoot it
yet. I am using a CVS build, but it is about 5 weeks old now. I just haven't
had a chance to troubleshoot this any further because I have been busy
moving, so take this for what it is worth.

James

On Sat, Nov 8, 2008 at 12:26 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:

> Hi,
>
>
>
> ----- Original Message ----
> > From: Viswesh S <viswesh_vichu@yahoo.com>
> > To: The development of GRUB 2 <grub-devel@gnu.org>
> > Sent: Tuesday, 14 October, 2008 5:04:53 PM
> > Subject: Re: Windows,grub and grub2
> >
> > Hi,
> >
> >
> >
> > ----- Original Message ----
> > > From: Bean
> > > To: The development of GRUB 2
> > > Sent: Monday, 29 September, 2008 4:20:57 PM
> > > Subject: Re: Windows,grub and grub2
> > >
> > > On Mon, Sep 29, 2008 at 1:18 PM, Viswesh S wrote:
> > > > Hi,
> > > >
> > > >
> > > >
> > > > ----- Original Message ----
> > > >> From: Bean
> > > >> To: The development of GRUB 2
> > > >> Sent: Tuesday, 23 September, 2008 7:20:49 PM
> > > >> Subject: Re: Windows,grub and grub2
> > > >>
> > > >> On Tue, Sep 23, 2008 at 4:23 PM, Viswesh S wrote:
> > > >> >
> > > >> >
> > > >> >
> > > >> >
> > > >> > ----- Original Message ----
> > > >> >> From: Bean
> > > >> >> To: The development of GRUB 2
> > > >> >> Sent: Monday, 22 September, 2008 9:10:26 AM
> > > >> >> Subject: Re: Windows,grub and grub2
> > > >> >>
> > > >> >> On Tue, Sep 9, 2008 at 2:00 PM, Viswesh S wrote:
> > > >> >> > Below is the dump of screen output while chainloading the
> ntfsnew
> > file.
> > > >> >> > ***************************************
> > > >> >> > DI=CFF0 SI=07EE BP=1FF0 SP=1FE8 BX=0000 DX=0000 CX=0000 AX=0000
> > > >> >> > CS=0000 SS=0000 DS=0000 ES=0000 FG=0246 IP=7C57
> > > >> >> >
> > > >> >> > DI=7FF0 SI=07EE BP=1FF0 SP=7BF4 BX=55AA DX=0000 CX=0000 AX=0100
> > CX=07C0
> > > >> >> > DS=07C0 ES=0000 FG=0007 IP=0082
> > > >> >> > ******************************************
> > > >> >> > Could you please let me know the way to disassemble the binary
> file
> > > without
> > > >> >> > any header.The way in which you decoded the boot record.
> > > >> >> >
> > > >> >> > Also one more thing to let you know is that,
> > > >> >> >
> > > >> >> > with the grub-1.96 ( without the chainloader patch of
> > disk->dev->read()
> > > ) ,
> > > >> >> > with windows2003 in partition 1 and linux in partition 3, when
> we
> > > >> chainload,
> > > >> >> > if we look at the partition table passed to another bootloader
> ie
> > > location
> > > >> >> > 0x7be - we can see that it is junk, but the surprising point is
> that,
> > in
> > > >> >> > this case as I have mentioned in my first mail, windows boots
> up from
> > > >> >> > grub2.So it is that the partition table is not required for the
> > > chainloader
> > > >> >> > thing and just the boot record is sufficient
> > > >> >>
> > > >> >> Hi,
> > > >> >>
> > > >> >> Oh, sorry for another long delay. I disassemble the file with
> ida,
> > > >> >> which is an amazing tool. I don't know if there is open source
> > > >> >> alternative, please let me know if you find one.
> > > >> >>
> > > >> >> The output from ida is in masm format, I modify it a bit so that
> it
> > > >> >> can be compiled using nasm. Please note that nasm doesn't
> generate the
> > > >> >> same binary file as original one, but you can get an idea what it
> > > >> >> does.
> > > >> >>
> > > >> >> From the output, the program fails at the second int 13 call, int
> > > >> >> 13/ah = 48h. Although I notice that DL=0, which is not supposed
> to
> > > >> >> happen. Perhaps you can add a grub_printf in
> grub_chainloader_boot to
> > > >> >> show the value of boot drive:
> > > >> >>
> > > >> >> static grub_err_t
> > > >> >> grub_chainloader_boot (void)
> > > >> >> {
> > > >> >>  grub_printf ("boot_drive=%d\n", boot_drive);
> > > >> >>  grub_chainloader_real_boot (boot_drive, boot_part_addr);
> > > >> >>
> > > >> >>  /* Never reach here.  */
> > > >> >>  return GRUB_ERR_NONE;
> > > >> >> }
> > > >> >>
> > > >> >> --
> > > >> >> Bean
> > > >> >>
> > > >> >>
> > > >> >
> > > >> > Hi,
> > > >> >
> > > >> > The value of boot drive is 0x80.
> > > >> >
> > > >> > This was the same value in disk->drive also.
> > > >>
> > > >> Hi,
> > > >>
> > > >> Interesting, perhaps %dx is changed somewhere. Please try the
> > > >> following patch, it dumps the value of %dx just before jumping to
> the
> > > >> boot sector.
> > > >>
> > > >> --
> > > >> Bean
> > > >
> > > > The patch works and now Windows is booting perfectly fine from Grub2.
> > > >
> > > > I will go through the assembly and try to understand what
> modifications you
> > > have done.So there is a problem in Grub2 code, which needs to be fixed
> ?
> > > >
> > > > Till this point, I was chainloading grub from Grub2 and then
> chainloading
> > > Windows2008 from it.
> > > >
> > > > Thanks for the consistent help till this point and for the future
> also.
> > >
> > > Hi,
> > >
> > > That's strange, the patch doesn't do anything except output the value
> of dx:
> > >
> > >    /* set up to pass boot drive */
> > >    popl    %edx
> > > +    movl    %edx, %edi
> > >
> > >    /* ESI must point to a partition table entry */
> > >    popl    %esi
> > >
> > >    call    prot_to_real
> > >    .code16
> > > +
> > > +    push    %dx
> > > +    call    hex_out
> > > +    push    %di
> > > +    call    hex_out
> > > +
> > >    ljmp    $0, $GRUB_MEMORY_MACHINE_BOOT_LOADER_ADDR
> > > +
> > > +hex_out:
> > > +    pushw    %bp
> > > +    movw    %sp, %bp
> > > +    pushaw
> > > +    movb    $0xE, %ah
> > > +    movw    $7, %bx
> > > +    movw    $4, %cx
> > > +    movw    4(%bp), %dx
> > > +1:
> > > +    rol    $4, %dx
> > > +    movb    %dl, %al
> > > +    andb    $0xF, %al
> > > +    cmpb    $10, %al
> > > +    jb    2f
> > > +    subb    $('0'-'A'+10), %al
> > > +2:
> > > +    addb    $'0', %al
> > > +    int    $0x10
> > > +    loop    1b
> > > +    movb    $' ', %al
> > > +    int    $0x10
> > > +    popaw
> > > +    popw    %bp
> > > +    ret    $2
> > >    .code32
> > >
> > > #include "../loader.S"
> > >
> > > Perhaps you can try:
> > >
> > > 1, %edi is used as backup register in case %edx is changed by
> > > prot_to_real, you can remove "movl %edx, %edi", "push %di", "call
> > > hex_out" and see if it still works.
> > >
> > > 2, It's possible that the bug is position related, replace "push %dx",
> > > "call hex_out" with equal number of nop and see what happens.
> > >
> > > --
> > > Bean
> > >
> >
> > We can remove the patch completely, without putting nop also, but just
> comment
> > out the following code
> >
> > /*
> >     xorl    %eax, %eax
> >     call    EXT_C(grub_gate_a20)
> > */
> >
> > This is the only difference and when I comment out this, Windows boots up
> from
> > Grub2.
> >
> > Regards,
> > Viswesh
> >
> >
>
> So is this a bug in grub2 ?
>
> Can you people confirm this ?
>
> Viswesh
>
>
>
>      Add more friends to your messenger and enjoy! Go to
> http://messenger.yahoo.com/invite/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_89007_3894962.1226322526882
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I have been trying to get windows and OS X to boot on my Mac Book Pro&nbsp; (booting grub2 natively -- no chainloading) but have been unable to get it to boot chainloaded objects. I haven&#39;t really been able to troubleshoot it yet. I am using a CVS build, but it is about 5 weeks old now. I just haven&#39;t had a chance to troubleshoot this any further because I have been busy moving, so take this for what it is worth.<br>
<br>James<br><br><div class="gmail_quote">On Sat, Nov 8, 2008 at 12:26 PM, Viswesh S <span dir="ltr">&lt;<a href="mailto:viswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</a>&gt;</span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hi,<br>
<br>
<br>
<br>
----- Original Message ----<br>
&gt; From: Viswesh S &lt;<a href="mailto:viswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</a>&gt;<br>
&gt; To: The development of GRUB 2 &lt;<a href="mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;<br>
&gt; Sent: Tuesday, 14 October, 2008 5:04:53 PM<br>
&gt; Subject: Re: Windows,grub and grub2<br>
&gt;<br>
&gt; Hi,<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; ----- Original Message ----<br>
&gt; &gt; From: Bean<br>
&gt; &gt; To: The development of GRUB 2<br>
&gt; &gt; Sent: Monday, 29 September, 2008 4:20:57 PM<br>
&gt; &gt; Subject: Re: Windows,grub and grub2<br>
&gt; &gt;<br>
&gt; &gt; On Mon, Sep 29, 2008 at 1:18 PM, Viswesh S wrote:<br>
&gt; &gt; &gt; Hi,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; ----- Original Message ----<br>
&gt; &gt; &gt;&gt; From: Bean<br>
&gt; &gt; &gt;&gt; To: The development of GRUB 2<br>
&gt; &gt; &gt;&gt; Sent: Tuesday, 23 September, 2008 7:20:49 PM<br>
&gt; &gt; &gt;&gt; Subject: Re: Windows,grub and grub2<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; On Tue, Sep 23, 2008 at 4:23 PM, Viswesh S wrote:<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt; ----- Original Message ----<br>
&gt; &gt; &gt;&gt; &gt;&gt; From: Bean<br>
&gt; &gt; &gt;&gt; &gt;&gt; To: The development of GRUB 2<br>
&gt; &gt; &gt;&gt; &gt;&gt; Sent: Monday, 22 September, 2008 9:10:26 AM<br>
&gt; &gt; &gt;&gt; &gt;&gt; Subject: Re: Windows,grub and grub2<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; On Tue, Sep 9, 2008 at 2:00 PM, Viswesh S wrote:<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; Below is the dump of screen output while chainloading the ntfsnew<br>
&gt; file.<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; ***************************************<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; DI=CFF0 SI=07EE BP=1FF0 SP=1FE8 BX=0000 DX=0000 CX=0000 AX=0000<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; CS=0000 SS=0000 DS=0000 ES=0000 FG=0246 IP=7C57<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; DI=7FF0 SI=07EE BP=1FF0 SP=7BF4 BX=55AA DX=0000 CX=0000 AX=0100<br>
&gt; CX=07C0<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; DS=07C0 ES=0000 FG=0007 IP=0082<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; ******************************************<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; Could you please let me know the way to disassemble the binary file<br>
&gt; &gt; without<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; any header.The way in which you decoded the boot record.<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; Also one more thing to let you know is that,<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; with the grub-1.96 ( without the chainloader patch of<br>
&gt; disk-&gt;dev-&gt;read()<br>
&gt; &gt; ) ,<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; with windows2003 in partition 1 and linux in partition 3, when we<br>
&gt; &gt; &gt;&gt; chainload,<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; if we look at the partition table passed to another bootloader ie<br>
&gt; &gt; location<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; 0x7be - we can see that it is junk, but the surprising point is that,<br>
&gt; in<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; this case as I have mentioned in my first mail, windows boots up from<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; grub2.So it is that the partition table is not required for the<br>
&gt; &gt; chainloader<br>
&gt; &gt; &gt;&gt; &gt;&gt; &gt; thing and just the boot record is sufficient<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; Hi,<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; Oh, sorry for another long delay. I disassemble the file with ida,<br>
&gt; &gt; &gt;&gt; &gt;&gt; which is an amazing tool. I don&#39;t know if there is open source<br>
&gt; &gt; &gt;&gt; &gt;&gt; alternative, please let me know if you find one.<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; The output from ida is in masm format, I modify it a bit so that it<br>
&gt; &gt; &gt;&gt; &gt;&gt; can be compiled using nasm. Please note that nasm doesn&#39;t generate the<br>
&gt; &gt; &gt;&gt; &gt;&gt; same binary file as original one, but you can get an idea what it<br>
&gt; &gt; &gt;&gt; &gt;&gt; does.<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; From the output, the program fails at the second int 13 call, int<br>
&gt; &gt; &gt;&gt; &gt;&gt; 13/ah = 48h. Although I notice that DL=0, which is not supposed to<br>
&gt; &gt; &gt;&gt; &gt;&gt; happen. Perhaps you can add a grub_printf in grub_chainloader_boot to<br>
&gt; &gt; &gt;&gt; &gt;&gt; show the value of boot drive:<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; static grub_err_t<br>
&gt; &gt; &gt;&gt; &gt;&gt; grub_chainloader_boot (void)<br>
&gt; &gt; &gt;&gt; &gt;&gt; {<br>
&gt; &gt; &gt;&gt; &gt;&gt;&nbsp; grub_printf (&quot;boot_drive=%d\n&quot;, boot_drive);<br>
&gt; &gt; &gt;&gt; &gt;&gt;&nbsp; grub_chainloader_real_boot (boot_drive, boot_part_addr);<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt;&nbsp; /* Never reach here.&nbsp; */<br>
&gt; &gt; &gt;&gt; &gt;&gt;&nbsp; return GRUB_ERR_NONE;<br>
&gt; &gt; &gt;&gt; &gt;&gt; }<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt; --<br>
&gt; &gt; &gt;&gt; &gt;&gt; Bean<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt; Hi,<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt; The value of boot drive is 0x80.<br>
&gt; &gt; &gt;&gt; &gt;<br>
&gt; &gt; &gt;&gt; &gt; This was the same value in disk-&gt;drive also.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; Hi,<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; Interesting, perhaps %dx is changed somewhere. Please try the<br>
&gt; &gt; &gt;&gt; following patch, it dumps the value of %dx just before jumping to the<br>
&gt; &gt; &gt;&gt; boot sector.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; --<br>
&gt; &gt; &gt;&gt; Bean<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; The patch works and now Windows is booting perfectly fine from Grub2.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I will go through the assembly and try to understand what modifications you<br>
&gt; &gt; have done.So there is a problem in Grub2 code, which needs to be fixed ?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Till this point, I was chainloading grub from Grub2 and then chainloading<br>
&gt; &gt; Windows2008 from it.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Thanks for the consistent help till this point and for the future also.<br>
&gt; &gt;<br>
&gt; &gt; Hi,<br>
&gt; &gt;<br>
&gt; &gt; That&#39;s strange, the patch doesn&#39;t do anything except output the value of dx:<br>
&gt; &gt;<br>
&gt; &gt;&nbsp; &nbsp; /* set up to pass boot drive */<br>
&gt; &gt;&nbsp; &nbsp; popl&nbsp; &nbsp; %edx<br>
&gt; &gt; +&nbsp; &nbsp; movl&nbsp; &nbsp; %edx, %edi<br>
&gt; &gt;<br>
&gt; &gt;&nbsp; &nbsp; /* ESI must point to a partition table entry */<br>
&gt; &gt;&nbsp; &nbsp; popl&nbsp; &nbsp; %esi<br>
&gt; &gt;<br>
&gt; &gt;&nbsp; &nbsp; call&nbsp; &nbsp; prot_to_real<br>
&gt; &gt;&nbsp; &nbsp; .code16<br>
&gt; &gt; +<br>
&gt; &gt; +&nbsp; &nbsp; push&nbsp; &nbsp; %dx<br>
&gt; &gt; +&nbsp; &nbsp; call&nbsp; &nbsp; hex_out<br>
&gt; &gt; +&nbsp; &nbsp; push&nbsp; &nbsp; %di<br>
&gt; &gt; +&nbsp; &nbsp; call&nbsp; &nbsp; hex_out<br>
&gt; &gt; +<br>
&gt; &gt;&nbsp; &nbsp; ljmp&nbsp; &nbsp; $0, $GRUB_MEMORY_MACHINE_BOOT_LOADER_ADDR<br>
&gt; &gt; +<br>
&gt; &gt; +hex_out:<br>
&gt; &gt; +&nbsp; &nbsp; pushw&nbsp; &nbsp; %bp<br>
&gt; &gt; +&nbsp; &nbsp; movw&nbsp; &nbsp; %sp, %bp<br>
&gt; &gt; +&nbsp; &nbsp; pushaw<br>
&gt; &gt; +&nbsp; &nbsp; movb&nbsp; &nbsp; $0xE, %ah<br>
&gt; &gt; +&nbsp; &nbsp; movw&nbsp; &nbsp; $7, %bx<br>
&gt; &gt; +&nbsp; &nbsp; movw&nbsp; &nbsp; $4, %cx<br>
&gt; &gt; +&nbsp; &nbsp; movw&nbsp; &nbsp; 4(%bp), %dx<br>
&gt; &gt; +1:<br>
&gt; &gt; +&nbsp; &nbsp; rol&nbsp; &nbsp; $4, %dx<br>
&gt; &gt; +&nbsp; &nbsp; movb&nbsp; &nbsp; %dl, %al<br>
&gt; &gt; +&nbsp; &nbsp; andb&nbsp; &nbsp; $0xF, %al<br>
&gt; &gt; +&nbsp; &nbsp; cmpb&nbsp; &nbsp; $10, %al<br>
&gt; &gt; +&nbsp; &nbsp; jb&nbsp; &nbsp; 2f<br>
&gt; &gt; +&nbsp; &nbsp; subb&nbsp; &nbsp; $(&#39;0&#39;-&#39;A&#39;+10), %al<br>
&gt; &gt; +2:<br>
&gt; &gt; +&nbsp; &nbsp; addb&nbsp; &nbsp; $&#39;0&#39;, %al<br>
&gt; &gt; +&nbsp; &nbsp; int&nbsp; &nbsp; $0x10<br>
&gt; &gt; +&nbsp; &nbsp; loop&nbsp; &nbsp; 1b<br>
&gt; &gt; +&nbsp; &nbsp; movb&nbsp; &nbsp; $&#39; &#39;, %al<br>
&gt; &gt; +&nbsp; &nbsp; int&nbsp; &nbsp; $0x10<br>
&gt; &gt; +&nbsp; &nbsp; popaw<br>
&gt; &gt; +&nbsp; &nbsp; popw&nbsp; &nbsp; %bp<br>
&gt; &gt; +&nbsp; &nbsp; ret&nbsp; &nbsp; $2<br>
&gt; &gt;&nbsp; &nbsp; .code32<br>
&gt; &gt;<br>
&gt; &gt; #include &quot;../loader.S&quot;<br>
&gt; &gt;<br>
&gt; &gt; Perhaps you can try:<br>
&gt; &gt;<br>
&gt; &gt; 1, %edi is used as backup register in case %edx is changed by<br>
&gt; &gt; prot_to_real, you can remove &quot;movl %edx, %edi&quot;, &quot;push %di&quot;, &quot;call<br>
&gt; &gt; hex_out&quot; and see if it still works.<br>
&gt; &gt;<br>
&gt; &gt; 2, It&#39;s possible that the bug is position related, replace &quot;push %dx&quot;,<br>
&gt; &gt; &quot;call hex_out&quot; with equal number of nop and see what happens.<br>
&gt; &gt;<br>
&gt; &gt; --<br>
&gt; &gt; Bean<br>
&gt; &gt;<br>
&gt;<br>
&gt; We can remove the patch completely, without putting nop also, but just comment<br>
&gt; out the following code<br>
&gt;<br>
&gt; /*<br>
&gt; &nbsp; &nbsp; xorl&nbsp; &nbsp; %eax, %eax<br>
&gt; &nbsp; &nbsp; call&nbsp; &nbsp; EXT_C(grub_gate_a20)<br>
&gt; */<br>
&gt;<br>
&gt; This is the only difference and when I comment out this, Windows boots up from<br>
&gt; Grub2.<br>
&gt;<br>
&gt; Regards,<br>
&gt; Viswesh<br>
&gt;<br>
&gt;<br>
<br>
So is this a bug in grub2 ?<br>
<br>
Can you people confirm this ?<br>
<br>
Viswesh<br>
<br>
<br>
<br>
 &nbsp; &nbsp; &nbsp;Add more friends to your messenger and enjoy! Go to <a href="http://messenger.yahoo.com/invite/" target="_blank">http://messenger.yahoo.com/invite/</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

------=_Part_89007_3894962.1226322526882--


