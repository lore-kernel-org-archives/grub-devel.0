Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ho3ZP-0006gF-SP
	for mharc-grub-devel@gnu.org; Tue, 15 May 2007 16:24:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ho3ZN-0006g8-Rr
	for grub-devel@gnu.org; Tue, 15 May 2007 16:24:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ho3ZL-0006fw-3F
	for grub-devel@gnu.org; Tue, 15 May 2007 16:24:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ho3ZK-0006ft-Ty
	for grub-devel@gnu.org; Tue, 15 May 2007 16:24:26 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Ho3RP-00081t-VC
	for grub-devel@gnu.org; Tue, 15 May 2007 16:16:16 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id B91C43D19A101
	for <grub-devel@gnu.org>; Wed, 16 May 2007 02:19:54 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 590683D19A0FF
	for <grub-devel@gnu.org>; Wed, 16 May 2007 02:19:54 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 May 2007 22:16:11 +0200
User-Agent: KMail/1.9.4
References: <20070511160314.GA30111@aragorn>
In-Reply-To: <20070511160314.GA30111@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705152216.11272.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000003, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] grub-install for EFI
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
X-List-Received-Date: Tue, 15 May 2007 20:24:30 -0000

On Friday 11 May 2007 18:03, Robert Millan wrote:
> Please have a look at this patch that adds grub-install for EFI and tell me
> what you think.  I have some doubts/comments myself, and I'll reply to my
> own message to use the patch context.

In my opinion, grub-install is not very useful without grub-setup. As I 
haven't reverse-engineered "bless" yet, I don't know how to implement it. I 
guess it just modifies some bytes in a superblock or somewhere, though.

Okuji


