Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKuqV-0004lI-ME
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 10:31:51 -0500
Received: from [140.186.70.92] (port=49356 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKuqC-0004bv-JX
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:31:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PKuq0-0003qD-9M
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:31:32 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:19276)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PKuq0-0003ph-3v
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:31:20 -0500
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oANFVFPn009710
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 23 Nov 2010 15:31:16 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oANBwMb6009814
	for <grub-devel@gnu.org>; Tue, 23 Nov 2010 15:31:15 GMT
Received: from abhmt017.oracle.com by acsmt353.oracle.com
	with ESMTP id 805854401290526265; Tue, 23 Nov 2010 07:31:05 -0800
Received: from [192.168.2.3] (/71.254.183.228)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 23 Nov 2010 07:31:04 -0800
References: <20101123133002.GE21862@riva.ucam.org>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (8C148)
In-Reply-To: <20101123133002.GE21862@riva.ucam.org>
Message-Id: <794DD534-8B39-4628-88DB-F6C05F3AFB49@oracle.com>
Date: Tue, 23 Nov 2010 07:31:01 -0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (iPhone Mail 8C148)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Pager weirdness
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Nov 2010 15:31:50 -0000

+100000 :).

On Nov 23, 2010, at 5:30 AM, Colin Watson <cjwatson@ubuntu.com> wrote:

> Am I the only one who finds GRUB's pager really strange?
> 
> I'm used to pagers behaving roughly like 'more' (actually 'less' but
> never mind that).  At the end of a page, you can press Space and you'll
> get another page of text, or you can press Return and you'll get another
> line of text.  I think most people with experience on Unix-like systems
> are familiar with this kind of thing.
> 
> GRUB's pager is pretty much backwards from this.  If you press Return,
> you get another page of text.  If you press Space, the comment in
> grub-core/normal/term.c says that you should get another "one lines"
> (sic) of text, but in fact you get two more lines.
> 
> How about something like this?  This seems to behave a lot more
> naturally for me.  Am I missing some subtle detail?
> 
> 2010-11-23  Colin Watson  <cjwatson@ubuntu.com>
> 
>    * grub-core/normal/term.c (print_more): Make \r or \n scroll one
>    line, and other keys scroll an entire page (previous handling was
>    for \r and \n to scroll a page and other keys to scroll two lines).
> 
> === modified file 'grub-core/normal/term.c'
> --- grub-core/normal/term.c    2010-09-30 19:04:09 +0000
> +++ grub-core/normal/term.c    2010-11-23 13:24:33 +0000
> @@ -91,16 +91,16 @@ print_more (void)
>   grub_term_restore_pos (pos);
>   grub_free (pos);
> 
> -  /* Scroll one lines or an entire page, depending on the key.  */
> +  /* Scroll one line or an entire page, depending on the key.  */
> 
>   if (key == '\r' || key =='\n')
> -    grub_normal_reset_more ();
> -  else
>     {
>       static struct term_state *state;
>       for (state = term_states; state; state = state->next)
> -    state->num_lines -= 2;
> +    state->num_lines--;
>     }
> +  else
> +    grub_normal_reset_more ();
> }
> 
> void
> 
> Thanks,
> 
> -- 
> Colin Watson                                       [cjwatson@ubuntu.com]
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

