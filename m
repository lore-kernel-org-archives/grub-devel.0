Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yt94e-0006sd-PU
	for mharc-grub-devel@gnu.org; Fri, 15 May 2015 02:26:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40534)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yt94Z-0006sI-0I
	for grub-devel@gnu.org; Fri, 15 May 2015 02:26:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yt94V-0004oW-D4
	for grub-devel@gnu.org; Fri, 15 May 2015 02:26:14 -0400
Received: from mail-la0-x22f.google.com ([2a00:1450:4010:c03::22f]:34874)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yt94U-0004oG-RV
	for grub-devel@gnu.org; Fri, 15 May 2015 02:26:11 -0400
Received: by labbd9 with SMTP id bd9so104419421lab.2
	for <grub-devel@gnu.org>; Thu, 14 May 2015 23:26:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=vJ/3LmThpGpI+waPPHP4jf7c2gnuFHG8Nge1wGSuYXE=;
	b=HdJXfseh+grbbkfrXAoCMgfdvTQ8394tbqMnB7NoqLNXxIfSQzS2mwrSDUE/r1GpVZ
	aoP6WwcDB7dfgW7d2hSBDbMwOoDf96WWUqrGTPOH9GkzqU77Q9oIxJh86yXU8749Xzdy
	dyXan0UFKfZpGsV3rF99gSloyD7gYdICxpscpWu1M8NN6zAJBrdMbWo/qSqYN9qSVTdM
	g13Z++oEXTatjkVYH6DBZj9iSnYgIH1us+lgw6MsYr1KXX0BvPJi4UwqooZNMjAAb25H
	b9baCZMPcz9YkrUb7uWqpKxtgY2o9b4z4P4PeuiSYTheO3QTFFoy1u6ViFe+19ISXvOX
	1G9A==
X-Received: by 10.112.137.164 with SMTP id qj4mr5889753lbb.105.1431671169765; 
	Thu, 14 May 2015 23:26:09 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	du2sm201988lbc.44.2015.05.14.23.26.08
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 14 May 2015 23:26:08 -0700 (PDT)
Date: Fri, 15 May 2015 09:26:06 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Michael Chang <mchang@suse.com>
Subject: Re: [PATCH 1/3] Added net_bootp6 command
Message-ID: <20150515092606.3efdf89e@opensuse.site>
In-Reply-To: <1431420590-7245-2-git-send-email-mchang@suse.com>
References: <1431420590-7245-1-git-send-email-mchang@suse.com>
	<1431420590-7245-2-git-send-email-mchang@suse.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22f
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Fri, 15 May 2015 06:26:19 -0000

=D0=92 Tue, 12 May 2015 16:49:48 +0800
Michael Chang <mchang@suse.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> The net_bootp6 is used to configure the ipv6 network interface through the
> DHCPv6 protocol Solict/Advertise/Request/Reply.
> ---
>  grub-core/net/bootp.c |  895 +++++++++++++++++++++++++++++++++++++++++++=
+++++-
>  grub-core/net/ip.c    |   35 ++
>  include/grub/net.h    |   19 +
>  3 files changed, 948 insertions(+), 1 deletions(-)
>=20
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index 6136755..5c5eb6f 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -24,6 +24,8 @@
>  #include <grub/net/netbuff.h>
>  #include <grub/net/udp.h>
>  #include <grub/datetime.h>
> +#include <grub/time.h>
> +#include <grub/list.h>
> =20
>  static void
>  parse_dhcp_vendor (const char *name, const void *vend, int limit, int *m=
ask)
> @@ -256,6 +258,646 @@ grub_net_configure_by_dhcp_ack (const char *name,
>    return inter;
>  }
> =20
> +struct grub_dhcpv6_option {
> +  grub_uint16_t code;
> +  grub_uint16_t len;

Won't do; options in packet are unaligned (see below) so you have to
walk byte buffer using get_unaligned and

grub_uint8_t code[2]
grub_uint8_t len[2]

> +  grub_uint8_t data[0];
> +} GRUB_PACKED;
> +
> +
> +struct grub_dhcpv6_iana_option {
> +  grub_uint32_t iaid;
> +  grub_uint32_t t1;
> +  grub_uint32_t t2;
> +  grub_uint8_t data[0];
> +} GRUB_PACKED;
> +
> +struct grub_dhcpv6_iaaddr_option {
> +  grub_uint8_t addr[16];
> +  grub_uint32_t preferred_lifetime;
> +  grub_uint32_t valid_lifetime;
> +  grub_uint8_t data[0];
> +} GRUB_PACKED;
> +
> +struct grub_DUID_LL
> +{
> +  grub_uint16_t type;
> +  grub_uint16_t hw_type;
> +  grub_uint8_t hwaddr[6];
> +} GRUB_PACKED;
> +

Probably the same applies to all option definitions.

> +#define GRUB_DHCPv6_ADVERTISE 2
> +#define GRUB_DHCPv6_REQUEST 3
> +#define GRUB_DHCPv6_REPLY 7
> +

SOLICIT is missing; please enum as well.

> +#define GRUB_DHCPv6_OPTION_CLIENTID 1
> +#define GRUB_DHCPv6_OPTION_SERVERID 2
> +#define GRUB_DHCPv6_OPTION_IA_NA 3
> +#define GRUB_DHCPv6_OPTION_IAADDR 5
> +#define GRUB_DHCPv6_OPTION_ORO 6
> +#define GRUB_DHCPv6_OPTION_ELAPSED_TIME 8
> +#define GRUB_DHCPv6_OPTION_DNS_SERVERS 23
> +#define GRUB_DHCPv6_OPTION_BOOTFILE_URL 59
> +

enum please. These can also be anonymous, no need to invent fancy
names.

> +/* The default netbuff size for sending DHCPv6 packets which should be
> +   large enough to hold the information */
> +#define GRUB_DHCPv6_DEFAULT_NETBUFF_ALLOC_SIZE 512
> +
> +struct grub_dhcpv6_session
> +{
> +  struct grub_dhcpv6_session *next;
> +  struct grub_dhcpv6_session **prev;
> +  grub_uint32_t iaid;
> +  grub_uint32_t transaction_id:24;
> +  grub_uint64_t start_time;
> +  struct grub_net_network_level_interface *iface;
> +};
> +
> +static struct grub_dhcpv6_session *grub_dhcpv6_sessions =3D NULL;
> +#define FOR_DHCPV6_SESSIONS(var) FOR_LIST_ELEMENTS (var, grub_dhcpv6_ses=
sions)
> +
> +static void
> +grub_dhcpv6_session_add (struct grub_dhcpv6_session *session)
> +{
> +  struct grub_datetime date;
> +  grub_err_t err;
> +  grub_int32_t t =3D 0;
> +
> +  err =3D grub_get_datetime (&date);
> +  if (err || !grub_datetime2unixtime (&date, &t))
> +    {
> +      grub_errno =3D GRUB_ERR_NONE;
> +      t =3D 0;
> +    }
> +
> +  session->transaction_id =3D t;
> +  session->start_time =3D grub_get_time_ms ();
> +  grub_list_push (GRUB_AS_LIST_P (&grub_dhcpv6_sessions), GRUB_AS_LIST (=
session));
> +
> +  return;

return is redundant

> +}
> +
> +static void
> +grub_dhcpv6_sessions_free (void)
> +{
> +  struct grub_dhcpv6_session *session;
> +
> +  FOR_DHCPV6_SESSIONS (session)
> +    {
> +      grub_list_remove (GRUB_AS_LIST (session));
> +      grub_free (session);
> +      session =3D grub_dhcpv6_sessions;
> +    }
> +
> +  return;

and here too

> +}
> +
> +static const char *
> +get_dhcpv6_option_name (grub_uint16_t option)
> +{
> +  switch (option)
> +    {
> +    case GRUB_DHCPv6_OPTION_BOOTFILE_URL:
> +      return "BOOTFILE URL";
> +    case GRUB_DHCPv6_OPTION_DNS_SERVERS:
> +      return "DNS SERVERS";
> +    case GRUB_DHCPv6_OPTION_IA_NA:
> +      return "IA NA";
> +    case GRUB_DHCPv6_OPTION_IAADDR:
> +      return "IAADDR";
> +    case GRUB_DHCPv6_OPTION_CLIENTID:
> +      return "CLIENTID";
> +    case GRUB_DHCPv6_OPTION_SERVERID:
> +      return "SERVERID";
> +    case GRUB_DHCPv6_OPTION_ORO:
> +      return "ORO";
> +    case GRUB_DHCPv6_OPTION_ELAPSED_TIME:
> +      return "ELAPSED TIME";
> +    default:
> +      return "UNKNOWN";
> +    }
> +}
> +
> +static const struct grub_dhcpv6_option*
> +find_dhcpv6_option (const struct grub_dhcpv6_option *popt, grub_size_t s=
ize, grub_uint16_t option)
> +{
> +  while (size > 0)
> +    {
> +      grub_uint16_t code, len;
> +

if (size < sizeof(*popt))
  grub_error

> +      code =3D grub_be_to_cpu16 (popt->code);
> +      len =3D grub_be_to_cpu16 (popt->len) + sizeof (*popt);
> +

According to rfc3315 - Options are byte-aligned but are not aligned in
any other way such as on 2 or 4 byte boundaries; it should be
grub_get_unaligned.

To avoid warnings from static checkers (possible overflow)=20

size -=3D sizeof(*popt)
len =3D grub_be_to_cpu...

> +      if (size < len)
> +	{
> +	  grub_error (GRUB_ERR_OUT_OF_RANGE, N_("DHCPv6 option size overflow de=
tected"));
> +	  return NULL;
> +	}
> +
> +      if (option =3D=3D code)
> +	return popt;
> +
> +      if (code =3D=3D 0)
> +	break;
> +      else
> +	{
> +	  size -=3D len;
> +	  popt =3D (const struct grub_dhcpv6_option *)((grub_uint8_t *)popt + l=
en);

assuming changes above - + sizeof (*popt)

> +	}
> +    }
> +
> +  grub_error (GRUB_ERR_IO, N_("DHCPv6 Option (%u):%s not found"), option=
, get_dhcpv6_option_name(option));
> +  return NULL;
> +}
> +
> +static const struct grub_dhcpv6_option*
> +find_dhcpv6_option_in_packet (const struct grub_net_dhcpv6_packet *packe=
t,
> +    grub_size_t size, grub_uint16_t option)
> +{
> +  if (!size || !packet)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("null or zero sized DHCPv6 p=
acket buffer"));
> +      return NULL;
> +    }
> +

Is it really possible? We come here from processing real packet or
from EFI with fixed buffer. Just curious in case I miss something
obvious.

> +  if (size <=3D sizeof (*packet))
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("DHCPv6 packet size too smal=
l"));
> +      return NULL;
> +    }
> +

You need to check size in grub_net_process_dhcp6() anyway. When you come
from EFI you have fixed buffer size and packet exists so there is single
entry point where size has to be verified. No need to do it every time
here.

> +  return find_dhcpv6_option ((const struct grub_dhcpv6_option *)packet->=
dhcp_options,
> +	  size - sizeof (*packet), option);
> +}
> +
> +static const grub_uint8_t*
> +find_dhcpv6_address (const struct grub_net_dhcpv6_packet *packet, grub_s=
ize_t size)
> +{
> +  const struct grub_dhcpv6_option* popt;
> +  const struct grub_dhcpv6_iana_option *ia_na;
> +  const struct grub_dhcpv6_iaaddr_option *iaaddr;
> +  grub_uint16_t ia_na_len;
> +
> +  popt =3D find_dhcpv6_option_in_packet (packet, size, GRUB_DHCPv6_OPTIO=
N_IA_NA);
> +
> +  if (!popt)
> +    return NULL;
> +
> +  ia_na =3D (const struct grub_dhcpv6_iana_option *) popt->data;
> +  ia_na_len =3D grub_be_to_cpu16 (popt->len);

grub_get_unaligned. It makes sense to add helper for option length,
it's going to be used often.

> +
> +  popt =3D find_dhcpv6_option ((const struct grub_dhcpv6_option *) ia_na=
->data,
> +      ia_na_len - sizeof (*ia_na), GRUB_DHCPv6_OPTION_IAADDR);
> +
> +  if (!popt)
> +    return NULL;
> +
> +  iaaddr =3D (const struct grub_dhcpv6_iaaddr_option *)popt->data;
> +  return iaaddr->addr;
> +}
> +
> +static void
> +get_dhcpv6_dns_address (const struct grub_net_dhcpv6_packet *packet, gru=
b_size_t size,
> +	grub_net_network_level_address_t **addr, grub_uint16_t *naddr)
> +{
> +  const struct grub_dhcpv6_option* popt;
> +  grub_uint16_t len, ln;
> +  const grub_uint8_t *pa;
> +  grub_net_network_level_address_t *la;
> +
> +  if (!addr || !naddr)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("bad argument for get_dhcpv6=
_dns_address"));
> +      return;
> +    }
> +

it is called exactly once and grub_errno is immediately reset to
GRUB_ERR_NONE. So what's the point of returning error at all?

> +  *addr =3D NULL;
> +  *naddr =3D 0;
> +
> +  popt =3D find_dhcpv6_option_in_packet (packet, size, GRUB_DHCPv6_OPTIO=
N_DNS_SERVERS);
> +  if (!popt)
> +    return;
> +
> +  len =3D grub_be_to_cpu16 (popt->len);

unaligned=20

> +  if (len =3D=3D 0 || len & 0xf)
> +    {
> +      grub_error (GRUB_ERR_IO, N_("invalid dns address length"));
> +      return;
> +    }
> +

same question about grub_error. May be grub_debug?

> +  *naddr =3D ln =3D len >> 4;
> +  *addr =3D la =3D  grub_zalloc (sizeof (grub_net_network_level_address_=
t) * ln);

You are overwriting it immediately, no need to zalloc

> +
> +  if (!la)
> +    {
> +      *addr =3D NULL;
We just checked it is NULL above

> +      *naddr =3D 0;

Just move assignment after NULL check

> +      return;
> +    }
> +
> +  for (pa =3D popt->data; ln > 0; pa +=3D 0x10, la++, ln--)
> +    {
> +      la->type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +      la->ipv6[0] =3D grub_get_unaligned64 (pa);
> +      la->ipv6[1] =3D grub_get_unaligned64 (pa + 8);
> +      la->option =3D DNS_OPTION_PREFER_IPV6;
> +    }
> +
> +  return;

redundant return

> +}
> +
> +static void
> +find_dhcpv6_bootfile_url (const struct grub_net_dhcpv6_packet *packet, g=
rub_size_t size,
> +	char **proto, char **server_ip, char **boot_file)
> +{
> +  char *bootfile_url;
> +  const struct grub_dhcpv6_option* opt_url;
> +  char *ip_start, *ip_end;
> +  char *path;
> +  grub_size_t ip_len;
> +  grub_uint16_t len;
> +  const char *protos[] =3D {"tftp://", "http://", NULL};
> +  const char *pr;
> +  int i;
> +
> +  if (proto)
> +    *proto =3D NULL;
> +
> +  if (server_ip)
> +    *server_ip =3D NULL;
> +
> +  if (boot_file)
> +    *boot_file =3D NULL;
> +
> +  opt_url =3D find_dhcpv6_option_in_packet (packet, size, GRUB_DHCPv6_OP=
TION_BOOTFILE_URL);
> +
> +  if (!opt_url)
> +    return;
> +
> +  len =3D grub_be_to_cpu16 (opt_url->len);
> +

get_unaligned

> +  bootfile_url =3D grub_malloc (len + 1);
> +
> +  if (!bootfile_url)
> +    return;
> +
> +  grub_memcpy (bootfile_url, opt_url->data, len);
> +  bootfile_url[len]   =3D '\0';
> +
> +  for (i =3D 0; (pr =3D *(protos + i)); ++i)
for (pr =3D protos; *pr; pr++)

> +      if (grub_strncmp (bootfile_url, pr, grub_strlen(pr)) =3D=3D 0)
> +	break;
> +
> +  if (!pr)
> +    {
> +      grub_error (GRUB_ERR_IO,
> +	N_("unsupported protocol, only tftp and http are supported"));
> +      goto cleanup;
> +    }
> +
> +  ip_start =3D ip_end =3D NULL;
> +  ip_start =3D bootfile_url + grub_strlen(pr);
> +
> +  /* Follow elilo and edk2 that check for starting and ending delimiter =
'[..]'
> +     in which IPv6 server address is enclosed. */
> +  if (*ip_start !=3D '[')
> +    ip_start =3D NULL;
> +  else
> +    ip_end =3D grub_strchr (++ip_start, ']');
> +
> +  if (!ip_start || !ip_end)
> +    {
> +      grub_error (GRUB_ERR_IO, N_("IPv6-address not in square brackets")=
);
> +      goto cleanup;
> +    }
> +

RFC5970 says "Clients that have DNS implementations SHOULD support the
use of domain names in the URL" and in general string can also be valid
IPv4 address, nothing restricts it to IPv6. So I do not think you
should return error here, just return full string. I wish grub supported
IPv6 literals so we could just skip this check entirely.

> +  ip_len =3D ip_end - ip_start;
> +
> +  if (proto)
> +    {
> +      grub_size_t proto_len  =3D grub_strlen (pr) - 3;
> +
> +      *proto =3D grub_malloc (proto_len + 1);
> +      if (!*proto)
> +	goto cleanup;
> +
> +      grub_memcpy (*proto, pr, proto_len);
> +      *(*proto + proto_len)  =3D '\0';
> +    }
> +
> +  if (server_ip)
> +    {
> +      *server_ip =3D grub_malloc (ip_len + 1);
> +
> +      if (!*server_ip)
> +	goto cleanup;
> +
> +      grub_memcpy (*server_ip, ip_start, ip_len);
> +      *(*server_ip + ip_len) =3D '\0';
> +    }
> +
> +  path =3D ip_end + 1;
> +
> +  if (boot_file)
> +    {
> +      *boot_file =3D grub_strdup (path);
> +
> +      if (!*boot_file)
> +	goto cleanup;
> +    }
> +
> +cleanup:
> +
> +  if (bootfile_url)
> +    grub_free (bootfile_url);
> +
> +  if (grub_errno)
> +    {
> +      if (proto && *proto)
> +	{
> +	  grub_free (*proto);
> +	  *proto =3D NULL;
> +	}
> +
> +      if (server_ip && *server_ip)
> +	{
> +	  grub_free (*server_ip);
> +	  *server_ip =3D NULL;
> +	}
> +
> +      if (boot_file && *boot_file)
> +	{
> +	  grub_free (*boot_file);
> +	  *boot_file =3D NULL;
> +	}
> +    }
> +
> +  return;

redundant return

> +}
> +
> +
> +static grub_err_t
> +grub_net_configure_by_dhcpv6_adv (const struct grub_net_dhcpv6_packet *v=
6_adv,
> +	grub_size_t size,
> +	struct grub_dhcpv6_session *session)
> +{
> +  struct grub_net_buff *nb;
> +  const struct grub_dhcpv6_option *opt_client, *opt_server, *opt_iana;
> +  struct grub_dhcpv6_option *popt;
> +  struct grub_net_dhcpv6_packet *v6;
> +  struct udphdr *udph;
> +  grub_net_network_level_address_t multicast;
> +  grub_net_link_level_address_t ll_multicast;
> +  struct grub_net_network_level_interface *inf;
> +  grub_uint16_t len;
> +  grub_uint64_t elapsed;
> +  grub_err_t err =3D GRUB_ERR_NONE;
> +
> +  opt_client =3D find_dhcpv6_option_in_packet (v6_adv, size, GRUB_DHCPv6=
_OPTION_CLIENTID);
> +  if (grub_errno)
> +    grub_error_push ();
> +

Should not we check that is it actually one of our sessions? From
RFC3315 validation

   -  the contents of the Client Identifier option does not match the
      client's DUID.

   -  the "transaction-id" field value does not match the value the
      client used in its Solicit message.

transaction ID is checked earlier, we also need to check client ID
somewhere

> +  opt_server =3D find_dhcpv6_option_in_packet (v6_adv, size, GRUB_DHCPv6=
_OPTION_SERVERID);
> +  if (grub_errno)
> +    grub_error_push ();
> +
> +  opt_iana =3D find_dhcpv6_option_in_packet (v6_adv, size, GRUB_DHCPv6_O=
PTION_IA_NA);
> +  if (grub_errno)
> +    grub_error_push ();
> +
> +  grub_error_pop ();
> +  if (grub_errno)
> +    return grub_errno;
> +

Do we really need this complication? Why not just return on the first
missing option?

> +  inf =3D session->iface;
> +
> +  multicast.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +  multicast.ipv6[0] =3D grub_cpu_to_be64_compile_time (0xff02ULL << 48);
> +  multicast.ipv6[1] =3D grub_cpu_to_be64_compile_time (0x10002ULL);
> +
> +  err =3D grub_net_link_layer_resolve (inf, &multicast, &ll_multicast);
> +  if (err)
> +    return err;
> +
> +  nb =3D grub_netbuff_alloc (GRUB_DHCPv6_DEFAULT_NETBUFF_ALLOC_SIZE);
> +
> +  if (!nb)
> +    return grub_errno;
> +
> +  err =3D grub_netbuff_reserve (nb, GRUB_DHCPv6_DEFAULT_NETBUFF_ALLOC_SI=
ZE);
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +
> +  len =3D grub_cpu_to_be16(opt_client->len);
get_unaligned, grub_be_to_cpu16

> +  err =3D grub_netbuff_push (nb, len + sizeof (*opt_client));
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +  grub_memcpy (nb->data, opt_client, len + sizeof (*opt_client));
> +
> +  len =3D grub_cpu_to_be16(opt_server->len);

ditto

> +  err =3D grub_netbuff_push (nb, len + sizeof (*opt_server));
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +  grub_memcpy (nb->data, opt_server, len + sizeof (*opt_server));
> +
> +  len =3D grub_cpu_to_be16(opt_iana->len);

ditto

> +  err =3D grub_netbuff_push (nb, len + sizeof (*opt_iana));
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +  grub_memcpy (nb->data, opt_iana, len + sizeof (*opt_iana));
> +
> +  err =3D grub_netbuff_push (nb, sizeof (*popt) + 2 * sizeof (grub_uint1=
6_t));
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +
> +  popt =3D (struct grub_dhcpv6_option*) nb->data;
> +  popt->code =3D grub_cpu_to_be16_compile_time (GRUB_DHCPv6_OPTION_ORO);

=46rom here it starts to be interesting. At least server ID option is out
of our control so everything after it may be unaligned.

> +  popt->len =3D grub_cpu_to_be16_compile_time (2 * sizeof (grub_uint16_t=
));

unaligned?

> +  grub_set_unaligned16 (popt->data, grub_cpu_to_be16_compile_time (GRUB_=
DHCPv6_OPTION_BOOTFILE_URL));
> +  grub_set_unaligned16 (popt->data + 2, grub_cpu_to_be16_compile_time (G=
RUB_DHCPv6_OPTION_DNS_SERVERS));
> +
> +  err =3D grub_netbuff_push (nb, sizeof (*popt) + sizeof (grub_uint16_t)=
);
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +  popt =3D (struct grub_dhcpv6_option*) nb->data;
> +  popt->code =3D grub_cpu_to_be16_compile_time (GRUB_DHCPv6_OPTION_ELAPS=
ED_TIME);
> +  popt->len =3D grub_cpu_to_be16_compile_time (sizeof (grub_uint16_t));
> +

unaligned?

> +  /* the time is expressed in hundredths of a second */
> +  elapsed =3D grub_divmod64 (grub_get_time_ms () - session->start_time, =
10, 0);
> +
> +  if (elapsed > 0xffff)
> +    elapsed =3D 0xffff;
> +
> +  grub_set_unaligned16 (popt->data,  grub_cpu_to_be16 ((grub_uint16_t)el=
apsed));
> +
> +  err =3D grub_netbuff_push (nb, sizeof (*v6));
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +
> +  v6 =3D (struct grub_net_dhcpv6_packet *) nb->data;
> +  v6->message_type =3D GRUB_DHCPv6_REQUEST;
> +  v6->transaction_id =3D v6_adv->transaction_id;
Not sure how compiler handles alignment in this case.

> +
> +  err =3D grub_netbuff_push (nb, sizeof (*udph));
> +  if (err)
> +    {
> +      grub_netbuff_free (nb);
> +      return err;
> +    }
> +
> +  udph =3D (struct udphdr *) nb->data;
> +  udph->src =3D grub_cpu_to_be16_compile_time (546);
> +  udph->dst =3D grub_cpu_to_be16_compile_time (547);
> +  udph->chksum =3D 0;
> +  udph->len =3D grub_cpu_to_be16 (nb->tail - nb->data);
> +

And even here header may be unaligned after starting from server ID
option. I suggest to do it differently - compute total length, reserve
aligned space and make server ID last to make sure everything before it
is properly aligned. And add comment explaining it :)

> +  udph->chksum =3D grub_net_ip_transport_checksum (nb, GRUB_NET_IP_UDP,
> +						 &inf->address,
> +						 &multicast);
> +  err =3D grub_net_send_ip_packet (inf, &multicast, &ll_multicast, nb,
> +				 GRUB_NET_IP_UDP);
> +
> +  grub_netbuff_free (nb);
> +
> +  return err;
> +}
> +
> +
> +struct grub_net_network_level_interface *
> +grub_net_configure_by_dhcpv6_reply (const char *name,
> +	struct grub_net_card *card,
> +	grub_net_interface_flags_t flags,
> +	const struct grub_net_dhcpv6_packet *v6,
> +	grub_size_t size,
> +	int is_def,
> +	char **device, char **path)
> +{
> +  grub_net_network_level_address_t addr;
> +  grub_net_network_level_netaddress_t netaddr;
> +  struct grub_net_network_level_interface *inf;
> +  const grub_uint8_t *your_ip;
> +  char *proto;
> +  char *server_ip;
> +  char *boot_file;
> +  grub_net_network_level_address_t *dns;
> +  grub_uint16_t num_dns;
> +
> +  if (device)
> +    *device =3D NULL;
> +
> +  if (path)
> +    *path =3D NULL;
> +
> +  if (v6->message_type !=3D GRUB_DHCPv6_REPLY)
> +    {
> +      grub_error (GRUB_ERR_IO, N_("DHCPv6 info not found"));
> +      return NULL;
> +    }
> +
> +  your_ip =3D find_dhcpv6_address(v6, size);
> +
> +  if (!your_ip)
> +    return NULL;
> +
> +  addr.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +  addr.ipv6[0] =3D grub_get_unaligned64 (your_ip);
> +  addr.ipv6[1] =3D grub_get_unaligned64 (your_ip + 8);
> +  inf =3D grub_net_add_addr (name, card, &addr, &card->default_address, =
flags);
> +

NULL check. It is not clear if it makes sense to continue if we failed
to actually set address at this point.

> +  netaddr.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +  netaddr.ipv6.base[0] =3D grub_get_unaligned64 (your_ip);
> +  netaddr.ipv6.base[1] =3D 0;
> +  netaddr.ipv6.masksize =3D 64;
> +  grub_net_add_route (name, netaddr, inf);

This will crash in net_ls_routes later if inf was NULL. Yes, I know
that it is used this way currently, but that needs fixing in other
places as well.

> +
> +  get_dhcpv6_dns_address (v6, size, &dns, &num_dns);
> +
> +  if (grub_errno)
> +    grub_errno =3D GRUB_ERR_NONE;
> +

This ignores legitimate errors like out of memory. As mentioned above,
does it need to set any grub_errno on its own? If not, errors should
not be ignored.

> +  if (dns && num_dns)
> +    {
> +      int i;
> +
> +      for (i =3D 0; i < num_dns; ++i)
> +	grub_net_add_dns_server (dns + i);
> +
> +      grub_free (dns);
> +    }
> +
> +  find_dhcpv6_bootfile_url (v6, size, &proto, &server_ip, &boot_file);
> +
> +  if (grub_errno)
> +    grub_print_error ();
> +
> +  if (boot_file)
> +    grub_env_set_net_property (name, "boot_file", boot_file,
> +			  grub_strlen (boot_file));
> +
> +  if (is_def && server_ip)
> +    {
> +      grub_net_default_server =3D grub_strdup (server_ip);

NULL check

> +      grub_env_set ("net_default_interface", name);
> +      grub_env_export ("net_default_interface");
> +    }
> +
> +  if (device && server_ip && proto)
> +    {
> +      *device =3D grub_xasprintf ("%s,%s", proto, server_ip);
> +      if (!*device)
> +	grub_print_error ();
> +    }
> +
> +  if (path && boot_file)
> +    {
> +      *path =3D grub_strdup (boot_file);
> +      if (*path)
> +	{
> +	  char *slash;
> +	  slash =3D grub_strrchr (*path, '/');
> +	  if (slash)
> +	    *slash =3D 0;
> +	  else
> +	    **path =3D 0;
> +	}
> +      else
> +	grub_print_error ();
> +    }
> +
> +  if (proto)
> +    grub_free (proto);
> +
> +  if (server_ip)
> +    grub_free (server_ip);
> +
> +  if (boot_file)
> +    grub_free (boot_file);
> +
> +  return inf;
> +}
> +
>  void
>  grub_net_process_dhcp (struct grub_net_buff *nb,
>  		       struct grub_net_card *card)
> @@ -288,6 +930,70 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
>      }
>  }
> =20
> +void
> +grub_net_process_dhcp6 (struct grub_net_buff *nb,
> +	struct grub_net_card *card __attribute__ ((unused)))
> +{
> +  const struct grub_net_dhcpv6_packet *v6;
> +  struct grub_dhcpv6_session *session;
> +  const struct grub_dhcpv6_option *opt_iana;
> +  const struct grub_dhcpv6_iana_option *ia_na;
> +  grub_size_t size;
> +
> +  v6 =3D (const struct grub_net_dhcpv6_packet *) nb->data;
> +
> +  size =3D nb->tail - nb->data;
> +

Size check here looks like the most natural place.

> +  opt_iana =3D find_dhcpv6_option_in_packet (v6, size, GRUB_DHCPv6_OPTIO=
N_IA_NA);
> +  if (!opt_iana)
> +    {
> +      grub_print_error ();
> +      return;
> +    }
> +
> +  ia_na =3D (const struct grub_dhcpv6_iana_option *)opt_iana->data;
> +  FOR_DHCPV6_SESSIONS (session)
> +    {
> +      if (session->transaction_id =3D=3D v6->transaction_id
> +	  && session->iaid =3D=3D grub_cpu_to_be32 (ia_na->iaid))

get_unaligned

> +	break;
> +    }
> +
> +  if (!session)
> +    return;
> +
> +  if (v6->message_type =3D=3D GRUB_DHCPv6_ADVERTISE)
> +    {
> +      grub_net_configure_by_dhcpv6_adv (v6, size, session);
> +    }
> +  else if (v6->message_type =3D=3D GRUB_DHCPv6_REPLY)
> +    {
> +      char *name;
> +      struct grub_net_network_level_interface *inf;
> +
> +      inf =3D session->iface;
> +      name =3D grub_xasprintf ("%s:dhcp6", inf->card->name);
> +      if (!name)
> +	return;
> +
> +      grub_net_configure_by_dhcpv6_reply (name, inf->card,
> +	  0, v6, size, 0, 0, 0);
> +
> +      if (!grub_errno)
> +	{
> +	  grub_list_remove (GRUB_AS_LIST (session));
> +	  grub_free (session);
> +	}
> +
> +      grub_free (name);
> +    }
> +
> +  if (grub_errno)
> +    grub_print_error ();
> +
> +  return;
> +}
> +
>  static char
>  hexdigit (grub_uint8_t val)
>  {
> @@ -564,7 +1270,190 @@ grub_cmd_bootp (struct grub_command *cmd __attribu=
te__ ((unused)),
>    return err;
>  }
> =20
> -static grub_command_t cmd_getdhcp, cmd_bootp;
> +
> +static grub_err_t
> +grub_cmd_bootp6 (struct grub_command *cmd __attribute__ ((unused)),
> +	int argc, char **args)
> +{
> +  struct grub_net_card *card;
> +  unsigned j =3D 0;
> +  int interval;
> +  grub_err_t err;
> +  struct grub_dhcpv6_session *session;
> +
> +  err =3D GRUB_ERR_NONE;
> +
> +  FOR_NET_CARDS (card)
> +  {
> +    if (argc > 0 && grub_strcmp (card->name, args[0]) !=3D 0)
> +      continue;
> +  }
> +

What is the goal of this loop?

> +  FOR_NET_CARDS (card)
> +  {
> +    struct grub_net_network_level_interface *iface;
> +
> +    if (argc > 0 && grub_strcmp (card->name, args[0]) !=3D 0)
> +      continue;
> +
> +    iface =3D grub_net_ipv6_get_link_local (card, &card->default_address=
);
> +    if (!iface)
> +      {
> +	grub_dhcpv6_sessions_free ();
> +	return grub_errno;
> +      }
> +
> +    session =3D grub_zalloc (sizeof (*session));
> +    session->iface =3D iface;
> +    session->iaid =3D j;
> +    grub_dhcpv6_session_add (session);
> +    j++;
> +  }
> +
> +  for (interval =3D 200; interval < 10000; interval *=3D 2)

In general that does not follow RFC3315 required client behavior at all.
But we need at least something that can be improved later.

> +    {
> +      int done =3D 1;
> +
> +      FOR_DHCPV6_SESSIONS (session)
> +	{
> +	  struct grub_net_buff *nb;
> +	  struct grub_dhcpv6_option *opt;
> +	  struct grub_net_dhcpv6_packet *v6;
> +	  struct grub_DUID_LL *duid;
> +	  struct grub_dhcpv6_iana_option *ia_na;
> +	  grub_net_network_level_address_t multicast;
> +	  grub_net_link_level_address_t ll_multicast;
> +	  struct udphdr *udph;
> +
> +	  multicast.type =3D GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +	  multicast.ipv6[0] =3D grub_cpu_to_be64_compile_time (0xff02ULL << 48);
> +	  multicast.ipv6[1] =3D grub_cpu_to_be64_compile_time (0x10002ULL);
> +
> +	  err =3D grub_net_link_layer_resolve (session->iface,
> +		    &multicast, &ll_multicast);
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      return err;
> +	    }
> +
> +	  nb =3D grub_netbuff_alloc (GRUB_DHCPv6_DEFAULT_NETBUFF_ALLOC_SIZE);
> +
> +	  if (!nb)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      return grub_errno;
> +	    }
> +
> +	  err =3D grub_netbuff_reserve (nb, GRUB_DHCPv6_DEFAULT_NETBUFF_ALLOC_S=
IZE);
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      grub_netbuff_free (nb);
> +	      return err;
> +	    }
> +
> +	  err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (grub_uint16_t)=
);
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      grub_netbuff_free (nb);
> +	      return err;
> +	    }
> +
> +	  opt =3D (struct grub_dhcpv6_option *)nb->data;
> +	  opt->code =3D grub_cpu_to_be16_compile_time (GRUB_DHCPv6_OPTION_ELAPS=
ED_TIME);
> +	  opt->len =3D grub_cpu_to_be16_compile_time (sizeof (grub_uint16_t));

As far as I can tell, we remain 2 bytes aligned here. But we need to
change prototype to account for possible unaligned values on input, it
likely needs change through the whole function.

> +	  grub_set_unaligned16 (opt->data, 0);
> +
> +	  err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (*duid));
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      grub_netbuff_free (nb);
> +	      return err;
> +	    }
> +
> +	  opt =3D (struct grub_dhcpv6_option *)nb->data;
> +	  opt->code =3D grub_cpu_to_be16_compile_time (GRUB_DHCPv6_OPTION_CLIEN=
TID);
> +	  opt->len =3D grub_cpu_to_be16 (sizeof (*duid));
> +
> +	  duid =3D (struct grub_DUID_LL *) opt->data;
> +
> +	  duid->type =3D grub_cpu_to_be16_compile_time (3) ;
> +	  duid->hw_type =3D grub_cpu_to_be16_compile_time (1);
> +	  grub_memcpy (&duid->hwaddr, &session->iface->hwaddress.mac,
> +	      sizeof (session->iface->hwaddress.mac));
> +
> +	  err =3D grub_netbuff_push (nb, sizeof (*opt) + sizeof (*ia_na));
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      grub_netbuff_free (nb);
> +	      return err;
> +	    }
> +
> +	  opt =3D (struct grub_dhcpv6_option *)nb->data;
> +	  opt->code =3D grub_cpu_to_be16_compile_time (GRUB_DHCPv6_OPTION_IA_NA=
);
> +	  opt->len =3D grub_cpu_to_be16 (sizeof (*ia_na));
> +	  ia_na =3D (struct grub_dhcpv6_iana_option *)opt->data;
> +	  ia_na->iaid =3D grub_cpu_to_be32 (session->iaid);

Are you sure we are still aligned to 4 bytes here? You go from top to
bottom and some fields are not multiple of 4 bytes. As mentioned
earlier, may be ensure buffer is aligned in advance.

> +	  ia_na->t1 =3D 0;
> +	  ia_na->t2 =3D 0;
> +
> +	  err =3D grub_netbuff_push (nb, sizeof (*v6));
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      grub_netbuff_free (nb);
> +	      return err;
> +	    }
> +
> +	  v6 =3D (struct grub_net_dhcpv6_packet *)nb->data;
> +	  v6->message_type =3D 1;

no magic constants, please.

> +	  v6->transaction_id =3D session->transaction_id;
> +
> +	  grub_netbuff_push (nb, sizeof (*udph));
> +
> +	  udph =3D (struct udphdr *) nb->data;
> +	  udph->src =3D grub_cpu_to_be16_compile_time (546);
> +	  udph->dst =3D grub_cpu_to_be16_compile_time (547);
> +	  udph->chksum =3D 0;
> +	  udph->len =3D grub_cpu_to_be16 (nb->tail - nb->data);
> +
> +	  udph->chksum =3D grub_net_ip_transport_checksum (nb, GRUB_NET_IP_UDP,
> +			    &session->iface->address, &multicast);
> +
> +	  err =3D grub_net_send_ip_packet (session->iface, &multicast,
> +		    &ll_multicast, nb, GRUB_NET_IP_UDP);
> +	  done =3D 0;
> +	  grub_netbuff_free (nb);
> +
> +	  if (err)
> +	    {
> +	      grub_dhcpv6_sessions_free ();
> +	      return err;
> +	    }
> +	}
> +      if (!done)
> +	grub_net_poll_cards (interval, 0);
> +    }
> +
> +  FOR_DHCPV6_SESSIONS (session)
> +    {
> +      grub_error_push ();
> +      err =3D grub_error (GRUB_ERR_FILE_NOT_FOUND,
> +			N_("couldn't autoconfigure %s"),
> +			session->iface->card->name);
> +      grub_list_remove (GRUB_AS_LIST (session));
> +      grub_free (session);
> +      session =3D grub_dhcpv6_sessions;
> +    }
> +
> +  return err;
> +}
> +
> +static grub_command_t cmd_getdhcp, cmd_bootp, cmd_bootp6;
> =20
>  void
>  grub_bootp_init (void)
> @@ -575,6 +1464,9 @@ grub_bootp_init (void)
>    cmd_getdhcp =3D grub_register_command ("net_get_dhcp_option", grub_cmd=
_dhcpopt,
>  				       N_("VAR INTERFACE NUMBER DESCRIPTION"),
>  				       N_("retrieve DHCP option and save it into VAR. If VAR is - th=
en print the value."));
> +  cmd_bootp6 =3D grub_register_command ("net_bootp6", grub_cmd_bootp6,
> +				     N_("[CARD]"),
> +				     N_("perform a DHCPv6 autoconfiguration"));
>  }
> =20
>  void
> @@ -582,4 +1474,5 @@ grub_bootp_fini (void)
>  {
>    grub_unregister_command (cmd_getdhcp);
>    grub_unregister_command (cmd_bootp);
> +  grub_unregister_command (cmd_bootp6);
>  }
> diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c
> index 8c56baa..07d6871 100644
> --- a/grub-core/net/ip.c
> +++ b/grub-core/net/ip.c
> @@ -238,6 +238,41 @@ handle_dgram (struct grub_net_buff *nb,
>    {
>      struct udphdr *udph;
>      udph =3D (struct udphdr *) nb->data;
> +
> +    if (proto =3D=3D GRUB_NET_IP_UDP && udph->dst =3D=3D grub_cpu_to_be1=
6_compile_time (546))
> +      {
> +	if (udph->chksum)
> +	  {
> +	    grub_uint16_t chk, expected;
> +	    chk =3D udph->chksum;
> +	    udph->chksum =3D 0;
> +	    expected =3D grub_net_ip_transport_checksum (nb,
> +						       GRUB_NET_IP_UDP,
> +						       source,
> +						       dest);
> +	    if (expected !=3D chk)
> +	      {
> +		grub_dprintf ("net", "Invalid UDP checksum. "
> +			      "Expected %x, got %x\n",
> +			      grub_be_to_cpu16 (expected),
> +			      grub_be_to_cpu16 (chk));
> +		grub_netbuff_free (nb);
> +		return GRUB_ERR_NONE;
> +	      }
> +	    udph->chksum =3D chk;
> +	  }
> +
> +	err =3D grub_netbuff_pull (nb, sizeof (*udph));
> +	if (err)
> +	  {
> +	    grub_netbuff_free (nb);
> +	    return err;
> +	  }
> +	grub_net_process_dhcp6 (nb, card);
> +	grub_netbuff_free (nb);
> +	return GRUB_ERR_NONE;
> +      }
> +
>      if (proto =3D=3D GRUB_NET_IP_UDP && grub_be_to_cpu16 (udph->dst) =3D=
=3D 68)
>        {
>  	const struct grub_net_bootp_packet *bootp;
> diff --git a/include/grub/net.h b/include/grub/net.h
> index 538baa3..71dc243 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -418,6 +418,13 @@ struct grub_net_bootp_packet
>    grub_uint8_t vendor[0];
>  } GRUB_PACKED;
> =20
> +struct grub_net_dhcpv6_packet
> +{
> +  grub_uint32_t message_type:8;
> +  grub_uint32_t transaction_id:24;
> +  grub_uint8_t dhcp_options[0];
> +} GRUB_PACKED;
> +
>  #define	GRUB_NET_BOOTP_RFC1048_MAGIC_0	0x63
>  #define	GRUB_NET_BOOTP_RFC1048_MAGIC_1	0x82
>  #define	GRUB_NET_BOOTP_RFC1048_MAGIC_2	0x53
> @@ -444,6 +451,14 @@ grub_net_configure_by_dhcp_ack (const char *name,
>  				grub_size_t size,
>  				int is_def, char **device, char **path);
> =20
> +struct grub_net_network_level_interface *
> +grub_net_configure_by_dhcpv6_reply (const char *name,
> +				    struct grub_net_card *card,
> +				    grub_net_interface_flags_t flags,
> +				    const struct grub_net_dhcpv6_packet *v6,
> +				    grub_size_t size,
> +				    int is_def, char **device, char **path);
> +
>  grub_err_t
>  grub_net_add_ipv4_local (struct grub_net_network_level_interface *inf,
>  			 int mask);
> @@ -452,6 +467,10 @@ void
>  grub_net_process_dhcp (struct grub_net_buff *nb,
>  		       struct grub_net_card *card);
> =20
> +void
> +grub_net_process_dhcp6 (struct grub_net_buff *nb,
> +			struct grub_net_card *card);
> +
>  int
>  grub_net_hwaddr_cmp (const grub_net_link_level_address_t *a,
>  		     const grub_net_link_level_address_t *b);


