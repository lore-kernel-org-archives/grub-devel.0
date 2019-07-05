Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjWIx-0001n8-JO
	for mharc-grub-devel@gnu.org; Fri, 05 Jul 2019 18:03:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52941)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hjWIv-0001mM-Ki
 for grub-devel@gnu.org; Fri, 05 Jul 2019 18:03:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hjWIu-0005Zj-MI
 for grub-devel@gnu.org; Fri, 05 Jul 2019 18:03:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:48648)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hjWIu-0005Z5-BY
 for grub-devel@gnu.org; Fri, 05 Jul 2019 18:03:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38600 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914265AbfGEWDh convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Sat, 6 Jul 2019 00:03:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 6 Jul 2019 00:03:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: David Michael <fedora.dm0@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] generic/blocklist: Fix flag name
Message-ID: <20190705220333.glk3mm3hr6yzr5xx@tomti.i.net-space.pl>
References: <87bly8r9fs.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <87bly8r9fs.fsf@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Fri, 05 Jul 2019 22:03:42 -0000

On Fri, Jul 05, 2019 at 07:45:59AM -0400, David Michael wrote:
> Signed-off-by: David Michael <fedora.dm0@gmail.com>
> ---
>
> Hi,
>
> I tried to test the new release and hit this build failure:
>
> In file included from ../grub-core/osdep/blocklist.c:6:0:
> ../grub-core/osdep/generic/blocklist.c: In function =E2=80=98grub_ins=
tall_get_blocklist=E2=80=99:
> ../grub-core/osdep/generic/blocklist.c:62:67: error: =E2=80=98FILE_TY=
PE_NO_DECOMPRESS=E2=80=99 undeclared (first use in this function); did =
you mean =E2=80=98GRUB_FILE_TYPE_NO_DECOMPRESS=E2=80=99?
>        file =3D grub_file_open (core_path_dev, GRUB_FILE_TYPE_NONE | =
=46ILE_TYPE_NO_DECOMPRESS);
>                                                                    ^~=
~~~~~~~~~~~~~~~~~~~~~
>                                                                    GR=
UB_FILE_TYPE_NO_DECOMPRESS
> ../grub-core/osdep/generic/blocklist.c:62:67: note: each undeclared i=
dentifier is reported only once for each function it appears in
>
> It seems to be fixed by this change.  Can it be applied for the next =
release?

Hmmm... How come? Several people at least build tested GRUB before
release and this did not surface. Could you tell us which options you
use with configure script? Anyway, patch LGTM but I want to know why th=
e
breakage did not appeared earlier.

Daniel

