Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaCJ1-0002S3-Ng
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 07:40:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaCJ0-0002PW-AD
	for grub-devel@gnu.org; Tue, 15 Jun 2004 07:40:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaCIy-0002MA-J2
	for grub-devel@gnu.org; Tue, 15 Jun 2004 07:40:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaCIy-0002Ln-Ek
	for grub-devel@gnu.org; Tue, 15 Jun 2004 07:40:40 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaCHq-0005Et-OW
	for grub-devel@gnu.org; Tue, 15 Jun 2004 07:39:31 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 18BC841FD; Tue, 15 Jun 2004 13:39:23 +0200 (CEST)
Date: Tue, 15 Jun 2004 13:39:23 +0200
To: grub-devel@gnu.org
Message-ID: <20040615113923.GA5398@artax.karlin.mff.cuni.cz>
Mail-Followup-To: grub-devel@gnu.org
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal/cmdline bug & patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Tue, 15 Jun 2004 11:40:42 -0000

patch of patch:

> --- grub2_x/normal/cmdline.c	2004-06-05 00:20:18.000000000 +0200
> +++ grub2_patched/normal/cmdline.c	2004-06-15 13:18:59.000000000 +0200
> @@ -55,8 +55,8 @@
>  	  for (i = 0; i < delsize; i++)
>  	    {
>  	      int pos = hist_end - i;
> -	      if (pos > hist_size)
> -		pos -= hist_size;
> +	      if (pos < hist_size)
here should be:  if (pos < 0)

> +		pos += hist_size;
>  	      grub_free (old_hist_lines[pos]);
>  	    }
>  
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.45509698821



