Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j57WG-0001PP-1u
	for mharc-grub-devel@gnu.org; Fri, 21 Feb 2020 07:35:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49227)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j57WE-0001Op-Af
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j57WD-0000fa-DE
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:58 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48776)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j57WD-0000eR-31
 for grub-devel@gnu.org; Fri, 21 Feb 2020 07:34:57 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45030 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1938414AbgBUMew (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Feb 2020 13:34:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Feb 2020 13:34:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com
Subject: Re: [PATCH v2 2/6] types.h: add UINT-related macros needed for Argon2
Message-ID: <20200221123449.kxtktl3bud4v2brn@tomti.i.net-space.pl>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
 <e81db7d95900fd325779fc01aba9ead317ab1ff5.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e81db7d95900fd325779fc01aba9ead317ab1ff5.1582221462.git.ps@pks.im>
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
X-List-Received-Date: Fri, 21 Feb 2020 12:34:59 -0000

On Thu, Feb 20, 2020 at 07:00:50PM +0100, Patrick Steinhardt wrote:
> For the upcoming import of the Argon2 library, we need the macros
> GRUB_UINT32_MAX, GRUB_UINT32_C and GRUB_UINT64_C. Add them as a
> preparatory step.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  include/grub/types.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/include/grub/types.h b/include/grub/types.h
> index 035a4b528..35ba900dd 100644
> --- a/include/grub/types.h
> +++ b/include/grub/types.h
> @@ -137,6 +137,7 @@ typedef grub_int32_t	grub_ssize_t;
>  #define GRUB_SHRT_MAX 0x7fff
>  #define GRUB_SHRT_MIN (-GRUB_SHRT_MAX - 1)
>  #define GRUB_UINT_MAX 4294967295U
> +#define GRUB_UINT32_MAX 4294967295U
>  #define GRUB_INT_MAX 0x7fffffff
>  #define GRUB_INT_MIN (-GRUB_INT_MAX - 1)
>  #define GRUB_INT32_MAX 2147483647
> @@ -151,6 +152,13 @@ typedef grub_int32_t	grub_ssize_t;
>  #endif
>  # define GRUB_LONG_MIN (-GRUB_LONG_MAX - 1)
>
> +# define GRUB_UINT32_C(x) x ## U
> +# if GRUB_ULONG_MAX >> 31 >> 31 >> 1 == 1
> +#  define GRUB_UINT64_C(x) x##UL
> +# elif 1

#else?

Daniel

