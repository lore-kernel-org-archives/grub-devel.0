Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj10p-0001ZF-8G
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 04:57:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45478)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj10l-0001Qq-S5
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:57:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj10k-0006fO-No
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:57:31 -0500
Received: from mail-ua0-x235.google.com ([2607:f8b0:400c:c08::235]:36758)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cj10k-0006eS-IA
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:57:30 -0500
Received: by mail-ua0-x235.google.com with SMTP id 72so37743919uaf.3
	for <grub-devel@gnu.org>; Wed, 01 Mar 2017 01:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=mdKFMwc+xBnoTZu6R/uwnZOFkiIVciMBxPf2B76GK28=;
	b=gdsBOxKz/aFukY59exg4A+lJ0CqcbaYXhi9aHQykc6OcGysxyij3DSfvJNrXmTlIoV
	ruZzglXTDRnNZPOq8ab0cNGyRtIJ/2U14M/ONUAMt/oTG527GOavji8socb3EA0r0tnX
	RqUMX7V4J5BwwGNCKjIcw6n3NxpOyDz3ajLyoYNWfbs1yj3Hgd7S/aU+8MNLhlSqVJYd
	JdbPFAmlXJ2Ew/0Xpwo+/ImncNTtkogM5PrL3kv3CAsg2w3ov2VuxEvIRxUsP9VhrS3x
	M3vRYz2u+2BQ33yZeqF+sQyDtenOiNu5fnkNdtCNOB5eL9bNG0zYj+mF6nGnNIKwJ6CH
	y5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=mdKFMwc+xBnoTZu6R/uwnZOFkiIVciMBxPf2B76GK28=;
	b=p6vM8YtLbX8EBO8u4CsJeT4ItfAsDn5n/6z0W/1WlT2X1fZVZJPy+ti296s+lvdUBO
	W2VldODaeNyo4vrbxgEYUumTUJMsyC2cT/4itqIRAy9Ig27Dxu21nJ6EJxq7pdu6rP5/
	ca5NwgfcGZpEHAJ2/9vuI4DEAqQlvp6FH++8yFtyJAY2uacweYvQl/FIls2N0eSogTMk
	RPD7i8QR/3qd2dCbd6L/lB9fCrM7bN4SvppkIt9xqbDStx5DR1zg40ePf10ZCiiDIcIn
	9GxUBM024pVlrnCJ2xV0FxDPihfGe5Ae24+iP4sKscjLDIBZvlIZBPbulOaEdDbhhxr5
	OTOQ==
X-Gm-Message-State: AMke39mcID7yB483focb0LIX1ZhuX7Oi55YrSaherVsekmgBa5CbWZLmDoNBrCiNPmWNRqW8Wy8m0uF1r9elSA==
X-Received: by 10.159.56.130 with SMTP id t2mr3447252uaf.160.1488362249737;
	Wed, 01 Mar 2017 01:57:29 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Wed, 1 Mar 2017 01:57:29 -0800 (PST)
In-Reply-To: <CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
	<947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
	<CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 15:27:29 +0530
Message-ID: <CAOifn+3x-pSgR0Li+FpbNg0w9pNE69q=9SAmK4eDY4RSu10=bw@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: Matthias Lange <matthias.lange@kernkonzept.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045e6484315a080549a85713
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Mar 2017 09:57:33 -0000

--f403045e6484315a080549a85713
Content-Type: text/plain; charset=UTF-8

Sorry for typo. I meant 8250 instead of 8050 in last email

On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <gailu96@gmail.com> wrote:

> My board is Intel Oxbohill CRB (Apollo lake). On my board UART are not
> connected to PCI.
>
> I am using grub2 payload loaded by coreboot. UART works fine in coreboot
> by using memory mapped 8050 driver (https://github.com/coreboot/
> coreboot/blob/master/src/drivers/uart/uart8250mem.c), however when grub2
> is loaded it refuses to recognize UART.
>
>
>
> On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange <
> matthias.lange@kernkonzept.com> wrote:
>
>> Hi,
>>
>> On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
>> > please test patches from Matthias Lange
>> >
>> > https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html
>> >
>> >
>> > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <gailu96@gmail.com> wrote:
>> >> Hi Experts,
>> >>
>> >> I am using GRUB2 on intel apollo lake board. This board does not have
>> IO
>> >> mapped uart instead it has 8250 memory mapped UART.
>>
>> Could you share some details about the board?
>>
>> >> GRUB2 does not recognize memory mapped uart and gives error ("serial
>> port
>> >> COM0 not found). There is a 8250 memory mapped driver available in
>> coreboot.
>> >> Is it possible to port that driver to Grub2?
>>
>> My patch set adds support for 8250 MMIO PCI cards. Is the UART on your
>> board connected via PCI?
>>
>> Best,
>> Matthias.
>>
>
>

--f403045e6484315a080549a85713
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Sorry for typo. I meant 8250 instead of 8050 in last email=
</div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, Mar=
 1, 2017 at 3:21 PM, Gailu Singh <span dir=3D"ltr">&lt;<a href=3D"mailto:ga=
ilu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt;</span> wrote:<=
br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr">My board is Intel Oxbohi=
ll CRB (Apollo lake). On my board UART are not connected to PCI.=C2=A0<div>=
<br></div><div>I am using grub2 payload loaded by coreboot. UART works fine=
 in coreboot by using memory mapped 8050 driver (<a href=3D"https://github.=
com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" target=3D=
"_blank">https://github.com/coreboot/<wbr>coreboot/blob/master/src/<wbr>dri=
vers/uart/uart8250mem.c</a>), however when grub2 is loaded it refuses to re=
cognize UART.</div><div><br></div><div><br></div></div><div class=3D"HOEnZb=
"><div class=3D"h5"><div class=3D"gmail_extra"><br><div class=3D"gmail_quot=
e">On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange <span dir=3D"ltr">&lt;<a =
href=3D"mailto:matthias.lange@kernkonzept.com" target=3D"_blank">matthias.l=
ange@kernkonzept.<wbr>com</a>&gt;</span> wrote:<br><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">Hi,<br>
<span><br>
On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:<br>
&gt; please test patches from Matthias Lange<br>
&gt;<br>
&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00=
104.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archiv=
e/<wbr>html/grub-devel/2017-02/msg001<wbr>04.html</a><br>
&gt;<br>
&gt;<br>
&gt; On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<br>
&gt;&gt; Hi Experts,<br>
&gt;&gt;<br>
&gt;&gt; I am using GRUB2 on intel apollo lake board. This board does not h=
ave IO<br>
&gt;&gt; mapped uart instead it has 8250 memory mapped UART.<br>
<br>
</span>Could you share some details about the board?<br>
<span><br>
&gt;&gt; GRUB2 does not recognize memory mapped uart and gives error (&quot=
;serial port<br>
&gt;&gt; COM0 not found). There is a 8250 memory mapped driver available in=
 coreboot.<br>
&gt;&gt; Is it possible to port that driver to Grub2?<br>
<br>
</span>My patch set adds support for 8250 MMIO PCI cards. Is the UART on yo=
ur<br>
board connected via PCI?<br>
<br>
Best,<br>
Matthias.<br>
</blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--f403045e6484315a080549a85713--

