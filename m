Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xgvn6-00044P-Ky
	for mharc-grub-devel@gnu.org; Wed, 22 Oct 2014 09:17:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xgvn3-00043F-Ux
	for grub-devel@gnu.org; Wed, 22 Oct 2014 09:17:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xgvn2-00052f-5J
	for grub-devel@gnu.org; Wed, 22 Oct 2014 09:17:25 -0400
Received: from mail-qa0-x230.google.com ([2607:f8b0:400d:c00::230]:60558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xgvn1-00050I-W1
	for grub-devel@gnu.org; Wed, 22 Oct 2014 09:17:24 -0400
Received: by mail-qa0-f48.google.com with SMTP id x12so326549qac.35
	for <grub-devel@gnu.org>; Wed, 22 Oct 2014 06:17:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=oPrju32FSL1OOW2DOM6CRbshcWj2wwjsuVpK1q2uugg=;
	b=tEjPdyf2CxwhyW8NXU4WInK6QJunJapo9PBj9Bu1zTtrrE9wZzOkoaohMmTK+Y/6FE
	7lhBy11biMTM3pzTy57Y1jA7cfYP7juDBr5i0bwSKZsIwGGOyZ39cAV5d2vx+9XW4zVF
	ql7YeqK/tEvACv1cZtQmNKwSxOQNYBUza2jzyQidlFnLMZX2Em4lhJr5We2RnMTKover
	vcCX4JkXWBWwK0eoiLj1cGYkpyV7SpleK9FWmANDo3HUyle7l7mD5QiAkXF6w7MkKv+M
	QTTohe4e4TSJ8T1KzzoD8dJOKBwl4f9IbI/xlzXHTnE6EIwV6sK0LeFbCcbKSxJD7NQ+
	v2uA==
MIME-Version: 1.0
X-Received: by 10.229.35.197 with SMTP id q5mr55792240qcd.26.1413983843022;
	Wed, 22 Oct 2014 06:17:23 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Wed, 22 Oct 2014 06:17:22 -0700 (PDT)
In-Reply-To: <1413966197-12364-1-git-send-email-ijc@hellion.org.uk>
References: <1413966197-12364-1-git-send-email-ijc@hellion.org.uk>
Date: Wed, 22 Oct 2014 17:17:22 +0400
Message-ID: <CAA91j0U7hBDwPxnpR32hhnb9duVpRk3u7-aftTNO3xbn5Ckn=Q@mail.gmail.com>
Subject: Re: [PATCH] grub-install: Install PV Xen binaries into the upstream
	specified path
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::230
Cc: 759018@bugs.debian.org, Ian Campbell <ijc@hellion.org.uk>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Oct 2014 13:17:27 -0000

On Wed, Oct 22, 2014 at 12:23 PM, Ian Campbell <ijc@hellion.org.uk> wrote:
> Upstream have defined a specification for where guests ought to place their
> xenpv grub binaries in order to facilitate chainloading from a stage 1 grub
> loaded from dom0.
>
> http://xenbits.xen.org/docs/unstable-staging/misc/x86-xenpv-bootloader.html
>
> The spec calls for installation into /boot/xen/pvboot-i386.elf or
> /boot/xen/pvboot-x86_64.elf.
>
> Signed-off-by: Ian Campbell <ijc@hellion.org.uk>
> ---
>  util/grub-install.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 70f514c..5f4d737 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1979,6 +1979,14 @@ main (int argc, char *argv[])
>         }
>        break;
>
> +    case GRUB_INSTALL_PLATFORM_I386_XEN:
> +         grub_install_copy_file (imgfile, "/boot/xen/pvboot-i386.elf", 1);
> +         break;
> +
> +    case GRUB_INSTALL_PLATFORM_X86_64_XEN:
> +         grub_install_copy_file (imgfile, "/boot/xen/pvboot-x86_64.elf", 1);
> +         break;
> +

What ensures that /boot/xen exists? Should grub-install create it?

>      case GRUB_INSTALL_PLATFORM_MIPSEL_LOONGSON:
>      case GRUB_INSTALL_PLATFORM_MIPSEL_QEMU_MIPS:
>      case GRUB_INSTALL_PLATFORM_MIPS_QEMU_MIPS:
> @@ -1987,8 +1995,6 @@ main (int argc, char *argv[])
>      case GRUB_INSTALL_PLATFORM_MIPSEL_ARC:
>      case GRUB_INSTALL_PLATFORM_ARM_UBOOT:
>      case GRUB_INSTALL_PLATFORM_I386_QEMU:
> -    case GRUB_INSTALL_PLATFORM_I386_XEN:
> -    case GRUB_INSTALL_PLATFORM_X86_64_XEN:
>        grub_util_warn ("%s",
>                       _("WARNING: no platform-specific install was performed"));
>        break;
> --
> 2.1.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

