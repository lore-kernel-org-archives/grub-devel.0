Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwtPd-0000oH-2K
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 13:49:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50098)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwtPa-0000lv-M1
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:49:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwtPV-0002tE-9b
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:49:33 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:41456)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gwtPP-0002oC-Mp
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:49:26 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x1LIXhIK010362; Thu, 21 Feb 2019 18:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Ku87ujytUSBgFupzIzPgJnCkOQZMX03rx6nDn3XE0Is=;
	b=WdTB+I2r52g8zXxCID6heOIs43o4B+/W3GeZxRZXiZ3CbD5AKIGWgzbBWRBb6YCwCxzD
	BVmjaD4yxmuqIEkFjwqixVwacY3eNXAxKysKZ6nXilqxlB53DR2+S05pD+UDA03uM/Mt
	FwoDSkc2e82L2Gxb1ZypfmJoL+eCmuiDg5KPnn/kuMBGBILbFyOI3inWlHXHKKt9RCiq
	RAX3pRtf8XDmQYvyJrLg8JQzCN4xadSmPK9OoHOi8yQ9KJfc4M2OgHEiYET0ZkG5fEyj
	k8zOdiju0C6D3ddzzvmTqdoluzNdDkIFtZkiDiKvjXPq2V/8hlWHtL5/UBAVwaJqMc4Y
	hQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2qp9xua1mu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 21 Feb 2019 18:49:13 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x1LInDsG012673
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 21 Feb 2019 18:49:13 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x1LInCjw004348;
	Thu, 21 Feb 2019 18:49:12 GMT
Received: from tomti.i.net-space.pl (/10.175.187.233)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 21 Feb 2019 10:49:12 -0800
Date: Thu, 21 Feb 2019 19:49:08 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 6/9] net: dhcp: use DHCP options for name and bootfile
Message-ID: <20190221184908.tqkvqt3bseydcnk6@tomti.i.net-space.pl>
References: <20190212174700.184741-1-andre.przywara@arm.com>
	<20190212174700.184741-7-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190212174700.184741-7-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9174
	signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1902210130
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 21 Feb 2019 18:49:35 -0000

On Tue, Feb 12, 2019 at 05:46:57PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> The BOOTP RFC describes the boot file name and the server name as being
> part of the integral BOOTP data structure, with some limits on the size
> of them.
> DHCP extends this by allowing them to be separate DHCP options, which is
> more flexible.
>
> Teach the code dealing with those fields to check for those DHCP options
> first and use this information, if provided. We fall back to using the
> BOOTP information if those options are not used.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> ---
>  grub-core/net/bootp.c | 72 +++++++++++++++++++++++++++++++------------
>  include/grub/net.h    |  2 ++
>  2 files changed, 54 insertions(+), 20 deletions(-)
>
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index 42117b72d..0c6756ea0 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -169,7 +169,9 @@ grub_net_configure_by_dhcp_ack (const char *name,
>    int mask = -1;
>    char server_ip[sizeof ("xxx.xxx.xxx.xxx")];
>    const grub_uint8_t *opt;
> -  grub_uint8_t opt_len;
> +  grub_uint8_t opt_len, overload = 0;
> +  const char *boot_file = 0, *server_name = 0;
> +  grub_size_t boot_file_len, server_name_len;
>
>    addr.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
>    addr.ipv4 = bp->your_ip;
> @@ -188,9 +190,36 @@ grub_net_configure_by_dhcp_ack (const char *name,
>    if (!inter)
>      return 0;
>
> -  if (size > OFFSET_OF (boot_file, bp))
> -    grub_env_set_net_property (name, "boot_file", bp->boot_file,
> -                               sizeof (bp->boot_file));
> +  opt = find_dhcp_option (bp, size, GRUB_NET_DHCP_OVERLOAD, &opt_len);
> +  if (opt && opt_len == 1)
> +    overload = *opt;
> +
> +  opt = find_dhcp_option (bp, size, GRUB_NET_DHCP_TFTP_SERVER_NAME, &opt_len);
> +  if (opt && opt_len)
> +    {
> +      server_name = (const char *) opt;
> +      server_name_len = opt_len;
> +    }
> +  else if (size > OFFSET_OF (server_name, bp) && !(overload & GRUB_DHCP_OPT_OVERLOAD_SNAME) &&
> +          bp->server_name[0])
> +    {
> +      server_name = bp->server_name;
> +      server_name_len = sizeof (bp->server_name);
> +    }
> +
> +  opt = find_dhcp_option (bp, size, GRUB_NET_DHCP_BOOTFILE_NAME, &opt_len);
> +  if (opt && opt_len)
> +    {
> +      boot_file = (const char *) opt;
> +      boot_file_len = opt_len;
> +    }
> +  else if (size > OFFSET_OF (boot_file, bp) && !(overload && GRUB_DHCP_OPT_OVERLOAD_FILE) &&
> +          bp->boot_file[0])
> +    {
> +      boot_file = bp->boot_file;
> +      boot_file_len = sizeof (bp->boot_file);
> +    }
> +
>    if (bp->server_ip)
>      {
>        grub_snprintf (server_ip, sizeof (server_ip), "%d.%d.%d.%d",
> @@ -221,35 +250,38 @@ grub_net_configure_by_dhcp_ack (const char *name,
>        *device = grub_xasprintf ("tftp,%s", server_ip);
>        grub_print_error ();
>      }
> -  if (size > OFFSET_OF (server_name, bp)
> -      && bp->server_name[0])
> +
> +  if (server_name)
>      {
> -      grub_env_set_net_property (name, "dhcp_server_name", bp->server_name,
> -                                 sizeof (bp->server_name));
> +      grub_env_set_net_property (name, "dhcp_server_name", server_name, server_name_len);
>        if (is_def && !grub_net_default_server)
>  	{
> -	  grub_net_default_server = grub_strdup (bp->server_name);
> +	  grub_net_default_server = grub_strdup (server_name);
>  	  grub_print_error ();
>  	}
>        if (device && !*device)
>  	{
> -	  *device = grub_xasprintf ("tftp,%s", bp->server_name);
> +	  *device = grub_xasprintf ("tftp,%s", server_name);
>  	  grub_print_error ();
>  	}
>      }
>
> -  if (size > OFFSET_OF (boot_file, bp) && path)
> +  if (boot_file)
>      {
> -      *path = grub_strndup (bp->boot_file, sizeof (bp->boot_file));
> -      grub_print_error ();
> -      if (*path)
> +      grub_env_set_net_property (name, "boot_file", boot_file, boot_file_len);
> +      if (path)
>  	{
> -	  char *slash;
> -	  slash = grub_strrchr (*path, '/');
> -	  if (slash)
> -	    *slash = 0;
> -	  else
> -	    **path = 0;
> +	  *path = grub_strndup (boot_file, boot_file_len);
> +	  grub_print_error ();
> +	  if (*path)
> +	    {
> +	      char *slash;
> +	      slash = grub_strrchr (*path, '/');
> +	      if (slash)
> +		*slash = 0;
> +	      else
> +		**path = 0;
> +	    }

I am not sure why you are changing the code starting from
"if (size > OFFSET_OF (boot_file, bp) && path)". Could you
enlighten me?

Daniel

