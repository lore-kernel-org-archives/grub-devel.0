Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L5w82-0002s0-9D
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 00:42:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L5w7y-0002nr-V9
	for grub-devel@gnu.org; Fri, 28 Nov 2008 00:42:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L5w7u-0002gz-AR
	for Grub-devel@gnu.org; Fri, 28 Nov 2008 00:42:53 -0500
Received: from [199.232.76.173] (port=43459 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L5w7t-0002go-WE
	for Grub-devel@gnu.org; Fri, 28 Nov 2008 00:42:50 -0500
Received: from web54402.mail.yahoo.com ([206.190.49.132]:41779)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <vladc6@yahoo.com>) id 1L5w7t-0003Ow-J6
	for Grub-devel@gnu.org; Fri, 28 Nov 2008 00:42:49 -0500
Received: (qmail 22323 invoked by uid 60001); 28 Nov 2008 05:42:47 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Reply-To:Subject:To:Cc:MIME-Version:Content-Type:Message-ID;
	b=nNvb/2UK7qlVKOzwwSnFZZrkGv9o7RhGuH5Tyxyb9Yhk9YWkwyfved3FXqyK+93ni7IKcvuNNCEnCZBOtaOYzwzSx8zgWi2y42ZouR/U6XxVLola0a7GVZZGaB0Ze+Fcu+1q/K3tT8TESGm5rMlu7fl/hHdzIs38iKFgmID9yBA=;
X-YMail-OSG: WuEC_50VM1ntav_iPfvPy2u8h4NABignVQ5cfd3edvNWEFa53KIAjQh1X9je1MWLO1fLvyeagsVCMJ_yJxWJftgpq.skjARm4x8xu3GzhKeaEVZKE8FoiuUmQVIc..KYnNBwUpaa7yKBG5AZmg43AIE2TrcgNr9RqEBV5t1psAdbthniE_cEb0I_TBSkLIWhAvCkILBZyBt290Xz_cBueOJg7Q--
Received: from [129.109.33.34] by web54402.mail.yahoo.com via HTTP;
	Thu, 27 Nov 2008 21:42:47 PST
X-Mailer: YahooMailWebService/0.7.260.1
Date: Thu, 27 Nov 2008 21:42:47 -0800 (PST)
From: Vlad <vladc6@yahoo.com>
To: Grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Message-ID: <904501.20152.qm@web54402.mail.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Cc: discuss@LessWatts.org, power@bughost.org
Subject: Parallel kernel loading and keystroke capture in GRUB2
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
X-List-Received-Date: Fri, 28 Nov 2008 05:42:55 -0000

Hi,

In a recent demonstration of how to boot Linux in 5 seconds [1], PowerTOP developers did not use GRUB2, even though GRUB2 is a necessary component of any production and consumer Linux system or multi-boot environment. As I see it, the greatest disadvantage of GRUB2 is that it needlessly wastes the time in which it gives the user the chance to stall the boot sequence in order to make changes to the boot settings. Of course, having this option available is a necesity in case the user's hardware requires tweaking the parameters passed to the kernel. However, GRUB2 should be loading the default kernel during this time, instead of deferring this IO-bound task to after the timeout has elapsed.

I'm not familiar with the internals of GRUB2, but I assume that multi-threading is impossible. Given this limitation, I have devised the following chain of events which should minimize the time needed to boot the default kernel, while still giving the user a chance to change the boot settings:

1. Start accepting and recording user keystrokes (background task)
2. Print a message along the lines of "Press any key to change the boot settings". (background task)
3. Record the start time (ie. start_timestamp=0)
4. Mount the boot partition and read grub.conf
5. If a key has been pressed, display the boot settings. Else, start loading the default kernel into memory.
6. Record the time when the default kernel has finished loading (ie. kernel_loaded_timestamp=3)
7. If a key has been pressed, display the boot settings. Else, if the time expended so far is less than the "timeout" variable set in grub.conf (ie. timeout=10), keep displaying the message and accepting keystrokes for the remainder of the time. Else, execute the default kernel which has previously been loaded to memory. In pseudo-code, this would be:

if (keystroke_detected){
     display_boot_settings();
} else if (kernel_loaded_timestamp - start_timestamp < timeout){
     keep_displaying_intro_message(timeout - (kernel_loaded_timestamp - start_timestamp));
} else {
     execute(default_kernel);
}

8. Once the timeout period has elapsed, if a key has been pressed, display the boot settings. Else boot the default kernel.

The advantage of this scheme is that the time-consuming parts of mounting the boot partition, reading grub.conf and loading the default kernel are done roughly in _parallel_ to the user seeing the intro message. This scheme also ensures that the user's keystrokes do not fall through the cracks, because they are checked before booting the default kernel at steps 5, 7 and 8.

As GRUB2 is currently set up, time is just wasted displaying the "Press any key to change the boot settings" message because GRUB2 is doing nothing beside awaiting user input. Instead, GRUB2 should be doing all the necessary preparations for actually booting the default kernel during this time.

Since popular Linux distros typically display the GRUB2 intro message for 30 seconds, the time being wasted here is astronomical compared to how fast the Linux environment can actually boot. Changing GRUB2 as described above would ensure that no time is wasted while users are given a chance to change their boot settings.

Thanks,
Vlad

[1] http://lwn.net/Articles/299483


      


