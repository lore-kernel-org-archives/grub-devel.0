Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZFXR-00062E-5u
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 05:22:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45545)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZFXO-0005y4-9E
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:22:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZFXM-0001ri-Q9
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:22:18 -0500
Received: from mail-ig0-x236.google.com ([2607:f8b0:4001:c05::236]:38024)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZFXM-0001rd-Ir
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:22:16 -0500
Received: by mail-ig0-x236.google.com with SMTP id y8so32826103igp.1
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 02:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=eYzwGH4L4fxfrw7kAlS3l5udE/Rfy5E+Oh3HQ+Hrq1M=;
	b=Zx1gYCeB1J1YhwKI/B49Y2dNh/ghn0HforTI5/m4O2bPesL/AMIzCiIWTJA0O676Ht
	iO0fplBWn/E3l+ZxaYAmTr0nxFjMVNiHzjCvpejnOlwfuxmHrqE40Mdk2nUNhQFXtCEQ
	hqK6+K0CZ9NMT6SvfP2y1vKlrepJ3ZXftdYBXQQ3b4J3DsEv7X56ygFSwhwDOp5CSMwX
	rEokuutC6LKIdrhhTturjBQXt6oBHNcM+c5gUWePlc53QGMTAhxBqGr+ihWT6tzSyXme
	TWB6IG08xVkNIFFCwldGqFPoCXSit9bA/K0y6K6uS525avbrbOyBBckKo6EXA3Zbtksc
	Wmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=eYzwGH4L4fxfrw7kAlS3l5udE/Rfy5E+Oh3HQ+Hrq1M=;
	b=V2PTiIczs3aaC/ZtDyaZkkG/vTZlbpYWUVbp+TYswpilmuiwr+sTYQ/4/iLOTggDqw
	BK0wDiMM5VNLObmTxKXx1K5ExnXEozLwkaLNsEmcSddvk7swdTFHupEfpgxh7FSmRn5X
	OFtV5R2pVMFjqIAr3+XTr5VeaaoyfKr+o96l44Q137TzcpKSzw/gwRBnpFyhGSZf8/ia
	/y2Roa3OOQXrttpKuc2UA1irtezXoIdQJiOhskunoJjragEIxkxT6FR++XiocrNatUj/
	0KdIFaIe/1nVYJy+uacCCKqI4gTgfmmf/gIU8nHSm2KHs1fyeEDtOAyvoDXWF/S2Mws5
	+NjA==
X-Gm-Message-State: AD7BkJIVHuKuyJ6sKEyn0y8Hai/+IwNtQZSdFtAbC3PJHPtM66JcnuNMDehojOnsJXaxOHEuxbNSQgYOIjxkSQ==
MIME-Version: 1.0
X-Received: by 10.50.55.71 with SMTP id q7mr1918402igp.27.1456482136106; Fri,
	26 Feb 2016 02:22:16 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Fri, 26 Feb 2016 02:22:16 -0800 (PST)
In-Reply-To: <1456341072-13356-1-git-send-email-jbacik@fb.com>
References: <1456341072-13356-1-git-send-email-jbacik@fb.com>
Date: Fri, 26 Feb 2016 13:22:16 +0300
Message-ID: <CAA91j0XWh9C7GxmBGWPRhNnWU4u4LRM_ooRcup+qMSxY=r0ENg@mail.gmail.com>
Subject: Re: [PATCH] dns: realloc address buffer after each packet
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Josef Bacik <jbacik@fb.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::236
Cc: Kernel Team <kernel-team@fb.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Feb 2016 10:22:19 -0000

On Wed, Feb 24, 2016 at 10:11 PM, Josef Bacik <jbacik@fb.com> wrote:
> Sometimes DNS responses come in slower than we poll for them which can lead us
> to process multiple DNS packets which overflows the addresses array.  So instead
> realloc the array each time to make sure we are accounting for any answers we
> currently have in the address array.  We also move the caching of the addresses
> outside of the recv hook so we can be sure to cache all the responses at once
> instead of one packet at a time.  Thanks,
>

This still does not address the problem that we stop waiting for
further packets as soon as we get any response, so we still depend on
delivery order to get correct record.

What about following

- send both A and AAAA query concurrently if requested
- keep track of both requests (i.e. have data.id[2] and data.addresses[2])
- reset request ID (or otherwise mark it as "received") as soon as we
got reply. Note that reply may contain no addresses - NXDOMAIN is
prerfectly valid - so condition should not be "got any record of type
A or AAAA" as it is now but rather simply "got reply to request with
id XX". This also allows us to implement negative caching at some
point :)
- return both A and AAAA results separately to grub_net_dns_lookup()
- combine them in grub_net_dns_lookup() depending on preference - i.e.
put either A or AAAA first in final result.

This seems to cover all issues so far - we do not wait too long, we
are guaranteed to get both A and AAAA if we request them and we return
them in proper order for further processing.

Do I miss something?

> Signed-off-by: Josef Bacik <jbacik@fb.com>
> ---
>  grub-core/net/dns.c | 65 ++++++++++++++++++++++++++++-------------------------
>  1 file changed, 34 insertions(+), 31 deletions(-)
>
> diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
> index 89741dd..d8258c6 100644
> --- a/grub-core/net/dns.c
> +++ b/grub-core/net/dns.c
> @@ -109,11 +109,10 @@ struct recv_data
>  {
>    grub_size_t *naddresses;
>    struct grub_net_network_level_address **addresses;
> -  int cache;
>    grub_uint16_t id;
> +  grub_uint32_t ttl;
>    int dns_err;
>    char *name;
> -  const char *oname;
>    int stop;
>  };
>
> @@ -230,6 +229,7 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
>            struct grub_net_buff *nb,
>            void *data_)
>  {
> +  struct grub_net_network_level_address *addresses;
>    struct dns_header *head;
>    struct recv_data *data = data_;
>    int i, j;
> @@ -276,14 +276,17 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
>        ptr++;
>        ptr += 4;
>      }
> -  *data->addresses = grub_malloc (sizeof ((*data->addresses)[0])
> -                                * grub_be_to_cpu16 (head->ancount));
> -  if (!*data->addresses)
> +  addresses = grub_realloc (*data->addresses,
> +                           sizeof ((*data->addresses)[0])
> +                           * (grub_be_to_cpu16 (head->ancount)
> +                              + *data->naddresses));
> +  if (!addresses)
>      {
>        grub_errno = GRUB_ERR_NONE;
>        grub_netbuff_free (nb);
>        return GRUB_ERR_NONE;
>      }
> +  *data->addresses = addresses;
>    reparse_ptr = ptr;
>   reparse:
>    for (i = 0, ptr = reparse_ptr; i < grub_be_to_cpu16 (head->ancount); i++)
> @@ -386,31 +389,6 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
>         }
>        ptr += length;
>      }
> -  if (ttl_all && *data->naddresses && data->cache)
> -    {
> -      int h;
> -      grub_dprintf ("dns", "caching for %d seconds\n", ttl_all);
> -      h = hash (data->oname);
> -      grub_free (dns_cache[h].name);
> -      dns_cache[h].name = 0;
> -      grub_free (dns_cache[h].addresses);
> -      dns_cache[h].addresses = 0;
> -      dns_cache[h].name = grub_strdup (data->oname);
> -      dns_cache[h].naddresses = *data->naddresses;
> -      dns_cache[h].addresses = grub_malloc (*data->naddresses
> -                                           * sizeof (dns_cache[h].addresses[0]));
> -      dns_cache[h].limit_time = grub_get_time_ms () + 1000 * ttl_all;
> -      if (!dns_cache[h].addresses || !dns_cache[h].name)
> -       {
> -         grub_free (dns_cache[h].name);
> -         dns_cache[h].name = 0;
> -         grub_free (dns_cache[h].addresses);
> -         dns_cache[h].addresses = 0;
> -       }
> -      grub_memcpy (dns_cache[h].addresses, *data->addresses,
> -                  *data->naddresses
> -                  * sizeof (dns_cache[h].addresses[0]));
> -    }
>    grub_netbuff_free (nb);
>    grub_free (redirect_save);
>    return GRUB_ERR_NONE;
> @@ -435,7 +413,7 @@ grub_net_dns_lookup (const char *name,
>    grub_uint8_t *qtypeptr;
>    grub_err_t err = GRUB_ERR_NONE;
>    struct recv_data data = {naddresses, addresses, cache,
> -                          grub_cpu_to_be16 (id++), 0, 0, name, 0};
> +                          grub_cpu_to_be16 (id++), ~0U, 0, 0};
>    grub_uint8_t *nbd;
>    grub_size_t try_server = 0;
>
> @@ -602,6 +580,31 @@ grub_net_dns_lookup (const char *name,
>
>    grub_free (sockets);
>
> +  if (data.ttl && *data.naddresses && cache)
> +    {
> +      int h;
> +      grub_dprintf ("dns", "caching for %d seconds\n", data.ttl);
> +      h = hash (name);
> +      grub_free (dns_cache[h].name);
> +      dns_cache[h].name = 0;
> +      grub_free (dns_cache[h].addresses);
> +      dns_cache[h].addresses = 0;
> +      dns_cache[h].name = grub_strdup (name);
> +      dns_cache[h].naddresses = *data.naddresses;
> +      dns_cache[h].addresses = grub_malloc (*data.naddresses
> +                                           * sizeof (dns_cache[h].addresses[0]));
> +      dns_cache[h].limit_time = grub_get_time_ms () + 1000 * data.ttl;
> +      if (!dns_cache[h].addresses || !dns_cache[h].name)
> +       {
> +         grub_free (dns_cache[h].name);
> +         dns_cache[h].name = 0;
> +         grub_free (dns_cache[h].addresses);
> +         dns_cache[h].addresses = 0;
> +       }
> +      grub_memcpy (dns_cache[h].addresses, *data.addresses,
> +                  *data.naddresses
> +                  * sizeof (dns_cache[h].addresses[0]));
> +    }
>    if (*data.naddresses)
>      return GRUB_ERR_NONE;
>    if (data.dns_err)
> --
> 2.5.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

