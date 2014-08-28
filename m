Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XMzni-0004uq-Hg
	for mharc-grub-devel@gnu.org; Thu, 28 Aug 2014 09:31:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51744)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <buffer.g.overflow@gmail.com>) id 1XMznc-0004uB-KG
	for grub-devel@gnu.org; Thu, 28 Aug 2014 09:31:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <buffer.g.overflow@gmail.com>) id 1XMznX-0006PW-Ra
	for grub-devel@gnu.org; Thu, 28 Aug 2014 09:31:36 -0400
Received: from mail-ob0-x233.google.com ([2607:f8b0:4003:c01::233]:56440)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <buffer.g.overflow@gmail.com>) id 1XMznX-0006PO-Nf
	for grub-devel@gnu.org; Thu, 28 Aug 2014 09:31:31 -0400
Received: by mail-ob0-f179.google.com with SMTP id uz6so594292obc.24
	for <grub-devel@gnu.org>; Thu, 28 Aug 2014 06:31:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=d6Cc3Pqbwo9WPwLtTkYMvL3rdDA5XcMXXtB6VINgKjY=;
	b=wvbhVLfuIa4aTv/d9pjtjRuw7dAbr6MFHx2EfQolbdMz50Jg9ZacOm7o6IiruRMnDz
	eGRqOTbGs1rjjSuAWWRV9RPCXktwBTRE2INXaQEHb7lclM6vfRqNYqfk/oQnNJt7Leb9
	uFaIYgGRRSUPFxufge1qGui76IXFliYbWEXFPOrn5Md04h7YeY1aUZetBczvNA4E7ksQ
	qSnmKTVFW/uG1nrcILMChgwJkXyNNFETvF54yofxgf5ut2tG8u2D/PQKeRMXxs4oYmoq
	OezR8tuYgJMQBltcUWxFHYiak4GW86kFqFIqwREzVglHWt9/d5WRKspKB8k22yoHrS4s
	BgcA==
MIME-Version: 1.0
X-Received: by 10.182.38.138 with SMTP id g10mr3549708obk.21.1409232690771;
	Thu, 28 Aug 2014 06:31:30 -0700 (PDT)
Received: by 10.76.35.195 with HTTP; Thu, 28 Aug 2014 06:31:30 -0700 (PDT)
Date: Thu, 28 Aug 2014 14:31:30 +0100
Message-ID: <CAB=GcTL+=4NWTxBw1Tq_tLVmFA-zf0O20tPdwkeS4PY_S-=e4Q@mail.gmail.com>
Subject: does grub understand LVM raid1 layouts?
From: Bayard Bell <buffer.g.overflow@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c2ec5af07d700501b08de6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::233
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
X-List-Received-Date: Thu, 28 Aug 2014 13:31:41 -0000

--001a11c2ec5af07d700501b08de6
Content-Type: text/plain; charset=UTF-8

In moving my boot device to mirrored LVM under Debian jessie, I ended up
unable to boot. I thought my problem was that I failed to run install-grub
after adding GRUB_PRELOAD_MODULES=lvm to /etc/default/grub, but when I
finally sorted out a working PXE image for rescue, I found that I was
unable to install while mirrored. That appears to be in part because Debian
has taken upgrades to LVM2 that change the default mirroring layout from
"mirror" to "raid1" (mirror_segtype_default = "raid1" in /etc/lvm/lvm.conf;
the lvm pages are also clear on this distinction and the defaults), which
results in an inability to successfully probe /boot/grub, which breaks
grub-install. The clearest indication I could find of this as likely root
cause was a debug message from grub-probe "Unknown LVM format raid1".
Looking at the source head, it appears that there's first a check for raidX
in lines 580-583 of grub-core/disk/lvm.c but that the subsequent switch at
lines 587-600 provides for raid[456] but not raid1, which isn't defined in
include/grub/diskfilter.h.

I'm looking at doing a bit more debug to confirm this before assessing fix
options, but am I on the right track thus far?

Cheers,
Bayard

--001a11c2ec5af07d700501b08de6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">In moving my boot device to mirrored LVM under Debian jess=
ie, I ended up unable to boot. I thought my problem was that I failed to ru=
n install-grub after adding GRUB_PRELOAD_MODULES=3Dlvm to /etc/default/grub=
, but when I finally sorted out a working PXE image for rescue, I found tha=
t I was unable to install while mirrored. That appears to be in part becaus=
e Debian has taken upgrades to LVM2 that change the default mirroring layou=
t from &quot;mirror&quot; to &quot;raid1&quot; (mirror_segtype_default =3D =
&quot;raid1&quot; in /etc/lvm/lvm.conf; the lvm pages are also clear on thi=
s distinction and the defaults), which results in an inability to successfu=
lly probe /boot/grub, which breaks grub-install. The clearest indication I =
could find of this as likely root cause was a debug message from grub-probe=
 &quot;Unknown LVM format raid1&quot;. Looking at the source head, it appea=
rs that there&#39;s first a check for raidX in lines 580-583 of grub-core/d=
isk/lvm.c but that the subsequent switch at lines 587-600 provides for raid=
[456] but not raid1, which isn&#39;t defined in include/grub/diskfilter.h.<=
div>
<br></div><div>I&#39;m looking at doing a bit more debug to confirm this be=
fore assessing fix options, but am I on the right track thus far?</div><div=
><br></div><div>Cheers,</div><div>Bayard</div></div>

--001a11c2ec5af07d700501b08de6--

