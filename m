Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgIbg-0005jx-Dm
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 09:32:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgIbd-0005jg-Um
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:32:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgIbZ-0005io-9a
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:32:05 -0400
Received: from [199.232.76.173] (port=60659 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgIbY-0005iV-MK
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:32:00 -0400
Received: from mx20.gnu.org ([199.232.41.8]:25771)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <ksenks@gmail.com>) id 1MgIbW-00075I-Kl
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:32:00 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ksenks@gmail.com>) id 1MgIbI-0000NV-Ag
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:31:44 -0400
Received: by ewy7 with SMTP id 7so153605ewy.31
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 06:31:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=z7viJdMiUNfp5HsiheFaiHXwmm9qjG8AeP1+gtOyJ5M=;
	b=hJBeCpN+sCah+ZSjX9/39fkWRHpib5GFTspu0yXZnNCNKatUlN77htVL/UdYvm3ONB
	woJh6e4kE23TpB1eWq4aAUHctWuIhQEC3l6Z5FjhnkeYHR+p8OspzpRmeX1nWWOG71IL
	raLG/R1XzWufBnU/avh4givtISu7NRpCxic4g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=lFE7nfpJefOgE6mPSvBkYCARErilMzYn5cZ3L4s7prCRyUKlWbCbiyL8N1SDEfEbfU
	6zCcNCigy5ouBpHKYBqGh3yOocW9J1ZaAjEjKrbik666qomHCvIXs5I/UOLVnG3B7amY
	bQ26zNdBFYJs4TxCGdXDzrbLgsWjvLTd65XOI=
MIME-Version: 1.0
Received: by 10.216.19.130 with SMTP id n2mr1632274wen.151.1251293501210; Wed, 
	26 Aug 2009 06:31:41 -0700 (PDT)
Date: Wed, 26 Aug 2009 17:31:41 +0400
Message-ID: <1188e7ea0908260631w44913d9fid0253a5132940b25@mail.gmail.com>
From: Shkarupa Xeniya <ksenks@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e6dee75aa641e504720b789f
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Boot XServe 2.1 from Grub2 on bootable CD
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
X-List-Received-Date: Wed, 26 Aug 2009 13:32:06 -0000

--0016e6dee75aa641e504720b789f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I want to install linux on XServe 2.1 using grub2 as bootloader.

I created bootable CD and blessed directory with grub64.efi in it on CD.

XServe can boot from grub64.efi and show grub prompt. Problem is grub can
not detect data on CD.

Grub output:

**

*grub> ls*

*(hd0) (hd1) (hd1,5) (hd1,4) (hd1,3) (hd1,2) (hd1,1)*

*grub> ls -l*

*Device hd0: Partition table*

*Device hd1: Partition table*

*               Partition hd1,5: Unknown filesystem*

*               Partition hd1,4: Filesystem type ext2, Label /, Last
modification...*

*               Partition hd1,3: Filesystem type ext2, Label /boot1, Last
modification...*

*               Partition hd1,2: Filesystem type hfsplus, Last
modification...*

*               Partition hd1,1: Filesystem type fat, UUID ...*

*grub> ls (hd0)/*

*error: unknown filesystem*

**

Question: Does grub work with Apple Partition Map? Or in other words: what
modules need to include to grub detect data from bootable Mac OS CD?


PS: I try to use hybrid CD, grub2 detects them as ISO9660 can see data on
them. But XServe doesn't detect hybrid CD as bootable. Any help will be
appreciated.

--0016e6dee75aa641e504720b789f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman">=
I want to install linux on XServe 2.1 using grub2 as bootloader.</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman">=
I created bootable CD and blessed directory with grub64.efi in it on CD.</p=
>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman">=
XServe can boot from grub64.efi and show grub prompt. Problem is grub can n=
ot detect data on CD.</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman">=
Grub output:</p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier; min-heig=
ht: 14.0px"><i></i><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>grub&=
gt; ls</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>(hd0)=
 (hd1) (hd1,5) (hd1,4) (hd1,3) (hd1,2) (hd1,1)</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>grub&=
gt; ls -l</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>Devic=
e hd0: Partition table</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>Devic=
e hd1: Partition table</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>=A0=
=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,5: Unknown filesystem</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>=A0=
=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,4: Filesystem type ext2, Label /,=
 Last modification...</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>=A0=
=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,3: Filesystem type ext2, Label /b=
oot1, Last modification...</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>=A0=
=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,2: Filesystem type hfsplus, Last =
modification...</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>=A0=
=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,1: Filesystem type fat, UUID ...<=
/i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>grub&=
gt; ls (hd0)/</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier"><i>error=
: unknown filesystem</i></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 12.0px Courier; min-heig=
ht: 14.0px"><i></i><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman">=
Question: Does grub work with Apple Partition Map? Or in other words: what =
modules need to include to grub detect data from bootable Mac OS CD?</p>

<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman; =
min-height: 16.0px"><br></p>
<p style=3D"margin: 0.0px 0.0px 0.0px 0.0px; font: 14.0px Times New Roman">=
PS: I try to use hybrid CD, grub2 detects them as ISO9660 can see data on t=
hem. But XServe doesn&#39;t detect hybrid CD as bootable. Any help will be =
appreciated.=A0 <span style=3D"font: 12.0px Courier">=A0</span></p>

--0016e6dee75aa641e504720b789f--


