Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Laz1j-0002hN-0q
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 16:04:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Laz1h-0002fG-K1
	for grub-devel@gnu.org; Sat, 21 Feb 2009 16:04:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Laz1g-0002eg-2l
	for grub-devel@gnu.org; Sat, 21 Feb 2009 16:04:45 -0500
Received: from [199.232.76.173] (port=42721 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Laz1g-0002eX-0l
	for grub-devel@gnu.org; Sat, 21 Feb 2009 16:04:44 -0500
Received: from aybabtu.com ([69.60.117.155]:48883)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Laz1e-0005fW-Sz
	for grub-devel@gnu.org; Sat, 21 Feb 2009 16:04:43 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Layv6-0000FK-EX
	for grub-devel@gnu.org; Sat, 21 Feb 2009 21:57:56 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Laz1b-0004vx-Hr
	for grub-devel@gnu.org; Sat, 21 Feb 2009 22:04:39 +0100
Date: Sat, 21 Feb 2009 22:04:39 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221210439.GJ18492@thorin>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<200902211729.52450.michael@gorven.za.net>
	<20090221203136.GF18492@thorin>
	<200902212243.31194.michael@gorven.za.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200902212243.31194.michael@gorven.za.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Sat, 21 Feb 2009 21:04:45 -0000

On Sat, Feb 21, 2009 at 10:43:16PM +0200, Michael Gorven wrote:
> > > Just to clarify, are you objecting to the use of TPM on principle and
> > > because you don't want to encourage use of it, or because you think this
> > > specific use (trusted boot path) is dangerous?
> >
> > I can't reply to this question, because it's not just a specific use, it's
> > part of the design, of its purpose.  One of the design goals is remote
> > attestation, which is a threat to our freedom and is unethical.
> >
> > If there was a device that behaves like a TPM except remote attestation is
> > not possible (e.g. by one of the means described above), I wouldn't object
> > to it, and I think the GNU project wouldn't either, but then referring to
> > that as "TPM" is misleading.
> 
> I wasn't actually referring to the remote attestation. Just using the TPM to 
> store a disk encryption key sealed with PCR registers, so that it would only 
> be provided once it's been verified that GRUB hasn't been changed. 
> (Personally I wouldn't want to use remote attestation at all.)

First of all, I think it's a poor approach, because there's no way to garantee
the TPM is doing what it's supposed to (can you read its source code?  how do
you know for sure there are no backdoors?).

But the important here is not whether there's something wrong with the use case
you described or not.  The important is that this use case is lumped together
with something seriously nasty, and that its promoters are acting
irresponsibly by not allowing us to make the distinction.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


