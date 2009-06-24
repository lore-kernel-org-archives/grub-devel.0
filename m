Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJRFk-00019U-If
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2009 08:07:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJRFi-000193-Py
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:06:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJRFe-000184-7S
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:06:58 -0400
Received: from [199.232.76.173] (port=32815 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJRFe-00017w-2R
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:06:54 -0400
Received: from aybabtu.com ([69.60.117.155]:58263)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MJRFd-0000Rl-K8
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:06:53 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJQCT-0004GS-Ez
	for grub-devel@gnu.org; Wed, 24 Jun 2009 12:59:33 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJRFb-0000Nn-90
	for grub-devel@gnu.org; Wed, 24 Jun 2009 14:06:51 +0200
Date: Wed, 24 Jun 2009 14:06:51 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090624120651.GB1429@thorin>
References: <ca0f59980906240152h161ee8e7y49f0745715e6ff7b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980906240152h161ee8e7y49f0745715e6ff7b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Support splitting SOURCE in multiple rmk files
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Jun 2009 12:06:58 -0000

On Wed, Jun 24, 2009 at 04:52:26PM +0800, Bean wrote:
> diff --git a/conf/common.rmk b/conf/common.rmk
> index dc78df9..3402faf 100644
> --- a/conf/common.rmk
> +++ b/conf/common.rmk
> @@ -2,8 +2,9 @@
> 
>  # For grub-mkelfimage.
>  bin_UTILITIES += grub-mkelfimage
> -grub_mkelfimage_SOURCES = util/elf/grub-mkimage.c util/misc.c \
> -	util/resolve.c
> +#grub_mkelfimage_SOURCES = util/elf/grub-mkimage.c util/misc.c \
> +#	util/resolve.c
> +grub_mkelfimage_SOURCES = util/elf/grub-mkimage.c util/misc.c
>  util/elf/grub-mkimage.c_DEPENDENCIES = Makefile
> 
>  # For grub-probe.
> diff --git a/conf/i386.rmk b/conf/i386.rmk
> index 89496ae..8e9e582 100644
> --- a/conf/i386.rmk
> +++ b/conf/i386.rmk
> @@ -1,5 +1,8 @@
>  # -*- makefile -*-
> 
> +bin_UTILITIES += grub-mkelfimage
> +grub_mkelfimage_SOURCES = util/resolve.c
> +
>  pkglib_MODULES += cpuid.mod
>  cpuid_mod_SOURCES = commands/i386/cpuid.c
>  cpuid_mod_CFLAGS = $(COMMON_CFLAGS)

This looks very confusing.  If what is actually doing is append a new
string to the grub_mkelfimage_SOURCES variable, why not with "+=" ?

"=" means override the previous value.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


