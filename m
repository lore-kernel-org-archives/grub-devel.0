Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZHRFn-0001NR-6h
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2015 02:42:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHRFl-0001NJ-Ex
	for grub-devel@gnu.org; Tue, 21 Jul 2015 02:42:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHRFk-0001v7-5t
	for grub-devel@gnu.org; Tue, 21 Jul 2015 02:42:13 -0400
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:36343)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHRFj-0001v1-Tc
	for grub-devel@gnu.org; Tue, 21 Jul 2015 02:42:12 -0400
Received: by lbbqi7 with SMTP id qi7so28748720lbb.3
	for <grub-devel@gnu.org>; Mon, 20 Jul 2015 23:42:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=WM+linpEVvFAGq0XLGtFa0ef6peLF4urq+2RAxndeUI=;
	b=bOzsj3IIIvGwpLJKE90A9oQPnUJgCjbHEuQGEJnKMU4X/9CobNSoL4y/E3XFiw+3K8
	z6GjiKpNv4Cc7vz8WZMJSS6j49ib/AF7Ru3tCuuTQ6D727Ld5LhveP84IHjOYpLs6nCM
	maMmsWrXQzIBk39FMMYOb29JQV75j31WzBjqp/wBn/GWhu/ag01XBmzkseNDaX4Shdxx
	3bVh+KJX81R36ohAOZbnwpXZxvx/XEir2epcbe4G8QAVt5Ua30eGtwjFLEcsH9RlE4Lg
	KMGeM7eEZBJ7isYwqzGfUx8A3xFX4k0iXv1EyEVS0iX4FOks9Q4xhADCvoDuClVp/gyh
	gMyw==
MIME-Version: 1.0
X-Received: by 10.152.22.99 with SMTP id c3mr32119823laf.32.1437460931048;
	Mon, 20 Jul 2015 23:42:11 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Mon, 20 Jul 2015 23:42:10 -0700 (PDT)
In-Reply-To: <1437402954-7375-3-git-send-email-daniel.kiper@oracle.com>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-3-git-send-email-daniel.kiper@oracle.com>
Date: Tue, 21 Jul 2015 09:42:10 +0300
Message-ID: <CAA91j0X_5N_=YeVHMJ-TCfQatR5xdYvXhxy+Ed+umEMUYaPdtQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/6] relocator: Do not use memory region if its starta
	is smaller than size
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
Cc: Juergen Gross <jgross@suse.com>, wei.liu2@citrix.com, keir@xen.org,
	Ian Campbell <ian.campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	andrew.cooper3@citrix.com, Roy Franz <roy.franz@linaro.org>,
	"Sun, Ning" <ning.sun@intel.com>, david.vrabel@citrix.com,
	Jan Beulich <jbeulich@suse.com>, Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com,
	Fu Wei <fu.wei@linaro.org>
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
X-List-Received-Date: Tue, 21 Jul 2015 06:42:14 -0000

On Mon, Jul 20, 2015 at 5:35 PM, Daniel Kiper <daniel.kiper@oracle.com> wrote:
> malloc_in_range() should not use memory region if its starta is smaller
> than size. Otherwise target wraps around and points to region which is
> usually not a RAM, e.g.:
>
> loader/multiboot.c:93: segment 0: paddr=0x800000, memsz=0x3f800000, vaddr=0x800000
> lib/relocator.c:1241: min_addr = 0x0, max_addr = 0xffffffffffffffff, target = 0x800000
> lib/relocator.c:434: trying to allocate in 0x800000-0xffffffffffffffff aligned 0x1 size 0x3f800000
> lib/relocator.c:434: trying to allocate in 0x0-0x800000 aligned 0x1 size 0x3f800000
> lib/relocator.c:434: trying to allocate in 0x0-0xffffffffffffffff aligned 0x1 size 0x3f800000
> lib/relocator.c:1188: allocated: 0xffffffffc07fffff+0x3f800000
> lib/relocator.c:1277: allocated 0xffffffffc07fffff/0x800000
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/lib/relocator.c |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> index f759c7f..4eee0c5 100644
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -748,7 +748,7 @@ malloc_in_range (struct grub_relocator *rel,
>               /* Found an usable address.  */
>               goto found;
>           }
> -       if (isinsidebefore && !isinsideafter && !from_low_priv)
> +       if (isinsidebefore && !isinsideafter && !from_low_priv && starta >= size)

That's too late, we need to check end of region on previous iteration.
Consider region of 128 bytes, requested size 129 and alignment 256.
Than starta still ends up high in memory.

>           {
>             target = starta - size;
>             if (target > end - size)
> --
> 1.7.10.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

