Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ga5eN-0003pN-1T
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2006 03:15:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ga5eL-0003mx-MA
	for grub-devel@gnu.org; Wed, 18 Oct 2006 03:15:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ga5eI-0003gR-4t
	for grub-devel@gnu.org; Wed, 18 Oct 2006 03:15:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ga5eH-0003ef-HP
	for grub-devel@gnu.org; Wed, 18 Oct 2006 03:15:33 -0400
Received: from [64.233.166.180] (helo=py-out-1112.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Ga5eH-0006a2-DP
	for grub-devel@gnu.org; Wed, 18 Oct 2006 03:15:33 -0400
Received: by py-out-1112.google.com with SMTP id d42so206442pyd
	for <grub-devel@gnu.org>; Wed, 18 Oct 2006 00:15:32 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=FwR/tb4OiJSCMMGBRrHsOGWS7MkrCVsofQiXRNV9ufB54CNNSegMHMctPOnaHqkMOV4LFl/yHxHwH+RDTvuIPEAwJGKiyf0inf4ZaU+ztRMU+aFCspZlvgYj9YXAdrPgTDyAOllWCrul3pWaVHrw08krPTVpA739iYgyGfrvuvc=
Received: by 10.64.156.1 with SMTP id d1mr13848907qbe;
	Wed, 18 Oct 2006 00:15:32 -0700 (PDT)
Received: from ?10.0.0.5? ( [64.135.199.23])
	by mx.google.com with ESMTP id f14sm769596qba.2006.10.18.00.15.31;
	Wed, 18 Oct 2006 00:15:31 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <9ee2fe770610172148n5a94ca0h873a256579510970@mail.gmail.com>
References: <9ee2fe770610172148n5a94ca0h873a256579510970@mail.gmail.com>
Content-Type: multipart/alternative; boundary=Apple-Mail-15-312446861
Message-Id: <F444D533-B57E-4282-B2E5-F8230D87B53F@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Wed, 18 Oct 2006 02:15:56 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
Subject: Re: preservation of real mode idt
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
X-List-Received-Date: Wed, 18 Oct 2006 07:15:38 -0000


--Apple-Mail-15-312446861
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

I don't think it touches that area of memory at all.

Why don't you try and find out ;-)? I think your real question is  
"how do I exit protected mode without crashing" - some useful info  
here (http://my.execpc.com/CE/AC/geezer/osd/gotchas/index.htm).

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


On 17.10.2006, at 23:48, kanishk rastogi wrote:

> does grub preserve the real mode idt when it passes control to the  
> kernel
> and can we set the idtr to 00:00
>
> -- 
> Everybody is made for some purpose. Find yours.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-15-312446861
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=ISO-8859-5

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">I don't think it touches that =
area of memory at all.=A0<DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>Why don't you try and find =
out ;-)? I think your real question is "how do I exit protected mode =
without crashing" - some useful info here (<A =
href=3D"http://my.execpc.com/CE/AC/geezer/osd/gotchas/index.htm">http://my=
.execpc.com/CE/AC/geezer/osd/gotchas/index.htm</A>).=A0=A0</DIV><DIV><BR><=
DIV> <SPAN class=3D"Apple-style-span" style=3D"border-collapse: =
separate; border-spacing: 0px 0px; color: rgb(0, 0, 0); font-family: =
Helvetica; font-size: 12px; font-style: normal; font-variant: normal; =
font-weight: normal; letter-spacing: normal; line-height: normal; =
text-align: auto; -khtml-text-decorations-in-effect: none; text-indent: =
0px; -apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> </DIV><BR><DIV><DIV>On =
17.10.2006, at 23:48, kanishk rastogi wrote:</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite">does grub =
preserve the real mode idt when it passes control to the kernel <BR> and =
can we set the idtr to 00:00<BR clear=3D"all"><BR>-- <BR>Everybody is =
made for some purpose. Find yours.<BR><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV> =
</BLOCKQUOTE></DIV><BR></DIV></BODY></HTML>=

--Apple-Mail-15-312446861--


