Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVE5M-0004IV-HX
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2021 10:27:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60742)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mVE5K-0004IM-Lc
 for grub-devel@gnu.org; Tue, 28 Sep 2021 10:27:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58349)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mVE5J-0008J5-2o
 for grub-devel@gnu.org; Tue, 28 Sep 2021 10:27:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50078 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2116367AbhI1O1u (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Sep 2021 16:27:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Sep 2021 16:27:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Stephen Balousek <sbalousek@wickedloop.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] net: Allow use of non-standard TCP/IP ports for HTTP
 protocol.
Message-ID: <20210928142747.gsqbvoni3jjnpijy@tomti.i.net-space.pl>
References: <20210905225742.15458-1-sbalousek@wickedloop.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210905225742.15458-1-sbalousek@wickedloop.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 28 Sep 2021 14:27:55 -0000

On Sun, Sep 05, 2021 at 03:57:42PM -0700, Stephen Balousek wrote:
> Allow the use of HTTP servers listening on ports other 80. This is done
> with an extension to the http notation of either:
>
>   (http[,server[,port]])
>
>  - or -
>
>   (http[,server[:port]])
>
> Signed-off-by: Stephen Balousek <sbalousek@wickedloop.com>
> ---
>  grub-core/net/http.c | 43 +++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 39 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index b616cf40b..87e496e7f 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -312,6 +312,9 @@ http_establish (struct grub_file *file, grub_off_t offset, int initial)
>    int i;
>    struct grub_net_buff *nb;
>    grub_err_t err;
> +  char *server_name;
> +  char *port_string;
> +  long port_number;

s/long/unsigned long/g

>    nb = grub_netbuff_alloc (GRUB_NET_TCP_RESERVE_SIZE
>  			   + sizeof ("GET ") - 1
> @@ -390,10 +393,42 @@ http_establish (struct grub_file *file, grub_off_t offset, int initial)
>    grub_netbuff_put (nb, 2);
>    grub_memcpy (ptr, "\r\n", 2);
>
> -  data->sock = grub_net_tcp_open (file->device->net->server,
> -				  HTTP_PORT, http_receive,
> -				  http_err, NULL,
> -				  file);
> +  port_string = grub_strrchr(file->device->net->server, ',');

Missing space between grub_strrchr and "(". Same thing should be fixed
in the functions calls below.

> +  if (!port_string)

if (port_string == NULL)

> +    {
> +      port_string = grub_strrchr(file->device->net->server, ':');
> +      if (grub_strchr(port_string + 1, ']'))

You blindly assume port_string is not NULL here.

> +        {
> +          port_string = 0;

port_string = NULL;

> +        }

You do not need these curly brackets.

> +    }
> +  if (port_string)

if (port_string != NULL)

> +    {
> +      port_number = grub_strtol(port_string + 1, 0, 10);

Please use grub_strtoul() instead of grub_strtol() and handle all errors
properly. The strtoul man page is your friend.

> +      if (port_number <= 0 || port_number > 65535)
> +        {
> +          return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("invalid port number `%s'"), port_string + 1);
> +        }

Please drop these curly brackets.

> +      server_name = grub_strdup(file->device->net->server);

grub_strdup() may return NULL...

> +      server_name[port_string - file->device->net->server] = 0;

s/0/'\0'/

> +    }
> +  else
> +    {
> +      port_number = HTTP_PORT;
> +      server_name = file->device->net->server;
> +    }
> +
> +  data->sock = grub_net_tcp_open (server_name,
> +           port_number, http_receive,
> +           http_err, NULL,
> +           file);
> +
> +  if (server_name != file->device->net->server)
> +    {
> +      grub_free(server_name);
> +    }

Please drop these curly brackets.

Daniel

