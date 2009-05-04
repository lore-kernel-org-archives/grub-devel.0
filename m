Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M12Sr-00053d-Vp
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 14:00:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M12Sr-00051K-2L
	for grub-devel@gnu.org; Mon, 04 May 2009 14:00:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M12Sm-0004qg-B7
	for grub-devel@gnu.org; Mon, 04 May 2009 14:00:28 -0400
Received: from [199.232.76.173] (port=57484 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M12Sm-0004qQ-77
	for grub-devel@gnu.org; Mon, 04 May 2009 14:00:24 -0400
Received: from aybabtu.com ([69.60.117.155]:46050)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M12Sk-0003xP-OO
	for grub-devel@gnu.org; Mon, 04 May 2009 14:00:23 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M12FC-0000NI-OS
	for grub-devel@gnu.org; Mon, 04 May 2009 19:46:23 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M12Sd-0004lr-G0
	for grub-devel@gnu.org; Mon, 04 May 2009 20:00:15 +0200
Date: Mon, 4 May 2009 20:00:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090504180015.GB18301@thorin>
References: <20090504161048.GA16967@thorin>
	<ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
	<d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Copyright lines not being updated!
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
X-List-Received-Date: Mon, 04 May 2009 18:00:29 -0000

On Mon, May 04, 2009 at 07:52:39PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, May 4, 2009 at 7:40 PM, Bean <bean123ch@gmail.com> wrote:
> 
> > Hi,
> >
> > Well, I just write a small script to detect files that needs updating.
> > BTW, I use git to access the svn repository:
> >
> With the following script :
> sed "s/  Free/,2009  Free/g;" < $1 > ./tmp
> cp ./tmp $1
> 
> xargs and this list I generated a patch to update all these files

Unfortunately they can't be automagically updated.  Technically it has to
be done only when we check-in copyright-significant changes, and there's no
automated way to test that.

It's not such a big deal, but it's good to send a reminder from time to time,
so people (me included! ;-)) keep it in mind.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


