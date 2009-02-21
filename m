Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lay9c-0003ez-2o
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 15:08:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lay9Z-0003ej-Bq
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:08:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lay9Y-0003eX-0e
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:08:48 -0500
Received: from [199.232.76.173] (port=34112 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lay9X-0003eU-Pg
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:08:47 -0500
Received: from aybabtu.com ([69.60.117.155]:56285)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Lay9X-00052k-BN
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:08:47 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Lay2z-000066-Ge
	for grub-devel@gnu.org; Sat, 21 Feb 2009 21:02:02 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Lay9U-0004s5-CZ
	for grub-devel@gnu.org; Sat, 21 Feb 2009 21:08:44 +0100
Date: Sat, 21 Feb 2009 21:08:44 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221200844.GC18492@thorin>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<499DB343.9020301@gmail.com>
	<f9ca530f0902191300m8b742cahd691f038ffd7ff89@mail.gmail.com>
	<499DF97E.1080800@student.ethz.ch>
	<f9ca530f0902191703r48015c32h7d54cfac9b32cae3@mail.gmail.com>
	<20090221134607.GJ16068@thorin> <49A00DB7.2080003@student.ethz.ch>
	<20090221143440.GA16682@thorin> <49A0170E.9040908@student.ethz.ch>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49A0170E.9040908@student.ethz.ch>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Sat, 21 Feb 2009 20:08:50 -0000

On Sat, Feb 21, 2009 at 04:00:30PM +0100, Jan Alsenz wrote:
> > If you just want to ensure noone is tampering your box, simply make your box
> > tamper-proof.  You don't need a protocol to allow third parties to check
> > anything.
> 
> Ok, but if you have such a protocol, only use it for yourself and do trust the
> manufacturer, you only have to secure one of your boxes instead of them all,
> which is usually much easier.

You only have to secure those boxes you need to be secure.  The method you use
to secure them is irrelevant to that.

> >> And how can wherever the key comes from be sure that it's talking to GRUB?
> > 
> > Because you put it there, and made sure noone can overwrite it afterwards.
> 
> Making sure, that noone can override it, can be awfully difficult, especially
> under a physical attacker. A hardware that is at least a bit designed to
> withstand such an attack can help a lot.

I'm not sure why is physical security so awfully difficult for you (can't you
use locks, tamper-proof seals, cameras and alarms?), but most people who're in
the bussiness of protecting physical goods manage to sort it out.

In any case, if your attacker is that much determined to archieve their goal,
reverse engineering a small chip isn't going to stop them.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


