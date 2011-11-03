Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLtlO-0007Fo-Ac
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2011 05:39:10 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46095)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLtlL-0007Eo-3u
	for grub-devel@gnu.org; Thu, 03 Nov 2011 05:39:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLtlJ-0001Rh-NH
	for grub-devel@gnu.org; Thu, 03 Nov 2011 05:39:07 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:43969)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLtlJ-0001RY-Jv
	for grub-devel@gnu.org; Thu, 03 Nov 2011 05:39:05 -0400
Received: by qyk15 with SMTP id 15so2864647qyk.0
	for <grub-devel@gnu.org>; Thu, 03 Nov 2011 02:39:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=F3/qkjycFoR3XaEoK2ATJKl+Sz8t5JcSyN9rbDAoQb4=;
	b=J6/Wk+CbclQUQeqZetnxA7qmy0rn+VocmB6LXYYYAw1QPH4nRZvBAxpFwiZsEncZl+
	A8WXsc0w79vvACJ/TpG/CmTCyJCWFX4L6uxKC9pgA0NcT47fEFJYEPpB/shC34HgstC/
	LUfSB/yeXYRwwsi2W3iRvcIjBdVP5spWGPACo=
Received: by 10.229.246.5 with SMTP id lw5mr988730qcb.93.1320313145075; Thu,
	03 Nov 2011 02:39:05 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.51.135 with HTTP; Thu, 3 Nov 2011 02:38:44 -0700 (PDT)
In-Reply-To: <CACB1AetBp9qjqaMWL3fpYeX-XaO3gFMJCOmauBHQH1=3B0OKWw@mail.gmail.com>
References: <4EB0792D.6060701@canonical.com>
	<CACB1AetBp9qjqaMWL3fpYeX-XaO3gFMJCOmauBHQH1=3B0OKWw@mail.gmail.com>
From: Lukas Anzinger <l.anzinger@gmail.com>
Date: Thu, 3 Nov 2011 10:38:44 +0100
Message-ID: <CACB1AeuegVCVnyBpXifLz0a4=aH3tncgCRCncGkq32Hv4C+cYw@mail.gmail.com>
Subject: Re: luks testing and source deb pkg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Nov 2011 09:39:08 -0000

On Wed, Nov 2, 2011 at 18:59, Lukas Anzinger <l.anzinger@gmail.com> wrote:
> However after entering the password, the grub menu doesn't show up and
> it states that the password is incorrect. I used 12345 which is
> obviously very hard to misspell repeatedly.

It seems that the function grub_getpassword() has problems with
numbers coming from the numpad. I added some debugging printfs to the
luks code and found out that the passphrase variable always contained
an empty string.

I then investigated the problem further and found out that it also
happens if I place the password 12345 in the grub.cfg:

##
set superuser="foo"
password foo 12345
##

I can only edit a boot entry if I enter 12345 *NOT* via the num pad.

This seems to be a bug in grub_password_get() or one of the functions
it calls, like grub_getkey().

Regards,

Lukas

