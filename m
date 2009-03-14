Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiJ7C-0006Xm-8C
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2009 21:56:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiJ7B-0006Xh-AE
	for grub-devel@gnu.org; Fri, 13 Mar 2009 21:56:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiJ75-0006XV-SO
	for grub-devel@gnu.org; Fri, 13 Mar 2009 21:56:40 -0400
Received: from [199.232.76.173] (port=58874 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiJ75-0006XS-Mf
	for grub-devel@gnu.org; Fri, 13 Mar 2009 21:56:35 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:6075)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LiJ75-0005UU-30
	for grub-devel@gnu.org; Fri, 13 Mar 2009 21:56:35 -0400
Received: by wf-out-1314.google.com with SMTP id 28so1969843wfc.24
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 18:56:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=aV8d3jE5JyNqXgHhcD1rryzCF6jCyxnv6325kW+t828=;
	b=h8H7Y9svJnvZ1zzoOTVyG/dosaZ7jkXRgaUnpYHb1Ij1ElihG/mgqgCR/Qgt/VffJB
	ESSF1NjAPt1QEwcbiZlsTSRsRs2tXX4ZGdB9wx33MCEdcd3czlaSTEgsePP369KcLYZC
	cakyIR/EPa+A0dESFADJecFd4Q4NyOYBvkAkw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=AqNIU8AlnpS96Nvu+gGT9D+63uZoCJhQqfumkQNMcL43FdGeqnuUBZe5n10rIPX5VL
	QNx2am2wLf18XacKYACUlL9D+oeGzP11S8l8+C2DSm4Go2/F6I7Sm+7PLJ0QCYR/HgwO
	YQFHp/m0Cm8woa4am3MoQuFrN8jQoavkT5eRk=
MIME-Version: 1.0
Received: by 10.143.18.16 with SMTP id v16mr930823wfi.142.1236995794298; Fri, 
	13 Mar 2009 18:56:34 -0700 (PDT)
In-Reply-To: <49BA95C0.2030702@gmail.com>
References: <gp6th0$qlr$1@ger.gmane.org> <49B83E6B.1040300@gmail.com>
	<gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
	<gpdqek$qbs$1@ger.gmane.org> <49BA7E18.8080509@gmail.com>
	<gpe129$jk9$1@ger.gmane.org> <49BA95C0.2030702@gmail.com>
Date: Sat, 14 Mar 2009 12:56:34 +1100
Message-ID: <48f46e890903131856k62c8723dkf9ef989babea3735@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e8ff64e867c704650a8690
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Sat, 14 Mar 2009 01:56:41 -0000

--001636e8ff64e867c704650a8690
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

grub.efi booting from hfsplus on external msdos usb drive has worked for me,
maybe I was usiing rEFIt.

On Sat, Mar 14, 2009 at 4:20 AM, phcoder <phcoder@gmail.com> wrote:

> Apple says that booting from msdos partition is unsupported, however I've
> reports of people successfully doing so
> Grant Edwards wrote:
>
>> On 2009-03-13, phcoder <phcoder@gmail.com> wrote:
>>
>>  Have you tried booting from hfs+ on msdos?
>>>
>>
>> Actually I haven't.  I found multiple postings in various
>> places saying that Mac firmware would only boot from USB drives
>> if they were GPT partitioned, so I never bothered to try it.
>>
>> I'll give that a try as well.
>>
>>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--001636e8ff64e867c704650a8690
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

grub.efi booting from hfsplus on external msdos usb drive has worked for me=
, maybe I was usiing rEFIt.<br><br><div class=3D"gmail_quote">On Sat, Mar 1=
4, 2009 at 4:20 AM, phcoder <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder=
@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Apple says that b=
ooting from msdos partition is unsupported, however I&#39;ve reports of peo=
ple successfully doing so<div class=3D"im">
<br>
Grant Edwards wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On 2009-03-13, phcoder &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_=
blank">phcoder@gmail.com</a>&gt; wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Have you tried booting from hfs+ on msdos?<br>
</blockquote>
<br>
Actually I haven&#39;t. =A0I found multiple postings in various<br>
places saying that Mac firmware would only boot from USB drives<br>
if they were GPT partitioned, so I never bothered to try it.<br>
<br>
I&#39;ll give that a try as well.<br>
<br>
</blockquote>
<br>
<br>
-- <br>
<br></div>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--001636e8ff64e867c704650a8690--


