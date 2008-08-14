Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTh8X-0006m2-Pv
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 14:01:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTh8U-0006kZ-1J
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:01:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTh8R-0006jQ-Sx
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:01:20 -0400
Received: from [199.232.76.173] (port=48160 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTh8R-0006jK-KW
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:01:19 -0400
Received: from aybabtu.com ([69.60.117.155]:59224)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KTh8R-0005di-5d
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:01:19 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KTh0C-0001Hc-Q7
	for grub-devel@gnu.org; Thu, 14 Aug 2008 19:52:49 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KTh7F-0004iQ-78
	for grub-devel@gnu.org; Thu, 14 Aug 2008 20:00:05 +0200
Date: Thu, 14 Aug 2008 20:00:05 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080814180005.GB5614@thorin>
References: <1218684975.8757.139.camel@localhost> <48A4589D.3040902@nic.fi>
	<bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] Platform information services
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
X-List-Received-Date: Thu, 14 Aug 2008 18:01:22 -0000

On Thu, Aug 14, 2008 at 06:38:41PM +0200, Javier Martín wrote:
> Yes, but this is a "kernel" design decision that is specified nowhere
> to the modules writers. Thus, this could change tomorrow and the
> scheme would break down.

GRUB is being developed as a whole, which includes kernel and modules.  If
we modify the kernel in a way that could break modules, it's part of the
procedure to check modules and make sure they don't break because of this
(although, of course, we could always make mistakes).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


