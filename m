Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Myrdf-0007fa-7r
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 14:34:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Myrdd-0007de-AU
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:34:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyrdX-0007Yd-Vy
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:34:52 -0400
Received: from [199.232.76.173] (port=60501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyrdX-0007YU-Iy
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:34:47 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45499 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MyrdX-0005gf-7J
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:34:47 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MyrdU-0002U5-TE
	for grub-devel@gnu.org; Fri, 16 Oct 2009 20:34:45 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MyrdU-0001q5-8j
	for grub-devel@gnu.org; Fri, 16 Oct 2009 20:34:44 +0200
Date: Fri, 16 Oct 2009 20:34:44 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091016183444.GC7037@thorin>
References: <4AD71E62.1010102@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AD71E62.1010102@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [BUGFIX] Fix rescue parser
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
X-List-Received-Date: Fri, 16 Oct 2009 18:34:53 -0000

On Thu, Oct 15, 2009 at 03:06:42PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> 
> -- 
> Regards
> Vladimir 'phcoder' Serbinenko
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 
> 

> diff --git a/ChangeLog b/ChangeLog
> index b0864a9..55bdc92 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,5 +1,11 @@
>  2009-10-15  Vladimir Serbinenko  <phcoder@gmail.com>
>  
> +	* kern/parser.c (grub_parser_split_cmdline): Fix incorrect counting
> +	of arguments. Return number of tokens and not arguments. All users
> +	updated.
> +

Sorry, this change is too scary for 1.97.  I'd rather release with a known
minor bug than with potential for major one.

After 1.97 is released, feel free to commit this.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


