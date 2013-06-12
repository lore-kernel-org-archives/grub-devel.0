Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Umegd-0008Kg-Rv
	for mharc-grub-devel@gnu.org; Wed, 12 Jun 2013 02:37:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41306)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UmegZ-0008Jr-79
	for Grub-devel@gnu.org; Wed, 12 Jun 2013 02:37:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UmegW-00009k-RK
	for Grub-devel@gnu.org; Wed, 12 Jun 2013 02:37:35 -0400
Received: from mail-qc0-x22b.google.com ([2607:f8b0:400d:c01::22b]:33714)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pskirann@gmail.com>) id 1UmegW-00009Y-NB
	for Grub-devel@gnu.org; Wed, 12 Jun 2013 02:37:32 -0400
Received: by mail-qc0-f171.google.com with SMTP id n1so1420357qcw.16
	for <Grub-devel@gnu.org>; Tue, 11 Jun 2013 23:37:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=Jy2qXR11/9FCbgf0MDjlmCKU+GnnOkep6SexQUIvcCo=;
	b=Hi5fHy5lDLCwpngScrAHLSX8zJ9stwv5BICBBHEAws3T+D/rh2NI6VJeKj9x6zKMlU
	n/cSyoQ7jg24BaVpZbo+y4e3khLx2+u7UnJSCKU3LRn99AVAT5hRVAfzizgPE+YZpfks
	GlarSd87Eh5udLQZ2srv5UJCmbXfxcQBr+NaWWNTzNs9zu3ioINXe8zMi3aRflbdqX+w
	jKSRvaAnhzkyx+jPJ6xt4Iv6rUth/jehV/cxjz+D9Pf6t580W4Pg623HyNBG7FuC5oo+
	yq3xLU/zaDWmygYglH82RmPuVWG7nB+B/JRN0XPID8ifAU/8nbeDzrAyUNPA2oit1KyV
	RdRA==
MIME-Version: 1.0
X-Received: by 10.229.179.2 with SMTP id bo2mr894759qcb.18.1371019051829; Tue,
	11 Jun 2013 23:37:31 -0700 (PDT)
Received: by 10.49.0.66 with HTTP; Tue, 11 Jun 2013 23:37:31 -0700 (PDT)
Date: Wed, 12 Jun 2013 12:07:31 +0530
Message-ID: <CADqfLFpE95hivG9wT88cxhCrrAkSeDyQGFNnSTg0n7iAS2mojA@mail.gmail.com>
Subject: boot menu selected items frame overlaps adjacent items
From: kiran ps <pskirann@gmail.com>
To: The development of GNU GRUB <Grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2be6a9091a504deef3f0b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22b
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
X-List-Received-Date: Wed, 12 Jun 2013 06:37:37 -0000

--001a11c2be6a9091a504deef3f0b
Content-Type: text/plain; charset=ISO-8859-1

in my  boot menu selected items frame overlaps adjacent items
if the dimension of selected items frame is that of item height
as mentioned in the grub theme guide
sizes of selected item's frame is full item's height
full item's height =item_height + pad_top + pad_bottom - 1.
i think overlap is caused due to pad_top and pad_bottom
is there way set the value of pad_top and pad_bottom
i want it to set to zero

--001a11c2be6a9091a504deef3f0b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><font color=3D"#000000" face=3D"sans-serif" style=3D"=
font-family:arial,sans-serif;font-size:13px"><span style=3D"line-height:19.=
1875px">in my=A0</span></font><font color=3D"#000000" face=3D"sans-serif"><=
span style=3D"line-height:19.1875px">=A0boot menu selected items frame over=
laps adjacent items</span></font></div>
<div style=3D"font-family:arial,sans-serif;font-size:13px"><span style=3D"l=
ine-height:19.1875px;font-family:sans-serif">if the dimension of=A0</span><=
span style=3D"line-height:19.1875px;font-family:sans-serif">selected items =
frame is that of item height</span></div>
<div style=3D"font-family:arial,sans-serif;font-size:13px"><span style=3D"l=
ine-height:19.1875px;font-family:sans-serif">as mentioned in the grub theme=
 guide</span></div><div style=3D"font-family:arial,sans-serif;font-size:13p=
x">
<span style=3D"line-height:19.1875px;font-family:sans-serif">sizes of selec=
ted item&#39;s frame is full item&#39;s height</span></div><div style=3D"fo=
nt-family:arial,sans-serif;font-size:13px"><span style=3D"line-height:19.18=
75px;font-family:sans-serif">full item&#39;s height =3D</span><tt style=3D"=
line-height:19.1875px;font-family:monospace,&#39;Courier New&#39;">item_hei=
ght + pad_top + pad_bottom - 1</tt><span style=3D"line-height:19.1875px;fon=
t-family:sans-serif">.</span></div>
<div style=3D"font-family:arial,sans-serif;font-size:13px"><span style=3D"l=
ine-height:19.1875px;font-family:sans-serif">i think overlap is caused due =
to pad_top and pad_bottom</span></div><div style=3D"font-family:arial,sans-=
serif;font-size:13px">
<span style=3D"line-height:19.1875px;font-family:sans-serif">is there way s=
et the value of pad_top and pad_bottom=A0</span></div><div style=3D"font-fa=
mily:arial,sans-serif;font-size:13px"><span style=3D"line-height:19.1875px;=
font-family:sans-serif">i want it to set to zero</span></div>
</div>

--001a11c2be6a9091a504deef3f0b--

