Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzpmS-00047t-76
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 08:29:20 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36554)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1RzpmK-00047U-CZ
	for grub-devel@gnu.org; Tue, 21 Feb 2012 08:29:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1RzpmE-0006ja-4G
	for grub-devel@gnu.org; Tue, 21 Feb 2012 08:29:12 -0500
Received: from mail-vx0-f169.google.com ([209.85.220.169]:52074)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dce.pulkit@gmail.com>) id 1RzpmD-0006jU-Vu
	for grub-devel@gnu.org; Tue, 21 Feb 2012 08:29:06 -0500
Received: by vcbf13 with SMTP id f13so5273098vcb.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 05:29:05 -0800 (PST)
Received-SPF: pass (google.com: domain of dce.pulkit@gmail.com designates
	10.52.90.111 as permitted sender) client-ip=10.52.90.111; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of dce.pulkit@gmail.com
	designates 10.52.90.111 as permitted sender)
	smtp.mail=dce.pulkit@gmail.com;
	dkim=pass header.i=dce.pulkit@gmail.com
Received: from mr.google.com ([10.52.90.111])
	by 10.52.90.111 with SMTP id bv15mr306872vdb.34.1329830945519 (num_hops
	= 1); Tue, 21 Feb 2012 05:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=uoj+PPotK89r/ORh+ySrGf3QjsZ/HLDe4r5BCes/JWA=;
	b=G49CWawukZ9cKr46OMHQBh1yw9xgsoMl3hlc9/61Z/L8R5P/qMDxS5J5m0M9/sDCxG
	OW1CJ22jwH6vKLc7xeXUww2WHLbnjUIMfg4nn/mRgOud6uRWbZKlafELB5oKQJ5WDlHz
	1vG9qZHHV+mhN/Tth61mvK2WUV4v/iy+WsdrY=
MIME-Version: 1.0
Received: by 10.52.90.111 with SMTP id bv15mr260989vdb.34.1329830945458; Tue,
	21 Feb 2012 05:29:05 -0800 (PST)
Received: by 10.220.193.201 with HTTP; Tue, 21 Feb 2012 05:29:05 -0800 (PST)
In-Reply-To: <4F4393A9.2070308@gmail.com>
References: <CAFQe7dMru2oULh+1hvgEtKjyjNzaJm9UA4yeQmDKCE7+evifHg@mail.gmail.com>
	<4F436ED0.5050405@gmail.com>
	<CAFQe7dM7vnh7Yx0OTdUAdV+6p_0KzhcbhWoeoCSg9UUm0DKw-A@mail.gmail.com>
	<4F4393A9.2070308@gmail.com>
Date: Tue, 21 Feb 2012 18:59:05 +0530
Message-ID: <CAFQe7dOVs0xE+p1BcMZx6NeqUgwgr7jZPbPcfyyCswvtDYrVJw@mail.gmail.com>
Subject: Re: grub-0.97 reboot
From: pulkit <dce.pulkit@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=20cf307f3bfe1d88d304b97965bc
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Tue, 21 Feb 2012 13:29:18 -0000

--20cf307f3bfe1d88d304b97965bc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

k..
But i was able to switch to second kernel in case of tampered kernel

Anyways I'll try grub2

2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 21.02.2012 11:40, pulkit wrote:
>
>>
>> I can upgrade to grub2 but
>> this can be done with grub2?
>>
> yes
>
>> 2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com<=
mailto:
>> phcoder@gmail.com>>
>>
>>
>>    On 21.02.2012 10 <tel:21.02.2012%2010>:21, pulkit wrote:
>>
>>        Hi all,
>>
>>        I want to add a small feature to the grub-0.97.
>>
>>    GRUB Legacy isn't developped anymore. Please upgrade to GRUB2.
>>
>>        my disk partition layout is
>>        1)partition1-Main kernel(A) and rootfs image(A)
>>        2)partition2-Recovery kernel(B) and rootfs(B).
>>
>>        I have made two entry for these in menu.lst with default set
>>        to 0 i.e always execute the main kernel.
>>        I am checking sha1 of the kernel during boot time and in case
>>        of sha1 mismatch i want to boot with the
>>        second recovery kernel and do firmware recovery.
>>
>>        My sha1 is working fine but i am not able to boot with the
>>        second kernel during sha1 mismatch.
>>
>>        Earlier i thought to edit the configuration file(menu.lst) in
>>        case of sha1 mismatch and use grub_reboot.
>>        But  no write support is there for ext in grub-0.97.
>>        So I am looking for another methods
>>
>>        Regards
>>        Pulkit
>>
>>
>>
>>
>>        _______________________________________________
>>        Grub-devel mailing list
>>        Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>>
>>        https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>
>>    --     Regards
>>    Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>

--20cf307f3bfe1d88d304b97965bc
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<br><div>k..<br></div><div>But i was able to switch to second kernel in cas=
e of tampered kernel</div><div><br></div><div>Anyways I&#39;ll try grub2</d=
iv><div><br></div><div class=3D"gmail_quote">2012/2/21 Vladimir &#39;=F6-co=
der/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder=
@gmail.com">phcoder@gmail.com</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On <a href=3D"tel:21.02.20=
12%2011" value=3D"+12102201211" target=3D"_blank">21.02.2012 11</a>:40, pul=
kit wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
I can upgrade to grub2 but<br>
this can be done with grub2?<br>
</blockquote></div>
yes<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
2012/2/21 Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko &lt;<a href=3D"ma=
ilto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a> &lt;mailto:=
<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a=
>&gt;&gt;<div class=3D"im">
<br>
<br>
 =A0 =A0On <a href=3D"tel:21.02.2012%2010" value=3D"+12102201210" target=3D=
"_blank">21.02.2012 10</a> &lt;tel:21.02.2012%2010&gt;:21, pulkit wrote:<br=
>
<br>
 =A0 =A0 =A0 =A0Hi all,<br>
<br>
 =A0 =A0 =A0 =A0I want to add a small feature to the grub-0.97.<br>
<br>
 =A0 =A0GRUB Legacy isn&#39;t developped anymore. Please upgrade to GRUB2.<=
br>
<br>
 =A0 =A0 =A0 =A0my disk partition layout is<br>
 =A0 =A0 =A0 =A01)partition1-Main kernel(A) and rootfs image(A)<br>
 =A0 =A0 =A0 =A02)partition2-Recovery kernel(B) and rootfs(B).<br>
<br>
 =A0 =A0 =A0 =A0I have made two entry for these in menu.lst with default se=
t<br>
 =A0 =A0 =A0 =A0to 0 i.e always execute the main kernel.<br>
 =A0 =A0 =A0 =A0I am checking sha1 of the kernel during boot time and in ca=
se<br>
 =A0 =A0 =A0 =A0of sha1 mismatch i want to boot with the<br>
 =A0 =A0 =A0 =A0second recovery kernel and do firmware recovery.<br>
<br>
 =A0 =A0 =A0 =A0My sha1 is working fine but i am not able to boot with the<=
br>
 =A0 =A0 =A0 =A0second kernel during sha1 mismatch.<br>
<br>
 =A0 =A0 =A0 =A0Earlier i thought to edit the configuration file(menu.lst) =
in<br>
 =A0 =A0 =A0 =A0case of sha1 mismatch and use grub_reboot.<br>
 =A0 =A0 =A0 =A0But =A0no write support is there for ext in grub-0.97.<br>
 =A0 =A0 =A0 =A0So I am looking for another methods<br>
<br>
 =A0 =A0 =A0 =A0Regards<br>
 =A0 =A0 =A0 =A0Pulkit<br>
<br>
<br>
<br>
<br>
 =A0 =A0 =A0 =A0_______________________________________________<br>
 =A0 =A0 =A0 =A0Grub-devel mailing list<br></div>
 =A0 =A0 =A0 =A0<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Gru=
b-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org" target=
=3D"_blank">Grub-devel@gnu.org</a>&gt;<div class=3D"im"><br>
 =A0 =A0 =A0 =A0<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-deve=
l" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br>
<br>
<br>
<br>
 =A0 =A0-- =A0 =A0 Regards<br>
 =A0 =A0Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</div></blockquote><div class=3D"HOEnZb"><div class=3D"h5">
<br>
<br>
-- <br>
Regards<br>
Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
</div></div></blockquote></div><br>

--20cf307f3bfe1d88d304b97965bc--

