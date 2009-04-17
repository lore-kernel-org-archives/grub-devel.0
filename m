Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Luxlc-0000n6-GA
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 19:46:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuxlZ-0000mF-4l
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:46:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuxlT-0000m3-Jc
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:46:39 -0400
Received: from [199.232.76.173] (port=47226 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuxlT-0000m0-Ev
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:46:35 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:57607)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LuxlS-0007Zg-Mh
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:46:35 -0400
Received: by ewy4 with SMTP id 4so1102262ewy.42
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 16:46:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=7zjtWQTi07eHfaNrrA2SKqbkVH4xolj/sgu7zyDTmIc=;
	b=nZXFdN5coR6gk3UwjayKZPCnGgS+elUvrsm/5pNMZBSAyxB05PInaOO+iJuw/LMmCA
	sj576+3pnIfamdbscpAatwrb4KOnUmRcPEDYhENjBpzjP+E3FnHJPOUnVte649Xlg36o
	seFoUaA+NgiQ3GbKhtea1wR1uVTGTbarmYyAs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BvjwekTPNgQopIZlLELDkg9Fh80Z8XeyJznsU5m1omFHFJkoCHqrJv2mabNOloIC1n
	DoUvhOW+HR4vsO4CnkeDeqjvcsg3SpoVR/2XYpDLS/Kk3NKkFvjFmqmwxhYwFbnvAAiu
	hKkOFPtiErAmT2t3aIp9wGBm9pfajPyOiMZA0=
MIME-Version: 1.0
Received: by 10.210.133.2 with SMTP id g2mr3301280ebd.31.1240011993260; Fri, 
	17 Apr 2009 16:46:33 -0700 (PDT)
In-Reply-To: <49E90CCD.90207@verizon.net>
References: <49E3E0FB.1070907@verizon.net> <1239694395.3718.5.camel@fz.local>
	<49E455B7.5040402@verizon.net> <49E4518D.1090301@gmail.com>
	<49E5A102.40701@verizon.net> <49E5A394.8050108@gmail.com>
	<49E5A91C.3000109@verizon.net> <49E5AA2F.1060305@gmail.com>
	<1240003243.6449.7.camel@localhost> <49E90CCD.90207@verizon.net>
Date: Sat, 18 Apr 2009 01:46:33 +0200
Message-ID: <d7ead6de0904171646w5e8f7f0dia8cf80ab1158157b@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c1d946025270467c8ca96
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Fri, 17 Apr 2009 23:46:41 -0000

--0015174c1d946025270467c8ca96
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sat, Apr 18, 2009 at 1:12 AM, John Stanley <jpsinthemix@verizon.net>wrot=
e:

> Hi Javier and all,
> I could probably have a version of the drivemap completed this weekend as
> well, but since I've basically simply adapted your drivempa.patch.8 to
> r2106, with little change, I'd be more comfortable going with your new pa=
tch
> since you know the code much better.
>
> In addition, in the last several days,  have started leaning away from it
> altogether -- because of the use  of an int13 intercept TSR. When I start=
ed
> looking at the drivemap patch about a week ago, I assumed it simply did s=
ome
> sort of bios (internal) table swapping only. I'm not really comfort able
> with the int13 handler redirect. I worry about (possibly rare) problems
> downstream while running Windows. On the other hand, I know it "does work=
,"
> as I and many others have been using map with grub-legasy for several yea=
rs
> now. Nevertheless, I'm now a bit apprehensive.
>
Modifying internal bios tables isn't practicable because they may be
anywhere and in any format. Windows follows the memory map supplied by
int12/int15/bda which says that the ranges used by hook are unusable. Also
even if windows overwrites int13 handle it doesn't matter at all because
windows switches to its own disk drivers after initial start

>
> For me, for the time-being, as my laptops are all Thinkpads, which have
> bios supplied "boot device table"  functionality (via f12 on poweron), I =
can
> live without drivemap for those occasions when I need to come down from t=
he
> hilltop to work on Windows.
>
> What I'd like to do with drivemap, is to do boot device swapping by
> changing in the bios which device is to be treated as the "first" boot
> device, which is the second, etc. I know this is doable in principle, but=
 it
> may not be practical, or wise-- I'm not sure.

There is no public API to do so. So you need to reverse engineer BIOS which
is impractical to do for every possible mobo.

>  It would also have to be done in a way which does not "pull the rug out =
on
> grub" insofar as boot device enumeration is concerned.
>
>
> Javier Mart=EDn wrote:
>
>> Hello there. I am the original author of the drivemap command. I was
>> told by a friend that it was being discussed again on the GRUB list, so
>> I came back and examined the two new enabling functionalities, preboot
>> hooks and mmap. I've adapted drivemap to use them both, and I'm
>> polishing some rough edges. I might send a new version of the patch this
>> weekend. Should people, however, prefer John's version, I'd be glad to
>> assist.
>>
>> El mi=E9, 15-04-2009 a las 11:34 +0200, phcoder escribi=F3:
>>
>>
>>> Yes it is. Also it's better to use grub_mmap_iterate instead of basing
>>> the location on 0x413 value. How to do it look at mmap/i386/pc/mmap.c
>>>
>>>
>> The preboot hooks patch works beautifully. However, mmap causes some
>> sort of glitch that makes FreeDOS (one of my three drivemap tests,
>> together with ReactOS and XP) triple-fault. I've been trying to debug it
>> with GDB-over-QEMU, but it is a real PITA. I haven't found any sort of
>> bug in the mmap code, so I'm quite dumbfounded right now. Nevertheless,
>> I'm proceeding to the XP test, which would likely be the most common use
>> case for drivemap.
>>
>>  -----------------------------------------------------------------------=
-
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174c1d946025270467c8ca96
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sat, Apr 18, 2009 at 1:12 AM, John St=
anley <span dir=3D"ltr">&lt;<a href=3D"mailto:jpsinthemix@verizon.net">jpsi=
nthemix@verizon.net</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt=
 0.8ex; padding-left: 1ex;">
Hi Javier and all,<br>
I could probably have a version of the drivemap completed this weekend as w=
ell, but since I&#39;ve basically simply adapted your drivempa.patch.8 to r=
2106, with little change, I&#39;d be more comfortable going with your new p=
atch since you know the code much better.<br>

<br>
In addition, in the last several days, =A0have started leaning away from it=
 altogether -- because of the use =A0of an int13 intercept TSR. When I star=
ted looking at the drivemap patch about a week ago, I assumed it simply did=
 some sort of bios (internal) table swapping only. I&#39;m not really comfo=
rt able with the int13 handler redirect. I worry about (possibly rare) prob=
lems downstream while running Windows. On the other hand, I know it &quot;d=
oes work,&quot; as I and many others have been using map with grub-legasy f=
or several years now. Nevertheless, I&#39;m now a bit apprehensive.<br>

</blockquote><div>Modifying internal bios tables isn&#39;t practicable beca=
use they may be anywhere and in any format. Windows follows the memory map =
supplied by int12/int15/bda which says that the ranges used by hook are unu=
sable. Also even if windows overwrites int13 handle it doesn&#39;t matter a=
t all because windows switches to its own disk drivers after initial start<=
br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
For me, for the time-being, as my laptops are all Thinkpads, which have bio=
s supplied &quot;boot device table&quot; =A0functionality (via f12 on power=
on), I can live without drivemap for those occasions when I need to come do=
wn from the hilltop to work on Windows.<br>

<br>
What I&#39;d like to do with drivemap, is to do boot device swapping by cha=
nging in the bios which device is to be treated as the &quot;first&quot; bo=
ot device, which is the second, etc. I know this is doable in principle, bu=
t it may not be practical, or wise-- I&#39;m not sure. </blockquote>
<div>There is no public API to do so. So you need to reverse engineer BIOS =
which is impractical to do for every possible mobo. <br></div><blockquote c=
lass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); ma=
rgin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
=A0It would also have to be done in a way which does not &quot;pull the rug=
 out on grub&quot; insofar as boot device enumeration is concerned.<br>
<br>
<br>
Javier Mart=EDn wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div></div><=
div class=3D"h5">
Hello there. I am the original author of the drivemap command. I was<br>
told by a friend that it was being discussed again on the GRUB list, so<br>
I came back and examined the two new enabling functionalities, preboot<br>
hooks and mmap. I&#39;ve adapted drivemap to use them both, and I&#39;m<br>
polishing some rough edges. I might send a new version of the patch this<br=
>
weekend. Should people, however, prefer John&#39;s version, I&#39;d be glad=
 to<br>
assist.<br>
<br>
El mi=E9, 15-04-2009 a las 11:34 +0200, phcoder escribi=F3:<br>
 =A0<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Yes it is. Also it&#39;s better to use grub_mmap_iterate instead of basing =
the location on 0x413 value. How to do it look at mmap/i386/pc/mmap.c<br>
 =A0 =A0<br>
</blockquote>
The preboot hooks patch works beautifully. However, mmap causes some<br>
sort of glitch that makes FreeDOS (one of my three drivemap tests,<br>
together with ReactOS and XP) triple-fault. I&#39;ve been trying to debug i=
t<br>
with GDB-over-QEMU, but it is a real PITA. I haven&#39;t found any sort of<=
br>
bug in the mmap code, so I&#39;m quite dumbfounded right now. Nevertheless,=
<br>
I&#39;m proceeding to the XP test, which would likely be the most common us=
e<br>
case for drivemap.<br>
<br></div></div>
 =A0-----------------------------------------------------------------------=
-<div class=3D"im"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
 =A0<br>
</div></blockquote><div><div></div><div class=3D"h5">
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--0015174c1d946025270467c8ca96--


