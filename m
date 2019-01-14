Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj1R6-0005rB-RB
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 07:33:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj1R4-0005qr-JW
	for grub-devel@gnu.org; Mon, 14 Jan 2019 07:33:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj1R3-0007p7-Q2
	for grub-devel@gnu.org; Mon, 14 Jan 2019 07:33:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33579)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gj1R3-0007oB-Er
	for grub-devel@gnu.org; Mon, 14 Jan 2019 07:33:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36296 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1001003AbfANMdl convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Mon, 14 Jan 2019 13:33:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 14 Jan 2019 13:33:38 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Levi Bradford <levibradford1@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: Current Projects
Message-ID: <20190114123338.5nkxlendygpeuxvy@tomti.i.net-space.pl>
References: <48AD8F13-CF1C-4B07-B05C-5F6422BCAEB8@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <48AD8F13-CF1C-4B07-B05C-5F6422BCAEB8@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 14 Jan 2019 12:33:47 -0000

Hi Levi,

On Sun, Dec 23, 2018 at 08:53:56PM -0700, Levi Bradford wrote:
> Hello!
>
> As a longtime user of GRUB, I find myself owing to those who helped
> make this excellent system. In return for your usefulness, I want to
> aid in development. I haven=E2=80=99t been able to find any current =E2=
=80=9Cproject
> lists.=E2=80=9D I am making myself familiar with the code, but after =
that, I
> would love to help the developer team.

Great!

> Is there any chance someone could point me in that direction? I have
> moderate C and ASM experience. Are there any menial tasks that need
> completing? I=E2=80=99m sorry if this question is out of place.

I think that you could take a look at http://savannah.gnu.org/bugs/?gro=
up=3Dgrub
Then choose task suitable for you (some of them on the list are done bu=
t
not marked as such; hence it is worth checking git log before committin=
g
to work; even marking such tasks as done would help us), prepare a patc=
h
and send it to the list. Please be patient. Quite often it take some ti=
me
to get a reply.

Thank you for volunteering!

Daniel

