Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C1YkW-0001GA-En
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2004 19:06:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C1YkU-0001Ey-IA
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:06:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C1YkT-0001EG-8g
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:06:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C1YkS-0001ED-NV
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:06:09 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C1YfG-0005IF-Ct
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:00:46 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 500FA64B5; Mon, 30 Aug 2004 01:00:44 +0200 (CEST)
Date: Mon, 30 Aug 2004 01:00:44 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040829230044.GA7453@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87vffat3zq.fsf@marco.marco-g.com>
	<87zn4f17fl.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87zn4f17fl.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: JFS support (PATCH) and filesystem improvements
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
X-List-Received-Date: Sun, 29 Aug 2004 23:06:10 -0000


Only some comments of very small importance as proof that I have
read the patch.

--- slashes: ---
sub-function find_file():

> +      if (*name == '/')
> +	name++;

what about 'while' ? I mean if we remove first one slash, why not the
second (as in linux, a sequence of slashes acts as one slash).

> +  
> +      /* Remove trailing "/".  */
> +      if (name[grub_strlen (name) - 1] == '/')
> +	name[grub_strlen (name) - 1] = '\0';

This is not need if we skip _all_ slashes ...

> +	  /* Extract the actual part from the pathname.  */
> +	  next = grub_strchr (name, '/');
> +	  if (next)
> +	    {
> +	      next[0] = '\0';
> +	      next++;
> +	    }

... here. I propose: while (*next == '/') next++; instead of simply
incrementing.
--- :slashes end ---

> +	      /* The symlink is an absolute path, go back to the root inode.  */
> +	      if (symlink[0] == '/')
> +		{
> +		  free_node (oldnode);
> +		  oldnode = rootnode;
> +		}
And for relative path ... :
Please write somewhere that you expect correct behavior for '..'
entry. (e.g., in fshelp.h). When someone will implement weird fs,
he must know what this function expects.

> +	  
> +	  /* Fond the node!  */
Typo in comment :-).

> +      /* First block.  */
> +      if (i == pos / blocksize)
> +	{
> +	  skipfirst = blockoff;
> +	  blockend -= skipfirst;
> +	}
blockend ... not a good name: blockbytes? (hmm, also not very good.)

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.66118890407



