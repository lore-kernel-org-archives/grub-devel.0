Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjEMT-0002Ur-SM
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 11:36:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjEMS-0002Sg-5K
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:36:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjEMN-0002MZ-EQ
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:36:31 -0400
Received: from [199.232.76.173] (port=33494 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjEMN-0002MI-7G
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:36:27 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:59777 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MjEMM-0002mS-Ty
	for grub-devel@gnu.org; Thu, 03 Sep 2009 11:36:27 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjEMK-0005DS-46
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:36:24 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjEMJ-0004tn-Hu
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:36:23 +0200
Date: Thu, 3 Sep 2009 17:36:23 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903153623.GA18824@thorin>
References: <d7ead6de0909010642yd2e4a96r565ce5328d65b078@mail.gmail.com>
	<ca0f59980909010843w2bf56745j138f479732b1f721@mail.gmail.com>
	<ca0f59980909012120m2c422e6flef0e9ba607036542@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980909012120m2c422e6flef0e9ba607036542@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Eliminate NESTED_ATTR_FUNC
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
X-List-Received-Date: Thu, 03 Sep 2009 15:36:32 -0000

On Wed, Sep 02, 2009 at 12:20:19PM +0800, Bean wrote:
> 
> Hi,
> 
> Oh, I was wrong previously, gcc does respect __attribute__
> ((__regparm__ (3))) flag (I forget to add -Os so it still uses stack
> to store value). And the bug is still there ! Try this test program:

Thanks Bean.  I have opened an entry in GCC bugzilla, and submitted your
test program in it:

  http://gcc.gnu.org/bugzilla/show_bug.cgi?id=41246

Hopefully they'll fix it in later versions, and hopefully people will
upgrade soon.  In the meantime, we're stuck with it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


