Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmGU-0000Yp-9r
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmGS-0000YW-DU
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmGM-0000Xg-PK
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:03 -0400
Received: from [199.232.76.173] (port=39725 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmGM-0000Xb-Gp
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:57:58 -0400
Received: from aybabtu.com ([69.60.117.155]:59877)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MQmGM-0002Yt-0J
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:57:58 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MQlBG-0000az-K0; Tue, 14 Jul 2009 18:48:39 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MQmGG-0002ll-JQ; Tue, 14 Jul 2009 19:57:52 +0200
Date: Tue, 14 Jul 2009 19:57:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090714175752.GC10523@thorin>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Cc: Bean <bean123ch@gmail.com>, "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: please stop this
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
X-List-Received-Date: Tue, 14 Jul 2009 17:58:05 -0000

On Tue, Jul 14, 2009 at 11:49:37PM +0800, Bean wrote:
> Hi,
> 
> This patch implement a new object format, the advantages are:

Hi Bean,

Last time this was discussed [1], there was no consensus that we should switch
to a new object format.  Furthermore, Marco had some objections:

  http://lists.gnu.org/archive/html/grub-devel/2009-07/msg00101.html

and I'm growing increasingly worried about this tendency.  Just about every
week we have to discuss a proposal that significantly affects core
functionality, which may later be implemented and sent as a patch no matter
what we have discussed, and if left unattended, merged in SVN, and afterwards
we and our users have and additional burden of finding new bugs and fixing
them.

I agree that we have a problem due to lack of leadership, but this is not
acceptable.  Marco is busy right now (traveling), so please put this on hold
untill he's back, then we can discuss it.

Don't take me wrong, Bean I really appreciate your contribution to GRUB, but
you see it as an experimentation ground, and GRUB is not a research project.
PUPA was, but GRUB aims to be a stable bootloader.

[1] http://lists.gnu.org/archive/html/grub-devel/2009-07/msg00098.html

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


