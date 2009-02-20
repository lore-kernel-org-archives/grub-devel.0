Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaJnJ-0007FA-Mp
	for mharc-grub-devel@gnu.org; Thu, 19 Feb 2009 20:03:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaJnI-0007CB-Au
	for grub-devel@gnu.org; Thu, 19 Feb 2009 20:03:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaJnH-0007AN-OP
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 20:03:07 -0500
Received: from [199.232.76.173] (port=42541 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaJnH-0007A8-Ca
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 20:03:07 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:48110)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LaJnG-0008Mj-NT
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 20:03:07 -0500
Received: by bwz4 with SMTP id 4so1933859bwz.18
	for <Grub-devel@gnu.org>; Thu, 19 Feb 2009 17:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=KGOwPUouS9EHDBV5u0O+dLsHta7TDzyyMTh8U3tWhuU=;
	b=bvdk9A0vhdyV2Luk5cQMKAhhhsI6ilBtg+2XQ+4UCs11hJJv49I9MWvodfuvHN4xhx
	LgO8tn9eTmEYrAx0KkKKfzUvLWtPUz3JMSugSts9auqr9vS8FPCoMpMHTar65uqy5GLm
	3YMDZB1nI1VeBxKyqaPttgom/tq/cbJheyo5o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=oXyKnw54zdB7XihpfDMUDCdxgynZfh+enZ3XvXF9mwCBvxtJiDZhuso3Se8jrbSXZL
	CgZI56grVuyLJYHk+YWq74paL3foKcXeFJ3jMrw6tbKF/NISWDlEo4UdvCuJLG9Gcyme
	sF2wZAt/8At0xliT0kI45P+1NRDo2K5s4uiGg=
MIME-Version: 1.0
Received: by 10.181.145.7 with SMTP id x7mr63176bkn.159.1235091785001; Thu, 19 
	Feb 2009 17:03:05 -0800 (PST)
In-Reply-To: <499DF97E.1080800@student.ethz.ch>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<499DB343.9020301@gmail.com>
	<f9ca530f0902191300m8b742cahd691f038ffd7ff89@mail.gmail.com>
	<499DF97E.1080800@student.ethz.ch>
Date: Fri, 20 Feb 2009 03:03:04 +0200
Message-ID: <f9ca530f0902191703r48015c32h7d54cfac9b32cae3@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: Jan Alsenz <janalsenz@student.ethz.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel <Grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 20 Feb 2009 01:03:08 -0000

On Fri, Feb 20, 2009 at 2:29 AM, Jan Alsenz <janalsenz@student.ethz.ch> wrote:
[skip]
>        The TPM can proof to another party, that the PCRs have certain values (of
> course the communication needs to be established by normal software running on
> the machine)
Yes, I'm trying to do remote attestation.

> Alex Besogonov wrote:
>> I don't think it's possible to recover the symmetric key used later
>> during normal system operation.
> It could possibly be done, but that is out of scope here.
> Regardless of what you use to establish your trust, if someone can extract the
> key for your disk encryption from the running system your screwed.
Yes, of course.

>>> And what about cache attack?
>> You mean frozen memory chip attack?
> No, cache timing. (search for "aes cache timing")
I don't think it's applicable here.

>> As far as I understand - no.
> Actually - it is.
> Check the "TCG PC Client Specific Implementation Specification for Conventional
> Bios" or "TCG PC Specific Implementation Specification" at
> https://www.trustedcomputinggroup.org/specs/PCClient/
> and look for CRTM (Core Root of Trust for Measurement)
Yes, BIOS is a root of trust, but not the Core Root. BIOS itself is
checked before execution (pages 20 and onwards in the "TCG PC Client
Specific Implementation Specification for Conventional Bios" spec),
even before dynamic memory is initialized.

> What you are referring to, is that you don't trust it to have ONLY this
> functionality, but you can make the same argument for every part of your PC! Are
> you sure, there is nothing in your network card, CPU or hard drive, that can be
> used against you?
Frankly, I don't care. I'm not trying to protect data against NSA or
other three-letter agencies. There should be a limit to paranoia, and
my paranoia ends at the hardware level.

>> First, I don't think it's possible to implement SHA-1 hashing in MBR -
>> there's probably just not enough space left in 512-byte code segment
>> for that.
> I am very sure of that.
Well, I spoke phcoder on Jabber - there might be a way to do this.
He's going to investigate it.

>> Second, the only safe action non TPM-aware MBR can perform if it
>> detects tampering is just shutting down hard. Everything else is
>> dangerous.
> Yeah, but an attacker could patch that out too.
Not if we first measure the MBR. It can be done without any
TPM-specific code in the MBR if I'm not very mistaken.

PS: thanks for detailed explanation!


