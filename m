Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FbkXb-0001Ln-DH
	for mharc-grub-devel@gnu.org; Thu, 04 May 2006 16:35:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FbkXY-0001JZ-QR
	for grub-devel@gnu.org; Thu, 04 May 2006 16:35:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FbkXW-0001JN-2b
	for grub-devel@gnu.org; Thu, 04 May 2006 16:35:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FbkXV-0001JK-Tk
	for grub-devel@gnu.org; Thu, 04 May 2006 16:35:09 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FbkXW-0005Y2-6H
	for grub-devel@gnu.org; Thu, 04 May 2006 16:35:10 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 5054D3C8FBAA7
	for <grub-devel@gnu.org>; Thu,  4 May 2006 23:58:02 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 8C4373C8FBAA6
	for <grub-devel@gnu.org>; Thu,  4 May 2006 23:57:49 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Thu, 4 May 2006 22:34:53 +0200
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200605042234.53201.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.185735, version=0.17.2
Subject: update on the planning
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
X-List-Received-Date: Thu, 04 May 2006 20:35:13 -0000

I have updated the planning:

http://grub.enbug.org/ReleasePlanning

I'm planning to release next version in one month. This time, I myself will do 
this instead of Marco.

As in the plan, I would like to stabilize GRUB 2 at 1.96. This means that we 
will not introduce any incompatibility after November (from the users' point 
of view). Currently, I'm going to apply the same policy as GRUB 1.90-1.96, 
that is, we still accept new features but not incompatible changes. So, if 
you want to change anything, you must propose (and implement) it before 
November.

Do you agree with this policy? This is just a plan, so I can change it, if you 
don't like.

After 1.96, my plan is not clear yet. Now is too early to discuss this.

Okuji


