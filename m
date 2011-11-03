Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLtoj-0007nK-LR
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2011 05:42:37 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLtod-0007km-PF
	for grub-devel@gnu.org; Thu, 03 Nov 2011 05:42:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLtoc-0002Dq-Sy
	for grub-devel@gnu.org; Thu, 03 Nov 2011 05:42:31 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:57164)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.anzinger@gmail.com>) id 1RLtoc-0002Dm-Qb
	for grub-devel@gnu.org; Thu, 03 Nov 2011 05:42:30 -0400
Received: by qyk15 with SMTP id 15so2868032qyk.0
	for <grub-devel@gnu.org>; Thu, 03 Nov 2011 02:42:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=ZUfRmP7ATtkKiPt7Nhs9EEfBNDfYxJn5C5FYxswgUUU=;
	b=WGPG5sSP7qjQ45lyvdQusvHH7i9K9sQm4cn2ydMW93low6aMrs809zz/p+Uc/jyUun
	sT4VVqy3rydc/cOT0gJGseMgDwf+gM608kiYNg0Y63XK1oeWXXVxbRgnwvNrU+I/ZUlJ
	bOoN0UNyq7wduLk86rOjarNQInCjLLy38YHUU=
Received: by 10.229.30.70 with SMTP id t6mr984416qcc.169.1320313350273; Thu,
	03 Nov 2011 02:42:30 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.51.135 with HTTP; Thu, 3 Nov 2011 02:42:09 -0700 (PDT)
In-Reply-To: <CACB1AeuegVCVnyBpXifLz0a4=aH3tncgCRCncGkq32Hv4C+cYw@mail.gmail.com>
References: <4EB0792D.6060701@canonical.com>
	<CACB1AetBp9qjqaMWL3fpYeX-XaO3gFMJCOmauBHQH1=3B0OKWw@mail.gmail.com>
	<CACB1AeuegVCVnyBpXifLz0a4=aH3tncgCRCncGkq32Hv4C+cYw@mail.gmail.com>
From: Lukas Anzinger <l.anzinger@gmail.com>
Date: Thu, 3 Nov 2011 10:42:09 +0100
Message-ID: <CACB1AevHR65Y2T=LaRo-mxp1-Kii3JV1SucUcE059S8B5YmUzQ@mail.gmail.com>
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
X-List-Received-Date: Thu, 03 Nov 2011 09:42:36 -0000

Works for me now, if I disable num lock and enable it afterwards.
Strange problem, VirtualBox could als be at fault, though.

On Thu, Nov 3, 2011 at 10:38, Lukas Anzinger <l.anzinger@gmail.com> wrote:
> On Wed, Nov 2, 2011 at 18:59, Lukas Anzinger <l.anzinger@gmail.com> wrote:
> I can only edit a boot entry if I enter 12345 *NOT* via the num pad.

