Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQhJp-00048b-If
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 07:36:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQhJn-000453-6a
	for grub-devel@gnu.org; Wed, 06 Aug 2008 07:36:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQhJl-00041w-8D
	for grub-devel@gnu.org; Wed, 06 Aug 2008 07:36:38 -0400
Received: from [199.232.76.173] (port=59464 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQhJl-00041g-2j
	for grub-devel@gnu.org; Wed, 06 Aug 2008 07:36:37 -0400
Received: from aybabtu.com ([69.60.117.155]:45514)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KQhJk-00082H-Hu
	for grub-devel@gnu.org; Wed, 06 Aug 2008 07:36:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KQhCN-00055g-1v
	for grub-devel@gnu.org; Wed, 06 Aug 2008 13:28:59 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KQhIg-0000pu-Q5
	for grub-devel@gnu.org; Wed, 06 Aug 2008 13:35:30 +0200
Date: Wed, 6 Aug 2008 13:35:30 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080806113530.GA2718@thorin>
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Wed, 06 Aug 2008 11:36:39 -0000

On Wed, Aug 06, 2008 at 07:02:46PM +0800, Bean wrote:
> if checktime * * * 3-5 *; then
>   background_image /spring.png
> fi
> 
> if checktime * * * 6-8 *; then
>   background_image /summer.png
> fi
> 
> if checktime * * * 9-11 *; then
>   background_image /fall.png
> fi
> 
> if checktime * * * 1-2,12 *; then
>   background_image /winter.png
> fi

Nifty :-)

> +FUNCTION(grub_get_datetime)
> +	pushl	%ebp
> +	pushl	%ebx
> +
> +	pushl	%eax
> +	pushl	%edx
> +
> +	call	prot_to_real
> +	.code16
> +
> +	movb	$2, %ah
> +	clc
> +	int	$0x1a

Can we make this portable by accessing 0x70 / 0x71 I/O ports instead?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


