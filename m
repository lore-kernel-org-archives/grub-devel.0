Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lauiw-0001gr-N0
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 11:29:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lauiv-0001gk-59
	for grub-devel@gnu.org; Sat, 21 Feb 2009 11:29:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lauit-0001fX-CE
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:29:04 -0500
Received: from [199.232.76.173] (port=39118 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lauit-0001fU-8k
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:29:03 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:48252)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1Lauis-0001vR-Ks
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:29:02 -0500
Received: by bwz4 with SMTP id 4so3605966bwz.18
	for <Grub-devel@gnu.org>; Sat, 21 Feb 2009 08:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=/A6V1pMYf6qRbrDlLzeB299q5o//WoQmfF8S+3EGPvA=;
	b=lwZIkL6X7LTpLfsThGYAmVQjzaO7C6+wKP3c4kd+KySJCoIkgN4h+XjEAulJnvvJd5
	S4/6RXDUNsjxsUxUQKtM06kNYHPHmLbLgQjzzSMQEHn+0XcsCwLReBpHNJ3pnTk29uY/
	CBCSnRDcaT3tWqNZPskkKJTJgqtahmt9NCB18=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=VhgdhpnO7s7H+vkAImeq2EOJwu8pgrtoG/N/EZytXU5PC7j74/YXl2p8r9L9lOhZj8
	3vSyDToWjknCVV5PXwfGUMQve4lg1s8eF1MOEmdln3WNI/2tbQMeupbLpdou9nE3GgMI
	t8JtaeptiVH7NbzJEhc+XTV05SeZodQq1ofnU=
MIME-Version: 1.0
Received: by 10.180.208.5 with SMTP id f5mr740430bkg.211.1235233741229; Sat, 
	21 Feb 2009 08:29:01 -0800 (PST)
In-Reply-To: <20090221134607.GJ16068@thorin>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<499DB343.9020301@gmail.com>
	<f9ca530f0902191300m8b742cahd691f038ffd7ff89@mail.gmail.com>
	<499DF97E.1080800@student.ethz.ch>
	<f9ca530f0902191703r48015c32h7d54cfac9b32cae3@mail.gmail.com>
	<20090221134607.GJ16068@thorin>
Date: Sat, 21 Feb 2009 18:29:01 +0200
Message-ID: <f9ca530f0902210829l62173417m85287e53b22a156d@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: Robert Millan <rmh@aybabtu.com>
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
X-List-Received-Date: Sat, 21 Feb 2009 16:29:05 -0000

On Sat, Feb 21, 2009 at 3:46 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> Yes, I'm trying to do remote attestation.
> You're confusing things.  I think you simply want to ensure data integrity, and
> the TPM doesn't even do that: it simply puts the problem in hands of a third
> party.
No, I'm not confusing anything.

> "remote attestation" is only useful when you want to coerce others into
> running your (generaly proprietary) software.  I hope this is not what you
> want to do.
It's exactly what I want to do (minus the 'coercing' part). I want to
ensure that devices run only my unmodified software (which I consider
secure) and only in this case provide decryption keys for sensitive
data. Of course, it done not for DRM purposes, but rather to protect
sensitive data from theft (real theft, not copyright infringement).

>> Well, I spoke phcoder on Jabber - there might be a way to do this.
>> He's going to investigate it.
> This is unnecessary.  Once GRUB supports crypto, it can simply load
> itself from an encrypted filesystem on disk.  An image can be of
> arbitrary size.
Nope. Still no way to test system integrity.


