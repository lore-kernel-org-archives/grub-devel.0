Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfju-0005m0-Vx
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:36:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfjs-0005jJ-IL
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:36:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfjn-0005eY-Qj
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:36:23 -0400
Received: from [199.232.76.173] (port=51182 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfjn-0005eJ-Fw
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:36:19 -0400
Received: from aybabtu.com ([69.60.117.155]:39050)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTfjn-0001xK-3H
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:36:19 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTee0-00079a-0j
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:26:16 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTfjj-0002LP-ST
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:36:15 +0200
Date: Wed, 22 Jul 2009 19:36:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722173615.GI8706@thorin>
References: <80B79CE8-EF71-4B5E-BFC8-477C17756D41@gmail.com>
	<1248206568.3327.18.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248206568.3327.18.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Call a module's init function only after the module is
	successfully added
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
X-List-Received-Date: Wed, 22 Jul 2009 17:36:24 -0000

On Tue, Jul 21, 2009 at 04:02:48PM -0400, Pavel Roskin wrote:
> 
> By the way, kern/dl.c have some unused functions (grub_dl_unload_all).

grub_machine_fini() used to rely on this, but at some point we concluded it
wasn't useful to change machine state when loading an OS, other than things
specific to each particular loader.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


