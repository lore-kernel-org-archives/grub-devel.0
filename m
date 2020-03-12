Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCS9X-0002cw-Cy
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2020 14:01:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51724)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jCS9P-0002c3-8F
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:01:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jCS9M-0000KG-RJ
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:01:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33315)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jCS9M-0008PQ-Ee
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:01:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44188 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S168242AbgCLSB2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 12 Mar 2020 19:01:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 12 Mar 2020 19:01:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: olaf@aepfle.de
Cc: javierm@redhat.com, The development of GNU GRUB <grub-devel@gnu.org>,
 pjones@redhat.com
Subject: Re: compile error in master, restrict is missing
Message-ID: <20200312180126.3am5lxggurokvffa@tomti.i.net-space.pl>
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <20200311115957.6aa21344.olaf@aepfle.de>
 <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
 <20200311164149.5763e1e5.olaf@aepfle.de>
 <b4348893-c6e0-cb1a-3044-3fbfb1ccb5ef@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="vjualxyrw6fqdpdk"
Content-Disposition: inline
In-Reply-To: <b4348893-c6e0-cb1a-3044-3fbfb1ccb5ef@redhat.com>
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
X-List-Received-Date: Thu, 12 Mar 2020 18:01:45 -0000


--vjualxyrw6fqdpdk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Mar 11, 2020 at 04:57:13PM +0100, Javier Martinez Canillas wrote:
> On 3/11/20 4:41 PM, Olaf Hering wrote:
> > Am Wed, 11 Mar 2020 12:30:01 +0100
> > schrieb Javier Martinez Canillas <fmartine@redhat.com>:
> >
> >> +#if !(defined(__STDC_VERSION__) && (__STDC_VERSION__ >= 199901L))
> >
> > This does not help. I have seen similar code in one of the zstd headers.
>
> Yes, I mentioned in the commit message that it was taken from there...
>
> I would had expected that change to avoid the build failure. I wonder
> why it didn't help.
>
> > Whatever the outcome will be, it should get a 'Fixes commit d5a32255d' tag.
>
> Agreed.
>
> Daniel said that instead he will add a -std=gnu99 option so the compiler
> uses C99 even if is not its default.

Olaf, could you try the patch in the attachment? Please rerun
./autogen.sh and ./configure after applying it.

Daniel

--vjualxyrw6fqdpdk
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="std.patch"

diff --git a/configure.ac b/configure.ac
index 88c0adbae..77175c94b 100644
--- a/configure.ac
+++ b/configure.ac
@@ -36,7 +36,7 @@ AC_INIT([GRUB],[2.05],[bug-grub@gnu.org])
 AC_CONFIG_AUX_DIR([build-aux])
 
 # We don't want -g -O2 by default in CFLAGS
-: ${CFLAGS=""}
+: ${CFLAGS='-std=gnu99'}
 
 # Checks for build, host and target systems.
 AC_CANONICAL_BUILD
@@ -80,6 +80,12 @@ if test "x$TARGET_CFLAGS" = x; then
   TARGET_CFLAGS="$TARGET_CFLAGS -Os"
 fi
 
+TARGET_CFLAGS="$TARGET_CFLAGS -std=gnu99"
+
+BUILD_CFLAGS="$BUILD_CFLAGS -std=gnu99"
+
+HOST_CFLAGS="$HOST_CFLAGS -std=gnu99"
+
 # Default HOST_CPPFLAGS
 HOST_CPPFLAGS="$HOST_CPPFLAGS -Wall -W"
 HOST_CPPFLAGS="$HOST_CPPFLAGS -DGRUB_UTIL=1"

--vjualxyrw6fqdpdk--

