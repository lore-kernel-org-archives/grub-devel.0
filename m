Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KItpG-0000VY-KM
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2008 19:20:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KItpF-0000V2-Ew
	for grub-devel@gnu.org; Tue, 15 Jul 2008 19:20:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KItpF-0000UQ-0d
	for grub-devel@gnu.org; Tue, 15 Jul 2008 19:20:53 -0400
Received: from [199.232.76.173] (port=55677 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KItpE-0000UL-MH
	for grub-devel@gnu.org; Tue, 15 Jul 2008 19:20:52 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:38033 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KItpE-0007NN-CV
	for grub-devel@gnu.org; Tue, 15 Jul 2008 19:20:52 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 98D953D97C
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 01:26:30 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 16 Jul 2008 01:20:50 +0200
User-Agent: KMail/1.9.9
References: <200807130354.44386.okuji@enbug.org>
	<200807152302.44888.okuji@enbug.org> <1216160633.8266.19.camel@dv>
In-Reply-To: <1216160633.8266.19.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807160120.50566.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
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
X-List-Received-Date: Tue, 15 Jul 2008 23:20:53 -0000

On Wednesday 16 July 2008 00:23:53 Pavel Roskin wrote:
> Yes, that's my suggestion.  I understand that you may feel uneasy about
> it, but I don't think we are going to do many releases from the legacy
> branch, maybe one or none at all.
>
> It's OK to have stable and development branches.  grub-legacy is
> essentially our stable branch, even though it didn't start as a branch.
>
> CVS is inherently asymmetric.  Certain things just don't work on
> branches the way they work on trunk.  That's why it was reasonable to
> avoid branches with CVS for anything but release preparation.
>
> Subversion is (more) symmetric.  It's possible to develop on any branch,
> check the entire history of files, merge changes from other branches.
> Separating trunk from other branches in the standard Subversion
> repository layout is primarily to give comfort to CVS users, who are
> used to having one trunk with a special status.
>
> We could have GRUB 2 under branches too and have no trunk.  But having
> GRUB 2 as the trunk gives us the standard layout, which is a good thing.
> In any case, I think it's better than any of the "two-headed" solutions.

Hmm... I am very used to Subversion as well as CVS, but I myself always make a 
separation when two branches have no logical relationship (yes, both are in 
the same project, but have different code bases). Probably my way of thinking 
is to view directories as categories, while yours is ... I don't know how to 
call it.

Please let me know others' opinions. I have difficulty in making a decision.

Regards,
Okuji


