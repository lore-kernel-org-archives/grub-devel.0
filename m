Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iFdsT-0007OU-CP
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2019 08:37:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47034)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iFdsQ-0007LU-CF
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:37:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iFdsP-00075T-2J
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:37:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47209)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iFdsO-000747-OL
 for grub-devel@gnu.org; Wed, 02 Oct 2019 08:37:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58748 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1680768AbfJBMhC convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Wed, 2 Oct 2019 14:37:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Oct 2019 14:37:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: ERIC MARCEAU <ericmarceau@rogers.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Grub Menu - tweak to identify hostname associated with bootable
 system
Message-ID: <20191002123700.eabg4ua3w2zjqyd5@tomti.i.net-space.pl>
References: <741685204.734176.1569809780728.ref@mail.yahoo.com>
 <741685204.734176.1569809780728@mail.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <741685204.734176.1569809780728@mail.yahoo.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Oct 2019 12:37:07 -0000

On Mon, Sep 30, 2019 at 02:16:20AM +0000, ERIC MARCEAU wrote:
> Hello, I was wondering if someone could incorporate the logic to
> extract the hostname on each bootable partition and report those in
> the appropriate menu options presented by grub.  I have hard coded
> this with simple shell logic based on a case statement matching UUID.
> Attached are the files (10_linux, 30_os-prober) which I have tweaked
> to achieve the UUID match and reporting.
>
> I also include a snapshot of what the menu looks like.=A0 I currently
> use Grub 2.
>
> But I recognize that is not logic which is dynamic to report correctl=
y
> for anyone installing the distros, and that it would be better to
> probe each of the detected partition to locate the=A0=A0
> "${PartROOT}/etc/hostname" =A0 file to create the appropriate entries=
 in
> 10_linux and 30_os-prober scripts by the grub-install script
>
> I hope that someone will be able to implement the more generalized
> logic some time in the near future.

In general idea looks interesting but code requires more work.
=46irst of all please use "git format-patch" and "git send-email"
to send the patches. If we have your code in that form then we
can suggest what should be changed/improved.

Daniel

