Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDFr2-0003PZ-JG
	for mharc-grub-devel@gnu.org; Tue, 11 Feb 2014 11:06:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WDFqw-0003Oq-Ge
	for grub-devel@gnu.org; Tue, 11 Feb 2014 11:06:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WDFqr-00060m-OB
	for grub-devel@gnu.org; Tue, 11 Feb 2014 11:06:30 -0500
Received: from mail-la0-x22b.google.com ([2a00:1450:4010:c03::22b]:49809)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WDFqr-00060N-8A
	for grub-devel@gnu.org; Tue, 11 Feb 2014 11:06:25 -0500
Received: by mail-la0-f43.google.com with SMTP id pv20so5989731lab.2
	for <grub-devel@gnu.org>; Tue, 11 Feb 2014 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=WU6SkmCyASb65ixHvwUVfHFKOJ+ri+vVheI0J/p6Pb8=;
	b=e8FzPitmt1ahZR1020VTfuemVKducaq4KTiOJgfm0Ky0ObEbZzmC9fRG8JIDjZS2fy
	RJvRXBrHEuG98ndMBhoR4PaPMADKSxkWDp7xtlWvH1gdOcqZIKG70gdaNTwHxweTy4Wx
	HnJfW76Ru/8Th88kj39vgVeAmPzKnqY89VEpSq1nWXQezZ08EbRUnj/rWX8YKquq9vvi
	LHCzGeYZLyd4dw+Sw5PhvQPT4Sw4Y+h5KYrdiq81bFhR4YTkrN5XVrDI+J/ajTggUq0/
	6pCCt9zYBgCtV8k1PJ6nijAaOR2Yl37en3Prq+y9vCPeGXgK2256OdVf49XPFfXFkAUF
	eY2w==
X-Received: by 10.152.6.199 with SMTP id d7mr27477955laa.22.1392134783039;
	Tue, 11 Feb 2014 08:06:23 -0800 (PST)
Received: from opensuse.site (ppp91-76-154-95.pppoe.mtu-net.ru. [91.76.154.95])
	by mx.google.com with ESMTPSA id jf8sm20241786lbc.8.2014.02.11.08.06.22
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 11 Feb 2014 08:06:22 -0800 (PST)
Date: Tue, 11 Feb 2014 20:06:20 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Message-ID: <20140211200620.31c3459a@opensuse.site>
In-Reply-To: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22b
Cc: joseph.t.mroczek@intel.com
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
X-List-Received-Date: Tue, 11 Feb 2014 16:06:35 -0000

÷ Tue, 11 Feb 2014 02:20:19 +0000
"Mroczek, Joseph T" <joseph.t.mroczek@intel.com> ÐÉÛÅÔ:

> Updated efi api.h with more of pxe mode structure. Definitions from uEFI specification v2.4 errata A.
> 
> I had to update the typedef for grub_efi_ip_address_t, but it did not seem to be used anywhere at this point.
> 
> There is a minor issue that it is still not capturing the file name. It is beyond my skill level to track down exactly why and fix it safely.
> 
> Please let me know if there is anything more I can do.
> 
> ~joe
> 
> diff -Naur grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.c
> --- grub-2.02~beta2/grub-core/net/drivers/efi/efinet.c 2013-12-24 11:29:27.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm/grub-core/net/drivers/efi/efinet.cššššššššššššššš 2014-02-10 20:21:29.342895600 -0500
> @@ -250,6 +250,12 @@
> šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš šššš&pxe_mode->dhcp_ack,
> šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššššsizeof (pxe_mode->dhcp_ack),
> šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš šššš1, device, path);
> +ššš if (pxe_mode->proxy_offer_received)

Should not preceding grub_net_configure_by_dhcp_ack be made conditional
on pxe_mode->dhcp_ack_received as well?

> +ššššš grub_net_configure_by_dhcp_ack (card->name, card, 0,
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš (struct grub_net_bootp_packet *)
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš &pxe_mode->proxy_offer,
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš sizeof (pxe_mode->proxy_offer),
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš 1, device, path);
> šššš return;
> šš }
> }
> diff -Naur grub-2.02~beta2/include/grub/efi/api.h grub-2.02~beta2-bug41488-jtm/include/grub/efi/api.h
> --- grub-2.02~beta2/include/grub/efi/api.hšššššššš 2013-12-24 12:04:54.000000000 -0500
> +++ grub-2.02~beta2-bug41488-jtm/include/grub/efi/api.hššššššš 2014-02-10 20:30:32.754895600 -0500
> @@ -526,7 +526,7 @@
> typedef grub_uint8_t grub_efi_mac_address_t[32];
> typedef grub_uint8_t grub_efi_ipv4_address_t[4];
> typedef grub_uint16_t grub_efi_ipv6_address_t[8];
> -typedef grub_uint8_t grub_efi_ip_address_t[8] __attribute__ ((aligned(4)));
> +typedef grub_uint8_t grub_efi_ip_address_t[16] __attribute__ ((aligned(4)));
> typedef grub_efi_uint64_t grub_efi_physical_address_t;
> typedef grub_efi_uint64_t grub_efi_virtual_address_t;
> 
> @@ -1342,12 +1342,33 @@
> 
> štypedef struct grub_efi_pxe_mode
> {
> -š grub_uint8_t unused[52];
> +š grub_uint8_t started;
> +š grub_uint8_t ipv6_available;
> +š grub_uint8_t ipv6_supported;
> +š grub_uint8_t using_ipv6;
> +š grub_uint8_t bis_supported;
> +š grub_uint8_t bis_detected;
> +š grub_uint8_t auto_arp;
> +š grub_uint8_t send_guid;
> +š grub_uint8_t dhcp_discover_valid;
> +š grub_uint8_t dhcp_ack_received;
> +š grub_uint8_t proxy_offer_received;
> +š grub_uint8_t pxe_discover_valid;
> +š grub_uint8_t pxe_reply_received;
> +š grub_uint8_t pxe_bis_reply_received;
> +š grub_uint8_t icmp_error_received;
> +š grub_uint8_t tftp_error_received;
> +š grub_uint8_t make_callbacks;
> +š grub_uint8_t ttl;
> +š grub_uint8_t tos;
> +š grub_efi_ip_address_t station_ip;
> +š grub_efi_ip_address_t subnet_mask;
> šš grub_efi_pxe_packet_t dhcp_discover;
> šš grub_efi_pxe_packet_t dhcp_ack;
> šš grub_efi_pxe_packet_t proxy_offer;
> šš grub_efi_pxe_packet_t pxe_discover;
> šš grub_efi_pxe_packet_t pxe_reply;
> +š grub_efi_pxe_packet_t pxe_bis_reply;
> } grub_efi_pxe_mode_t;
> 
> štypedef struct grub_efi_pxe
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


