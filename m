Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtXFr-0002Hz-Gp
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 01:38:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43822)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VtXFp-0002HQ-Dj
	for grub-devel@gnu.org; Thu, 19 Dec 2013 01:38:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VtXFo-0004rB-Ni
	for grub-devel@gnu.org; Thu, 19 Dec 2013 01:38:41 -0500
Received: from mail-wg0-x236.google.com ([2a00:1450:400c:c00::236]:50077)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VtXFo-0004r5-Gx
	for grub-devel@gnu.org; Thu, 19 Dec 2013 01:38:40 -0500
Received: by mail-wg0-f54.google.com with SMTP id n12so636157wgh.9
	for <grub-devel@gnu.org>; Wed, 18 Dec 2013 22:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=2cseRjnyOJf68DARqTmPSqHX9pMbsHdKhM3RTJbI76A=;
	b=pmCBfJhLyodPMSlSylnXMncxWa7mL8jpXTT6DAslvFeolFIyn6l0kX9hskurK6Yh3X
	THpXtu+NAzBoA7r/6iMGMS8QDPh4xb8InMQq7gb4irutevWdzGJo2ZvMf4zVTniQg3NK
	nNq8XcSni0BWms2UDcmO6do47523WaB3vhhBIcyQZI0Cx+FTNF32/cbvjNzxAr7TnD9a
	ItQkgXHGRGwCIo/w4xFWzv32CcMoufNJIZw7FiPRdUDF8CVvkwmFrYKweOhovqa46Cea
	sDbXkhWhVX9bY1JgxpIUPsx+UIJbB5Ex+0F+Qs5P1VEJrrguXNE881+8AyeHS5anKgdr
	k1ag==
MIME-Version: 1.0
X-Received: by 10.194.240.41 with SMTP id vx9mr101120wjc.70.1387435119685;
	Wed, 18 Dec 2013 22:38:39 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Wed, 18 Dec 2013 22:38:39 -0800 (PST)
In-Reply-To: <52B2513C.7070104@gmail.com>
References: <52B2513C.7070104@gmail.com>
Date: Thu, 19 Dec 2013 10:38:39 +0400
Message-ID: <CAA91j0VJJ5QV957zFMe2CQk8i4Pijeo4+XzD6Ndn-K1iNvxs6w@mail.gmail.com>
Subject: Re: grub-2.02~beta1 happened
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::236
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
X-List-Received-Date: Thu, 19 Dec 2013 06:38:42 -0000

On Thu, Dec 19, 2013 at 5:51 AM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello, all. I've just uploaded 2.02~beta1. This also means that we're
> now in freeze. I'm willing to consider exceptions on case-by-case basis
> but it would be exceptions.

You did not answer my question whether I should commit ext4 inline
data support. Do I understand it correctly you do not plan to include
it in release?

