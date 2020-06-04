Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jgoCH-00006R-4k
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2020 07:38:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1jgoCF-0008VS-IA
 for grub-devel@gnu.org; Thu, 04 Jun 2020 07:38:07 -0400
Received: from mail-lj1-x244.google.com ([2a00:1450:4864:20::244]:43789)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1jgoCE-0003xD-LW
 for grub-devel@gnu.org; Thu, 04 Jun 2020 07:38:07 -0400
Received: by mail-lj1-x244.google.com with SMTP id n24so6801341lji.10
 for <grub-devel@gnu.org>; Thu, 04 Jun 2020 04:38:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=BQe2qCzq1eYV6Bb3HnHPWz+Yz7ZT5jasXvbdEip6wjI=;
 b=gOFMsV/hDiqyv9sIfDgWRuHkRsUMwH9suJJ3z+Q9MblSkMlzIz5Nqh7qoUZrhlPW7W
 rq15J3x/1id52nOSNv1BdSeCWNAEjkUMcrhenBtbUYczf4SWWtBFhxL4sohOhvxiGOZZ
 c4JhwamxghaWMut5cWaP2+l/JWJzU/hVnoxRfAq1pbpzkOwaXwcdsQ5HYoY0jqSEpHLO
 v+2ZV0DpGaPK+049JGynzUfZFDUL3lBjccz+62EtcTTbfvEIFxxSoaz7SKaTekA+U49Z
 +sih1Z84YrvKuhMSSbCsEhCSDFGo6uK4j450gZz5WRvMfJxdwUZ2dwxBumWNVvs/CpB/
 Q43g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=BQe2qCzq1eYV6Bb3HnHPWz+Yz7ZT5jasXvbdEip6wjI=;
 b=IF2ViOHW2VhFOhFZyLUMpL/xF3+kY0ibBGFoU4rDRar+fHLke7319j41Q1NULBjKCv
 tCozxmxSOVsrr3iyquKUsNVguEHZ+75js5PGc4jGxQEjmYskdEBTN6tuUxf9kSLhjE0/
 iwjRTs19eflOD4aH5XPQc348ASqY1+jbcX28Uh95OJ5Tow683B/MvOrTqQ74F4wMgHF8
 Esr88bO/njYj7XfcE2+71PuDiq4Ypc15DGZKeEGX2OpNOiaaOYQQ/FALpBRpZ3enwXvG
 0NCruksugJMYoOM0OKYP9B2RNYW/bhsdw3Q+TNTEdIHGyDG+VhjJaePRXUjqVTXkXo8F
 mTYA==
X-Gm-Message-State: AOAM533B7q83gsqrAD7+8ryxLGdHf5Gw0HAd/BBDTHy+RUa3tQYlpVCl
 rNjWTsEGdvE7+BHCGwIJm7iWoFcLtvL1yrjczuDopM+kDls=
X-Google-Smtp-Source: ABdhPJwigBtT2Fwh7otXsn2Qle4FgCUsk4CVHIb9zmAb4Ln6X+Y1W8MN8J2BkYMhAZknBbh3Yhq/7t4JZjuf6RM8Cyc=
X-Received: by 2002:a2e:9d10:: with SMTP id t16mr1186423lji.46.1591270683497; 
 Thu, 04 Jun 2020 04:38:03 -0700 (PDT)
MIME-Version: 1.0
References: <20200604073326.3255847-1-javierm@redhat.com>
 <20200604073326.3255847-4-javierm@redhat.com>
In-Reply-To: <20200604073326.3255847-4-javierm@redhat.com>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Thu, 4 Jun 2020 13:37:52 +0200
Message-ID: <CAChj19OidHbQnfReG2OF-hbo6gCtXut6fBPaJ4kqKDDp3H6GtQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] efinet: UEFI IPv6 PXE support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::244;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-lj1-x244.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Jun 2020 11:38:07 -0000

Hi,

You replace the 'unused[52]' field before dhcp_discover with 51 bytes.
While the UEFI spec also defines the EFI_PXE_BASE_CODE_MODE struct in
this way it also specifies that an EFI_IP_ADDRESS is 16-byte buffer
aligned on a 4-byte boundary.
So there should probably be a grub_efi_uint8_t between tos and
station_ip to ensure the correct alignment

On Thu, Jun 4, 2020 at 9:34 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
>

>  typedef struct grub_efi_pxe_mode
>  {
> -  grub_uint8_t unused[52];
> +  grub_efi_boolean_t started;
> +  grub_efi_boolean_t ipv6_available;
> +  grub_efi_boolean_t ipv6_supported;
> +  grub_efi_boolean_t using_ipv6;
> +  grub_efi_boolean_t bis_supported;
> +  grub_efi_boolean_t bis_detected;
> +  grub_efi_boolean_t auto_arp;
> +  grub_efi_boolean_t send_guid;
> +  grub_efi_boolean_t dhcp_discover_valid;
> +  grub_efi_boolean_t dhcp_ack_received;
> +  grub_efi_boolean_t proxy_offer_received;
> +  grub_efi_boolean_t pxe_discover_valid;
> +  grub_efi_boolean_t pxe_reply_received;
> +  grub_efi_boolean_t pxe_bis_reply_received;
> +  grub_efi_boolean_t icmp_error_received;
> +  grub_efi_boolean_t tftp_error_received;
> +  grub_efi_boolean_t make_callbacks;
> +  grub_efi_uint8_t ttl;
> +  grub_efi_uint8_t tos;
> +  grub_efi_ip_address_t station_ip;
> +  grub_efi_ip_address_t subnet_mask;
>    grub_efi_pxe_packet_t dhcp_discover;
>    grub_efi_pxe_packet_t dhcp_ack;
>    grub_efi_pxe_packet_t proxy_offer;
>    grub_efi_pxe_packet_t pxe_discover;
>    grub_efi_pxe_packet_t pxe_reply;
> +  grub_efi_pxe_packet_t pxe_bis_reply;
> +  grub_efi_pxe_ip_filter_t ip_filter;
> +  grub_efi_uint32_t arp_cache_entries;
> +  grub_efi_pxe_arp_entry_t arp_cache[GRUB_EFI_PXE_BASE_CODE_MAX_ARP_ENTRIES];
> +  grub_efi_uint32_t route_table_entries;
> +  grub_efi_pxe_route_entry_t route_table[GRUB_EFI_PXE_BASE_CODE_MAX_ROUTE_ENTRIES];
> +  grub_efi_pxe_icmp_error_t icmp_error;
> +  grub_efi_pxe_tftp_error_t tftp_error;
>  } grub_efi_pxe_mode_t;
>
>  typedef struct grub_efi_pxe

