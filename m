Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GrgFm-0007ye-Ix
	for mharc-grub-devel@gnu.org; Tue, 05 Dec 2006 14:46:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GrgFl-0007x4-1q
	for grub-devel@gnu.org; Tue, 05 Dec 2006 14:46:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GrgFj-0007ve-NJ
	for grub-devel@gnu.org; Tue, 05 Dec 2006 14:46:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GrgFj-0007vK-AS
	for grub-devel@gnu.org; Tue, 05 Dec 2006 14:46:55 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GrgFj-0003my-7E
	for grub-devel@gnu.org; Tue, 05 Dec 2006 14:46:55 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id C86753CD54D03
	for <grub-devel@gnu.org>; Tue,  5 Dec 2006 23:41:00 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 9A19F3CD54D02
	for <grub-devel@gnu.org>; Tue,  5 Dec 2006 23:41:00 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 5 Dec 2006 20:46:52 +0100
User-Agent: KMail/1.8.2
References: <20061204144520.GL3690@schottelius.org>
In-Reply-To: <20061204144520.GL3690@schottelius.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612052046.53034.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499650, version=0.17.2
Subject: Re: GRUB2 - testing report, hppa support?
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
X-List-Received-Date: Tue, 05 Dec 2006 19:46:57 -0000

On Monday 04 December 2006 15:45, Nico -telmich- Schottelius wrote:
> The documentation is pretty bad and grub-install is half broken
> (will perhaps fix it, when I've time).

Any patch is welcome.

>
> grub-setup's --help is confusing, it does not tell the user that
> the images will be changed.

Huh? It says:

Set up images to boot from DEVICE.

If the images wouldn't change, what would you expect from grub-setup?

> Serial console works at 38400 (others untested).
>
> Though, reprinting the screen / drawing characters is pretty slow,

This part requires some optimization. I guess the current implementation of 
the menu interface is not very friendly to a serial terminal.

> backspace does not work (using picocom).

As far as I see the code, there is no reason that backspace doesn't work... So 
this might mean that your terminal sends an unsual escape sequence 
corresponding to backspace.

> Oh, btw, it's HIGHLY confusing that disks start at 0, partitions at
> 1. Could you please fix it and make it consequently? either hd1,1
> or hd0,0, but not hd0,1 or hd1,0.

No. It is consistent with most operating systems, so less confusing to the 
user. GRUB Legacy used 0-based counting for partitions, and I have received 
an uncountable number of complaints. Thus it is really a bad idea to make 
GRUB inconsistent against other systems.

> And I would be interested, whether there's some effort to port
> grub2 to hppa? I don't like palo very much I must confess.

Jeff did something, but I don't know the status.

Thanks,
Okuji


