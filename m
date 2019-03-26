Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kfK-0003tY-V4
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:54:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52892)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kfH-0003Jv-Bx
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:54:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kRQ-0002ef-NJ
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:40:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58326)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kRL-0002cB-8k
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:40:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60554 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900889AbfCZLkV convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Tue, 26 Mar 2019 12:40:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:40:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: eric.snowberg@oracle.com, grub-devel@gnu.org
Subject: Re: [PATCH v2] msr: Rearrange return values.
Message-ID: <20190326114019.n75dtloybkju2wzp@tomti.i.net-space.pl>
References: <20190325183729.14884-1-jesusdf@gmail.com>
	<20190326113051.54g6pmft6gwddhfr@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190326113051.54g6pmft6gwddhfr@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:54:48 -0000

On Tue, Mar 26, 2019 at 12:30:51PM +0100, Daniel Kiper wrote:
> CC-ing Eric.
>
> On Mon, Mar 25, 2019 at 07:37:29PM +0100, Jes=FAs Di=E9guez Fern=E1nd=
ez wrote:
> > Rearrange return values in the function declaration of rdmsr.h and =
wrmsr.h.
>
> The most important thing here is extern drop. By the way we do cleanu=
p.
> Anyway, I can fix the commit message before push if you do not object=
=2E
> So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Err... Forgot to CC Eric. So, again this time with Eric address.
Eric, could you test this patch?

Daniel

