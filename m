Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8PX3-0004Zt-Vn
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:54 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57111)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PX1-0004XZ-J2
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8PX0-0005fL-Gp
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56228)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8PX0-0005d9-2Z
	for grub-devel@gnu.org; Mon, 25 Mar 2019 09:20:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59322 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900756AbfCYNUq convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Mon, 25 Mar 2019 14:20:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 14:20:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] msr: Add missing prototypes.
Message-ID: <20190325132044.6x7odf447qmrx724@tomti.i.net-space.pl>
References: <20190322212644.24162-1-jesusdf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190322212644.24162-1-jesusdf@gmail.com>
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
X-List-Received-Date: Mon, 25 Mar 2019 13:20:52 -0000

On Fri, Mar 22, 2019 at 10:26:44PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> Add the missing prototypes to rdmsr.h and wrmsr.h.

This does not make sense. Please drop them.

> Rearrange return values in the function declaration.

I am OK with that. Please repost the patch.

Daniel

