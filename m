Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kII-0006sY-D7
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:31:02 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49207)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kIF-0006rL-Bq
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:31:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kIE-0002u8-Ce
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:30:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58277)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kID-0002mh-SO
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:30:58 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60536 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1895490AbfCZLay convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Tue, 26 Mar 2019 12:30:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:30:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] msr: Rearrange return values.
Message-ID: <20190326113051.54g6pmft6gwddhfr@tomti.i.net-space.pl>
References: <20190325183729.14884-1-jesusdf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190325183729.14884-1-jesusdf@gmail.com>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:31:00 -0000

CC-ing Eric.

On Mon, Mar 25, 2019 at 07:37:29PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> Rearrange return values in the function declaration of rdmsr.h and wr=
msr.h.

The most important thing here is extern drop. By the way we do cleanup.
Anyway, I can fix the commit message before push if you do not object.
So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

