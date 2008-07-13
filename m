Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHqnZ-0000j5-RY
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 21:54:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHqnY-0000j0-FE
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:54:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHqnW-0000io-LA
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:54:47 -0400
Received: from [199.232.76.173] (port=35574 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHqnW-0000il-IB
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:54:46 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:35895 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KHqnW-0001gl-2a
	for grub-devel@gnu.org; Sat, 12 Jul 2008 21:54:46 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id CCD153D991
	for <grub-devel@gnu.org>; Sun, 13 Jul 2008 04:00:12 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 13 Jul 2008 03:54:44 +0200
User-Agent: KMail/1.9.9
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807130354.44386.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: subversion repository structure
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
X-List-Received-Date: Sun, 13 Jul 2008 01:54:48 -0000

Hello,

Thank all of you for making effort on moving the version control system to 
Subversion. I think this is a big improvement, and I like it.

Now, I would like to talk about the structure. Currently, it looks like this:

trunk/
      grub/
      grub2/
tags/
      release*/
branches/
      prepare*/

IMO, this is not very convenient. This means that, when we want to create, 
say, version 1.99, we would tag both grub and grub2. This does not sound good 
to me.

So, I think that this would be more appropriate:

grub/
      trunk/
      tags/
      branches/
grub2/
      trunk/
      tags/
      branches/

Since grub and grub2 are totally different, it would be better to segregate 
them completely this way.

What is your opinion?

Regards,
Okuji


