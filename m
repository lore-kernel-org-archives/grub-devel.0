Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj23d-0008BZ-Mt
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 06:04:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj23a-0008BQ-Ip
	for grub-devel@gnu.org; Wed, 01 Mar 2017 06:04:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cj23Y-0007V9-JS
	for grub-devel@gnu.org; Wed, 01 Mar 2017 06:04:30 -0500
Received: from mail-ua0-x241.google.com ([2607:f8b0:400c:c08::241]:34147)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cj23Y-0007Uz-DX
	for grub-devel@gnu.org; Wed, 01 Mar 2017 06:04:28 -0500
Received: by mail-ua0-x241.google.com with SMTP id 72so4702499uaf.1
	for <grub-devel@gnu.org>; Wed, 01 Mar 2017 03:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=fZCrl9vCGijwqqynp1W8UxaXIBmzPwn017mUen0ObcU=;
	b=EFzBnXkAto48iYn7W77d28fjZ60djjZm3VggvCxI5FVKPvmL3JL8mosjrNQcnTDkTT
	q8EwbYFmWZIveVWqU97UiH0kerU+Mx9ts8bE/N/JAc10NcL04MFKb22rGquYkXAoixsE
	vf78t7Pdxhc/59D10AwG7z7j8F9p/9KWZxL77mAKe16MBE3OmEuLu+yLNOzovw3MZOhZ
	aJ06EnSvdi9rL2j24BBW6UyIWDO5nyNTRzs3Wdv4rWaZ9URD2jLhqwN0xhqLOp79bF+i
	+mgH4vwNeJNu+4XToAJ7X+ARcWosSDjbrQXptoR20E4Kfs6OkarRsU7+AEYBldCq0BxW
	kZdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=fZCrl9vCGijwqqynp1W8UxaXIBmzPwn017mUen0ObcU=;
	b=sfOP2mthv5YQXizX0f9yOlNYDAJtUrxNYyzNaX3V1Zp/l2lpSjnPyAkWr/1l+1RCYq
	iz+P0piONv9e7DcGi1+h0OA7E830wdNul/GR4tgLv90tjlY3ADfW1qFCi69oXD6oK4CJ
	vmfsvKR3vJVYLoDOjWfBZ+AqaBlhXCDRLMCYbcIoASIC85ueaElUCk6opeYLTHo6S1UL
	fymIYpPtseVoRHUtRihUkXxERfadTvkriiZT+Hl+FiSFwqBC/h5ZJ9pZiZmt4fqEn80U
	jx7JTjAv+0VPVqsitIYnUyZ0hOtDpTm75teCXzXyHLIaspuniAJPYB0NxJxSZyKihTA5
	BaWA==
X-Gm-Message-State: AMke39kBmUV+DQDCpvfGe3ivuNeRXYdj0PIAeKX7MQptKp7jeTXPBtPcZp/O/0QXf3GO/jC2RRrfSRvbyGwLMw==
X-Received: by 10.176.74.209 with SMTP id t17mr3413279uae.176.1488366267733;
	Wed, 01 Mar 2017 03:04:27 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Wed, 1 Mar 2017 03:04:27 -0800 (PST)
In-Reply-To: <666bf4a9-4f91-985e-d526-3df19cba3697@kernkonzept.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
	<947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
	<CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
	<CAOifn+3x-pSgR0Li+FpbNg0w9pNE69q=9SAmK4eDY4RSu10=bw@mail.gmail.com>
	<CAOifn+0tYkNd13oeDdJQye0d1chSd3p2mCprCQ8PXEmd6AQoZQ@mail.gmail.com>
	<666bf4a9-4f91-985e-d526-3df19cba3697@kernkonzept.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 16:34:27 +0530
Message-ID: <CAOifn+0vhXeFDzyp5N8QDsBwMv8j_v++ZP+REhOspOsBKipipg@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: Matthias Lange <matthias.lange@kernkonzept.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045f83f6af1e600549a946f7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::241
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
X-List-Received-Date: Wed, 01 Mar 2017 11:04:32 -0000

--f403045f83f6af1e600549a946f7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Build problem was due to not running ./configure. I only did make clean and
make. Build issue  is now resolved after running configure. Only cosmetic
change in your patch.

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
static void
read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
{
  for (unsigned bar =3D 0; bar < NUM_BARS; ++bar)

changed to
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
static void
read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
{
  unsigned bar;

  for (bar =3D 0; bar < NUM_BARS; ++bar)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

I was getting error for C99 enforcement error during build(=E2=80=98for=E2=
=80=99 loop
initial declarations are only allowed in C99 mode)


I will check PCI vendor ID and Device ID and get back to you.



On Wed, Mar 1, 2017 at 4:27 PM, Matthias Lange <
matthias.lange@kernkonzept.com> wrote:

> On 03/01/2017 11:32 AM, Gailu Singh wrote:
> > I checked coreboot where in the memory it is mapped and it seems to be
> > on PCIE. Relevant code from coreboot. So I am hopeful that patch will
> work.
> > ---------
> > uintptr_t uart_platform_base(int idx)
> > {
> > u8      *pcie;
> > u32      tmp;
> > idx  =3D idx & 3;
> > pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
> > tmp  =3D read32 (pcie + PCI_BASE_ADDRESS_0);
> > if (tmp =3D=3D 0xFFFFFFFF) {
> > /* the device might be hidden */
> > return LPSS_UART_BASE_ADDRESS;
> > } else {
> > return (uintptr_t) (tmp & 0xFFFFFFF0);
> > }
> > }
> > ---------
>
> This looks promising. Could you extract the PCI vendor and device ID
> please? My current implementation currently only supports OXSemi chips.
>
> >  I applied the patches and run make clean followed by make but build
> > failed as follows
> > ------------------------
> > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm -f
> > moddep.lst; exit 1)
> > grub_ns8250_pci_mmio_init in serial is not defined
> > make[3]: *** [moddep.lst] Error 1
> > ------------------------
>
> Hmmm, grub_ns8250_pci_mmio_init is defined in include/grub/serial.h.
> Could you check that please? I failed to reproduce your problem, maybe I
> did something different?
>
> (master checked out)
> /tmp/grub $ /path/to/grub-src/configure --with-platform=3Defi
> /tmp/grub $ make -j12 # success
> (applied my three patches)
> /tmp/grub $ make clean
> /tmp/grub $ make -j12 # success
>
> Matthias.
>
> > On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh <gailu96@gmail.com
> > <mailto:gailu96@gmail.com>> wrote:
> >
> >     Sorry for typo. I meant 8250 instead of 8050 in last email
> >
> >     On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <gailu96@gmail.com
> >     <mailto:gailu96@gmail.com>> wrote:
> >
> >         My board is Intel Oxbohill CRB (Apollo lake). On my board UART
> >         are not connected to PCI.
> >
> >         I am using grub2 payload loaded by coreboot. UART works fine in
> >         coreboot by using memory mapped 8050 driver
> >         (https://github.com/coreboot/coreboot/blob/master/src/
> drivers/uart/uart8250mem.c
> >         <https://github.com/coreboot/coreboot/blob/master/src/
> drivers/uart/uart8250mem.c>),
> >         however when grub2 is loaded it refuses to recognize UART.
> >
> >
> >
> >         On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange
> >         <matthias.lange@kernkonzept.com
> >         <mailto:matthias.lange@kernkonzept.com>> wrote:
> >
> >             Hi,
> >
> >             On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
> >             > please test patches from Matthias Lange
> >             >
> >             > https://lists.gnu.org/archive/html/grub-devel/2017-02/
> msg00104.html
> >             <https://lists.gnu.org/archive/html/grub-devel/2017-
> 02/msg00104.html>
> >             >
> >             >
> >             > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <
> gailu96@gmail.com <mailto:gailu96@gmail.com>> wrote:
> >             >> Hi Experts,
> >             >>
> >             >> I am using GRUB2 on intel apollo lake board. This board
> does not have IO
> >             >> mapped uart instead it has 8250 memory mapped UART.
> >
> >             Could you share some details about the board?
> >
> >             >> GRUB2 does not recognize memory mapped uart and gives
> error ("serial port
> >             >> COM0 not found). There is a 8250 memory mapped driver
> available in coreboot.
> >             >> Is it possible to port that driver to Grub2?
> >
> >             My patch set adds support for 8250 MMIO PCI cards. Is the
> >             UART on your
> >             board connected via PCI?
> >
> >             Best,
> >             Matthias.
>

--f403045f83f6af1e600549a946f7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Build problem was due to not running ./configure. I only d=
id make clean and make. Build issue =C2=A0is now resolved after running con=
figure. Only cosmetic change in your patch.<div><br></div><div>=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div><div>static void</div><div>read_bars(=
grub_pci_device_t dev, struct grub_serial_board *board)</div><div>{</div><d=
iv>=C2=A0 for (unsigned=C2=A0bar =3D 0; bar &lt; NUM_BARS; ++bar)<br></div>=
<div></div></div><div><br></div><div>changed to=C2=A0</div><div>=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div><div>static void</div><div>read_ba=
rs(grub_pci_device_t dev, struct grub_serial_board *board)</div><div>{</div=
><div>=C2=A0 unsigned bar;</div><div><br></div><div>=C2=A0 for (bar =3D 0; =
bar &lt; NUM_BARS; ++bar)</div><div>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</d=
iv><div><br></div><div>I was getting error for C99 enforcement error during=
 build(=E2=80=98for=E2=80=99 loop initial declarations are only allowed in =
C99 mode)</div><div><br></div><div><br></div><div>I will check PCI vendor I=
D and Device ID and get back to you.</div><div><br></div><div><br></div></d=
iv></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, =
Mar 1, 2017 at 4:27 PM, Matthias Lange <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:matthias.lange@kernkonzept.com" target=3D"_blank">matthias.lange@kernko=
nzept.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span cl=
ass=3D"">On 03/01/2017 11:32 AM, Gailu Singh wrote:<br>
&gt; I checked coreboot where in the memory it is mapped and it seems to be=
<br>
&gt; on PCIE. Relevant code from coreboot. So I am hopeful that patch will =
work.<br>
&gt; ---------<br>
&gt; uintptr_t uart_platform_base(int idx)<br>
&gt; {<br>
&gt; u8=C2=A0 =C2=A0 =C2=A0 *pcie;<br>
&gt; u32=C2=A0 =C2=A0 =C2=A0 tmp;<br>
&gt; idx=C2=A0 =3D idx &amp; 3;<br>
&gt; pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);<br>
&gt; tmp=C2=A0 =3D read32 (pcie + PCI_BASE_ADDRESS_0);<br>
&gt; if (tmp =3D=3D 0xFFFFFFFF) {<br>
&gt; /* the device might be hidden */<br>
&gt; return LPSS_UART_BASE_ADDRESS;<br>
&gt; } else {<br>
&gt; return (uintptr_t) (tmp &amp; 0xFFFFFFF0);<br>
&gt; }<br>
&gt; }<br>
&gt; ---------<br>
<br>
</span>This looks promising. Could you extract the PCI vendor and device ID=
<br>
please? My current implementation currently only supports OXSemi chips.<br>
<span class=3D""><br>
&gt;=C2=A0 I applied the patches and run make clean followed by make but bu=
ild<br>
&gt; failed as follows<br>
&gt; ------------------------<br>
&gt; cat syminfo.lst | sort | gawk -f ./genmoddep.awk &gt; moddep.lst || (r=
m -f<br>
&gt; moddep.lst; exit 1)<br>
&gt; grub_ns8250_pci_mmio_init in serial is not defined<br>
&gt; make[3]: *** [moddep.lst] Error 1<br>
&gt; ------------------------<br>
<br>
</span>Hmmm, grub_ns8250_pci_mmio_init is defined in include/grub/serial.h.=
<br>
Could you check that please? I failed to reproduce your problem, maybe I<br=
>
did something different?<br>
<br>
(master checked out)<br>
/tmp/grub $ /path/to/grub-src/configure --with-platform=3Defi<br>
/tmp/grub $ make -j12 # success<br>
(applied my three patches)<br>
/tmp/grub $ make clean<br>
/tmp/grub $ make -j12 # success<br>
<br>
Matthias.<br>
<span class=3D""><br>
&gt; On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com">gailu96@gmail.com</a><br>
</span><span class=3D"">&gt; &lt;mailto:<a href=3D"mailto:gailu96@gmail.com=
">gailu96@gmail.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Sorry for typo. I meant 8250 instead of 8050 in las=
t email<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh &lt;<a =
href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com</a><br>
</span><span class=3D"">&gt;=C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailt=
o:gailu96@gmail.com">gailu96@gmail.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0My board is Intel Oxbohill CRB (Apoll=
o lake). On my board UART<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0are not connected to PCI.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0I am using grub2 payload loaded by co=
reboot. UART works fine in<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0coreboot by using memory mapped 8050 =
driver<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(<a href=3D"https://github.com/corebo=
ot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"noreferrer" =
target=3D"_blank">https://github.com/coreboot/<wbr>coreboot/blob/master/src=
/<wbr>drivers/uart/uart8250mem.c</a><br>
</span>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://github.=
com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"no=
referrer" target=3D"_blank">https://github.com/coreboot/<wbr>coreboot/blob/=
master/src/<wbr>drivers/uart/uart8250mem.c</a>&gt;),<br>
<span class=3D"im HOEnZb">&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0however whe=
n grub2 is loaded it refuses to recognize UART.<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0On Wed, Mar 1, 2017 at 3:08 PM, Matth=
ias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"mailto:matthias.lange@=
kernkonzept.com">matthias.lange@kernkonzept.<wbr>com</a><br>
</span><span class=3D"im HOEnZb">&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;=
mailto:<a href=3D"mailto:matthias.lange@kernkonzept.com">matthias.lange@<wb=
r>kernkonzept.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Hi,<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0On 03/01/2017 08:00 AM,=
 Andrei Borzenkov wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; please test patche=
s from Matthias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; <a href=3D"https:/=
/lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/archive/<wbr>html/grub-devel/=
2017-02/<wbr>msg00104.html</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://=
lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html" rel=3D"norefer=
rer" target=3D"_blank">https://lists.gnu.org/<wbr>archive/html/grub-devel/2=
017-<wbr>02/msg00104.html</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
</span><div class=3D"HOEnZb"><div class=3D"h5">&gt;=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0&gt; On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh &l=
t;<a href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com</a> &lt;mailto:<a =
href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com</a>&gt;&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; Hi Experts,<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; I am using GRU=
B2 on intel apollo lake board. This board does not have IO<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; mapped uart in=
stead it has 8250 memory mapped UART.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Could you share some de=
tails about the board?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; GRUB2 does not=
 recognize memory mapped uart and gives error (&quot;serial port<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; COM0 not found=
). There is a 8250 memory mapped driver available in coreboot.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; Is it possible=
 to port that driver to Grub2?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0My patch set adds suppo=
rt for 8250 MMIO PCI cards. Is the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0UART on your<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0board connected via PCI=
?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Best,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Matthias.<br>
</div></div></blockquote></div><br></div>

--f403045f83f6af1e600549a946f7--

