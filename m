Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ7jL-0006X9-6I
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 14:02:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ7jK-0006X2-17
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:02:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ7jF-0006Wi-Ia
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:02:37 -0500
Received: from [199.232.76.173] (port=57593 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ7jF-0006Wf-Fj
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:02:33 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50876 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NZ7jE-0005sp-Ve
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:02:33 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZ7jA-0004yP-Rg
	for grub-devel@gnu.org; Sun, 24 Jan 2010 20:02:29 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZ7jA-00028W-Bd
	for grub-devel@gnu.org; Sun, 24 Jan 2010 20:02:28 +0100
Date: Sun, 24 Jan 2010 20:02:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100124190228.GA8204@thorin>
References: <4B4F305D.3080200@gmail.com>
	<a5d587fb1001200343h7acabd82y77aaba4cb801dc87@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb1001200343h7acabd82y77aaba4cb801dc87@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Multiboot video support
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
X-List-Received-Date: Sun, 24 Jan 2010 19:02:38 -0000

On Wed, Jan 20, 2010 at 12:43:38PM +0100, Michal Suchanek wrote:
> Shouldn't the structure also include the framebuffer orientation?
> 
> If framebuffer transform support is included in grub it would be good
> to pass the orientation the user specified for grub graphics output to
> the OS so that the OS console output is displayed the same way
> automatically.

Makes sense.  Can you draft a proposal?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


