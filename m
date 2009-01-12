Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMILm-0001pV-QP
	for mharc-grub-devel@gnu.org; Mon, 12 Jan 2009 03:40:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMILk-0001nc-Vw
	for grub-devel@gnu.org; Mon, 12 Jan 2009 03:40:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMILj-0001lc-Qz
	for grub-devel@gnu.org; Mon, 12 Jan 2009 03:40:44 -0500
Received: from [199.232.76.173] (port=44401 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMILj-0001lR-MG
	for grub-devel@gnu.org; Mon, 12 Jan 2009 03:40:43 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:57021)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LMILi-0003vH-J9
	for grub-devel@gnu.org; Mon, 12 Jan 2009 03:40:43 -0500
Received: by bwz5 with SMTP id 5so22901541bwz.18
	for <grub-devel@gnu.org>; Mon, 12 Jan 2009 00:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=bzAl2LvcBrUJpv3Ippc9aViJP8xAr+zmcv2N+5EsjRU=;
	b=iLf/UbQKcEyFldljG2JBR3SYGjwtD8FAkgLWWfo7AMkwf6RgESgJlxYLBSjP/Xt/lG
	c8BsvinPQMK0TPuyKTNyJZz5V6eCYGT9tIbKwNmJR0uHAfGsiCQXqZUmtpaPsN1S+rSF
	REmSagfJSOYc46GbngHbEuJqcHbZsjhrRWht8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=lkAdCaQchrKyQKBwP4E0MMEIpmqjZj6OPIq5WYCJDDobGY4O6L7HcX/f4aSVHCppRO
	lCG4HHsqR8dLpzbYS+gJPCG38xJ0NFgA45dXkxOJZrYQKZArMRVoa/tMR1rSLk0JbMMc
	lsSq0h5UTPlY6H3cqLTO10l63cnCuuos2IZcw=
MIME-Version: 1.0
Received: by 10.181.155.9 with SMTP id h9mr9923490bko.176.1231749639535; Mon, 
	12 Jan 2009 00:40:39 -0800 (PST)
In-Reply-To: <ca0f59980901110904s46b48dd6r365d591fd5602c2c@mail.gmail.com>
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
	<48f46e890901101844j5563ad85w9d9d60ab782590c4@mail.gmail.com>
	<ca0f59980901102335h4d360129vcc62593c933ab5eb@mail.gmail.com>
	<48f46e890901110800q3903b09u271f61a5d5a9392a@mail.gmail.com>
	<ca0f59980901110904s46b48dd6r365d591fd5602c2c@mail.gmail.com>
Date: Mon, 12 Jan 2009 19:40:39 +1100
Message-ID: <48f46e890901120040y66fb0d9es65d8d564a967c78a@mail.gmail.com>
From: peter cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016368e2b18b77d2e0460450fab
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
X-List-Received-Date: Mon, 12 Jan 2009 08:40:45 -0000

--0016368e2b18b77d2e0460450fab
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I tried your 64bit grub.efi, same result - hangs at start (on current
imac8,1).
I wonder if you have tested on the current MacBook or MacBook Pro, perhaps
Apple have made another change. Also I dont have any info on previous Imac
models.

I was able to get a return via grub_main() only by excluding both of the
movq lines in the code before the call. Either one hangs it.

Looks to be a problem with grub_efi_image_handle and grub_efi_system_table?
-------------------
kern/x86_64/efi/startup.S

codestart:
    call    EXT_C(grub_main)
    ret
-    movq    %rcx, EXT_C(grub_efi_image_handle)
-    movq    %rdx, EXT_C(grub_efi_system_table)
-----------------
kern/main.c

void
grub_main (void)
{
return;
}
---------------------

Is there anything else I can try?

peter cros



On Mon, Jan 12, 2009 at 4:04 AM, Bean <bean123ch@gmail.com> wrote:

> On Mon, Jan 12, 2009 at 12:00 AM, peter cros <pxwpxw8@gmail.com> wrote:
> > It is here - (return  checked in refit efi shell and gui)
> > Can't go any further until that is fixed.
> >
> > kern/x86_64/efi/startup.S
> > -----------------------
> >
> > This hangs -
> >
> > codestart:
> >     movq    %rcx, EXT_C(grub_efi_image_handle)
> >     movq    %rdx, EXT_C(grub_efi_system_table)
> >  +ret
> >     call    EXT_C(grub_main)
> >     ret
> > -------------------------
> >
> > This returns -
> >
> > codestart:
> >  +ret
> >     movq    %rcx, EXT_C(grub_efi_image_handle)
> >     movq    %rdx, EXT_C(grub_efi_system_table)
> >     call    EXT_C(grub_main)
> >     ret
> > --------------------------
> >
> > Would really like to see the solution for the imac8,1.
>
> Hi,
>
> This is quite strange, it might be caused by the compiler. You can try
> my version of grub.efi:
>
> http://grub4dos.sourceforge.net/grub.zip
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

--0016368e2b18b77d2e0460450fab
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br>I tried your 64bit grub.efi, same result - hangs at start (on current i=
mac8,1).<br>I wonder if you have tested on the current MacBook or MacBook P=
ro, perhaps Apple have made another change. Also I dont have any info on pr=
evious Imac models. <br>
<br>I was able to get a return via grub_main() only by excluding both of th=
e movq lines in the code before the call. Either one hangs it. <br><br>Look=
s to be a problem with grub_efi_image_handle and grub_efi_system_table?<br>
-------------------<br>kern/x86_64/efi/startup.S<br><br>codestart:<br>&nbsp=
;&nbsp;&nbsp; call&nbsp;&nbsp;&nbsp; EXT_C(grub_main)<br>&nbsp;&nbsp;&nbsp;=
 ret<br>-&nbsp;&nbsp;&nbsp; movq&nbsp;&nbsp;&nbsp; %rcx, EXT_C(grub_efi_ima=
ge_handle)<br>-&nbsp;&nbsp;&nbsp; movq&nbsp;&nbsp;&nbsp; %rdx, EXT_C(grub_e=
fi_system_table)<br>-----------------<br>
kern/main.c<br><br>void<br>grub_main (void)<br>{<br>return;<br>}<br>-------=
--------------<br><br>Is there anything else I can try?<br><br>peter cros<b=
r><br><br><br><div class=3D"gmail_quote">On Mon, Jan 12, 2009 at 4:04 AM, B=
ean <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@=
gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"Ih2=
E3d">On Mon, Jan 12, 2009 at 12:00 AM, peter cros &lt;<a href=3D"mailto:pxw=
pxw8@gmail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>

&gt; It is here - (return &nbsp;checked in refit efi shell and gui)<br>
&gt; Can&#39;t go any further until that is fixed.<br>
&gt;<br>
&gt; kern/x86_64/efi/startup.S<br>
&gt; -----------------------<br>
&gt;<br>
&gt; This hangs -<br>
&gt;<br>
&gt; codestart:<br>
&gt; &nbsp; &nbsp; movq &nbsp; &nbsp;%rcx, EXT_C(grub_efi_image_handle)<br>
&gt; &nbsp; &nbsp; movq &nbsp; &nbsp;%rdx, EXT_C(grub_efi_system_table)<br>
&gt; &nbsp;+ret<br>
&gt; &nbsp; &nbsp; call &nbsp; &nbsp;EXT_C(grub_main)<br>
&gt; &nbsp; &nbsp; ret<br>
&gt; -------------------------<br>
&gt;<br>
&gt; This returns -<br>
&gt;<br>
&gt; codestart:<br>
&gt; &nbsp;+ret<br>
&gt; &nbsp; &nbsp; movq &nbsp; &nbsp;%rcx, EXT_C(grub_efi_image_handle)<br>
&gt; &nbsp; &nbsp; movq &nbsp; &nbsp;%rdx, EXT_C(grub_efi_system_table)<br>
&gt; &nbsp; &nbsp; call &nbsp; &nbsp;EXT_C(grub_main)<br>
&gt; &nbsp; &nbsp; ret<br>
&gt; --------------------------<br>
&gt;<br>
&gt; Would really like to see the solution for the imac8,1.<br>
<br>
</div>Hi,<br>
<br>
This is quite strange, it might be caused by the compiler. You can try<br>
my version of grub.efi:<br>
<br>
<a href=3D"http://grub4dos.sourceforge.net/grub.zip" target=3D"_blank">http=
://grub4dos.sourceforge.net/grub.zip</a><br>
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

--0016368e2b18b77d2e0460450fab--


