Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LUcNi-0000sI-06
	for mharc-grub-devel@gnu.org; Wed, 04 Feb 2009 02:41:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LUcNg-0000sC-F5
	for grub-devel@gnu.org; Wed, 04 Feb 2009 02:41:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LUcNd-0000s0-RX
	for grub-devel@gnu.org; Wed, 04 Feb 2009 02:41:07 -0500
Received: from [199.232.76.173] (port=51794 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LUcNd-0000rx-Mw
	for grub-devel@gnu.org; Wed, 04 Feb 2009 02:41:05 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:50343)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LUcNd-00018Z-6n
	for grub-devel@gnu.org; Wed, 04 Feb 2009 02:41:05 -0500
Received: from [85.180.39.97] (e180039097.adsl.alicedsl.de [85.180.39.97])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1LUcNb3xD9-0003G6; Wed, 04 Feb 2009 08:41:04 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <bda1cfca0808110714p55b3065cicb8aefcd3cad635e@mail.gmail.com>
References: <20080703140211.GA19341@thorin> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost> <20080704142125.GC2663@thorin>
	<1215182702.26019.130.camel@localhost> <20080704185723.GB32625@thorin>
	<1215204095.26019.142.camel@localhost> <20080705120757.GA1647@thorin>
	<1215282973.26019.183.camel@localhost> <20080719142707.GA23778@thorin>
	<bda1cfca0808110714p55b3065cicb8aefcd3cad635e@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Wed, 04 Feb 2009 08:41:05 +0100
Message-Id: <1233733265.3441.6.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX18j5eGk6K0rhgjEsFO9Wb0WZjASzQ1+I788UAh
	I7RTTsg4lMiDbPyELu0c/8cgGs++hyoQnGIcngnZYYX3z2cjho
	Gr38xUsuMKeXPDDbzAEnPw/SmG10MVg
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Wed, 04 Feb 2009 07:41:08 -0000

Am Montag, den 11.08.2008, 16:14 +0200 schrieb Javier Mart=C3=ADn:
> Hi there,
>=20
> After reading Felix's reply I've once again found your post and
> implemented your request, so here is a new version of the patch
> ("version 6"). Sorry for missing your message in the first instance...
> u_u

I'd like to bring this up again.
Now with that journal_dev bug (See [0] or [1]) it would be really nice
to have this commited.

[0] http://lists.gnu.org/archive/html/grub-devel/2009-02/msg00018.html
[1] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D502333
--=20
Felix Zielcke



