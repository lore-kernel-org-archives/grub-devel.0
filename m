Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LM2lD-0002mr-W7
	for mharc-grub-devel@gnu.org; Sun, 11 Jan 2009 11:02:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LM2lC-0002kw-Eo
	for grub-devel@gnu.org; Sun, 11 Jan 2009 11:01:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LM2lB-0002k3-Bx
	for grub-devel@gnu.org; Sun, 11 Jan 2009 11:01:57 -0500
Received: from [199.232.76.173] (port=44703 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LM2lB-0002ju-43
	for grub-devel@gnu.org; Sun, 11 Jan 2009 11:01:57 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:62831)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LM2lA-0007pG-7N
	for grub-devel@gnu.org; Sun, 11 Jan 2009 11:01:56 -0500
Received: by bwz5 with SMTP id 5so22296561bwz.18
	for <grub-devel@gnu.org>; Sun, 11 Jan 2009 08:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=RJDHQ3qhEUgPNE1lTEkVco4Hh1Kdya6wcEmmR8mI7js=;
	b=VvYYYIojqDao8co7/EhKpi0wE0I5EFiwLm123WdEzNs3UZcltsnePCBZtBrciKqN9o
	TAO1ygfltvsnL0rIh3qjEbNaMBZUKKxfVILheaYMxtZ8DEEw7Snb+CvSWgVZWThRrxeK
	r59ohrrCck1uTxqfyx6BV3kwR5H4T8FQ9Qa2o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OM0gORnvPsLH/NWbg1in/xecRan5RrRKaoc3WVY806D5QwKB3qI0UfscOKSl4191pA
	rzZRBroSGt0r2BBqCsmA/b4VkQQean7lyyfdr5Ljl0tiTioh7J4r7PzGNr6qyzPgvY19
	giCR9dKoM9zwfHyyT+OV0bBw1pZ3l2c1cW+9s=
MIME-Version: 1.0
Received: by 10.181.61.2 with SMTP id o2mr10616730bkk.49.1231689638319; Sun, 
	11 Jan 2009 08:00:38 -0800 (PST)
In-Reply-To: <ca0f59980901102335h4d360129vcc62593c933ab5eb@mail.gmail.com>
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
	<48f46e890901101844j5563ad85w9d9d60ab782590c4@mail.gmail.com>
	<ca0f59980901102335h4d360129vcc62593c933ab5eb@mail.gmail.com>
Date: Mon, 12 Jan 2009 03:00:38 +1100
Message-ID: <48f46e890901110800q3903b09u271f61a5d5a9392a@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636498e515d96c5046037170d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Sun, 11 Jan 2009 16:01:59 -0000

--001636498e515d96c5046037170d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

It is here - (return  checked in refit efi shell and gui)
Can't go any further until that is fixed.

kern/x86_64/efi/startup.S
-----------------------

This hangs -

codestart:
    movq    %rcx, EXT_C(grub_efi_image_handle)
    movq    %rdx, EXT_C(grub_efi_system_table)
 +ret
    call    EXT_C(grub_main)
    ret
-------------------------

This returns -

codestart:
 +ret
    movq    %rcx, EXT_C(grub_efi_image_handle)
    movq    %rdx, EXT_C(grub_efi_system_table)
    call    EXT_C(grub_main)
    ret
--------------------------

Would really like to see the solution for the imac8,1.

peter cros


On Sun, Jan 11, 2009 at 6:35 PM, Bean <bean123ch@gmail.com> wrote:

> On Sun, Jan 11, 2009 at 10:44 AM, peter cros <pxwpxw8@gmail.com> wrote:
> > iMac8,1 - grub.efi x86_64 hangs.
> >
> > built and run on the imac81 --with-platfrom=efi --target=x86_64
> > version 1913 and 1940 (current).
> >
> > Host ubuntu 810 amd64 kernel Linux im64 2.6.27-9-server #1 SMP Thu Nov 20
> > 22:56:07 UTC 2008 x86_64 GNU/Linux
> >
> > grub.efi appears to be accepted by the firmware (started), but hangs
> > immediately without any message.
> > Tried with macosx bless, and with rEFIt, on HD and external usb.
> >
> >  This differs from the 64/32 mismatch behaviour with the refit message
> > 'unsupported while loading grub.efi') or the apple boot default to
> MacOSX.
> >
> > The x86_64 reult is different - bug in the start up?
> >
> > I will try to get some debug info.
>
> Hi,
>
> I only test the x86_64 version in macbook, which works nicely. Perhaps
> you can add some debug code in kern/main.c
>
> void
> grub_main (void)
> {
>  /* First of all, initialize the machine.  */
>  grub_machine_init ();
>
> + grub_env_set ("debug", "all");
> + grub_printf ("init\n");
>
>  /* Hello.  */
>  grub_setcolorstate (GRUB_TERM_COLOR_HIGHLIGHT);
>  grub_printf ("Welcome to GRUB!\n\n");
>  grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);
>
>
> Also, the tsc code may has some effect, remove grub_tsc_init in
> kern/i366/efi/init.c:
>
> void
> grub_machine_init (void)
> {
>  grub_efi_init ();
> -grub_tsc_init ();
> }
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001636498e515d96c5046037170d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

It is here - (return&nbsp; checked in refit efi shell and gui) <br>Can&#39;=
t go any further until that is fixed.<br><br>kern/x86_64/efi/startup.S<br>-=
----------------------<br><br>This hangs -<br><br>codestart:<br>&nbsp;&nbsp=
;&nbsp; movq&nbsp;&nbsp;&nbsp; %rcx, EXT_C(grub_efi_image_handle)<br>
&nbsp;&nbsp;&nbsp; movq&nbsp;&nbsp;&nbsp; %rdx, EXT_C(grub_efi_system_table=
)<br>&nbsp;+ret<br>&nbsp;&nbsp;&nbsp; call&nbsp;&nbsp;&nbsp; EXT_C(grub_mai=
n)<br>&nbsp;&nbsp;&nbsp; ret<br>-------------------------<br><br>This retur=
ns - <br><br>codestart:<br>&nbsp;+ret<br>&nbsp;&nbsp;&nbsp; movq&nbsp;&nbsp=
;&nbsp; %rcx, EXT_C(grub_efi_image_handle)<br>
&nbsp;&nbsp;&nbsp; movq&nbsp;&nbsp;&nbsp; %rdx, EXT_C(grub_efi_system_table=
)<br>&nbsp;&nbsp;&nbsp; call&nbsp;&nbsp;&nbsp; EXT_C(grub_main)<br>&nbsp;&n=
bsp;&nbsp; ret<br>--------------------------<br><br>Would really like to se=
e the solution for the imac8,1.<br><br>peter cros<br><br><br><div class=3D"=
gmail_quote">
On Sun, Jan 11, 2009 at 6:35 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mail=
to:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span> wrote:<br><block=
quote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 2=
04); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><div></div><div class=3D"Wj3C7c">On Sun, Jan 11, 2009 at 10:44 AM, pet=
er cros &lt;<a href=3D"mailto:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt; =
wrote:<br>
&gt; iMac8,1 - grub.efi x86_64 hangs.<br>
&gt;<br>
&gt; built and run on the imac81 --with-platfrom=3Defi --target=3Dx86_64<br=
>
&gt; version 1913 and 1940 (current).<br>
&gt;<br>
&gt; Host ubuntu 810 amd64 kernel Linux im64 2.6.27-9-server #1 SMP Thu Nov=
 20<br>
&gt; 22:56:07 UTC 2008 x86_64 GNU/Linux<br>
&gt;<br>
&gt; grub.efi appears to be accepted by the firmware (started), but hangs<b=
r>
&gt; immediately without any message.<br>
&gt; Tried with macosx bless, and with rEFIt, on HD and external usb.<br>
&gt;<br>
&gt; &nbsp;This differs from the 64/32 mismatch behaviour with the refit me=
ssage<br>
&gt; &#39;unsupported while loading grub.efi&#39;) or the apple boot defaul=
t to MacOSX.<br>
&gt;<br>
&gt; The x86_64 reult is different - bug in the start up?<br>
&gt;<br>
&gt; I will try to get some debug info.<br>
<br>
</div></div>Hi,<br>
<br>
I only test the x86_64 version in macbook, which works nicely. Perhaps<br>
you can add some debug code in kern/main.c<br>
<br>
void<br>
grub_main (void)<br>
{<br>
 &nbsp;/* First of all, initialize the machine. &nbsp;*/<br>
 &nbsp;grub_machine_init ();<br>
<br>
+ grub_env_set (&quot;debug&quot;, &quot;all&quot;);<br>
+ grub_printf (&quot;init\n&quot;);<br>
<br>
 &nbsp;/* Hello. &nbsp;*/<br>
 &nbsp;grub_setcolorstate (GRUB_TERM_COLOR_HIGHLIGHT);<br>
 &nbsp;grub_printf (&quot;Welcome to GRUB!\n\n&quot;);<br>
 &nbsp;grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);<br>
<br>
<br>
Also, the tsc code may has some effect, remove grub_tsc_init in<br>
kern/i366/efi/init.c:<br>
<br>
void<br>
grub_machine_init (void)<br>
{<br>
 &nbsp;grub_efi_init ();<br>
-grub_tsc_init ();<br>
}<br>
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"Wj3C7c">Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--001636498e515d96c5046037170d--


