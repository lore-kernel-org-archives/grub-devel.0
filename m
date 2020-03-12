Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCSir-00057y-01
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2020 14:38:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60191)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jCSio-00057b-3o
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:38:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jCSin-0001Zx-55
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:38:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33359)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jCSim-0001Xz-Qo
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:38:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44236 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1941465AbgCLSiM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 12 Mar 2020 19:38:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 12 Mar 2020 19:38:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: javierm@redhat.com, The development of GNU GRUB <grub-devel@gnu.org>,
 pjones@redhat.com
Subject: Re: compile error in master, restrict is missing
Message-ID: <20200312183808.qpfvx63f7yn45yyv@tomti.i.net-space.pl>
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <20200311115957.6aa21344.olaf@aepfle.de>
 <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
 <20200311164149.5763e1e5.olaf@aepfle.de>
 <b4348893-c6e0-cb1a-3044-3fbfb1ccb5ef@redhat.com>
 <20200312180126.3am5lxggurokvffa@tomti.i.net-space.pl>
 <20200312192022.047df1d8.olaf@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200312192022.047df1d8.olaf@aepfle.de>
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
X-List-Received-Date: Thu, 12 Mar 2020 18:38:19 -0000

On Thu, Mar 12, 2020 at 07:20:22PM +0100, Olaf Hering wrote:
> Am Thu, 12 Mar 2020 19:01:26 +0100
> schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> > Olaf, could you try the patch in the attachment?
>
> Yes, this fixes the compile errors. Thanks.

Great! So, I will post proper patch probably at the beginning of next
week. This one requires some polishing.

Olaf, in the mean time please fix your issue if possible.

Daniel

