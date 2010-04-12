Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1ON4-0004aZ-4Q
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2010 14:28:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1OMz-0004Vn-7r
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:28:25 -0400
Received: from [140.186.70.92] (port=57457 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1OMs-0003pg-JH
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:28:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1O1O92-0000MO-DO
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:14:02 -0400
Received: from stallman.rootnode.net ([89.248.165.10]:60876)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1O1O92-0000M8-8r
	for grub-devel@gnu.org; Mon, 12 Apr 2010 14:14:00 -0400
Received: from athlon.localnet (chello089077013017.chello.pl [89.77.13.17])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by stallman.rootnode.net (Exchange) with ESMTP id 6A3B4703D
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 20:13:58 +0200 (CEST)
From: Szymon Janc <szymon@janc.net.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Mon, 12 Apr 2010 20:13:56 +0200
User-Agent: KMail/1.13.2 (Linux/2.6.32-4-686; KDE/4.4.2; i686; ; )
References: <1267019540.8797.9.camel@EK>
	<p2pa5d587fb1004121024x6dc23bbva67922fe73d7ce09@mail.gmail.com>
	<4BC35898.3090005@gmail.com>
In-Reply-To: <4BC35898.3090005@gmail.com>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Message-Id: <201004122013.57030.szymon@janc.net.pl>
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Font antialiasing v2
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
X-List-Received-Date: Mon, 12 Apr 2010 18:28:25 -0000

Dnia poniedzia=C5=82ek 12 kwiecie=C5=84 2010 o 19:30:00 Vladimir '=CF=86-=
coder/phcoder'=20
Serbinenko napisa=C5=82(a):
> > You can also buffer the block offsets so that you can seek in the par=
t
> > of the file you have seen already.
>=20
> Decompressor is stateful so you'll need to save the sate as well which
> may eat more RAM than decompressing the whole uncompressed file. It als=
o
> doesn't solve the issue of retrieving e.g. the last character from
> compressed file without retrieving all preceding ones

I think that Michal was refering to cache already read blocks metadata (w=
hich=20
is not a bad idea if file is often seek back and forward).

--=20
Szymon K. Janc
szymon@janc.net.pl // GG: 1383435


