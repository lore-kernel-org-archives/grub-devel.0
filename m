Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iiO1b-0006Zc-9s
	for mharc-grub-devel@gnu.org; Fri, 20 Dec 2019 14:33:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43650)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iiO1X-0006ZD-6y
 for grub-devel@gnu.org; Fri, 20 Dec 2019 14:33:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iiO1U-0003HK-WB
 for grub-devel@gnu.org; Fri, 20 Dec 2019 14:33:19 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50260)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iiO1U-00032V-K6
 for grub-devel@gnu.org; Fri, 20 Dec 2019 14:33:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38518 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1932568AbfLTTdG convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Fri, 20 Dec 2019 20:33:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 20 Dec 2019 20:33:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Max Tottenham <mtottenh@akamai.com>
Subject: Re: [PATCH v6 0/6] Support for LUKS2 disk encryption
Message-ID: <20191220193304.6wo3xzsylckkawxo@tomti.i.net-space.pl>
References: <cover.1572717208.git.ps@pks.im> <cover.1575969933.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <cover.1575969933.git.ps@pks.im>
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
X-List-Received-Date: Fri, 20 Dec 2019 19:33:22 -0000

On Tue, Dec 10, 2019 at 10:26:15AM +0100, Patrick Steinhardt wrote:
> Hi,
>
> this is the 6th version of this patchset aiming to implement
> support for LUKS2 disk encryption. All changes relate to the JSON
> interface, only:

Sadly your patchset brakes at least i386-pc and arm-coreboot builds.
Compiler spits:

  disk/luks2.c: In function =E2=80=98luks2_parse_digest=E2=80=99:
  disk/luks2.c:235:25: error: passing argument 1 of =E2=80=98grub_json_=
getuint64=E2=80=99 from incompatible pointer type [-Werror=3Dincompatib=
le-pointer-types]
      grub_json_getuint64 (&bit, &o, NULL))
                           ^
  In file included from ../include/grub/disk.h:24:0,
                   from ../include/grub/cryptodisk.h:22,
                   from disk/luks2.c:19:
  ./lib/json/json.h:108:31: note: expected =E2=80=98grub_uint64_t * {ak=
a long long unsigned int *}=E2=80=99 but argument is of type =E2=80=98g=
rub_size_t * {aka unsigned int *}=E2=80=99
   extern grub_err_t EXPORT_FUNC(grub_json_getuint64) (grub_uint64_t *o=
ut,
                                 ^
  ../include/grub/symbol.h:68:25: note: in definition of macro =E2=80=98=
EXPORT_FUNC=E2=80=99
   # define EXPORT_FUNC(x) x
                           ^
  disk/luks2.c:247:25: error: passing argument 1 of =E2=80=98grub_json_=
getuint64=E2=80=99 from incompatible pointer type [-Werror=3Dincompatib=
le-pointer-types]
      grub_json_getuint64 (&bit, &o, NULL))
                           ^
  In file included from ../include/grub/disk.h:24:0,
                   from ../include/grub/cryptodisk.h:22,
                   from disk/luks2.c:19:
  ./lib/json/json.h:108:31: note: expected =E2=80=98grub_uint64_t * {ak=
a long long unsigned int *}=E2=80=99 but argument is of type =E2=80=98g=
rub_size_t * {aka unsigned int *}=E2=80=99
   extern grub_err_t EXPORT_FUNC(grub_json_getuint64) (grub_uint64_t *o=
ut,
                                 ^
  ../include/grub/symbol.h:68:25: note: in definition of macro =E2=80=98=
EXPORT_FUNC=E2=80=99
   # define EXPORT_FUNC(x) x
                           ^
  disk/luks2.c: In function =E2=80=98luks2_get_keyslot=E2=80=99:
  disk/luks2.c:265:28: error: passing argument 1 of =E2=80=98grub_json_=
getuint64=E2=80=99 from incompatible pointer type [-Werror=3Dincompatib=
le-pointer-types]
         grub_json_getuint64 (&idx, &keyslot, NULL) ||
                              ^
  In file included from ../include/grub/disk.h:24:0,
                   from ../include/grub/cryptodisk.h:22,
                   from disk/luks2.c:19:
  ./lib/json/json.h:108:31: note: expected =E2=80=98grub_uint64_t * {ak=
a long long unsigned int *}=E2=80=99 but argument is of type =E2=80=98g=
rub_size_t * {aka unsigned int *}=E2=80=99
   extern grub_err_t EXPORT_FUNC(grub_json_getuint64) (grub_uint64_t *o=
ut,
                                 ^
  ../include/grub/symbol.h:68:25: note: in definition of macro =E2=80=98=
EXPORT_FUNC=E2=80=99
   # define EXPORT_FUNC(x) x
                           ^
  disk/luks2.c:294:25: error: passing argument 1 of =E2=80=98grub_json_=
getuint64=E2=80=99 from incompatible pointer type [-Werror=3Dincompatib=
le-pointer-types]
      grub_json_getuint64 (&idx, &segment, NULL) ||
                           ^
  In file included from ../include/grub/disk.h:24:0,
                   from ../include/grub/cryptodisk.h:22,
                   from disk/luks2.c:19:
  ./lib/json/json.h:108:31: note: expected =E2=80=98grub_uint64_t * {ak=
a long long unsigned int *}=E2=80=99 but argument is of type =E2=80=98g=
rub_size_t * {aka unsigned int *}=E2=80=99
   extern grub_err_t EXPORT_FUNC(grub_json_getuint64) (grub_uint64_t *o=
ut,
                                 ^
  ../include/grub/symbol.h:68:25: note: in definition of macro =E2=80=98=
EXPORT_FUNC=E2=80=99
   # define EXPORT_FUNC(x) x
                           ^
  cc1: all warnings being treated as errors

Please fix all of that and repost the patchset.

Daniel

