Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dGk1S-0003vy-Oe
	for mharc-grub-devel@gnu.org; Fri, 02 Jun 2017 06:41:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dGk1Q-0003vr-7I
	for grub-devel@gnu.org; Fri, 02 Jun 2017 06:41:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dGk1N-0003by-3M
	for grub-devel@gnu.org; Fri, 02 Jun 2017 06:41:36 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:31231)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1dGk1M-0003YX-QN
	for grub-devel@gnu.org; Fri, 02 Jun 2017 06:41:33 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v52AfRNB029785
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 2 Jun 2017 10:41:27 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v52AfQZx031869
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 2 Jun 2017 10:41:27 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v52AfQEp005726;
	Fri, 2 Jun 2017 10:41:26 GMT
Received: from olila.local.net-space.pl (/10.175.213.193)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 02 Jun 2017 03:41:25 -0700
Date: Fri, 2 Jun 2017 12:41:21 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com, alexander.burmashev@oracle.com,
	arvidjaar@gmail.com
Subject: Re: [PATCH] parser: Remove escape from the state transitions
Message-ID: <20170602104121.GI19333@olila.local.net-space.pl>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	v52AfRNB029785
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Fri, 02 Jun 2017 10:41:37 -0000

On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT from
> the list of not allowed characters.
>
> This fixes a problem where a properly escaped comma is in the disk path.
>
> For example: /pci@306/pci@1/LSI,mrsas@0/disk@0:a
>
> During grub install, the search.fs_uuid is correctly stored in the
> core.img.
>
> As seen here:
>
>  001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
>  001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
>  001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
>  001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
>  001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
>  001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
>  001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
>  001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=3D($root)'/grub
>  001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
>  001e410: 2f67 7275 6232 0000                      /grub2..
>
> Before this change the following args would be sent to
> grub_cmd_do_search:
>
> key: 9dba7c36-d1d2-4acd-a507-064a24b586f4
> var: root
> hint: ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
>
> The hint above is not correct.  It should be:
>
> hint: ieee1275//pci@306/pci@1/LSI\,mrsas@0/disk@0:a
>
> Later on, when it tries to use this disk, it incorrectly truncates
> the device name since the comma isn=E2=80=99t escaped and tries to do t=
he
> grub_disk_open with ieee1275//pci@306/pci@1/LSI.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>  grub-core/kern/parser.c |    1 -
>  1 files changed, 0 insertions(+), 1 deletions(-)
>
> diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
> index 78175aa..be88baa 100644
> --- a/grub-core/kern/parser.c
> +++ b/grub-core/kern/parser.c
> @@ -30,7 +30,6 @@ static struct grub_parser_state_transition state_tran=
sitions[] =3D {
>    {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_QUOTE, '\'', 0},
>    {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_DQUOTE, '\"', 0},
>    {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_VAR, '$', 0},
> -  {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_ESC, '\\', 0},

I have a feeling that this way you break parser for everybody. Could you
explain why it is valid for all? Or if issue is specific for SPARC only
please fix it in SPARC related code (e.g. store unescaped form in core.im=
g).
I would prefer to not touch this file if we fix something only for one pl=
atform.

Daniel

PS Next time please CC on the patch Alex and Andrei too.

