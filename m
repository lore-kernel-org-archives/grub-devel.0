Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSF0i-0000WF-K2
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:51:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSF0h-0000Um-EN
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:51:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSF0c-0000P2-DP
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:51:50 -0400
Received: from [199.232.76.173] (port=44512 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSF0c-0000Ok-26
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:51:46 -0400
Received: from mx20.gnu.org ([199.232.41.8]:43912)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSF0b-00032h-Bu
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:51:45 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MSF0a-0004yo-76
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:51:44 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSDv9-0003Cs-Kz
	for grub-devel@gnu.org; Sat, 18 Jul 2009 19:42:05 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSF0S-0003Y9-1B
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:51:36 +0200
Date: Sat, 18 Jul 2009 20:51:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718185136.GI8867@thorin>
References: <d7ead6de0907171559q71557f82v7712ae971f3d1c7c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907171559q71557f82v7712ae971f3d1c7c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] BFS support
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
X-List-Received-Date: Sat, 18 Jul 2009 18:51:51 -0000

On Sat, Jul 18, 2009 at 12:59:45AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Hello. Here is a patch to add BFS support to GRUB2. BFS is a
> filesystem which was originally developped by Be, Inc for their
> proprietary BeOS. When Be Inc was sold to Palm and developpement of
> BeOS ceased a community formed to rewrite it from scratch under MIT
> license. Currently this project named Haiku is usable and interesting
> even if it for the moment lacks important feature to achieve its goal
> of use-friendly desktop OS. Currently they have plans to add multiboot
> support (see another thread). As AtheFS is a descendent of BeOS based
> on BFS driver from Haiku I used already existing afs driver and added
> necessary ifdefs. As you can see AFS and BFS are very similar

Looks very cleanly integrated.  I have a pair of comments:

> +#ifdef BFS
> +#define B_KEY_INDEX_ALIGN 8
> +#else
> +#define B_KEY_INDEX_ALIGN 4
> +#endif
> +
>  #define B_KEY_INDEX_OFFSET(node) ((grub_uint16_t *) \
> -                                   ((char *) (node) + \
> -                                    sizeof (struct grub_afs_bnode) + \
> -                                    ((node->key_size + 3) & ~3)))
> +				  ((char *) (node) \
> +				   + ((sizeof (struct grub_afs_bnode)	\
> +				       + node->key_size + B_KEY_INDEX_ALIGN - 1) \
> +				      & ~(B_KEY_INDEX_ALIGN - 1))))

This looks like it would be a good case for using ALIGN_UP().

> +/* befs.c - The native BeOS/Haiku file-system.  */
> +#define BFS 1
> +#include "afs.c"

Can we name this macro consistently with the tar/cpio one?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


