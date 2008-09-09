Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kd2WO-0005a2-9s
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 08:40:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kd2WN-0005ZH-Fz
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:40:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kd2WL-0005XT-TA
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:40:39 -0400
Received: from [199.232.76.173] (port=42858 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kd2WL-0005XL-DD
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:40:37 -0400
Received: from aybabtu.com ([69.60.117.155]:50128)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Kd2WK-0001yA-G0
	for grub-devel@gnu.org; Tue, 09 Sep 2008 08:40:37 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kd2LR-0004YZ-DG
	for grub-devel@gnu.org; Tue, 09 Sep 2008 14:29:21 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kd2Um-0000qk-Se
	for grub-devel@gnu.org; Tue, 09 Sep 2008 14:39:00 +0200
Date: Tue, 9 Sep 2008 14:39:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080909123900.GB3079@thorin>
References: <48C5C870.5050709@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48C5C870.5050709@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [BUG] Build system broken with i386.rmk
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
X-List-Received-Date: Tue, 09 Sep 2008 12:40:39 -0000

On Tue, Sep 09, 2008 at 02:50:56AM +0200, phcoder wrote:
> Hello. I had conflicts in .mk files after "svn up" so I removed all the
> .mk. common.mk and i386-pc.mk were regenerated correctly but not i386.mk
> $ make
> conf/i386-pc.mk:3394: conf/i386.mk: No such file or directory
> make: *** No rule to make target `conf/i386.mk'.  Stop.
> Can someone familiar with build system fix this?

Can you be more specific about what's wrong in svn?  I believe ./autogen.sh
should fix your local tree.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


