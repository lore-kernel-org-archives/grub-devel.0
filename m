Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KVjVU-0002wv-PO
	for mharc-grub-devel@gnu.org; Wed, 20 Aug 2008 04:57:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KVjVS-0002vP-CQ
	for grub-devel@gnu.org; Wed, 20 Aug 2008 04:57:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KVjVR-0002vB-CW
	for grub-devel@gnu.org; Wed, 20 Aug 2008 04:57:29 -0400
Received: from [199.232.76.173] (port=58016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KVjVR-0002v5-6V
	for grub-devel@gnu.org; Wed, 20 Aug 2008 04:57:29 -0400
Received: from bogotron.isy.liu.se ([130.236.48.26]:50604)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oberg@isy.liu.se>) id 1KVjVQ-0007Nn-Si
	for grub-devel@gnu.org; Wed, 20 Aug 2008 04:57:29 -0400
Received: from spamotron.isy.liu.se (spamotron.isy.liu.se [130.236.48.19])
	by bogotron.isy.liu.se (Postfix) with ESMTP id 82DE42598F
	for <grub-devel@gnu.org>; Wed, 20 Aug 2008 10:57:25 +0200 (MEST)
Received: from bogotron.isy.liu.se ([130.236.48.26])
	by spamotron.isy.liu.se (spamotron.isy.liu.se [130.236.48.19])
	(amavisd-new, port 10022)
	with ESMTP id 12232-02 for <grub-devel@gnu.org>;
	Fri,  4 Jul 2008 02:08:56 +0200 (MEST)
Received: from [130.236.50.246] (mg.isy.liu.se [130.236.50.246])
	by bogotron.isy.liu.se (Postfix) with ESMTP id DE62D25969
	for <grub-devel@gnu.org>; Wed, 20 Aug 2008 10:57:22 +0200 (MEST)
Message-ID: <48ABDC72.10200@isy.liu.se>
Date: Wed, 20 Aug 2008 10:57:22 +0200
From: =?ISO-8859-1?Q?Per_=D6berg?= <oberg@isy.liu.se>
User-Agent: Thunderbird 2.0.0.6 (X11/20070728)
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.95.7
Content-Type: multipart/mixed; boundary="------------070907070802000508080203"
X-Virus-Scanned: by amavisd-new at isy.liu.se
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Dell Media Direct button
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
X-List-Received-Date: Wed, 20 Aug 2008 08:57:30 -0000

This is a multi-part message in MIME format.
--------------070907070802000508080203
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi

Some laptops, e.g., from Dell have a special button that they use to
boot a special embedded OS for media only instead of the ordinary OS.

For my Dell XPS1330M I can determine if the Media button was pressed by
first writing 0xf9 to port 0x70 and then testing bit 0x08 of port 0x71.

It would be really nice if such a test could be enabled in grub so that
grub can go directly to a specific menu alternative without showing the
gui if the media button was pressed.

Is this interesting? I'd like to contribute but I don't know where to sta=
rt.

Regards Per =D6berg

--=20
Per =D6berg, Ph.D. Student
Address: Division of Vehicular Systems
Department of Electrical Engineering
Link=F6pings universitet
581 83 Link=F6ping, SWEDEN
Phone: +46 (0)13-28 23 69
e-mail: oberg@isy.liu.se
PGP: http://www.fs.isy.liu.se/~oberg/0x61984A9D.asc


--------------070907070802000508080203
Content-Type: text/x-vcard; charset=utf-8;
 name="oberg.vcf"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="oberg.vcf"

begin:vcard
fn;quoted-printable:Per =C3=96berg
n;quoted-printable:=C3=96berg;Per
org;quoted-printable:Link=C3=B6pings Universitet
adr;quoted-printable;quoted-printable:;;M=C3=A4ster Mattias v=C3=A4g;Link=C3=B6ping;;581 83;Sweden
email;internet:oberg@isy.liu.se
title:Doktorand (PhD Student)
tel;work:+46 (0)13 - 282369
tel;fax:+46 (0)13 - 282035
tel;home:+46 (0)13 - 212825
tel;cell:+46 (0)70 - 4857936
note:PGP Public Key: http://www.fs.isy.liu.se/~oberg/0x61984A9D.asc
x-mozilla-html:FALSE
url:http://www.fs.isy.liu.se/~oberg/
version:2.1
end:vcard


--------------070907070802000508080203--


