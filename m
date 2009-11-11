Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8425-0004d1-O9
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 22:38:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8424-0004ch-1E
	for grub-devel@gnu.org; Tue, 10 Nov 2009 22:38:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N841y-0004cB-VM
	for grub-devel@gnu.org; Tue, 10 Nov 2009 22:38:07 -0500
Received: from [199.232.76.173] (port=56138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N841y-0004c4-Px
	for grub-devel@gnu.org; Tue, 10 Nov 2009 22:38:02 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:45086)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shaposhnik@gmail.com>) id 1N841y-0001mM-FY
	for grub-devel@gnu.org; Tue, 10 Nov 2009 22:38:02 -0500
Received: by yxe29 with SMTP id 29so695679yxe.14
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 19:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=IcYsMu+++jtzLCuzNlkHlu53WLUuWu1asBSTqb4yEug=;
	b=ChZuoDvi5y+gULB49ZpZJciSKCizC+lrD7xEyT78JiijPALlJJex5ktlQQ6dSpOTrs
	ig8gUfvw6xs4O2eyd6bIMQj/pH/cGOqMKBz2+eQ6A9oJflMQSHKihy0Iy48ZG1/SajqU
	D5iDelTbcV7ZSH7xJWj1czG7fwVYI7cyWM29w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=tIUN5WPorcH5iO6aYZzfGBz+KTL1dV6+NuRGZ6xTFFLhHgpMGL6k6Ji8vgr55LVf5z
	ji75vGo14BbTH8/COam9ycXB1ec+WmeKGXVWS0UXwGh+r3NhC1Qi+bfWIaZaUFfWC7Bg
	D9EbEiiP85KwzoT8pAyMaO0znq7ME+n9z6zmY=
MIME-Version: 1.0
Sender: shaposhnik@gmail.com
Received: by 10.150.46.21 with SMTP id t21mr1728862ybt.234.1257910681630; Tue, 
	10 Nov 2009 19:38:01 -0800 (PST)
Date: Tue, 10 Nov 2009 19:38:01 -0800
X-Google-Sender-Auth: 2289f6168b54b1b5
Message-ID: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
From: Roman Shaposhnik <roman@shaposhnik.org>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Nov 2009 03:38:08 -0000

Hi!

I was very excited to see Ubuntu 9.10 being one of the first distributions to
officially switch to GRUB v2, but there was one fly in that ointment
of happiness -- the lack of Lua scripting :-(

Browsing the archives of grub-devel reveals that Lua support was moved to
grub-extras which makes me ask these two questions:
    1. Was the decision to move Lua based exclusively on the licensing concerns?
    2. Is there any hope of ever seeing GRUB v2 + Lua in major distributions
        once they start adopting GRUB v2 as a default boot loader?

I would appreciate all the comments!

Thanks,
Roman.


