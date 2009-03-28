Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnYrU-0003Wq-Oc
	for mharc-grub-devel@gnu.org; Sat, 28 Mar 2009 09:46:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnYrQ-0003Ua-3p
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:46:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnYrL-0003R3-Be
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:46:07 -0400
Received: from [199.232.76.173] (port=56612 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnYrK-0003Ql-S6
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:46:02 -0400
Received: from aybabtu.com ([69.60.117.155]:45827)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LnYrJ-0004Wf-94
	for grub-devel@gnu.org; Sat, 28 Mar 2009 09:46:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LnYhN-0005q0-5T
	for grub-devel@gnu.org; Sat, 28 Mar 2009 14:35:46 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LnYr9-0002RL-P0
	for grub-devel@gnu.org; Sat, 28 Mar 2009 14:45:51 +0100
Date: Sat, 28 Mar 2009 14:45:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090328134551.GH8493@thorin>
References: <1237930869.3438.4.camel@fz.local>
	<ca0f59980903242217m5f1a3e15ma6922bc80d6c2ba9@mail.gmail.com>
	<20090328131544.GC8493@thorin>
	<ca0f59980903280626h7c8dc8tac5137d86a1b2a45@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980903280626h7c8dc8tac5137d86a1b2a45@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-emu is broken since rev 2036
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
X-List-Received-Date: Sat, 28 Mar 2009 13:46:08 -0000

On Sat, Mar 28, 2009 at 09:26:50PM +0800, Bean wrote:
> 
> Hi,
> 
> The dynamic command loader can be separated in a module.

I suppose you mean separated to another .c file;  putting the dynamic loader
in a module is like... uhm :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


