Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmvCr-00062I-Cn
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 14:21:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmvCp-000605-Fn
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:21:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmvCn-0005y7-RE
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:21:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmvCn-0005y0-Iv
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:21:01 -0400
Received: from orchitis.omgwallhack.org ([66.179.21.205]
	helo=smtp.omgwallhack.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jblake+grub@omgwallhack.org>)
	id 1JmvCn-0001n8-Rz
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:21:02 -0400
Received: from [75.164.200.165] (helo=[172.16.0.168])
	by smtp.omgwallhack.org with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.69)
	(envelope-from <jblake+grub@omgwallhack.org>) id 1JmvCf-0006uS-KS
	for grub-devel@gnu.org; Fri, 18 Apr 2008 11:20:53 -0700
From: Julian Blake Kongslie <jblake+grub@omgwallhack.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080418112203.GB26239@thorin>
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<20080418112203.GB26239@thorin>
Content-Type: text/plain
Date: Fri, 18 Apr 2008 11:20:46 -0700
Message-Id: <1208542846.6642.30.camel@dukephillips.omgwallhack.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: TPM support with SATA drives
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
X-List-Received-Date: Fri, 18 Apr 2008 18:21:03 -0000

On Fri, 2008-04-18 at 13:22 +0200, Robert Millan wrote:
> Hi Laurent,
> 
> The problem with these TPM chips is that they have the hidden purpose of
> restricting you as user.  Despite that you paid for the hardware and are its
> owner, the chip will never give you its master key.

Sorry, but this message is confusing me. Having the TPM in my machine
act as a cryptographic proxy on my behalf is the entire point of the
TPM: if the software stack has access to the SRK then attackers would
prefer to attack dead swap space or temp files rather than the TPM
itself.

> The idea behind this is that you can be coerced into accepting that someone
> else can spy on your computer (they call it "remote attestation").  When
> enough users accept this form of blackmail, it will become impossible to
> resist to it in practice.

And this is the really confusing part. How can someone else spy on my
computer because of my TPM? I can *voluntarily* enter into a remote
attestation system, but to do that I would need to tell my peers the
public key I will be using to sign the attestations; if I was so
inclined, I could choose any key that I like for this purpose, and
instruct the software on my machine to get the unencrypted PCRs from my
TPM, modify their values as I saw fit, and sign that configuration
instead.

Even if the software that runs the remote attestation is honest (say,
because I'm running some Windows-based scheme that I can't easily
change), I can still elect to boot into Linux, authenticate to the TPM
with the owner password, and ask it to perform whatever operations I
want with whatever PCR configuration I want.

> For these reasons, I'd like to encourage you to consider the ethical
> implications of using and supporting this technology, and look for
> alternatives that would satisfy whatever needs you had in it (I'd welcome
> some discussion about that, to see how GRUB can help).

-- 
-Julian Blake Kongslie
<jblake@omgwallhack.org>

If this is a mailing list, please CC me on replies.
vim: set ft=text :



