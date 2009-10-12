Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxJsX-000496-O6
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 08:19:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxJsW-00047T-9q
	for grub-devel@gnu.org; Mon, 12 Oct 2009 08:19:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxJsR-0003wT-Lr
	for grub-devel@gnu.org; Mon, 12 Oct 2009 08:19:51 -0400
Received: from [199.232.76.173] (port=48377 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxJsR-0003wH-98
	for grub-devel@gnu.org; Mon, 12 Oct 2009 08:19:47 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:58757)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MxJsQ-0001uW-MA
	for grub-devel@gnu.org; Mon, 12 Oct 2009 08:19:47 -0400
Received: from [85.180.51.101] (e180051101.adsl.alicedsl.de [85.180.51.101])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0LcCDx-1MXuk93fbZ-00k38h; Mon, 12 Oct 2009 14:19:45 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AA79920.9030506@redhat.com>
References: <4AA77CFD.3000806@redhat.com>
	<1252491992.2998.11.camel@fz.local>  <4AA79920.9030506@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 12 Oct 2009 14:19:44 +0200
Message-Id: <1255349984.3204.57.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18PWGpcjLkTM7g8UVNpDhBFEr9uJ4pKOK7y1Zn
	Cy0ESodpRJnDbgE167+dYnU3ojBFOjmC+nQeG9M/x9Nz9zgU5Z
	NfM3pEvwodX8CHZJLpQZg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Peter Rajnoha <prajnoha@redhat.com>
Subject: Re: Changes in device-mapper and LVM2 that can affect grub's
 functionality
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
X-List-Received-Date: Mon, 12 Oct 2009 12:19:52 -0000

CCing you cause I'm not sure if you're still subscribed.

Am Mittwoch, den 09.09.2009, 14:01 +0200 schrieb Peter Rajnoha:
> 
> OK, I'll try to talk with Kay again and discuss all the problems that
> this "udev law" brings in real-life situations for dm devices and
> everything using it.
> 
> I just needed your opinion, too, thanks! So maybe we have one more
> argument against such layout for udev guys... 

Did you had any luck?
We just got a bug report now from the Debian lvm2 maintainer who wants
to remove his change he made for us and make the LVM devices the
upstream way.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



