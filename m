Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lN3bh-0003Yt-CJ
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2021 21:07:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lN3bf-0003Yg-Fo
 for grub-devel@gnu.org; Thu, 18 Mar 2021 21:07:15 -0400
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c]:51058)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lN3bZ-0002gD-QQ
 for grub-devel@gnu.org; Thu, 18 Mar 2021 21:07:15 -0400
Received: by mail-pj1-x102c.google.com with SMTP id gb6so3829123pjb.0
 for <grub-devel@gnu.org>; Thu, 18 Mar 2021 18:07:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=u4eWGvOe3yESrv5plFhm9IwkGLbvju0nQgNmLZM4jDo=;
 b=Je+u20KaOM55TQxkpaJOxAmN7BkYpIuRGo4ePvzHETBHmPx2JroW8Fn4uIQg+WoecB
 ET/epEQOaxd/SjemtJ0E99ac3wZhv4vPB7JnrxYrOG23B0iYeg//G6ZC8yOoFNEZadoG
 +a6DcRyt1T9UBiajxeYVdNXSS8OJipQzRl4qKWEb2TDI6OMihg2Uqtchz/NptHjMPXp5
 qzy5C+boAbefdT5u7d8B7Xu8TL3TXmD6UcMy4PwFZ+mL/F31Kdw1qMAb1vu1leFcpT/X
 nxI2DXm4NaIi2WNJGilDeDzIa/rw9qFASWTvad6hFvst82zMPBWsmZwdI9eleid1VOB9
 wbvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=u4eWGvOe3yESrv5plFhm9IwkGLbvju0nQgNmLZM4jDo=;
 b=K/wTdsfdleaT/malFoBGIIycq+2LIhm4keGccynzKRGXihLMGo0Yr/bU6a8d/viPbV
 x2WxWCceOAK466Uq5I0/GyHrOxmaF5rM3DPwB/1heJI965TpWTRnkIt0uajC26cEigR0
 jxff6r2BIDBEerKWxxrm91EqXQOjJwzlGM1PkxFhesJOoDsMuTLMXV5cpaKeeRUkUmoy
 K3DvRkkwLE+W1ACHWzDIMyKXxAKL8LoniSsfIgzIMoLevFH59tqg0CGDsLaAKjLvh7Vz
 KTKzW2MQHUtQEZcD+0rmicF5tKs1MnF26kTWlIanE7AoKAM+qpbEt3V4jq0+cZwac3k6
 84jw==
X-Gm-Message-State: AOAM531j1Js1aqwdR5aYSw06CKZj4vo4YNNkgDpn+q8kJMKRg3nkXy/3
 C1w5vSeKSly17hD6D8IRfUFGIw==
X-Google-Smtp-Source: ABdhPJzJwKmWZIw+SSJf2KXEbbKbpD57YzRfcCwbfO4Y0l5G/TF5PzSyH72wjn5qlTxPAtcoIdbZSA==
X-Received: by 2002:a17:902:8a91:b029:e6:3e11:b252 with SMTP id
 p17-20020a1709028a91b02900e63e11b252mr12149490plo.7.1616116027962; 
 Thu, 18 Mar 2021 18:07:07 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:2d8f:7736:b0ad:4a36])
 by smtp.gmail.com with ESMTPSA id 23sm3883707pge.0.2021.03.18.18.07.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Mar 2021 18:07:07 -0700 (PDT)
Date: Thu, 18 Mar 2021 20:06:58 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Rudolph <patrick.rudolph@9elements.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/7] grub-core/bus/usb: Parse SuperSpeed companion
 descriptors
Message-ID: <20210318200658.43ce7707@crass-HP-ZBook-15-G2>
In-Reply-To: <20201207074127.59286-2-patrick.rudolph@9elements.com>
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
 <20201207074127.59286-2-patrick.rudolph@9elements.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 19 Mar 2021 01:07:15 -0000

Hi Patrick,

I noticed some style issues while rebasing this code. Also this patch
series now looks like it'll need a touch up when rebasing on to the
release candidate (you might want to wait until the actual release
comes out to send the next version).

On Mon,  7 Dec 2020 08:41:21 +0100
Patrick Rudolph <patrick.rudolph@9elements.com> wrote:

> Parse the SS_ENDPOINT_COMPANION descriptor, which is only present on
> USB 3.0 capable devices and xHCI controllers. Make the descendp an
> array of pointers to the endpoint descriptor as it's no longer an
> continous array.
> 
> Signed-off-by: Patrick Rudolph <patrick.rudolph@9elements.com>
> ---
>  grub-core/bus/usb/serial/common.c |  2 +-
>  grub-core/bus/usb/usb.c           | 44
> +++++++++++++++++++------------ grub-core/bus/usb/usbhub.c        |
> 22 ++++++++++++---- grub-core/commands/usbtest.c      |  2 +-
>  grub-core/disk/usbms.c            |  2 +-
>  grub-core/term/usb_keyboard.c     |  2 +-
>  include/grub/usb.h                |  2 +-
>  include/grub/usbdesc.h            | 11 +++++++-
>  8 files changed, 59 insertions(+), 28 deletions(-)
> 
> diff --git a/grub-core/bus/usb/serial/common.c
> b/grub-core/bus/usb/serial/common.c index 8e94c7dc0..63e64cc0a 100644
> --- a/grub-core/bus/usb/serial/common.c
> +++ b/grub-core/bus/usb/serial/common.c
> @@ -72,7 +72,7 @@ grub_usbserial_attach (grub_usb_device_t usbdev,
> int configno, int interfno, for (j = 0; j < interf->endpointcnt; j++)
>      {
>        struct grub_usb_desc_endp *endp;
> -      endp = &usbdev->config[0].interf[interfno].descendp[j];
> +      endp = usbdev->config[0].interf[interfno].descendp[j];
>  
>        if ((endp->endp_addr & 128) && (endp->attrib & 3) == 2
>  	  && (in_endp == GRUB_USB_SERIAL_ENDPOINT_LAST_MATCHING
> diff --git a/grub-core/bus/usb/usb.c b/grub-core/bus/usb/usb.c
> index 8da5e4c74..6b32bbd93 100644
> --- a/grub-core/bus/usb/usb.c
> +++ b/grub-core/bus/usb/usb.c
> @@ -115,7 +115,7 @@ grub_usb_device_initialize (grub_usb_device_t dev)
>    struct grub_usb_desc_device *descdev;
>    struct grub_usb_desc_config config;
>    grub_usb_err_t err;
> -  int i;
> +  int i, j;
>  
>    /* First we have to read first 8 bytes only and determine
>     * max. size of packet */
> @@ -149,6 +149,7 @@ grub_usb_device_initialize (grub_usb_device_t dev)
>        int currif;
>        char *data;
>        struct grub_usb_desc *desc;
> +      struct grub_usb_desc_endp *endp;
>  
>        /* First just read the first 4 bytes of the configuration
>  	 descriptor, after that it is known how many bytes really
> have @@ -192,24 +193,27 @@ grub_usb_device_initialize
> (grub_usb_device_t dev) = (struct grub_usb_desc_if *) &data[pos];
>  	  pos += dev->config[i].interf[currif].descif->length;
>  
> +    dev->config[i].interf[currif].descendp = grub_malloc (
> +            dev->config[i].interf[currif].descif->endpointcnt *
> +            sizeof(struct grub_usb_desc_endp));
> +
> +    j = 0;
>  	  while (pos < config.totallen)
>              {
>                desc = (struct grub_usb_desc *)&data[pos];
> -              if (desc->type == GRUB_USB_DESCRIPTOR_ENDPOINT)
> -                break;
> -              if (!desc->length)
> -                {
> -                  err = GRUB_USB_ERR_BADDEVICE;
> -                  goto fail;
> -                }
> -              pos += desc->length;
> -            }
> -
> -	  /* Point to the first endpoint.  */
> -	  dev->config[i].interf[currif].descendp
> -	    = (struct grub_usb_desc_endp *) &data[pos];
> -	  pos += (sizeof (struct grub_usb_desc_endp)
> -		  *
> dev->config[i].interf[currif].descif->endpointcnt);
> +              if (desc->type == GRUB_USB_DESCRIPTOR_ENDPOINT) {
> +                endp = (struct grub_usb_desc_endp *) &data[pos];
> +                dev->config[i].interf[currif].descendp[j++] = endp;
> +                pos += desc->length;
> +              } else {

The above brackets don't follow GRUB convention. I haven't reviewed the
other patches, but there may be similar issues.

> +                if (!desc->length)
> +                  {
> +                    err = GRUB_USB_ERR_BADDEVICE;
> +                    goto fail;
> +                  }

They should be formatted like these.

> +                pos += desc->length;
> +             }
> +	  }
>  	}
>      }
>  
> @@ -217,8 +221,14 @@ grub_usb_device_initialize (grub_usb_device_t
> dev) 
>   fail:
>  
> -  for (i = 0; i < 8; i++)
> +  for (i = 0; i < 8; i++) {
> +    int currif;
> +
> +    for (currif = 0; currif < dev->config[i].descconf->numif;
> currif++)
> +      grub_free (dev->config[i].interf[currif].descendp);
> +
>      grub_free (dev->config[i].descconf);
> +  }

Ditto on the brackets. And many more, I think you get the idea.

>  
>    return err;
>  }
> diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c
> index a06cce302..136bf6ee4 100644
> --- a/grub-core/bus/usb/usbhub.c
> +++ b/grub-core/bus/usb/usbhub.c
> @@ -82,8 +82,14 @@ grub_usb_hub_add_dev (grub_usb_controller_t
> controller, if (i == GRUB_USBHUB_MAX_DEVICES)
>      {
>        grub_error (GRUB_ERR_IO, "can't assign address to USB device");
> -      for (i = 0; i < 8; i++)
> -        grub_free (dev->config[i].descconf);
> +      for (i = 0; i < 8; i++) {
> +	int currif;
> +
> +	for (currif = 0; currif < dev->config[i].descconf->numif;
> currif++)
> +	  grub_free (dev->config[i].interf[currif].descendp);
> +
> +	grub_free (dev->config[i].descconf);
> +      }
>        grub_free (dev);
>        return NULL;
>      }
> @@ -96,8 +102,14 @@ grub_usb_hub_add_dev (grub_usb_controller_t
> controller, i, 0, 0, NULL);
>    if (err)
>      {
> -      for (i = 0; i < 8; i++)
> -        grub_free (dev->config[i].descconf);
> +      for (i = 0; i < 8; i++) {
> +	int currif;
> +
> +	for (currif = 0; currif < dev->config[i].descconf->numif;
> currif++)
> +	  grub_free (dev->config[i].interf[currif].descendp);
> +
> +	grub_free (dev->config[i].descconf);
> +      }
>        grub_free (dev);
>        return NULL;
>      }
> @@ -176,7 +188,7 @@ grub_usb_add_hub (grub_usb_device_t dev)
>         i++)
>      {
>        struct grub_usb_desc_endp *endp = NULL;
> -      endp = &dev->config[0].interf[0].descendp[i];
> +      endp = dev->config[0].interf[0].descendp[i];
>  
>        if ((endp->endp_addr & 128) && grub_usb_get_ep_type(endp)
>  	  == GRUB_USB_EP_INTERRUPT)
> diff --git a/grub-core/commands/usbtest.c
> b/grub-core/commands/usbtest.c index 2c6d93fe6..55a657635 100644
> --- a/grub-core/commands/usbtest.c
> +++ b/grub-core/commands/usbtest.c
> @@ -185,7 +185,7 @@ usb_iterate (grub_usb_device_t dev, void *data
> __attribute__ ((unused))) for (j = 0; j < interf->endpointcnt; j++)
>  	{
>  	  struct grub_usb_desc_endp *endp;
> -	  endp = &dev->config[0].interf[i].descendp[j];
> +	  endp = dev->config[0].interf[i].descendp[j];
>  
>  	  grub_printf ("Endpoint #%d: %s, max packed size: %d,
> transfer type: %s, latency: %d\n", endp->endp_addr & 15,
> diff --git a/grub-core/disk/usbms.c b/grub-core/disk/usbms.c
> index 380ca4c4c..64e1be8ff 100644
> --- a/grub-core/disk/usbms.c
> +++ b/grub-core/disk/usbms.c
> @@ -184,7 +184,7 @@ grub_usbms_attach (grub_usb_device_t usbdev, int
> configno, int interfno) for (j = 0; j < interf->endpointcnt; j++)
>      {
>        struct grub_usb_desc_endp *endp;
> -      endp = &usbdev->config[0].interf[interfno].descendp[j];
> +      endp = usbdev->config[0].interf[interfno].descendp[j];
>  
>        if ((endp->endp_addr & 128) && (endp->attrib & 3) == 2)
>  	/* Bulk IN endpoint.  */
> diff --git a/grub-core/term/usb_keyboard.c
> b/grub-core/term/usb_keyboard.c index e67b8f785..d65e3474d 100644
> --- a/grub-core/term/usb_keyboard.c
> +++ b/grub-core/term/usb_keyboard.c
> @@ -175,7 +175,7 @@ grub_usb_keyboard_attach (grub_usb_device_t
> usbdev, int configno, int interfno) for (j = 0; j <
> usbdev->config[configno].interf[interfno].descif->endpointcnt; j++)
>      {
> -      endp = &usbdev->config[configno].interf[interfno].descendp[j];
> +      endp = usbdev->config[configno].interf[interfno].descendp[j];
>  
>        if ((endp->endp_addr & 128) && grub_usb_get_ep_type(endp)
>  	  == GRUB_USB_EP_INTERRUPT)
> diff --git a/include/grub/usb.h b/include/grub/usb.h
> index 512ae1dd0..0527a3e2b 100644
> --- a/include/grub/usb.h
> +++ b/include/grub/usb.h
> @@ -149,7 +149,7 @@ struct grub_usb_interface
>  {
>    struct grub_usb_desc_if *descif;
>  
> -  struct grub_usb_desc_endp *descendp;
> +  struct grub_usb_desc_endp **descendp;
>  
>    /* A driver is handling this interface. Do we need to support
> multiple drivers for single interface?
> diff --git a/include/grub/usbdesc.h b/include/grub/usbdesc.h
> index aac5ab05a..bb2ab2e27 100644
> --- a/include/grub/usbdesc.h
> +++ b/include/grub/usbdesc.h
> @@ -29,7 +29,8 @@ typedef enum {
>    GRUB_USB_DESCRIPTOR_INTERFACE,
>    GRUB_USB_DESCRIPTOR_ENDPOINT,
>    GRUB_USB_DESCRIPTOR_DEBUG = 10,
> -  GRUB_USB_DESCRIPTOR_HUB = 0x29
> +  GRUB_USB_DESCRIPTOR_HUB = 0x29,
> +  GRUB_USB_DESCRIPTOR_SS_ENDPOINT_COMPANION = 0x30
>  } grub_usb_descriptor_t;
>  
>  struct grub_usb_desc
> @@ -105,6 +106,14 @@ struct grub_usb_desc_endp
>    grub_uint8_t interval;
>  } GRUB_PACKED;
>  
> +struct grub_usb_desc_ssep {
> +  grub_uint8_t  length;
> +  grub_uint8_t  type;
> +  grub_uint8_t  maxburst;
> +  grub_uint8_t  attrib;
> +  grub_uint16_t interval;
> +} GRUB_PACKED;
> +
>  struct grub_usb_desc_str
>  {
>    grub_uint8_t length;

Cheers,
Glenn

