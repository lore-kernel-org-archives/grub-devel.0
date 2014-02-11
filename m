Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WD0uC-0002ib-LP
	for mharc-grub-devel@gnu.org; Mon, 10 Feb 2014 19:08:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58649)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1WD0u4-0002iU-Ma
	for grub-devel@gnu.org; Mon, 10 Feb 2014 19:08:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1WD0tx-0003Gf-9S
	for grub-devel@gnu.org; Mon, 10 Feb 2014 19:08:44 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:50622)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1WD0tx-0003GO-2q
	for grub-devel@gnu.org; Mon, 10 Feb 2014 19:08:37 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id s1B08YCp005149
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 11 Feb 2014 00:08:35 GMT
Received: from userz7022.oracle.com (userz7022.oracle.com [156.151.31.86])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s1B08WFZ008461
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 11 Feb 2014 00:08:34 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userz7022.oracle.com (8.14.5+Sun/8.14.4) with ESMTP id
	s1B08WFB000410
	for <grub-devel@gnu.org>; Tue, 11 Feb 2014 00:08:32 GMT
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 10 Feb 2014 16:08:31 -0800
Date: Mon, 10 Feb 2014 16:08:04 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] EFI - PXE - include details from proxy (altserviceboot)
	offer when available
In-Reply-To: <6D165E863E048E4D86C25F15CEA5329787074A7E@ORSMSX109.amr.corp.intel.com>
Message-ID: <alpine.GSO.2.00.1402101606560.1833@oretfbsg>
References: <6D165E863E048E4D86C25F15CEA5329787074A7E@ORSMSX109.amr.corp.intel.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 11 Feb 2014 00:08:52 -0000

Hi,

Quoting Mroczek, Joseph T, who wrote the following on Mon, 10 Feb 2014:

> Addresses Bug# 41488
> https://savannah.gnu.org/bugs/?41488
>
> This is my first time submitting a patch. Please let me know what I can do to help drive this improvement.

   Since "unused[10]" is rather hard to understand, how about changing the 
pxe_mode structure to include the proper name for that member?  Your patch 
came at just the right moment for me, BTW ;).

  --S

>
> ~joe
>
> diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c
> --- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c	2013-12-24 11:29:27.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c	2014-02-10 16:37:22.566895600 -0500
> @@ -250,6 +250,12 @@
> 				    &pxe_mode->dhcp_ack,
> 				    sizeof (pxe_mode->dhcp_ack),
> 				    1, device, path);
> +    if (pxe_mode->unused[10])  //ProxyOfferRecieved
> +      grub_net_configure_by_dhcp_ack (card->name, card, 0,
> +				    (struct grub_net_bootp_packet *)
> +				    &pxe_mode->proxy_offer,
> +				    sizeof (pxe_mode->proxy_offer),
> +				    1, device, path);
>     return;
>   }
> }
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

