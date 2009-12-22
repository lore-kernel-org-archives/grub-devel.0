Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN8TT-0001m1-CR
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 12:24:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN8TR-0001kv-BA
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:24:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN8TM-0001iy-Ow
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:24:40 -0500
Received: from [199.232.76.173] (port=38341 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN8TM-0001iv-HG
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:24:36 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:64732)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NN8TL-0008TG-EC
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:24:36 -0500
Received: from [85.180.10.23] (e180010023.adsl.alicedsl.de [85.180.10.23])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0LpAm0-1NtBy50aKi-00eqON; Tue, 22 Dec 2009 18:24:21 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20091222170208.19290@gmx.net>
References: <20091222170208.19290@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 22 Dec 2009 18:24:20 +0100
Message-ID: <1261502660.3138.12.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/1arPJqYt7LvMQ2Je1Y4v3477fBG2Lj0o8k9w
	wFyp6s+7MjPUllitvHPNpYzJ6UX7dcdAqhq/I9XWCWywmF17BT
	dhyb4DzV1Gmtf1VXIYzTw==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: How to install grub on fakeraid (raid 0) which spans 2 TB?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Dec 2009 17:24:41 -0000

Am Dienstag, den 22.12.2009, 18:02 +0100 schrieb "Andr=C3=A9 Heynatz":
> I have bought two 1 TB harddisks and one 2 TB harddisk (backup).
> I want to use the 1 TB harddisks in a RAID 0 array (Intel ICH8R
> Fakeraid).
>=20

> I wanted to install Linux, then create the data partition with
> Win XP SP3 Disk Management Tool. The Linux install failed
> because Ubuntu wanted to install GRUB1 which is not part of
> the install CD.=20

There was a bug that GRUB Legacy wasn't included on the karmic DVD but
that should have been fixed already. So make sure you use a fresh image
file.

> I wonder that Ubuntu uses GRUB2 at all at the
> moment because the FakeRaid support is still lacking which was
> known before release (a severe regression).

That's why grub-installer uses still GRUB Legacy in case /boot is on a
dmraid.


GRUB Legacy is complete dead for us, so if you want to have help for
that you have to ask at some Ubuntu place or somewhere else.
With GRUB 2 you could try the lucid (10.04) package out.
At least grub-probe should work there.
But I never tested if grub-setup works and so not if it actually boots
correctly from a dmraid.

--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



