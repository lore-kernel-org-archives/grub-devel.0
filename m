Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I00S6-0001Rp-FG
	for mharc-grub-devel@gnu.org; Sun, 17 Jun 2007 15:30:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I00S4-0001O1-5N
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:30:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I00Rv-0001Da-Pj
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:30:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I00Rv-0001DW-M6
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:30:11 -0400
Received: from wa-out-1112.google.com ([209.85.146.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1I00Rq-0001vH-Cm
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:30:10 -0400
Received: by wa-out-1112.google.com with SMTP id k34so1863962wah
	for <grub-devel@gnu.org>; Sun, 17 Jun 2007 12:29:50 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=EKEUiFzbb2sfhEMmD5fCSdTU2VOdRuCqMm4V9k1ALYvsjVAD1pYdaRXSU8GqN0iLlk5RuHp6cpi+g5I59ccRux4HctwwFl+UATLaumLO/dHP9buKQkwwAGSn8ha8X1bOMxBod+Yk+ckS01dax/KYaeBxjPhXtO+i64XAXpNwqR4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=cjeInYUWQP8PqN1fkzXJ4JzYjxI4PG+3H2txBA0agUlxYmEoQyoLTXQaF+qnCERR6eGVYXf/6fBeApeMDFshqyoLklzssnrRMcbiezYDSXGfcP+z4WMnkV9c9nKIDxUY04J5SWaQe816LnHGW6n0c/v4FSrnqo44+awOzcdDCX8=
Received: by 10.114.196.1 with SMTP id t1mr5419528waf.1182108590422;
	Sun, 17 Jun 2007 12:29:50 -0700 (PDT)
Received: from ?192.168.1.101? ( [67.168.109.167])
	by mx.google.com with ESMTP id z15sm10694115pod.2007.06.17.12.29.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 17 Jun 2007 12:29:50 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <87bqfekfkw.wl@dekkers.cx>
References: <20070616160553.C62C1BFD7@mail.lfs-matrix.net>
	<4675BFB0.4010902@cross-lfs.org> <87d4zvjuza.wl@dekkers.cx>
	<20070617092639.GA14818@aragorn>
	<20070617093715.GA18112@coresystems.de> <87bqfekfkw.wl@dekkers.cx>
Content-Type: multipart/alternative; boundary=Apple-Mail-2--209563174
Message-Id: <3B66B7F1-5535-486E-8AEE-3920F6C9E1A6@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Sun, 17 Jun 2007 12:29:43 -0700
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: 64 Bit Support?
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
X-List-Received-Date: Sun, 17 Jun 2007 19:30:20 -0000


--Apple-Mail-2--209563174
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=KOI8-R;
	delsp=yes;
	format=flowed

Heh, UEFI x64 runs in long mode, and it has no problems doing things =20
like that. To linearly map the first 4GB you need a whole of 24KB =20
worth of page tables (using 2m pages). And the code to enter long =20
mode directly from RM is pretty trivial. RM->16PM->LM.


Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


17.06.2007, =D7 4:03, Jeroen Dekkers =D0=C9=D3=C1=CC(=C1):

> At Sun, 17 Jun 2007 11:37:15 +0200,
> Stefan Reinauer wrote:
>>
>> * Robert Millan <rmh@aybabtu.com> [070617 11:26]:
>>> On Sun, Jun 17, 2007 at 02:16:41AM +0200, Jeroen Dekkers wrote:
>>>> At Sun, 17 Jun 2007 17:11:44 -0600,
>>>> David Broadfoot wrote:
>>>>> I am wondering if there is plans for Grub 2 to be able to be =20
>>>>> compiled
>>>>> and run in a 64 bit enviroment. I am a part of the Cross-LFS =20
>>>>> Dev. team,
>>>>> and Under the pure 64 bit system, we have to use a 32 static =20
>>>>> version of
>>>>> grub compiled on a 32 computer in order to get it to boot, or use
>>>>> *Cough* lilo.
>>>>>
>>>>> Thanks for your time
>>
>> Interesting would also be to boot pure 64bit kernels. I think some of
>> the BSDs have their bootloader switch to 64bit long mode, so the =20
>> kernel
>> does not have to dot this anymore. Maybe grub could do the same =20
>> thing.
>
> To enable long mode you have to enable paging and I don't think the
> bootloader should be doing things like that. I also don't see any
> problems with the OS enabling long mode.
>
> Jeroen Dekkers
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-2--209563174
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=KOI8-R

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">Heh, UEFI x64 runs in long mode, =
and it has no problems doing things like that. To linearly map the first =
4GB you need a whole of 24KB worth of page tables (using 2m pages). And =
the code to enter long mode directly from RM is pretty trivial. =
RM-&gt;16PM-&gt;LM.=9A<DIV><BR =
class=3D"khtml-block-placeholder"><DIV><BR><DIV> <SPAN =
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
</DIV><BR><DIV><DIV>17.06.2007, =D7 4:03, Jeroen Dekkers =
=D0=C9=D3=C1=CC(=C1):</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">At Sun, 17 Jun 2007 11:37:15 +0200,</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Stefan Reinauer wrote:</DIV> <BLOCKQUOTE =
type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">* Robert Millan &lt;<A =
href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com</A>&gt; [070617 =
11:26]:</DIV> <BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">On Sun, Jun =
17, 2007 at 02:16:41AM +0200, Jeroen Dekkers wrote:</DIV> <BLOCKQUOTE =
type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">At Sun, 17 Jun 2007 17:11:44 =
-0600,</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">David Broadfoot wrote:</DIV> =
<BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">I am wondering if there is =
plans for Grub 2 to be able to be compiled<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">and run =
in a 64 bit enviroment. I am a part of the Cross-LFS Dev. team,<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">and =
Under the pure 64 bit system, we have to use a 32 static version of<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">grub =
compiled on a 32 computer in order to get it to boot, or use<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">*Cough* =
lilo.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Thanks for your time</DIV> =
</BLOCKQUOTE></BLOCKQUOTE></BLOCKQUOTE><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Interesting would also be to =
boot pure 64bit kernels. I think some of</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">the BSDs =
have their bootloader switch to 64bit long mode, so the kernel</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">does not have to dot this anymore. Maybe grub could =
do the same thing.</DIV> </BLOCKQUOTE><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">To enable long mode you have to =
enable paging and I don't think the</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">bootloader =
should be doing things like that. I also don't see any</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">problems with the OS enabling long mode.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Jeroen =
Dekkers</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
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

--Apple-Mail-2--209563174--


