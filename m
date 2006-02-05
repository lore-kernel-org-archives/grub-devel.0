Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F5rdU-0006G1-Gf
	for mharc-grub-devel@gnu.org; Sun, 05 Feb 2006 16:41:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F5rdS-0006B4-5t
	for grub-devel@gnu.org; Sun, 05 Feb 2006 16:41:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F5rdQ-00066i-CK
	for grub-devel@gnu.org; Sun, 05 Feb 2006 16:41:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F5rdQ-00066Y-9b
	for grub-devel@gnu.org; Sun, 05 Feb 2006 16:41:28 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F5rcr-0007yY-HU
	for grub-devel@gnu.org; Sun, 05 Feb 2006 16:40:53 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 54B3B3C00628F
	for <grub-devel@gnu.org>; Sun,  5 Feb 2006 23:22:44 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id C204E3C00628D
	for <grub-devel@gnu.org>; Sun,  5 Feb 2006 23:22:43 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 5 Feb 2006 22:38:00 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200602052238.01227.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.459705, version=0.17.2
Subject: multiboot2 (draft)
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
X-List-Received-Date: Sun, 05 Feb 2006 21:41:30 -0000

I made some progress on the draft of the next generation of Multiboot 
Specification:

http://grub.enbug.org/MultibootDraft

Although this is not complete at all, I think you can see my current ideas. 
I'm struggling with portability, notably, 32-bit and 64-bit (and 128-bit in 
the future?), little-endian and big-endian. I personally feel that I've 
reached an acceptable form about the usability. If you have any idea, please 
send it to this list.

Also, I need help to support more architectures. I myself work on i386-pc and 
x86_64-pc, because I have good knowledge on them. For ppc, sparc, arm, etc., 
I hope others will contribute.

Okuji


