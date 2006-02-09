Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F7KRA-0004MI-8E
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2006 17:38:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F7KNS-0001za-BN
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:35:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F7KNN-0001xL-JA
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:35:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F7KNL-0001wa-Uh
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:34:56 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F7KQz-0006E4-7g
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:38:41 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id C44CF3C00628F
	for <grub-devel@gnu.org>; Fri, 10 Feb 2006 00:21:21 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 499233C00628A
	for <grub-devel@gnu.org>; Fri, 10 Feb 2006 00:21:21 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 9 Feb 2006 23:34:53 +0100
User-Agent: KMail/1.8.2
References: <87y80ow7bl.fsf@xs4all.nl>
In-Reply-To: <87y80ow7bl.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200602092334.53634.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499145, version=0.17.2
Subject: Re: Idle time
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
X-List-Received-Date: Thu, 09 Feb 2006 22:35:03 -0000

On Monday 06 February 2006 21:39, Marco Gerards wrote:
> Although it is not very important to handle those events, it can be
> nice and is efficient and easy to do.  Here is some proposed function
> and interface:
>
> void grub_idle (int msec);
>
> When this function is called, GRUB will be idle for about MSEC
> milliseconds.  When nothing can be sanely done with this time, some
> machine specific function is called instead of an idle loop.
> Otherwise some functions will be called that can be registered to run
> during idle time.  But the next function will not be called it MSECS
> have passed.

In my opinion, the essential function would be something similar to pause in 
POSIX, since the timer itself is an event.

If you want to stop CPU while waiting, the events must be hardware interrupts, 
or triggered by hardware interrupts (such as a timer). Probably the most 
difficult architecture is PC in this case, because the interrupt handling is 
different between protected mode and real mode, and we may not interfere with 
BIOS. Looking at Etherboot's experience, this should be feasible but not 
trivial.

However, it is easy to make a fake component for this, so I don't object to 
this. For example:

void
grub_pause (void)
{
  grub_event_start ();

  while (1)
    if (grub_event_poll ())
      break;

  grub_event_stop ();
}

grub_uint32_t start_time;
unsigned long sleep_usecs;

void
grub_timer_event_start (void)
{
  start_time = grub_get_rtc ();
}

int
grub_timer_event_poll (void)
{
  grub_uint32_t duration;

  duration = grub_get_rtc () - start_time;
  if (duration * GRUB_TICKS_PER_SECOND * 1000000 >= sleep_usecs)
    return 1;
  return 0;
}

void
grub_timer_event_stop (void)
{
}

void
grub_usleep (unsigned long usecs)
{
  sleep_usecs = usecs;
  grub_pause ();
}

Okuji


