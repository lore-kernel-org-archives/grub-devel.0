Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKHMh-00079F-Rp
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2004 10:23:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKHMf-000784-B6
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:22:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKHMc-00076k-W3
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:22:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKHMc-00075s-J7
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:22:54 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKHEH-0002bE-W7
	for grub-devel@gnu.org; Wed, 20 Oct 2004 10:14:18 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CKHEH-0001Wg-HE
	for grub-devel@gnu.org; Wed, 20 Oct 2004 07:14:17 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <20041020101337.GA12033@artax.karlin.mff.cuni.cz>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<87zn2hrcj3.fsf@marco.marco-g.com>
	<20041020073346.GB4375@artax.karlin.mff.cuni.cz>
	<87r7ntraai.fsf@marco.marco-g.com>
	<20041020101337.GA12033@artax.karlin.mff.cuni.cz>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <528CE83D-22A2-11D9-AB55-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 20 Oct 2004 09:14:14 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79ef59a0de8887ab6d4893d295ca3ac735350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: device syntax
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
X-List-Received-Date: Wed, 20 Oct 2004 14:22:58 -0000

On Oct 20, 2004, at 5:13 AM, Tomas Ebenlendr wrote:
>
> Then I propose escaping. I think that if we pass device name to
> firmware/bios and if we get device name from there, we must deal with
> chars '(',')' and ','. So I propose to escape these, such that grub may
> ignore them in device name. We gain then consistency, instead of
> arch-specific syntax.

I'm not sure cross-architectural syntax consistency is an important 
goal.

Open Firmware has its own way of specifying device paths, such as 
"scsi/sd:5,\path\to\file". Users must already be familiar with this 
syntax for other reasons (e.g. to boot GRUB in the first place). 
Directly tranferring that knowledge is important: OF paths are 
confusing enough without escaping characters. If the OF "boot-device" 
variable is "foo", being able to use unmodified "foo" in GRUB is 
critical for new users and convenient for experienced users.

I believe GRUB's consistency with the firmware is more important than 
GRUB's consistency across architectures.

-Hollis



