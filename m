Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PJIKg-0005q7-Ct
	for mharc-grub-devel@gnu.org; Thu, 18 Nov 2010 23:12:18 -0500
Received: from [140.186.70.92] (port=38152 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PJIKc-0005os-M2
	for grub-devel@gnu.org; Thu, 18 Nov 2010 23:12:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PJIKb-00076e-Dt
	for grub-devel@gnu.org; Thu, 18 Nov 2010 23:12:14 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:63450)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <evan@ebroder.net>) id 1PJIKb-00076W-Bl
	for grub-devel@gnu.org; Thu, 18 Nov 2010 23:12:13 -0500
Received: by qwf7 with SMTP id 7so320492qwf.0
	for <grub-devel@gnu.org>; Thu, 18 Nov 2010 20:12:12 -0800 (PST)
MIME-Version: 1.0
Received: by 10.229.220.11 with SMTP id hw11mr1360147qcb.64.1290139932429;
	Thu, 18 Nov 2010 20:12:12 -0800 (PST)
Received: by 10.229.245.196 with HTTP; Thu, 18 Nov 2010 20:12:12 -0800 (PST)
X-Originating-IP: [38.104.195.22]
In-Reply-To: <AANLkTi=7GR3ufV0Bu3Bwrx-JEDbRD0nbUX7wVx7YM3_t@mail.gmail.com>
References: <AANLkTimsooARHd16qnKM_J-WX6f-ZSBf5OjZoWiUZiAx@mail.gmail.com>
	<AANLkTi=7GR3ufV0Bu3Bwrx-JEDbRD0nbUX7wVx7YM3_t@mail.gmail.com>
Date: Thu, 18 Nov 2010 20:12:12 -0800
Message-ID: <AANLkTik2uuRFTHgxFTd67cU8+BmUdUyb+_9GiET6oFrw@mail.gmail.com>
From: Evan Broder <evan@ebroder.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RFC: Plan for new "hwmatch" command
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Nov 2010 04:12:15 -0000

On Thu, Nov 18, 2010 at 7:52 PM, Brendan Trotter <btrotter@gmail.com> wrote=
:
> Hi,
>
> On Thu, Nov 18, 2010 at 3:28 PM, Evan Broder <evan@ebroder.net> wrote:
>> =A0 Based on some off-list discussion, I'd like to try a different
>> angle for the Lua patches I submitted a week or two ago. For context,
>> Ubuntu is interested in setting gfxpayload=3Dkeep as often as we can in
>> the next release [1]. Since gfxpayload=3Dkeep doesn't work with all
>> hardware/driver combinations, we need a way to selectively turn it on,
>> based on a whitelist or blacklist.
>
> I'm curious why setting gfxpayload=3Dkeep doesn't work with all
> hardware/driver combinations; and by extension, also wondering if
> Ubuntu is relying on extending an already over-complicated generic
> boot loader (GRUB) to hide symptoms of problems that exist elsewhere
> (rather than fixing the problem/s that exist elsewhere, and maybe not
> setting gfxpayload=3Dkeep until those problems are fixed).
>
> Mostly, I'm wondering where GRUB's responsibilities end and OS
> responsibilities start, and how this can effect the GRUB developer's
> ability to maintain GRUB in the upcoming months/years/decades; given
> that it's easy to add features but almost impossible to remove them.

I can certainly try to give a bit more context on Ubuntu's perspective:

In the last release development cycle, we experimented with setting
gfxpayoad=3Dkeep. As I recall, we found that some drivers, which are
able to initialize the hardware when it's in text mode, are unable to
initialize the hardware when it's in graphics mode. This results in
the X environment failing to initialize (not sure whether that's
"crash" or just "invisible" - or some of each). I know there were bugs
involving the radeon driver (i.e. open-source ATI) [1], the nvidia
driver (i.e. closed source NVIDIA) [2], and the VMware guest video
driver [3], and those were just the bugs I was able to track down
easily [4].

We're certainly planning to work to get these drivers improved, but it
seems unlikely that we can guarantee that gfxpayload=3Dkeep will work
with every piece of hardware running GRUB and Ubuntu - certainly not
by April, if ever. However, it's considered a comparatively
high-priority goal for this release to set gfxpayload=3Dkeep when we're
confident that the hardware we're running on supports it. Based on the
impression I've gotten, it's high enough priority that we're willing
to carry Ubuntu-specific patches to make this happen, but of course
it's always preferable to build these sorts of things by coordinating
with upstream.

[1] https://bugs.launchpad.net/bugs/605614
[2] https://bugs.launchpad.net/bugs/612626
[3] https://bugs.launchpad.net/bugs/608429
[4] Yes, the thought has occurred to me that I've just eliminated 2 of
the 3 primary graphics hardware manufacturers with that sentence,
although I'm hoping that the damage is more limited than having to
eliminate entire manufacturers at a time.

- Evan

