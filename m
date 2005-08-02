Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E05h3-0003S9-SZ
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2005 18:57:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E05gr-0003Nl-Nh
	for grub-devel@gnu.org; Tue, 02 Aug 2005 18:56:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E05gj-0003JR-2W
	for grub-devel@gnu.org; Tue, 02 Aug 2005 18:56:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E05gi-0003HJ-LX
	for grub-devel@gnu.org; Tue, 02 Aug 2005 18:56:44 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E05hV-0001Mh-6E
	for grub-devel@gnu.org; Tue, 02 Aug 2005 18:57:33 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	7398D1800239
	for <grub-devel@gnu.org>; Tue,  2 Aug 2005 22:44:41 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 2 Aug 2005 22:44:39 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id A04CE4BEAD; Tue,  2 Aug 2005 22:44:39 +0000 (GMT)
Content-Transfer-Encoding: 7bit
Content-Type: multipart/alternative; boundary="_----------=_112302267990993"
MIME-Version: 1.0
Date: Tue, 02 Aug 2005 17:44:39 -0500
Received: from [84.53.202.16] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Tue, 02 Aug 2005 17:44:39 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
X-Originating-Ip: 84.53.202.16
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050802224439.A04CE4BEAD@ws1-1.us4.outblaze.com>
Subject: mmap question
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
X-List-Received-Date: Tue, 02 Aug 2005 22:57:00 -0000

This is a multi-part message in MIME format.

--_----------=_112302267990993
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-5"

OK. Possible I'll get free time next week and can do something :)

I have some questions:

1. Memory limit that was argued not long ago. I think that memory size
variable should be 64-bit size and also full mmap support would come... I
can try to do it.

2. Also I have a question about disk offsets. Now it is 32-bit and it's
OK for dos and apple maps but doesn't enough for another partitions map
such as LDM. Of course LDM doesn't available for GRUB now but perhaps it
will come in future. Replacing to 64-bit offsets seems to be not very
hard but a complex work. Also it seems that block_list stores block
number as 32-bit.

3. amd64 compilation. It seems to be not available now. One more question
I have... Linux gets device geometry througth the ioctl call. Does the
"long" type for "start
 field in "hd_geometry" struct (that used is util/i386/pc/biosdisk.c) is
always long type (that means it is 64-bit for amd64) or just 32-bit type?
I'm not Linux specialist and don't know...

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm


--_----------=_112302267990993
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-5"

<P>OK. Possible I'll get free time next week and can do something :)</P>
<P>I have some questions:</P>
<P>1. Memory limit that was&nbsp;argued not long ago. I think that memory s=
ize variable should be 64-bit size and also full mmap support would come...=
 I can try to do it.</P>
<P>2. Also I have a question about disk offsets. Now it is 32-bit and it's =
OK for&nbsp;dos and apple maps&nbsp;but doesn't enough for another partitio=
ns map such as LDM. Of course LDM doesn't available for GRUB now but perhap=
s it will come in future. Replacing to 64-bit offsets seems to be not very =
hard but a complex work. Also it seems that block_list stores block number =
as 32-bit.</P>
<P>3. amd64 compilation. It seems to be&nbsp;not available now. One more qu=
estion I have... Linux gets device geometry througth the ioctl call. Does t=
he "long" type for "start<BR>&nbsp;field in "hd_geometry" struct&nbsp;(that=
 used is util/i386/pc/biosdisk.c) is always long type (that means it is 64-=
bit for amd64)&nbsp;or just 32-bit type? I'm not Linux specialist and don't=
 know...</P><BR>

--=20
<p>___________________________________________________________<br>Sign-up f=
or Ads Free at Mail.com<br>
<a href=3D"http://mail01.mail.com/scripts/payment/adtracking.cgi?bannercode=
=3Dadsfreejump01" target=3D"_blank">http://www.mail.com/?sr=3Dsignup</a></p>

--_----------=_112302267990993--



