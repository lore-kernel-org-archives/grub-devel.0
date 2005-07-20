Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DvLmy-0003E3-0G
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2005 17:07:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DvLmc-00039F-I4
	for grub-devel@gnu.org; Wed, 20 Jul 2005 17:07:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DvLmX-00036h-5z
	for grub-devel@gnu.org; Wed, 20 Jul 2005 17:07:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DvLmV-000343-CF
	for grub-devel@gnu.org; Wed, 20 Jul 2005 17:07:07 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DvLom-0003H7-Or
	for grub-devel@gnu.org; Wed, 20 Jul 2005 17:09:28 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 6E5F7F968E37
	for <grub-devel@gnu.org>; Wed, 20 Jul 2005 22:59:40 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	20 Jul 05 20:59:40 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 20 Jul 2005 22:59:13 +0200
User-Agent: KMail/1.7.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507202259.13812.okuji@enbug.org>
Subject: variables hooks and bugs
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
X-List-Received-Date: Wed, 20 Jul 2005 21:07:21 -0000

I changed the semantics of variable hooks, because I felt that the 
implementation by Marco was not sufficient to implement a hook for the root 
device. This change should not have any bad effect, because this feature was 
not used at all.

As you might notice this, I have been fixing several bugs, but the total 
number of known bugs does not decrease, because I find new bugs every time I 
try to fix existing bugs. This looks like endless.

Since I'm a bit tired of fixing bugs, I leave them to others, and I will do 
something more creative.

Okuji


