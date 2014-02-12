Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDcD4-0003KA-BE
	for mharc-grub-devel@gnu.org; Wed, 12 Feb 2014 10:58:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WDcCx-0003K2-QV
	for grub-devel@gnu.org; Wed, 12 Feb 2014 10:58:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WDcCt-0000S1-4A
	for grub-devel@gnu.org; Wed, 12 Feb 2014 10:58:43 -0500
Received: from mail-la0-x232.google.com ([2a00:1450:4010:c03::232]:56092)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WDcCs-0000Rc-Nr
	for grub-devel@gnu.org; Wed, 12 Feb 2014 10:58:39 -0500
Received: by mail-la0-f50.google.com with SMTP id ec20so7099397lab.23
	for <grub-devel@gnu.org>; Wed, 12 Feb 2014 07:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=G1rFE5RY6BDkF5jda3id9aROLxhVCWTN2Ur4BY7fTuQ=;
	b=woADa5vhfxEwidz4wUVImliVjevSPLOXO8vSoJJrD7NOQglb32htK7UhwAjlqPHZO/
	oGKkZ2IDFhEl1mEeMP8M8WxpinovCp0mlaMrp6XHcItcxYwm2ZhC10JYs3tQ8Z7slBPu
	aBz2Y4SUt0Mbp7ZRs3EkF27Re0oVdnksmNX7VquDJxuEt0wVT/EUWH/4nxP/SrsUfhQO
	bzjsa/QtAhIqifTfMqOgfMR8gFVXEgTpMS/I/oxEdlz3cp71b0FfFNsjBKqOwZcu/kc9
	ozJ812D/1gUw9M8Xnnallw9W1T2/zfiyl5BhMwFkO8V23eCZcfzxi+Wvf+hJ/Fq1VpUo
	FjAw==
X-Received: by 10.112.63.193 with SMTP id i1mr2315685lbs.54.1392220717494;
	Wed, 12 Feb 2014 07:58:37 -0800 (PST)
Received: from opensuse.site (ppp91-76-154-95.pppoe.mtu-net.ru. [91.76.154.95])
	by mx.google.com with ESMTPSA id h7sm24312902lbj.1.2014.02.12.07.58.36
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Wed, 12 Feb 2014 07:58:36 -0800 (PST)
Date: Wed, 12 Feb 2014 19:58:36 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2] EFI - PXE - include details from proxy
	(altserviceboot) offer when available (resend)
Message-ID: <20140212195836.73427e66@opensuse.site>
In-Reply-To: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
References: <6D165E863E048E4D86C25F15CEA5329787074F32@ORSMSX109.amr.corp.intel.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::232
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
X-List-Received-Date: Wed, 12 Feb 2014 15:58:48 -0000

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
> +ššššš grub_net_configure_by_dhcp_ack (card->name, card, 0,
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš (struct grub_net_bootp_packet *)
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš &pxe_mode->proxy_offer,
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš sizeof (pxe_mode->proxy_offer),
> +šššššššššššššššššššššššššššššššššššššššššššššššššššššššššššš ššš 1, device, path);

I think these two must be reverted. According to pxe spec, data
provided by DHCP server takes precedent over data provided by DHCP
Proxy and this patch does the opposite. This should hopefully give
client valid address again.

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


