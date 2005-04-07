Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJXN9-0006fr-04
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2005 09:48:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJXN4-0006e6-Vm
	for grub-devel@gnu.org; Thu, 07 Apr 2005 09:48:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJXN4-0006di-Nu
	for grub-devel@gnu.org; Thu, 07 Apr 2005 09:48:34 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJXpS-0000fQ-Us
	for grub-devel@gnu.org; Thu, 07 Apr 2005 10:17:55 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 5897BFF9F3F7
	for <grub-devel@gnu.org>; Thu,  7 Apr 2005 16:17:12 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	7 Apr 05 14:17:12 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 7 Apr 2005 16:17:11 +0200
User-Agent: KMail/1.7.1
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<1112802181.42540385e191c@imp1-q.free.fr>
	<09d5e0fe0d7b9a8fff11646ce127b650@penguinppc.org>
In-Reply-To: <09d5e0fe0d7b9a8fff11646ce127b650@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200504071617.11721.okuji@enbug.org>
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Thu, 07 Apr 2005 13:48:36 -0000

On Thursday 07 April 2005 02:02 am, Hollis Blanchard wrote:
> It's clear to you and I, but seeing "root=foo" "root=bar" is obviously
> not very friendly and in general should be avoided.

I understand your point. But I don't like "device", because it is too generic.

The advantage of "root" is that all GRUB Legacy users understand it.

One radical change would be to introduce the concept of "current working 
device" or "current working directory":

grub> cd (hd0)
grub> pwd
(hd0)

This is consistent with Bash, but users would expect that they can do "cd 
(hd0,0)/boot". Then the behavior of "ls" or TAB is inconsistent.

Okuji

