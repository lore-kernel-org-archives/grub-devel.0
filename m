Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MObQe-0003MO-Px
	for mharc-grub-devel@gnu.org; Wed, 08 Jul 2009 13:59:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MObQc-0003Kf-4s
	for grub-devel@gnu.org; Wed, 08 Jul 2009 13:59:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MObQV-0003He-S5
	for grub-devel@gnu.org; Wed, 08 Jul 2009 13:59:31 -0400
Received: from [199.232.76.173] (port=33878 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MObQV-0003HT-DO
	for grub-devel@gnu.org; Wed, 08 Jul 2009 13:59:27 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:39378)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1MObQU-0000c3-G6
	for grub-devel@gnu.org; Wed, 08 Jul 2009 13:59:26 -0400
Received: from [192.168.0.102] (71-10-231-36.dhcp.oxfr.ma.charter.com
	[71.10.231.36])
	by arnold.marlboro.edu (Postfix) with ESMTP id 8E623344022;
	Wed,  8 Jul 2009 12:58:47 -0400 (EDT)
Message-ID: <4A54DE56.4040109@isaac.cedarswampstudios.org>
Date: Wed, 08 Jul 2009 13:58:46 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.22 (X11/20090608)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090708153823.GA7367@riva.ucam.org> <1247073732.2768.3.camel@mj>
In-Reply-To: <1247073732.2768.3.camel@mj>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 8E623344022.A94E6
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-0.717,
	required 6, autolearn=disabled, BAYES_00 -2.60, RCVD_IN_PBL 0.91,
	RCVD_IN_SORBS_DUL 0.88, RDNS_DYNAMIC 0.10)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1247677128.2027@r/XlPHpub9XlywsBuO87QA
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Configuration option to disable os-prober?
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
X-List-Received-Date: Wed, 08 Jul 2009 17:59:34 -0000

Pavel Roskin wrote:
> On Wed, 2009-07-08 at 16:38 +0100, Colin Watson wrote:
>> Hi,
>>
>> Some people seem to want to disable os-prober for various reasons (e.g.
>> they have lots of test installations lying around that they don't
>> normally want to get in the way, or they don't want installations on
>> external drives to be included permanently in the boot menu, etc.). Now,
>> they can just remove the os-prober package, but that doesn't really
>> scale as other packages are allowed to depend on it too.
>>
>> Perhaps we could have a configuration option for this? Patch attached.
> 
> Fine with me (but I'd like to hear from somebody who actually runs
> Debian or Ubuntu).

I run Ubuntu... I can't say I've yet wanted to do anything that needed 
this patch, but it seems like the right idea to me... or,

er, hmm, Configure option versus runtime option?  I don't know from my 
cursory inspection if there's an issue here, but you (Colin) would be 
able to describe how/whether that's relevant

-Isaac


