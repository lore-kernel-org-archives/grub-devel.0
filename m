Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gcob4-0002kF-IY
	for mharc-grub-devel@gnu.org; Wed, 25 Oct 2006 15:39:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gcob2-0002ic-OQ
	for grub-devel@gnu.org; Wed, 25 Oct 2006 15:39:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gcob1-0002gy-J5
	for grub-devel@gnu.org; Wed, 25 Oct 2006 15:39:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gcob0-0002gn-O7
	for grub-devel@gnu.org; Wed, 25 Oct 2006 15:39:26 -0400
Received: from [64.233.162.195] (helo=nz-out-0102.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gcob0-0005Uq-Ka
	for grub-devel@gnu.org; Wed, 25 Oct 2006 15:39:26 -0400
Received: by nz-out-0102.google.com with SMTP id i11so200400nzh
	for <grub-devel@gnu.org>; Wed, 25 Oct 2006 12:39:23 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=EdF56sA+A7XA58myPdDsuwISbw/2gaFarO83PiJo0QSMHvLN0aBCpv1Js+xlgMHztfUf1QPgxRkiK6+dIzOnaNzHXP7m+bEevvH3LXaOy3YMq19dY9EVbV1LR4GrohmGTDo14uDvA6TmcA2/FFLhyZRtpDxhw7Lg3bYnpjKuWuE=
Received: by 10.64.156.1 with SMTP id d1mr1437458qbe;
	Wed, 25 Oct 2006 12:39:18 -0700 (PDT)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.google.com with ESMTP id e17sm1099216qba.2006.10.25.12.39.17;
	Wed, 25 Oct 2006 12:39:18 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <20061025193148.GA2897@saphi>
References: <1161796417.26235.28.camel@em2.my.own.domain>
	<87pscgwawa.fsf@xs4all.nl> <20061025193148.GA2897@saphi>
Content-Type: multipart/alternative; boundary=Apple-Mail-8-961893722
Message-Id: <4C40A049-DD5B-4646-86AE-7EEDBE0EA4F3@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Wed, 25 Oct 2006 14:40:03 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
Subject: Re: [Fwd: Re: [LinuxBIOS] grub2 as payload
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
X-List-Received-Date: Wed, 25 Oct 2006 19:39:29 -0000


--Apple-Mail-8-961893722
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

http://www.ata-atapi.com/atadrvr.htm

^^- Public domain ATAPI driver.

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


On 25.10.2006, at 14:31, Tristan Gingold wrote:

> On Wed, Oct 25, 2006 at 07:41:41PM +0200, Marco Gerards wrote:
>> Svante Signell <svante.signell@telia.com> writes:
>>
>>> Any comments from the Grub development crew?
>>>
>>> -------- Forwarded Message --------
>>>> From: Stefan Reinauer <stepan@coresystems.de>
>>>> To: Svante Signell <svante.signell@telia.com>, LinuxBIOS  
>>>> mailinglist
>>>> <linuxbios@linuxbios.org>
>>>> Subject: Re: [LinuxBIOS] grub2 as payload [was: New wiki index  
>>>> page.]
>>>> Date: Wed, 25 Oct 2006 10:36:07 +0200
>>>>
>>>> * Svante Signell <svante.signell@telia.com> [061025 09:05]:
>>>>> On Mon, 2006-10-09 at 23:35 +0200, Carl-Daniel Hailfinger wrote:
>>>>>> Great!
>>>>>>
>>>>>> Now the only thing we should fix is
>>>>>> http://www.linuxbios.org/index.php/Payloads
>>>>>> where the list of possible payloads does not list Linux.
>>>>>
>>>>> Sorry for jumping into this thread: What about grub2 (not grub  
>>>>> legacy),
>>>>> does it qualify as payload for LinuxBIOS?
>>>>
>>>> In theory, yes, but grub2 is not there yet.
>>>>
>>>> Two things are required to do this though:
>>>> - add an ide driver in grub2. biosdisk is not the way to go.
>>
>> Right, it should not be that hard to add an IDE driver.  You only  
>> have
>> to focus on IDE driver development, not too much on integrating it
>> into GRUB.
> If you are interested, I have written an IDE driver for grub.  Not  
> complete
> but working.
>
> Tristan.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-8-961893722
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=ISO-8859-5

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; "><A =
href=3D"http://www.ata-atapi.com/atadrvr.htm">http://www.ata-atapi.com/ata=
drvr.htm</A><DIV><BR class=3D"khtml-block-placeholder"></DIV><DIV>^^- =
Public domain ATAPI driver.</DIV><DIV><BR><DIV> <SPAN =
class=3D"Apple-style-span" style=3D"border-collapse: separate; =
border-spacing: 0px 0px; color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 12px; font-style: normal; font-variant: normal; font-weight: =
normal; letter-spacing: normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich =
Warkentin</DIV><DIV>andrey.warkentin@gmail.com</DIV><DIV>Cell: (+1) =
(847) 321-15-55</DIV><BR class=3D"Apple-interchange-newline"></SPAN> =
</DIV><BR><DIV><DIV>On 25.10.2006, at 14:31, Tristan Gingold =
wrote:</DIV><BR class=3D"Apple-interchange-newline"><BLOCKQUOTE =
type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">On Wed, Oct 25, 2006 at =
07:41:41PM +0200, Marco Gerards wrote:</DIV> <BLOCKQUOTE =
type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Svante Signell =
&lt;svante.signell@telia.com&gt; writes:</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV> <BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Any comments from the Grub development =
crew?</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">-------- Forwarded Message --------</DIV> =
<BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">From: Stefan Reinauer =
&lt;stepan@coresystems.de&gt;</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">To: Svante =
Signell &lt;svante.signell@telia.com&gt;, LinuxBIOS =
mailinglist</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; =
">&lt;linuxbios@linuxbios.org&gt;</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Subject: Re: =
[LinuxBIOS] grub2 as payload [was: New wiki index page.]</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Date: Wed, 25 Oct 2006 10:36:07 +0200</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">* Svante =
Signell &lt;svante.signell@telia.com&gt; [061025 09:05]:</DIV> =
<BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">On Mon, 2006-10-09 at 23:35 =
+0200, Carl-Daniel Hailfinger wrote:</DIV> <BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Great!</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Now the only thing we should fix =
is</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: =
0px; margin-left: 0px; =
">http://www.linuxbios.org/index.php/Payloads</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">where the list of possible payloads does not list =
Linux.</DIV> </BLOCKQUOTE><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; min-height: 14px; =
"><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Sorry for jumping into this =
thread: What about grub2 (not grub legacy),</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">does it =
qualify as payload for LinuxBIOS?</DIV> </BLOCKQUOTE><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">In =
theory, yes, but grub2 is not there yet.</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Two things =
are required to do this though:</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">- add an ide =
driver in grub2. biosdisk is not the way to go.</DIV> =
</BLOCKQUOTE></BLOCKQUOTE><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; min-height: 14px; =
"><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Right, it should not be that =
hard to add an IDE driver.<SPAN class=3D"Apple-converted-space">=A0 =
</SPAN>You only have</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">to focus on IDE driver =
development, not too much on integrating it</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">into =
GRUB.</DIV> </BLOCKQUOTE><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">If you are interested, I =
have written an IDE driver for grub.<SPAN =
class=3D"Apple-converted-space">=A0 </SPAN>Not complete</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">but working.</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Tristan.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">Grub-devel@gnu.org</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; =
">http://lists.gnu.org/mailman/listinfo/grub-devel</DIV> =
</BLOCKQUOTE></DIV><BR></DIV></BODY></HTML>=

--Apple-Mail-8-961893722--


