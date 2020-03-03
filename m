Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9Ame-0001rj-H3
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 11:52:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59755)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9AmY-0001o5-Kf
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:52:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9AmV-0001t9-E2
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:52:33 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44822)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9AmU-0001sc-VX
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:52:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53266 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S338993AbgCCQw0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 3 Mar 2020 17:52:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 17:52:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>, ps@pks.im
Cc: Paul Menzel <pmenzel@molgen.mpg.de>, grub-devel@gnu.org
Subject: Re: master fails to create moddep.lst, related to luks2 changes
Message-ID: <20200303165224.lkrobfkcheiombfz@tomti.i.net-space.pl>
References: <20200303094824.297e6f84.olaf@aepfle.de>
 <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
 <20200303162837.GA10784@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200303162837.GA10784@aepfle.de>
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
X-List-Received-Date: Tue, 03 Mar 2020 16:52:35 -0000

Adding Patrick...

On Tue, Mar 03, 2020 at 05:28:37PM +0100, Olaf Hering wrote:
> On Tue, Mar 03, Paul Menzel wrote:
>
> > Please bisect the problem to found out the commit introducing the build regression in your environment.
>
>
> git bisect start
> # bad: [d5a32255de0e073881980fca0262000c865b30dd] misc: Make grub_strtol() "end" pointers have safer const qualifiers
> git bisect bad d5a32255de0e073881980fca0262000c865b30dd
> # good: [4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08] sparc64: Fix BIOS Boot Partition support
> git bisect good 4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08
> # good: [528938d503088ce0e2fe7d83f8f711efefaed0fd] json: Import upstream jsmn-1.1.0
> git bisect good 528938d503088ce0e2fe7d83f8f711efefaed0fd
> # bad: [8c2c35dcc027a77aee48de89093d8770de0a8cf8] kern: Add %X option to printf functions
> git bisect bad 8c2c35dcc027a77aee48de89093d8770de0a8cf8
> # bad: [365e0cc3e7e44151c14dd29514c2f870b49f9755] disk: Implement support for LUKS2
> git bisect bad 365e0cc3e7e44151c14dd29514c2f870b49f9755
> # good: [9fbdec2f6b4fa8b549daa4d49134d1fe89d95ef9] bootstrap: Add gnulib's base64 module
> git bisect good 9fbdec2f6b4fa8b549daa4d49134d1fe89d95ef9
> # good: [dd3f49b106497416d4da557e8d583e1e9d6f2357] luks: Move configuration of ciphers into cryptodisk
> git bisect good dd3f49b106497416d4da557e8d583e1e9d6f2357
> # first bad commit: [365e0cc3e7e44151c14dd29514c2f870b49f9755] disk: Implement support for LUKS2
>
> This is always a clean build.
>
> Full logfile at https://build.opensuse.org/package/live_build_log/home:olh/grub2/SLE_15/x86_64
> # curl https://build.opensuse.org/build/home:olh/SLE_15/x86_64/grub2/_log

Patrick, could you take a look at this?

> Where is grub_debug_malloc/grub_debug_free supposed to come from?

IIRC these are memory allocator debug functions. It seems to me that
--disable-mm-debug is a culprit...

Daniel

