Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hBGjU-0000M4-Fj
	for mharc-grub-devel@gnu.org; Tue, 02 Apr 2019 06:33:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hBGjO-0000KR-Lt
	for grub-devel@gnu.org; Tue, 02 Apr 2019 06:33:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hBGjM-0007AF-KG
	for grub-devel@gnu.org; Tue, 02 Apr 2019 06:33:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44574)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hBGjL-00073J-Bv
	for grub-devel@gnu.org; Tue, 02 Apr 2019 06:33:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43780 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1901869AbfDBKdS convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Tue, 2 Apr 2019 12:33:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 2 Apr 2019 12:33:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Milo Wenxiang Niu <niuwenxiang@gxos.com.cn>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] 	Optimization calculation expression of Macro
Message-ID: <20190402103316.aunmgckb4j7qnx7h@tomti.i.net-space.pl>
References: <1554111067-57611-1-git-send-email-niuwenxiang@gxos.com.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <1554111067-57611-1-git-send-email-niuwenxiang@gxos.com.cn>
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
X-List-Received-Date: Tue, 02 Apr 2019 10:33:30 -0000

On Mon, Apr 01, 2019 at 05:31:07AM -0400, Milo Wenxiang Niu wrote:
> From: =E2=80=98Milo Wenxiang Niu <niuwenxiang@gxos.com.cn>
>
> 	    * include/grub/kernel.h: <FOR_MODULES(var)>:
> 			optimization expression that caculate next var.
> ---
>  include/grub/kernel.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/grub/kernel.h b/include/grub/kernel.h
> index 133a37c..fee7f66 100644
> --- a/include/grub/kernel.h
> +++ b/include/grub/kernel.h
> @@ -104,7 +104,7 @@ extern grub_addr_t EXPORT_VAR (grub_modbase);
>    var && (grub_addr_t) var \
>      < (grub_modbase + (((struct grub_module_info *) grub_modbase)->s=
ize));    \
>    var =3D (struct grub_module_header *)					\
> -    (((grub_uint32_t *) var) + ((((struct grub_module_header *) var)=
->size + sizeof (grub_addr_t) - 1) / sizeof (grub_addr_t)) * (sizeof (g=
rub_addr_t) / sizeof (grub_uint32_t))))
> +    (((grub_uint32_t *) var) +  (((struct grub_module_header *) var)=
->size + sizeof (grub_addr_t) - 1) / sizeof (grub_uint32_t)))

I am afraid that math is wrong. So, I will no take this patch until you
explain what you did and why it is correct.

Daniel

