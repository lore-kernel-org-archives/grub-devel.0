Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuR8s-0004KC-4A
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 15:28:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59864)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuR8n-0004Eu-Fr
	for grub-devel@gnu.org; Thu, 05 Nov 2015 15:28:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuR8k-0005m8-Qj
	for grub-devel@gnu.org; Thu, 05 Nov 2015 15:28:13 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35177)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZuR8k-0005ls-EY
	for grub-devel@gnu.org; Thu, 05 Nov 2015 15:28:10 -0500
Received: by wmll128 with SMTP id l128so20908135wml.0
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 12:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=qjx/QmsSr2FT5lZVK4a9be+TzrRblhy7EUPzS8miRZs=;
	b=vGBAFRrQnJ8cjjkNU+IzT1pvHVpLcPhmEP1H1uHKCoGKXaDs0iEf+L4UF9a5e+J6o5
	YValLPfy3v750wvzQkn9qNWIeY/i04KDIBV0KIX1jDbL/0wZQXaO4s0RUSYyGomKR1y1
	oAm1jSmHkgzV7awqsh6bkbj8qNm7Bt6FUWlUGuGhkJHsqmKZvNduhMHdmbt6FKXyG6Uk
	3SsGDWKxTMrNyBOejl/2KnT1G2vvHCNUo+enePJKROcNnNEZ0QZEZbKwybm9InAa1URp
	+ookR7W2eEhxjhqGXXkJh+fBu/LJp7rrCW99/AH3Er3rCQoJfINECU6Q/67KiiacR9+g
	E3iw==
MIME-Version: 1.0
X-Received: by 10.28.8.205 with SMTP id 196mr6295502wmi.50.1446755289940; Thu,
	05 Nov 2015 12:28:09 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 12:28:09 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Thu, 5 Nov 2015 12:28:09 -0800 (PST)
In-Reply-To: <1446751432-2184661-1-git-send-email-jbacik@fb.com>
References: <1446751432-2184661-1-git-send-email-jbacik@fb.com>
Date: Thu, 5 Nov 2015 21:28:09 +0100
Message-ID: <CAEaD8JP-usrQQhcSc0bqazg4T_WNdKkN4XBr3GF4MkEhU9Q_jg@mail.gmail.com>
Subject: Re: [PATCH] efinet: add efinet_multicast_filter command
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11443a7e2248f40523d0f77d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Thu, 05 Nov 2015 20:28:15 -0000

--001a11443a7e2248f40523d0f77d
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I don't have EFI spec under my hand now. Can we get away with making it a
default or at least for the case when no interface overrides mac address.
Extra config to workaround firmware bugs is usually harmful
Le 5 nov. 2015 9:17 PM, "Josef Bacik" <jbacik@fb.com> a =C3=A9crit :

> We have some hardware that doesn't honor
> EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST properly so we aren't
> getting
> RA's that are multicasted properly (our switches respond to solicitations
> with a
> multicast rather than a unicast).  I don't want to add this filtering by
> default, so add a new command to allow a user to specify a multicast
> receive
> filter.  We use it like this
>
> efinet_multicast_filter efinet0 33:33:0:0:0:1
>
> to get ipv6 multicasts which allows us to receive the router
> advertisements.
> Thanks,
>
> Signed-off-by: Josef Bacik <jbacik@fb.com>
> ---
>  grub-core/kern/efi/efi.c           | 12 ++++-----
>  grub-core/net/drivers/efi/efinet.c | 51
> ++++++++++++++++++++++++++++++++++++++
>  grub-core/net/net.c                | 43 ++++++++++++++++++++++++++++++++
>  include/grub/efi/api.h             |  5 +++-
>  include/grub/net.h                 |  3 +++
>  5 files changed, 107 insertions(+), 7 deletions(-)
>
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index 2e77834..efc3d33 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -652,12 +652,12 @@ grub_efi_print_device_path (grub_efi_device_path_t
> *dp)
>                 grub_efi_mac_address_device_path_t *mac
>                   =3D (grub_efi_mac_address_device_path_t *) dp;
>                 grub_printf ("/MacAddr(%02x:%02x:%02x:%02x:%02x:%02x,%x)"=
,
> -                            (unsigned) mac->mac_address[0],
> -                            (unsigned) mac->mac_address[1],
> -                            (unsigned) mac->mac_address[2],
> -                            (unsigned) mac->mac_address[3],
> -                            (unsigned) mac->mac_address[4],
> -                            (unsigned) mac->mac_address[5],
> +                            (unsigned) mac->mac_address.addr[0],
> +                            (unsigned) mac->mac_address.addr[1],
> +                            (unsigned) mac->mac_address.addr[2],
> +                            (unsigned) mac->mac_address.addr[3],
> +                            (unsigned) mac->mac_address.addr[4],
> +                            (unsigned) mac->mac_address.addr[5],
>                              (unsigned) mac->if_type);
>               }
>               break;
> diff --git a/grub-core/net/drivers/efi/efinet.c
> b/grub-core/net/drivers/efi/efinet.c
> index c8f80a1..8c2c4f8 100644
> --- a/grub-core/net/drivers/efi/efinet.c
> +++ b/grub-core/net/drivers/efi/efinet.c
> @@ -23,6 +23,7 @@
>  #include <grub/efi/api.h>
>  #include <grub/efi/efi.h>
>  #include <grub/i18n.h>
> +#include <grub/command.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -451,9 +452,58 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, cha=
r
> **device,
>    }
>  }
>
> +static grub_err_t
> +grub_cmd_multicast_filter (struct grub_command *cmd __attribute__
> ((unused)),
> +                          int argc, char **args)
> +{
> +  struct grub_net_card *card;
> +  grub_efi_simple_network_t *net;
> +  grub_net_link_level_address_t hwaddr;
> +  grub_efi_mac_address_t filter_mac[1];
> +  grub_efi_status_t st;
> +
> +  if (argc !=3D 2)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments
> expected"));
> +
> +  FOR_NET_CARDS (card)
> +    if (grub_strcmp (card->name, args[0]) =3D=3D 0)
> +      break;
> +
> +  if (card =3D=3D NULL)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("card not found"));
> +  if (card->driver !=3D &efidriver)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("card not an efi card")=
);
> +
> +  if (grub_net_str_to_hwaddr (args[1], &hwaddr) =3D=3D 0)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("couldn't parse hw
> address"));
> +  grub_memset (filter_mac, 0, sizeof(filter_mac));
> +  grub_memcpy (filter_mac, hwaddr.mac, 6);
> +
> +  net =3D card->efi_net;
> +  if (!(net->mode->receive_filter_mask &
> +       GRUB_EFI_SIMPLE_NETWORK_RECEIVE_MULTICAST))
> +    return grub_error (GRUB_ERR_IO,
> +                      N_("device doesn't support multicast filtering"));
> +
> +  st =3D efi_call_6 (net->receive_filters, net,
> +                  GRUB_EFI_SIMPLE_NETWORK_RECEIVE_MULTICAST, 0, 0, 1,
> +                  filter_mac);
> +  if (st !=3D GRUB_EFI_SUCCESS)
> +    return grub_error (GRUB_ERR_IO,
> +                      N_("could not set multicast filter address"));
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_command_t cmd_multicast_filter;
> +
>  GRUB_MOD_INIT(efinet)
>  {
>    grub_efinet_findcards ();
> +  cmd_multicast_filter =3D grub_register_command ("efinet_multicast_filt=
er",
> +                                               grub_cmd_multicast_filter=
,
> +                                               N_("CARD HWADDRESS"),
> +                                               N_("Add a multicast
> filter"));
>    grub_efi_net_config =3D grub_efi_net_config_real;
>  }
>
> @@ -464,5 +514,6 @@ GRUB_MOD_FINI(efinet)
>    FOR_NET_CARDS_SAFE (card, next)
>      if (card->driver =3D=3D &efidriver)
>        grub_net_card_unregister (card);
> +  grub_unregister_command(cmd_multicast_filter);
>  }
>
> diff --git a/grub-core/net/net.c b/grub-core/net/net.c
> index 65bea28..3a69f63 100644
> --- a/grub-core/net/net.c
> +++ b/grub-core/net/net.c
> @@ -480,6 +480,49 @@ parse_ip6 (const char *val, grub_uint64_t *ip, const
> char **rest)
>    return 1;
>  }
>
> +int
> +grub_net_str_to_hwaddr (const char *val, grub_net_link_level_address_t
> *hwaddr)
> +{
> +  grub_uint8_t newmac[6];
> +  const char *ptr =3D val;
> +  int word;
> +
> +  if (ptr[0] =3D=3D ':' && ptr[1] !=3D ':')
> +    return 0;
> +  if (ptr[0] =3D=3D ':')
> +    ptr++;
> +
> +  for (word =3D 0; word < 6; word++)
> +    {
> +      unsigned long t;
> +      if (*ptr =3D=3D ':')
> +       {
> +         word--;
> +         ptr++;
> +         continue;
> +       }
> +      t =3D grub_strtoul (ptr, (char **) &ptr, 16);
> +      if (grub_errno)
> +       {
> +         grub_errno =3D GRUB_ERR_NONE;
> +         break;
> +       }
> +      if (t & ~0xff)
> +       return 0;
> +      newmac[word] =3D t;
> +      if (*ptr !=3D ':')
> +       break;
> +      ptr++;
> +    }
> +  if (*ptr !=3D 0)
> +         return grub_error (GRUB_ERR_NET_BAD_ADDRESS,
> +                            N_("unrecognized link level address '%s'"),
> +                            val);
> +  hwaddr->type =3D GRUB_NET_LINK_LEVEL_PROTOCOL_ETHERNET;
> +  grub_memcpy (hwaddr->mac, newmac, 6);
> +  return 1;
> +}
> +
>  static int
>  match_net (const grub_net_network_level_netaddress_t *net,
>            const grub_net_network_level_address_t *addr)
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 9a73976..48940be 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -523,7 +523,10 @@ typedef void *grub_efi_handle_t;
>  typedef void *grub_efi_event_t;
>  typedef grub_efi_uint64_t grub_efi_lba_t;
>  typedef grub_efi_uintn_t grub_efi_tpl_t;
> -typedef grub_uint8_t grub_efi_mac_address_t[32];
> +typedef struct {
> +       grub_uint8_t addr[32];
> +} grub_efi_mac_address_t;
> +
>  typedef grub_uint8_t grub_efi_ipv4_address_t[4];
>  typedef grub_uint16_t grub_efi_ipv6_address_t[8];
>  typedef grub_uint8_t grub_efi_ip_address_t[8] __attribute__
> ((aligned(4)));
> diff --git a/include/grub/net.h b/include/grub/net.h
> index a1ff519..12cc1db 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -522,6 +522,9 @@ grub_net_addr_to_str (const
> grub_net_network_level_address_t *target,
>                       char *buf);
>  void
>  grub_net_hwaddr_to_str (const grub_net_link_level_address_t *addr, char
> *str);
> +int
> +grub_net_str_to_hwaddr (const char *val,
> +                       grub_net_link_level_address_t *hwaddr);
>
>  grub_err_t
>  grub_env_set_net_property (const char *intername, const char *suffix,
> --
> 1.8.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11443a7e2248f40523d0f77d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">I don&#39;t have EFI spec under my hand now. Can we get away=
 with making it a default or at least for the case when no interface overri=
des mac address. Extra config to workaround firmware bugs is usually harmfu=
l</p>
<div class=3D"gmail_quote">Le=C2=A05 nov. 2015 9:17 PM, &quot;Josef Bacik&q=
uot; &lt;<a href=3D"mailto:jbacik@fb.com">jbacik@fb.com</a>&gt; a =C3=A9cri=
t=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">We have som=
e hardware that doesn&#39;t honor<br>
EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST properly so we aren&#39;t =
getting<br>
RA&#39;s that are multicasted properly (our switches respond to solicitatio=
ns with a<br>
multicast rather than a unicast).=C2=A0 I don&#39;t want to add this filter=
ing by<br>
default, so add a new command to allow a user to specify a multicast receiv=
e<br>
filter.=C2=A0 We use it like this<br>
<br>
efinet_multicast_filter efinet0 33:33:0:0:0:1<br>
<br>
to get ipv6 multicasts which allows us to receive the router advertisements=
.<br>
Thanks,<br>
<br>
Signed-off-by: Josef Bacik &lt;<a href=3D"mailto:jbacik@fb.com">jbacik@fb.c=
om</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 12=
 ++++-----<br>
=C2=A0grub-core/net/drivers/efi/efinet.c | 51 +++++++++++++++++++++++++++++=
+++++++++<br>
=C2=A0grub-core/net/net.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 43 ++++++++++++++++++++++++++++++++<br>
=C2=A0include/grub/efi/api.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 5 +++-<br>
=C2=A0include/grub/net.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 3 +++<br>
=C2=A05 files changed, 107 insertions(+), 7 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<br>
index 2e77834..efc3d33 100644<br>
--- a/grub-core/kern/efi/efi.c<br>
+++ b/grub-core/kern/efi/efi.c<br>
@@ -652,12 +652,12 @@ grub_efi_print_device_path (grub_efi_device_path_t *d=
p)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_mac_addres=
s_device_path_t *mac<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D (grub_ef=
i_mac_address_device_path_t *) dp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;=
/MacAddr(%02x:%02x:%02x:%02x:%02x:%02x,%x)&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address[0],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address[1],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address[2],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address[3],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address[4],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address[5],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address.addr[0],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address.addr[1],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address.addr[2],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address.addr[3],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address.addr[4],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) mac-&gt;mac_address.addr[5],<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned) mac-&gt;if_type);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi=
/efinet.c<br>
index c8f80a1..8c2c4f8 100644<br>
--- a/grub-core/net/drivers/efi/efinet.c<br>
+++ b/grub-core/net/drivers/efi/efinet.c<br>
@@ -23,6 +23,7 @@<br>
=C2=A0#include &lt;grub/efi/api.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -451,9 +452,58 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, char =
**device,<br>
=C2=A0 =C2=A0}<br>
=C2=A0}<br>
<br>
+static grub_err_t<br>
+grub_cmd_multicast_filter (struct grub_command *cmd __attribute__ ((unused=
)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 int argc, char **args)<br>
+{<br>
+=C2=A0 struct grub_net_card *card;<br>
+=C2=A0 grub_efi_simple_network_t *net;<br>
+=C2=A0 grub_net_link_level_address_t hwaddr;<br>
+=C2=A0 grub_efi_mac_address_t filter_mac[1];<br>
+=C2=A0 grub_efi_status_t st;<br>
+<br>
+=C2=A0 if (argc !=3D 2)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;two argum=
ents expected&quot;));<br>
+<br>
+=C2=A0 FOR_NET_CARDS (card)<br>
+=C2=A0 =C2=A0 if (grub_strcmp (card-&gt;name, args[0]) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+<br>
+=C2=A0 if (card =3D=3D NULL)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;card not =
found&quot;));<br>
+=C2=A0 if (card-&gt;driver !=3D &amp;efidriver)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;card not =
an efi card&quot;));<br>
+<br>
+=C2=A0 if (grub_net_str_to_hwaddr (args[1], &amp;hwaddr) =3D=3D 0)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;couldn&#3=
9;t parse hw address&quot;));<br>
+=C2=A0 grub_memset (filter_mac, 0, sizeof(filter_mac));<br>
+=C2=A0 grub_memcpy (filter_mac, hwaddr.mac, 6);<br>
+<br>
+=C2=A0 net =3D card-&gt;efi_net;<br>
+=C2=A0 if (!(net-&gt;mode-&gt;receive_filter_mask &amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_SIMPLE_NETWORK_RECEIVE_MULTICAST))<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_IO,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 N_(&quot;device doesn&#39;t support multicast filtering&quot;));<br>
+<br>
+=C2=A0 st =3D efi_call_6 (net-&gt;receive_filters, net,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_SI=
MPLE_NETWORK_RECEIVE_MULTICAST, 0, 0, 1,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 filter_mac)=
;<br>
+=C2=A0 if (st !=3D GRUB_EFI_SUCCESS)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_IO,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 N_(&quot;could not set multicast filter address&quot;));<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_command_t cmd_multicast_filter;<br>
+<br>
=C2=A0GRUB_MOD_INIT(efinet)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_efinet_findcards ();<br>
+=C2=A0 cmd_multicast_filter =3D grub_register_command (&quot;efinet_multic=
ast_filter&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0grub_cmd_multicast_filter,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0N_(&quot;CARD HWADDRESS&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0N_(&quot;Add a multicast filter&quot;));<br>
=C2=A0 =C2=A0grub_efi_net_config =3D grub_efi_net_config_real;<br>
=C2=A0}<br>
<br>
@@ -464,5 +514,6 @@ GRUB_MOD_FINI(efinet)<br>
=C2=A0 =C2=A0FOR_NET_CARDS_SAFE (card, next)<br>
=C2=A0 =C2=A0 =C2=A0if (card-&gt;driver =3D=3D &amp;efidriver)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_card_unregister (card);<br>
+=C2=A0 grub_unregister_command(cmd_multicast_filter);<br>
=C2=A0}<br>
<br>
diff --git a/grub-core/net/net.c b/grub-core/net/net.c<br>
index 65bea28..3a69f63 100644<br>
--- a/grub-core/net/net.c<br>
+++ b/grub-core/net/net.c<br>
@@ -480,6 +480,49 @@ parse_ip6 (const char *val, grub_uint64_t *ip, const c=
har **rest)<br>
=C2=A0 =C2=A0return 1;<br>
=C2=A0}<br>
<br>
+int<br>
+grub_net_str_to_hwaddr (const char *val, grub_net_link_level_address_t *hw=
addr)<br>
+{<br>
+=C2=A0 grub_uint8_t newmac[6];<br>
+=C2=A0 const char *ptr =3D val;<br>
+=C2=A0 int word;<br>
+<br>
+=C2=A0 if (ptr[0] =3D=3D &#39;:&#39; &amp;&amp; ptr[1] !=3D &#39;:&#39;)<b=
r>
+=C2=A0 =C2=A0 return 0;<br>
+=C2=A0 if (ptr[0] =3D=3D &#39;:&#39;)<br>
+=C2=A0 =C2=A0 ptr++;<br>
+<br>
+=C2=A0 for (word =3D 0; word &lt; 6; word++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 unsigned long t;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr =3D=3D &#39;:&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0word--;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 t =3D grub_strtoul (ptr, (char **) &amp;ptr, 16);<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (t &amp; ~0xff)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 newmac[word] =3D t;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr !=3D &#39;:&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 ptr++;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (*ptr !=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NET_BAD_ADDR=
ESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;unrecognized link level address &#39;%s&#=
39;&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 val);<br>
+=C2=A0 hwaddr-&gt;type =3D GRUB_NET_LINK_LEVEL_PROTOCOL_ETHERNET;<br>
+=C2=A0 grub_memcpy (hwaddr-&gt;mac, newmac, 6);<br>
+=C2=A0 return 1;<br>
+}<br>
+<br>
=C2=A0static int<br>
=C2=A0match_net (const grub_net_network_level_netaddress_t *net,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_net_network_level_addre=
ss_t *addr)<br>
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h<br>
index 9a73976..48940be 100644<br>
--- a/include/grub/efi/api.h<br>
+++ b/include/grub/efi/api.h<br>
@@ -523,7 +523,10 @@ typedef void *grub_efi_handle_t;<br>
=C2=A0typedef void *grub_efi_event_t;<br>
=C2=A0typedef grub_efi_uint64_t grub_efi_lba_t;<br>
=C2=A0typedef grub_efi_uintn_t grub_efi_tpl_t;<br>
-typedef grub_uint8_t grub_efi_mac_address_t[32];<br>
+typedef struct {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t addr[32];<br>
+} grub_efi_mac_address_t;<br>
+<br>
=C2=A0typedef grub_uint8_t grub_efi_ipv4_address_t[4];<br>
=C2=A0typedef grub_uint16_t grub_efi_ipv6_address_t[8];<br>
=C2=A0typedef grub_uint8_t grub_efi_ip_address_t[8] __attribute__ ((aligned=
(4)));<br>
diff --git a/include/grub/net.h b/include/grub/net.h<br>
index a1ff519..12cc1db 100644<br>
--- a/include/grub/net.h<br>
+++ b/include/grub/net.h<br>
@@ -522,6 +522,9 @@ grub_net_addr_to_str (const grub_net_network_level_addr=
ess_t *target,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 char *buf);<br>
=C2=A0void<br>
=C2=A0grub_net_hwaddr_to_str (const grub_net_link_level_address_t *addr, ch=
ar *str);<br>
+int<br>
+grub_net_str_to_hwaddr (const char *val,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_net_link_level_address_t *hwaddr);<br>
<br>
=C2=A0grub_err_t<br>
=C2=A0grub_env_set_net_property (const char *intername, const char *suffix,=
<br>
--<br>
1.8.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a11443a7e2248f40523d0f77d--

