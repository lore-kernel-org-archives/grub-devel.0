Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h3lTA-000595-A1
	for mharc-grub-devel@gnu.org; Tue, 12 Mar 2019 13:45:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1h3lT7-00056C-6c
	for grub-devel@gnu.org; Tue, 12 Mar 2019 13:45:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1h3lT6-0002Uj-2R
	for grub-devel@gnu.org; Tue, 12 Mar 2019 13:45:37 -0400
Received: from cheddar.halon.org.uk ([93.93.131.118]:49176)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1h3lT2-0002Gy-VM
	for grub-devel@gnu.org; Tue, 12 Mar 2019 13:45:34 -0400
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1h3lSg-0008EN-Kl; Tue, 12 Mar 2019 17:45:10 +0000
Received: from steve by tack.einval.org with local (Exim 4.92)
	(envelope-from <93sam@debian.org>)
	id 1h3lRl-0002VV-Gc; Tue, 12 Mar 2019 17:44:13 +0000
Date: Tue, 12 Mar 2019 17:44:13 +0000
From: Steve McIntyre <93sam@debian.org>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Matthew Garrett <matthewgarrett@google.com>
Subject: Re: [PATCH 1/2] Add %X to grub_vsnprintf_real and friends
Message-ID: <20190312174359.GB4119@tack.einval.com>
References: <20190311150449.zs6rb54xqoknvrvb@riva.ucam.org>
	<20190311150519.htbwhyvguchvwh4d@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190311150519.htbwhyvguchvwh4d@riva.ucam.org>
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
X-List-Received-Date: Tue, 12 Mar 2019 17:45:38 -0000

On Mon, Mar 11, 2019 at 03:05:19PM +0000, Colin Watson wrote:
>This is needed for UEFI Boot* variables, which the standard says are
>named using upper-case hexadecimal.
>---
> grub-core/kern/misc.c | 10 ++++++++--
> 1 file changed, 8 insertions(+), 2 deletions(-)
>
>diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>index 3b633d51f..73f8e0e9e 100644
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
>@@ -603,7 +603,10 @@ grub_lltoa (char *str, int c, unsigned long long n)
>     do
>       {
> 	unsigned d = (unsigned) (n & 0xf);
>-	*p++ = (d > 9) ? d + 'a' - 10 : d + '0';
>+	*p = (d > 9) ? d + 'a' - 10 : d + '0';
>+	if (c == 'X')
>+	  *p = grub_toupper (*p);
>+	p++;

I'd be more tempted to simply do the upper-case stuff using

        if (c == 'x')
          *p++ = (d > 9) ? d + 'a' - 10 : d + '0';
        else
          *p++ = (d > 9) ? d + 'A' - 10 : d + '0';
        fi

rather than the call out to grub_toupper(), but that's just minor
nit-picking on style.

>       }
>     while (n >>= 4);
>   else
>@@ -676,6 +679,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
> 	{
> 	case 'p':
> 	case 'x':
>+	case 'X':
> 	case 'u':
> 	case 'd':
> 	case 'c':
>@@ -762,6 +766,7 @@ parse_printf_args (const char *fmt0, struct printf_args *args,
>       switch (c)
> 	{
> 	case 'x':
>+	case 'X':
> 	case 'u':
> 	  args->ptr[curn].type = UNSIGNED_INT + longfmt;
> 	  break;
>@@ -900,6 +905,7 @@ grub_vsnprintf_real (char *str, grub_size_t max_len, const char *fmt0,
> 	  c = 'x';
> 	  /* Fall through. */
> 	case 'x':
>+	case 'X':
> 	case 'u':
> 	case 'd':
> 	  {
>-- 
>2.17.1

Reviewed-by: Steve McIntyre <93sam@debian.org>

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"Because heaters aren't purple!" -- Catherine Pitt


