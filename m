Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cFmFC-0005YG-CF
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2016 13:19:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cFmF9-0005Y6-KO
	for grub-devel@gnu.org; Sat, 10 Dec 2016 13:19:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cFmF6-0002Jo-E9
	for grub-devel@gnu.org; Sat, 10 Dec 2016 13:19:31 -0500
Received: from mail-lf0-f68.google.com ([209.85.215.68]:35345)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cFmF6-0002Je-6b
	for grub-devel@gnu.org; Sat, 10 Dec 2016 13:19:28 -0500
Received: by mail-lf0-f68.google.com with SMTP id p100so2698496lfg.2
	for <grub-devel@gnu.org>; Sat, 10 Dec 2016 10:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=lKZnsnYC/QeIIif/NefW5zzkI4MXwhENXyD8gDb52O8=;
	b=FqmVPyYUHpJnX+4ZCArx3ak3Cf8+aYjofRbbhRX9zVNvI80x6TLXRrAAep3HOObN7N
	EK+BvTaBoFqanfahds1vRDT8+37FLgJ8IrzYZun5QdD69NKBd5BtjBsU2Y6XwmQ3UMQJ
	/XSR8L9lyLkdAKgEUvB+jF9Vp5+GvEcWHZXgZ4pTGVNAZ8nKoDCkAj/A3iyqzro+8PRr
	rGgqx7zWhcgzFMcf2Hl+r410wqZ5AiT0KRt/FZp9sQZUBSbkmjHhT6Zex2I0bIBdobDm
	qsFs4Q+dRnnWBR9x4PVBwsMWlwZkCm1zJ+EEmHIzsCRa2wSmZCUvIW6AovP60L4rgHMN
	8gQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=lKZnsnYC/QeIIif/NefW5zzkI4MXwhENXyD8gDb52O8=;
	b=X+gsXJWGFyA/3XcmmdAg1eVWKThlo1Cg5KSba4mhCjNlQWs0LlMN53sYY94V8ybaYC
	8yXhfyQlZ7dZ4dpW1VtExNa75fV+5wwB0TPO4JVUiZmcgwRNY6i9qZsmTAzAB1E4xkn6
	gl4wU/JNl/L8TjmWAJJRMC5pIfPEG34qHR9YZmmNCgE63PKB/bJXXxdoGob7R4TKHorx
	ZOcZNFZsEqnB1j1cEtLeanluXjYHAYuMnHqbmYn83rgR+KxNRzToe4z+rFNkzSt1Ti10
	3+g4Zm5RILSokwpRTYs31hUMeJBj8T1rY9tC4nyogpP2jzarwLQCYZOAU6LN8nrphkLB
	h2YA==
X-Gm-Message-State: AKaTC01jR7dQMzm5cQ2Q5BT0HckXl/YUrokAEVpzq1ROEmLYD39H3pxEs0GgRgo1NzX9qw==
X-Received: by 10.25.87.149 with SMTP id l143mr30478533lfb.61.1481393906827;
	Sat, 10 Dec 2016 10:18:26 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110]) by smtp.gmail.com with ESMTPSA id
	w67sm7285734lff.16.2016.12.10.10.18.26
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 10 Dec 2016 10:18:26 -0800 (PST)
Subject: Re: [PATCH V2 3/4] ofnet: free memory on module unload
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1480691405-15118-4-git-send-email-stanislav.kholmanskikh@oracle.com>
Cc: vasily.isaenko@oracle.com
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <150829c3-3493-a2b1-8891-1d49875f7451@gmail.com>
Date: Sat, 10 Dec 2016 21:18:25 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <1480691405-15118-4-git-send-email-stanislav.kholmanskikh@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.68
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
X-List-Received-Date: Sat, 10 Dec 2016 18:19:32 -0000

02.12.2016 18:10, Stanislav Kholmanskikh пишет:
> On module unload each of its network cards are unregistered,
> but corresponding memory areas are not freed.
> 
> This commit is to fix this situation.
> 
> Freeing the transmit buffer goes via a special function, since
> it is allocated via ofnet_alloc_netbuf().
> 
> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
> ---
>  grub-core/net/drivers/ieee1275/ofnet.c |   61 +++++++++++++++++++++++++++++++-
>  1 files changed, 60 insertions(+), 1 deletions(-)
> 
> diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
> index 25559c8..1f8ac9a 100644
> --- a/grub-core/net/drivers/ieee1275/ofnet.c
> +++ b/grub-core/net/drivers/ieee1275/ofnet.c
> @@ -331,6 +331,40 @@ grub_ieee1275_alloc_mem (grub_size_t len)
>      return (void *)args.result;
>  }
>  
> +/* Free memory allocated by alloc-mem */
> +static grub_err_t
> +grub_ieee1275_free_mem (void *addr, grub_size_t len)
> +{
> +  struct free_args
> +  {
> +    struct grub_ieee1275_common_hdr common;
> +    grub_ieee1275_cell_t method;
> +    grub_ieee1275_cell_t len;
> +    grub_ieee1275_cell_t addr;
> +    grub_ieee1275_cell_t catch;
> +  }
> +  args;
> +
> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CANNOT_INTERPRET))
> +    {
> +      grub_error (GRUB_ERR_UNKNOWN_COMMAND, N_("interpret is not supported"));
> +      return grub_errno;
> +    }
> +
> +  INIT_IEEE1275_COMMON (&args.common, "interpret", 3, 1);
> +  args.addr = (grub_ieee1275_cell_t)addr;
> +  args.len = len;
> +  args.method = (grub_ieee1275_cell_t) "free-mem";
> +
> +  if (IEEE1275_CALL_ENTRY_FN(&args) == -1 || args.catch)
> +    {
> +      grub_error (GRUB_ERR_INVALID_COMMAND, N_("free-mem failed"));
> +      return grub_errno;
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
>  static void *
>  ofnet_alloc_netbuf (grub_size_t len)
>  {
> @@ -340,6 +374,15 @@ ofnet_alloc_netbuf (grub_size_t len)
>      return grub_zalloc (len);
>  }
>  
> +static void
> +ofnet_free_netbuf (void *addr, grub_size_t len)
> +{
> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_VIRT_TO_REAL_BROKEN))
> +    grub_ieee1275_free_mem (addr, len);
> +  else
> +    grub_free (addr);
> +}
> +
>  static int
>  search_net_devices (struct grub_ieee1275_devalias *alias)
>  {
> @@ -494,9 +537,25 @@ GRUB_MOD_INIT(ofnet)
>  GRUB_MOD_FINI(ofnet)
>  {
>    struct grub_net_card *card, *next;
> +  struct grub_ofnetcard_data *ofdata;
>  
>    FOR_NET_CARDS_SAFE (card, next) 
>      if (card->driver && grub_strcmp (card->driver->name, "ofnet") == 0)
> -      grub_net_card_unregister (card);
> +      {
> +	grub_net_card_unregister (card);
> +	/*
> +	 * The fact that we are here means the card was successfully
> +	 * initialized in the past, so all the below pointers are valid,
> +	 * and we may free associated memory without checks.
> +	 */
> +	ofdata = (struct grub_ofnetcard_data *) card->data;
> +	grub_free (ofdata->path);
> +	grub_free (ofdata);
> +
> +	ofnet_free_netbuf (card->txbuf, card->txbufsize);
> +
> +	grub_free ((void *) card->name);
> +	grub_free (card);
> +      }

No, it's not safe to do. I plunged into it in efinet and reverted. We
may have dangling references to card left, so you cannot free it (at
least, please not at this point before release and not without prior
audit). See

commit cc699535e57e0d0f099090e64a63037c7834f104
Author: Andrei Borzenkov <arvidjaar@gmail.com>
Date:   Mon May 4 09:13:53 2015 +0300

    Revert "efinet: memory leak on module removal"


>    grub_ieee1275_net_config = 0;
>  }
> 


