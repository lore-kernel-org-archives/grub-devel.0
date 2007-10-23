Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkKUR-0000bZ-7H
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 10:12:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkKUP-0000Zg-SK
	for grub-devel@gnu.org; Tue, 23 Oct 2007 10:12:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkKUM-0000TX-VN
	for grub-devel@gnu.org; Tue, 23 Oct 2007 10:12:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkKUM-0000TI-RU
	for grub-devel@gnu.org; Tue, 23 Oct 2007 10:12:10 -0400
Received: from an-out-0708.google.com ([209.85.132.251])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1IkKUM-0004Dg-C3
	for grub-devel@gnu.org; Tue, 23 Oct 2007 10:12:10 -0400
Received: by an-out-0708.google.com with SMTP id c38so181928ana
	for <grub-devel@gnu.org>; Tue, 23 Oct 2007 07:12:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	bh=rXtOo5sAMv5+3BXrtOnArbWKXCc4PERtsR7vvCu0GY0=;
	b=eMJkJrVOs8JHjeNqHhA9B0MFCybKYzOK1EiofggPYOKkbYq9dRVfxA86bsfkGcnBcC7oVz2oNWDEYlgj4lFMbJR49OcQ24Ez28VxJYMP0bVIyMO+zbkQG6Gg34fIFK0SCz6KMX02FsEW7ZnNFmy47HSaaIQBlsqTCGHqCkgKk/c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=BIO8JuXNdL+oYZoZcpewWVsiPwUrgTtVEzXwv1s1lIY2RVay17MewyTIi7rn60syX1gV5oR3OnQf2J+Mt1ri56s9hmwmkJSPUbuwC/exlbCEB7gQWsgEtAnBoAqTl1yA5P6+vagu33mT/wOzEOQdKyPYjHnnph3QG6VUCHOGeFM=
Received: by 10.142.154.20 with SMTP id b20mr1893781wfe.1193148727930;
	Tue, 23 Oct 2007 07:12:07 -0700 (PDT)
Received: from ?192.168.198.110? ( [69.219.51.131])
	by mx.google.com with ESMTPS id a78sm8746180pye.2007.10.23.07.12.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 23 Oct 2007 07:12:06 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <20071023123149.GA2354@thorin>
References: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
	<688281.39758.qm@web28115.mail.ukl.yahoo.com>
	<20071023123149.GA2354@thorin>
Content-Type: multipart/alternative; boundary=Apple-Mail-3-93154029
Message-Id: <60954307-5783-43C8-9A67-1203319A2E9C@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Tue, 23 Oct 2007 09:11:58 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: help installing grub-ima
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
X-List-Received-Date: Tue, 23 Oct 2007 14:12:14 -0000


--Apple-Mail-3-93154029
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=KOI8-R;
	delsp=yes;
	format=flowed

...Because having the ability, to be certain you didn't have a =20
hypervirus or at runtime-binary-patched kernel booted due to a hacked =20=

bootloader loading from something like a USB stick, is one step =20
towards "treacherous computing", whatever that is.

I think the SELinux people might object to that. One of the biggest =20
problems with security in Linux is that the Linux kernel is not and =20
cannot be the core root of trust, as it is by far not the first thing =20=

running and is not located on unmodifiable medium.

Man, those write-once read-many system-measurement registers are just =20=

one step closer to losing the right to read, right? Or maybe to =20
actually be in control of your system from power-on to shell prompt?

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


23.10.2007, =D7 7:31, Robert Millan =D0=C9=D3=C1=CC(=C1):

> On Tue, Oct 23, 2007 at 12:09:55PM +0200, myfreneticvisions-=20
> grub@yahoo.it wrote:
>> hi
>>  i'm trying to install grub-ima, the grub patch that enable it to =20
>> use the TPM chip in the bootstrap.
>>  i follow this guide
>
> We don't support Treacherous Computing because it's against the =20
> ideals of
> freedom we are trying to defend.  You should know that this "TPM =20
> chip" you're
> trying to get working is in fact purposely designed so that you can =20=

> make your
> whole OS stack treacherous and prove to others that it has been =20
> setup this way.
>
> If you want to learn more about Treacherous Computing and why we =20
> object to it,
> please see:
>
>   http://www.gnu.org/philosophy/can-you-trust.html
>
> --=20
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-3-93154029
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=KOI8-R

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">...Because having the ability, =
to be certain you didn't have a hypervirus or at runtime-binary-patched =
kernel booted due to a hacked bootloader loading from something like a =
USB stick, is one step towards "treacherous computing", whatever that =
is.<DIV><BR class=3D"khtml-block-placeholder"></DIV><DIV>I think the =
SELinux people might object to that. One of the biggest problems with =
security in Linux is that the Linux kernel is not and cannot be the core =
root of trust, as it is by far not the first thing running and is not =
located on unmodifiable medium.=9A</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>Man, those write-once =
read-many system-measurement registers are just one step closer to =
losing the right to read, right? Or maybe to actually be in control of =
your system from power-on to shell prompt?<DIV><BR><DIV> <SPAN =
class=3D"Apple-style-span" style=3D"border-collapse: separate; =
border-spacing: 0px 0px; color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 12px; font-style: normal; font-variant: normal; font-weight: =
normal; letter-spacing: normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> =
</DIV><BR><DIV><DIV>23.10.2007, =D7 7:31, Robert Millan =
=D0=C9=D3=C1=CC(=C1):</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">On Tue, Oct 23, 2007 at 12:09:55PM +0200, <A =
href=3D"mailto:myfreneticvisions-grub@yahoo.it">myfreneticvisions-grub@yah=
oo.it</A> wrote:</DIV> <BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">hi</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; "><SPAN =
class=3D"Apple-converted-space">=9A</SPAN>i'm trying to install =
grub-ima, the grub patch that enable it to use the TPM chip in the =
bootstrap.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; "><SPAN =
class=3D"Apple-converted-space">=9A</SPAN>i follow this guide</DIV> =
</BLOCKQUOTE><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">We don't support Treacherous Computing because it's =
against the ideals of</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">freedom we are trying to =
defend.<SPAN class=3D"Apple-converted-space">=9A </SPAN>You should know =
that this "TPM chip" you're</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">trying to get =
working is in fact purposely designed so that you can make =
your</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">whole OS stack treacherous and =
prove to others that it has been setup this way.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">If you =
want to learn more about Treacherous Computing and why we object to =
it,</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">please see:</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><SPAN =
class=3D"Apple-converted-space">=9A </SPAN><A =
href=3D"http://www.gnu.org/philosophy/can-you-trust.html">http://www.gnu.o=
rg/philosophy/can-you-trust.html</A></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">--<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Robert =
Millan</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&lt;GPLv2&gt; I know my rights; I want my phone =
call!</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&lt;DRM&gt; What use is a phone =
call, if you are unable to speak?</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">(as seen on =
/.)</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV> =
</BLOCKQUOTE></DIV><BR></DIV></DIV></BODY></HTML>=

--Apple-Mail-3-93154029--


