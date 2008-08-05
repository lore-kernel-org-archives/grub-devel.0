Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQQFd-0000N3-O2
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 13:23:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQQFb-0000Id-J1
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:23:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQQFZ-0000Dq-ME
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:23:10 -0400
Received: from [199.232.76.173] (port=38607 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQQFZ-0000Dc-HY
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:23:09 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:50024)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KQQFZ-0002Mg-7Q
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:23:09 -0400
Received: from [85.180.54.43] (e180054043.adsl.alicedsl.de [85.180.54.43])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1KQQFY10Xz-00055V; Tue, 05 Aug 2008 19:23:08 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1215134432.26019.42.camel@localhost>
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<20080701160827.GF6985@thorin> <1214929545.13432.19.camel@dv>
	<1214937759.9353.64.camel@localhost> <20080701204816.GA31206@thorin>
	<1214954927.9353.91.camel@localhost> <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost>  <20080704000829.GE4074@thorin>
	<1215134432.26019.42.camel@localhost>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 05 Aug 2008 19:23:15 +0200
Message-Id: <1217956995.24045.8.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1+vpoMcsuor4zacBr2NQaOmXwQXNSF5+4gOPwS
	iIDMoouO6DOtffG2P6/4BnfjhG5Q4Vgb+lpRp2b9SqDZdLTBkV
	+mg+t1Cp74lR08qgpnRRjuZFn9cxMa7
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
X-List-Received-Date: Tue, 05 Aug 2008 17:23:11 -0000

Am Freitag, den 04.07.2008, 03:20 +0200 schrieb Javier Mart=C3=ADn:

> That was it. I will post no more in this thread. Do whatever you please
> with the patch - I'll just request some more people from the GRUB dev
> team to review the thing, instead of the tennis match we've had here
> (and I appreciate all matches, even the ones I lose).

I'd like to bring this topic now up again and yes I know this isn't the
last message about it :)

My Bugreport on Debian BTS about this is still open just retitele'd [0]

I really would like to have ext2.mod reject unknown INCOMPAT flags
instead of just failing to boot.
It happened to me again that I forgot that I hadn't updated grub2 on a
VM where I still prefer ext4 and with playing with grub-legacy I failed
to reming that it can't work aynway :)

Thanks again to Bean that for me ext4 still works fine, but for the
future I'd like to have grub-install failing instead of real grub on the
next (re)boot.

And thanks again to Robert, telling me in the report to message
grub-devel about it, it was the first step joining you :)

[0] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D488235



