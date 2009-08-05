Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYcL5-0001Z1-LW
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2009 04:59:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYcL2-0001Vp-7L
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:59:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYcKx-0001SR-59
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:59:11 -0400
Received: from [199.232.76.173] (port=44666 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYcKw-0001SM-VK
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:59:07 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:53552)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MYcKw-0007EC-At
	for grub-devel@gnu.org; Wed, 05 Aug 2009 04:59:06 -0400
Received: from [85.180.5.133] (e180005133.adsl.alicedsl.de [85.180.5.133])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1MYcKt0HfJ-000d0T; Wed, 05 Aug 2009 10:59:03 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.0908050132160.887115@oretfbsg.Jrfg.Fha.PBZ>
References: <alpine.GSO.2.00.0908050132160.887115@oretfbsg.Jrfg.Fha.PBZ>
Content-Type: text/plain
Date: Wed, 05 Aug 2009 11:00:00 +0200
Message-Id: <1249462800.3549.9.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+kIAyfA2cAZv+gaoErq9+hlKrDi9arabEmbN0
	0EVh5ez7UfmUVwQOQY2YC73Ho3OmvnU75RFWTmw8osAYak/yjS
	C9yypOrfBwk/taxE0pXUyOyYzQHC4hY
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: i386/pc/grub-setup.c question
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
X-List-Received-Date: Wed, 05 Aug 2009 08:59:12 -0000

Am Mittwoch, den 05.08.2009, 01:41 -0700 schrieb Seth Goldberg:
> Hi,
> 
> 
>    I've been looking at grub-setup.c and am perplexed by the following code:
> 
> 
>    /* Make sure that GRUB reads the identical image as the OS.  */
>    tmp_img = xmalloc (core_size);
>    core_path_dev = grub_util_get_path (dir, core_file);
> 
>    /* It is a Good Thing to sync two times.  */
>    sync ();
>    sync ();
> 
> #define MAX_TRIES       5
> 
>    for (i = 0; i < MAX_TRIES; i++)
>      {
>        grub_util_info ("attempting to read the core image `%s' from GRUB%s",
>                        core_path_dev, (i == 0) ? "" : " again");
> 
>        grub_disk_cache_invalidate_all ();
> 
>        file = grub_file_open (core_path_dev);
>        if (file)
>          {
>            if (grub_file_size (file) != core_size)
> 
>    ....
> 
> 
> 
>    Has the blocklist (--force) code path been tested? Since grub_file_open 
> fails if there's no device specified in the string, and since core_path_dev 
> cannot include a device spec (since it's a concatenation of the grub directory 
> + the core filename), I can't see how this loop could work, but I may be 
> missing something :).
> 

main () sets the root device if it's not given.
grub_file_open doestn't need a device if a root device is set.
Else things like `set root=(hd0,1);linux /vmlnuz' wouldn't work either
in real grub.
It works as long as the path is relative to the root.
I.e. grub-install --root-directory=/mnt /dev/sda1 is currenctly broken
but without --root-directory= it works.


-- 
Felix Zielcke
Proud Debian Maintainer



