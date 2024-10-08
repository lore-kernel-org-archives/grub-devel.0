Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C590ECED276
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 07:53:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy51a-0007Ud-3z; Tue, 08 Oct 2024 03:52:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy51X-0007Tz-6y
 for grub-devel@gnu.org; Tue, 08 Oct 2024 03:52:51 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy51P-00058r-Qc
 for grub-devel@gnu.org; Tue, 08 Oct 2024 03:52:50 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2fad100dd9fso73224191fa.3
 for <grub-devel@gnu.org>; Tue, 08 Oct 2024 00:52:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728373962; x=1728978762; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=koBxklF3A9mfJ8Ld8td0S25dxEmtn0B/3jp4zHUYE78=;
 b=iwtYQDap8bc4c+AqYtFS6qWytMA+/93KkQK1ex3IXVduEF3PBOgCA8tx1DHwjP2uMR
 QYKGjD9E5h+7TTP4hO1FFheYrWK9Tn3K+1+k+Pkdg7v2jB5/pCv1rri5faZixSXlo4Q1
 oBoxnpyLk8qX+aECZFNvy0mja5fCcJpCyMJaixKj3ig/C0qoiRud8iTmwWaho8ViI0Nn
 S9DtGjRO86K/24XjS4HU274gUqJdYQRA7WoOqovdw+iNo4xYKB2aOcN2tMyWcp0T8ijn
 +tc3xTFLJnvHCCXvdw6GVJVM9pxuiRgk1ksQICRYSqY8+a4S40XDbAtKY0k0rGnBJZ53
 fCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728373962; x=1728978762;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=koBxklF3A9mfJ8Ld8td0S25dxEmtn0B/3jp4zHUYE78=;
 b=cTs++Qf5Wnw+vdtL5gXxV63sk3+CODBfsoQLUayMSIYGJu0xiF9/TWXQcLHMMm7OFL
 NwFxdhYJO+8ndQtYY1Orc7fYpTerjFVQyz/LwiPXYwVTDkuQn2fadVb+r52AfLMgYiEP
 DTgssSEF/4WRx9Li9m2iJ4iK0HxN1TBUSDiquFBNrYPxpH/pw4TJE8pc4OFTAN0C1kdc
 SWcAfOT826Sv2eECLFq6UML7Ggre0i1Y8ATx1ggFu/T8NNf+lw0BBO1GEEqx87r7bUSJ
 Mzris+cUDu6zZRHOXkP3RZZBGmDHTMkghJ3EiZy+fQU0Rsp+WI56cTAR4Ub20TM9D9FA
 3/5A==
X-Gm-Message-State: AOJu0Ywhcu/Cuh9R2HQavga7BFsDIhdovVbFDgXv8lTselS2xFKTO5K+
 U2it/ljXOVIqkwYcoyU3XEgKJAL1PE1qYxpIBj31ZLHoUu/y5SjQaNMwVntFaw5RH4Lget9c+vc
 R3OBUmVnWUC385jfhAcn+vu6M6NKIGeuC
X-Google-Smtp-Source: AGHT+IFFfYYhiGS0yy5JCAx9bDY9R37peJMn4juJ422w/OjX5LE836Fwva/ax8MUKYkBCk8YoUXt1w/y5rFuFxyM34k=
X-Received: by 2002:a05:651c:150b:b0:2f7:7be8:fd89 with SMTP id
 38308e7fff4ca-2faf3c0c4c0mr91416291fa.6.1728373960975; Tue, 08 Oct 2024
 00:52:40 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-6-lsandova@redhat.com>
 <jhpaqcdzz52oul5w3jg2y2cn5bti5gy2pb7kkoxpkuqrdbgjne@3kgaa3mz3vm4>
In-Reply-To: <jhpaqcdzz52oul5w3jg2y2cn5bti5gy2pb7kkoxpkuqrdbgjne@3kgaa3mz3vm4>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 10:52:31 +0300
Message-ID: <CAEaD8JM0PpGKzbsR9FLK9NRDHjbORw45pbTkKHsU4YZy+irb0Q@mail.gmail.com>
Subject: Re: [PATCH v1 22/37] bootp: New net_bootp6 command
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2481502891068620507=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2481502891068620507==
Content-Type: multipart/alternative; boundary="000000000000fbac670623f26bdc"

--000000000000fbac670623f26bdc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 8 oct. 2024, 10:23, Michael Chang via Grub-devel <grub-devel@gnu.or=
g>
a =C3=A9crit :

> On Mon, Oct 07, 2024 at 12:20:55PM GMT, Leo Sandoval wrote:
> > From: Michael Chang <mchang@suse.com>
> >
> > Implement new net_bootp6 command for IPv6 network auto configuration vi=
a
> the
> > DHCPv6 protocol (RFC3315).
>
> This would have marked the fourth attempt to upstream the patch by
> different people.
>
> https://lists.gnu.org/archive/html/grub-devel/2016-08/msg00000.html
> https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00012.html
> https://www.mail-archive.com/grub-devel@gnu.org/msg30432.html
>
> If everything is still desirable, I could help by reposting the series
> in a separate thread to ease the review,

Please do

> but I=E2=80=99m not really sure because
> it seems to me that upstream isn't interested in the feature.
>
We're. Just our throughput is limited and patches fall through the cracks

>
> Thanks,
> Michael
>
> >
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > Signed-off-by: Ken Lin <ken.lin@hpe.com>
> > [pjones: Put back our code to add a local route]
> > Signed-off-by: Peter Jones <pjones@redhat.com>
> > ---
> >  grub-core/net/bootp.c              | 1059 +++++++++++++++++++++++-----
> >  grub-core/net/drivers/efi/efinet.c |   18 +-
> >  grub-core/net/ip.c                 |   39 +
> >  include/grub/efi/api.h             |    2 +-
> >  include/grub/net.h                 |   91 ++-
> >  5 files changed, 1001 insertions(+), 208 deletions(-)
> >
> > diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> > index 02d2c2614..e0aec2523 100644
> > --- a/grub-core/net/bootp.c
> > +++ b/grub-core/net/bootp.c
> > @@ -24,6 +24,98 @@
> >  #include <grub/net/netbuff.h>
> >  #include <grub/net/udp.h>
> >  #include <grub/datetime.h>
> > +#include <grub/time.h>
> > +#include <grub/list.h>
> > +
> > +static int
> > +dissect_url (const char *url, char **proto, char **host, char **path)
> > +{
> > +  const char *p, *ps;
> > +  grub_size_t l;
> > +
> > +  *proto =3D *host =3D *path =3D NULL;
> > +  ps =3D p =3D url;
> > +
> > +  while ((p =3D grub_strchr (p, ':')))
> > +    {
> > +      if (grub_strlen (p) < sizeof ("://") - 1)
> > +     break;
> > +      if (grub_memcmp (p, "://", sizeof ("://") - 1) =3D=3D 0)
> > +     {
> > +       l =3D p - ps;
> > +       *proto =3D grub_malloc (l + 1);
> > +       if (!*proto)
> > +         {
> > +           grub_print_error ();
> > +           return 0;
> > +         }
> > +
> > +       grub_memcpy (*proto, ps, l);
> > +       (*proto)[l] =3D '\0';
> > +       p +=3D  sizeof ("://") - 1;
> > +       break;
> > +     }
> > +      ++p;
> > +    }
> > +
> > +  if (!*proto)
> > +    {
> > +      grub_dprintf ("bootp", "url: %s is not valid, protocol not
> found\n", url);
> > +      return 0;
> > +    }
> > +
> > +  ps =3D p;
> > +  p =3D grub_strchr (p, '/');
> > +
> > +  if (!p)
> > +    {
> > +      grub_dprintf ("bootp", "url: %s is not valid, host/path not
> found\n", url);
> > +      grub_free (*proto);
> > +      *proto =3D NULL;
> > +      return 0;
> > +    }
> > +
> > +  l =3D p - ps;
> > +
> > +  if (l > 2 && ps[0] =3D=3D '[' && ps[l - 1] =3D=3D ']')
> > +    {
> > +      *host =3D grub_malloc (l - 1);
> > +      if (!*host)
> > +     {
> > +       grub_print_error ();
> > +       grub_free (*proto);
> > +       *proto =3D NULL;
> > +       return 0;
> > +     }
> > +      grub_memcpy (*host, ps + 1, l - 2);
> > +      (*host)[l - 2] =3D 0;
> > +    }
> > +  else
> > +    {
> > +      *host =3D grub_malloc (l + 1);
> > +      if (!*host)
> > +     {
> > +       grub_print_error ();
> > +       grub_free (*proto);
> > +       *proto =3D NULL;
> > +       return 0;
> > +     }
> > +      grub_memcpy (*host, ps, l);
> > +      (*host)[l] =3D 0;
> > +    }
> > +
> > +  *path =3D grub_strdup (p);
> > +  if (!*path)
> > +    {
> > +      grub_print_error ();
> > +      grub_free (*host);
> > +      grub_free (*proto);
> > +      *host =3D NULL;
> > +      *proto =3D NULL;
> > +      return 0;
> > +    }
> > +  return 1;
> > +}
> >
> >  struct grub_dhcp_discover_options
> >  {
> > @@ -610,6 +702,584 @@ out:
> >    return err;
> >  }
> >
> > +/* The default netbuff size for sending DHCPv6 packets which should be
> > +   large enough to hold the information */
> > +#define GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE 512
> > +
> > +struct grub_dhcp6_options
> > +{
> > +  grub_uint8_t *client_duid;
> > +  grub_uint16_t client_duid_len;
> > +  grub_uint8_t *server_duid;
> > +  grub_uint16_t server_duid_len;
> > +  grub_uint32_t iaid;
> > +  grub_uint32_t t1;
> > +  grub_uint32_t t2;
> > +  grub_net_network_level_address_t *ia_addr;
> > +  grub_uint32_t preferred_lifetime;
> > +  grub_uint32_t valid_lifetime;
> > +  grub_net_network_level_address_t *dns_server_addrs;
> > +  grub_uint16_t num_dns_server;
> > +  char *boot_file_proto;
> > +  char *boot_file_server_ip;
> > +  char *boot_file_path;
> > +};
> > +
> > +typedef struct grub_dhcp6_options *grub_dhcp6_options_t;
> > +
> > +struct grub_dhcp6_session
> > +{
> > +  struct grub_dhcp6_session *next;
> > +  struct grub_dhcp6_session **prev;
> > +  grub_uint32_t iaid;
> > +  grub_uint32_t transaction_id:24;
> > +  grub_uint64_t start_time;
> > +  struct grub_net_dhcp6_option_duid_ll duid;
> > +  struct grub_net_network_level_interface *iface;
> > +
> > +  /* The associated dhcpv6 options */
> > +  grub_dhcp6_options_t adv;
> > +  grub_dhcp6_options_t reply;
> > +};
> > +
> > +typedef struct grub_dhcp6_session *grub_dhcp6_session_t;
> > +
> > +typedef void (*dhcp6_option_hook_fn) (const struct
> grub_net_dhcp6_option *opt, void *data);
> > +
> > +static void
> > +foreach_dhcp6_option (const struct grub_net_dhcp6_option *opt,
> grub_size_t size,
> > +                   dhcp6_option_hook_fn hook, void *hook_data);
> > +
> > +static void
> > +parse_dhcp6_iaaddr (const struct grub_net_dhcp6_option *opt, void *dat=
a)
> > +{
> > +  grub_dhcp6_options_t dhcp6 =3D (grub_dhcp6_options_t )data;
> > +
> > +  grub_uint16_t code =3D grub_be_to_cpu16 (opt->code);
> > +  grub_uint16_t len =3D grub_be_to_cpu16 (opt->len);
> > +
> > +  if (code =3D=3D GRUB_NET_DHCP6_OPTION_IAADDR)
> > +    {
> > +      const struct grub_net_dhcp6_option_iaaddr *iaaddr;
> > +      iaaddr =3D (const struct grub_net_dhcp6_option_iaaddr *)opt->dat=
a;
> > +
> > +      if (len < sizeof (*iaaddr))
> > +     {
> > +       grub_dprintf ("bootp", "DHCPv6: code %u with insufficient lengt=
h
> %u\n", code, len);
> > +       return;
> > +     }
> > +      if (!dhcp6->ia_addr)
> > +     {
> > +       dhcp6->ia_addr =3D grub_malloc (sizeof(*dhcp6->ia_addr));
> > +       dhcp6->ia_addr->type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > +       dhcp6->ia_addr->ipv6[0] =3D grub_get_unaligned64 (iaaddr->addr)=
;
> > +       dhcp6->ia_addr->ipv6[1] =3D grub_get_unaligned64 (iaaddr->addr =
+
> 8);
> > +       dhcp6->preferred_lifetime =3D grub_be_to_cpu32
> (iaaddr->preferred_lifetime);
> > +       dhcp6->valid_lifetime =3D grub_be_to_cpu32
> (iaaddr->valid_lifetime);
> > +     }
> > +    }
> > +}
> > +
> > +static void
> > +parse_dhcp6_option (const struct grub_net_dhcp6_option *opt, void *dat=
a)
> > +{
> > +  grub_dhcp6_options_t dhcp6 =3D (grub_dhcp6_options_t)data;
> > +  grub_uint16_t code =3D grub_be_to_cpu16 (opt->code);
> > +  grub_uint16_t len =3D grub_be_to_cpu16 (opt->len);
> > +
> > +  switch (code)
> > +    {
> > +      case GRUB_NET_DHCP6_OPTION_CLIENTID:
> > +
> > +     if (dhcp6->client_duid || !len)
> > +       {
> > +         grub_dprintf ("bootp", "Skipped DHCPv6 CLIENTID with length
> %u\n", len);
> > +         break;
> > +       }
> > +     dhcp6->client_duid =3D grub_malloc (len);
> > +     grub_memcpy (dhcp6->client_duid, opt->data, len);
> > +     dhcp6->client_duid_len =3D len;
> > +     break;
> > +
> > +      case GRUB_NET_DHCP6_OPTION_SERVERID:
> > +
> > +     if (dhcp6->server_duid || !len)
> > +       {
> > +         grub_dprintf ("bootp", "Skipped DHCPv6 SERVERID with length
> %u\n", len);
> > +         break;
> > +       }
> > +     dhcp6->server_duid =3D grub_malloc (len);
> > +     grub_memcpy (dhcp6->server_duid, opt->data, len);
> > +     dhcp6->server_duid_len =3D len;
> > +     break;
> > +
> > +      case GRUB_NET_DHCP6_OPTION_IA_NA:
> > +     {
> > +       const struct grub_net_dhcp6_option_iana *ia_na;
> > +       grub_uint16_t data_len;
> > +
> > +       if (dhcp6->iaid || len < sizeof (*ia_na))
> > +         {
> > +           grub_dprintf ("bootp", "Skipped DHCPv6 IA_NA with length
> %u\n", len);
> > +           break;
> > +         }
> > +       ia_na =3D (const struct grub_net_dhcp6_option_iana *)opt->data;
> > +       dhcp6->iaid =3D grub_be_to_cpu32 (ia_na->iaid);
> > +       dhcp6->t1 =3D grub_be_to_cpu32 (ia_na->t1);
> > +       dhcp6->t2 =3D grub_be_to_cpu32 (ia_na->t2);
> > +
> > +       data_len =3D len - sizeof (*ia_na);
> > +       if (data_len)
> > +         foreach_dhcp6_option ((const struct grub_net_dhcp6_option
> *)ia_na->data, data_len, parse_dhcp6_iaaddr, dhcp6);
> > +     }
> > +     break;
> > +
> > +      case GRUB_NET_DHCP6_OPTION_DNS_SERVERS:
> > +     {
> > +       const grub_uint8_t *po;
> > +       grub_uint16_t ln;
> > +       grub_net_network_level_address_t *la;
> > +
> > +       if (!len || len & 0xf)
> > +         {
> > +           grub_dprintf ("bootp", "Skip invalid length DHCPv6
> DNS_SERVERS \n");
> > +           break;
> > +         }
> > +       dhcp6->num_dns_server =3D ln =3D len >> 4;
> > +       dhcp6->dns_server_addrs =3D la =3D grub_zalloc (ln * sizeof (*l=
a));
> > +
> > +       for (po =3D opt->data; ln > 0; po +=3D 0x10, la++, ln--)
> > +         {
> > +           la->type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > +           la->ipv6[0] =3D grub_get_unaligned64 (po);
> > +           la->ipv6[1] =3D grub_get_unaligned64 (po + 8);
> > +           la->option =3D DNS_OPTION_PREFER_IPV6;
> > +         }
> > +     }
> > +     break;
> > +
> > +      case GRUB_NET_DHCP6_OPTION_BOOTFILE_URL:
> > +     dissect_url ((const char *)opt->data,
> > +                   &dhcp6->boot_file_proto,
> > +                   &dhcp6->boot_file_server_ip,
> > +                   &dhcp6->boot_file_path);
> > +     break;
> > +
> > +      default:
> > +     break;
> > +    }
> > +}
> > +
> > +static void
> > +foreach_dhcp6_option (const struct grub_net_dhcp6_option *opt,
> grub_size_t size, dhcp6_option_hook_fn hook, void *hook_data)
> > +{
> > +  while (size)
> > +    {
> > +      grub_uint16_t code, len;
> > +
> > +      if (size < sizeof (*opt))
> > +     {
> > +       grub_dprintf ("bootp", "DHCPv6: Options stopped with remaining
> size %" PRIxGRUB_SIZE "\n", size);
> > +       break;
> > +     }
> > +      size -=3D sizeof (*opt);
> > +      len =3D grub_be_to_cpu16 (opt->len);
> > +      code =3D grub_be_to_cpu16 (opt->code);
> > +      if (size < len)
> > +     {
> > +       grub_dprintf ("bootp", "DHCPv6: Options stopped at out of bound
> length %u for option %u\n", len, code);
> > +       break;
> > +     }
> > +      if (!len)
> > +     {
> > +       grub_dprintf ("bootp", "DHCPv6: Options stopped at zero length
> option %u\n", code);
> > +       break;
> > +     }
> > +      else
> > +     {
> > +       if (hook)
> > +         hook (opt, hook_data);
> > +       size -=3D len;
> > +       opt =3D (const struct grub_net_dhcp6_option *)((grub_uint8_t *)=
opt
> + len + sizeof (*opt));
> > +     }
> > +    }
> > +}
> > +
> > +static grub_dhcp6_options_t
> > +grub_dhcp6_options_get (const struct grub_net_dhcp6_packet *v6h,
> > +                     grub_size_t size)
> > +{
> > +  grub_dhcp6_options_t options;
> > +
> > +  if (size < sizeof (*v6h))
> > +    {
> > +      grub_error (GRUB_ERR_OUT_OF_RANGE, N_("DHCPv6 packet size too
> small"));
> > +      return NULL;
> > +    }
> > +
> > +  options =3D grub_zalloc (sizeof(*options));
> > +  if (!options)
> > +    return NULL;
> > +
> > +  foreach_dhcp6_option ((const struct grub_net_dhcp6_option
> *)v6h->dhcp_options,
> > +                    size - sizeof (*v6h), parse_dhcp6_option, options)=
;
> > +
> > +  return options;
> > +}
> > +
> > +static void
> > +grub_dhcp6_options_free (grub_dhcp6_options_t options)
> > +{
> > +  if (options->client_duid)
> > +    grub_free (options->client_duid);
> > +  if (options->server_duid)
> > +    grub_free (options->server_duid);
> > +  if (options->ia_addr)
> > +    grub_free (options->ia_addr);
> > +  if (options->dns_server_addrs)
> > +    grub_free (options->dns_server_addrs);
> > +  if (options->boot_file_proto)
> > +    grub_free (options->boot_file_proto);
> > +  if (options->boot_file_server_ip)
> > +    grub_free (options->boot_file_server_ip);
> > +  if (options->boot_file_path)
> > +    grub_free (options->boot_file_path);
> > +
> > +  grub_free (options);
> > +}
> > +
> > +static grub_dhcp6_session_t grub_dhcp6_sessions;
> > +#define FOR_DHCP6_SESSIONS_SAFE(var, next) FOR_LIST_ELEMENTS_SAFE (var=
,
> next, grub_dhcp6_sessions)
> > +#define FOR_DHCP6_SESSIONS(var) FOR_LIST_ELEMENTS (var,
> grub_dhcp6_sessions)
> > +
> > +static void
> > +grub_net_configure_by_dhcp6_info (const char *name,
> > +       struct grub_net_card *card,
> > +       grub_dhcp6_options_t dhcp6,
> > +       int is_def,
> > +       int flags,
> > +       struct grub_net_network_level_interface **ret_inf)
> > +{
> > +  grub_net_network_level_netaddress_t netaddr;
> > +  struct grub_net_network_level_interface *inf;
> > +
> > +  if (dhcp6->ia_addr)
> > +    {
> > +      inf =3D grub_net_add_addr (name, card, dhcp6->ia_addr,
> &card->default_address, flags);
> > +
> > +      netaddr.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > +      netaddr.ipv6.base[0] =3D dhcp6->ia_addr->ipv6[0];
> > +      netaddr.ipv6.base[1] =3D 0;
> > +      netaddr.ipv6.masksize =3D 64;
> > +      grub_net_add_route (name, netaddr, inf);
> > +
> > +      if (ret_inf)
> > +     *ret_inf =3D inf;
> > +    }
> > +
> > +  if (dhcp6->dns_server_addrs)
> > +    {
> > +      grub_uint16_t i;
> > +
> > +      for (i =3D 0; i < dhcp6->num_dns_server; ++i)
> > +     grub_net_add_dns_server (dhcp6->dns_server_addrs + i);
> > +    }
> > +
> > +  if (dhcp6->boot_file_path)
> > +    grub_env_set_net_property (name, "boot_file", dhcp6->boot_file_pat=
h,
> > +                       grub_strlen (dhcp6->boot_file_path));
> > +
> > +  if (is_def && dhcp6->boot_file_server_ip)
> > +    {
> > +      grub_net_default_server =3D grub_strdup
> (dhcp6->boot_file_server_ip);
> > +      grub_env_set ("net_default_interface", name);
> > +      grub_env_export ("net_default_interface");
> > +    }
> > +}
> > +
> > +static void
> > +grub_dhcp6_session_add (struct grub_net_network_level_interface *iface=
,
> > +                     grub_uint32_t iaid)
> > +{
> > +  grub_dhcp6_session_t se;
> > +  struct grub_datetime date;
> > +  grub_err_t err;
> > +  grub_int64_t t =3D 0;
> > +
> > +  se =3D grub_malloc (sizeof (*se));
> > +
> > +  err =3D grub_get_datetime (&date);
> > +  if (err || !grub_datetime2unixtime (&date, &t))
> > +    {
> > +      grub_errno =3D GRUB_ERR_NONE;
> > +      t =3D 0;
> > +    }
> > +
> > +  se->iface =3D iface;
> > +  se->iaid =3D iaid;
> > +  se->transaction_id =3D t;
> > +  se->start_time =3D grub_get_time_ms ();
> > +  se->duid.type =3D grub_cpu_to_be16_compile_time (3) ;
> > +  se->duid.hw_type =3D grub_cpu_to_be16_compile_time (1);
> > +  grub_memcpy (&se->duid.hwaddr, &iface->hwaddress.mac, sizeof
> (se->duid.hwaddr));
> > +  se->adv =3D NULL;
> > +  se->reply =3D NULL;
> > +  grub_list_push (GRUB_AS_LIST_P (&grub_dhcp6_sessions), GRUB_AS_LIST
> (se));
> > +}
> > +
> > +static void
> > +grub_dhcp6_session_remove (grub_dhcp6_session_t se)
> > +{
> > +  grub_list_remove (GRUB_AS_LIST (se));
> > +  if (se->adv)
> > +    grub_dhcp6_options_free (se->adv);
> > +  if (se->reply)
> > +    grub_dhcp6_options_free (se->reply);
> > +  grub_free (se);
> > +}
> > +
> > +static void
> > +grub_dhcp6_session_remove_all (void)
> > +{
> > +  grub_dhcp6_session_t se, next;
> > +
> > +  FOR_DHCP6_SESSIONS_SAFE (se, next)
> > +    {
> > +      grub_dhcp6_session_remove (se);
> > +    }
> > +  grub_dhcp6_sessions =3D NULL;
> > +}
> > +
> > +static grub_err_t
> > +grub_dhcp6_session_configure_network (grub_dhcp6_session_t se)
> > +{
> > +  char *name;
> > +
> > +  name =3D grub_xasprintf ("%s:dhcp6", se->iface->card->name);
> > +  if (!name)
> > +    return grub_errno;
> > +
> > +  grub_net_configure_by_dhcp6_info (name, se->iface->card, se->reply,
> 1, 0, 0);
> > +  grub_free (name);
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +static grub_err_t
> > +grub_dhcp6_session_send_request (grub_dhcp6_session_t se)
> > +{
> > +  struct grub_net_buff *nb;
> > +  struct grub_net_dhcp6_option *opt;
> > +  struct grub_net_dhcp6_packet *v6h;
> > +  struct grub_net_dhcp6_option_iana *ia_na;
> > +  struct grub_net_dhcp6_option_iaaddr *iaaddr;
> > +  struct udphdr *udph;
> > +  grub_net_network_level_address_t multicast;
> > +  grub_net_link_level_address_t ll_multicast;
> > +  grub_uint64_t elapsed;
> > +  struct grub_net_network_level_interface *inf =3D se->iface;
> > +  grub_dhcp6_options_t dhcp6 =3D se->adv;
> > +  grub_err_t err =3D GRUB_ERR_NONE;
> > +
> > +  multicast.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > +  multicast.ipv6[0] =3D grub_cpu_to_be64_compile_time (0xff02ULL << 48=
);
> > +  multicast.ipv6[1] =3D grub_cpu_to_be64_compile_time (0x10002ULL);
> > +
> > +  err =3D grub_net_link_layer_resolve (inf, &multicast, &ll_multicast)=
;
> > +  if (err)
> > +    return err;
> > +
> > +  nb =3D grub_netbuff_alloc (GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE);
> > +
> > +  if (!nb)
> > +    return grub_errno;
> > +
> > +  err =3D grub_netbuff_reserve (nb,
> GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE);
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +
> > +  err =3D grub_netbuff_push (nb, dhcp6->client_duid_len + sizeof (*opt=
));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +  opt =3D (struct grub_net_dhcp6_option *)nb->data;
> > +  opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_CLIENTID);
> > +  opt->len =3D grub_cpu_to_be16 (dhcp6->client_duid_len);
> > +  grub_memcpy (opt->data, dhcp6->client_duid , dhcp6->client_duid_len)=
;
> > +
> > +  err =3D grub_netbuff_push (nb, dhcp6->server_duid_len + sizeof (*opt=
));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +  opt =3D (struct grub_net_dhcp6_option *)nb->data;
> > +  opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_SERVERID);
> > +  opt->len =3D grub_cpu_to_be16 (dhcp6->server_duid_len);
> > +  grub_memcpy (opt->data, dhcp6->server_duid , dhcp6->server_duid_len)=
;
> > +
> > +  err =3D grub_netbuff_push (nb, sizeof (*ia_na) + sizeof (*opt));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +
> > +  if (dhcp6->ia_addr)
> > +    {
> > +      err =3D grub_netbuff_push (nb, sizeof(*iaaddr) + sizeof (*opt));
> > +      if (err)
> > +     {
> > +       grub_netbuff_free (nb);
> > +       return err;
> > +     }
> > +    }
> > +  opt =3D (struct grub_net_dhcp6_option *)nb->data;
> > +  opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_IA_NA);
> > +  opt->len =3D grub_cpu_to_be16 (sizeof (*ia_na));
> > +  if (dhcp6->ia_addr)
> > +    opt->len +=3D grub_cpu_to_be16 (sizeof(*iaaddr) + sizeof (*opt));
> > +
> > +  ia_na =3D (struct grub_net_dhcp6_option_iana *)opt->data;
> > +  ia_na->iaid =3D grub_cpu_to_be32 (dhcp6->iaid);
> > +
> > +  ia_na->t1 =3D grub_cpu_to_be32 (dhcp6->t1);
> > +  ia_na->t2 =3D grub_cpu_to_be32 (dhcp6->t2);
> > +
> > +  if (dhcp6->ia_addr)
> > +    {
> > +      opt =3D (struct grub_net_dhcp6_option *)ia_na->data;
> > +      opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_IAADDR);
> > +      opt->len =3D grub_cpu_to_be16 (sizeof (*iaaddr));
> > +      iaaddr =3D (struct grub_net_dhcp6_option_iaaddr *)opt->data;
> > +      grub_set_unaligned64 (iaaddr->addr, dhcp6->ia_addr->ipv6[0]);
> > +      grub_set_unaligned64 (iaaddr->addr + 8, dhcp6->ia_addr->ipv6[1])=
;
> > +
> > +      iaaddr->preferred_lifetime =3D grub_cpu_to_be32
> (dhcp6->preferred_lifetime);
> > +      iaaddr->valid_lifetime =3D grub_cpu_to_be32 (dhcp6->valid_lifeti=
me);
> > +    }
> > +
> > +  err =3D grub_netbuff_push (nb, sizeof (*opt) + 2 * sizeof
> (grub_uint16_t));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +
> > +  opt =3D (struct grub_net_dhcp6_option*) nb->data;
> > +  opt->code =3D grub_cpu_to_be16_compile_time (GRUB_NET_DHCP6_OPTION_O=
RO);
> > +  opt->len =3D grub_cpu_to_be16_compile_time (2 * sizeof (grub_uint16_=
t));
> > +  grub_set_unaligned16 (opt->data, grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_BOOTFILE_URL));
> > +  grub_set_unaligned16 (opt->data + 2, grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_DNS_SERVERS));
> > +
> > +  err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (grub_uint16_t=
));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +  opt =3D (struct grub_net_dhcp6_option*) nb->data;
> > +  opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_ELAPSED_TIME);
> > +  opt->len =3D grub_cpu_to_be16_compile_time (sizeof (grub_uint16_t));
> > +
> > +  /* the time is expressed in hundredths of a second */
> > +  elapsed =3D grub_divmod64 (grub_get_time_ms () - se->start_time, 10,=
 0);
> > +
> > +  if (elapsed > 0xffff)
> > +    elapsed =3D 0xffff;
> > +
> > +  grub_set_unaligned16 (opt->data,  grub_cpu_to_be16
> ((grub_uint16_t)elapsed));
> > +
> > +  err =3D grub_netbuff_push (nb, sizeof (*v6h));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +
> > +  v6h =3D (struct grub_net_dhcp6_packet *) nb->data;
> > +  v6h->message_type =3D GRUB_NET_DHCP6_REQUEST;
> > +  v6h->transaction_id =3D se->transaction_id;
> > +
> > +  err =3D grub_netbuff_push (nb, sizeof (*udph));
> > +  if (err)
> > +    {
> > +      grub_netbuff_free (nb);
> > +      return err;
> > +    }
> > +
> > +  udph =3D (struct udphdr *) nb->data;
> > +  udph->src =3D grub_cpu_to_be16_compile_time (DHCP6_CLIENT_PORT);
> > +  udph->dst =3D grub_cpu_to_be16_compile_time (DHCP6_SERVER_PORT);
> > +  udph->chksum =3D 0;
> > +  udph->len =3D grub_cpu_to_be16 (nb->tail - nb->data);
> > +
> > +  udph->chksum =3D grub_net_ip_transport_checksum (nb, GRUB_NET_IP_UDP=
,
> > +                                              &inf->address,
> > +                                              &multicast);
> > +  err =3D grub_net_send_ip_packet (inf, &multicast, &ll_multicast, nb,
> > +                              GRUB_NET_IP_UDP);
> > +
> > +  grub_netbuff_free (nb);
> > +
> > +  return err;
> > +}
> > +
> > +struct grub_net_network_level_interface *
> > +grub_net_configure_by_dhcpv6_reply (const char *name,
> > +     struct grub_net_card *card,
> > +     grub_net_interface_flags_t flags,
> > +     const struct grub_net_dhcp6_packet *v6h,
> > +     grub_size_t size,
> > +     int is_def,
> > +     char **device, char **path)
> > +{
> > +  struct grub_net_network_level_interface *inf;
> > +  grub_dhcp6_options_t dhcp6;
> > +  int mask =3D -1;
> > +
> > +  dhcp6 =3D grub_dhcp6_options_get (v6h, size);
> > +  if (!dhcp6)
> > +    {
> > +      grub_print_error ();
> > +      return NULL;
> > +    }
> > +
> > +  grub_net_configure_by_dhcp6_info (name, card, dhcp6, is_def, flags,
> &inf);
> > +
> > +  if (device && dhcp6->boot_file_proto && dhcp6->boot_file_server_ip)
> > +    {
> > +      *device =3D grub_xasprintf ("%s,%s", dhcp6->boot_file_proto,
> dhcp6->boot_file_server_ip);
> > +      grub_print_error ();
> > +    }
> > +  if (path && dhcp6->boot_file_path)
> > +    {
> > +      *path =3D grub_strdup (dhcp6->boot_file_path);
> > +      grub_print_error ();
> > +      if (*path)
> > +     {
> > +       char *slash;
> > +       slash =3D grub_strrchr (*path, '/');
> > +       if (slash)
> > +         *slash =3D 0;
> > +       else
> > +         **path =3D 0;
> > +     }
> > +    }
> > +
> > +  grub_dhcp6_options_free (dhcp6);
> > +
> > +  if (inf)
> > +    grub_net_add_ipv6_local (inf, mask);
> > +
> > +  return inf;
> > +}
> > +
> >  /*
> >   * This is called directly from net/ip.c:handle_dgram(), because those
> >   * BOOTP/DHCP packets are a bit special due to their improper
> > @@ -678,6 +1348,77 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
> >      }
> >  }
> >
> > +grub_err_t
> > +grub_net_process_dhcp6 (struct grub_net_buff *nb,
> > +                       struct grub_net_card *card __attribute__
> ((unused)))
> > +{
> > +  const struct grub_net_dhcp6_packet *v6h;
> > +  grub_dhcp6_session_t se;
> > +  grub_size_t size;
> > +  grub_dhcp6_options_t options;
> > +
> > +  v6h =3D (const struct grub_net_dhcp6_packet *) nb->data;
> > +  size =3D nb->tail - nb->data;
> > +
> > +  options =3D grub_dhcp6_options_get (v6h, size);
> > +  if (!options)
> > +    return grub_errno;
> > +
> > +  if (!options->client_duid || !options->server_duid ||
> !options->ia_addr)
> > +    {
> > +      grub_dhcp6_options_free (options);
> > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Bad DHCPv6 Packet");
> > +    }
> > +
> > +  FOR_DHCP6_SESSIONS (se)
> > +    {
> > +      if (se->transaction_id =3D=3D v6h->transaction_id &&
> > +         grub_memcmp (options->client_duid, &se->duid, sizeof
> (se->duid)) =3D=3D 0 &&
> > +         se->iaid =3D=3D options->iaid)
> > +       break;
> > +    }
> > +
> > +  if (!se)
> > +    {
> > +      grub_dprintf ("bootp", "DHCPv6 session not found\n");
> > +      grub_dhcp6_options_free (options);
> > +      return GRUB_ERR_NONE;
> > +    }
> > +
> > +  if (v6h->message_type =3D=3D GRUB_NET_DHCP6_ADVERTISE)
> > +    {
> > +      if (se->adv)
> > +       {
> > +         grub_dprintf ("bootp", "Skipped DHCPv6 Advertised .. \n");
> > +         grub_dhcp6_options_free (options);
> > +         return GRUB_ERR_NONE;
> > +       }
> > +
> > +      se->adv =3D options;
> > +      return grub_dhcp6_session_send_request (se);
> > +    }
> > +  else if (v6h->message_type =3D=3D GRUB_NET_DHCP6_REPLY)
> > +    {
> > +      if (!se->adv)
> > +       {
> > +         grub_dprintf ("bootp", "Skipped DHCPv6 Reply .. \n");
> > +         grub_dhcp6_options_free (options);
> > +         return GRUB_ERR_NONE;
> > +       }
> > +
> > +      se->reply =3D options;
> > +      grub_dhcp6_session_configure_network (se);
> > +      grub_dhcp6_session_remove (se);
> > +      return GRUB_ERR_NONE;
> > +    }
> > +  else
> > +    {
> > +      grub_dhcp6_options_free (options);
> > +    }
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> >  static grub_err_t
> >  grub_cmd_dhcpopt (struct grub_command *cmd __attribute__ ((unused)),
> >                 int argc, char **args)
> > @@ -903,180 +1644,174 @@ grub_cmd_bootp (struct grub_command *cmd
> __attribute__ ((unused)),
> >    return err;
> >  }
> >
> > -static grub_command_t cmd_getdhcp, cmd_bootp, cmd_dhcp;
> > -
> > -struct grub_net_network_level_interface *
> > -grub_net_configure_by_dhcpv6_ack (const char *name,
> > -                               struct grub_net_card *card,
> > -                               grub_net_interface_flags_t flags
> > -                                 __attribute__((__unused__)),
> > -                               const grub_net_link_level_address_t
> *hwaddr,
> > -                               const struct grub_net_dhcpv6_packet
> *packet,
> > -                               int is_def, char **device, char **path)
> > +static grub_err_t
> > +grub_cmd_bootp6 (struct grub_command *cmd __attribute__ ((unused)),
> > +                 int argc, char **args)
> >  {
> > -  struct grub_net_network_level_interface *inter =3D NULL;
> > -  struct grub_net_network_level_address addr;
> > -  int mask =3D -1;
> > -
> > -  if (!device || !path)
> > -    return NULL;
> > -
> > -  *device =3D 0;
> > -  *path =3D 0;
> > -
> > -  grub_dprintf ("net", "mac address is %02x:%02x:%02x:%02x:%02x:%02x\n=
",
> > -             hwaddr->mac[0], hwaddr->mac[1], hwaddr->mac[2],
> > -             hwaddr->mac[3], hwaddr->mac[4], hwaddr->mac[5]);
> > -
> > -  if (is_def)
> > -    grub_net_default_server =3D 0;
> > -
> > -  if (is_def && !grub_net_default_server && packet)
> > -    {
> > -      const grub_uint8_t *options =3D packet->dhcp_options;
> > -      unsigned int option_max =3D 1024 - OFFSET_OF (dhcp_options, pack=
et);
> > -      unsigned int i;
> > -
> > -      for (i =3D 0; i < option_max - sizeof (grub_net_dhcpv6_option_t)=
; )
> > -     {
> > -       grub_uint16_t num, len;
> > -       grub_net_dhcpv6_option_t *opt =3D
> > -         (grub_net_dhcpv6_option_t *)(options + i);
> > -
> > -       num =3D grub_be_to_cpu16(opt->option_num);
> > -       len =3D grub_be_to_cpu16(opt->option_len);
> > +  struct grub_net_card *card;
> > +  grub_uint32_t iaid =3D 0;
> > +  int interval;
> > +  grub_err_t err;
> > +  grub_dhcp6_session_t se;
> >
> > -       grub_dprintf ("net", "got dhcpv6 option %d len %d\n", num, len)=
;
> > +  err =3D GRUB_ERR_NONE;
> >
> > -       if (len =3D=3D 0)
> > -         break;
> > +  FOR_NET_CARDS (card)
> > +  {
> > +    struct grub_net_network_level_interface *iface;
> >
> > -       if (len + i > 1024)
> > -         break;
> > +    if (argc > 0 && grub_strcmp (card->name, args[0]) !=3D 0)
> > +      continue;
> >
> > -       if (num =3D=3D GRUB_NET_DHCP6_BOOTFILE_URL)
> > -         {
> > -           char *scheme, *userinfo, *host, *file;
> > -           char *tmp;
> > -           int hostlen;
> > -           int port;
> > -           int rc =3D extract_url_info ((const char *)opt->option_data=
,
> > -                                      (grub_size_t)len,
> > -                                      &scheme, &userinfo, &host, &port=
,
> > -                                      &file);
> > -           if (rc < 0)
> > -             continue;
> > -
> > -           /* right now this only handles tftp. */
> > -           if (grub_strcmp("tftp", scheme))
> > -             {
> > -               grub_free (scheme);
> > -               grub_free (userinfo);
> > -               grub_free (host);
> > -               grub_free (file);
> > -               continue;
> > -             }
> > -           grub_free (userinfo);
> > -
> > -           hostlen =3D grub_strlen (host);
> > -           if (hostlen > 2 && host[0] =3D=3D '[' && host[hostlen-1] =
=3D=3D ']')
> > -             {
> > -               tmp =3D host+1;
> > -               host[hostlen-1] =3D '\0';
> > -             }
> > -           else
> > -             tmp =3D host;
> > -
> > -           *device =3D grub_xasprintf ("%s,%s", scheme, tmp);
> > -           grub_free (scheme);
> > -           grub_free (host);
> > -
> > -           if (file && *file)
> > -             {
> > -               tmp =3D grub_strrchr (file, '/');
> > -               if (tmp)
> > -                 *(tmp+1) =3D '\0';
> > -               else
> > -                 file[0] =3D '\0';
> > -             }
> > -           else if (!file)
> > -             file =3D grub_strdup ("");
> > -
> > -           if (file[0] =3D=3D '/')
> > -             {
> > -               *path =3D grub_strdup (file+1);
> > -               grub_free (file);
> > -             }
> > -           else
> > -             *path =3D file;
> > -         }
> > -       else if (num =3D=3D GRUB_NET_DHCP6_IA_NA)
> > -         {
> > -           const grub_net_dhcpv6_option_t *ia_na_opt;
> > -           const grub_net_dhcpv6_opt_ia_na_t *ia_na =3D
> > -             (const grub_net_dhcpv6_opt_ia_na_t *)opt;
> > -           unsigned int left =3D len - OFFSET_OF (options, ia_na);
> > -           unsigned int j;
> > -
> > -           if ((grub_uint8_t *)ia_na + left >
> > -               (grub_uint8_t *)options + option_max)
> > -             left -=3D ((grub_uint8_t *)ia_na + left)
> > -                     - ((grub_uint8_t *)options + option_max);
> > -
> > -           if (len < OFFSET_OF (option_data, opt)
> > -                     + sizeof (grub_net_dhcpv6_option_t))
> > -             {
> > -               grub_dprintf ("net",
> > -                             "found dhcpv6 ia_na option with no
> address\n");
> > -               continue;
> > -             }
> > -
> > -           for (j =3D 0; left > sizeof (grub_net_dhcpv6_option_t); )
> > -             {
> > -               ia_na_opt =3D (const grub_net_dhcpv6_option_t *)
> > -                            (ia_na->options + j);
> > -               grub_uint16_t ia_na_opt_num, ia_na_opt_len;
> > -
> > -               ia_na_opt_num =3D grub_be_to_cpu16 (ia_na_opt->option_n=
um);
> > -               ia_na_opt_len =3D grub_be_to_cpu16 (ia_na_opt->option_l=
en);
> > -               if (ia_na_opt_len =3D=3D 0)
> > -                 break;
> > -               if (j + ia_na_opt_len > left)
> > -                 break;
> > -               if (ia_na_opt_num =3D=3D GRUB_NET_DHCP6_IA_ADDRESS)
> > -                 {
> > -                   const grub_net_dhcpv6_opt_ia_address_t *ia_addr;
> > -
> > -                   ia_addr =3D (const grub_net_dhcpv6_opt_ia_address_t=
 *)
> > -                              ia_na_opt;
> > -                   addr.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > -                   grub_memcpy(addr.ipv6, ia_addr->ipv6_address,
> > -                               sizeof (ia_addr->ipv6_address));
> > -                   inter =3D grub_net_add_addr (name, card, &addr,
> hwaddr, 0);
> > -                 }
> > -
> > -               j +=3D ia_na_opt_len;
> > -               left -=3D ia_na_opt_len;
> > -             }
> > -         }
> > +    iface =3D grub_net_ipv6_get_link_local (card, &card->default_addre=
ss);
> > +    if (!iface)
> > +      {
> > +       grub_dhcp6_session_remove_all ();
> > +       return grub_errno;
> > +      }
> >
> > -       i +=3D len + 4;
> > -     }
> > +    grub_dhcp6_session_add (iface, iaid++);
> > +  }
> >
> > -      grub_print_error ();
> > +  for (interval =3D 200; interval < 10000; interval *=3D 2)
> > +    {
> > +      int done =3D 1;
> > +
> > +      FOR_DHCP6_SESSIONS (se)
> > +       {
> > +         struct grub_net_buff *nb;
> > +         struct grub_net_dhcp6_option *opt;
> > +         struct grub_net_dhcp6_packet *v6h;
> > +         struct grub_net_dhcp6_option_duid_ll *duid;
> > +         struct grub_net_dhcp6_option_iana *ia_na;
> > +         grub_net_network_level_address_t multicast;
> > +         grub_net_link_level_address_t ll_multicast;
> > +         struct udphdr *udph;
> > +
> > +         multicast.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > +         multicast.ipv6[0] =3D grub_cpu_to_be64_compile_time (0xff02UL=
L
> << 48);
> > +         multicast.ipv6[1] =3D grub_cpu_to_be64_compile_time (0x10002U=
LL);
> > +
> > +         err =3D grub_net_link_layer_resolve (se->iface,
> > +                   &multicast, &ll_multicast);
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             return err;
> > +           }
> > +
> > +         nb =3D grub_netbuff_alloc
> (GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE);
> > +
> > +         if (!nb)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             return grub_errno;
> > +           }
> > +
> > +         err =3D grub_netbuff_reserve (nb,
> GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE);
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             grub_netbuff_free (nb);
> > +             return err;
> > +           }
> > +
> > +         err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof
> (grub_uint16_t));
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             grub_netbuff_free (nb);
> > +             return err;
> > +           }
> > +
> > +         opt =3D (struct grub_net_dhcp6_option *)nb->data;
> > +         opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_ELAPSED_TIME);
> > +         opt->len =3D grub_cpu_to_be16_compile_time (sizeof
> (grub_uint16_t));
> > +         grub_set_unaligned16 (opt->data, 0);
> > +
> > +         err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (*duid)=
);
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             grub_netbuff_free (nb);
> > +             return err;
> > +           }
> > +
> > +         opt =3D (struct grub_net_dhcp6_option *)nb->data;
> > +         opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_CLIENTID);
> > +         opt->len =3D grub_cpu_to_be16 (sizeof (*duid));
> > +
> > +         duid =3D (struct grub_net_dhcp6_option_duid_ll *) opt->data;
> > +         grub_memcpy (duid, &se->duid, sizeof (*duid));
> > +
> > +         err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (*ia_na=
));
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             grub_netbuff_free (nb);
> > +             return err;
> > +           }
> > +
> > +         opt =3D (struct grub_net_dhcp6_option *)nb->data;
> > +         opt->code =3D grub_cpu_to_be16_compile_time
> (GRUB_NET_DHCP6_OPTION_IA_NA);
> > +         opt->len =3D grub_cpu_to_be16 (sizeof (*ia_na));
> > +         ia_na =3D (struct grub_net_dhcp6_option_iana *)opt->data;
> > +         ia_na->iaid =3D grub_cpu_to_be32 (se->iaid);
> > +         ia_na->t1 =3D 0;
> > +         ia_na->t2 =3D 0;
> > +
> > +         err =3D grub_netbuff_push (nb, sizeof (*v6h));
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             grub_netbuff_free (nb);
> > +             return err;
> > +           }
> > +
> > +         v6h =3D (struct grub_net_dhcp6_packet *)nb->data;
> > +         v6h->message_type =3D GRUB_NET_DHCP6_SOLICIT;
> > +         v6h->transaction_id =3D se->transaction_id;
> > +
> > +         grub_netbuff_push (nb, sizeof (*udph));
> > +
> > +         udph =3D (struct udphdr *) nb->data;
> > +         udph->src =3D grub_cpu_to_be16_compile_time (DHCP6_CLIENT_POR=
T);
> > +         udph->dst =3D grub_cpu_to_be16_compile_time (DHCP6_SERVER_POR=
T);
> > +         udph->chksum =3D 0;
> > +         udph->len =3D grub_cpu_to_be16 (nb->tail - nb->data);
> > +
> > +         udph->chksum =3D grub_net_ip_transport_checksum (nb,
> GRUB_NET_IP_UDP,
> > +                           &se->iface->address, &multicast);
> > +
> > +         err =3D grub_net_send_ip_packet (se->iface, &multicast,
> > +                   &ll_multicast, nb, GRUB_NET_IP_UDP);
> > +         done =3D 0;
> > +         grub_netbuff_free (nb);
> > +
> > +         if (err)
> > +           {
> > +             grub_dhcp6_session_remove_all ();
> > +             return err;
> > +           }
> > +       }
> > +      if (!done)
> > +       grub_net_poll_cards (interval, 0);
> >      }
> >
> > -  if (is_def)
> > +  FOR_DHCP6_SESSIONS (se)
> >      {
> > -      grub_env_set ("net_default_interface", name);
> > -      grub_env_export ("net_default_interface");
> > +      grub_error_push ();
> > +      err =3D grub_error (GRUB_ERR_FILE_NOT_FOUND,
> > +                       N_("couldn't autoconfigure %s"),
> > +                       se->iface->card->name);
> >      }
> >
> > -    if (inter)
> > -      grub_net_add_ipv6_local (inter, mask);
> > -    return inter;
> > +  grub_dhcp6_session_remove_all ();
> > +
> > +  return err;
> >  }
> >
> > +static grub_command_t cmd_getdhcp, cmd_bootp, cmd_dhcp, cmd_bootp6;
> >
> >  void
> >  grub_bootp_init (void)
> > @@ -1090,11 +1825,15 @@ grub_bootp_init (void)
> >    cmd_getdhcp =3D grub_register_command ("net_get_dhcp_option",
> grub_cmd_dhcpopt,
> >                                      N_("VAR INTERFACE NUMBER
> DESCRIPTION"),
> >                                      N_("retrieve DHCP option and save
> it into VAR. If VAR is - then print the value."));
> > +  cmd_bootp6 =3D grub_register_command ("net_bootp6", grub_cmd_bootp6,
> > +                                  N_("[CARD]"),
> > +                                  N_("perform a DHCPv6
> autoconfiguration"));
> >  }
> >
> >  void
> >  grub_bootp_fini (void)
> >  {
> > +  grub_unregister_command (cmd_bootp6);
> >    grub_unregister_command (cmd_getdhcp);
> >    grub_unregister_command (cmd_bootp);
> >    grub_unregister_command (cmd_dhcp);
> > diff --git a/grub-core/net/drivers/efi/efinet.c
> b/grub-core/net/drivers/efi/efinet.c
> > index 2af8742f9..3e2432fb6 100644
> > --- a/grub-core/net/drivers/efi/efinet.c
> > +++ b/grub-core/net/drivers/efi/efinet.c
> > @@ -410,9 +410,6 @@ grub_efi_net_config_real (grub_efi_handle_t hnd,
> char **device,
> >      pxe_mode =3D pxe->mode;
> >      if (pxe_mode->using_ipv6)
> >        {
> > -     grub_net_link_level_address_t hwaddr;
> > -     struct grub_net_network_level_interface *intf;
> > -
> >       grub_dprintf ("efinet", "using ipv6 and dhcpv6\n");
> >       grub_dprintf ("efinet", "dhcp_ack_received: %s%s\n",
> >                     pxe_mode->dhcp_ack_received ? "yes" : "no",
> > @@ -420,14 +417,13 @@ grub_efi_net_config_real (grub_efi_handle_t hnd,
> char **device,
> >       if (!pxe_mode->dhcp_ack_received)
> >         continue;
> >
> > -     hwaddr.type =3D GRUB_NET_LINK_LEVEL_PROTOCOL_ETHERNET;
> > -     grub_memcpy (hwaddr.mac,
> > -                  card->efi_net->mode->current_address,
> > -                  sizeof (hwaddr.mac));
> > -
> > -     inter =3D grub_net_configure_by_dhcpv6_ack (card->name, card, 0,
> &hwaddr,
> > -           (const struct grub_net_dhcpv6_packet
> *)&pxe_mode->dhcp_ack.dhcpv6,
> > -           1, device, path);
> > +     inter =3D grub_net_configure_by_dhcpv6_reply (card->name, card, 0=
,
> > +                                                 (struct
> grub_net_dhcp6_packet *)
> > +                                                 &pxe_mode->dhcp_ack,
> > +                                                 sizeof
> (pxe_mode->dhcp_ack),
> > +                                                 1, device, path);
> > +     if (grub_errno)
> > +       grub_print_error ();
> >       if (inter && device && path)
> >         grub_dprintf ("efinet", "device: `%s' path: `%s'\n", *device,
> *path);
> >        }
> > diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c
> > index 3c3d0be0e..f967618e5 100644
> > --- a/grub-core/net/ip.c
> > +++ b/grub-core/net/ip.c
> > @@ -240,6 +240,45 @@ handle_dgram (struct grub_net_buff *nb,
> >    {
> >      struct udphdr *udph;
> >      udph =3D (struct udphdr *) nb->data;
> > +
> > +    if (proto =3D=3D GRUB_NET_IP_UDP && udph->dst =3D=3D
> grub_cpu_to_be16_compile_time (DHCP6_CLIENT_PORT))
> > +      {
> > +     if (udph->chksum)
> > +       {
> > +         grub_uint16_t chk, expected;
> > +         chk =3D udph->chksum;
> > +         udph->chksum =3D 0;
> > +         expected =3D grub_net_ip_transport_checksum (nb,
> > +                                                    GRUB_NET_IP_UDP,
> > +                                                    source,
> > +                                                    dest);
> > +         if (expected !=3D chk)
> > +           {
> > +             grub_dprintf ("net", "Invalid UDP checksum. "
> > +                           "Expected %x, got %x\n",
> > +                           grub_be_to_cpu16 (expected),
> > +                           grub_be_to_cpu16 (chk));
> > +             grub_netbuff_free (nb);
> > +             return GRUB_ERR_NONE;
> > +           }
> > +         udph->chksum =3D chk;
> > +       }
> > +
> > +     err =3D grub_netbuff_pull (nb, sizeof (*udph));
> > +     if (err)
> > +       {
> > +         grub_netbuff_free (nb);
> > +         return err;
> > +       }
> > +
> > +     err =3D grub_net_process_dhcp6 (nb, card);
> > +     if (err)
> > +       grub_print_error ();
> > +
> > +     grub_netbuff_free (nb);
> > +     return GRUB_ERR_NONE;
> > +      }
> > +
> >      if (proto =3D=3D GRUB_NET_IP_UDP && grub_be_to_cpu16 (udph->dst) =
=3D=3D 68)
> >        {
> >       const struct grub_net_bootp_packet *bootp;
> > diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> > index c6d702831..c1b869db5 100644
> > --- a/include/grub/efi/api.h
> > +++ b/include/grub/efi/api.h
> > @@ -1570,7 +1570,7 @@ typedef struct grub_efi_pxe_ip_filter
> >  {
> >    grub_efi_uint8_t filters;
> >    grub_efi_uint8_t ip_count;
> > -  grub_efi_uint8_t reserved;
> > +  grub_efi_uint16_t reserved;
> >    grub_efi_ip_address_t ip_list[GRUB_EFI_PXE_MAX_IPCNT];
> >  } grub_efi_pxe_ip_filter_t;
> >
> > diff --git a/include/grub/net.h b/include/grub/net.h
> > index bf8430a63..ff901b96e 100644
> > --- a/include/grub/net.h
> > +++ b/include/grub/net.h
> > @@ -450,50 +450,65 @@ struct grub_net_bootp_packet
> >    grub_uint8_t vendor[0];
> >  } GRUB_PACKED;
> >
> > -enum
> > -  {
> > -    GRUB_NET_DHCP6_IA_NA =3D 3,
> > -    GRUB_NET_DHCP6_IA_ADDRESS =3D 5,
> > -    GRUB_NET_DHCP6_BOOTFILE_URL =3D 59,
> > -  };
> > -
> > -struct grub_net_dhcpv6_option
> > +struct grub_net_dhcp6_packet
> >  {
> > -  grub_uint16_t option_num;
> > -  grub_uint16_t option_len;
> > -  grub_uint8_t option_data[];
> > +  grub_uint32_t message_type:8;
> > +  grub_uint32_t transaction_id:24;
> > +  grub_uint8_t dhcp_options[0];
> >  } GRUB_PACKED;
> > -typedef struct grub_net_dhcpv6_option grub_net_dhcpv6_option_t;
> >
> > -struct grub_net_dhcpv6_opt_ia_na
> > -{
> > -  grub_uint16_t option_num;
> > -  grub_uint16_t option_len;
> > +struct grub_net_dhcp6_option {
> > +  grub_uint16_t code;
> > +  grub_uint16_t len;
> > +  grub_uint8_t data[0];
> > +} GRUB_PACKED;
> > +
> > +struct grub_net_dhcp6_option_iana {
> >    grub_uint32_t iaid;
> >    grub_uint32_t t1;
> >    grub_uint32_t t2;
> > -  grub_uint8_t options[];
> > +  grub_uint8_t data[0];
> >  } GRUB_PACKED;
> > -typedef struct grub_net_dhcpv6_opt_ia_na grub_net_dhcpv6_opt_ia_na_t;
> >
> > -struct grub_net_dhcpv6_opt_ia_address
> > -{
> > -  grub_uint16_t option_num;
> > -  grub_uint16_t option_len;
> > -  grub_uint64_t ipv6_address[2];
> > +struct grub_net_dhcp6_option_iaaddr {
> > +  grub_uint8_t addr[16];
> >    grub_uint32_t preferred_lifetime;
> >    grub_uint32_t valid_lifetime;
> > -  grub_uint8_t options[];
> > +  grub_uint8_t data[0];
> >  } GRUB_PACKED;
> > -typedef struct grub_net_dhcpv6_opt_ia_address
> grub_net_dhcpv6_opt_ia_address_t;
> >
> > -struct grub_net_dhcpv6_packet
> > +struct grub_net_dhcp6_option_duid_ll
> >  {
> > -  grub_uint32_t message_type:8;
> > -  grub_uint32_t transaction_id:24;
> > -  grub_uint8_t dhcp_options[1024];
> > +  grub_uint16_t type;
> > +  grub_uint16_t hw_type;
> > +  grub_uint8_t hwaddr[6];
> >  } GRUB_PACKED;
> > -typedef struct grub_net_dhcpv6_packet grub_net_dhcpv6_packet_t;
> > +
> > +enum
> > +  {
> > +    GRUB_NET_DHCP6_SOLICIT =3D 1,
> > +    GRUB_NET_DHCP6_ADVERTISE =3D 2,
> > +    GRUB_NET_DHCP6_REQUEST =3D 3,
> > +    GRUB_NET_DHCP6_REPLY =3D 7
> > +  };
> > +
> > +enum
> > +  {
> > +    DHCP6_CLIENT_PORT =3D 546,
> > +    DHCP6_SERVER_PORT =3D 547
> > +  };
> > +
> > +enum
> > +  {
> > +    GRUB_NET_DHCP6_OPTION_CLIENTID =3D 1,
> > +    GRUB_NET_DHCP6_OPTION_SERVERID =3D 2,
> > +    GRUB_NET_DHCP6_OPTION_IA_NA =3D 3,
> > +    GRUB_NET_DHCP6_OPTION_IAADDR =3D 5,
> > +    GRUB_NET_DHCP6_OPTION_ORO =3D 6,
> > +    GRUB_NET_DHCP6_OPTION_ELAPSED_TIME =3D 8,
> > +    GRUB_NET_DHCP6_OPTION_DNS_SERVERS =3D 23,
> > +    GRUB_NET_DHCP6_OPTION_BOOTFILE_URL =3D 59
> > +  };
> >
> >  #define      GRUB_NET_BOOTP_RFC1048_MAGIC_0  0x63
> >  #define      GRUB_NET_BOOTP_RFC1048_MAGIC_1  0x82
> > @@ -531,12 +546,12 @@ grub_net_configure_by_dhcp_ack (const char *name,
> >                               int is_def, char **device, char **path);
> >
> >  struct grub_net_network_level_interface *
> > -grub_net_configure_by_dhcpv6_ack (const char *name,
> > -                              struct grub_net_card *card,
> > -                              grub_net_interface_flags_t flags,
> > -                              const grub_net_link_level_address_t
> *hwaddr,
> > -                              const struct grub_net_dhcpv6_packet
> *packet,
> > -                              int is_def, char **device, char **path);
> > +grub_net_configure_by_dhcpv6_reply (const char *name,
> > +                                 struct grub_net_card *card,
> > +                                 grub_net_interface_flags_t flags,
> > +                                 const struct grub_net_dhcp6_packet *v=
6,
> > +                                 grub_size_t size,
> > +                                 int is_def, char **device, char
> **path);
> >
> >  int
> >  grub_ipv6_get_masksize(grub_uint16_t *mask);
> > @@ -553,6 +568,10 @@ void
> >  grub_net_process_dhcp (struct grub_net_buff *nb,
> >                      struct grub_net_network_level_interface *iface);
> >
> > +grub_err_t
> > +grub_net_process_dhcp6 (struct grub_net_buff *nb,
> > +                     struct grub_net_card *card);
> > +
> >  int
> >  grub_net_hwaddr_cmp (const grub_net_link_level_address_t *a,
> >                    const grub_net_link_level_address_t *b);
> > --
> > 2.46.2
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000fbac670623f26bdc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 8 oct. 2024, 10:23, Michael Chang via Grub-dev=
el &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Oct 07, 2=
024 at 12:20:55PM GMT, Leo Sandoval wrote:<br>
&gt; From: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=3D"_=
blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
&gt; <br>
&gt; Implement new net_bootp6 command for IPv6 network auto configuration v=
ia the<br>
&gt; DHCPv6 protocol (RFC3315).<br>
<br>
This would have marked the fourth attempt to upstream the patch by<br>
different people.<br>
<br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2016-08/msg00000.h=
tml" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/=
archive/html/grub-devel/2016-08/msg00000.html</a><br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00012.h=
tml" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/=
archive/html/grub-devel/2023-01/msg00012.html</a><br>
<a href=3D"https://www.mail-archive.com/grub-devel@gnu.org/msg30432.html" r=
el=3D"noreferrer noreferrer" target=3D"_blank">https://www.mail-archive.com=
/grub-devel@gnu.org/msg30432.html</a><br>
<br>
If everything is still desirable, I could help by reposting the series<br>
in a separate thread to ease the review,</blockquote></div></div><div dir=
=3D"auto">Please do</div><div dir=3D"auto"><div class=3D"gmail_quote"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex"> but I=E2=80=99m not really sure because<br>
it seems to me that upstream isn&#39;t interested in the feature.<br></bloc=
kquote></div></div><div dir=3D"auto">We&#39;re. Just our throughput is limi=
ted and patches fall through the cracks</div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" ta=
rget=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
&gt; Signed-off-by: Ken Lin &lt;<a href=3D"mailto:ken.lin@hpe.com" target=
=3D"_blank" rel=3D"noreferrer">ken.lin@hpe.com</a>&gt;<br>
&gt; [pjones: Put back our code to add a local route]<br>
&gt; Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/net/bootp.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | 1059 +++++++++++++++++++++++-----<br>
&gt;=C2=A0 grub-core/net/drivers/efi/efinet.c |=C2=A0 =C2=A018 +-<br>
&gt;=C2=A0 grub-core/net/ip.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A039 +<br>
&gt;=C2=A0 include/grub/efi/api.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 =C2=A0 2 +-<br>
&gt;=C2=A0 include/grub/net.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A091 ++-<br>
&gt;=C2=A0 5 files changed, 1001 insertions(+), 208 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c<br>
&gt; index 02d2c2614..e0aec2523 100644<br>
&gt; --- a/grub-core/net/bootp.c<br>
&gt; +++ b/grub-core/net/bootp.c<br>
&gt; @@ -24,6 +24,98 @@<br>
&gt;=C2=A0 #include &lt;grub/net/netbuff.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/net/udp.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/datetime.h&gt;<br>
&gt; +#include &lt;grub/time.h&gt;<br>
&gt; +#include &lt;grub/list.h&gt;<br>
&gt; +<br>
&gt; +static int<br>
&gt; +dissect_url (const char *url, char **proto, char **host, char **path)=
<br>
&gt; +{<br>
&gt; +=C2=A0 const char *p, *ps;<br>
&gt; +=C2=A0 grub_size_t l;<br>
&gt; +<br>
&gt; +=C2=A0 *proto =3D *host =3D *path =3D NULL;<br>
&gt; +=C2=A0 ps =3D p =3D url;<br>
&gt; +<br>
&gt; +=C2=A0 while ((p =3D grub_strchr (p, &#39;:&#39;)))<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_strlen (p) &lt; sizeof (&quot;://&quot;=
) - 1)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_memcmp (p, &quot;://&quot;, sizeof (&qu=
ot;://&quot;) - 1) =3D=3D 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D p - ps;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*proto =3D grub_malloc (l + 1);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!*proto)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (*proto, ps, l);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0(*proto)[l] =3D &#39;\0&#39;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0p +=3D=C2=A0 sizeof (&quot;://&quot;) - 1;=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 ++p;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (!*proto)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;bootp&quot;, &quot;url: %s i=
s not valid, protocol not found\n&quot;, url);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 ps =3D p;<br>
&gt; +=C2=A0 p =3D grub_strchr (p, &#39;/&#39;);<br>
&gt; +<br>
&gt; +=C2=A0 if (!p)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;bootp&quot;, &quot;url: %s i=
s not valid, host/path not found\n&quot;, url);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (*proto);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *proto =3D NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 l =3D p - ps;<br>
&gt; +<br>
&gt; +=C2=A0 if (l &gt; 2 &amp;&amp; ps[0] =3D=3D &#39;[&#39; &amp;&amp; ps=
[l - 1] =3D=3D &#39;]&#39;)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *host =3D grub_malloc (l - 1);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!*host)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (*proto);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*proto =3D NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_memcpy (*host, ps + 1, l - 2);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 (*host)[l - 2] =3D 0;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *host =3D grub_malloc (l + 1);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!*host)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (*proto);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*proto =3D NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_memcpy (*host, ps, l);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 (*host)[l] =3D 0;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 *path =3D grub_strdup (p);<br>
&gt; +=C2=A0 if (!*path)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (*host);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (*proto);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *host =3D NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *proto =3D NULL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 return 1;<br>
&gt; +}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 struct grub_dhcp_discover_options<br>
&gt;=C2=A0 {<br>
&gt; @@ -610,6 +702,584 @@ out:<br>
&gt;=C2=A0 =C2=A0 return err;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +/* The default netbuff size for sending DHCPv6 packets which should b=
e<br>
&gt; +=C2=A0 =C2=A0large enough to hold the information */<br>
&gt; +#define GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE 512<br>
&gt; +<br>
&gt; +struct grub_dhcp6_options<br>
&gt; +{<br>
&gt; +=C2=A0 grub_uint8_t *client_duid;<br>
&gt; +=C2=A0 grub_uint16_t client_duid_len;<br>
&gt; +=C2=A0 grub_uint8_t *server_duid;<br>
&gt; +=C2=A0 grub_uint16_t server_duid_len;<br>
&gt; +=C2=A0 grub_uint32_t iaid;<br>
&gt; +=C2=A0 grub_uint32_t t1;<br>
&gt; +=C2=A0 grub_uint32_t t2;<br>
&gt; +=C2=A0 grub_net_network_level_address_t *ia_addr;<br>
&gt; +=C2=A0 grub_uint32_t preferred_lifetime;<br>
&gt; +=C2=A0 grub_uint32_t valid_lifetime;<br>
&gt; +=C2=A0 grub_net_network_level_address_t *dns_server_addrs;<br>
&gt; +=C2=A0 grub_uint16_t num_dns_server;<br>
&gt; +=C2=A0 char *boot_file_proto;<br>
&gt; +=C2=A0 char *boot_file_server_ip;<br>
&gt; +=C2=A0 char *boot_file_path;<br>
&gt; +};<br>
&gt; +<br>
&gt; +typedef struct grub_dhcp6_options *grub_dhcp6_options_t;<br>
&gt; +<br>
&gt; +struct grub_dhcp6_session<br>
&gt; +{<br>
&gt; +=C2=A0 struct grub_dhcp6_session *next;<br>
&gt; +=C2=A0 struct grub_dhcp6_session **prev;<br>
&gt; +=C2=A0 grub_uint32_t iaid;<br>
&gt; +=C2=A0 grub_uint32_t transaction_id:24;<br>
&gt; +=C2=A0 grub_uint64_t start_time;<br>
&gt; +=C2=A0 struct grub_net_dhcp6_option_duid_ll duid;<br>
&gt; +=C2=A0 struct grub_net_network_level_interface *iface;<br>
&gt; +<br>
&gt; +=C2=A0 /* The associated dhcpv6 options */<br>
&gt; +=C2=A0 grub_dhcp6_options_t adv;<br>
&gt; +=C2=A0 grub_dhcp6_options_t reply;<br>
&gt; +};<br>
&gt; +<br>
&gt; +typedef struct grub_dhcp6_session *grub_dhcp6_session_t;<br>
&gt; +<br>
&gt; +typedef void (*dhcp6_option_hook_fn) (const struct grub_net_dhcp6_opt=
ion *opt, void *data);<br>
&gt; +<br>
&gt; +static void<br>
&gt; +foreach_dhcp6_option (const struct grub_net_dhcp6_option *opt, grub_s=
ize_t size,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
dhcp6_option_hook_fn hook, void *hook_data);<br>
&gt; +<br>
&gt; +static void<br>
&gt; +parse_dhcp6_iaaddr (const struct grub_net_dhcp6_option *opt, void *da=
ta)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_dhcp6_options_t dhcp6 =3D (grub_dhcp6_options_t )data;<br=
>
&gt; +<br>
&gt; +=C2=A0 grub_uint16_t code =3D grub_be_to_cpu16 (opt-&gt;code);<br>
&gt; +=C2=A0 grub_uint16_t len =3D grub_be_to_cpu16 (opt-&gt;len);<br>
&gt; +<br>
&gt; +=C2=A0 if (code =3D=3D GRUB_NET_DHCP6_OPTION_IAADDR)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 const struct grub_net_dhcp6_option_iaaddr *iaadd=
r;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 iaaddr =3D (const struct grub_net_dhcp6_option_i=
aaddr *)opt-&gt;data;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (len &lt; sizeof (*iaaddr))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &quot;DHC=
Pv6: code %u with insufficient length %u\n&quot;, code, len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!dhcp6-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;ia_addr =3D grub_malloc (sizeof(=
*dhcp6-&gt;ia_addr));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;ia_addr-&gt;type =3D GRUB_NET_NE=
TWORK_LEVEL_PROTOCOL_IPV6;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;ia_addr-&gt;ipv6[0] =3D grub_get=
_unaligned64 (iaaddr-&gt;addr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;ia_addr-&gt;ipv6[1] =3D grub_get=
_unaligned64 (iaaddr-&gt;addr + 8);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;preferred_lifetime =3D grub_be_t=
o_cpu32 (iaaddr-&gt;preferred_lifetime);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;valid_lifetime =3D grub_be_to_cp=
u32 (iaaddr-&gt;valid_lifetime);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +parse_dhcp6_option (const struct grub_net_dhcp6_option *opt, void *da=
ta)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_dhcp6_options_t dhcp6 =3D (grub_dhcp6_options_t)data;<br>
&gt; +=C2=A0 grub_uint16_t code =3D grub_be_to_cpu16 (opt-&gt;code);<br>
&gt; +=C2=A0 grub_uint16_t len =3D grub_be_to_cpu16 (opt-&gt;len);<br>
&gt; +<br>
&gt; +=C2=A0 switch (code)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 case GRUB_NET_DHCP6_OPTION_CLIENTID:<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (dhcp6-&gt;client_duid || !len)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &q=
uot;Skipped DHCPv6 CLIENTID with length %u\n&quot;, len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0dhcp6-&gt;client_duid =3D grub_malloc (len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_memcpy (dhcp6-&gt;client_duid, opt-&gt;data,=
 len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0dhcp6-&gt;client_duid_len =3D len;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 case GRUB_NET_DHCP6_OPTION_SERVERID:<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (dhcp6-&gt;server_duid || !len)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &q=
uot;Skipped DHCPv6 SERVERID with length %u\n&quot;, len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0dhcp6-&gt;server_duid =3D grub_malloc (len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_memcpy (dhcp6-&gt;server_duid, opt-&gt;data,=
 len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0dhcp6-&gt;server_duid_len =3D len;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 case GRUB_NET_DHCP6_OPTION_IA_NA:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_net_dhcp6_option_iana *i=
a_na;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t data_len;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (dhcp6-&gt;iaid || len &lt; sizeof (*ia=
_na))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&qu=
ot;, &quot;Skipped DHCPv6 IA_NA with length %u\n&quot;, len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na =3D (const struct grub_net_dhcp6_opt=
ion_iana *)opt-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;iaid =3D grub_be_to_cpu32 (ia_na=
-&gt;iaid);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;t1 =3D grub_be_to_cpu32 (ia_na-&=
gt;t1);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;t2 =3D grub_be_to_cpu32 (ia_na-&=
gt;t2);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0data_len =3D len - sizeof (*ia_na);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (data_len)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0foreach_dhcp6_option ((const struct=
 grub_net_dhcp6_option *)ia_na-&gt;data, data_len, parse_dhcp6_iaaddr, dhcp=
6);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 case GRUB_NET_DHCP6_OPTION_DNS_SERVERS:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_uint8_t *po;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t ln;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_network_level_address_t *la;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!len || len &amp; 0xf)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&qu=
ot;, &quot;Skip invalid length DHCPv6 DNS_SERVERS \n&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;num_dns_server =3D ln =3D len &g=
t;&gt; 4;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0dhcp6-&gt;dns_server_addrs =3D la =3D grub=
_zalloc (ln * sizeof (*la));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0for (po =3D opt-&gt;data; ln &gt; 0; po +=
=3D 0x10, la++, ln--)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0la-&gt;type =3D GRUB_NET_NET=
WORK_LEVEL_PROTOCOL_IPV6;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0la-&gt;ipv6[0] =3D grub_get_=
unaligned64 (po);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0la-&gt;ipv6[1] =3D grub_get_=
unaligned64 (po + 8);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0la-&gt;option =3D DNS_OPTION=
_PREFER_IPV6;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 case GRUB_NET_DHCP6_OPTION_BOOTFILE_URL:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0dissect_url ((const char *)opt-&gt;data,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
&amp;dhcp6-&gt;boot_file_proto,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
&amp;dhcp6-&gt;boot_file_server_ip,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
&amp;dhcp6-&gt;boot_file_path);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 default:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +foreach_dhcp6_option (const struct grub_net_dhcp6_option *opt, grub_s=
ize_t size, dhcp6_option_hook_fn hook, void *hook_data)<br>
&gt; +{<br>
&gt; +=C2=A0 while (size)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint16_t code, len;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (size &lt; sizeof (*opt))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &quot;DHC=
Pv6: Options stopped with remaining size %&quot; PRIxGRUB_SIZE &quot;\n&quo=
t;, size);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 size -=3D sizeof (*opt);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 len =3D grub_be_to_cpu16 (opt-&gt;len);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 code =3D grub_be_to_cpu16 (opt-&gt;code);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (size &lt; len)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &quot;DHC=
Pv6: Options stopped at out of bound length %u for option %u\n&quot;, len, =
code);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!len)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &quot;DHC=
Pv6: Options stopped at zero length option %u\n&quot;, code);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (hook)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hook (opt, hook_data);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0size -=3D len;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0opt =3D (const struct grub_net_dhcp6_optio=
n *)((grub_uint8_t *)opt + len + sizeof (*opt));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_dhcp6_options_t<br>
&gt; +grub_dhcp6_options_get (const struct grub_net_dhcp6_packet *v6h,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0grub_size_t size)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_dhcp6_options_t options;<br>
&gt; +<br>
&gt; +=C2=A0 if (size &lt; sizeof (*v6h))<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_RANGE, N_(&quot;DHCP=
v6 packet size too small&quot;));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 options =3D grub_zalloc (sizeof(*options));<br>
&gt; +=C2=A0 if (!options)<br>
&gt; +=C2=A0 =C2=A0 return NULL;<br>
&gt; +<br>
&gt; +=C2=A0 foreach_dhcp6_option ((const struct grub_net_dhcp6_option *)v6=
h-&gt;dhcp_options,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 size - sizeof (*v6h), parse_dhcp6_option, options);<br>
&gt; +<br>
&gt; +=C2=A0 return options;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +grub_dhcp6_options_free (grub_dhcp6_options_t options)<br>
&gt; +{<br>
&gt; +=C2=A0 if (options-&gt;client_duid)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;client_duid);<br>
&gt; +=C2=A0 if (options-&gt;server_duid)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;server_duid);<br>
&gt; +=C2=A0 if (options-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;ia_addr);<br>
&gt; +=C2=A0 if (options-&gt;dns_server_addrs)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;dns_server_addrs);<br>
&gt; +=C2=A0 if (options-&gt;boot_file_proto)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;boot_file_proto);<br>
&gt; +=C2=A0 if (options-&gt;boot_file_server_ip)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;boot_file_server_ip);<br>
&gt; +=C2=A0 if (options-&gt;boot_file_path)<br>
&gt; +=C2=A0 =C2=A0 grub_free (options-&gt;boot_file_path);<br>
&gt; +<br>
&gt; +=C2=A0 grub_free (options);<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_dhcp6_session_t grub_dhcp6_sessions;<br>
&gt; +#define FOR_DHCP6_SESSIONS_SAFE(var, next) FOR_LIST_ELEMENTS_SAFE (va=
r, next, grub_dhcp6_sessions)<br>
&gt; +#define FOR_DHCP6_SESSIONS(var) FOR_LIST_ELEMENTS (var, grub_dhcp6_se=
ssions)<br>
&gt; +<br>
&gt; +static void<br>
&gt; +grub_net_configure_by_dhcp6_info (const char *name,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_card *card,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_options_t dhcp6,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int is_def,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int flags,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_network_level_interface **=
ret_inf)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_net_network_level_netaddress_t netaddr;<br>
&gt; +=C2=A0 struct grub_net_network_level_interface *inf;<br>
&gt; +<br>
&gt; +=C2=A0 if (dhcp6-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 inf =3D grub_net_add_addr (name, card, dhcp6-&gt=
;ia_addr, &amp;card-&gt;default_address, flags);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 netaddr.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL=
_IPV6;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 netaddr.ipv6.base[0] =3D dhcp6-&gt;ia_addr-&gt;i=
pv6[0];<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 netaddr.ipv6.base[1] =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 netaddr.ipv6.masksize =3D 64;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_net_add_route (name, netaddr, inf);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (ret_inf)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0*ret_inf =3D inf;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (dhcp6-&gt;dns_server_addrs)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint16_t i;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; dhcp6-&gt;num_dns_server; +=
+i)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_net_add_dns_server (dhcp6-&gt;dns_server_add=
rs + i);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (dhcp6-&gt;boot_file_path)<br>
&gt; +=C2=A0 =C2=A0 grub_env_set_net_property (name, &quot;boot_file&quot;,=
 dhcp6-&gt;boot_file_path,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0grub_strlen (dhcp6-&gt;boot_file_path));<br>
&gt; +<br>
&gt; +=C2=A0 if (is_def &amp;&amp; dhcp6-&gt;boot_file_server_ip)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_net_default_server =3D grub_strdup (dhcp6-&=
gt;boot_file_server_ip);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_env_set (&quot;net_default_interface&quot;,=
 name);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_env_export (&quot;net_default_interface&quo=
t;);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +grub_dhcp6_session_add (struct grub_net_network_level_interface *ifac=
e,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0grub_uint32_t iaid)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_dhcp6_session_t se;<br>
&gt; +=C2=A0 struct grub_datetime date;<br>
&gt; +=C2=A0 grub_err_t err;<br>
&gt; +=C2=A0 grub_int64_t t =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 se =3D grub_malloc (sizeof (*se));<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_get_datetime (&amp;date);<br>
&gt; +=C2=A0 if (err || !grub_datetime2unixtime (&amp;date, &amp;t))<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 t =3D 0;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 se-&gt;iface =3D iface;<br>
&gt; +=C2=A0 se-&gt;iaid =3D iaid;<br>
&gt; +=C2=A0 se-&gt;transaction_id =3D t;<br>
&gt; +=C2=A0 se-&gt;start_time =3D grub_get_time_ms ();<br>
&gt; +=C2=A0 se-&gt;duid.type =3D grub_cpu_to_be16_compile_time (3) ;<br>
&gt; +=C2=A0 se-&gt;duid.hw_type =3D grub_cpu_to_be16_compile_time (1);<br>
&gt; +=C2=A0 grub_memcpy (&amp;se-&gt;duid.hwaddr, &amp;iface-&gt;hwaddress=
.mac, sizeof (se-&gt;duid.hwaddr));<br>
&gt; +=C2=A0 se-&gt;adv =3D NULL;<br>
&gt; +=C2=A0 se-&gt;reply =3D NULL;<br>
&gt; +=C2=A0 grub_list_push (GRUB_AS_LIST_P (&amp;grub_dhcp6_sessions), GRU=
B_AS_LIST (se));<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +grub_dhcp6_session_remove (grub_dhcp6_session_t se)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_list_remove (GRUB_AS_LIST (se));<br>
&gt; +=C2=A0 if (se-&gt;adv)<br>
&gt; +=C2=A0 =C2=A0 grub_dhcp6_options_free (se-&gt;adv);<br>
&gt; +=C2=A0 if (se-&gt;reply)<br>
&gt; +=C2=A0 =C2=A0 grub_dhcp6_options_free (se-&gt;reply);<br>
&gt; +=C2=A0 grub_free (se);<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +grub_dhcp6_session_remove_all (void)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_dhcp6_session_t se, next;<br>
&gt; +<br>
&gt; +=C2=A0 FOR_DHCP6_SESSIONS_SAFE (se, next)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dhcp6_session_remove (se);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 grub_dhcp6_sessions =3D NULL;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +grub_dhcp6_session_configure_network (grub_dhcp6_session_t se)<br>
&gt; +{<br>
&gt; +=C2=A0 char *name;<br>
&gt; +<br>
&gt; +=C2=A0 name =3D grub_xasprintf (&quot;%s:dhcp6&quot;, se-&gt;iface-&g=
t;card-&gt;name);<br>
&gt; +=C2=A0 if (!name)<br>
&gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; +<br>
&gt; +=C2=A0 grub_net_configure_by_dhcp6_info (name, se-&gt;iface-&gt;card,=
 se-&gt;reply, 1, 0, 0);<br>
&gt; +=C2=A0 grub_free (name);<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +grub_dhcp6_session_send_request (grub_dhcp6_session_t se)<br>
&gt; +{<br>
&gt; +=C2=A0 struct grub_net_buff *nb;<br>
&gt; +=C2=A0 struct grub_net_dhcp6_option *opt;<br>
&gt; +=C2=A0 struct grub_net_dhcp6_packet *v6h;<br>
&gt; +=C2=A0 struct grub_net_dhcp6_option_iana *ia_na;<br>
&gt; +=C2=A0 struct grub_net_dhcp6_option_iaaddr *iaaddr;<br>
&gt; +=C2=A0 struct udphdr *udph;<br>
&gt; +=C2=A0 grub_net_network_level_address_t multicast;<br>
&gt; +=C2=A0 grub_net_link_level_address_t ll_multicast;<br>
&gt; +=C2=A0 grub_uint64_t elapsed;<br>
&gt; +=C2=A0 struct grub_net_network_level_interface *inf =3D se-&gt;iface;=
<br>
&gt; +=C2=A0 grub_dhcp6_options_t dhcp6 =3D se-&gt;adv;<br>
&gt; +=C2=A0 grub_err_t err =3D GRUB_ERR_NONE;<br>
&gt; +<br>
&gt; +=C2=A0 multicast.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;<br>
&gt; +=C2=A0 multicast.ipv6[0] =3D grub_cpu_to_be64_compile_time (0xff02ULL=
 &lt;&lt; 48);<br>
&gt; +=C2=A0 multicast.ipv6[1] =3D grub_cpu_to_be64_compile_time (0x10002UL=
L);<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_net_link_layer_resolve (inf, &amp;multicast, &amp=
;ll_multicast);<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 return err;<br>
&gt; +<br>
&gt; +=C2=A0 nb =3D grub_netbuff_alloc (GRUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SI=
ZE);<br>
&gt; +<br>
&gt; +=C2=A0 if (!nb)<br>
&gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_reserve (nb, GRUB_DHCP6_DEFAULT_NETBUFF_A=
LLOC_SIZE);<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, dhcp6-&gt;client_duid_len + siz=
eof (*opt));<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 opt =3D (struct grub_net_dhcp6_option *)nb-&gt;data;<br>
&gt; +=C2=A0 opt-&gt;code =3D grub_cpu_to_be16_compile_time (GRUB_NET_DHCP6=
_OPTION_CLIENTID);<br>
&gt; +=C2=A0 opt-&gt;len =3D grub_cpu_to_be16 (dhcp6-&gt;client_duid_len);<=
br>
&gt; +=C2=A0 grub_memcpy (opt-&gt;data, dhcp6-&gt;client_duid , dhcp6-&gt;c=
lient_duid_len);<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, dhcp6-&gt;server_duid_len + siz=
eof (*opt));<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 opt =3D (struct grub_net_dhcp6_option *)nb-&gt;data;<br>
&gt; +=C2=A0 opt-&gt;code =3D grub_cpu_to_be16_compile_time (GRUB_NET_DHCP6=
_OPTION_SERVERID);<br>
&gt; +=C2=A0 opt-&gt;len =3D grub_cpu_to_be16 (dhcp6-&gt;server_duid_len);<=
br>
&gt; +=C2=A0 grub_memcpy (opt-&gt;data, dhcp6-&gt;server_duid , dhcp6-&gt;s=
erver_duid_len);<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, sizeof (*ia_na) + sizeof (*opt)=
);<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (dhcp6-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 err =3D grub_netbuff_push (nb, sizeof(*iaaddr) +=
 sizeof (*opt));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 opt =3D (struct grub_net_dhcp6_option *)nb-&gt;data;<br>
&gt; +=C2=A0 opt-&gt;code =3D grub_cpu_to_be16_compile_time (GRUB_NET_DHCP6=
_OPTION_IA_NA);<br>
&gt; +=C2=A0 opt-&gt;len =3D grub_cpu_to_be16 (sizeof (*ia_na));<br>
&gt; +=C2=A0 if (dhcp6-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 opt-&gt;len +=3D grub_cpu_to_be16 (sizeof(*iaaddr) + si=
zeof (*opt));<br>
&gt; +<br>
&gt; +=C2=A0 ia_na =3D (struct grub_net_dhcp6_option_iana *)opt-&gt;data;<b=
r>
&gt; +=C2=A0 ia_na-&gt;iaid =3D grub_cpu_to_be32 (dhcp6-&gt;iaid);<br>
&gt; +<br>
&gt; +=C2=A0 ia_na-&gt;t1 =3D grub_cpu_to_be32 (dhcp6-&gt;t1);<br>
&gt; +=C2=A0 ia_na-&gt;t2 =3D grub_cpu_to_be32 (dhcp6-&gt;t2);<br>
&gt; +<br>
&gt; +=C2=A0 if (dhcp6-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 opt =3D (struct grub_net_dhcp6_option *)ia_na-&g=
t;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 opt-&gt;code =3D grub_cpu_to_be16_compile_time (=
GRUB_NET_DHCP6_OPTION_IAADDR);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 opt-&gt;len =3D grub_cpu_to_be16 (sizeof (*iaadd=
r));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 iaaddr =3D (struct grub_net_dhcp6_option_iaaddr =
*)opt-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned64 (iaaddr-&gt;addr, dhcp6-&gt=
;ia_addr-&gt;ipv6[0]);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_set_unaligned64 (iaaddr-&gt;addr + 8, dhcp6=
-&gt;ia_addr-&gt;ipv6[1]);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 iaaddr-&gt;preferred_lifetime =3D grub_cpu_to_be=
32 (dhcp6-&gt;preferred_lifetime);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 iaaddr-&gt;valid_lifetime =3D grub_cpu_to_be32 (=
dhcp6-&gt;valid_lifetime);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, sizeof (*opt) + 2 * sizeof (gru=
b_uint16_t));<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 opt =3D (struct grub_net_dhcp6_option*) nb-&gt;data;<br>
&gt; +=C2=A0 opt-&gt;code =3D grub_cpu_to_be16_compile_time (GRUB_NET_DHCP6=
_OPTION_ORO);<br>
&gt; +=C2=A0 opt-&gt;len =3D grub_cpu_to_be16_compile_time (2 * sizeof (gru=
b_uint16_t));<br>
&gt; +=C2=A0 grub_set_unaligned16 (opt-&gt;data, grub_cpu_to_be16_compile_t=
ime (GRUB_NET_DHCP6_OPTION_BOOTFILE_URL));<br>
&gt; +=C2=A0 grub_set_unaligned16 (opt-&gt;data + 2, grub_cpu_to_be16_compi=
le_time (GRUB_NET_DHCP6_OPTION_DNS_SERVERS));<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (grub_ui=
nt16_t));<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 opt =3D (struct grub_net_dhcp6_option*) nb-&gt;data;<br>
&gt; +=C2=A0 opt-&gt;code =3D grub_cpu_to_be16_compile_time (GRUB_NET_DHCP6=
_OPTION_ELAPSED_TIME);<br>
&gt; +=C2=A0 opt-&gt;len =3D grub_cpu_to_be16_compile_time (sizeof (grub_ui=
nt16_t));<br>
&gt; +<br>
&gt; +=C2=A0 /* the time is expressed in hundredths of a second */<br>
&gt; +=C2=A0 elapsed =3D grub_divmod64 (grub_get_time_ms () - se-&gt;start_=
time, 10, 0);<br>
&gt; +<br>
&gt; +=C2=A0 if (elapsed &gt; 0xffff)<br>
&gt; +=C2=A0 =C2=A0 elapsed =3D 0xffff;<br>
&gt; +<br>
&gt; +=C2=A0 grub_set_unaligned16 (opt-&gt;data,=C2=A0 grub_cpu_to_be16 ((g=
rub_uint16_t)elapsed));<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, sizeof (*v6h));<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 v6h =3D (struct grub_net_dhcp6_packet *) nb-&gt;data;<br>
&gt; +=C2=A0 v6h-&gt;message_type =3D GRUB_NET_DHCP6_REQUEST;<br>
&gt; +=C2=A0 v6h-&gt;transaction_id =3D se-&gt;transaction_id;<br>
&gt; +<br>
&gt; +=C2=A0 err =3D grub_netbuff_push (nb, sizeof (*udph));<br>
&gt; +=C2=A0 if (err)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 udph =3D (struct udphdr *) nb-&gt;data;<br>
&gt; +=C2=A0 udph-&gt;src =3D grub_cpu_to_be16_compile_time (DHCP6_CLIENT_P=
ORT);<br>
&gt; +=C2=A0 udph-&gt;dst =3D grub_cpu_to_be16_compile_time (DHCP6_SERVER_P=
ORT);<br>
&gt; +=C2=A0 udph-&gt;chksum =3D 0;<br>
&gt; +=C2=A0 udph-&gt;len =3D grub_cpu_to_be16 (nb-&gt;tail - nb-&gt;data);=
<br>
&gt; +<br>
&gt; +=C2=A0 udph-&gt;chksum =3D grub_net_ip_transport_checksum (nb, GRUB_N=
ET_IP_UDP,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &amp;inf-&gt;address,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &amp;multicast);<br>
&gt; +=C2=A0 err =3D grub_net_send_ip_packet (inf, &amp;multicast, &amp;ll_=
multicast, nb,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_NET_IP_UDP);<br>
&gt; +<br>
&gt; +=C2=A0 grub_netbuff_free (nb);<br>
&gt; +<br>
&gt; +=C2=A0 return err;<br>
&gt; +}<br>
&gt; +<br>
&gt; +struct grub_net_network_level_interface *<br>
&gt; +grub_net_configure_by_dhcpv6_reply (const char *name,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0struct grub_net_card *card,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_net_interface_flags_t flags,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0const struct grub_net_dhcp6_packet *v6h,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_size_t size,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0int is_def,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0char **device, char **path)<br>
&gt; +{<br>
&gt; +=C2=A0 struct grub_net_network_level_interface *inf;<br>
&gt; +=C2=A0 grub_dhcp6_options_t dhcp6;<br>
&gt; +=C2=A0 int mask =3D -1;<br>
&gt; +<br>
&gt; +=C2=A0 dhcp6 =3D grub_dhcp6_options_get (v6h, size);<br>
&gt; +=C2=A0 if (!dhcp6)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 grub_net_configure_by_dhcp6_info (name, card, dhcp6, is_def, f=
lags, &amp;inf);<br>
&gt; +<br>
&gt; +=C2=A0 if (device &amp;&amp; dhcp6-&gt;boot_file_proto &amp;&amp; dhc=
p6-&gt;boot_file_server_ip)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *device =3D grub_xasprintf (&quot;%s,%s&quot;, d=
hcp6-&gt;boot_file_proto, dhcp6-&gt;boot_file_server_ip);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 if (path &amp;&amp; dhcp6-&gt;boot_file_path)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 *path =3D grub_strdup (dhcp6-&gt;boot_file_path)=
;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (*path)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0char *slash;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0slash =3D grub_strrchr (*path, &#39;/&#39;=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (slash)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*slash =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0**path =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 grub_dhcp6_options_free (dhcp6);<br>
&gt; +<br>
&gt; +=C2=A0 if (inf)<br>
&gt; +=C2=A0 =C2=A0 grub_net_add_ipv6_local (inf, mask);<br>
&gt; +<br>
&gt; +=C2=A0 return inf;<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 /*<br>
&gt;=C2=A0 =C2=A0* This is called directly from net/ip.c:handle_dgram(), be=
cause those<br>
&gt;=C2=A0 =C2=A0* BOOTP/DHCP packets are a bit special due to their improp=
er<br>
&gt; @@ -678,6 +1348,77 @@ grub_net_process_dhcp (struct grub_net_buff *nb,=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +grub_err_t<br>
&gt; +grub_net_process_dhcp6 (struct grub_net_buff *nb,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0struct grub_net_card *card __attribute__ ((unused)))<br>
&gt; +{<br>
&gt; +=C2=A0 const struct grub_net_dhcp6_packet *v6h;<br>
&gt; +=C2=A0 grub_dhcp6_session_t se;<br>
&gt; +=C2=A0 grub_size_t size;<br>
&gt; +=C2=A0 grub_dhcp6_options_t options;<br>
&gt; +<br>
&gt; +=C2=A0 v6h =3D (const struct grub_net_dhcp6_packet *) nb-&gt;data;<br=
>
&gt; +=C2=A0 size =3D nb-&gt;tail - nb-&gt;data;<br>
&gt; +<br>
&gt; +=C2=A0 options =3D grub_dhcp6_options_get (v6h, size);<br>
&gt; +=C2=A0 if (!options)<br>
&gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; +<br>
&gt; +=C2=A0 if (!options-&gt;client_duid || !options-&gt;server_duid || !o=
ptions-&gt;ia_addr)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dhcp6_options_free (options);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;=
Bad DHCPv6 Packet&quot;);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 FOR_DHCP6_SESSIONS (se)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (se-&gt;transaction_id =3D=3D v6h-&gt;transac=
tion_id &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcmp (options-&gt;client_dui=
d, &amp;se-&gt;duid, sizeof (se-&gt;duid)) =3D=3D 0 &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0se-&gt;iaid =3D=3D options-&gt;iaid=
)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (!se)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;bootp&quot;, &quot;DHCPv6 se=
ssion not found\n&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dhcp6_options_free (options);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (v6h-&gt;message_type =3D=3D GRUB_NET_DHCP6_ADVERTISE)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (se-&gt;adv)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &q=
uot;Skipped DHCPv6 Advertised .. \n&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_options_free (options);<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 se-&gt;adv =3D options;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return grub_dhcp6_session_send_request (se);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else if (v6h-&gt;message_type =3D=3D GRUB_NET_DHCP6_REPLY)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!se-&gt;adv)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;bootp&quot;, &q=
uot;Skipped DHCPv6 Reply .. \n&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_options_free (options);<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 se-&gt;reply =3D options;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dhcp6_session_configure_network (se);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dhcp6_session_remove (se);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_dhcp6_options_free (options);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 static grub_err_t<br>
&gt;=C2=A0 grub_cmd_dhcpopt (struct grub_command *cmd __attribute__ ((unuse=
d)),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int argc,=
 char **args)<br>
&gt; @@ -903,180 +1644,174 @@ grub_cmd_bootp (struct grub_command *cmd __at=
tribute__ ((unused)),<br>
&gt;=C2=A0 =C2=A0 return err;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -static grub_command_t cmd_getdhcp, cmd_bootp, cmd_dhcp;<br>
&gt; -<br>
&gt; -struct grub_net_network_level_interface *<br>
&gt; -grub_net_configure_by_dhcpv6_ack (const char *name,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_card *card,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_interface_flags_t flags<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__attribute__((__unused__)=
),<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_net_link_level_address=
_t *hwaddr,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_net_dhcpv6_pack=
et *packet,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int is_def, char **device, char *=
*path)<br>
&gt; +static grub_err_t<br>
&gt; +grub_cmd_bootp6 (struct grub_command *cmd __attribute__ ((unused)),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int arg=
c, char **args)<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 struct grub_net_network_level_interface *inter =3D NULL;<br>
&gt; -=C2=A0 struct grub_net_network_level_address addr;<br>
&gt; -=C2=A0 int mask =3D -1;<br>
&gt; -<br>
&gt; -=C2=A0 if (!device || !path)<br>
&gt; -=C2=A0 =C2=A0 return NULL;<br>
&gt; -<br>
&gt; -=C2=A0 *device =3D 0;<br>
&gt; -=C2=A0 *path =3D 0;<br>
&gt; -<br>
&gt; -=C2=A0 grub_dprintf (&quot;net&quot;, &quot;mac address is %02x:%02x:=
%02x:%02x:%02x:%02x\n&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hwaddr-&gt;mac[0], hw=
addr-&gt;mac[1], hwaddr-&gt;mac[2],<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hwaddr-&gt;mac[3], hw=
addr-&gt;mac[4], hwaddr-&gt;mac[5]);<br>
&gt; -<br>
&gt; -=C2=A0 if (is_def)<br>
&gt; -=C2=A0 =C2=A0 grub_net_default_server =3D 0;<br>
&gt; -<br>
&gt; -=C2=A0 if (is_def &amp;&amp; !grub_net_default_server &amp;&amp; pack=
et)<br>
&gt; -=C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 const grub_uint8_t *options =3D packet-&gt;dhcp_=
options;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 unsigned int option_max =3D 1024 - OFFSET_OF (dh=
cp_options, packet);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 unsigned int i;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; option_max - sizeof (grub_n=
et_dhcpv6_option_t); )<br>
&gt; -=C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t num, len;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_dhcpv6_option_t *opt =3D<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(grub_net_dhcpv6_option_t *)(option=
s + i);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0num =3D grub_be_to_cpu16(opt-&gt;option_nu=
m);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0len =3D grub_be_to_cpu16(opt-&gt;option_le=
n);<br>
&gt; +=C2=A0 struct grub_net_card *card;<br>
&gt; +=C2=A0 grub_uint32_t iaid =3D 0;<br>
&gt; +=C2=A0 int interval;<br>
&gt; +=C2=A0 grub_err_t err;<br>
&gt; +=C2=A0 grub_dhcp6_session_t se;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;net&quot;, &quot;got d=
hcpv6 option %d len %d\n&quot;, num, len);<br>
&gt; +=C2=A0 err =3D GRUB_ERR_NONE;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (len =3D=3D 0)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 FOR_NET_CARDS (card)<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 struct grub_net_network_level_interface *iface;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (len + i &gt; 1024)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 if (argc &gt; 0 &amp;&amp; grub_strcmp (card-&gt;name, =
args[0]) !=3D 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 continue;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (num =3D=3D GRUB_NET_DHCP6_BOOTFILE_URL=
)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *scheme, *userinfo, *ho=
st, *file;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *tmp;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int hostlen;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int port;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int rc =3D extract_url_info =
((const char *)opt-&gt;option_data,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_size_=
t)len,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;scheme=
, &amp;userinfo, &amp;host, &amp;port,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;file);=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (rc &lt; 0)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* right now this only handl=
es tftp. */<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strcmp(&quot;tftp&q=
uot;, scheme))<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (sch=
eme);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (use=
rinfo);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (hos=
t);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fil=
e);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (userinfo);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hostlen =3D grub_strlen (hos=
t);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (hostlen &gt; 2 &amp;&amp=
; host[0] =3D=3D &#39;[&#39; &amp;&amp; host[hostlen-1] =3D=3D &#39;]&#39;)=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D host+1=
;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0host[hostlen-1=
] =3D &#39;\0&#39;;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D host;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*device =3D grub_xasprintf (=
&quot;%s,%s&quot;, scheme, tmp);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (scheme);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (host);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (file &amp;&amp; *file)<b=
r>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_s=
trrchr (file, &#39;/&#39;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (tmp)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*(tmp+1=
) =3D &#39;\0&#39;;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file[0]=
 =3D &#39;\0&#39;;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (!file)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file =3D grub_strdup =
(&quot;&quot;);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (file[0] =3D=3D &#39;/&#3=
9;)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*path =3D grub=
_strdup (file+1);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fil=
e);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*path =3D file;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (num =3D=3D GRUB_NET_DHCP6_IA_NA)<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_net_dhcpv6_option=
_t *ia_na_opt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_net_dhcpv6_opt_ia=
_na_t *ia_na =3D<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(const grub_net_dhcpv=
6_opt_ia_na_t *)opt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int left =3D len - =
OFFSET_OF (options, ia_na);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int j;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((grub_uint8_t *)ia_na + =
left &gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(grub_uint8_t =
*)options + option_max)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0left -=3D ((grub_uint=
8_t *)ia_na + left)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0- ((grub_uint8_t *)options + option_max);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (len &lt; OFFSET_OF (opti=
on_data, opt)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0+ sizeof (grub_net_dhcpv6_option_t))<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (=
&quot;net&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;found dhcpv6 ia_na option with no =
address\n&quot;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (j =3D 0; left &gt; size=
of (grub_net_dhcpv6_option_t); )<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na_opt =3D =
(const grub_net_dhcpv6_option_t *)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (ia_na-&gt;options + j);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t =
ia_na_opt_num, ia_na_opt_len;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na_opt_num =
=3D grub_be_to_cpu16 (ia_na_opt-&gt;option_num);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na_opt_len =
=3D grub_be_to_cpu16 (ia_na_opt-&gt;option_len);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ia_na_opt_=
len =3D=3D 0)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (j + ia_na_=
opt_len &gt; left)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ia_na_opt_=
num =3D=3D GRUB_NET_DHCP6_IA_ADDRESS)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
const grub_net_dhcpv6_opt_ia_address_t *ia_addr;<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
ia_addr =3D (const grub_net_dhcpv6_opt_ia_address_t *)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ia_na_opt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
addr.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
grub_memcpy(addr.ipv6, ia_addr-&gt;ipv6_address,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (ia_addr-&gt;ipv6_address)=
);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
inter =3D grub_net_add_addr (name, card, &amp;addr, hwaddr, 0);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0j +=3D ia_na_o=
pt_len;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0left -=3D ia_n=
a_opt_len;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 iface =3D grub_net_ipv6_get_link_local (card, &amp;card=
-&gt;default_address);<br>
&gt; +=C2=A0 =C2=A0 if (!iface)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_remove_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0i +=3D len + 4;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 grub_dhcp6_session_add (iface, iaid++);<br>
&gt; +=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
&gt; +=C2=A0 for (interval =3D 200; interval &lt; 10000; interval *=3D 2)<b=
r>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 int done =3D 1;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 FOR_DHCP6_SESSIONS (se)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_buff *nb;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_dhcp6_option *opt;<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_dhcp6_packet *v6h;<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_dhcp6_option_duid_l=
l *duid;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_dhcp6_option_iana *=
ia_na;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_network_level_address_t mu=
lticast;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_link_level_address_t ll_mu=
lticast;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct udphdr *udph;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0multicast.type =3D GRUB_NET_NETWORK=
_LEVEL_PROTOCOL_IPV6;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0multicast.ipv6[0] =3D grub_cpu_to_b=
e64_compile_time (0xff02ULL &lt;&lt; 48);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0multicast.ipv6[1] =3D grub_cpu_to_b=
e64_compile_time (0x10002ULL);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_net_link_layer_resolve=
 (se-&gt;iface,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
&amp;multicast, &amp;ll_multicast);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nb =3D grub_netbuff_alloc (GRUB_DHC=
P6_DEFAULT_NETBUFF_ALLOC_SIZE);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!nb)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_netbuff_reserve (nb, G=
RUB_DHCP6_DEFAULT_NETBUFF_ALLOC_SIZE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_netbuff_push (nb, size=
of (*opt) + sizeof (grub_uint16_t));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt =3D (struct grub_net_dhcp6_opti=
on *)nb-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt-&gt;code =3D grub_cpu_to_be16_c=
ompile_time (GRUB_NET_DHCP6_OPTION_ELAPSED_TIME);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt-&gt;len =3D grub_cpu_to_be16_co=
mpile_time (sizeof (grub_uint16_t));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_set_unaligned16 (opt-&gt;data,=
 0);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_netbuff_push (nb, size=
of (*opt) + sizeof (*duid));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt =3D (struct grub_net_dhcp6_opti=
on *)nb-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt-&gt;code =3D grub_cpu_to_be16_c=
ompile_time (GRUB_NET_DHCP6_OPTION_CLIENTID);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt-&gt;len =3D grub_cpu_to_be16 (s=
izeof (*duid));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0duid =3D (struct grub_net_dhcp6_opt=
ion_duid_ll *) opt-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (duid, &amp;se-&gt;duid=
, sizeof (*duid));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_netbuff_push (nb, size=
of (*opt) + sizeof (*ia_na));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt =3D (struct grub_net_dhcp6_opti=
on *)nb-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt-&gt;code =3D grub_cpu_to_be16_c=
ompile_time (GRUB_NET_DHCP6_OPTION_IA_NA);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt-&gt;len =3D grub_cpu_to_be16 (s=
izeof (*ia_na));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na =3D (struct grub_net_dhcp6_op=
tion_iana *)opt-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na-&gt;iaid =3D grub_cpu_to_be32=
 (se-&gt;iaid);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na-&gt;t1 =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ia_na-&gt;t2 =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_netbuff_push (nb, size=
of (*v6h));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0v6h =3D (struct grub_net_dhcp6_pack=
et *)nb-&gt;data;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0v6h-&gt;message_type =3D GRUB_NET_D=
HCP6_SOLICIT;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0v6h-&gt;transaction_id =3D se-&gt;t=
ransaction_id;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_push (nb, sizeof (*udp=
h));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph =3D (struct udphdr *) nb-&gt;d=
ata;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;src =3D grub_cpu_to_be16_c=
ompile_time (DHCP6_CLIENT_PORT);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;dst =3D grub_cpu_to_be16_c=
ompile_time (DHCP6_SERVER_PORT);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;chksum =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;len =3D grub_cpu_to_be16 (=
nb-&gt;tail - nb-&gt;data);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;chksum =3D grub_net_ip_tra=
nsport_checksum (nb, GRUB_NET_IP_UDP,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;se-&gt;iface-&gt;address, &amp;multicast);=
<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_net_send_ip_packet (se=
-&gt;iface, &amp;multicast,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
&amp;ll_multicast, nb, GRUB_NET_IP_UDP);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0done =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dhcp6_session_re=
move_all ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!done)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_poll_cards (interval, 0);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 if (is_def)<br>
&gt; +=C2=A0 FOR_DHCP6_SESSIONS (se)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_env_set (&quot;net_default_interface&quot;,=
 name);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_env_export (&quot;net_default_interface&quo=
t;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_error_push ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 err =3D grub_error (GRUB_ERR_FILE_NOT_FOUND,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0N_(&quot;couldn&#39;t autoconfigure %s&quot;),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0se-&gt;iface-&gt;card-&gt;name);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 if (inter)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_net_add_ipv6_local (inter, mask);<br>
&gt; -=C2=A0 =C2=A0 return inter;<br>
&gt; +=C2=A0 grub_dhcp6_session_remove_all ();<br>
&gt; +<br>
&gt; +=C2=A0 return err;<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +static grub_command_t cmd_getdhcp, cmd_bootp, cmd_dhcp, cmd_bootp6;<b=
r>
&gt;=C2=A0 <br>
&gt;=C2=A0 void<br>
&gt;=C2=A0 grub_bootp_init (void)<br>
&gt; @@ -1090,11 +1825,15 @@ grub_bootp_init (void)<br>
&gt;=C2=A0 =C2=A0 cmd_getdhcp =3D grub_register_command (&quot;net_get_dhcp=
_option&quot;, grub_cmd_dhcpopt,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;VAR=
 INTERFACE NUMBER DESCRIPTION&quot;),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;ret=
rieve DHCP option and save it into VAR. If VAR is - then print the value.&q=
uot;));<br>
&gt; +=C2=A0 cmd_bootp6 =3D grub_register_command (&quot;net_bootp6&quot;, =
grub_cmd_bootp6,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[CARD]&quot;),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;perform a DHCPv6=
 autoconfiguration&quot;));<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 void<br>
&gt;=C2=A0 grub_bootp_fini (void)<br>
&gt;=C2=A0 {<br>
&gt; +=C2=A0 grub_unregister_command (cmd_bootp6);<br>
&gt;=C2=A0 =C2=A0 grub_unregister_command (cmd_getdhcp);<br>
&gt;=C2=A0 =C2=A0 grub_unregister_command (cmd_bootp);<br>
&gt;=C2=A0 =C2=A0 grub_unregister_command (cmd_dhcp);<br>
&gt; diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/driver=
s/efi/efinet.c<br>
&gt; index 2af8742f9..3e2432fb6 100644<br>
&gt; --- a/grub-core/net/drivers/efi/efinet.c<br>
&gt; +++ b/grub-core/net/drivers/efi/efinet.c<br>
&gt; @@ -410,9 +410,6 @@ grub_efi_net_config_real (grub_efi_handle_t hnd, c=
har **device,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 pxe_mode =3D pxe-&gt;mode;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (pxe_mode-&gt;using_ipv6)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0grub_net_link_level_address_t hwaddr;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0struct grub_net_network_level_interface *intf;<br=
>
&gt; -<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;efinet&quot;, &quot;usin=
g ipv6 and dhcpv6\n&quot;);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;efinet&quot;, &quot;dhcp=
_ack_received: %s%s\n&quot;,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0pxe_mode-&gt;dhcp_ack_received ? &quot;yes&quot; : &quot;no&quot;,<br=
>
&gt; @@ -420,14 +417,13 @@ grub_efi_net_config_real (grub_efi_handle_t hnd,=
 char **device,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!pxe_mode-&gt;dhcp_ack_received)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0hwaddr.type =3D GRUB_NET_LINK_LEVEL_PROTOCOL_ETHE=
RNET;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0grub_memcpy (hwaddr.mac,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 card-&=
gt;efi_net-&gt;mode-&gt;current_address,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof=
 (hwaddr.mac));<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 =C2=A0inter =3D grub_net_configure_by_dhcpv6_ack (card-=
&gt;name, card, 0, &amp;hwaddr,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(const struct grub_net_dhcpv=
6_packet *)&amp;pxe_mode-&gt;dhcp_ack.dhcpv6,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A01, device, path);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0inter =3D grub_net_configure_by_dhcpv6_reply (car=
d-&gt;name, card, 0,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(struct grub_net_dhcp6_packet *)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;pxe_mode-&gt;dhcp_ack,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (pxe_mode-&gt;dhcp_ack),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A01, device, path);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (grub_errno)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (inter &amp;&amp; device &amp;&amp; path)=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;efinet&quot;, &qu=
ot;device: `%s&#39; path: `%s&#39;\n&quot;, *device, *path);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c<br>
&gt; index 3c3d0be0e..f967618e5 100644<br>
&gt; --- a/grub-core/net/ip.c<br>
&gt; +++ b/grub-core/net/ip.c<br>
&gt; @@ -240,6 +240,45 @@ handle_dgram (struct grub_net_buff *nb,<br>
&gt;=C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 struct udphdr *udph;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 udph =3D (struct udphdr *) nb-&gt;data;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 if (proto =3D=3D GRUB_NET_IP_UDP &amp;&amp; udph-&gt;ds=
t =3D=3D grub_cpu_to_be16_compile_time (DHCP6_CLIENT_PORT))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (udph-&gt;chksum)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t chk, expected;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chk =3D udph-&gt;chksum;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;chksum =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0expected =3D grub_net_ip_transport_=
checksum (nb,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_NET_IP_UDP,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 source,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dest);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (expected !=3D chk)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;n=
et&quot;, &quot;Invalid UDP checksum. &quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Expected %x, got %x\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (expected),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (chk));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udph-&gt;chksum =3D chk;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0err =3D grub_netbuff_pull (nb, sizeof (*udph));<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0err =3D grub_net_process_dhcp6 (nb, card);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0grub_netbuff_free (nb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (proto =3D=3D GRUB_NET_IP_UDP &amp;&amp; grub_b=
e_to_cpu16 (udph-&gt;dst) =3D=3D 68)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_net_bootp_packet *bootp;<b=
r>
&gt; diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h<br>
&gt; index c6d702831..c1b869db5 100644<br>
&gt; --- a/include/grub/efi/api.h<br>
&gt; +++ b/include/grub/efi/api.h<br>
&gt; @@ -1570,7 +1570,7 @@ typedef struct grub_efi_pxe_ip_filter<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_efi_uint8_t filters;<br>
&gt;=C2=A0 =C2=A0 grub_efi_uint8_t ip_count;<br>
&gt; -=C2=A0 grub_efi_uint8_t reserved;<br>
&gt; +=C2=A0 grub_efi_uint16_t reserved;<br>
&gt;=C2=A0 =C2=A0 grub_efi_ip_address_t ip_list[GRUB_EFI_PXE_MAX_IPCNT];<br=
>
&gt;=C2=A0 } grub_efi_pxe_ip_filter_t;<br>
&gt;=C2=A0 <br>
&gt; diff --git a/include/grub/net.h b/include/grub/net.h<br>
&gt; index bf8430a63..ff901b96e 100644<br>
&gt; --- a/include/grub/net.h<br>
&gt; +++ b/include/grub/net.h<br>
&gt; @@ -450,50 +450,65 @@ struct grub_net_bootp_packet<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t vendor[0];<br>
&gt;=C2=A0 } GRUB_PACKED;<br>
&gt;=C2=A0 <br>
&gt; -enum<br>
&gt; -=C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 GRUB_NET_DHCP6_IA_NA =3D 3,<br>
&gt; -=C2=A0 =C2=A0 GRUB_NET_DHCP6_IA_ADDRESS =3D 5,<br>
&gt; -=C2=A0 =C2=A0 GRUB_NET_DHCP6_BOOTFILE_URL =3D 59,<br>
&gt; -=C2=A0 };<br>
&gt; -<br>
&gt; -struct grub_net_dhcpv6_option<br>
&gt; +struct grub_net_dhcp6_packet<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 grub_uint16_t option_num;<br>
&gt; -=C2=A0 grub_uint16_t option_len;<br>
&gt; -=C2=A0 grub_uint8_t option_data[];<br>
&gt; +=C2=A0 grub_uint32_t message_type:8;<br>
&gt; +=C2=A0 grub_uint32_t transaction_id:24;<br>
&gt; +=C2=A0 grub_uint8_t dhcp_options[0];<br>
&gt;=C2=A0 } GRUB_PACKED;<br>
&gt; -typedef struct grub_net_dhcpv6_option grub_net_dhcpv6_option_t;<br>
&gt;=C2=A0 <br>
&gt; -struct grub_net_dhcpv6_opt_ia_na<br>
&gt; -{<br>
&gt; -=C2=A0 grub_uint16_t option_num;<br>
&gt; -=C2=A0 grub_uint16_t option_len;<br>
&gt; +struct grub_net_dhcp6_option {<br>
&gt; +=C2=A0 grub_uint16_t code;<br>
&gt; +=C2=A0 grub_uint16_t len;<br>
&gt; +=C2=A0 grub_uint8_t data[0];<br>
&gt; +} GRUB_PACKED;<br>
&gt; +<br>
&gt; +struct grub_net_dhcp6_option_iana {<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t iaid;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t t1;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t t2;<br>
&gt; -=C2=A0 grub_uint8_t options[];<br>
&gt; +=C2=A0 grub_uint8_t data[0];<br>
&gt;=C2=A0 } GRUB_PACKED;<br>
&gt; -typedef struct grub_net_dhcpv6_opt_ia_na grub_net_dhcpv6_opt_ia_na_t;=
<br>
&gt;=C2=A0 <br>
&gt; -struct grub_net_dhcpv6_opt_ia_address<br>
&gt; -{<br>
&gt; -=C2=A0 grub_uint16_t option_num;<br>
&gt; -=C2=A0 grub_uint16_t option_len;<br>
&gt; -=C2=A0 grub_uint64_t ipv6_address[2];<br>
&gt; +struct grub_net_dhcp6_option_iaaddr {<br>
&gt; +=C2=A0 grub_uint8_t addr[16];<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t preferred_lifetime;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t valid_lifetime;<br>
&gt; -=C2=A0 grub_uint8_t options[];<br>
&gt; +=C2=A0 grub_uint8_t data[0];<br>
&gt;=C2=A0 } GRUB_PACKED;<br>
&gt; -typedef struct grub_net_dhcpv6_opt_ia_address grub_net_dhcpv6_opt_ia_=
address_t;<br>
&gt;=C2=A0 <br>
&gt; -struct grub_net_dhcpv6_packet<br>
&gt; +struct grub_net_dhcp6_option_duid_ll<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 grub_uint32_t message_type:8;<br>
&gt; -=C2=A0 grub_uint32_t transaction_id:24;<br>
&gt; -=C2=A0 grub_uint8_t dhcp_options[1024];<br>
&gt; +=C2=A0 grub_uint16_t type;<br>
&gt; +=C2=A0 grub_uint16_t hw_type;<br>
&gt; +=C2=A0 grub_uint8_t hwaddr[6];<br>
&gt;=C2=A0 } GRUB_PACKED;<br>
&gt; -typedef struct grub_net_dhcpv6_packet grub_net_dhcpv6_packet_t;<br>
&gt; +<br>
&gt; +enum<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_SOLICIT =3D 1,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_ADVERTISE =3D 2,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_REQUEST =3D 3,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_REPLY =3D 7<br>
&gt; +=C2=A0 };<br>
&gt; +<br>
&gt; +enum<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 DHCP6_CLIENT_PORT =3D 546,<br>
&gt; +=C2=A0 =C2=A0 DHCP6_SERVER_PORT =3D 547<br>
&gt; +=C2=A0 };<br>
&gt; +<br>
&gt; +enum<br>
&gt; +=C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_CLIENTID =3D 1,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_SERVERID =3D 2,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_IA_NA =3D 3,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_IAADDR =3D 5,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_ORO =3D 6,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_ELAPSED_TIME =3D 8,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_DNS_SERVERS =3D 23,<br>
&gt; +=C2=A0 =C2=A0 GRUB_NET_DHCP6_OPTION_BOOTFILE_URL =3D 59<br>
&gt; +=C2=A0 };<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 #define=C2=A0 =C2=A0 =C2=A0 GRUB_NET_BOOTP_RFC1048_MAGIC_0=C2=A0=
 0x63<br>
&gt;=C2=A0 #define=C2=A0 =C2=A0 =C2=A0 GRUB_NET_BOOTP_RFC1048_MAGIC_1=C2=A0=
 0x82<br>
&gt; @@ -531,12 +546,12 @@ grub_net_configure_by_dhcp_ack (const char *name=
,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int is_def, char **device, char **=
path);<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 struct grub_net_network_level_interface *<br>
&gt; -grub_net_configure_by_dhcpv6_ack (const char *name,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_net_card *card,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_net_interface_flags_t flags,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const grub_net_link_level_address_t *hw=
addr,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const struct grub_net_dhcpv6_packet *pa=
cket,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int is_def, char **device, char **path)=
;<br>
&gt; +grub_net_configure_by_dhcpv6_reply (const char *name,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_net_card *card=
,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_interface_flags_t=
 flags,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_net_dhcp=
6_packet *v6,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t size,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int is_def, char **device,=
 char **path);<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 int<br>
&gt;=C2=A0 grub_ipv6_get_masksize(grub_uint16_t *mask);<br>
&gt; @@ -553,6 +568,10 @@ void<br>
&gt;=C2=A0 grub_net_process_dhcp (struct grub_net_buff *nb,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 struct grub_net_network_level_interface *iface);<br>
&gt;=C2=A0 <br>
&gt; +grub_err_t<br>
&gt; +grub_net_process_dhcp6 (struct grub_net_buff *nb,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0struct grub_net_card *card);<br>
&gt; +<br>
&gt;=C2=A0 int<br>
&gt;=C2=A0 grub_net_hwaddr_cmp (const grub_net_link_level_address_t *a,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 c=
onst grub_net_link_level_address_t *b);<br>
&gt; -- <br>
&gt; 2.46.2<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000fbac670623f26bdc--


--===============2481502891068620507==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2481502891068620507==--

