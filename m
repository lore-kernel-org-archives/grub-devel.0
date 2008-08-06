Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQgYW-0004hj-I4
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 06:47:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQgYT-0004ea-8v
	for grub-devel@gnu.org; Wed, 06 Aug 2008 06:47:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQgNn-0005fF-E1
	for grub-devel@gnu.org; Wed, 06 Aug 2008 06:36:51 -0400
Received: from [199.232.76.173] (port=50268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQgNf-0005dy-2g
	for grub-devel@gnu.org; Wed, 06 Aug 2008 06:36:35 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:58172)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KQgNe-00009s-EB
	for grub-devel@gnu.org; Wed, 06 Aug 2008 06:36:34 -0400
Received: from [85.180.21.167] (e180021167.adsl.alicedsl.de [85.180.21.167])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KQgNd09z5-0000zH; Wed, 06 Aug 2008 12:36:33 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1217956995.24045.8.camel@fz.local>
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<20080701160827.GF6985@thorin> <1214929545.13432.19.camel@dv>
	<1214937759.9353.64.camel@localhost> <20080701204816.GA31206@thorin>
	<1214954927.9353.91.camel@localhost> <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost>  <20080704000829.GE4074@thorin>
	<1215134432.26019.42.camel@localhost>
	<1217956995.24045.8.camel@fz.local>
Content-Type: text/plain; charset=UTF-8
Date: Wed, 06 Aug 2008 12:36:41 +0200
Message-Id: <1218019001.4743.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/yYg3F9dEzchQOT/4kXxYSdBrmD4NUDJLFuTI
	y7Fnd60RlyoPGU2WsO+J3pKnqAYn3R2hbITg6KRhuhrAN0C1XG
	+vFuVagx2vBqpUWZ883QVIyxEg38DHj
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Wed, 06 Aug 2008 10:47:46 -0000

Am Dienstag, den 05.08.2008, 19:23 +0200 schrieb Felix Zielcke:
> Am Freitag, den 04.07.2008, 03:20 +0200 schrieb Javier Mart=C3=ADn:
>=20
> > That was it. I will post no more in this thread. Do whatever you please
> > with the patch - I'll just request some more people from the GRUB dev
> > team to review the thing, instead of the tennis match we've had here
> > (and I appreciate all matches, even the ones I lose).
>=20
> I'd like to bring this topic now up again and yes I know this isn't the
> last message about it :)
>=20

Maybe it helps more if I give you a link to the thread start on the
archive if you want to read through the whole story again ;) [0]
The last mails aboit this was only between Javier and me about which
flags should be ignored and which should be marked as supported.
Robert was the only one from the "official's" who commented on the code
and from his is even the last message about the topic actually [1].

I really think that it's a good idea.
For example currently there exists INCOMPAT_64BIT which only the kernel
currently supports but not the e2fsprogs.
AFAIK it's probable used for filesystems >=3D max ext3 size, the german
Wikipedia ext3 article says 32 TiB the english one 16 TiB

Anyway if you use such a real big filesystem in the future even
for /boot then in the beginning the /boot stuff is probable at the very
beginning of it, but with the time you probable want to make use of it.
And then maybe update once the kernel which then probable moves to an
area which needs 64bit inode support or whatever this 64bit are used
for.
Then I think it's better to refuse to install grub to it (e.g. by
failing grub-probe) then people leaving in the uncertainness that they
may not be able anymore to boot this system.

Ok probable nobody ever uses such a big filesystem for their /boot too,
but as Javier already said in the thread: There's maybe an ext5, ext6
and so on.

By the way: I suggest to rename ext2.mod to extN.mod, on IRC there was
already a guy who wondered why it says ext2 instead of ext3 which he had
and ext4 extents are now supported which will probable never backported
to ext2.

[0] http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00008.html
[1] http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00333.html



