Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rzn9X-0007Fm-GD
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 05:40:59 -0500
Received: from eggs.gnu.org ([140.186.70.92]:48578)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1Rzn9R-0007FZ-GU
	for grub-devel@gnu.org; Tue, 21 Feb 2012 05:40:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1Rzn9N-0005PO-72
	for grub-devel@gnu.org; Tue, 21 Feb 2012 05:40:53 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:49422)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1Rzn9N-0005PJ-3A
	for grub-devel@gnu.org; Tue, 21 Feb 2012 05:40:49 -0500
Received: by vbip1 with SMTP id p1so5176837vbi.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 02:40:48 -0800 (PST)
Received-SPF: pass (google.com: domain of dce.pulkit@gmail.com designates
	10.52.66.166 as permitted sender) client-ip=10.52.66.166; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of dce.pulkit@gmail.com
	designates 10.52.66.166 as permitted sender)
	smtp.mail=dce.pulkit@gmail.com;
	dkim=pass header.i=dce.pulkit@gmail.com
Received: from mr.google.com ([10.52.66.166])
	by 10.52.66.166 with SMTP id g6mr5103461vdt.34.1329820848452 (num_hops
	= 1); Tue, 21 Feb 2012 02:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=HR4DFQFOVtEZWONpAhdNMz971gw0MD5oJS6/72iaPjQ=;
	b=sjyaxJvaaYLYevVMnfKHKjm1mPqu9JmiXS0imcFcQz9l2YeP0Q+gOcgzGYjp744XCT
	88c/1ngnUxUwoqr7Rs0H+NBsViJjKMfMRLuznJ7vEv8389U3rwKvCWm8xojf1CBg68Bp
	y6gkDEumgw56DUZVc1vhI34w8+Aj+KR3xZOcs=
MIME-Version: 1.0
Received: by 10.52.66.166 with SMTP id g6mr4166136vdt.34.1329820846658; Tue,
	21 Feb 2012 02:40:46 -0800 (PST)
Received: by 10.220.193.201 with HTTP; Tue, 21 Feb 2012 02:40:46 -0800 (PST)
In-Reply-To: <4F436ED0.5050405@gmail.com>
References: <CAFQe7dMru2oULh+1hvgEtKjyjNzaJm9UA4yeQmDKCE7+evifHg@mail.gmail.com>
	<4F436ED0.5050405@gmail.com>
Date: Tue, 21 Feb 2012 16:10:46 +0530
Message-ID: <CAFQe7dM7vnh7Yx0OTdUAdV+6p_0KzhcbhWoeoCSg9UUm0DKw-A@mail.gmail.com>
Subject: Re: grub-0.97 reboot
From: pulkit <dce.pulkit@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=20cf307f30922e133204b9770bcc
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Feb 2012 10:40:57 -0000

--20cf307f30922e133204b9770bcc
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

I can upgrade to grub2 but
this can be done with grub2?
2012/2/21 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 21.02.2012 10:21, pulkit wrote:
>
>> Hi all,
>>
>> I want to add a small feature to the grub-0.97.
>>
> GRUB Legacy isn't developped anymore. Please upgrade to GRUB2.
>
>> my disk partition layout is
>> 1)partition1-Main kernel(A) and rootfs image(A)
>> 2)partition2-Recovery kernel(B) and rootfs(B).
>>
>> I have made two entry for these in menu.lst with default set to 0 i.e
>> always execute the main kernel.
>> I am checking sha1 of the kernel during boot time and in case of sha1
>> mismatch i want to boot with the
>> second recovery kernel and do firmware recovery.
>>
>> My sha1 is working fine but i am not able to boot with the second kernel
>> during sha1 mismatch.
>>
>> Earlier i thought to edit the configuration file(menu.lst) in case of
>> sha1 mismatch and use grub_reboot.
>> But  no write support is there for ext in grub-0.97.
>> So I am looking for another methods
>>
>> Regards
>> Pulkit
>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>

--20cf307f30922e133204b9770bcc
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<br><div>I can upgrade to grub2 but </div><div>this can be done with grub2?=
<br></div><div class=3D"gmail_quote">2012/2/21 Vladimir &#39;=F6-coder/phco=
der&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.c=
om">phcoder@gmail.com</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On <a href=3D"tel:21.02.20=
12%2010" value=3D"+12102201210" target=3D"_blank">21.02.2012 10</a>:21, pul=
kit wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi all,<br>
<br>
I want to add a small feature to the grub-0.97.<br>
</blockquote></div>
GRUB Legacy isn&#39;t developped anymore. Please upgrade to GRUB2.<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div><div class=3D"h5">
my disk partition layout is<br>
1)partition1-Main kernel(A) and rootfs image(A)<br>
2)partition2-Recovery kernel(B) and rootfs(B).<br>
<br>
I have made two entry for these in menu.lst with default set to 0 i.e alway=
s execute the main kernel.<br>
I am checking sha1 of the kernel during boot time and in case of sha1 misma=
tch i want to boot with the<br>
second recovery kernel and do firmware recovery.<br>
<br>
My sha1 is working fine but i am not able to boot with the second kernel du=
ring sha1 mismatch.<br>
<br>
Earlier i thought to edit the configuration file(menu.lst) in case of sha1 =
mismatch and use grub_reboot.<br>
But =A0no write support is there for ext in grub-0.97.<br>
So I am looking for another methods<br>
<br>
Regards<br>
Pulkit<br>
<br>
<br>
<br>
<br></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><span class=3D"HO=
EnZb"><font color=3D"#888888"><br>
</font></span></blockquote><span class=3D"HOEnZb"><font color=3D"#888888">
<br>
<br>
-- <br>
Regards<br>
Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
</font></span></blockquote></div><br>

--20cf307f30922e133204b9770bcc--

