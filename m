Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj1Yp-00053b-W8
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 05:32:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj1Yo-00053R-0A
	for grub-devel@gnu.org; Wed, 01 Mar 2017 05:32:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj1Ym-0003T4-Kk
	for grub-devel@gnu.org; Wed, 01 Mar 2017 05:32:42 -0500
Received: from mail-vk0-x229.google.com ([2607:f8b0:400c:c05::229]:34168)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cj1Ym-0003T0-Es
	for grub-devel@gnu.org; Wed, 01 Mar 2017 05:32:40 -0500
Received: by mail-vk0-x229.google.com with SMTP id r136so6707696vke.1
	for <grub-devel@gnu.org>; Wed, 01 Mar 2017 02:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=XbIXihQdCGHCPB9QeCqY0vmOZezxt6UqZ2FAAhwvg+8=;
	b=Db29dNq0fDjlUaJm2WuiHG+wcTxoTP/Y32m27WLmqhM0ncilGNNilBaa4C5Htl/BYT
	yv2mH96U+Dhn/wvIc+bEufXvcDyxbiuVeHT87Z1BgnCMPSKQXzSdxdEjinY2Ja5vEvRR
	Dc8aiUaXIKG0u4YolmmS3ztOarX0/BtuRXyZlgdmRz0V0Ioh8XZNEMdmNh1SHlpJ+HLF
	Lke2qOjUxuBJxz3f1NmB6lqPR90MdeqoPrNwHp1A3gnU1jRr1Fzcy9RbfGEmMy5I80lk
	oeX4fQoJ/jo1wLk7veoOtgoqxccg0809bgqW/TSiQ/IOedTs+bibuaQD+mcMDae0W/W7
	6HZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=XbIXihQdCGHCPB9QeCqY0vmOZezxt6UqZ2FAAhwvg+8=;
	b=iayJ5j6NL/kjVkickd/1a5b1SKoncSRCnLwFV+Us1ILqSrWB3J5ZR/iTQQ/L56E/es
	Z0nziMxQfQ7oHfjCebswich9/sFtsOGnZ4CGLIeeUC8x5wGOVzS2G09nC6OKPCCHgCNR
	ghsA4fnoadB1wCgOFa4OlaOrlhvY4eVpFZbFdCYCvohg2l2u41kUqpnSJDACgTvZwG0v
	PfeeS3wBunY35ov//m108mzWPsGbodQKBm+ei3x2FsRUf2Ri+X1nRGMc6NBepAfJ+f4W
	RqlV9IARHmWQH54C7U6Y9VQmoI6UUvbxOCxAJyec0rHcXvm4dfCpNWTrcJPgkiJ8v8oN
	xLrg==
X-Gm-Message-State: AMke39m2XrbrUNRFSgrFAPC3mqviLcirBsddQ214diHqyQCRDJYwRCEfj4fs5LXOe0d6ZtGIQi5rJV+QWLuUpA==
X-Received: by 10.31.85.4 with SMTP id j4mr34430vkb.1.1488364359876; Wed, 01
	Mar 2017 02:32:39 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Wed, 1 Mar 2017 02:32:39 -0800 (PST)
In-Reply-To: <CAOifn+3x-pSgR0Li+FpbNg0w9pNE69q=9SAmK4eDY4RSu10=bw@mail.gmail.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
	<947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
	<CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
	<CAOifn+3x-pSgR0Li+FpbNg0w9pNE69q=9SAmK4eDY4RSu10=bw@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 16:02:39 +0530
Message-ID: <CAOifn+0tYkNd13oeDdJQye0d1chSd3p2mCprCQ8PXEmd6AQoZQ@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: Matthias Lange <matthias.lange@kernkonzept.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114e5abcf787190549a8d44a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::229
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
X-List-Received-Date: Wed, 01 Mar 2017 10:32:43 -0000

--001a114e5abcf787190549a8d44a
Content-Type: text/plain; charset=UTF-8

I checked coreboot where in the memory it is mapped and it seems to be on
PCIE. Relevant code from coreboot. So I am hopeful that patch will work.
---------
uintptr_t uart_platform_base(int idx)
{
u8      *pcie;
u32      tmp;
idx  = idx & 3;
pcie = (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
tmp  = read32 (pcie + PCI_BASE_ADDRESS_0);
if (tmp == 0xFFFFFFFF) {
/* the device might be hidden */
return LPSS_UART_BASE_ADDRESS;
} else {
return (uintptr_t) (tmp & 0xFFFFFFF0);
}
}
---------

 I applied the patches and run make clean followed by make but build failed
as follows
------------------------
cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm -f
moddep.lst; exit 1)
grub_ns8250_pci_mmio_init in serial is not defined
make[3]: *** [moddep.lst] Error 1
------------------------


On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh <gailu96@gmail.com> wrote:

> Sorry for typo. I meant 8250 instead of 8050 in last email
>
> On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <gailu96@gmail.com> wrote:
>
>> My board is Intel Oxbohill CRB (Apollo lake). On my board UART are not
>> connected to PCI.
>>
>> I am using grub2 payload loaded by coreboot. UART works fine in coreboot
>> by using memory mapped 8050 driver (https://github.com/coreboot/c
>> oreboot/blob/master/src/drivers/uart/uart8250mem.c), however when grub2
>> is loaded it refuses to recognize UART.
>>
>>
>>
>> On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange <
>> matthias.lange@kernkonzept.com> wrote:
>>
>>> Hi,
>>>
>>> On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
>>> > please test patches from Matthias Lange
>>> >
>>> > https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html
>>> >
>>> >
>>> > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <gailu96@gmail.com> wrote:
>>> >> Hi Experts,
>>> >>
>>> >> I am using GRUB2 on intel apollo lake board. This board does not have
>>> IO
>>> >> mapped uart instead it has 8250 memory mapped UART.
>>>
>>> Could you share some details about the board?
>>>
>>> >> GRUB2 does not recognize memory mapped uart and gives error ("serial
>>> port
>>> >> COM0 not found). There is a 8250 memory mapped driver available in
>>> coreboot.
>>> >> Is it possible to port that driver to Grub2?
>>>
>>> My patch set adds support for 8250 MMIO PCI cards. Is the UART on your
>>> board connected via PCI?
>>>
>>> Best,
>>> Matthias.
>>>
>>
>>
>

--001a114e5abcf787190549a8d44a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I checked coreboot where in the memory it is mapped and it=
 seems to be on PCIE. Relevant code from coreboot. So I am hopeful that pat=
ch will work.<div><div>---------</div><div><div>uintptr_t uart_platform_bas=
e(int idx)</div><div>{</div><div><span class=3D"gmail-Apple-tab-span" style=
=3D"white-space:pre">	</span>u8 =C2=A0 =C2=A0 =C2=A0*pcie;</div><div><span =
class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>u32 =C2=A0=
 =C2=A0 =C2=A0tmp;</div><div><span class=3D"gmail-Apple-tab-span" style=3D"=
white-space:pre">		</span></div><div><span class=3D"gmail-Apple-tab-span" s=
tyle=3D"white-space:pre">	</span>idx =C2=A0=3D idx &amp; 3;</div><div><span=
 class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>pcie =3D =
(u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);<span class=3D"gmail-Apple-ta=
b-span" style=3D"white-space:pre">	</span></div><div><span class=3D"gmail-A=
pple-tab-span" style=3D"white-space:pre">	</span>tmp =C2=A0=3D read32 (pcie=
 + PCI_BASE_ADDRESS_0);</div><div><span class=3D"gmail-Apple-tab-span" styl=
e=3D"white-space:pre">		</span></div><div><span class=3D"gmail-Apple-tab-sp=
an" style=3D"white-space:pre">	</span>if (tmp =3D=3D 0xFFFFFFFF) {</div><di=
v><span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">		</span>/=
* the device might be hidden */</div><div><span class=3D"gmail-Apple-tab-sp=
an" style=3D"white-space:pre">		</span>return LPSS_UART_BASE_ADDRESS;</div>=
<div><span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span=
>} else {</div><div><span class=3D"gmail-Apple-tab-span" style=3D"white-spa=
ce:pre">		</span>return (uintptr_t) (tmp &amp; 0xFFFFFFF0);</div><div><span=
 class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>}<span cl=
ass=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span></div><div>}=
<span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>=C2=
=A0</div></div><div>---------<br></div></div><div><br></div><div>=C2=A0I ap=
plied the patches and run make clean followed by make but build failed as f=
ollows<br></div><div>------------------------</div><div><div>cat syminfo.ls=
t | sort | gawk -f ./genmoddep.awk &gt; moddep.lst || (rm -f moddep.lst; ex=
it 1)</div><div>grub_ns8250_pci_mmio_init in serial is not defined</div><di=
v>make[3]: *** [moddep.lst] Error 1</div></div><div>-----------------------=
-</div><div><br></div></div><div class=3D"gmail_extra"><br><div class=3D"gm=
ail_quote">On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh <span dir=3D"ltr">&l=
t;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com<=
/a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr">So=
rry for typo. I meant 8250 instead of 8050 in last email</div><div class=3D=
"HOEnZb"><div class=3D"h5"><div class=3D"gmail_extra"><br><div class=3D"gma=
il_quote">On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <span dir=3D"ltr">&lt=
;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</=
a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr">My =
board is Intel Oxbohill CRB (Apollo lake). On my board UART are not connect=
ed to PCI.=C2=A0<div><br></div><div>I am using grub2 payload loaded by core=
boot. UART works fine in coreboot by using memory mapped 8050 driver (<a hr=
ef=3D"https://github.com/coreboot/coreboot/blob/master/src/drivers/uart/uar=
t8250mem.c" target=3D"_blank">https://github.com/coreboot/c<wbr>oreboot/blo=
b/master/src/driver<wbr>s/uart/uart8250mem.c</a>), however when grub2 is lo=
aded it refuses to recognize UART.</div><div><br></div><div><br></div></div=
><div class=3D"m_5901909148057133854HOEnZb"><div class=3D"m_590190914805713=
3854h5"><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, M=
ar 1, 2017 at 3:08 PM, Matthias Lange <span dir=3D"ltr">&lt;<a href=3D"mail=
to:matthias.lange@kernkonzept.com" target=3D"_blank">matthias.lange@kernkon=
zept.co<wbr>m</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<b=
r>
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
</div></div></blockquote></div><br></div>

--001a114e5abcf787190549a8d44a--

