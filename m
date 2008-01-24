Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI1Ow-0003IF-HD
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 07:41:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI1Ov-0003Gr-51
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:41:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI1Ot-0003FN-Lu
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:41:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI1Ot-0003FG-F5
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:41:47 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JI1Ot-0003TD-06
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:41:47 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JI1Oe-0007O9-IS
	for grub-devel@gnu.org; Thu, 24 Jan 2008 13:41:34 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JI1ML-0001Eo-NS
	for grub-devel@gnu.org; Thu, 24 Jan 2008 13:39:09 +0100
Date: Thu, 24 Jan 2008 13:39:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080124123909.GF2249@thorin>
References: <20080123104737.GA24943@thorin> <20080123111822.GC25594@thorin>
	<87fxword4x.fsf@xs4all.nl> <200801240940.31521.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200801240940.31521.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use at_keyboard.c on i386-ieee1275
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
X-List-Received-Date: Thu, 24 Jan 2008 12:41:49 -0000

On Thu, Jan 24, 2008 at 09:40:31AM +0100, Yoshinori K. Okuji wrote:
> 
> All I need is ping from Robert. My preference is to publish a new version 
> regularly, no matter whatever bugs remain (yeah, I am very aggressive in GRUB 
> 2), but he stopped me releasing 1.96 previosly, IIRC.

I didn't mean to stop you.  I just pointed out that there are regressions, and
that I don't think it's a good idea to release with (significant) regressions.
But if you disagree, it's not a big concern to me.  :-)

Anyway, the regressions are still there.  Although we're closer to fixing them:

  - I fixed one of the known problems with LVM/RAID, but others (2, I think)
    remain.

  - Apple hardware still won't boot, but Pavel has put quite an effort in
    tracing this and IIRC he's very close to a fix.

Besides, I'm afraid I tell everyone to use CVS rather than 1.95, since 1.95 has
much worse problems that affect a wider audience; the ones I fixed in my first
commit (ignore 1st, 2nd breaks all udev users, 3rd breaks all users without
floppy drive):

2006-09-14  Robert Millan  <rmh@aybabtu.com>

        * util/i386/pc/grub-install.in: Skip menu.lst when removing
        /boot/grub/*.lst.

        * util/i386/pc/getroot.c: Don't recurse into dotdirs (e.g. ".static").

        * util/i386/pc/grub-mkdevicemap.c: Make sure the floppy device exists
        before adding it to device.map.

So perhaps it's a good idea to release 1.96 with known regressions after all.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


