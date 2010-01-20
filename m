Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXelb-0007iU-75
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 12:54:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXelZ-0007hp-76
	for grub-devel@gnu.org; Wed, 20 Jan 2010 12:54:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXelU-0007fl-6l
	for grub-devel@gnu.org; Wed, 20 Jan 2010 12:54:52 -0500
Received: from [199.232.76.173] (port=40314 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXelT-0007fe-SJ
	for grub-devel@gnu.org; Wed, 20 Jan 2010 12:54:47 -0500
Received: from fed1rmmtao105.cox.net ([68.230.241.41]:55270)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1NXelG-0007Rk-9y
	for grub-devel@gnu.org; Wed, 20 Jan 2010 12:54:47 -0500
Received: from fed1rmimpo01.cox.net ([70.169.32.71]) by fed1rmmtao105.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP
	id <20100120175118.DOS12229.fed1rmmtao105.cox.net@fed1rmimpo01.cox.net>
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 12:51:18 -0500
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo01.cox.net with bizsmtp
	id XtrH1d00J3gixDg03trHv3; Wed, 20 Jan 2010 12:51:18 -0500
X-VR-Score: -130.00
X-Authority-Analysis: v=1.1 cv=4cmh2gL1a6RJOvq2diO5/mV5P7W7DelkioqUudxRLMU=
	c=1 sm=1 a=NwOrOqlm90QA:10 a=wuBMPUXIKj/V06tqseGGQw==:17
	a=2kunECdjFTCZq8nkKGIA:9 a=r9XpS3QeMl2n-Wu-KHMuYEmjNV4A:4
	a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 1D1DB808C421
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 17:30:31 +0000 (UTC)
References: <20100118210353.u0mrvwbf4cw8o48s@legacy.mxes.net>
	<20100119222651.GA8599@thorin>
	<20100120110152.mk10lag4084ww40s@legacy.mxes.net>
Message-ID: <cone.1264008630.475590.22847.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Wed, 20 Jan 2010 10:30:30 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: RFC: Support Linux command line variants in grub-mkconfig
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
X-List-Received-Date: Wed, 20 Jan 2010 17:54:53 -0000

>> I think this is growing severely overengineered.  It is already more
>> complex than it needs to be.
>>
>> The scripts in /etc/grub.d *are* config files.  There's no reason you
>> can't edit them to suit your needs.
> 
> I agree that my solution does seem rather overengineered.
> 
> My problem is that while /etc/grub.d/* may be config files in some 
> technical sense, they don't behave like them.  In particular for most 
> config files, changes you make are largely "orthogonal" to the rest of 
> the file whereas my changes to /etc/grub.d are mixed in with complex 
> logic which I have no interest in changing.  Combined with frequent 
> changes to the default version of the file, this makes merging new 
> versions a burden.
> 
> My patch reduces the configuration needed to set up variant command 
> lines to a few lines  in /etc/default/grub, which are indeed orthogonal 
> to the rest of the file.
>
 
To solve this exact problem I distribute my own grub.d/01_custom_entries and 
grub.d/40_custom_vars hooks on my systems. They rely on a ruby script that globs 
/boot/vmlinu* (and other operating systems kernels) and builds a hash of 
entries for every kernel and for all the variants of the command line I want 
or need on the systems. Because the entries come first, I can just 
index-count _my_ menu items and know they'll always be "first" and because 
the vars hook is at the end of the mkconfig run, I can "set default=3" from 
there and know it won't be overruled by the stock hooks.

The fact is that this patch would make it seem weird that none of the 
_other_ kernel types in grub.d will have variants either. Leading to a 
proliferation of GRUB_FOOBAROS_VARIANTS= in /etc/default/grub. Bourne 
shell is simply the wrong language for this kind of thing (no 
hashes/dictonaries/multi-dimensional-arrays) but it's all that can be 
demanded by any OS to support grub-mkconfig.

IMHO, the default mkconfig stuff shipped with grub should be considered a 
reference implementation that can be kept simple and working on all 
distros _of_ all OS's but its certainly not the only way to generate a good 
config for your site. Patching the stock system to your specific needs might 
make less burden for you now but more for everyone else down the road.

-joey





