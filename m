Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2xYq-0000Gy-5c
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2013 00:28:44 -0500
Received: from eggs.gnu.org ([208.118.235.92]:39595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U2xYm-0000Cm-JW
	for grub-devel@gnu.org; Wed, 06 Feb 2013 00:28:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U2xYl-000053-BS
	for grub-devel@gnu.org; Wed, 06 Feb 2013 00:28:40 -0500
Received: from [50.115.112.57] (port=53711 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1U2xYl-0008WM-1d
	for grub-devel@gnu.org; Wed, 06 Feb 2013 00:28:39 -0500
Received: from c-24-9-205-42.hsd1.co.comcast.net ([24.9.205.42]:64201
	helo=mingisapsycho.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1U2xYj-000EPk-HO
	for grub-devel@gnu.org; Tue, 05 Feb 2013 22:28:37 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: Console Resolution with GRUB2
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CADO5Rbg7yp34JWdyz1+NoAr0Z2HO9EUTYs1Dr9ieFc-06pH4zw@mail.gmail.com>
Date: Tue, 5 Feb 2013 22:28:35 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <22B9967D-AB62-4323-9D75-D98EB9562388@colorremedies.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
	<5110B696.6040705@gmail.com>
	<CADO5Rbhi5Z80MeDv5X58f8r1VBqG9pGr1PnZMMaCw6wZ=g4KpQ@mail.gmail.com>
	<CADO5Rbi_0sC33nSfohfFFALRVHPoftPmNx7FAbtWmSwoxiYoUw@mail.gmail.com>
	<CADO5Rbg7yp34JWdyz1+NoAr0Z2HO9EUTYs1Dr9ieFc-06pH4zw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Wed, 06 Feb 2013 05:28:41 -0000


On Feb 5, 2013, at 9:02 PM, "D.J.J. Ring, Jr." <n1ea@arrl.net> wrote:

> I don't know if this message was seen  by the list.
>=20
> DR
>=20
>=20
> On Tue, Feb 5, 2013 at 2:36 AM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>=20
> Agreed. To increase font size regenerate unicode.pf2 using grub-mkfont =
with appropriate -s option. E.g.
> grub-mkfont -s 24 -o unicode.pf2 =
/usr/share/fonts/X11/mis/unifont.pcf.gz
>=20
> Put resulting file in /boot/grub/unicode_24.pf2 and add
> GRUB_FONT_PATH=3D/boot/grub/unicode_24.pf2
> to /etc/default/grub

Vladimir replied to my comment inline, with the above. It wasn't =
supplied by me, hence I haven't commented further.

Chris Murphy=

