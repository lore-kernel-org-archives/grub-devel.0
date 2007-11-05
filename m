Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ip6jM-0000PT-8i
	for mharc-grub-devel@gnu.org; Mon, 05 Nov 2007 13:31:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ip6jK-0000PK-1H
	for grub-devel@gnu.org; Mon, 05 Nov 2007 13:31:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ip6jI-0000Ov-9V
	for grub-devel@gnu.org; Mon, 05 Nov 2007 13:31:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ip6jI-0000Os-48
	for grub-devel@gnu.org; Mon, 05 Nov 2007 13:31:20 -0500
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1Ip6jH-0008KX-Ab
	for grub-devel@gnu.org; Mon, 05 Nov 2007 13:31:19 -0500
Received: by py-out-1112.google.com with SMTP id a73so3559004pye
	for <grub-devel@gnu.org>; Mon, 05 Nov 2007 10:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	bh=yPlSmhCS5cPVuLX9Kw7l1uYOQWsNu+Tg0mGFhdB+hlw=;
	b=aZI5UJCQpnrA8swD9381cC+eGnGQUhVwS/gUfPoLR3hxRYLMrJkQfW2mS7Jdzj4nrfXTt7uKSalHntMOvXRLuG8ktbLoucSOhxQCLzMP46b/6CrmgX7cMMvbDLSBCx+eipsD65hOA+4h07WAM0pT1LtCZ5ZMPXcNXARhKaOmFrA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=bqEljO9Vz7cVqaQXBXjcepnbVf06siu9EZUdVCCFYRFoIe5ViYLDdBYDxrNL1G9mKQeoRKh18l/YSnYb8Lq+vBBNRG+EIaBzveBZRqXVDoZ54zWyJ/WoRjDBNxBegYVTPHu285r7r+12WM9qTmzfTrfPW1/l6gxwaAxlKpBGAkY=
Received: by 10.65.232.19 with SMTP id j19mr13817721qbr.1194287477761;
	Mon, 05 Nov 2007 10:31:17 -0800 (PST)
Received: from ?10.0.1.200? ( [71.57.97.223])
	by mx.google.com with ESMTPS id e19sm3792910qba.2007.11.05.10.31.16
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 05 Nov 2007 10:31:16 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <20071105153532.GD5390@thorin>
References: <13554502.post@talk.nabble.com> <20071105153532.GD5390@thorin>
Content-Type: multipart/alternative; boundary=Apple-Mail-5--921175872
Message-Id: <E681BEC5-876A-4073-815C-2C8EEBD6FC7E@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Mon, 5 Nov 2007 10:57:52 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: How do I boot a standalone program in grub (a password checker
	via serial input) before allowing grub to continue booting?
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
X-List-Received-Date: Mon, 05 Nov 2007 18:31:22 -0000


--Apple-Mail-5--921175872
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=KOI8-R;
	delsp=yes;
	format=flowed

.... I think the actual question should have been worded more like =20
"is it possible to return control to GRUB from a booted   (say) =20
Multiboot kernel, provided nothing (say) below 1MB is touched...".

Is it possible? I'm curious myself.

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


05.11.2007, =D7 9:35, Robert Millan =D0=C9=D3=C1=CC(=C1):

> On Sat, Nov 03, 2007 at 09:58:37AM -0700, CurlyCoconutTree wrote:
>>
>> How do I boot a standalone program in grub (1.95) (a password =20
>> checker via
>> serial input) before allowing grub to continue booting?  I'm =20
>> trying to
>> develop a program that will run, stand alone or with the libraries =20=

>> Grub
>> gives me access to, parse serial data for a password, store the =20
>> password to
>> the MBR, then if valid return to Grub to boot windows... I'm not =20
>> looking for
>> a solution, I'm just looking for a place to start!  Grub, is =20
>> pretty poorly
>> documented and I wouldn't be posting this is there was more (or I =20
>> could find
>> more) info on how to develop for GRUB.  I guess I'd be a 'noob'... =20=

>> I hate
>> using that term... we all have to start from some where.
>
> IIRC someone implemented password checks in boot already, or was =20
> working on
> that, but hasn't been merged yet.  I suggest you check the mailing =20
> list
> archives.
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


--Apple-Mail-5--921175872
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=KOI8-R

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">.... I think the actual question =
should have been worded more like "is it possible to return control to =
GRUB from a booted=9A =9A(say) Multiboot kernel, provided nothing (say) =
below 1MB is touched...".<DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>Is it possible? I'm curious =
myself.=9A</DIV><DIV><BR><DIV> <SPAN class=3D"Apple-style-span" =
style=3D"border-collapse: separate; border-spacing: 0px 0px; color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: =
normal; font-variant: normal; font-weight: normal; letter-spacing: =
normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> =
</DIV><BR><DIV><DIV>05.11.2007, =D7 9:35, Robert Millan =
=D0=C9=D3=C1=CC(=C1):</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">On Sat, Nov 03, 2007 at 09:58:37AM -0700, =
CurlyCoconutTree wrote:</DIV> <BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">How do I =
boot a standalone program in grub (1.95) (a password checker =
via</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">serial input) before allowing =
grub to continue booting?<SPAN class=3D"Apple-converted-space">=9A =
</SPAN>I'm trying to</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">develop a program that will =
run, stand alone or with the libraries Grub</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">gives =
me access to, parse serial data for a password, store the password =
to</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: =
0px; margin-left: 0px; ">the MBR, then if valid return to Grub to boot =
windows... I'm not looking for</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">a solution, =
I'm just looking for a place to start!<SPAN =
class=3D"Apple-converted-space">=9A </SPAN>Grub, is pretty =
poorly</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">documented and I wouldn't be =
posting this is there was more (or I could find</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">more) info on how to develop for GRUB.<SPAN =
class=3D"Apple-converted-space">=9A </SPAN>I guess I'd be a 'noob'... I =
hate</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">using that term... we all have =
to start from some where.</DIV> </BLOCKQUOTE><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">IIRC someone =
implemented password checks in boot already, or was working on</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">that, but hasn't been merged yet.<SPAN =
class=3D"Apple-converted-space">=9A </SPAN>I suggest you check the =
mailing list</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">archives.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">--<SPAN =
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
</BLOCKQUOTE></DIV><BR></DIV></BODY></HTML>=

--Apple-Mail-5--921175872--


