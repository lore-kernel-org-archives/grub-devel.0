Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WtL5O-0005dA-1x
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2014 14:11:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44360)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtL5F-0005cv-6y
	for grub-devel@gnu.org; Sat, 07 Jun 2014 14:11:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtL57-0002MZ-UA
	for grub-devel@gnu.org; Sat, 07 Jun 2014 14:11:13 -0400
Received: from mail-vc0-x22a.google.com ([2607:f8b0:400c:c03::22a]:53054)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1WtL57-0002MV-PA
	for grub-devel@gnu.org; Sat, 07 Jun 2014 14:11:05 -0400
Received: by mail-vc0-f170.google.com with SMTP id hy10so399908vcb.1
	for <grub-devel@gnu.org>; Sat, 07 Jun 2014 11:11:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:date:message-id:subject:from:to:content-type;
	bh=7LlDvSu4SKpKxdxpdiDDzdvQXLI/HKKayaw713INYTo=;
	b=Nw2R1+kxdKhw1TcPEukH3FtZtChIxZ7w3QdA8a903uIWOsxWdfEz2nl0yLFo2s9z+l
	/cSWS+Z1BZhXF0UMo/WB3mhA4uGB+TMRMG17so9xeyyYdeesqIZGFIoqQMtbp5oSJlpL
	DC/wl5po+ijxpGHNHo45qs/ZuCR2M5CBEIAYI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:date:message-id:subject
	:from:to:content-type;
	bh=7LlDvSu4SKpKxdxpdiDDzdvQXLI/HKKayaw713INYTo=;
	b=DhVTnerXw/kYALHlmiejsYVXANwItGTjRXniWtxDNFJ4ew4eClv+DS2gciEGcyI0xJ
	ZSFPHtijnbgZJGXxaraIt8z1Ie/xb/emEFeL/dM2AfpTe9LFim7pH6MYDA2GNlIWHJDk
	0N3RY/2GRjM37nyPHNuWhW7uxasTYmWi3W7L2oajgeuJrcGZN6U/SMMuS5Ny8ek3oXJW
	OWDn5HE4JgIyWffLdjG2t0zjk48V1CYVwu65FiFJSTPmEntTtMfCgHpRkCPR2/ezOy4g
	eOBzfKTMHZXRVOraYXsO51j/0dA3PNULKQgvkwbGDn+0a0aYgpRoiqgD50gfrNQ0NolL
	7JCQ==
X-Gm-Message-State: ALoCoQlG0nVK4MYTa2BDsJE4mSKkg9XtAN5IMQ+wb6DH5xCUYdBL8DT7WCXz8EkfDR5vZEhp7xKA
X-Received: by 10.58.109.71 with SMTP id hq7mr15021413veb.26.1402164665052;
	Sat, 07 Jun 2014 11:11:05 -0700 (PDT)
Received: from mail-ve0-f171.google.com (mail-ve0-f171.google.com
	[209.85.128.171]) by mx.google.com with ESMTPSA id
	fp20sm17110059vec.10.2014.06.07.11.11.04 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 07 Jun 2014 11:11:04 -0700 (PDT)
Received: by mail-ve0-f171.google.com with SMTP id jz11so733442veb.30
	for <grub-devel@gnu.org>; Sat, 07 Jun 2014 11:11:04 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.221.27.8 with SMTP id ro8mr14598405vcb.30.1402164664169;
	Sat, 07 Jun 2014 11:11:04 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Sat, 7 Jun 2014 11:11:04 -0700 (PDT)
X-Originating-IP: [83.66.218.11]
Date: Sat, 7 Jun 2014 21:11:04 +0300
Message-ID: <CAPSTsksdDeQd9MCvZkorguiZifdy0CL3Bnisp=rxN87uO=Fp8g@mail.gmail.com>
Subject: PXE-Grub has no menu - File not found
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11336baab98ca904fb42e6f5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22a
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
X-List-Received-Date: Sat, 07 Jun 2014 18:11:20 -0000

--001a11336baab98ca904fb42e6f5
Content-Type: text/plain; charset=UTF-8

I just updated my git repo (git log shows Apr 20 16:12:41), then
re-compiled and reinstalled Grub. I then cd'ed to my TFTP root and ran
"grub-mknetdir --net-directory=./" This completed without problem and
displayed message to "direct TFTP to core.0" with correct path.

PXE Booting process now fails as:
Client gets IP address,
"Welcome to GRUB" message displayed, then

"error: file not found.
Entering rescue mode...
grub rescue> "

TFTP log shows:
 tftp: client does not accept options
RRQ from 192.168.2.34 filename grub/i386-pc/core.0
RRQ from 192.168.2.34 filename /boot/grub/i386-pc/normal.mod

$tftproot/boot/grub/i386-pc/grub.cfg has
source boot/grub/grub.cfg

What did this break?

--001a11336baab98ca904fb42e6f5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>I just updated my git repo (git log shows Apr 20 16:1=
2:41), then re-compiled and reinstalled Grub. I then cd&#39;ed to my TFTP r=
oot and ran &quot;grub-mknetdir --net-directory=3D./&quot; This completed w=
ithout problem and displayed message to &quot;direct TFTP to core.0&quot; w=
ith correct path.</div>
<div><br></div><div>PXE Booting process now fails as:</div><div>Client gets=
 IP address,</div><div>&quot;Welcome to GRUB&quot; message displayed, then<=
/div><div><br></div><div>&quot;error: file not found.</div><div>Entering re=
scue mode...</div>
<div>grub rescue&gt; &quot;</div><div><br></div><div>TFTP log shows:</div><=
div>=C2=A0tftp: client does not accept options<br></div><div>RRQ from 192.1=
68.2.34 filename grub/i386-pc/core.0<br></div><div dir=3D"ltr"><div dir=3D"=
ltr">
RRQ from 192.168.2.34 filename /boot/grub/i386-pc/normal.mod</div><div><br>=
</div><div>$tftproot/boot/grub/i386-pc/grub.cfg has</div><div><div>source b=
oot/grub/grub.cfg</div></div><div><br></div><div>What did this break?</div>
</div></div>

--001a11336baab98ca904fb42e6f5--

