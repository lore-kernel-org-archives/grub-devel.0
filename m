Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ePhFq-0007iw-3i
	for mharc-grub-devel@gnu.org; Thu, 14 Dec 2017 23:05:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56390)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luizluca@gmail.com>) id 1ePhFo-0007hY-4b
	for grub-devel@gnu.org; Thu, 14 Dec 2017 23:05:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <luizluca@gmail.com>) id 1ePhFn-0003bS-3U
	for grub-devel@gnu.org; Thu, 14 Dec 2017 23:05:44 -0500
Received: from mail-it0-x22a.google.com ([2607:f8b0:4001:c0b::22a]:37626)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <luizluca@gmail.com>) id 1ePhFm-0003Zw-Uo
	for grub-devel@gnu.org; Thu, 14 Dec 2017 23:05:43 -0500
Received: by mail-it0-x22a.google.com with SMTP id d137so16029333itc.2
	for <grub-devel@gnu.org>; Thu, 14 Dec 2017 20:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=rf8U2Uznturqi66FdX4jp+BV3vU5z4REJRSVNhDfAvk=;
	b=U8JUZC2rCUtkfNf8x75E+0JDnZU22dA2tfu8SUDWKgAwejqqbeF3Z3i5GWApIimOox
	tGrEEQVX0B8w0lWPUYvHYu40GHpArjJd7MbkaUw1onPA2bW6ikS5lG1Yu7gERX1CKXgP
	99hYF8p8Ayn9Gg8vwAtfT+t3eoSWJOOvH+JH3Ie0hEPxjv1VJjK5WgCAsn9ZBpWbf/Et
	7SFq+RZjq+ton5v3Ln7H5ShCOvj6BMJy+ZQzrnVt3nz+JbTwBjYJ44Cps36wBJup1NKp
	QI6dLfTVujPXmIYd4QSE/Acw3V2JN3Ls8+4xsIG5MN43AD0iDcALw0qwNUnE1RMdvtJK
	Nk1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=rf8U2Uznturqi66FdX4jp+BV3vU5z4REJRSVNhDfAvk=;
	b=P3M94v/2F6a6+/okeIi0PdflcHaOgSww/QQWECT5wgus2y5ombUa6qwjtdj+wU1K0A
	GwkeiCx/622aEi4Ly3QC5VliIDsDo2h61shoCwaReykazfMQJfl7inWMMjFrFZQwVV1g
	SuVrHvAHovW6nZSBkK5iLOwMZrEMEQ/ySEgl4Ek+1ZtScF6Q0zuJj491MzyLQTLqMPtX
	orBotG1KP4ccB92Zx6UgT5FgucxN6WlOexjPX7EOw/8vrLGirliqUVh6vZtZ8HIpKReh
	ia4uXoOrs0eMN48pvqV/Gd2EZRvAbuQxkYhfFGfvYaK3QlLle5cirZMlShz5+Ay1h9Ou
	x22g==
X-Gm-Message-State: AKGB3mJG9/RAGtOGrVYH2Rm4uCsrLkf+WQI7xoHMKjHpQqHzahcmQ9XN
	XVDq52FfGeVcqu387iuteVNeCqA2aX1g2Se3g6U=
X-Google-Smtp-Source: ACJfBovyeZejNg1eikDrKrUrth+mpDSIutWi+UM5ID2cdcnRXBh6sB4VpOZ18qjHGUa45RIIhhqEMDGWtfhpXa47p2g=
X-Received: by 10.107.198.76 with SMTP id w73mr10735399iof.216.1513310741733; 
	Thu, 14 Dec 2017 20:05:41 -0800 (PST)
MIME-Version: 1.0
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Fri, 15 Dec 2017 04:05:30 +0000
Message-ID: <CAJq09z7eFgLhfhCkm4OgXmTtexz74X4LskTeR9psM42e4uxQbw@mail.gmail.com>
Subject: Why not environment block in a dedicated disk block?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="94eb2c03362a32259d0560591de5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::22a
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
X-List-Received-Date: Fri, 15 Dec 2017 04:05:45 -0000

--94eb2c03362a32259d0560591de5
Content-Type: text/plain; charset="UTF-8"

Hi,

I see frequently blames about the lack of support for environment block in
common installation setups, like LVM, Btrfs, etc. I know that it is
complicated to write into those FS. So, why not have a dedicated 1k space
in disk?

I know that I can configure a dedicated /boot partition using a supported
FS. However, it is too much because of a single 1k. /boot also can goes
full if kernel images piles up.

Grub already needs an extra space for stage1.5 on MBR or BIOS partition.
Couldn't we reserve the first 1k (or the immediate space after stage 1.5)
for environment block? I know that sometimes even 1k is too much in the
first 64 sectors, but today we normally have plenty of space. If there is
no space, ask user to start the first partition further (I guess it already
need 2048 for btrfs support) or give a bigger bios partition (it will
really never happen).

I guess it might not be a too big chance. Environment block could be after
grub stage1.
load_env would need to to change in order to optionally check for
this environment block. grub2-setenv will now need to write directly to a
disk block, just like grub-install does.

I don't hope that a solution like this will solve all different config.
This is an alternative solution that needed to be selected either at
grub-install stage or maybe writting specific grub.cfg that uses an
alternative load_env call.

Regards,
-- 

Luiz Angelo Daros de Luca
luizluca@gmail.com

--94eb2c03362a32259d0560591de5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>I see frequently blames about the l=
ack of support for=C2=A0environment block in common installation setups, li=
ke LVM, Btrfs, etc. I know that it is complicated to write into those FS. S=
o, why not have a dedicated 1k space in disk?</div><div><br></div><div>I kn=
ow that I can configure a dedicated /boot partition using a supported FS. H=
owever, it is too much because of a single 1k. /boot also can goes full if =
kernel images piles up.<br></div><div><br></div><div>Grub already needs an =
extra space for stage1.5 on MBR or BIOS partition. Couldn&#39;t we reserve =
the first 1k (or the immediate space after stage 1.5) for=C2=A0environment =
block? I know that sometimes even 1k is too much in the first 64 sectors, b=
ut today we normally have plenty of space. If there is no space, ask user t=
o start the first partition further (I guess it already need 2048 for btrfs=
 support) or give a bigger bios partition (it will really never happen).</d=
iv><div><br></div><div>I guess it might not be a too big chance. Environmen=
t block could be after grub stage1.</div><div>load_env would need to to cha=
nge in order to optionally check for this=C2=A0environment block. grub2-set=
env will now need to write directly to a disk block, just like grub-install=
 does.</div><div><br></div><div>I don&#39;t hope that a solution like this =
will solve all different config. This is an alternative solution that neede=
d to be selected either at grub-install stage or maybe writting specific gr=
ub.cfg that uses an alternative load_env call.</div><div><br></div><div>Reg=
ards,</div></div><div dir=3D"ltr">-- <br></div><div class=3D"gmail_signatur=
e" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><p dir=3D"ltr">Luiz =
Angelo Daros de Luca<br>
<a href=3D"mailto:luizluca@gmail.com">luizluca@gmail.com</a></p>
</div></div>

--94eb2c03362a32259d0560591de5--

