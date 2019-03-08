Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2EDV-0005H6-1M
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 07:03:09 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2EDN-0005BI-EE
	for grub-devel@gnu.org; Fri, 08 Mar 2019 07:03:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2EDL-00071k-5S
	for grub-devel@gnu.org; Fri, 08 Mar 2019 07:03:01 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:59484)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h2EDD-0005vs-Q5
	for grub-devel@gnu.org; Fri, 08 Mar 2019 07:02:59 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x28BxICC073665; Fri, 8 Mar 2019 12:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=tDSPMGZ64zFuQrd5YpQr3w3p/uMOJP+rEzXNR8TCKNM=;
	b=FC+R16VCZD3t1sEl7dlRtP7xGR8cw43PHl5li0x3V1MUVzJgXI+Uml18IZXJbGW15q8d
	IzE7D59lnCU4QQw7bCYU+Ph+rQdZUlv8hPK9Qml48YBPVs5s1h0Szsy/8zSHsocAH2BA
	Q/eSDXLQUs8kPojKk1V5jb0fRHRY0biIkkM0Suy3nSpIRO6ptETptKBjrwD7zQKmeGL8
	bSBMcmqptFzWJbdtZDQJpl4ssYtQo5h6nuEHWh5TOm6OHPUe4MNIVyvYvSfEkabCH06U
	v8m2DJUCPQXCp5tiw84Sa3hGw5OB6y1OYHu+03xuLj4ACzCBSG++b0Ko1/GWos9NRJFb
	ug== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2qyjfryspu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 08 Mar 2019 12:01:40 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x28C1con008060
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 8 Mar 2019 12:01:38 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x28C1c7m003575;
	Fri, 8 Mar 2019 12:01:38 GMT
Received: from tomti.i.net-space.pl (/10.175.206.91)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Mar 2019 04:01:37 -0800
Date: Fri, 8 Mar 2019 13:01:33 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 08/10] net: dhcp: allow receiving DHCP OFFER and ACK
	packets
Message-ID: <20190308120133.g2v6vxvn2z5fih2i@tomti.i.net-space.pl>
References: <20190307151416.49014-1-andre.przywara@arm.com>
	<20190307151416.49014-9-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190307151416.49014-9-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9188
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 lowpriorityscore=0
	mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
	scancount=1 engine=8.0.1-1810050000 definitions=main-1903080086
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 08 Mar 2019 12:03:07 -0000

On Thu, Mar 07, 2019 at 03:14:14PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> In respone to a BOOTREQUEST packet a BOOTP server would answer with a
> BOOTREPLY packet, which ends the conversation for good.
> DHCP uses a 4-way handshake, where the initial server respone is an OFFER,
> which has to be answered with REQUEST by the client again, only to be
> completed by an ACKNOWLEDGE packet from the server.
>
> Teach the grub_net_process_dhcp() function to deal with OFFER packets,
> and treat ACK packets the same es BOOTREPLY packets.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

This patch has changed and you retained my RB and not explained why it
has changed. Could you tell us what has happened? Next time please drop
RB if you change the code significantly.

Hmmm... It seems to me that at least partially this is due to change in
patch #5.

Daniel

> ---
>  grub-core/net/bootp.c | 78 +++++++++++++++++++++++++++++++++++--------
>  include/grub/net.h    |  5 +++
>  2 files changed, 70 insertions(+), 13 deletions(-)
>
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index bfde6ef10..d0482a7d5 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -30,6 +30,21 @@ enum
>    GRUB_DHCP_OPT_OVERLOAD_FILE = 1,
>    GRUB_DHCP_OPT_OVERLOAD_SNAME = 2,
>  };
> +enum
> +{
> +  GRUB_DHCP_MESSAGE_UNKNOWN,
> +  GRUB_DHCP_MESSAGE_DISCOVER,
> +  GRUB_DHCP_MESSAGE_OFFER,
> +  GRUB_DHCP_MESSAGE_REQUEST,
> +  GRUB_DHCP_MESSAGE_DECLINE,
> +  GRUB_DHCP_MESSAGE_ACK,
> +  GRUB_DHCP_MESSAGE_NAK,
> +  GRUB_DHCP_MESSAGE_RELEASE,
> +  GRUB_DHCP_MESSAGE_INFORM,
> +};
> +
> +/* Max timeout when waiting for BOOTP/DHCP reply */
> +#define GRUB_DHCP_MAX_PACKET_TIMEOUT 32
>
>  #define GRUB_BOOTP_MAX_OPTIONS_SIZE 64
>
> @@ -443,22 +458,59 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
>    struct grub_net_card *card = iface->card;
>    const struct grub_net_bootp_packet *bp = (const struct grub_net_bootp_packet *) nb->data;
>    grub_size_t size = nb->tail - nb->data;
> +  const grub_uint8_t *opt;
> +  grub_uint8_t opt_len, type;
> +  grub_uint32_t srv_id = 0;
> +
> +  opt = find_dhcp_option (bp, size, GRUB_NET_DHCP_MESSAGE_TYPE, &opt_len);
> +  if (opt && opt_len == 1)
> +    type = *opt;
> +  else
> +    type = GRUB_DHCP_MESSAGE_UNKNOWN;
> +
> +  opt = find_dhcp_option (bp, size, GRUB_NET_DHCP_SERVER_IDENTIFIER, &opt_len);
> +  if (opt && opt_len == sizeof (srv_id))
> +    srv_id = grub_get_unaligned32 (opt);
>
> -  name = grub_xasprintf ("%s:dhcp", card->name);
> -  if (!name)
> +  /*
> +   * If we received BOOTP reply or DHCPACK, proceed with configuration.
> +   * Otherwise store offered address and server id for later processing
> +   * of DHCPACK.
> +   * xid and srv_id are stored in network order so do not need conversion.
> +   */
> +  if ((!iface->srv_id && type == GRUB_DHCP_MESSAGE_UNKNOWN)
> +      || (iface->srv_id && type == GRUB_DHCP_MESSAGE_ACK
> +	  && bp->ident == iface->xid
> +	  && srv_id == iface->srv_id))
>      {
> -      grub_print_error ();
> -      return;
> +      name = grub_xasprintf ("%s:dhcp", card->name);
> +      if (!name)
> +	{
> +	  grub_print_error ();
> +	  return;
> +	}
> +      grub_net_configure_by_dhcp_ack (name, card, 0, bp, size, 0, 0, 0);
> +      grub_free (name);
> +      if (grub_errno)
> +	grub_print_error ();
> +      else
> +	grub_net_network_level_interface_unregister (iface);
> +    }
> +  else if (!iface->srv_id && type == GRUB_DHCP_MESSAGE_OFFER && srv_id)
> +    {
> +      iface->srv_id = srv_id;
> +      iface->my_ip = bp->your_ip;
> +      /* Reset retransmission timer */
> +      iface->dhcp_tmo = iface->dhcp_tmo_left = 1;
> +    }
> +  else if (iface->srv_id && type == GRUB_DHCP_MESSAGE_NAK
> +	   && bp->ident == iface->xid
> +	   && srv_id == iface->srv_id)
> +    {
> +      iface->xid = iface->srv_id = iface->my_ip = 0;
> +      /* Reset retransmission timer */
> +      iface->dhcp_tmo = iface->dhcp_tmo_left = 1;
>      }
> -  grub_net_configure_by_dhcp_ack (name, card, 0, bp, size, 0, 0, 0);
> -  grub_free (name);
> -  if (grub_errno)
> -    grub_print_error ();
> -  else
> -    if (grub_memcmp (iface->name, card->name, grub_strlen (card->name)) == 0 &&
> -	grub_memcmp (iface->name + grub_strlen (card->name),
> -			  ":dhcp_tmp", sizeof (":dhcp_tmp") - 1) == 0)
> -      grub_net_network_level_interface_unregister (iface);
>  }
>
>  static char
> diff --git a/include/grub/net.h b/include/grub/net.h
> index f7b546446..68a9f1311 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -292,6 +292,9 @@ struct grub_net_network_level_interface
>    struct grub_net_bootp_packet *dhcp_ack;
>    grub_size_t dhcp_acklen;
>    grub_uint16_t vlantag;
> +  grub_uint32_t xid;      /* DHCPv4 transaction id */
> +  grub_uint32_t srv_id;   /* DHCPv4 server_identifier */
> +  grub_uint32_t my_ip;    /* DHCPv4 offered IP address */
>    unsigned dhcp_tmo_left; /* DHCPv4 running retransmission timeout */
>    unsigned dhcp_tmo;      /* DHCPv4 current retransmission timeout */
>    void *data;
> @@ -460,6 +463,8 @@ enum
>      GRUB_NET_BOOTP_ROOT_PATH = 0x11,
>      GRUB_NET_BOOTP_EXTENSIONS_PATH = 0x12,
>      GRUB_NET_DHCP_OVERLOAD = 52,
> +    GRUB_NET_DHCP_MESSAGE_TYPE = 53,
> +    GRUB_NET_DHCP_SERVER_IDENTIFIER = 54,
>      GRUB_NET_DHCP_TFTP_SERVER_NAME = 66,
>      GRUB_NET_DHCP_BOOTFILE_NAME = 67,
>      GRUB_NET_BOOTP_END = 0xff
> --
> 2.17.1

