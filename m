Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPTIj-00011y-6Q
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPTIe-000104-Jc
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPTIb-0002r5-Ff
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55988)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPTIb-0002k4-44
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:16:13 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57604 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S904307AbeKUOMg convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 21 Nov 2018 15:12:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 15:12:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Lee Jones <lee.jones@linaro.org>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Julien Grall <julien.grall@arm.com>
Subject: Re: arm64/xen: Fix too few =?utf-8?Q?argum?=
	=?utf-8?Q?ents_to_function_=E2=80=98grub=5Fcreate=5Floader=5Fcmdline?=
	=?utf-8?B?4oCZ?=
Message-ID: <20181121141234.yr7jkki3wngy4r5a@tomti.i.net-space.pl>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104504.GM3513@dell>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20181120104504.GM3513@dell>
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
X-List-Received-Date: Wed, 21 Nov 2018 14:16:18 -0000

On Tue, Nov 20, 2018 at 10:45:04AM +0000, Lee Jones wrote:
> From: Lee Jones <lee.jones@linaro.org>
>
> arm64/xen: Fix too few arguments to function =E2=80=98grub_create_loa=
der_cmdline=E2=80=99
>
> Without this fix, building xen_boot.c omits:
>
> loader/arm64/xen_boot.c: In function =E2=80=98xen_boot_binary_load=E2=
=80=99:
> loader/arm64/xen_boot.c:370:7: error: too few arguments to function =E2=
=80=98grub_create_loader_cmdline=E2=80=99
>        grub_create_loader_cmdline (argc - 1, argv + 1, binary->cmdlin=
e,
>        ^~~~~~~~~~~~~~~~~~~~~~~~~~
> In file included from loader/arm64/xen_boot.c:36:0:
> ../include/grub/lib/cmdline.h:29:12: note: declared here
>  grub_err_t grub_create_loader_cmdline (int argc, char *argv[], char =
*buf,
>
> Signed-off-by: Lee Jones <lee.jones@linaro.org>

Pushed despite it had malformed tabs. Next time please use "git format-=
patch"
and "git send-email" to build and send the patches.

Daniel

