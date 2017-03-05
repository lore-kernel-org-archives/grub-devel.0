Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ckZrc-0000xt-G1
	for mharc-grub-devel@gnu.org; Sun, 05 Mar 2017 12:22:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39226)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1ckZra-0000wI-7w
	for grub-devel@gnu.org; Sun, 05 Mar 2017 12:22:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1ckZrZ-0001YU-3I
	for grub-devel@gnu.org; Sun, 05 Mar 2017 12:22:30 -0500
Received: from mail-ua0-x231.google.com ([2607:f8b0:400c:c08::231]:35324)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1ckZrY-0001YQ-VO
	for grub-devel@gnu.org; Sun, 05 Mar 2017 12:22:29 -0500
Received: by mail-ua0-x231.google.com with SMTP id q7so111445755uaf.2
	for <grub-devel@gnu.org>; Sun, 05 Mar 2017 09:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=GKP3aCXOLqvlhl07PjrBrWqNYse1XXJNsUGrQSR/4js=;
	b=De70utAbPdXBwgr81dx/doiCIVVvcxw07Ln2GzAffcwlgvf5K1a9apihHtn99hB0Tv
	Kgj+tv/76qNg8ZTIh8BALMUgHf90txBRYS6vbU5UAI56q2QqWFtYK8QHnFnUMtmMggxY
	ezES4Y3QvYxVMKeeXR3yAiIlmhXvi3Iz4HijQNXXbCxpEiIF7btMZWWCpjjy972479tS
	KqmHgP3ZLuSrHktOv9+6ZoUPx0IOKAvoTWsRjPh/ZyFGmwsjWf/0FMm2ADohLrVCDEi8
	p9BH6ttOXlhwIHOfdclW1zL6IAsityMCpGZVYg1b04VwTteB0isRESw/Yt9fZza068Nl
	CiNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=GKP3aCXOLqvlhl07PjrBrWqNYse1XXJNsUGrQSR/4js=;
	b=B2gqYCP21MmA9qOAJvfvhD1cURD5oOlDZXLqTd6xwteH0sl9FczP/13iDBa2U49EOn
	OJaJ33QmAXpeaYBaIn2pHv2e0A3gndcWUfHvvmXDUKQZ0WYVi+2PuLdSTFdbRymXB2Uy
	FshPVU1L0/fJZQZg/STIMrZKE8yuoFluo2D+OKE6XkDBtfNjip/UXQo7/FOMRJVODtXP
	8gF/WIqjZ8NjaZxYKxRNwAM+y82i0fOPteGixhe/P5OGWnYivsQeG0CkMCA2e/+L84WN
	s4ALxxrwgH5lhcpLD1xopc7o8pFFnHHpHO1BNHp3t0l0i1FqaRMs7LBAnLqR9cAF/rov
	z3qA==
X-Gm-Message-State: AMke39nzo5ELkDVhMh849nGBuh5fI2WK8ub8m7TJq6O7rzufj96sBD1yYmvatRaCHGrJD8b003VS47g11WaxuQ==
X-Received: by 10.176.71.2 with SMTP id h2mr5820260uac.23.1488734548388; Sun,
	05 Mar 2017 09:22:28 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Sun, 5 Mar 2017 09:22:28 -0800 (PST)
In-Reply-To: <CAEYzJUFhKtPqVUL=CYf=zxro-YKgWPgULoaTDHqg2siq+YBNGA@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
	<CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
	<CAEYzJUH6UMEUv-_BzeBih+fs32qeX2qT4ktZ074uEHBXz87+YQ@mail.gmail.com>
	<CAOifn+0M519+xF-pcM_dBtEWydHTwdQNgkz2u1O3AvaoG2O+CA@mail.gmail.com>
	<fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
	<CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
	<CAOifn+2tYtaX4ZE2xDagSOPHXsd+J5miGAPC1SB6bn5SDtGTaQ@mail.gmail.com>
	<CAEYzJUFhKtPqVUL=CYf=zxro-YKgWPgULoaTDHqg2siq+YBNGA@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Sun, 5 Mar 2017 22:52:28 +0530
Message-ID: <CAOifn+3=-xcd1wDPoxkEPfHOTHne=_a7UA8R1qjvJRpgNGZgLg@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045e896aebf0de0549ff05db
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::231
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
X-List-Received-Date: Sun, 05 Mar 2017 17:22:31 -0000

--f403045e896aebf0de0549ff05db
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

git clone https://github.com/bjornfor/grub/
git checkout add-coreboot-xhci-driver-2nd-attempt-v2
./autogen.sh
./configure --with-platform=3Dcoreboot
make
------------------

BTW I changed the include directive in C files just to compile it and would
like to update that I included xhci module in grub.elf but there is no sign
of life on USB keyboard that is connected to USB3.0 on Intel Oxbohill CRB
(Apollolake SOC).

Thanks.

On Sun, Mar 5, 2017 at 8:55 PM, Bj=C3=B8rn Forsman <bjorn.forsman@gmail.com=
>
wrote:

> On 5 March 2017 at 16:11, Gailu Singh <gailu96@gmail.com> wrote:
> > Getting Build error related to include path. Looks like some Makefile
> > problem
> >
> > bus/usb/xhci/usb/xhci.c:36:26: fatal error: arch/virtual.h: No such fil=
e
> or
> > directory
> >  #include <arch/virtual.h>
>
> What are your build commands?
>
> This worked for me in a Ubuntu 16.04 machine (64-bit):
>
> git clone https://github.com/bjornfor/grub/
> git checkout add-coreboot-xhci-driver-2nd-attempt-v2
> ./autogen.sh
> ./configure --prefix=3D$PWD/_install
> make
> make install
>
> Best regards,
> Bj=C3=B8rn Forsman
>

--f403045e896aebf0de0549ff05db
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><span style=3D"font-size:12.8px">git clone=C2=A0</spa=
n><a href=3D"https://github.com/bjornfor/grub/" rel=3D"noreferrer" target=
=3D"_blank" style=3D"font-size:12.8px">https://github.com/bjornfor/<wbr>gru=
b/</a><br></div><span style=3D"font-size:12.8px">git checkout add-coreboot-=
xhci-driver-2nd-</span><wbr style=3D"font-size:12.8px"><span style=3D"font-=
size:12.8px">attempt-v2</span><br style=3D"font-size:12.8px"><span style=3D=
"font-size:12.8px">./autogen.sh</span><br><div><span style=3D"font-size:12.=
8px">./configure --with-platform=3Dcoreboot</span><span style=3D"font-size:=
12.8px"><br></span></div><div><span style=3D"font-size:12.8px">make</span><=
/div><div>------------------</div><div><br></div><div>BTW I changed the inc=
lude directive in C files just to compile it and would like to update that =
I included xhci module in grub.elf but there is no sign of life on USB keyb=
oard that is connected to USB3.0 on Intel Oxbohill CRB (Apollolake SOC).</d=
iv><div><br></div><div>Thanks.</div></div><div class=3D"gmail_extra"><br><d=
iv class=3D"gmail_quote">On Sun, Mar 5, 2017 at 8:55 PM, Bj=C3=B8rn Forsman=
 <span dir=3D"ltr">&lt;<a href=3D"mailto:bjorn.forsman@gmail.com" target=3D=
"_blank">bjorn.forsman@gmail.com</a>&gt;</span> wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><span class=3D"">On 5 March 2017 at 16:11, Gailu Singh &lt;<a=
 href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com</a>&gt; wrote:<br>
&gt; Getting Build error related to include path. Looks like some Makefile<=
br>
&gt; problem<br>
&gt;<br>
&gt; bus/usb/xhci/usb/xhci.c:36:26: fatal error: arch/virtual.h: No such fi=
le or<br>
&gt; directory<br>
&gt;=C2=A0 #include &lt;arch/virtual.h&gt;<br>
<br>
</span>What are your build commands?<br>
<br>
This worked for me in a Ubuntu 16.04 machine (64-bit):<br>
<br>
git clone <a href=3D"https://github.com/bjornfor/grub/" rel=3D"noreferrer" =
target=3D"_blank">https://github.com/bjornfor/<wbr>grub/</a><br>
git checkout add-coreboot-xhci-driver-2nd-<wbr>attempt-v2<br>
./autogen.sh<br>
./configure --prefix=3D$PWD/_install<br>
make<br>
make install<br>
<br>
Best regards,<br>
Bj=C3=B8rn Forsman<br>
</blockquote></div><br></div>

--f403045e896aebf0de0549ff05db--

