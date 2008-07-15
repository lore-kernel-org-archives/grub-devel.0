Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIswA-0004ww-Ay
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2008 18:23:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIsw9-0004wq-33
	for grub-devel@gnu.org; Tue, 15 Jul 2008 18:23:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIsw8-0004wT-Ec
	for grub-devel@gnu.org; Tue, 15 Jul 2008 18:23:56 -0400
Received: from [199.232.76.173] (port=60264 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIsw8-0004wP-Ah
	for grub-devel@gnu.org; Tue, 15 Jul 2008 18:23:56 -0400
Received: from c60.cesmail.net ([216.154.195.49]:38566)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KIsw8-0008JJ-7v
	for grub-devel@gnu.org; Tue, 15 Jul 2008 18:23:56 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 15 Jul 2008 18:23:54 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 43A3C4F1869
	for <grub-devel@gnu.org>; Tue, 15 Jul 2008 18:23:54 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200807152302.44888.okuji@enbug.org>
References: <200807130354.44386.okuji@enbug.org>
	<1216039065.9995.28.camel@dv>  <200807152302.44888.okuji@enbug.org>
Content-Type: text/plain
Date: Tue, 15 Jul 2008 18:23:53 -0400
Message-Id: <1216160633.8266.19.camel@dv>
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
X-List-Received-Date: Tue, 15 Jul 2008 22:23:57 -0000

On Tue, 2008-07-15 at 23:02 +0200, Yoshinori K. Okuji wrote:

> I don't agree on this. GRUB Legacy and GRUB 2 are developed fully 
> independently (if any). If we follow your way, the repository would look like 
> this:
> 
> branches/
>   grub-legacy/
>   prepare_0_97/
>   prepare_0_98/
>   prepare_1_98/
>   prepare_1_99/
>   ...
> 
> I feel that this has no logical structure. When we make a branch for GRUB 2, 
> we put it under branches, when we modify the "trunk" of GRUB Legacy, we do 
> under branches, when we make a branch for GRUB Legacy, we use branches...

Yes, that's my suggestion.  I understand that you may feel uneasy about
it, but I don't think we are going to do many releases from the legacy
branch, maybe one or none at all.

It's OK to have stable and development branches.  grub-legacy is
essentially our stable branch, even though it didn't start as a branch.

CVS is inherently asymmetric.  Certain things just don't work on
branches the way they work on trunk.  That's why it was reasonable to
avoid branches with CVS for anything but release preparation.

Subversion is (more) symmetric.  It's possible to develop on any branch,
check the entire history of files, merge changes from other branches.
Separating trunk from other branches in the standard Subversion
repository layout is primarily to give comfort to CVS users, who are
used to having one trunk with a special status.

We could have GRUB 2 under branches too and have no trunk.  But having
GRUB 2 as the trunk gives us the standard layout, which is a good thing.
In any case, I think it's better than any of the "two-headed" solutions.

-- 
Regards,
Pavel Roskin


