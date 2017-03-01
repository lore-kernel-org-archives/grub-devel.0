Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj0vU-0005iM-OT
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 04:52:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj0vS-0005gQ-Em
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:52:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj0vR-0004sw-0Y
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:52:02 -0500
Received: from mail-vk0-x22e.google.com ([2607:f8b0:400c:c05::22e]:34146)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cj0vQ-0004ss-QM
	for grub-devel@gnu.org; Wed, 01 Mar 2017 04:52:00 -0500
Received: by mail-vk0-x22e.google.com with SMTP id r136so6348662vke.1
	for <grub-devel@gnu.org>; Wed, 01 Mar 2017 01:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=0oHY74dO2GGO7ccz+LDLy+yybvrk4OU2MUiDzibPWAk=;
	b=seBpbWIrXMAG01vUSRrUQg1NWOA62dQ+gaVEbxP3z4R8w/4kHUVQvLb+QkDJSAte8a
	1rOkbG6tH3Bm5IDLgFVZfb3CrQ+Z7xGoX+YjXLYsQvAwxyUCOIND5dwsIMI4Ei919+bo
	BioTvOViF6aWjENUQsjy0GDh3DATcS5GgkThkqhO79+MQL0XtRnCtYVziF3l6huAX/QZ
	Lbep5VQuX1fzsenIucjV4SlHQwNnEaurZ1WsJyt87hzz0alDKnf+Oa8FeGK0RcLFctmk
	rEtIOSfnmDZVbM3lsnArWt9jqNsiNNOjT3vCa6BR1+2RKgybTc5lXG0pnLLzvYJivPEQ
	etYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=0oHY74dO2GGO7ccz+LDLy+yybvrk4OU2MUiDzibPWAk=;
	b=e+16tzuESATzf7QPqjLHkEmNYcGEVkuQoiyZHrtnQwZoHuuK3L4evuG4hmj/vItO53
	G3QUc7MqBCHdqT98W0cHzyXHATs8DWYKwMY9RFU0EzJQ3q/6L6jYy9VZP+yDRXTVfAc5
	3eu/+PPk6qvHtPz54HM/ohlnmq3u6yPMshIWb+O+f1Cz71jOKY9o/RxS9soyYTKtXKo7
	wMZL/aZAT8iv+/eca8EGo7/Dhnqnz4lvsz8gwJQ62Kxl/pMyh7oV6BTF/3/6a/UvdSme
	duI2wt5SaUNKX/JhG4B7FsK0Jvww5CztUuJoTEN7qXfpwiIeMNq6Uha/6i0Nb2Penp4q
	Texw==
X-Gm-Message-State: AMke39kGTAHbAb7e7qGv1JcsrUKo8217wPCeIxNMf6axDindUVf8Vd5KvBM7Yqjv8A701J5VMPMHH+/+DejC+w==
X-Received: by 10.31.85.4 with SMTP id j4mr3013270vkb.1.1488361920066; Wed, 01
	Mar 2017 01:52:00 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Wed, 1 Mar 2017 01:51:59 -0800 (PST)
In-Reply-To: <947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
	<947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 15:21:59 +0530
Message-ID: <CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: Matthias Lange <matthias.lange@kernkonzept.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114e5abc8afb320549a8433f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22e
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
X-List-Received-Date: Wed, 01 Mar 2017 09:52:03 -0000

--001a114e5abc8afb320549a8433f
Content-Type: text/plain; charset=UTF-8

My board is Intel Oxbohill CRB (Apollo lake). On my board UART are not
connected to PCI.

I am using grub2 payload loaded by coreboot. UART works fine in coreboot by
using memory mapped 8050 driver (
https://github.com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c),
however when grub2 is loaded it refuses to recognize UART.



On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange <
matthias.lange@kernkonzept.com> wrote:

> Hi,
>
> On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
> > please test patches from Matthias Lange
> >
> > https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html
> >
> >
> > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <gailu96@gmail.com> wrote:
> >> Hi Experts,
> >>
> >> I am using GRUB2 on intel apollo lake board. This board does not have IO
> >> mapped uart instead it has 8250 memory mapped UART.
>
> Could you share some details about the board?
>
> >> GRUB2 does not recognize memory mapped uart and gives error ("serial
> port
> >> COM0 not found). There is a 8250 memory mapped driver available in
> coreboot.
> >> Is it possible to port that driver to Grub2?
>
> My patch set adds support for 8250 MMIO PCI cards. Is the UART on your
> board connected via PCI?
>
> Best,
> Matthias.
>

--001a114e5abc8afb320549a8433f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">My board is Intel Oxbohill CRB (Apollo lake). On my board =
UART are not connected to PCI.=C2=A0<div><br></div><div>I am using grub2 pa=
yload loaded by coreboot. UART works fine in coreboot by using memory mappe=
d 8050 driver (<a href=3D"https://github.com/coreboot/coreboot/blob/master/=
src/drivers/uart/uart8250mem.c">https://github.com/coreboot/coreboot/blob/m=
aster/src/drivers/uart/uart8250mem.c</a>), however when grub2 is loaded it =
refuses to recognize UART.</div><div><br></div><div><br></div></div><div cl=
ass=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, Mar 1, 2017 at 3=
:08 PM, Matthias Lange <span dir=3D"ltr">&lt;<a href=3D"mailto:matthias.lan=
ge@kernkonzept.com" target=3D"_blank">matthias.lange@kernkonzept.com</a>&gt=
;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<span class=3D""><br>
On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:<br>
&gt; please test patches from Matthias Lange<br>
&gt;<br>
&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00=
104.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archiv=
e/<wbr>html/grub-devel/2017-02/<wbr>msg00104.html</a><br>
&gt;<br>
&gt;<br>
&gt; On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com">gailu96@gmail.com</a>&gt; wrote:<br>
&gt;&gt; Hi Experts,<br>
&gt;&gt;<br>
&gt;&gt; I am using GRUB2 on intel apollo lake board. This board does not h=
ave IO<br>
&gt;&gt; mapped uart instead it has 8250 memory mapped UART.<br>
<br>
</span>Could you share some details about the board?<br>
<span class=3D""><br>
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

--001a114e5abc8afb320549a8433f--

