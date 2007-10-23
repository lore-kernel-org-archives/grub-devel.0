Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkRDV-0004Sj-7h
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 17:23:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkRDU-0004SJ-0Q
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:23:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkRDR-0004S7-H8
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:23:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkRDR-0004S4-Au
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:23:09 -0400
Received: from wx-out-0506.google.com ([66.249.82.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1IkRDQ-0003DX-TW
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:23:09 -0400
Received: by wx-out-0506.google.com with SMTP id s7so1620868wxc
	for <grub-devel@gnu.org>; Tue, 23 Oct 2007 14:23:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	bh=/M8LQd3veBUppSwBHNZX4iAyw31Q3dmPvlM612KS/M8=;
	b=lObSELIPesyCWSD02Vjk+FvU2NIPd0jDzGGSHaBDI5lr7MYAirqexj7CZAbloF0/FIMWdeGXiY7vnf02T98GkdVGhLhf52UkSDS4Flup4Cr5hWBE8axSWRbPs7/aZzeORHg94T8v9Ex3SzjnJ8eGXuO9t4JFPF0J5LMh1IAg9cY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=NbalSl4FqzFbsTzehWiqwstHBEgQrK4owibWFYS97gzVJB6kgCpu0Um0rNUsh/OKNPAKJ9EAc5KIZEcmfKbEV/fwrpZbriq+v2rPAm5topnO2mXTMHIfMHl+NvOwtPOWgOUS4qp40Ll0DaAFebJVJwiFzeePiSwjQw9P7mCJd7E=
Received: by 10.90.114.11 with SMTP id m11mr942371agc.1193174588100;
	Tue, 23 Oct 2007 14:23:08 -0700 (PDT)
Received: from ?192.168.198.110? ( [69.219.51.131])
	by mx.google.com with ESMTPS id e27sm2852709elf.2007.10.23.14.23.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 23 Oct 2007 14:23:06 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <20071023205032.GA30732@thorin>
References: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
	<688281.39758.qm@web28115.mail.ukl.yahoo.com>
	<20071023123149.GA2354@thorin>
	<60954307-5783-43C8-9A67-1203319A2E9C@gmail.com>
	<20071023201713.GA29047@thorin> <20071023203140.GA30187@thorin>
	<20071023205032.GA30732@thorin>
Content-Type: multipart/alternative; boundary=Apple-Mail-5-119014596
Message-Id: <96B72572-CB25-40FF-A7E3-7C2AF31FF800@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Tue, 23 Oct 2007 16:22:59 -0500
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
X-List-Received-Date: Tue, 23 Oct 2007 21:23:12 -0000


--Apple-Mail-5-119014596
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=KOI8-R;
	delsp=yes;
	format=flowed

Fair enough. Your original response seemed a tad knee-jerk ;-)

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


23.10.2007, =D7 15:50, Robert Millan =D0=C9=D3=C1=CC(=C1):

>
> And to clarify a bit more, I don't have anything against local =20
> security
> checks that are controlled by the owner.  I merely think they're =20
> useless
> (unless you're running LinuxBIOS, which would break the chain of trust
> anyway), but if they make you feel safe, no big deal.
>
> OTOH, when it is someone else who gets to stablish the policy, this =20=

> sounds
> more and more like a 1984-esque scenario.
>
> It would have been nice to split the two features so that local =20
> checks don't
> get the bad credit for remote takeovers (only the bad credit for =20
> being useless
> ;-)), but the TCG proponents chose not to do so.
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


--Apple-Mail-5-119014596
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=KOI8-R

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">Fair enough. Your original =
response seemed a tad knee-jerk ;-)<DIV><BR><DIV> <SPAN =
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
</DIV><BR><DIV><DIV>23.10.2007, =D7 15:50, Robert Millan =
=D0=C9=D3=C1=CC(=C1):</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">And to =
clarify a bit more, I don't have anything against local =
security</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">checks that are controlled by =
the owner.<SPAN class=3D"Apple-converted-space">=9A </SPAN>I merely =
think they're useless</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">(unless you're running =
LinuxBIOS, which would break the chain of trust</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">anyway), but if they make you feel safe, no big =
deal.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">OTOH, when it is someone else who gets to stablish =
the policy, this sounds</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">more and more =
like a 1984-esque scenario.</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">It would have been nice to split =
the two features so that local checks don't</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">get the =
bad credit for remote takeovers (only the bad credit for being =
useless</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">;-)), but the TCG proponents =
chose not to do so.</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; min-height: 14px; =
"><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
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
</BLOCKQUOTE></DIV><BR></DIV></BODY></HTML>=

--Apple-Mail-5-119014596--


