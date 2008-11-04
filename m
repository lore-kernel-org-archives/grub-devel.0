Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxRPe-00068I-Gg
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 14:18:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxRPd-00067T-2m
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:18:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxRPc-00066E-2p
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:18:00 -0500
Received: from [199.232.76.173] (port=51164 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxRPb-00065i-MH
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:17:59 -0500
Received: from aybabtu.com ([69.60.117.155]:44033)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxRPc-0000L2-0b
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:18:00 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KxROS-00007u-JX; Tue, 04 Nov 2008 20:16:49 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KxROM-0006kS-4g; Tue, 04 Nov 2008 20:16:42 +0100
Date: Tue, 4 Nov 2008 20:16:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104191642.GC25519@thorin>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224784802.9254.56.camel@manoel-laptop>
	<1224788935.16720.38.camel@localhost.localdomain>
	<1224885201.7358.53.camel@manoel-laptop>
	<1225127982.4991.7.camel@dv>
	<1225814725.6767.20.camel@manoel-laptop>
	<1225815138.15410.19.camel@localhost.localdomain>
	<1225822685.6767.28.camel@manoel-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1225822685.6767.28.camel@manoel-laptop>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>,
	Hollis Blanchard <hollisb@us.ibm.com>
Subject: Re: PPC64 mlongcall gcc flag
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
X-List-Received-Date: Tue, 04 Nov 2008 19:18:01 -0000

On Tue, Nov 04, 2008 at 04:18:05PM -0200, Manoel wrote:
> I did this patch to add a  gcc flag to the modules compilation. Is that
> the correct place to put this flag?
> 
> Also I would like to know what the command "cursor-on" and "cursor-off"
> do in OLPC firmware (they dont exist in PowerPC firmware). 
> How can I attain the same funcionality in PowerPC machine? Or is it
> unnecessary in PowerPC firmware?

They enable and disable display cursor, respectively.  If you find how your
particular flavour of OFW does this, you could add a bit of code to
grub_ofconsole_setcursor() and have that work there too.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


