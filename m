Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7EsJ-0006v3-RV
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:05:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7EsH-0006ua-S4
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:05:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7EsF-0006tk-VE
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:05:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7EsF-0006t1-Ho
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:05:39 -0400
Received: from [207.217.120.227] (helo=starling.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7Elb-0007Aj-7P
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:58:47 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by starling.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C7Ela-00014z-NR
	for grub-devel@gnu.org; Tue, 14 Sep 2004 07:58:46 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200409141101.44648.okuji@enbug.org>
References: <DEB90B32-05E8-11D9-8F77-000A95A0560C@penguinppc.org>
	<200409141101.44648.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <93C9AAE0-065E-11D9-981C-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 09:58:46 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790fa351ae2f6f1427bf18d678d6d15c2e350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [patch] allow ls to handle device names containing '/'
	characters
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
X-List-Received-Date: Tue, 14 Sep 2004 15:05:42 -0000

On Sep 14, 2004, at 4:01 AM, Yoshinori K. Okuji wrote:

> On Tuesday 14 September 2004 02:56, Hollis Blanchard wrote:
>> I don't know if there are other commands that need to be modified in
>> a similar manner; I have only tried ls.
>
> Your patch will fail if the name does not contain a device part.
> Shouldn't it be like this:

Sorry, didn't realize that was possible. I haven't used GRUB much... :)

> path = grub_strchr (dirname, ')');
> if (! path)
>   path = dirname;
else
   path++;

With that else addition, it makes sense to me. If you can test that and 
check it in I would appreciate it, otherwise I will have to test it 
tonight.

-Hollis



