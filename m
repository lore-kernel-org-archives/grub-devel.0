Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mpZyi-00022o-IL
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2021 12:53:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55592)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mpZyd-00020b-VT
 for grub-devel@gnu.org; Tue, 23 Nov 2021 12:53:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41694)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mpZyb-000709-BE
 for grub-devel@gnu.org; Tue, 23 Nov 2021 12:53:07 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41872 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2121965AbhKWRwt (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Nov 2021 18:52:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Nov 2021 18:52:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 Andreas Schwab <schwab@linux-m68k.org>,
 GRUB development mailing list <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] efinet: correct closing of SNP protocol
Message-ID: <20211123175244.j3yoeecskfgfparn@tomti.i.net-space.pl>
References: <20211006083043.9313-1-heinrich.schuchardt@canonical.com>
 <20211006083043.9313-2-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211006083043.9313-2-heinrich.schuchardt@canonical.com>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Nov 2021 17:53:09 -0000

First of all, sorry for late reply but I am busy...

On Wed, Oct 06, 2021 at 10:30:42AM +0200, Heinrich Schuchardt wrote:
> In the context of the implementation of the EFI_LOAD_FILE2_PROTOCOL for
> the initial ramdisk it was observed that opening the SNP protocol failed.
> https://lists.gnu.org/archive/html/grub-devel/2021-10/msg00020.html
> This is due to an incorrect call to CloseProtocol().
>
> The first parameter of CloseProtocol() is the handle, not the interface.
>
> We call OpenProtocol() with ControllerHandle = NULL. Hence we must also
> call CloseProtcol with ControllerHandel = NULL.
>
> Each call of OpenProtocol() for the same network card handle is expected to
> return the same interface pointer. If we want to close the protocol which
> we opened non-exclusively when searching for a card, we have to do this
> before opening the protocol exclusively.
>
> As there is no guarantee that we successfully open the protocol add checks
> in the transmit and receive functions.
>
> Reported-by: Andreas Schwab <schwab@linux-m68k.org>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> ---
>  grub-core/net/drivers/efi/efinet.c | 32 ++++++++++++++++++++++--------
>  1 file changed, 24 insertions(+), 8 deletions(-)
>
> diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi/efinet.c
> index 5388f952b..3f2ff03f5 100644
> --- a/grub-core/net/drivers/efi/efinet.c
> +++ b/grub-core/net/drivers/efi/efinet.c
> @@ -39,6 +39,8 @@ send_card_buffer (struct grub_net_card *dev,
>    grub_uint64_t limit_time = grub_get_time_ms () + 4000;
>    void *txbuf;
>
> +  if (!net)

if (net == NULL)

> +    return grub_error (GRUB_ERR_IO, N_("couldn't send network packet"));

Could you display more specific error here?

>    if (dev->txbusy)
>      while (1)
>        {
> @@ -101,6 +103,9 @@ get_card_packet (struct grub_net_card *dev)
>    struct grub_net_buff *nb;
>    int i;
>
> +  if (!net)

if (net == NULL)

> +    return NULL;
> +
>    for (i = 0; i < 2; i++)
>      {
>        if (!dev->rcvbuf)
> @@ -148,11 +153,23 @@ open_card (struct grub_net_card *dev)
>  {
>    grub_efi_simple_network_t *net;
>
> -  /* Try to reopen SNP exlusively to close any active MNP protocol instance
> -     that may compete for packet polling
> +  if (dev->efi_net)

if (dev->efi_net != NULL)

... and please fix this in the other places in the patch(es) too...

> +    {
> +      efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
> +		  dev->efi_handle, &net_io_guid,
> +		  grub_efi_image_handle, 0);

s/0/NULL/

> +      dev->efi_net = NULL;
> +    }
> +  /*
> +   * Try to reopen SNP exlusively to close any active MNP protocol instance
> +   * that may compete for packet polling
>     */
>    net = grub_efi_open_protocol (dev->efi_handle, &net_io_guid,
>  				GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE);
> +  /* If exclusively fails, try non-exclusively. */
> +  if (!net)
> +      net = grub_efi_open_protocol (dev->efi_handle, &net_io_guid,
> +				    GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);

I am not convinced it is correct. Please take a look at send_card_buffer()...

46         st = efi_call_3 (net->get_status, net, 0, &txbuf);
47         if (st != GRUB_EFI_SUCCESS)
48           return grub_error (GRUB_ERR_IO,
49                              N_("couldn't send network packet"));
50         /*
51            Some buggy firmware could return an arbitrary address instead of the
52            txbuf address we trasmitted, so just check that txbuf is non NULL
53            for success.  This is ok because we open the SNP protocol in
54            exclusive mode so we know we're the only ones transmitting on this
    Here ---> ^^^^^^^^^
55            box and since we only transmit one packet at a time we know our
56            transmit was successfull.
57          */
58         if (txbuf)
59           {
60             dev->txbusy = 0;
61             break;
62           }

>    if (net)
>      {
>        if (net->mode->state == GRUB_EFI_NETWORK_STOPPED
> @@ -192,13 +209,12 @@ open_card (struct grub_net_card *dev)
>  	  efi_call_6 (net->receive_filters, net, filters, 0, 0, 0, NULL);
>  	}
>
> -      efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
> -		  dev->efi_net, &net_io_guid,
> -		  grub_efi_image_handle, dev->efi_handle);
>        dev->efi_net = net;
> +    } else {
> +      return grub_error (GRUB_ERR_NET_NO_CARD, "%s: can't open protocol",
> +			 dev->name);
>      }
>
> -  /* If it failed we just try to run as best as we can */
>    return GRUB_ERR_NONE;
>  }
>
> @@ -208,8 +224,8 @@ close_card (struct grub_net_card *dev)
>    efi_call_1 (dev->efi_net->shutdown, dev->efi_net);
>    efi_call_1 (dev->efi_net->stop, dev->efi_net);
>    efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
> -	      dev->efi_net, &net_io_guid,
> -	      grub_efi_image_handle, dev->efi_handle);
> +	      dev->efi_handle, &net_io_guid,
> +	      grub_efi_image_handle, 0);

s/0/NULL/

Daniel

