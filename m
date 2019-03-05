Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h17aB-0007oY-Iv
	for mharc-grub-devel@gnu.org; Tue, 05 Mar 2019 05:45:59 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57279)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h17a8-0007mR-KY
	for grub-devel@gnu.org; Tue, 05 Mar 2019 05:45:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h17a3-0003TX-W3
	for grub-devel@gnu.org; Tue, 05 Mar 2019 05:45:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45918)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h17a3-0003MK-Jr
	for grub-devel@gnu.org; Tue, 05 Mar 2019 05:45:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51398 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000503AbfCEKpo convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Tue, 5 Mar 2019 11:45:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 5 Mar 2019 11:45:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/2] Replace __asm__ __volatile__ with asm volatile.
Message-ID: <20190305104540.e4hiugf5736vp67z@tomti.i.net-space.pl>
References: <20190301171742.17396-1-jesusdf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190301171742.17396-1-jesusdf@gmail.com>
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
X-List-Received-Date: Tue, 05 Mar 2019 10:45:58 -0000

On Fri, Mar 01, 2019 at 06:17:41PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> In order to maintain the coding style consistency, it was requested t=
o
> replace the methods that use __asm__ __volatile__ with asm volatile.
>
> Signed-off-by: Jes=FAs Di=E9guez Fern=E1ndez <jesusdf@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

