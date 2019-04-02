Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hBAwh-0000Ss-2T
	for mharc-grub-devel@gnu.org; Tue, 02 Apr 2019 00:22:47 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1hBAwf-0000MN-1Q
	for grub-devel@gnu.org; Tue, 02 Apr 2019 00:22:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1hBAoY-0008SH-OH
	for grub-devel@gnu.org; Tue, 02 Apr 2019 00:14:25 -0400
Received: from cheddar.halon.org.uk ([93.93.131.118]:50664)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1hBAoV-0008Ig-55
	for grub-devel@gnu.org; Tue, 02 Apr 2019 00:14:21 -0400
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1hBAoQ-0007vz-EF; Tue, 02 Apr 2019 05:14:14 +0100
Received: from steve by tack.local with local (Exim 4.92)
	(envelope-from <93sam@debian.org>)
	id 1hBAoI-0003px-KU; Tue, 02 Apr 2019 05:14:06 +0100
Date: Tue, 2 Apr 2019 05:14:06 +0100
From: Steve McIntyre <93sam@debian.org>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Matthew Garrett <matthewgarrett@google.com>
Subject: Re: [PATCH v3 1/2] Add %X to grub_vsnprintf_real and friends
Message-ID: <20190402041357.GI25446@tack.einval.com>
References: <20190323134146.cg5qptgyyhdemm74@riva.ucam.org>
	<20190323134208.4mgomlrrdthjcsvn@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190323134208.4mgomlrrdthjcsvn@riva.ucam.org>
X-attached: none
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 93.93.131.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Apr 2019 04:22:46 -0000

Apologies for the delayed review - lots of travel at the moment... :-/

On Sat, Mar 23, 2019 at 01:42:08PM +0000, Colin Watson wrote:
>This is needed for UEFI Boot* variables, which the standard says are
>named using upper-case hexadecimal.
>
>Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
>---
> grub-core/kern/misc.c | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>index 3b633d51f..18cad5803 100644
>--- a/grub-core/kern/misc.c
>+++ b/grub-core/kern/misc.c
>@@ -588,7 +588,7 @@ grub_divmod64 (grub_uint64_t n, grub_uint64_t d, grub_uint64_t *r)
> static inline char *
> grub_lltoa (char *str, int c, unsigned long long n)
> {
>-  unsigned base = (c == 'x') ? 16 : 10;
>+  unsigned base = (c == 'x' || c == 'X') ? 16 : 10;
>   char *p;
> 
>   if ((long long) n < 0 && c == 'd')
>@@ -603,7 +603,7 @@ grub_lltoa (char *str, int c, unsigned long long n)
>     do
>       {
> 	unsigned d = (unsigned) (n & 0xf);
>-	*p++ = (d > 9) ? d + 'a' - 10 : d + '0';
>+	*p++ = (d > 9) ? d + ((c == 'x') ? 'a' : 'A') - 10 : d + '0';

Yay, nested ternaries! Hardly the most readable code, but meh.

>       }
>     while (n >>= 4);
>   else
>@@ -676,6 +676,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
> 	{
> 	case 'p':
> 	case 'x':
>+	case 'X':
> 	case 'u':
> 	case 'd':
> 	case 'c':
>@@ -762,6 +763,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
>       switch (c)
> 	{
> 	case 'x':
>+	case 'X':
> 	case 'u':
> 	  args->ptr[curn].type = UNSIGNED_INT + longfmt;
> 	  break;
>@@ -900,6 +902,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
> 	  c = 'x';
> 	  /* Fall through. */
> 	case 'x':
>+	case 'X':
> 	case 'u':
> 	case 'd':
> 	  {

Reviewed-by: Steve McIntyre <93sam@debian.org>

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"I suspect most samba developers are already technically insane... Of
 course, since many of them are Australians, you can't tell." -- Linus Torvalds


