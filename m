Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iX2vX-0000xR-Iv
	for mharc-grub-devel@gnu.org; Tue, 19 Nov 2019 07:48:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58172)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iX2vU-0000vs-Ag
 for grub-devel@gnu.org; Tue, 19 Nov 2019 07:48:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iX2vT-00074O-7W
 for grub-devel@gnu.org; Tue, 19 Nov 2019 07:48:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55913)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iX2vS-000724-SW
 for grub-devel@gnu.org; Tue, 19 Nov 2019 07:48:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53694 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925425AbfKSMr7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 19 Nov 2019 13:47:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 19 Nov 2019 13:47:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: "Tottenham, Max via Grub-devel" <grub-devel@gnu.org>
Cc: "Tottenham, Max" <mtottenh@akamai.com>
Subject: Re: Transfering Data from GRUB to userspace?
Message-ID: <20191119124757.y6kdlvtqkc645mdj@tomti.i.net-space.pl>
References: <FA207278-A7AF-45F1-89FF-AC2A55DB79D0@akamai.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <FA207278-A7AF-45F1-89FF-AC2A55DB79D0@akamai.com>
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
X-List-Received-Date: Tue, 19 Nov 2019 12:48:13 -0000

On Tue, Nov 19, 2019 at 02:01:11AM +0000, Tottenham, Max via Grub-devel wrote:
> Original mail seems to have been eaten again, apologies if you already received this.
>
> On 11/15, Daniel Kiper wrote:
> > On Thu, Nov 14, 2019 at 10:27:10AM +0000, Max Tottenham via Grub-devel wrote:
> > > On 10/28, Daniel Kiper wrote:
> > > > Hi Max,
> > >
> > > ...
> > > I suppose for adding support to [3] the idea would be to define a new
> > > generic boot information structure.
> > >
> > > Maybe something like:
> > >
> > > Generic 64bit data blob:
> > >     +----------------------------------------------------+
> > > u32 | type = 22                                          |
> > > u32 | size = 28                                          |
> > > u64 | data_load_addr = <paddr of loaded data>            |
> > > u64 | data_len = <length of loaded data>                 |
> > > u32 | data_type = <Some ENUM>                            |
> >
> > Why do you need data_type?
> >
> > >     +----------------------------------------------------+
>
> My initial thought was that it would be an easy way to create a
> 'generic' boot info struct where 'type' defines that it's a generic
> type, and 'data_type' is a separate type field that is interpreted by
> defined by the loaded OS, I suppose the alternative would be to declare

This is more or less what I expected. I do not want that because it will
make confusion and may encourage people to interpret data_type as they
want to without obeying the spec.

> separate boot info struct's for each purpose (so for my purpose a simple
> 'log' type struct would suffice).

I am OK with that. And this log may define various log types and formats
in own header.

> > So, AIUI you want to have a self-contained "log" structure which can be
> > pointed from setup_indirect or Multiboot2. Am I right? If this is true
> > then I am OK with the idea.
>
> Correct.
>
> > However, I would like to ask you to involve other interested groups
> > and people in further discussions, e.g. relevant Linux maintainers,
> > BSD maintainers and Xen maintainers (yes, Xen is using Multiboot2). If
> > you need some email addresses I can send you them.
> >
>
> I'd greatly appreciate it if you'd be able to send me over the relevant
> maintainers/mailing list addresses.

Will do.

Daniel

