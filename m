Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqcmY-0007X3-KZ
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2007 17:56:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqcmX-0007Uz-8N
	for grub-devel@gnu.org; Fri, 09 Nov 2007 17:56:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqcmV-0007Tv-M0
	for grub-devel@gnu.org; Fri, 09 Nov 2007 17:56:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqcmV-0007Ts-IY
	for grub-devel@gnu.org; Fri, 09 Nov 2007 17:56:55 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IqcmV-0006iS-7m
	for grub-devel@gnu.org; Fri, 09 Nov 2007 17:56:55 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IqcmT-0002fK-Lw
	for grub-devel@gnu.org; Fri, 09 Nov 2007 23:56:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IqcmG-0000KB-7K
	for grub-devel@gnu.org; Fri, 09 Nov 2007 23:56:40 +0100
Date: Fri, 9 Nov 2007 23:56:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071109225640.GB939@thorin>
References: <47264070.7060007@t-online.de> <20071109211302.GC23437@thorin>
	<4734D447.9030202@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4734D447.9030202@t-online.de>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub-probe -t prefix, -t all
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
X-List-Received-Date: Fri, 09 Nov 2007 22:56:57 -0000

On Fri, Nov 09, 2007 at 10:42:31PM +0100, Christian Franke wrote:
> Robert Millan wrote:
> >On Mon, Oct 29, 2007 at 09:20:00PM +0100, Christian Franke wrote:
> >  
> >>This patch adds '-t prefix', '-t all', and allows multiple -t options to 
> >>be specified.
> >>
> >>'-t prefix' was initially added to test grub_get_prefix() on Cygwin, but 
> >>may be useful in scripts.
> >>    
> >
> >What does -t prefix do?  Is it the same as
> >make_system_path_relative_to_its_root () ?  Sounds like I screwed up then 
> >:-/
> >
> >  
> 
> print_result_of_grub_get_grefix ()
> 
> or
> 
> make_path_relative_to_its_mount_point_and_then_absolute ()
> 
> or
> 
> please_tell_me_which_prefix_grub_setup_will_patch_into_kernel (:-)

Note that make_system_path_relative_to_its_root() actually exists :-/

If you provide an (obviously better) way to do the same thing, maybe you
could also get rid of the other one in your patch?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


