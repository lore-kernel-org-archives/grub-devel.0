Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNv3y-0000OX-UA
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 16:17:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNv3w-0000LV-Jy
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:17:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNv3r-0000CV-E5
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:17:35 -0500
Received: from [199.232.76.173] (port=34908 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNv3q-0000CD-Rr
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:17:30 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:40879 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NNv3q-0001rc-EE
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:17:30 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNv3p-0008T7-19
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:17:29 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNv3o-0003CT-BZ
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:17:28 +0100
Date: Thu, 24 Dec 2009 22:17:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091224211728.GG12122@thorin>
References: <20091207142806.GB6439@riva.ucam.org>
	<20091207172522.GA31361@riva.ucam.org>
	<20091209214915.GF7093@thorin>
	<20091209230443.GH6439@riva.ucam.org>
	<20091210005527.GB15546@thorin> <1260439978.2890.4.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1260439978.2890.4.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Dynamic device.map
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
X-List-Received-Date: Thu, 24 Dec 2009 21:17:37 -0000

On Thu, Dec 10, 2009 at 11:12:58AM +0100, Felix Zielcke wrote:
> Am Donnerstag, den 10.12.2009, 01:55 +0100 schrieb Robert Millan:
> > But first we'd need to figure out what we do with the "set root=xxx"
> > backward compatibility hack.  Has it been a while long enough that
> > we can remove support for GRUB installs that didn't come with UUID
> > support? 
> 
> Well we still have Arthur Marsh' bug open that search --fs-uuid fails
> with right UUID even though ls (hdx,y) shows it.

Uhm ISTR Vladimir fixed this one.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


