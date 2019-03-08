Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2Dm3-000556-3A
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 06:34:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38300)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2Dly-000526-RK
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:34:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2Dlt-0001aD-Th
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:34:41 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:37094)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h2Dlt-0000jv-7e
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:34:37 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x28BY7u7053338; Fri, 8 Mar 2019 11:34:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=4bM/dIxf939xH9l5JxEnvQ5JIGy+njkH0vrB7KI0FcA=;
	b=WIarGG8kYvbS5PMgm8JyWcS/hw38FW48YpR+44bunWCDGMK8qD//Tht2ECCyCxxLeJO2
	OsDqyI+M59kfmVhHUIVhXr2zDT3WXMM3XK9A0JAJ8GD8IDUXCz9Uo8qpIWbaoKX4LfFI
	M/++qUD3KONeqwOGKq63qlC/GeByIKQrZUnGtDQEbPO19IsiJk351MhIjH7MoT0rRM8u
	WQtdLVcSUzTpqv617kDSg9IdaVwacJuXAphP0JdC79nPKDYeTL2qfQXF2Y9/Nt4Vxapv
	TXTOnXHQ7s+hN8yJqrujvocQHuyagwsFPGrUi9itEa4FTK3JYFNQYqCMDiXyw02nnlkE
	dw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2qyh8uqtpw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 08 Mar 2019 11:34:23 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x28BYNwG002519
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 8 Mar 2019 11:34:23 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x28BYNjW000622;
	Fri, 8 Mar 2019 11:34:23 GMT
Received: from tomti.i.net-space.pl (/10.175.206.91)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Mar 2019 03:34:22 -0800
Date: Fri, 8 Mar 2019 12:34:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 03/10] net: dhcp: Allow overloading legacy bootfile
	and name field
Message-ID: <20190308113418.y3d6syl6hnzyefgd@tomti.i.net-space.pl>
References: <20190307151416.49014-1-andre.przywara@arm.com>
	<20190307151416.49014-4-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190307151416.49014-4-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9188
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903080083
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
X-List-Received-Date: Fri, 08 Mar 2019 11:34:46 -0000

On Thu, Mar 07, 2019 at 03:14:09PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> DHCP specifies a special dummy option OVERLOAD, to allow DHCP options to
> spill over into the (legacy) BOOTFILE and SNAME fields.
>
> Parse and handle this option properly.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but one
nitpick below...

> ---
>  grub-core/net/bootp.c | 59 ++++++++++++++++++++++++++++++++++++++++++-
>  include/grub/net.h    |  1 +
>  2 files changed, 59 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> index 8d6763689..860d9c80d 100644
> --- a/grub-core/net/bootp.c
> +++ b/grub-core/net/bootp.c
> @@ -25,11 +25,19 @@
>  #include <grub/net/udp.h>
>  #include <grub/datetime.h>
>
> +enum
> +{
> +  GRUB_DHCP_OPT_OVERLOAD_FILE = 1,
> +  GRUB_DHCP_OPT_OVERLOAD_SNAME = 2,
> +};
> +
>  static const void *
>  find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t size,
>  		  grub_uint8_t opt_code, grub_uint8_t *opt_len)
>  {
>    const grub_uint8_t *ptr;
> +  grub_uint8_t overload = 0;
> +  int end = 0;
>    grub_size_t i;
>
>    if (opt_len)
> @@ -54,6 +62,7 @@ find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t size,
>    size -= sizeof (*bp);
>    i = sizeof (grub_uint32_t);
>
> +again:
>    while (i < size)
>      {
>        grub_uint8_t tagtype;
> @@ -67,7 +76,10 @@ find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t size,
>
>        /* End tag.  */
>        if (tagtype == GRUB_NET_BOOTP_END)
> -	break;
> +	{
> +	  end = 1;
> +	  break;
> +	}
>
>        if (i >= size)
>  	return NULL;
> @@ -84,9 +96,54 @@ find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t size,
>  	  return &ptr[i];
>  	}
>
> +      if (tagtype == GRUB_NET_DHCP_OVERLOAD && taglength == 1)
> +	overload = ptr[i];
> +
>        i += taglength;
>      }
>
> +  if (!end)
> +    return NULL;
> +
> +  /* RFC2131, 4.1, 23ff:
> +   * If the options in a DHCP message extend into the 'sname' and 'file'
> +   * fields, the 'option overload' option MUST appear in the 'options'
> +   * field, with value 1, 2 or 3, as specified in RFC 1533.  If the
> +   * 'option overload' option is present in the 'options' field, the
> +   * options in the 'options' field MUST be terminated by an 'end' option,
> +   * and MAY contain one or more 'pad' options to fill the options field.
> +   * The options in the 'sname' and 'file' fields (if in use as indicated
> +   * by the 'options overload' option) MUST begin with the first octet of
> +   * the field, MUST be terminated by an 'end' option, and MUST be
> +   * followed by 'pad' options to fill the remainder of the field.  Any
> +   * individual option in the 'options', 'sname' and 'file' fields MUST be
> +   * entirely contained in that field.  The options in the 'options' field
> +   * MUST be interpreted first, so that any 'option overload' options may
> +   * be interpreted.  The 'file' field MUST be interpreted next (if the
> +   * 'option overload' option indicates that the 'file' field contains
> +   * DHCP options), followed by the 'sname' field.
> +   *
> +   * FIXME: We do not explicitly check for trailing 'pad' options here.
> +   */
> +  end = 0;

It seems to me that this line is not needed... I can drop it before
committing the patch if you are OK with it.

> +  if (overload & GRUB_DHCP_OPT_OVERLOAD_FILE)
> +  {
> +    overload &= ~GRUB_DHCP_OPT_OVERLOAD_FILE;
> +    ptr = (grub_uint8_t *) &bp->boot_file[0];
> +    size = sizeof (bp->boot_file);
> +    i = 0;
> +    goto again;
> +  }
> +
> +  if (overload & GRUB_DHCP_OPT_OVERLOAD_SNAME)
> +  {
> +    overload &= ~GRUB_DHCP_OPT_OVERLOAD_SNAME;
> +    ptr = (grub_uint8_t *) &bp->server_name[0];
> +    size = sizeof (bp->server_name);
> +    i = 0;
> +    goto again;
> +  }
> +
>    return NULL;
>  }

Daniel

