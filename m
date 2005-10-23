Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETW3Q-00059Z-Mn
	for mharc-grub-devel@gnu.org; Sat, 22 Oct 2005 22:57:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETW3O-00056e-Ms
	for grub-devel@gnu.org; Sat, 22 Oct 2005 22:57:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETW3N-00055q-4r
	for grub-devel@gnu.org; Sat, 22 Oct 2005 22:57:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETW3N-00055n-0q
	for grub-devel@gnu.org; Sat, 22 Oct 2005 22:57:45 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETW3N-0008Rd-9n
	for grub-devel@gnu.org; Sat, 22 Oct 2005 22:57:45 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ETW3I-00085u-Ad
	for grub-devel@gnu.org; Sat, 22 Oct 2005 22:57:40 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <200510212320.31578.T.E.Baldwin99@members.leeds.ac.uk>
References: <200510212320.31578.T.E.Baldwin99@members.leeds.ac.uk>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <1c89c6dfa87fc51b6267b7802c9fc2e1@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 22 Oct 2005 21:57:34 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b07f59eaa7860a0c52ba34f806aba110350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: ls and grub_vsprintf bug fixes.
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
X-List-Received-Date: Sun, 23 Oct 2005 02:57:47 -0000

On Oct 21, 2005, at 5:20 PM, Timothy Baldwin wrote:
>
> Normal mode ls leaks disk handles because it doesn't close files 
> properly.
> grub_vsprintf doesn't terminate a string it passes to grub_strtoul.

Have these fixes been applied? Savannah seems to be down, so I can't 
tell. :(

I am happy with both of these.

-Hollis

> 2005-10-21  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>
>
> 	* commands/ls.c (grub_ls_list_files) <long format>:
> 	Close file with grub_file_close.
>
> 	* kern/misc.c (grub_vsprintf) <Read formatting parameters>:
> 	Terminate S.
>
>
> diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x
> '*.orig' -x CVS grub2-submitted/commands/ls.c grub2-arm/commands/ls.c
> --- grub2-submitted/commands/ls.c	2005-08-20 08:27:40.000000000 +0100
> +++ grub2-arm/commands/ls.c	2005-10-21 22:14:35.000000000 +0100
> @@ -130,7 +130,7 @@ grub_ls_list_files (char *dirname, int l
>  		grub_printf ("%-12d", file->size);
>  	
>  	    }
> -	  (fs->close) (file);
> +	  grub_file_close (file);
>        	}
>        else
>  	grub_printf ("%-12s", "DIR");
> diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x
> '*.orig' -x CVS grub2-submitted/kern/misc.c grub2-arm/kern/misc.c
> --- grub2-submitted/kern/misc.c	2005-08-21 07:46:28.000000000 +0100
> +++ grub2-arm/kern/misc.c	2005-10-21 19:21:46.000000000 +0100
> @@ -577,8 +577,9 @@ grub_vsprintf (char *str, const char *fm
>
>  	  if (p > fmt)
>  	    {
> -	      char s[p - fmt];
> +	      char s[p - fmt + 1];
>  	      grub_strncpy (s, fmt, p - fmt);
> +	      s[p - fmt] = 0;
>  	      if (s[0] == '0')
>  		zerofill = '0';
>  	      format1 = grub_strtoul (s, 0, 10);
>
>
> -- 
> Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
> No to software patents!    Victory to the iraqi resistance!
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



