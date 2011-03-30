Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4kiv-00023g-F1
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 22:01:29 -0400
Received: from [140.186.70.92] (port=44402 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4kit-00023F-C3
	for grub-devel@gnu.org; Tue, 29 Mar 2011 22:01:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1Q4kis-0001P3-Ew
	for grub-devel@gnu.org; Tue, 29 Mar 2011 22:01:27 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:54282)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1Q4kis-0001Oo-At; Tue, 29 Mar 2011 22:01:26 -0400
Received: from c-66-30-116-195.hsd1.ma.comcast.net ([66.30.116.195]
	helo=[10.0.1.11])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1Q4kil-0002OG-Ji; Tue, 29 Mar 2011 22:01:19 -0400
Message-ID: <4D928EF3.2020209@isaac.cedarswampstudios.org>
Date: Tue, 29 Mar 2011 22:01:23 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110304 Lanikai/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <B6.07.09483.EC4829D4@cdptpa-omtalb.mail.rr.com>
In-Reply-To: <B6.07.09483.EC4829D4@cdptpa-omtalb.mail.rr.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
X-Received-From: 65.19.169.34
Cc: Leslie Rhorer <lrhorer@satx.rr.com>, help-grub@gnu.org,
	'Colin Watson' <cjwatson@ubuntu.com>
Subject: Re: Full documentation for GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Mar 2011 02:01:28 -0000

On 03/29/11 21:18, Leslie Rhorer wrote:
> 	I think a good example of this is the sort order of the items in the
> boot list.  Under GRUB legacy, editing the menu list order was quite simple.
> I did some significant searching to try to find a way to do this with GRUB
> 2, but as far as I was able to determine, there is no way to do it.

(warning - I haven't reinstalled my GRUB2 since some devel version 
between 1.97 and 1.98, IIRC, so my experience *might* be outdated)

I maintain my own GRUB2 /boot/grub/grub.cfg .  The sort order of the 
items is exactly the order I write the menuentry "" {}s in the file.  I 
can re-order by moving the order of the entries in the file.  Did you 
start with a different-looking grub.cfg than mine?  I heard that some 
distros have been automatically generating some more-complicated 
grub.cfgs: that might be complicating the grub-config-script ecosystem?

-Isaac

