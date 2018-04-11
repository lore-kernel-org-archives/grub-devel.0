Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f6BsX-0002bC-3c
	for mharc-grub-devel@gnu.org; Wed, 11 Apr 2018 05:17:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1f6BsU-0002YE-BT
	for grub-devel@gnu.org; Wed, 11 Apr 2018 05:17:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1f6BsR-0000iU-6N
	for grub-devel@gnu.org; Wed, 11 Apr 2018 05:17:18 -0400
Received: from victor.provo.novell.com ([137.65.250.26]:56478
	helo=prv3-mh.provo.novell.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1f6BsQ-0000hR-Ta
	for grub-devel@gnu.org; Wed, 11 Apr 2018 05:17:15 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by prv3-mh.provo.novell.com with ESMTP (TLS encrypted);
	Wed, 11 Apr 2018 03:17:07 -0600
Date: Wed, 11 Apr 2018 17:17:03 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] pass kernel command line as verbatim
Message-ID: <20180411091703.z3eypksfbwvdtsrj@mazu>
Mail-Followup-To: grub-devel@gnu.org
References: <20180411085854.vjhgkax6ue7ecius@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180411085854.vjhgkax6ue7ecius@mazu>
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 137.65.250.26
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
X-List-Received-Date: Wed, 11 Apr 2018 09:17:19 -0000

And this bug report seems relevant ..

https://savannah.gnu.org/bugs/?49937

On Wed, Apr 11, 2018 at 04:58:54PM +0800, Michael Chang wrote:
> The command line has been processed by grub shell, then the result is expected
> to be passed to kernel command line as verbatim according to the grub manual
> [1][2].
> 
> This patch removes extra escape character added as it helps nothing but only
> creates trouble as you want them to be literal. Besides the surrounding
> double-quotes added is kept as it used to protect space.
> 
> [1] https://www.gnu.org/software/grub/manual/grub/html_node/linux.html#linux
> [2] https://www.gnu.org/software/grub/manual/grub/html_node/xen_005fhypervisor.html
> 
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/lib/cmdline.c | 12 ++----------
>  1 file changed, 2 insertions(+), 10 deletions(-)
> 
> diff --git a/grub-core/lib/cmdline.c b/grub-core/lib/cmdline.c
> index d5e10ee87..26b8131c8 100644
> --- a/grub-core/lib/cmdline.c
> +++ b/grub-core/lib/cmdline.c
> @@ -27,9 +27,7 @@ static unsigned int check_arg (char *c, int *has_space)
>  
>    while (*c)
>      {
> -      if (*c == '\\' || *c == '\'' || *c == '"')
> -	size++;
> -      else if (*c == ' ')
> +      if (*c == ' ')
>  	space = 1;
>  
>        size++;
> @@ -84,13 +82,7 @@ int grub_create_loader_cmdline (int argc, char *argv[], char *buf,
>  	*buf++ = '"';
>  
>        while (*c)
> -	{
> -	  if (*c == '\\' || *c == '\'' || *c == '"')
> -	    *buf++ = '\\';
> -
> -	  *buf++ = *c;
> -	  c++;
> -	}
> +	*buf++ = *c++;
>  
>        if (space)
>  	*buf++ = '"';
> -- 
> 2.16.1

