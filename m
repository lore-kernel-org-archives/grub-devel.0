Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cFmPZ-0007of-9S
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2016 13:30:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32875)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cFmPW-0007mv-Ag
	for grub-devel@gnu.org; Sat, 10 Dec 2016 13:30:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cFmPT-00056G-67
	for grub-devel@gnu.org; Sat, 10 Dec 2016 13:30:14 -0500
Received: from mail-lf0-f66.google.com ([209.85.215.66]:33346)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cFmPS-00055v-Vp
	for grub-devel@gnu.org; Sat, 10 Dec 2016 13:30:11 -0500
Received: by mail-lf0-f66.google.com with SMTP id y21so2707044lfa.0
	for <grub-devel@gnu.org>; Sat, 10 Dec 2016 10:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=NVisDXZ7chX7x/RhlfJqPHRCdrmBec8WcG6WePYcBWY=;
	b=M28hJminFSN+XJR4Ey4U37j5CwwYOAhesuM5tbi7J+5COsUu5f1LLrophGEV0pUlN+
	m9jSmkMYw/k8wqh7DqkIq5ym6FVLH4S9+7joS637QGcyLY4m4hQk+qrmlALjqjHOMVS9
	RJt30klQzpAdHoC6AzyX26xofDk9cq9gQ6UDxEbCcu2Zyk7T2kwZDiUJt7bKAZHuLZf3
	W3Icn4ECHr9doWjeYQvrbr2EgbXOaVLUC44u2tpspa0xvuk1xL+HrLwCULGKF6OZlRXR
	B3SeKF2bY63UgRGuzgzSej4yL/NPMQ4HPBtSbDF8JgOCCx00rCtf0kVeSSTBVv8boeS2
	Hh1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=NVisDXZ7chX7x/RhlfJqPHRCdrmBec8WcG6WePYcBWY=;
	b=HpchkvtZr3gVa5Tq4geCaqOmuwdBDMuTUyjz8XXoOQbrMpmArFfLigd7ICAsiMPAX4
	3Emq3aKPmeiz+NleWVja62WzNzxMwZrSDBX/S+qaiZVX6FRTVKDt0/Kb8kmpvLH19fWJ
	wEwkDudtJgXx6nIAvoJm1mfiTRUhz9QwjdlFvwc2SdAOqLCPGbhmtKrE6HBTwZC+AAb5
	0jpN9HyCWuN6dnTgbFVs+4PNNekaXWCiELUzNK3ZMvZ3/bn3kW5rjSLvPl3oFlVlWbj3
	2NxZWXVKsDoaFWZ1Z9RyapiNbOgrzHJ169q2whc1sOHaLy/Bd2rzPPoDAVx2rn7i9pDK
	ku3Q==
X-Gm-Message-State: AKaTC020aEepsxDNAfO0qkYs2WrgJcQoprlbNRKJQwzR0LTBNehiWIPzeED7j3sxWUE0Og==
X-Received: by 10.46.7.9 with SMTP id 9mr30726011ljh.75.1481394549522;
	Sat, 10 Dec 2016 10:29:09 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-110.pppoe.spdop.ru.
	[109.252.90.110])
	by smtp.gmail.com with ESMTPSA id 34sm7458077lja.25.2016.12.10.10.29.08
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 10 Dec 2016 10:29:09 -0800 (PST)
Subject: Re: [PATCH V2 4/4] ofnet: implement the receive buffer
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1480691405-15118-5-git-send-email-stanislav.kholmanskikh@oracle.com>
Cc: vasily.isaenko@oracle.com
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <75eb18bf-ccd0-d3a3-ec3a-28f484e82dbc@gmail.com>
Date: Sat, 10 Dec 2016 21:29:08 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <1480691405-15118-5-git-send-email-stanislav.kholmanskikh@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.66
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
X-List-Received-Date: Sat, 10 Dec 2016 18:30:15 -0000

02.12.2016 18:10, Stanislav Kholmanskikh пишет:
> get_card_packet() from ofnet.c allocates a netbuff based on the device's MTU:
> 
>  nb = grub_netbuff_alloc (dev->mtu + 64 + 2);
> 
> In the case when the MTU is large, and the received packet is
> relatively small, this leads to allocation of significantly more memory,
> than it's required. An example could be transmission of TFTP packets
> with 0x400 blksize via a network card with 0x10000 MTU.
> 
> This patch implements a per-card receive buffer in a way similar to efinet.c,
> and makes get_card_packet() allocate a netbuff of the received data size.
> 
> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
> ---
>  grub-core/net/drivers/ieee1275/ofnet.c |   50 ++++++++++++++++++++++---------
>  1 files changed, 35 insertions(+), 15 deletions(-)
> 
> diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
> index 1f8ac9a..471b87b 100644
> --- a/grub-core/net/drivers/ieee1275/ofnet.c
> +++ b/grub-core/net/drivers/ieee1275/ofnet.c
> @@ -85,9 +85,18 @@ get_card_packet (struct grub_net_card *dev)
>    grub_uint64_t start_time;
>    struct grub_net_buff *nb;
>  
> -  nb = grub_netbuff_alloc (dev->mtu + 64 + 2);
> +  start_time = grub_get_time_ms ();
> +  do
> +    rc = grub_ieee1275_read (data->handle, dev->rcvbuf, dev->rcvbufsize, &actual);
> +  while ((actual <= 0 || rc < 0) && (grub_get_time_ms () - start_time < 200));
> +
> +  if (actual <= 0)
> +    return NULL;
> +
> +  nb = grub_netbuff_alloc (actual + 2);
>    if (!nb)
>      return NULL;
> +
>    /* Reserve 2 bytes so that 2 + 14/18 bytes of ethernet header is divisible
>       by 4. So that IP header is aligned on 4 bytes. */
>    if (grub_netbuff_reserve (nb, 2))
> @@ -96,17 +105,15 @@ get_card_packet (struct grub_net_card *dev)
>        return NULL;
>      }
>  
> -  start_time = grub_get_time_ms ();
> -  do
> -    rc = grub_ieee1275_read (data->handle, nb->data, dev->mtu + 64, &actual);
> -  while ((actual <= 0 || rc < 0) && (grub_get_time_ms () - start_time < 200));
> -  if (actual > 0)
> +  grub_memcpy (nb->data, dev->rcvbuf, actual);
> +
> +  if (grub_netbuff_put (nb, actual))
>      {
> -      grub_netbuff_put (nb, actual);
> -      return nb;
> +      grub_netbuff_free (nb);
> +      return NULL;
>      }
> -  grub_netbuff_free (nb);
> -  return NULL;
> +
> +  return nb;
>  }
>  
>  static struct grub_net_card_driver ofdriver =
> @@ -498,16 +505,21 @@ search_net_devices (struct grub_ieee1275_devalias *alias)
>    card->default_address = lla;
>  
>    card->txbufsize = ALIGN_UP (card->mtu, 64) + 256;
> +  card->rcvbufsize = ALIGN_UP (card->mtu, 64) + 256;
>  
>    card->txbuf = ofnet_alloc_netbuf (card->txbufsize);
>    if (!card->txbuf)
> +    goto fail_netbuf;
> +
> +  card->rcvbuf = ofnet_alloc_netbuf (card->rcvbufsize);
> +  if (!card->rcvbuf)
>      {
> -      grub_free (ofdata->path);
> -      grub_free (ofdata);
> -      grub_free (card);
> -      grub_print_error ();
> -      return 1;
> +      grub_error_push ();
> +      ofnet_free_netbuf(card->txbuf, card->txbufsize);
> +      grub_error_pop ();
> +      goto fail_netbuf;
>      }
> +  
>    card->driver = NULL;
>    card->data = ofdata;
>    card->flags = 0;
> @@ -519,6 +531,13 @@ search_net_devices (struct grub_ieee1275_devalias *alias)
>    card->driver = &ofdriver;
>    grub_net_card_register (card);
>    return 0;
> +
> +fail_netbuf:
> +  grub_free (ofdata->path);
> +  grub_free (ofdata);
> +  grub_free (card);
> +  grub_print_error ();
> +  return 1;
>  }
>  
>  static void
> @@ -553,6 +572,7 @@ GRUB_MOD_FINI(ofnet)
>  	grub_free (ofdata);
>  
>  	ofnet_free_netbuf (card->txbuf, card->txbufsize);
> +	ofnet_free_netbuf (card->rcvbuf, card->rcvbufsize);
>  
>  	grub_free ((void *) card->name);
>  	grub_free (card);
> 

See comment to 3/4. Otherwise OK from my side.

