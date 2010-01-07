Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSxU7-0001xb-Da
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 13:53:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSxU5-0001w5-Fh
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:53:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSxU0-0001qh-PX
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:53:25 -0500
Received: from [199.232.76.173] (port=45595 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSxU0-0001qS-FH
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:53:20 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45737 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NSxTz-0006Aq-Qg
	for grub-devel@gnu.org; Thu, 07 Jan 2010 13:53:20 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NSxTy-0000zN-7P; Thu, 07 Jan 2010 19:53:18 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NSxTx-0003F6-Ms; Thu, 07 Jan 2010 19:53:17 +0100
Date: Thu, 7 Jan 2010 19:53:17 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107185317.GD12029@thorin>
References: <20091123004418.GA14340@pina.cat> <4B09E31C.7070207@gmail.com>
	<20091124075029.34723a43@svelte>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091124075029.34723a43@svelte>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: phcoder@gmail.com
Subject: Re: [URGENT] Re: bazaar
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
X-List-Received-Date: Thu, 07 Jan 2010 18:53:25 -0000

On Tue, Nov 24, 2009 at 07:50:29AM -0800, Colin D Bennett wrote:
> 
> The ‘append_revisions_only’ option should probably be set for all
> public branches to prevent accidental non-commit changes

I didn't mention this back then, but append_revisions_only is in effect
for most branches now.  It's not automatically enabled for new branches,
but at least for the important ones like trunk and experimental already
have it.

This also implies that "uncommit" won't work anymore on already pushed
changes.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


