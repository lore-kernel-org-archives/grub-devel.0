Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsoJC-0004ZI-DY
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 15:26:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsoJ4-0004Wi-UN
	for grub-devel@gnu.org; Sun, 23 Jan 2005 15:25:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsoIy-0004TZ-Qv
	for grub-devel@gnu.org; Sun, 23 Jan 2005 15:25:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsoIx-0004L7-Ku
	for grub-devel@gnu.org; Sun, 23 Jan 2005 15:25:51 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Csno0-0000L3-RR
	for grub-devel@gnu.org; Sun, 23 Jan 2005 14:53:52 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Csno0-00021A-Gt
	for grub-devel@gnu.org; Sun, 23 Jan 2005 14:53:52 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200501232019.58638.okuji@enbug.org>
References: <20050123182336.GA31323@miracle>
	<200501232019.58638.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <80E32375-6D78-11D9-A7B9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 23 Jan 2005 13:53:51 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec793bf2ab9c82268835aa90b9d201142c99350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: iterate return values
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
X-List-Received-Date: Sun, 23 Jan 2005 20:26:00 -0000

On Jan 23, 2005, at 1:19 PM, Yoshinori K. Okuji wrote:

> On Sunday 23 January 2005 19:23, Hollis Blanchard wrote:
>> This patch fixed it for me, tested on Apple and DOS partition maps.
>
> I vote for not adding an additional function. I think it is simpler to
> check an error rather than calling "present" functions. I don't want to
> bloat the API.

I think "is this partition type present" is a very reasonable API to 
support...

What is the alternative? How would you distinguish between an iterate 
error (like "wrong partition map type") and a hook returning 1?

-Hollis



