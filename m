Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNkk-0007uA-Dj
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:36:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNkh-0007sy-N3
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:36:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNkc-0007sX-EP
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:36:51 -0400
Received: from [199.232.76.173] (port=41665 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNkb-0007sQ-9Z
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:36:45 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41237 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNka-0005E9-UH
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:36:45 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNkZ-0004al-Dk
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:36:43 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNkY-0001sY-O1
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:36:42 +0200
Date: Fri, 7 Aug 2009 13:36:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807113642.GK6695@thorin>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Fri, 07 Aug 2009 11:36:52 -0000

On Thu, Aug 06, 2009 at 02:12:58PM +0530, J.Bakshi wrote:
> Hello list,
> 
> GRUB2 has a cool feature to boot .iso image.  It is really a cool
> option as we can simply put the .iso and test it without making a cd.
> Some of the .iso has syslinux inbuilt. Like live .iso of gparted and
> dban. How can we manage those .iso ? We need to call the syslinux.cfg
> in those distros to get the boot option ( ex- dban ). Could any one
> kindly focus on this issue ?

There's no proper standard for what you want to do, so a homegrown
approach is the only option.

Try putting grub.cfg in /, then use "configfile" command on it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


