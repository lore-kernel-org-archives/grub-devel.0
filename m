Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KINJQ-0007yA-55
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2008 08:37:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KINJO-0007wj-Re
	for grub-devel@gnu.org; Mon, 14 Jul 2008 08:37:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KINJN-0007um-Bt
	for grub-devel@gnu.org; Mon, 14 Jul 2008 08:37:50 -0400
Received: from [199.232.76.173] (port=58307 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KINJN-0007uf-7r
	for grub-devel@gnu.org; Mon, 14 Jul 2008 08:37:49 -0400
Received: from c60.cesmail.net ([216.154.195.49]:34164)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KINJM-0002el-Tb
	for grub-devel@gnu.org; Mon, 14 Jul 2008 08:37:49 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 14 Jul 2008 08:37:47 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 022AB4F1869
	for <grub-devel@gnu.org>; Mon, 14 Jul 2008 08:37:46 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200807130354.44386.okuji@enbug.org>
References: <200807130354.44386.okuji@enbug.org>
Content-Type: text/plain
Date: Mon, 14 Jul 2008 08:37:45 -0400
Message-Id: <1216039065.9995.28.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: subversion repository structure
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
X-List-Received-Date: Mon, 14 Jul 2008 12:37:51 -0000

On Sun, 2008-07-13 at 03:54 +0200, Yoshinori K. Okuji wrote:
> Hello,
> 
> Thank all of you for making effort on moving the version control system to 
> Subversion. I think this is a big improvement, and I like it.
> 
> Now, I would like to talk about the structure. Currently, it looks like this:
> 
> trunk/
>       grub/
>       grub2/
> tags/
>       release*/
> branches/
>       prepare*/
> 
> IMO, this is not very convenient. This means that, when we want to create, 
> say, version 1.99, we would tag both grub and grub2. This does not sound good 
> to me.

If you look into any directory under tags or branches, is will have
either grub or grub2.  So not everything needs to be "tagged" (there is
no real tagging in Subversion, just copying).

Anyway, the current layout is in disagreement with the standard
Subversion practices.

> So, I think that this would be more appropriate:
> 
> grub/
>       trunk/
>       tags/
>       branches/
> grub2/
>       trunk/
>       tags/
>       branches/
> 
> Since grub and grub2 are totally different, it would be better to segregate 
> them completely this way.
> 
> What is your opinion?

I think grub should be a branch, e.g. grub-legacy.  It is our stable
branch essentially.  Even if the code is different, the purpose is the
same.

And we should avoid having intermediate "grub" or "grub2" directories
anywhere.

As for the git mirroring, please don't worry.  There were no complaints
after the Subversion switchover, so I guess another fresh import won't
be a big problem.

-- 
Regards,
Pavel Roskin


