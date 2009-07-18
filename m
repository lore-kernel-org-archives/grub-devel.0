Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSE8v-0000iP-Fo
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 13:56:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSE8u-0000iJ-HU
	for grub-devel@gnu.org; Sat, 18 Jul 2009 13:56:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSE8p-0000i7-44
	for grub-devel@gnu.org; Sat, 18 Jul 2009 13:56:15 -0400
Received: from [199.232.76.173] (port=42603 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSE8o-0000i4-Up
	for grub-devel@gnu.org; Sat, 18 Jul 2009 13:56:10 -0400
Received: from aybabtu.com ([69.60.117.155]:44228)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSE8o-0005XV-IC
	for grub-devel@gnu.org; Sat, 18 Jul 2009 13:56:10 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MSD3J-00033W-LB; Sat, 18 Jul 2009 18:46:27 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MSE8c-0003S9-Ni; Sat, 18 Jul 2009 19:55:58 +0200
Date: Sat, 18 Jul 2009 19:55:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718175558.GA8867@thorin>
References: <d7ead6de0906170634kdac6775h6f8c1c9322c8da0c@mail.gmail.com>
	<d7ead6de0907160939t56a239e7u8fb309d7e483bb74@mail.gmail.com>
	<20090716203709.cps5jkp0oo0wws8w-cebfxv@webmail.spamcop.net>
	<d7ead6de0907170221h1a204f75ucca48e46c1ff3611@mail.gmail.com>
	<1247842149.25608.44.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1247842149.25608.44.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] enable buildable targets by default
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
X-List-Received-Date: Sat, 18 Jul 2009 17:56:16 -0000

On Fri, Jul 17, 2009 at 10:49:09AM -0400, Pavel Roskin wrote:
> Once everything is compiled by default, some of the configure options
> become less meaningful, so we can consider removing them.
> [...]
> I think we should provide meaningful options.  For example, an option to
> disable compiling debugging tools, or an option to add extra sanity
> checks.  An option to disable efiemu64 is not meaningful for someone who
> doesn't know how to use efiemu64.

I fully agree.  The idea with my proposal (we talked this on IRC, I think)
was to simplify things, so I proposed that we enable everything so we don't
have to provide flags, etc.

I prefer if we got rid of the flags, or at least most of them (lumping them
together with a flag to disable debug tools or so), and remove the summary
message as well.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


