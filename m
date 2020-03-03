Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j98Qj-00054Z-Fh
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 09:21:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34386)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j98Qh-0004za-5P
 for grub-devel@gnu.org; Tue, 03 Mar 2020 09:21:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j98Qg-0006iq-4K
 for grub-devel@gnu.org; Tue, 03 Mar 2020 09:21:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44589)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j98Qf-0006iK-PQ
 for grub-devel@gnu.org; Tue, 03 Mar 2020 09:21:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52874 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1941541AbgCCOVf convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Tue, 3 Mar 2020 15:21:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 15:21:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mike Gilbert <floppym@gentoo.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] po: fix replacement of %m in sed programs
Message-ID: <20200303142133.josthrbtqtnzieoy@tomti.i.net-space.pl>
References: <20200302200332.1746058-1-floppym@gentoo.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20200302200332.1746058-1-floppym@gentoo.org>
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
X-List-Received-Date: Tue, 03 Mar 2020 14:21:52 -0000

On Mon, Mar 02, 2020 at 03:03:32PM -0500, Mike Gilbert wrote:
> When running make dist, I hit this error:
>
> rm -f en@arabic.gmo && /usr/bin/gmsgfmt -c --statistics --verbose -o =
en@arabic.gmo en@arabic.po
> en@arabic.po:5312: 'msgstr' is not a valid C format string, unlike 'm=
sgid'.
> Reason: The character that terminates the directive number 3 is not a=
 valid conversion specifier.
> /usr/bin/gmsgfmt: found 1 fatal error
>
> This was caused by "%m" being replaced with foreign Unicode character=
s.
> For example:
>
> msgid "cannot rename the file %s to %s: %m"
> msgstr "=EF=BA=B9=EF=BA=8E=EF=BB=A8=EF=BB=A7=EF=BB=AE=EF=BA=97 =EF=BA=
=AE=EF=BB=8C=EF=BB=A7=EF=BA=8E=EF=BB=A4=EF=BB=8B =EF=BA=96=EF=BB=AC=EF=BB=
=8B =EF=BB=92=D6=B4=EF=BB=B4=EF=BB=A0=EF=BB=8B %s =EF=BA=95=EF=BB=AD %s=
: %=EF=BB=A1"
>
> Mimic the workaround used for "%s" by reversing the replacement of "%=
m" at
> the end of the sed programs.
>
> Signed-off-by: Mike Gilbert <floppym@gentoo.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

