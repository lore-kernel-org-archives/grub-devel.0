Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQ9Ad-0003p5-EI
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 07:31:03 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35326)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1hQ9Aa-0003kk-KI
	for grub-devel@gnu.org; Mon, 13 May 2019 07:31:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1hQ9AY-0002UE-8g
	for grub-devel@gnu.org; Mon, 13 May 2019 07:30:59 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:32879 helo=mx1.molgen.mpg.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
	id 1hQ9AY-0002N8-1K
	for grub-devel@gnu.org; Mon, 13 May 2019 07:30:58 -0400
Received: from [192.168.55.70] (unknown [141.14.154.145])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1FA31200AA0DA;
	Mon, 13 May 2019 13:30:48 +0200 (CEST)
Subject: Re: [PATCH v3] probe: Support probing for GPT partition UUID with -q
To: Jacob Kroon <jacob.kroon@gmail.com>
References: <20190510120502.17102-1-jacob.kroon@gmail.com>
Cc: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <168b34e6-15e2-87bc-de4a-3bec4c8c3166@molgen.mpg.de>
Date: Mon, 13 May 2019 13:30:48 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190510120502.17102-1-jacob.kroon@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Mon, 13 May 2019 11:31:01 -0000

Dear Jacob,


On 10.05.19 14:05, Jacob Kroon wrote:
> Linux supports root=3DPARTUUID=3D<partuuid> boot argument, so add
> support for probing it. Compared to the fs UUID, the partition
> UUID does not change when reformatting a partition.

How did you choose the switch name `-q`? Are other tools using this=20
already, or was it just available?

> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> ---
>   grub-core/commands/probe.c | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)

It=E2=80=99d be awesome if you also updated the documentation/manual=20
`docs/grub.texi`.

> Changes since v2:
>=20
>   * Add a proper commit message
>   * Handle endianess in the same way as is currently done in
>     util/grub-probe.c:print_gpt_guid ()
>=20
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index 95d272287..24742c181 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -24,6 +24,7 @@
>   #include <grub/device.h>
>   #include <grub/disk.h>
>   #include <grub/partition.h>
> +#include <grub/gpt_partition.h>
>   #include <grub/net.h>
>   #include <grub/fs.h>
>   #include <grub/file.h>
> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =3D
>       {"fs",		'f', 0, N_("Determine filesystem type."), 0, 0},
>       {"fs-uuid",		'u', 0, N_("Determine filesystem UUID."), 0, 0},
>       {"label",		'l', 0, N_("Determine filesystem label."), 0, 0},
> +    {"partuuid",	'q', 0, N_("Determine GPT partition uuid."), 0, 0},

UUID is capitalized in the string above. Do it her too for consistency?

[=E2=80=A6]


Kind regards,

Paul

