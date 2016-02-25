Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYzoE-0008K2-3T
	for mharc-grub-devel@gnu.org; Thu, 25 Feb 2016 12:34:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYzoC-0008JC-1B
	for grub-devel@gnu.org; Thu, 25 Feb 2016 12:34:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYzo8-0008Rw-RD
	for grub-devel@gnu.org; Thu, 25 Feb 2016 12:34:35 -0500
Received: from mail-lf0-x22a.google.com ([2a00:1450:4010:c07::22a]:34338)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYzo8-0008Rn-Dn
	for grub-devel@gnu.org; Thu, 25 Feb 2016 12:34:32 -0500
Received: by mail-lf0-x22a.google.com with SMTP id j78so37802217lfb.1
	for <grub-devel@gnu.org>; Thu, 25 Feb 2016 09:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-type:content-transfer-encoding;
	bh=G9XM82mMrwNn+z4BES8qAKpmqKcI2UYJ70AGDI4RSrw=;
	b=Zi31F8qD1ul1WngJvrOASAOml1rKAbrXICJXWeI9rdkJX7CVluotoCrzOTIBpGzpjk
	6LS/081eshU6dhtsnZLIB+GXhF8RrXhYnEEOuoFJH9S8yDVIlIjf96CCM5/M9+RwOhBh
	Lyw6hiV/MnbpsnEO8xNuADF8gJAj0QA62WdvDImMykATHXvK/b1OmISP19Os4YODY1zC
	TY/P1a9fV3g7HBGKdalvOiCjysidXSGgeeg4Rf5My5Lhsl+qUH9X04V7fXzmaKZ0IS1Y
	IxsrM+Th7B19hGGQWv96SnDE8CDvf0Auya683fzT2j1SmhtvoeCrOuI0vbNKaclWMI5c
	NOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type
	:content-transfer-encoding;
	bh=G9XM82mMrwNn+z4BES8qAKpmqKcI2UYJ70AGDI4RSrw=;
	b=G3RMd7CyDfizhYW6PWM7QMnvT38d/EYL7NgYpBn0pibpyfpOecRMPj3g9FPplrocv8
	XFrkRIfi1PFQAb7CgBnJ3ZefVjNCFlaTz93gJ1d/Yl0c1fhHdBq38axTXKhe2Xpbs2Ug
	B1OaRbdlk4e9a4TF/UXGanLggwREoyn3NuGkPNKcarfZvrWZcNx92jrUTqtzgcJ566tW
	hgu481ET7ul4OMWxAP/yefihMJnU4LyOqvic/9uBRZ49iHriij11dR3nFT28xkWFEOXM
	+b5y1c4H1iGr2dVJyh7d2mAa1ZEHqiWtUmGn3ZQG2u46hCZA5jYLJWSdZp7Zmr/ABfDR
	bLPQ==
X-Gm-Message-State: AG10YORzk6nzwSCIzKS+SR4gIfum+OswaFucXdAb+Be2Dkr4hZoqqUc3bGLcjmreGFqwvw==
X-Received: by 10.25.40.210 with SMTP id o201mr8235327lfo.44.1456421671143;
	Thu, 25 Feb 2016 09:34:31 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159]) by smtp.gmail.com with ESMTPSA id
	zr6sm1263514lbb.19.2016.02.25.09.34.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 25 Feb 2016 09:34:29 -0800 (PST)
Subject: Re: [PATCH v2 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
To: fu.wei@linaro.org, grub-devel@gnu.org, phcoder@gmail.com
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56CF3B24.6030605@gmail.com>
Date: Thu, 25 Feb 2016 20:34:28 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <1456382355-24614-5-git-send-email-fu.wei@linaro.org>
Content-Type: text/plain; charset=windows-1251
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22a
Cc: xen-devel@lists.xensource.com, Ian.Campbell@citrix.com, jcm@redhat.com,
	julien.grall@linaro.org, leif.lindholm@linaro.org,
	linaro-uefi@lists.linaro.org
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
X-List-Received-Date: Thu, 25 Feb 2016 17:34:37 -0000

25.02.2016 09:39, fu.wei@linaro.org пишет:
> From: Fu Wei <fu.wei@linaro.org>
> 
> delete: xen_linux, xen_initrd, xen_xsm
> add: xen_module
> 
> This update bases on
>     commit 0edd750e50698854068358ea53528100a9192902
>     Author: Vladimir Serbinenko <phcoder@gmail.com>
>     Date:   Fri Jan 22 10:18:47 2016 +0100
> 
>         xen_boot: Remove obsolete module type distinctions.
> 
> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> ---
>  docs/grub.texi | 32 +++++++++-----------------------
>  1 file changed, 9 insertions(+), 23 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 82f6fa4..0f99c50 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3861,9 +3861,7 @@ you forget a command, you can run the command @command{help}
>  * videoinfo::                   List available video modes
>  @comment * xen_*::              Xen boot commands
>  * xen_hypervisor::              Load xen hypervisor binary
> -* xen_linux::                   Load dom0 kernel for xen hypervisor
> -* xen_initrd::                  Load dom0 initrd for dom0 kernel
> -* xen_xsm::                     Load xen security module for xen hypervisor
> +* xen_module::                  Load xen modules for xen hypervisor
>  @end menu
>  
>  
> @@ -5141,30 +5139,18 @@ verbatim as the @dfn{kernel command-line}. Any other binaries must be
>  reloaded after using this command.
>  @end deffn
>  
> -@node xen_linux
> -@subsection xen_linux
> +@node xen_module
> +@subsection xen_module
>  
> -@deffn Command xen_linux file [arguments]
> -Load a dom0 kernel image for xen hypervisor at the booting process of xen.
> +@deffn Command xen_module [--nounzip] file [arguments]
> +Load a module for xen hypervisor at the booting process of xen.
>  The rest of the line is passed verbatim as the module command line.
> +Each module will be identified by the order in which the modules are added.
> +The 1st module: dom0 kernel image
> +The 2nd module: dom0 ramdisk
> +All subsequent modules: UNKNOW
>  @end deffn
>  

Hmm ... from previous discussion I gathered that Xen can detect module
type. What if there is no initrd for dom0? How can subsequent modules be
loaded then?

> -@node xen_initrd
> -@subsection xen_initrd
> -
> -@deffn Command xen_initrd file
> -Load a initrd image for dom0 kernel at the booting process of xen.
> -@end deffn
> -
> -@node xen_xsm
> -@subsection xen_xsm
> -
> -@deffn Command xen_xsm file
> -Load a xen security module for xen hypervisor at the booting process of xen.
> -See @uref{http://wiki.xen.org/wiki/XSM} for more detail.
> -@end deffn
> -
> -
>  @node Networking commands
>  @section The list of networking commands
>  
> 


