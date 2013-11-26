Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlDBD-0003NP-Jl
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:35:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53282)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlDBA-0003NA-FG
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:35:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlDB9-0000kF-Kf
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:35:28 -0500
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:41239)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlDB9-0000k5-0W
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:35:27 -0500
Received: by mail-we0-f175.google.com with SMTP id p61so4867559wes.20
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=RbxC/wXcLCiDUJOFydi4AB0EBU/6XDZDGQIwlk3ywo8=;
	b=Ice7ZRsEx9UVdmDebqbVYWkgUBtRAHxozwnxqxsZpeynt1kw5tsyR9qSc31thloNu/
	1OF98V5Mc/FboGK2VRoulOqOdZ5V/76pPAZZVknwijrdb4kc2rpE8jn4Cu/YF3syzKPb
	hij9bwoxy45KsFNh5bkXsKjssDoEUA9g9iVoUY+SSllUmLDmobRpyjE/kDXPHCO8t20d
	pON8MYIULqDWakGYYLKeysdHlf9jjG2yxc4V/iFrPelThWNl0K/u4jST2EhqmsTQtbrE
	yNXLI+y8Xrv+seRYYqxdikX4O5Ib65eLlkNhlq013LXVzx88tI3K7AFgYiPiCtN8xHYG
	dXZA==
MIME-Version: 1.0
X-Received: by 10.194.63.228 with SMTP id j4mr8847062wjs.34.1385451325937;
	Mon, 25 Nov 2013 23:35:25 -0800 (PST)
Received: by 10.216.219.133 with HTTP; Mon, 25 Nov 2013 23:35:25 -0800 (PST)
In-Reply-To: <CAPSTskvuyWrT0q0mqmMYsJVDn8NOi+M7g0mxJG+3HBMH1EQAnA@mail.gmail.com>
References: <CAPSTskvuyWrT0q0mqmMYsJVDn8NOi+M7g0mxJG+3HBMH1EQAnA@mail.gmail.com>
Date: Tue, 26 Nov 2013 11:35:25 +0400
Message-ID: <CAA91j0Vd_Q-yTK+sUr7V=JTJJSun8B_AnJhDgw7pVxnqPhPmLA@mail.gmail.com>
Subject: Re: [PATCH v2] Explicitly check for linking format to use for
	efiemu64 module
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: "Raif S. Berent" <zaphod@berentweb.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 26 Nov 2013 07:35:29 -0000

On Tue, Nov 26, 2013 at 11:31 AM, Beeblebrox <zaphod@berentweb.com> wrote:
> It's OK, I don't need it really. Unless you need me to test and get
> back to you with results.

Would be nice; as new release is planned in not so distant future, we
should try to iron out problems.

