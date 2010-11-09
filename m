Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PFfVL-0000Y7-Fv
	for mharc-grub-devel@gnu.org; Mon, 08 Nov 2010 23:08:19 -0500
Received: from [140.186.70.92] (port=49832 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PFfVF-0000Vg-FN
	for grub-devel@gnu.org; Mon, 08 Nov 2010 23:08:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1PFfVE-0006AK-8C
	for grub-devel@gnu.org; Mon, 08 Nov 2010 23:08:13 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49510)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1PFfVE-00069e-3V
	for grub-devel@gnu.org; Mon, 08 Nov 2010 23:08:12 -0500
Received: by fxm20 with SMTP id 20so583073fxm.0
	for <grub-devel@gnu.org>; Mon, 08 Nov 2010 20:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=qqAbl82/D2FBSZ3xdb6cCj0MLncUYexWEqCyjLkxFUA=;
	b=nWJ7YexBlR9JD36nHLL85SeBOSPJElpQdWvsZIZRHJBxSwfu6/Wt4mz8yTlq0K2pUt
	hcAIWLrfJ6SsY2DwDenTyWRuXPn2y017+vZr6si3FDD115d0gHzci6Q71j1qQ6aopvFg
	sRlmXJGHe0e1u20YEvVLGOFKMwg/j8Ue0ZxP8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=eGzckBPPnmBCCAv4sl37yIs6A/6y73t3qvIOdHNdOfdmuCDtgnU0GE7iGDCTtSFs2a
	uKSSrH2TsS6ohG+oQqKwXLX7s2mBTTs8zeaSdB+jcO7pdYjRAFWDEdJnYIPs9skr7dxs
	fGPTLjWB5CjjOF/r26hlB0kXxUMljT52xOh9c=
MIME-Version: 1.0
Received: by 10.223.72.197 with SMTP id n5mr4514388faj.8.1289275690479; Mon,
	08 Nov 2010 20:08:10 -0800 (PST)
Received: by 10.223.83.1 with HTTP; Mon, 8 Nov 2010 20:08:10 -0800 (PST)
In-Reply-To: <AANLkTikBUUtAZkncguy5SKkabu+4Rzgt1hKQ_b208pdR@mail.gmail.com>
References: <AANLkTikBUUtAZkncguy5SKkabu+4Rzgt1hKQ_b208pdR@mail.gmail.com>
Date: Tue, 9 Nov 2010 07:08:10 +0300
Message-ID: <AANLkTinG7ELRj3N=jZbhdFY+Ak15J=7cpM6mi8FB4i=8@mail.gmail.com>
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to configure grub2 to boot identical kernel with different
 kernel parameters
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Nov 2010 04:08:18 -0000

On Tue, Nov 9, 2010 at 5:22 AM, Patrick Doyle <wpdster@gmail.com> wrote:
> I would like to configure my grub2 setup on Ubuntu 10.04 such that I
> can boot with one of two different sets of kernel parameters. =A0I am at
> a loss as to what terms I should feed into Google to explain to me how
> to do this, so I figured I'd just ask you folks.
>
> Sometimes I want to boot with the default set of parameters (as
> specified with GRUB_CMDLINE_LINUX_DEFAULT in /etc/default/grub, and
> sometimes I want to boot with a different set of parameters.
>
> Currently, I just go into edit mode and type in the parameters. =A0Most
> of the time I type them correctly. =A0I would prefer to dummy-proof this
> process.
>

On my system I have two scripts in /etc/grub.d - 40_custom,
90_persistent (I think the latter is not part of upstream). The first
just dumps contents of file verbatim, the second preserves everything
you added between delimiters in grub.cfg. Check if you have one of
them:

### BEGIN /etc/grub.d/40_custom ###
# This file provides an easy way to add custom menu entries.  Simply type t=
he
# menu entries you want to add after this comment.  Be careful not to chang=
e
# the 'exec tail' line above.
### END /etc/grub.d/40_custom ###

### BEGIN /etc/grub.d/90_persistent ###
### END /etc/grub.d/90_persistent ###

