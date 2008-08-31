Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZn1w-0002K1-2Q
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 09:31:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZn1u-0002HO-IN
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:31:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZn1t-0002EA-2G
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:31:45 -0400
Received: from [199.232.76.173] (port=38139 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZn1s-0002Dx-RX
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:31:44 -0400
Received: from aybabtu.com ([69.60.117.155]:50504)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZn1s-00037Y-FO
	for grub-devel@gnu.org; Sun, 31 Aug 2008 09:31:44 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZmru-0006SP-87
	for grub-devel@gnu.org; Sun, 31 Aug 2008 15:21:28 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZn0C-0000kZ-R2
	for grub-devel@gnu.org; Sun, 31 Aug 2008 15:30:00 +0200
Date: Sun, 31 Aug 2008 15:30:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080831133000.GB2688@thorin>
References: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
	<20080830124058.GI16775@thorin>
	<ca0f59980808300815r4756e449n2a1e6fec6d974a84@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808300815r4756e449n2a1e6fec6d974a84@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Idea: Move kernel to upper memory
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
X-List-Received-Date: Sun, 31 Aug 2008 13:31:46 -0000

On Sat, Aug 30, 2008 at 11:15:35PM +0800, Bean wrote:
> 
> gcc hello.c -o hello -lgrub2

Ah, what I meant about linking was to make it easy to link external code into
GRUB modules.  Standalone executables sound more overkill to me.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


