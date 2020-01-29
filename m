Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iwmPy-00071C-99
	for mharc-grub-devel@gnu.org; Wed, 29 Jan 2020 07:26:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60013)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iwmPw-0006yh-7T
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:26:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iwmPu-0001Xf-If
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:26:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41398)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iwmPu-0001Rs-79
 for grub-devel@gnu.org; Wed, 29 Jan 2020 07:25:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57656 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1937337AbgA2MZw convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Wed, 29 Jan 2020 13:25:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Jan 2020 13:25:48 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] Fix an uninitialized variable.
Message-ID: <20200129122548.qq3ly5ct7k5oekvt@tomti.i.net-space.pl>
References: <20200127200116.908544-1-pjones@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20200127200116.908544-1-pjones@redhat.com>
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
X-List-Received-Date: Wed, 29 Jan 2020 12:26:01 -0000

On Mon, Jan 27, 2020 at 03:01:16PM -0500, Peter Jones wrote:
> gcc says:
>
> grub-core/fs/squash4.c: In function =E2=80=98direct_read=E2=80=99:
> grub-core/fs/squash4.c:868:10: error: =E2=80=98err=E2=80=99 may be us=
ed uninitialized in
> this function [-Werror=3Dmaybe-uninitialized]
>   868 |       if (err)
>       |          ^
> cc1: all warnings being treated as errors
>
> This patch initializes it to 0.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

Pushed but with small change...

> ---
>  grub-core/fs/squash4.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/squash4.c b/grub-core/fs/squash4.c
> index 95d5c1e1ff4..0583aeab8e8 100644
> --- a/grub-core/fs/squash4.c
> +++ b/grub-core/fs/squash4.c
> @@ -746,7 +746,7 @@ direct_read (struct grub_squash_data *data,
>  	     struct grub_squash_cache_inode *ino,
>  	     grub_off_t off, char *buf, grub_size_t len)
>  {
> -  grub_err_t err;
> +  grub_err_t err =3D 0;

s/0/GRUB_ERR_NONE/

Thanks,

Daniel

