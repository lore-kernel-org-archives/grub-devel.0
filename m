Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxFVx-000495-Fx
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 09:39:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35537)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxFVv-00048H-AJ
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:39:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxFVu-0000Mw-IS
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:39:43 -0500
Received: from mail-ob0-x22e.google.com ([2607:f8b0:4003:c01::22e]:34430)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZxFVu-0000Mp-EW
	for grub-devel@gnu.org; Fri, 13 Nov 2015 09:39:42 -0500
Received: by obbbj7 with SMTP id bj7so55970359obb.1
	for <grub-devel@gnu.org>; Fri, 13 Nov 2015 06:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Xqy/MsVWsG6/9UiWNh+4AfmULYvb95VYw5gSgJnBuFk=;
	b=skFt4CKXWMvit6xYzduQc8ySuVIIgiwuvzEd8ZbkvKygShjBvoVhgSWb5m2OSmROLu
	mdQi4IMe4YdMKEm+oIdbm5mhWw5cqQXddq89ES2XIp6xwkSBkIgNKNk7Dm8726Vytj7R
	pUyASoBeOdwkeyLE72xdOW/FTaSS0MhQF0+oYtskUxgvfb12Nnb8PxXelIG79C3xsTE+
	PeSfbJzDkzwZD3moc4+UxO0Zbk2V/6189/dGqrE1PI+dHpaZg6uxxCDa8xKX/pdoYQRd
	INN9vJOdcDuHw9KHfIrtZ2ZraPGsiiwNiWMFWzpeqSkID2+wTwQeX0vDOuVnQATBBbFe
	ptxQ==
MIME-Version: 1.0
X-Received: by 10.60.70.40 with SMTP id j8mr12805128oeu.78.1447425582104; Fri,
	13 Nov 2015 06:39:42 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Fri, 13 Nov 2015 06:39:42 -0800 (PST)
In-Reply-To: <CAEaD8JMFVVzGr+5AumEa-UcyKVY7+fPgONciZDoPnR9_xKww9w@mail.gmail.com>
References: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
	<CAA91j0ULpi0EknUBRnPNDm+wNTKoTgYyakJeA+MTjxc_q55_AQ@mail.gmail.com>
	<5645F3F9.7030405@fb.com>
	<CAEaD8JMFVVzGr+5AumEa-UcyKVY7+fPgONciZDoPnR9_xKww9w@mail.gmail.com>
Date: Fri, 13 Nov 2015 17:39:42 +0300
Message-ID: <CAA91j0V0H6Tq1_-sbRgCEFzFpZ6y48F71vZFRCHnNKEZ8itmrw@mail.gmail.com>
Subject: Re: [PATCH] efinet: check for broken firmware
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22e
Cc: The development of GRUB 2 <grub-devel@gnu.org>, kernel-team@fb.com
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
X-List-Received-Date: Fri, 13 Nov 2015 14:39:44 -0000

On Fri, Nov 13, 2015 at 5:38 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Please try the patch currently used in Solaris flavour of GRUB. I think of
> upstreaming their mnp driver


where can we get it?

