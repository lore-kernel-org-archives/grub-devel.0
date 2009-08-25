Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg1ep-0008RJ-59
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 15:26:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg1en-0008Ps-8e
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:26:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg1ei-0008Hz-HF
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:26:12 -0400
Received: from [199.232.76.173] (port=54289 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg1ei-0008Hk-Bd
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:26:08 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:37301 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mg1eh-0005B4-VR
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:26:08 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg1ed-0008Kx-Td
	for grub-devel@gnu.org; Tue, 25 Aug 2009 21:26:04 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg1ed-0005bU-Ay
	for grub-devel@gnu.org; Tue, 25 Aug 2009 21:26:03 +0200
Date: Tue, 25 Aug 2009 21:26:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090825192603.GA21518@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090823225623.GD25769@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090823225623.GD25769@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Tue, 25 Aug 2009 19:26:13 -0000

On Mon, Aug 24, 2009 at 12:56:23AM +0200, Robert Millan wrote:
> 
> Besides, we can't use this asm code as-is, unless we get word from the
> people who wrote it (Colin wrote most of the patch, but not this).

I've been pointed out that Red Hat has a blanket copyright assignment contract
that covers all FSF software.

Therefore this is not a problem at all (though, we've rewritten it in C
anyway for technical reasons).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


