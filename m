Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUkPE-0005Oe-QO
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:47:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUkPD-0005O4-8H
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:47:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUkP8-0005J1-Oc
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:47:30 -0400
Received: from [199.232.76.173] (port=36437 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUkP8-0005Is-FY
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:47:26 -0400
Received: from aybabtu.com ([69.60.117.155]:47520)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MUkP7-00006S-TX
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:47:26 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUjJ4-0002HT-NN
	for grub-devel@gnu.org; Sat, 25 Jul 2009 17:37:06 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUkP4-0003KW-U2
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:47:22 +0200
Date: Sat, 25 Jul 2009 18:47:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090725164722.GQ12326@thorin>
References: <1248527638.3667.0.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248527638.3667.0.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [Fwd: Bug#538381: grub-pc: keystroke freezes grub2 at kernel
	selection menu]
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
X-List-Received-Date: Sat, 25 Jul 2009 16:47:31 -0000

On Sat, Jul 25, 2009 at 03:13:58PM +0200, Felix Zielcke wrote:
> Anyone has an idea why keyboard in grub2 freezes but in grub-legacy not?

I'd suggest set debug=all and see the last thing GRUB did before freeze.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


