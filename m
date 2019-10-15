Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iKOPg-00052G-Ma
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2019 11:07:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44072)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iKOPd-0004yo-Vs
 for grub-devel@gnu.org; Tue, 15 Oct 2019 11:07:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iKOPc-0005Xv-L5
 for grub-devel@gnu.org; Tue, 15 Oct 2019 11:07:01 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42686)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iKOPc-0005X5-A7
 for grub-devel@gnu.org; Tue, 15 Oct 2019 11:07:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52198 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1928521AbfJOO0t (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Oct 2019 16:26:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Oct 2019 16:26:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Steve McIntyre <steve@einval.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH 2/3] Add %X option to printf functions
Message-ID: <20191015142647.y27plmamlosyc2qa@tomti.i.net-space.pl>
References: <20191004224427.22480-1-javierm@redhat.com>
 <20191004224427.22480-3-javierm@redhat.com>
 <20191005014716.GV5783@tack.einval.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191005014716.GV5783@tack.einval.com>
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
X-List-Received-Date: Tue, 15 Oct 2019 15:07:03 -0000

On Sat, Oct 05, 2019 at 02:47:23AM +0100, Steve McIntyre wrote:
> On Sat, Oct 05, 2019 at 12:44:26AM +0200, Javier Martinez Canillas wrote:
> >From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> >
> >The printf(3) function has support for the %X format specifier, to output
> >an unsigned hexadecimal integer in uppercase.
> >
> >This can be achived in GRUB using the %x format specifier in grub_printf()
> >and calling grub_toupper(), but it is more convenient if there is support
> >for %X in grub_printf().
> >
> >Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> >Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> >---
> >
> > grub-core/kern/misc.c | 7 +++++--
> > 1 file changed, 5 insertions(+), 2 deletions(-)
> >
> >diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> >index 3b633d51f4c..76e7fb22872 100644
> >--- a/grub-core/kern/misc.c
> >+++ b/grub-core/kern/misc.c
> >@@ -588,7 +588,7 @@ grub_divmod64 (grub_uint64_t n, grub_uint64_t d, grub_uint64_t *r)
> > static inline char *
> > grub_lltoa (char *str, int c, unsigned long long n)
> > {
> >-  unsigned base = (c == 'x') ? 16 : 10;
> >+  unsigned base = ((c == 'x') || (c == 'X')) ? 16 : 10;
> >   char *p;
> >
> >   if ((long long) n < 0 && c == 'd')
> >@@ -603,7 +603,7 @@ grub_lltoa (char *str, int c, unsigned long long n)
> >     do
> >       {
> > 	unsigned d = (unsigned) (n & 0xf);
> >-	*p++ = (d > 9) ? d + 'a' - 10 : d + '0';
> >+	*p++ = (d > 9) ? d + ((c == 'x') ? 'a' : 'A') - 10 : d + '0';
> >       }
> >     while (n >>= 4);
> >   else
> >@@ -676,6 +676,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
> > 	{
> > 	case 'p':
> > 	case 'x':
> >+	case 'X':
> > 	case 'u':
> > 	case 'd':
> > 	case 'c':
> >@@ -762,6 +763,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
> >       switch (c)
> > 	{
> > 	case 'x':
> >+	case 'X':
> > 	case 'u':
> > 	  args->ptr[curn].type = UNSIGNED_INT + longfmt;
> > 	  break;
> >@@ -900,6 +902,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
> > 	  c = 'x';
> > 	  /* Fall through. */
> > 	case 'x':
> >+	case 'X':
> > 	case 'u':
> > 	case 'd':
> > 	  {
>
> Ummm, isn't this exactly the same patch that Colin Watson proposed and
> I reviewed back in March, as part of his changeset for UEFI?
>
> https://lists.gnu.org/archive/html/grub-devel/2019-03/msg00121.html
>
> Oh, that never got applied. :-(

Well, IIRC because the whole patch series was not taken... :-(((
I hope that this time we will take it.

Daniel

