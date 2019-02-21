Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwsqG-00085f-7m
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 13:13:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42821)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwsqE-00085Z-UI
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:13:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwsqE-00046S-8G
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:13:02 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:51864)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gwsqD-000413-It
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:13:02 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x1LI90kb187975; Thu, 21 Feb 2019 18:12:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=RssDwLtvyUavYZEyZq27gymj/fCHCo74osKczJdq9xU=;
	b=4j6BEmMb4iiBfKcNIPYn7EHp2dbaHzAqCcK+n9JeaUWosEkJ+EeUlfY1RPoSxJTCPD5W
	tHuYGVt7kZFq/IQXaLgt9c/bZ6VL180DnRL6e2+0m2hQif3WbJjDLeW4pvV440fyfgct
	QzJTTssBmlP5uDT+JnPm/rqju2eopiFg00qOsqelw+MHyHTEXfII8sJwit0u/bN65YE1
	+BteGj4A27gDVAazoLruPzmNxEgM9xU8r1vHdF/3zK6L5w7t3TvNQyRfmuOigVCkMwlU
	nXYpL3sl0P3rSZPGSoeSgavq2h28wt0TY1l5l9mhK/6F+56HL0FQKhZj1uFVxu4oEwRX
	vg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2qp81ehxwc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 21 Feb 2019 18:12:55 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x1LICnS8012173
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 21 Feb 2019 18:12:49 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x1LIClck016953;
	Thu, 21 Feb 2019 18:12:47 GMT
Received: from tomti.i.net-space.pl (/10.175.187.233)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 21 Feb 2019 10:12:47 -0800
Date: Thu, 21 Feb 2019 19:12:42 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 3/9] net: dhcp: refactor DHCP packet transmission into
	separate function
Message-ID: <20190221181242.cbiqxqtgtgjwkh6u@tomti.i.net-space.pl>
References: <20190212174700.184741-1-andre.przywara@arm.com>
	<20190212174700.184741-4-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190212174700.184741-4-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9174
	signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=2 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=931
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1902210128
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Thu, 21 Feb 2019 18:13:03 -0000

On Tue, Feb 12, 2019 at 05:46:54PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> In contrast to BOOTP, DHCP uses a 4-way handshake, so requires to send
> packets more often.
>
> Refactor the generation and sending of the BOOTREQUEST packet into a
> separate function, so that future code can more easily reuse this.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

But one nitpick below...

> -	  err = grub_net_send_ip_packet (&ifaces[j], &target, &ll_target, nb,
> -					 GRUB_NET_IP_UDP);
> -	  grub_netbuff_free (nb);
> -	  if (err)
> -	    return err;
> +	  need_poll = 1;
>  	}
> -      if (!done)
> +      if (!need_poll)
>  	break;
>        grub_net_poll_cards (interval, 0);
>      }
>
>    err = GRUB_ERR_NONE;
> +

This is not needed.

Daniel

