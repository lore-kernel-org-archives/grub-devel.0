Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHq6a-0002ZA-MD
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 10:37:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38818)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jHq6Y-0002Z3-LN
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:37:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jHq6X-0003x8-Iy
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:37:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37947)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jHq6X-0003sE-5F
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:37:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59530 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83076AbgC0Oge (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 27 Mar 2020 15:36:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 27 Mar 2020 15:36:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Flavio Suligoi <f.suligoi@asem.it>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 "glaubitz@debian.org" <glaubitz@debian.org>
Subject: Re: [PATCH] efi: add missed space in GRUB_EFI_GLOBAL_VARIABLE_GUID
Message-ID: <20200327143631.fu2rt7rsoictmfmt@tomti.i.net-space.pl>
References: <1585306489-1220-1-git-send-email-f.suligoi@asem.it>
 <CAEaD8JN3OL4TEDD8mP+t1E=hmCm=5bGoXs4D5XEG0qSWmxHcPg@mail.gmail.com>
 <00a3c0d0-9634-0b9b-bcf2-32424734eafd@physik.fu-berlin.de>
 <335b655f481d4e489a962aad377f8be7@asem.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <335b655f481d4e489a962aad377f8be7@asem.it>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 27 Mar 2020 14:37:03 -0000

On Fri, Mar 27, 2020 at 12:50:31PM +0000, Flavio Suligoi wrote:
> Hi Vladimir and Adrian,
>
> > On 3/27/20 1:11 PM, Vladimir 'phcoder' Serbinenko wrote:
> > > Could you explain why we would need this patch? It changes nothing
> > AFAICT
> >
> > It's a cosmetic change, there is one space character missing before the
> > last
> > value in the curly braces:
>
> Exactly, this is a cosmetic patch only.
> I'm working on a new EFI feature for our custom boards and I noticed this
> missed space.
>
> > >>  #define GRUB_EFI_GLOBAL_VARIABLE_GUID \
> > >> -  { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03,
> > >> 0x2B,0x8C }}
> > >> +  { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03,
> > >> 0x2B, 0x8C }}

I will take this cleanup patch...

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

