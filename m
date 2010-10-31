Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PCPAX-00081h-65
	for mharc-grub-devel@gnu.org; Sun, 31 Oct 2010 00:05:21 -0400
Received: from [140.186.70.92] (port=49716 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PCPAU-00081W-Ff
	for grub-devel@gnu.org; Sun, 31 Oct 2010 00:05:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <teresaejunior@gmail.com>) id 1PCPAT-00089A-6c
	for grub-devel@gnu.org; Sun, 31 Oct 2010 00:05:18 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:65132)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <teresaejunior@gmail.com>) id 1PCPAT-000890-0Q
	for grub-devel@gnu.org; Sun, 31 Oct 2010 00:05:17 -0400
Received: by gyh20 with SMTP id 20so3237047gyh.0
	for <grub-devel@gnu.org>; Sat, 30 Oct 2010 21:05:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=5IexneXPfBIsH/vSRoqm46TFeIS5S8XzoqEq8jIxKYU=;
	b=ZlTVVQlkPXxxCgu/IGLiBF2ZO9xYDLunN8qn0gnhFNBdKT09RXz/wW8NZ+RpZv5tjA
	0ZomKg2A5dZ3pOVVGdL/KWl/Tm+JjS6oDLO9xgxZqlVQ01UuG2Lfooy4Ok/9mfnyYRhP
	Omenw5l00N4LJHa9x32KBcSzMYabpbSd/bXMM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=w2SxItsrDjY6AKkjghE+4s06KLl5xINQxKkxVTacl4S3gmZT3+XZRCAK8guYNcaYu7
	DtKublQExGMIej1NHMnl47XcHVxUBosiGHuIKQBGlefX51qIm04Af5BvLduHn9oYoSzq
	qGx+cW+k6ZISX/Jxco9wO8MNIDxunB6vn+HKg=
Received: by 10.90.4.6 with SMTP id 6mr6865281agd.16.1288497916548;
	Sat, 30 Oct 2010 21:05:16 -0700 (PDT)
Received: from localhost ([189.65.177.115])
	by mx.google.com with ESMTPS id n49sm3643030yha.34.2010.10.30.21.05.14
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 30 Oct 2010 21:05:16 -0700 (PDT)
Date: Sun, 31 Oct 2010 02:04:43 -0200
From: Teresa e Junior <teresaejunior@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20101031020443.01829306@gmail.com>
X-Mailer: Claws Mail 3.7.6 (GTK+ 2.20.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Option "profile"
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
X-List-Received-Date: Sun, 31 Oct 2010 04:05:19 -0000

Hello, Grub developers!

I had unsubscribed from these mailing lists, and possibly one has
already asked this question, but I googled and, the only thing I found
so far, was a few blogs saying the same thing (one copied from another).

So here it goes: is the command-line option "profile" some patch
available only for Ubuntu (nothing I could find looking at the Ubuntu
Changelog)? Or do I need a newer version of Grub?

I tried this with the version from Debian Sid, and I see no complaints,
but nothing happens either.

Best regards!
Teresa e Junior

