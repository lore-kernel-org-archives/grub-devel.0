Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atFxH-00073U-LI
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 10:51:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jerome.forissier@linaro.org>) id 1atAIt-0000wS-Br
	for grub-devel@gnu.org; Thu, 21 Apr 2016 04:49:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jerome.forissier@linaro.org>) id 1atAIq-0002Gt-MW
	for grub-devel@gnu.org; Thu, 21 Apr 2016 04:49:39 -0400
Received: from mail-yw0-x233.google.com ([2607:f8b0:4002:c05::233]:34011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jerome.forissier@linaro.org>) id 1atAIq-0002Go-Ee
	for grub-devel@gnu.org; Thu, 21 Apr 2016 04:49:36 -0400
Received: by mail-yw0-x233.google.com with SMTP id j74so72152327ywg.1
	for <grub-devel@gnu.org>; Thu, 21 Apr 2016 01:49:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=5BC4CdPE5V8Mczouy90nEvDc8UvrOV/mE6PGJtI6Erc=;
	b=PvbCS3dU0b+0Ya2/2eVt2xHzXTaEDzdkrdvUAK20RsYu6yoUqAAAM9agwdbzzG5r+L
	x6GjBmCaVu1B59WAjFR+krHG3Isi+7JadQQbxkizmNwn3+LzZLMvkSVhBbtks5SQkB2t
	kYYZdplfKyDGoW8pgyHS7THE7B3fAoY7eH/Mw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=5BC4CdPE5V8Mczouy90nEvDc8UvrOV/mE6PGJtI6Erc=;
	b=HegOXV1XzHKuaAGGmytpKDmWJOitGT6MBX+nrkDD2BlXgZtkZx/EXoclzN3w7vfM9f
	COT9p20vDXV1ZW0lypTdz9758q+LisRIZkaTutQp11hBuom56qBZg9YX2UqhBJTJqaZk
	psPWLEHCRTGH5O9QxNPYu17Rpz+pe3Jz9GF/DCA6HbbjYcDRjM01gfjnHyDRu3B0k35j
	rP/dnae/Il46l0n802/bPISx6yDNVBVhr+WLTwxtYI9XgnIY0L2rlNz9+om0AfMJTiG6
	iE9WUvhucTX4lC4XOd85DmHPUOov8qLZr80yKR+wyz4cVoKpVlvyK6vk8mjxZD+a7SwW
	8oDA==
X-Gm-Message-State: AOPr4FWgp2fNuiy7F//StM6mJlq+04PS4jcrmxxggA84RLo5MlIUDHyn9d5Q1euBALMXivJfkbhLCN9QFI2yOwQC
MIME-Version: 1.0
X-Received: by 10.37.117.67 with SMTP id q64mr7637200ybc.3.1461228575640; Thu,
	21 Apr 2016 01:49:35 -0700 (PDT)
Received: by 10.13.224.199 with HTTP; Thu, 21 Apr 2016 01:49:35 -0700 (PDT)
In-Reply-To: <KL1PR06MB1141BCF659FD7622D3542592896E0@KL1PR06MB1141.apcprd06.prod.outlook.com>
References: <KL1PR06MB1141BCF659FD7622D3542592896E0@KL1PR06MB1141.apcprd06.prod.outlook.com>
Date: Thu, 21 Apr 2016 10:49:35 +0200
Message-ID: <CA+c0gFG2QFC5TjeEOMQnEi1RwF+s86ua=qWWrwG-CH7BaK6f5w@mail.gmail.com>
Subject: Re: [PATCH] efinet: get bootstrap info from proxy offer packet
From: Jerome Forissier <jerome.forissier@linaro.org>
To: chen zhihui <chenzhihui244@msn.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	chenzhihui <chenzhihui4@huawei.com>
Content-Type: multipart/alternative; boundary=001a114bb36a2ffe480530faca50
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::233
X-Mailman-Approved-At: Thu, 21 Apr 2016 10:51:38 -0400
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
X-List-Received-Date: Thu, 21 Apr 2016 08:49:42 -0000

--001a114bb36a2ffe480530faca50
Content-Type: text/plain; charset=UTF-8

On Thu, Apr 21, 2016 at 10:36 AM, chen zhihui <chenzhihui244@msn.com> wrote:

> From: chenzhihui <chenzhihui244@msn.com>
>
> Bootstrap server ip address and boot file name maybe come from
> a separate proxy DHCP server, check the proxy_offer packet if
> failed with dhcp_ack packet.
>
> Signed-off-by: chenzhihui <chenzhihui4@huawei.com>
> Tested-by: Jerome Forissier <jerome.forissier@linaro.org>
> ---
>  grub-core/net/bootp.c              | 170
> ++++++++++++++++++++++++++++++++++++-
>  grub-core/net/drivers/efi/efinet.c |  23 ++++-
>  include/grub/net.h                 |  10 +++
>  3 files changed, 200 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index 4fdeac3..52f4051 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -186,7 +186,7 @@ grub_net_configure_by_dhcp_ack (const char *name,
>      }
>  #endif
>
> -  if (size > OFFSET_OF (boot_file, bp))
> +  if (size > OFFSET_OF (boot_file, bp) && bp->boot_file[0])
>      grub_env_set_net_property (name, "boot_file", bp->boot_file,
>                                 sizeof (bp->boot_file));
>    if (is_def)
> @@ -233,7 +233,7 @@ grub_net_configure_by_dhcp_ack (const char *name,
>         }
>      }
>
> -  if (size > OFFSET_OF (boot_file, bp) && path)
> +  if (size > OFFSET_OF (boot_file, bp) && bp->boot_file[0] && path)
>      {
>        *path = grub_strndup (bp->boot_file, sizeof (bp->boot_file));
>        grub_print_error ();
> @@ -263,6 +263,172 @@ grub_net_configure_by_dhcp_ack (const char *name,
>    return inter;
>  }
>
> +struct dhcp4_packet_option {
> +       grub_uint8_t code;
> +       grub_uint8_t length;
> +       grub_uint8_t data[0];
> +};
> +
> +/*
> + * Get specified option from DHCP extension data
> + *
> + * from PxeBcDhcp.c of UEFI
> + *
> + */
> +static struct dhcp4_packet_option *
> +dhcp_proxy_extension_option (const grub_uint8_t *buf,
> +               grub_size_t size,
> +               grub_uint8_t code)
> +{
> +       struct dhcp4_packet_option *option = (struct dhcp4_packet_option
> *)buf;
> +       grub_size_t offset = 0;
> +
> +       while (offset < size && option->code != GRUB_NET_BOOTP_END) {
> +               if (option->code == code)
> +                       return option;
> +
> +               if (option->code == GRUB_NET_BOOTP_PAD)
> +                       offset++;
> +               else
> +                       offset += option->length + 2;
> +
> +               option = (struct dhcp4_packet_option *)(buf + offset);
> +       }
> +
> +       return NULL;
> +}
> +
> +#define PXE_CLASS_ID "PXEClient"
> +
> +static int
> +proxy_offer_is_valid(const struct grub_net_bootp_packet *bp,
> +               grub_size_t size)
> +{
> +       const grub_uint8_t *buf;
> +       grub_uint32_t option_size;
> +       struct dhcp4_packet_option *option;
> +
> +       if (size <= OFFSET_OF (vendor, bp) + sizeof (grub_uint32_t))
> +               return 0;
> +
> +       if (bp->vendor[0] != GRUB_NET_BOOTP_RFC1048_MAGIC_0
> +                       || bp->vendor[1] != GRUB_NET_BOOTP_RFC1048_MAGIC_1
> +                       || bp->vendor[2] != GRUB_NET_BOOTP_RFC1048_MAGIC_2
> +                       || bp->vendor[3] != GRUB_NET_BOOTP_RFC1048_MAGIC_3)
> +               return 0;
> +
> +       buf = bp->vendor + sizeof (grub_uint32_t);
> +       option_size = size - OFFSET_OF(vendor, bp) - sizeof
> (grub_uint32_t);
> +       option = dhcp_proxy_extension_option(buf, option_size,
> GRUB_NET_DHCP_CLASS_ID);
> +       if (option == NULL)
> +               return 0;
> +
> +       if (option->length < grub_strlen(PXE_CLASS_ID))
> +               return 0;
> +
> +       if (grub_strncmp(option->data, PXE_CLASS_ID,
> grub_strlen(PXE_CLASS_ID)))
>

option->data needs to be cast to (char *) if the patch is applied on master.


> +               return 0;
> +
> +       return 1;
> +}
> +
> +void
> +grub_net_configure_by_proxy_offer (const struct grub_net_bootp_packet *bp,
> +                               grub_size_t size,
> +                               char **device,
> +                               char **path)
> +{
> +       const grub_uint8_t *buf = bp->vendor + sizeof (grub_uint32_t);
> +       grub_uint32_t option_size =
> +               size - OFFSET_OF(vendor, bp) - sizeof (grub_uint32_t);
> +       struct dhcp4_packet_option *option;
> +
> +       if (device == NULL)
> +               return;
> +
> +       if (!proxy_offer_is_valid(bp, size))
> +               return;
> +
> +       if (!*device && bp->server_ip)
> +       {
> +               *device = grub_xasprintf ("tftp,%d.%d.%d.%d",
> +                               ((grub_uint8_t *) &bp->server_ip)[0],
> +                               ((grub_uint8_t *) &bp->server_ip)[1],
> +                               ((grub_uint8_t *) &bp->server_ip)[2],
> +                               ((grub_uint8_t *) &bp->server_ip)[3]);
> +               grub_print_error ();
> +       }
> +
> +       option = dhcp_proxy_extension_option(buf,
> +                       option_size, GRUB_NET_DHCP_OVERLOAD);
> +
> +       if ((option == NULL || option->data[0] == 1) && !*device &&
> bp->server_name[0])
> +       {
> +               *device = grub_xasprintf ("tftp,%s", bp->server_name);
> +               grub_print_error ();
> +       }
> +
> +       if (!*device)
> +       {
> +               option = dhcp_proxy_extension_option(buf,
> +                               option_size, GRUB_NET_DHCP_SERVER_ID);
> +
> +               if (option) {
> +                       *device = grub_xasprintf("tftp,%d.%d.%d.%d",
> +                                       option->data[0],
> +                                       option->data[1],
> +                                       option->data[2],
> +                                       option->data[3]);
> +                       grub_print_error ();
> +               }
> +       }
> +
> +       if (*device && grub_net_default_server == NULL)
> +               grub_net_default_server = grub_strdup((*device) + 5);
> +
> +       if (path && !*path) {
> +               option = dhcp_proxy_extension_option(buf,
> +                               option_size, GRUB_NET_DHCP_OVERLOAD);
> +
> +               if (option == NULL || option->data[0] == 2)
> +               {
> +                       *path = grub_strndup (bp->boot_file, sizeof
> (bp->boot_file));
> +                       grub_print_error ();
> +
> +                       if (*path)
> +                       {
> +                               char *slash;
> +
> +                               slash = grub_strrchr (*path, '/');
> +                               if (slash)
> +                                       *slash = 0;
> +                               else
> +                                       **path = 0;
> +                       }
> +               }
> +               else
> +               {
> +                       option = dhcp_proxy_extension_option(buf,
> +                                       option_size,
> GRUB_NET_DHCP_BOOTFILE);
> +                       if (option) {
> +                               *path = grub_strndup (option->data,
> option->length);
>

Same here.


> +                               grub_print_error ();
> +
> +                               if (*path)
> +                               {
> +                                       char *slash;
> +
> +                                       slash = grub_strrchr (*path, '/');
> +                                       if (slash)
> +                                               *slash = 0;
> +                                       else
> +                                               **path = 0;
> +                               }
> +                       }
> +               }
> +       }
> +}
> +
>  void
>  grub_net_process_dhcp (struct grub_net_buff *nb,
>                        struct grub_net_card *card)
> diff --git a/grub-core/net/drivers/efi/efinet.c
> b/grub-core/net/drivers/efi/efinet.c
> index 5388f95..ef0ccd9 100644
> --- a/grub-core/net/drivers/efi/efinet.c
> +++ b/grub-core/net/drivers/efi/efinet.c
> @@ -338,6 +338,7 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, char
> **device,
>    FOR_NET_CARDS (card)
>    {
>      grub_efi_device_path_t *cdp;
> +       struct grub_net_network_level_interface *inter;
>      struct grub_efi_pxe *pxe;
>      struct grub_efi_pxe_mode *pxe_mode;
>      if (card->driver != &efidriver)
> @@ -378,11 +379,31 @@ grub_efi_net_config_real (grub_efi_handle_t hnd,
> char **device,
>      if (! pxe)
>        continue;
>      pxe_mode = pxe->mode;
> -    grub_net_configure_by_dhcp_ack (card->name, card, 0,
> +    inter = grub_net_configure_by_dhcp_ack (card->name, card, 0,
>                                     (struct grub_net_bootp_packet *)
>                                     &pxe_mode->dhcp_ack,
>                                     sizeof (pxe_mode->dhcp_ack),
>                                     1, device, path);
> +
> +       /*
> +        * Bootstrap server ip address and file name maybe
> +        * come from a separate proxy DHCP server,
> +        * so check the proxy_offer DHCP packet
> +        *
> +        */
> +       if (inter && *path == NULL) {
> +               if (*device) {
> +                       grub_free(*device);
> +                       *device = NULL;
> +               }
> +
> +               grub_net_configure_by_proxy_offer(
> +                               (struct grub_net_bootp_packet
> *)&pxe_mode->proxy_offer,
> +                               sizeof (pxe_mode->proxy_offer),
> +                               device,
> +                               path);
> +       }
> +
>      return;
>    }
>  }
> diff --git a/include/grub/net.h b/include/grub/net.h
> index b62643a..f107a23 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -433,6 +433,10 @@ enum
>      GRUB_NET_BOOTP_DOMAIN = 0x0f,
>      GRUB_NET_BOOTP_ROOT_PATH = 0x11,
>      GRUB_NET_BOOTP_EXTENSIONS_PATH = 0x12,
> +       GRUB_NET_DHCP_OVERLOAD = 0x34,
> +       GRUB_NET_DHCP_SERVER_ID = 0x36,
> +       GRUB_NET_DHCP_CLASS_ID = 0x3c,
> +       GRUB_NET_DHCP_BOOTFILE = 0x43,
>      GRUB_NET_BOOTP_END = 0xff
>    };
>
> @@ -444,6 +448,12 @@ grub_net_configure_by_dhcp_ack (const char *name,
>                                 grub_size_t size,
>                                 int is_def, char **device, char **path);
>
> +void
> +grub_net_configure_by_proxy_offer (const struct grub_net_bootp_packet *bp,
> +                               grub_size_t size,
> +                               char **device,
> +                               char **path);
> +
>  grub_err_t
>  grub_net_add_ipv4_local (struct grub_net_network_level_interface *inf,
>                          int mask);
> --
> 1.9.1
>
>
Thanks,
-- 
Jerome

--001a114bb36a2ffe480530faca50
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

PGRpdiBkaXI9Imx0ciI+PGJyPjxkaXYgY2xhc3M9ImdtYWlsX2V4dHJhIj48YnI+PGRpdiBjbGFz
cz0iZ21haWxfcXVvdGUiPk9uIFRodSwgQXByIDIxLCAyMDE2IGF0IDEwOjM2IEFNLCBjaGVuIHpo
aWh1aSA8c3BhbiBkaXI9Imx0ciI+Jmx0OzxhIGhyZWY9Im1haWx0bzpjaGVuemhpaHVpMjQ0QG1z
bi5jb20iIHRhcmdldD0iX2JsYW5rIj5jaGVuemhpaHVpMjQ0QG1zbi5jb208L2E+Jmd0Ozwvc3Bh
bj4gd3JvdGU6PGJyPjxibG9ja3F1b3RlIGNsYXNzPSJnbWFpbF9xdW90ZSIgc3R5bGU9Im1hcmdp
bjowcHggMHB4IDBweCAwLjhleDtib3JkZXItbGVmdC13aWR0aDoxcHg7Ym9yZGVyLWxlZnQtY29s
b3I6cmdiKDIwNCwyMDQsMjA0KTtib3JkZXItbGVmdC1zdHlsZTpzb2xpZDtwYWRkaW5nLWxlZnQ6
MWV4Ij5Gcm9tOiBjaGVuemhpaHVpICZsdDs8YSBocmVmPSJtYWlsdG86Y2hlbnpoaWh1aTI0NEBt
c24uY29tIj5jaGVuemhpaHVpMjQ0QG1zbi5jb208L2E+Jmd0Ozxicj4NCjxicj4NCkJvb3RzdHJh
cCBzZXJ2ZXIgaXAgYWRkcmVzcyBhbmQgYm9vdCBmaWxlIG5hbWUgbWF5YmUgY29tZSBmcm9tPGJy
Pg0KYSBzZXBhcmF0ZSBwcm94eSBESENQIHNlcnZlciwgY2hlY2sgdGhlIHByb3h5X29mZmVyIHBh
Y2tldCBpZjxicj4NCmZhaWxlZCB3aXRoIGRoY3BfYWNrIHBhY2tldC48YnI+DQo8YnI+DQpTaWdu
ZWQtb2ZmLWJ5OiBjaGVuemhpaHVpICZsdDs8YSBocmVmPSJtYWlsdG86Y2hlbnpoaWh1aTRAaHVh
d2VpLmNvbSI+Y2hlbnpoaWh1aTRAaHVhd2VpLmNvbTwvYT4mZ3Q7PGJyPg0KVGVzdGVkLWJ5OiBK
ZXJvbWUgRm9yaXNzaWVyICZsdDs8YSBocmVmPSJtYWlsdG86amVyb21lLmZvcmlzc2llckBsaW5h
cm8ub3JnIj5qZXJvbWUuZm9yaXNzaWVyQGxpbmFyby5vcmc8L2E+Jmd0Ozxicj4NCi0tLTxicj4N
CsKgZ3J1Yi1jb3JlL25ldC9ib290cC5jwqAgwqAgwqAgwqAgwqAgwqAgwqAgfCAxNzAgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLTxicj4NCsKgZ3J1Yi1jb3JlL25ldC9kcml2
ZXJzL2VmaS9lZmluZXQuYyB8wqAgMjMgKysrKy08YnI+DQrCoGluY2x1ZGUvZ3J1Yi9uZXQuaMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgfMKgIDEwICsrKzxicj4NCsKgMyBmaWxlcyBjaGFuZ2Vk
LCAyMDAgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSk8YnI+DQo8YnI+DQpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL25ldC9ib290cC5jIGIvZ3J1Yi1jb3JlL25ldC9ib290cC5jPGJyPg0KaW5k
ZXggNGZkZWFjMy4uNTJmNDA1MSAxMDA2NDQ8YnI+DQotLS0gYS9ncnViLWNvcmUvbmV0L2Jvb3Rw
LmM8YnI+DQorKysgYi9ncnViLWNvcmUvbmV0L2Jvb3RwLmM8YnI+DQpAQCAtMTg2LDcgKzE4Niw3
IEBAIGdydWJfbmV0X2NvbmZpZ3VyZV9ieV9kaGNwX2FjayAoY29uc3QgY2hhciAqbmFtZSw8YnI+
DQrCoCDCoCDCoH08YnI+DQrCoCNlbmRpZjxicj4NCjxicj4NCi3CoCBpZiAoc2l6ZSAmZ3Q7IE9G
RlNFVF9PRiAoYm9vdF9maWxlLCBicCkpPGJyPg0KK8KgIGlmIChzaXplICZndDsgT0ZGU0VUX09G
IChib290X2ZpbGUsIGJwKSAmYW1wOyZhbXA7IGJwLSZndDtib290X2ZpbGVbMF0pPGJyPg0KwqAg
wqAgwqBncnViX2Vudl9zZXRfbmV0X3Byb3BlcnR5IChuYW1lLCAmcXVvdDtib290X2ZpbGUmcXVv
dDssIGJwLSZndDtib290X2ZpbGUsPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgc2l6ZW9mIChicC0mZ3Q7Ym9vdF9maWxlKSk7PGJyPg0KwqAgwqBp
ZiAoaXNfZGVmKTxicj4NCkBAIC0yMzMsNyArMjMzLDcgQEAgZ3J1Yl9uZXRfY29uZmlndXJlX2J5
X2RoY3BfYWNrIChjb25zdCBjaGFyICpuYW1lLDxicj4NCsKgIMKgIMKgIMKgIH08YnI+DQrCoCDC
oCDCoH08YnI+DQo8YnI+DQotwqAgaWYgKHNpemUgJmd0OyBPRkZTRVRfT0YgKGJvb3RfZmlsZSwg
YnApICZhbXA7JmFtcDsgcGF0aCk8YnI+DQorwqAgaWYgKHNpemUgJmd0OyBPRkZTRVRfT0YgKGJv
b3RfZmlsZSwgYnApICZhbXA7JmFtcDsgYnAtJmd0O2Jvb3RfZmlsZVswXSAmYW1wOyZhbXA7IHBh
dGgpPGJyPg0KwqAgwqAgwqB7PGJyPg0KwqAgwqAgwqAgwqAqcGF0aCA9IGdydWJfc3RybmR1cCAo
YnAtJmd0O2Jvb3RfZmlsZSwgc2l6ZW9mIChicC0mZ3Q7Ym9vdF9maWxlKSk7PGJyPg0KwqAgwqAg
wqAgwqBncnViX3ByaW50X2Vycm9yICgpOzxicj4NCkBAIC0yNjMsNiArMjYzLDE3MiBAQCBncnVi
X25ldF9jb25maWd1cmVfYnlfZGhjcF9hY2sgKGNvbnN0IGNoYXIgKm5hbWUsPGJyPg0KwqAgwqBy
ZXR1cm4gaW50ZXI7PGJyPg0KwqB9PGJyPg0KPGJyPg0KK3N0cnVjdCBkaGNwNF9wYWNrZXRfb3B0
aW9uIHs8YnI+DQorwqAgwqAgwqAgwqBncnViX3VpbnQ4X3QgY29kZTs8YnI+DQorwqAgwqAgwqAg
wqBncnViX3VpbnQ4X3QgbGVuZ3RoOzxicj4NCivCoCDCoCDCoCDCoGdydWJfdWludDhfdCBkYXRh
WzBdOzxicj4NCit9Ozxicj4NCis8YnI+DQorLyo8YnI+DQorICogR2V0IHNwZWNpZmllZCBvcHRp
b24gZnJvbSBESENQIGV4dGVuc2lvbiBkYXRhPGJyPg0KKyAqPGJyPg0KKyAqIGZyb20gUHhlQmNE
aGNwLmMgb2YgVUVGSTxicj4NCisgKjxicj4NCisgKi88YnI+DQorc3RhdGljIHN0cnVjdCBkaGNw
NF9wYWNrZXRfb3B0aW9uICo8YnI+DQorZGhjcF9wcm94eV9leHRlbnNpb25fb3B0aW9uIChjb25z
dCBncnViX3VpbnQ4X3QgKmJ1Ziw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX3Np
emVfdCBzaXplLDxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGdydWJfdWludDhfdCBjb2Rl
KTxicj4NCit7PGJyPg0KK8KgIMKgIMKgIMKgc3RydWN0IGRoY3A0X3BhY2tldF9vcHRpb24gKm9w
dGlvbiA9IChzdHJ1Y3QgZGhjcDRfcGFja2V0X29wdGlvbiAqKWJ1Zjs8YnI+DQorwqAgwqAgwqAg
wqBncnViX3NpemVfdCBvZmZzZXQgPSAwOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqB3aGlsZSAo
b2Zmc2V0ICZsdDsgc2l6ZSAmYW1wOyZhbXA7IG9wdGlvbi0mZ3Q7Y29kZSAhPSBHUlVCX05FVF9C
T09UUF9FTkQpIHs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAob3B0aW9uLSZndDtj
b2RlID09IGNvZGUpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcmV0
dXJuIG9wdGlvbjs8YnI+DQorPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYgKG9wdGlv
bi0mZ3Q7Y29kZSA9PSBHUlVCX05FVF9CT09UUF9QQUQpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgb2Zmc2V0Kys7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
ZWxzZTxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoG9mZnNldCArPSBv
cHRpb24tJmd0O2xlbmd0aCArIDI7PGJyPg0KKzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oG9wdGlvbiA9IChzdHJ1Y3QgZGhjcDRfcGFja2V0X29wdGlvbiAqKShidWYgKyBvZmZzZXQpOzxi
cj4NCivCoCDCoCDCoCDCoH08YnI+DQorPGJyPg0KK8KgIMKgIMKgIMKgcmV0dXJuIE5VTEw7PGJy
Pg0KK308YnI+DQorPGJyPg0KKyNkZWZpbmUgUFhFX0NMQVNTX0lEICZxdW90O1BYRUNsaWVudCZx
dW90Ozxicj4NCis8YnI+DQorc3RhdGljIGludDxicj4NCitwcm94eV9vZmZlcl9pc192YWxpZChj
b25zdCBzdHJ1Y3QgZ3J1Yl9uZXRfYm9vdHBfcGFja2V0ICpicCw8YnI+DQorwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqBncnViX3NpemVfdCBzaXplKTxicj4NCit7PGJyPg0KK8KgIMKgIMKgIMKgY29u
c3QgZ3J1Yl91aW50OF90ICpidWY7PGJyPg0KK8KgIMKgIMKgIMKgZ3J1Yl91aW50MzJfdCBvcHRp
b25fc2l6ZTs8YnI+DQorwqAgwqAgwqAgwqBzdHJ1Y3QgZGhjcDRfcGFja2V0X29wdGlvbiAqb3B0
aW9uOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqBpZiAoc2l6ZSAmbHQ7PSBPRkZTRVRfT0YgKHZl
bmRvciwgYnApICsgc2l6ZW9mIChncnViX3VpbnQzMl90KSk8YnI+DQorwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqByZXR1cm4gMDs8YnI+DQorPGJyPg0KK8KgIMKgIMKgIMKgaWYgKGJwLSZndDt2ZW5k
b3JbMF0gIT0gR1JVQl9ORVRfQk9PVFBfUkZDMTA0OF9NQUdJQ18wPGJyPg0KK8KgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgfHwgYnAtJmd0O3ZlbmRvclsxXSAhPSBHUlVCX05FVF9C
T09UUF9SRkMxMDQ4X01BR0lDXzE8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqB8fCBicC0mZ3Q7dmVuZG9yWzJdICE9IEdSVUJfTkVUX0JPT1RQX1JGQzEwNDhfTUFHSUNf
Mjxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHx8IGJwLSZndDt2ZW5k
b3JbM10gIT0gR1JVQl9ORVRfQk9PVFBfUkZDMTA0OF9NQUdJQ18zKTxicj4NCivCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoHJldHVybiAwOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqBidWYgPSBicC0m
Z3Q7dmVuZG9yICsgc2l6ZW9mIChncnViX3VpbnQzMl90KTs8YnI+DQorwqAgwqAgwqAgwqBvcHRp
b25fc2l6ZSA9IHNpemUgLSBPRkZTRVRfT0YodmVuZG9yLCBicCkgLSBzaXplb2YgKGdydWJfdWlu
dDMyX3QpOzxicj4NCivCoCDCoCDCoCDCoG9wdGlvbiA9IGRoY3BfcHJveHlfZXh0ZW5zaW9uX29w
dGlvbihidWYsIG9wdGlvbl9zaXplLCBHUlVCX05FVF9ESENQX0NMQVNTX0lEKTs8YnI+DQorwqAg
wqAgwqAgwqBpZiAob3B0aW9uID09IE5VTEwpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
cmV0dXJuIDA7PGJyPg0KKzxicj4NCivCoCDCoCDCoCDCoGlmIChvcHRpb24tJmd0O2xlbmd0aCAm
bHQ7IGdydWJfc3RybGVuKFBYRV9DTEFTU19JRCkpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgcmV0dXJuIDA7PGJyPg0KKzxicj4NCivCoCDCoCDCoCDCoGlmIChncnViX3N0cm5jbXAob3B0
aW9uLSZndDtkYXRhLCBQWEVfQ0xBU1NfSUQsIGdydWJfc3RybGVuKFBYRV9DTEFTU19JRCkpKTxi
cj48L2Jsb2NrcXVvdGU+PGRpdj48YnI+PC9kaXY+PGRpdj5vcHRpb24tJmd0O2RhdGEgbmVlZHMg
dG8gYmUgY2FzdCB0byAoY2hhciAqKSBpZiB0aGUgcGF0Y2ggaXMgYXBwbGllZCBvbiBtYXN0ZXIu
PC9kaXY+PGRpdj7CoDwvZGl2PjxibG9ja3F1b3RlIGNsYXNzPSJnbWFpbF9xdW90ZSIgc3R5bGU9
Im1hcmdpbjowcHggMHB4IDBweCAwLjhleDtib3JkZXItbGVmdC13aWR0aDoxcHg7Ym9yZGVyLWxl
ZnQtY29sb3I6cmdiKDIwNCwyMDQsMjA0KTtib3JkZXItbGVmdC1zdHlsZTpzb2xpZDtwYWRkaW5n
LWxlZnQ6MWV4Ij4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHJldHVybiAwOzxicj4NCis8YnI+
DQorwqAgwqAgwqAgwqByZXR1cm4gMTs8YnI+DQorfTxicj4NCis8YnI+DQordm9pZDxicj4NCitn
cnViX25ldF9jb25maWd1cmVfYnlfcHJveHlfb2ZmZXIgKGNvbnN0IHN0cnVjdCBncnViX25ldF9i
b290cF9wYWNrZXQgKmJwLDxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoGdydWJfc2l6ZV90IHNpemUsPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgY2hhciAqKmRldmljZSw8YnI+DQorwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBjaGFyICoqcGF0aCk8YnI+DQor
ezxicj4NCivCoCDCoCDCoCDCoGNvbnN0IGdydWJfdWludDhfdCAqYnVmID0gYnAtJmd0O3ZlbmRv
ciArIHNpemVvZiAoZ3J1Yl91aW50MzJfdCk7PGJyPg0KK8KgIMKgIMKgIMKgZ3J1Yl91aW50MzJf
dCBvcHRpb25fc2l6ZSA9PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgc2l6ZSAtIE9GRlNF
VF9PRih2ZW5kb3IsIGJwKSAtIHNpemVvZiAoZ3J1Yl91aW50MzJfdCk7PGJyPg0KK8KgIMKgIMKg
IMKgc3RydWN0IGRoY3A0X3BhY2tldF9vcHRpb24gKm9wdGlvbjs8YnI+DQorPGJyPg0KK8KgIMKg
IMKgIMKgaWYgKGRldmljZSA9PSBOVUxMKTxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHJl
dHVybjs8YnI+DQorPGJyPg0KK8KgIMKgIMKgIMKgaWYgKCFwcm94eV9vZmZlcl9pc192YWxpZChi
cCwgc2l6ZSkpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcmV0dXJuOzxicj4NCis8YnI+
DQorwqAgwqAgwqAgwqBpZiAoISpkZXZpY2UgJmFtcDsmYW1wOyBicC0mZ3Q7c2VydmVyX2lwKTxi
cj4NCivCoCDCoCDCoCDCoHs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAqZGV2aWNlID0g
Z3J1Yl94YXNwcmludGYgKCZxdW90O3RmdHAsJWQuJWQuJWQuJWQmcXVvdDssPGJyPg0KK8KgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgKChncnViX3VpbnQ4X3Qg
KikgJmFtcDticC0mZ3Q7c2VydmVyX2lwKVswXSw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAoKGdydWJfdWludDhfdCAqKSAmYW1wO2JwLSZndDtz
ZXJ2ZXJfaXApWzFdLDxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCgoZ3J1Yl91aW50OF90ICopICZhbXA7YnAtJmd0O3NlcnZlcl9pcClbMl0sPGJy
Pg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgKChncnVi
X3VpbnQ4X3QgKikgJmFtcDticC0mZ3Q7c2VydmVyX2lwKVszXSk7PGJyPg0KK8KgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgZ3J1Yl9wcmludF9lcnJvciAoKTs8YnI+DQorwqAgwqAgwqAgwqB9PGJyPg0K
Kzxicj4NCivCoCDCoCDCoCDCoG9wdGlvbiA9IGRoY3BfcHJveHlfZXh0ZW5zaW9uX29wdGlvbihi
dWYsPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgb3B0aW9uX3NpemUs
IEdSVUJfTkVUX0RIQ1BfT1ZFUkxPQUQpOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqBpZiAoKG9w
dGlvbiA9PSBOVUxMIHx8IG9wdGlvbi0mZ3Q7ZGF0YVswXSA9PSAxKSAmYW1wOyZhbXA7ICEqZGV2
aWNlICZhbXA7JmFtcDsgYnAtJmd0O3NlcnZlcl9uYW1lWzBdKTxicj4NCivCoCDCoCDCoCDCoHs8
YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAqZGV2aWNlID0gZ3J1Yl94YXNwcmludGYgKCZx
dW90O3RmdHAsJXMmcXVvdDssIGJwLSZndDtzZXJ2ZXJfbmFtZSk7PGJyPg0KK8KgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgZ3J1Yl9wcmludF9lcnJvciAoKTs8YnI+DQorwqAgwqAgwqAgwqB9PGJyPg0K
Kzxicj4NCivCoCDCoCDCoCDCoGlmICghKmRldmljZSk8YnI+DQorwqAgwqAgwqAgwqB7PGJyPg0K
K8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgb3B0aW9uID0gZGhjcF9wcm94eV9leHRlbnNpb25fb3B0
aW9uKGJ1Ziw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqBvcHRpb25fc2l6ZSwgR1JVQl9ORVRfREhDUF9TRVJWRVJfSUQpOzxicj4NCis8YnI+DQor
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAob3B0aW9uKSB7PGJyPg0KK8KgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgKmRldmljZSA9IGdydWJfeGFzcHJpbnRmKCZxdW90O3RmdHAs
JWQuJWQuJWQuJWQmcXVvdDssPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgb3B0aW9uLSZndDtkYXRhWzBdLDxicj4NCivCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoG9w
dGlvbi0mZ3Q7ZGF0YVsxXSw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBvcHRpb24tJmd0O2RhdGFbMl0sPGJyPg0KK8KgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgb3B0
aW9uLSZndDtkYXRhWzNdKTs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX3ByaW50X2Vycm9yICgpOzxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoH08YnI+
DQorwqAgwqAgwqAgwqB9PGJyPg0KKzxicj4NCivCoCDCoCDCoCDCoGlmICgqZGV2aWNlICZhbXA7
JmFtcDsgZ3J1Yl9uZXRfZGVmYXVsdF9zZXJ2ZXIgPT0gTlVMTCk8YnI+DQorwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqBncnViX25ldF9kZWZhdWx0X3NlcnZlciA9IGdydWJfc3RyZHVwKCgqZGV2aWNl
KSArIDUpOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqBpZiAocGF0aCAmYW1wOyZhbXA7ICEqcGF0
aCkgezxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoG9wdGlvbiA9IGRoY3BfcHJveHlfZXh0
ZW5zaW9uX29wdGlvbihidWYsPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgb3B0aW9uX3NpemUsIEdSVUJfTkVUX0RIQ1BfT1ZFUkxPQUQpOzxicj4N
Cis8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAob3B0aW9uID09IE5VTEwgfHwgb3B0
aW9uLSZndDtkYXRhWzBdID09IDIpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgezxicj4N
CivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCpwYXRoID0gZ3J1Yl9zdHJuZHVw
IChicC0mZ3Q7Ym9vdF9maWxlLCBzaXplb2YgKGJwLSZndDtib290X2ZpbGUpKTs8YnI+DQorwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX3ByaW50X2Vycm9yICgpOzxicj4N
Cis8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoKnBhdGgpPGJy
Pg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgezxicj4NCivCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGNoYXIgKnNsYXNoOzxicj4NCis8
YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBzbGFz
aCA9IGdydWJfc3RycmNociAoKnBhdGgsICYjMzk7LyYjMzk7KTs8YnI+DQorwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoc2xhc2gpPGJyPg0KK8KgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgKnNs
YXNoID0gMDs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqBlbHNlPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgKipwYXRoID0gMDs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqB9PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgfTxicj4NCivCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoGVsc2U8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqB7PGJy
Pg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgb3B0aW9uID0gZGhjcF9wcm94
eV9leHRlbnNpb25fb3B0aW9uKGJ1Ziw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBvcHRpb25fc2l6ZSwgR1JVQl9ORVRfREhD
UF9CT09URklMRSk7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgaWYg
KG9wdGlvbikgezxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCpwYXRoID0gZ3J1Yl9zdHJuZHVwIChvcHRpb24tJmd0O2RhdGEsIG9wdGlvbi0mZ3Q7
bGVuZ3RoKTs8YnI+PC9ibG9ja3F1b3RlPjxkaXY+PGJyPjwvZGl2PjxkaXY+U2FtZSBoZXJlLjwv
ZGl2PjxkaXY+wqA8L2Rpdj48YmxvY2txdW90ZSBjbGFzcz0iZ21haWxfcXVvdGUiIHN0eWxlPSJt
YXJnaW46MHB4IDBweCAwcHggMC44ZXg7Ym9yZGVyLWxlZnQtd2lkdGg6MXB4O2JvcmRlci1sZWZ0
LWNvbG9yOnJnYigyMDQsMjA0LDIwNCk7Ym9yZGVyLWxlZnQtc3R5bGU6c29saWQ7cGFkZGluZy1s
ZWZ0OjFleCI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX3ByaW50X2Vycm9yICgpOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoKnBhdGgpPGJyPg0KK8KgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgezxicj4NCivCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGNoYXIgKnNsYXNoOzxi
cj4NCis8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqBzbGFzaCA9IGdydWJfc3RycmNociAoKnBhdGgsICYjMzk7LyYjMzk7KTs8
YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBpZiAoc2xhc2gpPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgKnNsYXNoID0gMDs8YnI+DQor
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqBlbHNlPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgKipwYXRoID0gMDs8YnI+DQorwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqB9PGJyPg0KK8KgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgfTxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoH08YnI+
DQorwqAgwqAgwqAgwqB9PGJyPg0KK308YnI+DQorPGJyPg0KwqB2b2lkPGJyPg0KwqBncnViX25l
dF9wcm9jZXNzX2RoY3AgKHN0cnVjdCBncnViX25ldF9idWZmICpuYiw8YnI+DQrCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHN0cnVjdCBncnViX25ldF9jYXJkICpjYXJkKTxicj4N
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvZWZpL2VmaW5ldC5jIGIvZ3J1Yi1j
b3JlL25ldC9kcml2ZXJzL2VmaS9lZmluZXQuYzxicj4NCmluZGV4IDUzODhmOTUuLmVmMGNjZDkg
MTAwNjQ0PGJyPg0KLS0tIGEvZ3J1Yi1jb3JlL25ldC9kcml2ZXJzL2VmaS9lZmluZXQuYzxicj4N
CisrKyBiL2dydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmM8YnI+DQpAQCAtMzM4LDYg
KzMzOCw3IEBAIGdydWJfZWZpX25ldF9jb25maWdfcmVhbCAoZ3J1Yl9lZmlfaGFuZGxlX3QgaG5k
LCBjaGFyICoqZGV2aWNlLDxicj4NCsKgIMKgRk9SX05FVF9DQVJEUyAoY2FyZCk8YnI+DQrCoCDC
oHs8YnI+DQrCoCDCoCDCoGdydWJfZWZpX2RldmljZV9wYXRoX3QgKmNkcDs8YnI+DQorwqAgwqAg
wqAgwqBzdHJ1Y3QgZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9pbnRlcmZhY2UgKmludGVyOzxicj4N
CsKgIMKgIMKgc3RydWN0IGdydWJfZWZpX3B4ZSAqcHhlOzxicj4NCsKgIMKgIMKgc3RydWN0IGdy
dWJfZWZpX3B4ZV9tb2RlICpweGVfbW9kZTs8YnI+DQrCoCDCoCDCoGlmIChjYXJkLSZndDtkcml2
ZXIgIT0gJmFtcDtlZmlkcml2ZXIpPGJyPg0KQEAgLTM3OCwxMSArMzc5LDMxIEBAIGdydWJfZWZp
X25ldF9jb25maWdfcmVhbCAoZ3J1Yl9lZmlfaGFuZGxlX3QgaG5kLCBjaGFyICoqZGV2aWNlLDxi
cj4NCsKgIMKgIMKgaWYgKCEgcHhlKTxicj4NCsKgIMKgIMKgIMKgY29udGludWU7PGJyPg0KwqAg
wqAgwqBweGVfbW9kZSA9IHB4ZS0mZ3Q7bW9kZTs8YnI+DQotwqAgwqAgZ3J1Yl9uZXRfY29uZmln
dXJlX2J5X2RoY3BfYWNrIChjYXJkLSZndDtuYW1lLCBjYXJkLCAwLDxicj4NCivCoCDCoCBpbnRl
ciA9IGdydWJfbmV0X2NvbmZpZ3VyZV9ieV9kaGNwX2FjayAoY2FyZC0mZ3Q7bmFtZSwgY2FyZCwg
MCw8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCAoc3RydWN0IGdydWJfbmV0X2Jvb3RwX3BhY2tldCAqKTxicj4NCsKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgICZhbXA7cHhlX21vZGUtJmd0
O2RoY3BfYWNrLDxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIHNpemVvZiAocHhlX21vZGUtJmd0O2RoY3BfYWNrKSw8YnI+DQrCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAxLCBkZXZpY2Us
IHBhdGgpOzxicj4NCis8YnI+DQorwqAgwqAgwqAgwqAvKjxicj4NCivCoCDCoCDCoCDCoCAqIEJv
b3RzdHJhcCBzZXJ2ZXIgaXAgYWRkcmVzcyBhbmQgZmlsZSBuYW1lIG1heWJlPGJyPg0KK8KgIMKg
IMKgIMKgICogY29tZSBmcm9tIGEgc2VwYXJhdGUgcHJveHkgREhDUCBzZXJ2ZXIsPGJyPg0KK8Kg
IMKgIMKgIMKgICogc28gY2hlY2sgdGhlIHByb3h5X29mZmVyIERIQ1AgcGFja2V0PGJyPg0KK8Kg
IMKgIMKgIMKgICo8YnI+DQorwqAgwqAgwqAgwqAgKi88YnI+DQorwqAgwqAgwqAgwqBpZiAoaW50
ZXIgJmFtcDsmYW1wOyAqcGF0aCA9PSBOVUxMKSB7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgaWYgKCpkZXZpY2UpIHs8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqBncnViX2ZyZWUoKmRldmljZSk7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgKmRldmljZSA9IE5VTEw7PGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgfTxicj4N
Cis8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBncnViX25ldF9jb25maWd1cmVfYnlfcHJv
eHlfb2ZmZXIoPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgKHN0cnVjdCBncnViX25ldF9ib290cF9wYWNrZXQgKikmYW1wO3B4ZV9tb2RlLSZndDtw
cm94eV9vZmZlciw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBzaXplb2YgKHB4ZV9tb2RlLSZndDtwcm94eV9vZmZlciksPGJyPg0KK8KgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgZGV2aWNlLDxicj4NCivCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHBhdGgpOzxicj4NCivC
oCDCoCDCoCDCoH08YnI+DQorPGJyPg0KwqAgwqAgwqByZXR1cm47PGJyPg0KwqAgwqB9PGJyPg0K
wqB9PGJyPg0KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9uZXQuaCBiL2luY2x1ZGUvZ3J1Yi9u
ZXQuaDxicj4NCmluZGV4IGI2MjY0M2EuLmYxMDdhMjMgMTAwNjQ0PGJyPg0KLS0tIGEvaW5jbHVk
ZS9ncnViL25ldC5oPGJyPg0KKysrIGIvaW5jbHVkZS9ncnViL25ldC5oPGJyPg0KQEAgLTQzMyw2
ICs0MzMsMTAgQEAgZW51bTxicj4NCsKgIMKgIMKgR1JVQl9ORVRfQk9PVFBfRE9NQUlOID0gMHgw
Ziw8YnI+DQrCoCDCoCDCoEdSVUJfTkVUX0JPT1RQX1JPT1RfUEFUSCA9IDB4MTEsPGJyPg0KwqAg
wqAgwqBHUlVCX05FVF9CT09UUF9FWFRFTlNJT05TX1BBVEggPSAweDEyLDxicj4NCivCoCDCoCDC
oCDCoEdSVUJfTkVUX0RIQ1BfT1ZFUkxPQUQgPSAweDM0LDxicj4NCivCoCDCoCDCoCDCoEdSVUJf
TkVUX0RIQ1BfU0VSVkVSX0lEID0gMHgzNiw8YnI+DQorwqAgwqAgwqAgwqBHUlVCX05FVF9ESENQ
X0NMQVNTX0lEID0gMHgzYyw8YnI+DQorwqAgwqAgwqAgwqBHUlVCX05FVF9ESENQX0JPT1RGSUxF
ID0gMHg0Myw8YnI+DQrCoCDCoCDCoEdSVUJfTkVUX0JPT1RQX0VORCA9IDB4ZmY8YnI+DQrCoCDC
oH07PGJyPg0KPGJyPg0KQEAgLTQ0NCw2ICs0NDgsMTIgQEAgZ3J1Yl9uZXRfY29uZmlndXJlX2J5
X2RoY3BfYWNrIChjb25zdCBjaGFyICpuYW1lLDxicj4NCsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIGdydWJfc2l6ZV90IHNpemUsPGJyPg0KwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgaW50IGlzX2RlZiwgY2hhciAq
KmRldmljZSwgY2hhciAqKnBhdGgpOzxicj4NCjxicj4NCit2b2lkPGJyPg0KK2dydWJfbmV0X2Nv
bmZpZ3VyZV9ieV9wcm94eV9vZmZlciAoY29uc3Qgc3RydWN0IGdydWJfbmV0X2Jvb3RwX3BhY2tl
dCAqYnAsPGJyPg0KK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgZ3J1Yl9zaXplX3Qgc2l6ZSw8YnI+DQorwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqBjaGFyICoqZGV2aWNlLDxicj4NCivCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoGNoYXIgKipwYXRoKTs8YnI+DQorPGJyPg0KwqBn
cnViX2Vycl90PGJyPg0KwqBncnViX25ldF9hZGRfaXB2NF9sb2NhbCAoc3RydWN0IGdydWJfbmV0
X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlICppbmYsPGJyPg0KwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqBpbnQgbWFzayk7PGJyPg0KPHNwYW4gY2xhc3M9IiI+PGZvbnQgY29s
b3I9IiM4ODg4ODgiPi0tPGJyPg0KMS45LjE8YnI+DQo8YnI+PC9mb250Pjwvc3Bhbj48L2Jsb2Nr
cXVvdGU+PGRpdj48YnI+PC9kaXY+PGRpdj5UaGFua3MsPC9kaXY+PGRpdj4tLcKgPC9kaXY+PGRp
dj5KZXJvbWU8L2Rpdj48ZGl2PsKgPC9kaXY+PC9kaXY+PGJyPjwvZGl2PjwvZGl2Pg0K
--001a114bb36a2ffe480530faca50--

