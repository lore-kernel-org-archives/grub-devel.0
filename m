Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2jaf-0008FL-UJ
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2004 00:52:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2jae-0008Dt-9I
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:52:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2jad-0008Cs-CU
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:52:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2jad-0008Cn-9P
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:52:51 -0400
Received: from [207.217.120.133] (helo=asmtp-a063f31.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2jVe-00082q-TF
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:47:43 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f31.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C2jVe-0003SR-GE
	for grub-devel@gnu.org; Wed, 01 Sep 2004 21:47:42 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <981D02A4-FC30-11D8-806D-000A95A0560C@penguinppc.org>
References: <842B9E25-FA16-11D8-A0F6-000A95A0560C@penguinppc.org>
	<87llfwwqgc.fsf@marco.marco-g.com>
	<2B66FF58-FAF3-11D8-89E9-000A95A0560C@penguinppc.org>
	<200409011027.04994.okuji@enbug.org>
	<981D02A4-FC30-11D8-806D-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <312DF2E8-FC9B-11D8-8626-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 1 Sep 2004 23:47:28 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79d38426eb4777ae949ebab48bb59a95e0350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Subject: Re: patch for PPC Old World Macintosh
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
X-List-Received-Date: Thu, 02 Sep 2004 04:52:52 -0000

On Sep 1, 2004, at 11:04 AM, Hollis Blanchard wrote:
>
> I think this could indeed work on PPC. Right now the entry point and 
> thus load base is hardcoded to 20M. I think we can claim all free 
> memory below 20M for the grub heap and leave the rest for OSs.

This was very easy to implement. Any comments on the questions and 
implications in my earlier mail though?

-Hollis



