Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHBC2-0008Vq-6j
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 14:55:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49614)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jHBBz-0008Vd-OE
 for grub-devel@gnu.org; Wed, 25 Mar 2020 14:55:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jHBBy-0001q7-N3
 for grub-devel@gnu.org; Wed, 25 Mar 2020 14:55:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34483)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jHBBy-0001mN-A8
 for grub-devel@gnu.org; Wed, 25 Mar 2020 14:55:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83076AbgCYSzt (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Mar 2020 19:55:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Mar 2020 19:55:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] http: return error on unhandled HTTP error responses
Message-ID: <20200325185547.2pknd54rlihbrf3v@tomti.i.net-space.pl>
References: <20200317185614.7506-1-olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200317185614.7506-1-olaf@aepfle.de>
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
X-List-Received-Date: Wed, 25 Mar 2020 18:55:56 -0000

On Tue, Mar 17, 2020 at 07:56:14PM +0100, Olaf Hering wrote:
> A http transfer will hang if an unhandled error is returned.
> The error branch returns the value zero, which is not expected by the caller.
>
> Signed-off-by: Olaf Hering <olaf@aepfle.de>
> ---
>  grub-core/net/http.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index b616cf40b..9d92a4905 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -125,7 +125,7 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>  	     valid answers like 403 will trigger this very generic message.  */
>  	  data->errmsg = grub_xasprintf (_("unsupported HTTP error %d: %s"),
>  					 code, ptr);
> -	  return GRUB_ERR_NONE;
> +	  return GRUB_ERR_FILE_READ_ERROR;

Should not we do the same for 404, file not found, a few lines above?

Daniel

